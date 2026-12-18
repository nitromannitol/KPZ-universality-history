# Auditoría integral del campo y la transferencia a OSBD

**13 de diciembre de 2026.** Lectura independiente de la [edición integrada](manuscrito_eje.md), desde la parte 3 del teorema de [55] hasta el final de [60]. Usé el texto compilado y los capítulos que devuelve la función de lectura de [consolidar_general.py](consolidar_general.py). Verifiqué las fuentes de la identificación probabilística y rehice las deducciones sin invocar otros dictámenes.

## 1. Dictamen y alcance lógico

**Dictamen favorable a la deducción.** No encuentro una implicación falsa entre los insumos de [55] y los teoremas A y B de la portada, ni en las cuatro secciones de [60]. En particular se conserva la ley gráfica completa en cada índice, se excluyen simultáneamente los sufijos que omiten más de $\sqrt K$ columnas iniciales y la masa que puede quedar en $-\infty$ es compatible con los modos de convergencia enunciados.

El alcance de esta auditoría se puede aislar con precisión.

* Admito las partes 1 y 2 de [55, §1], la construcción de [44] y las estimaciones de [45]–[47] con sus hipótesis locales. Verifico que esas hipótesis bastan, la cuantificación de la parte 3 y la compatibilidad de las modificaciones de piso y centro. El objeto de esta verificación es el paso desde dichas entradas. Una falla previa en las entradas afectaría las conclusiones que dependen de ellas.
* [56] y la representación por cadenas de [59, §2] tienen pruebas directas en los relojes. La aproximación cuantitativa a la forma en [57] y [60, (1)] requiere [55] a un grado fijo mayor que el de observación. En la identificación conjunta de [58] intervienen además los resultados de Dauvergne, Ortmann y Virág y de Dauvergne y Zhang indicados en §5.
* [59] prueba el resultado en los dos signos, en un mismo acoplamiento por sucesión para todos los reinicios en compactos de $U=\{s<t\}$. [60] ofrece otro acoplamiento con convergencia casi segura y, para versiones finitas determinadas, convergencia en momentos. La forma del plano a pendiente temporal fija grande se identifica aparte, sin una tasa extrapolada desde ese límite.
* Las constantes y los umbrales pueden depender del grado polinómico fijo, del compacto y de los órdenes de momento elegidos. En ninguna etapa del paso al campo se necesita el resultado para un grado que crezca con $\ell$. Se admiten también sucesiones donde $K$ crece más lentamente que cualquier potencia positiva de $\ell$.

Los §§8–10 incluyen comprobaciones directas de medibilidad, contraejemplos a extensiones indebidas y resultados auxiliares. No constituyen hipótesis adicionales de los teoremas.

## 2. Qué entregan [55, §1, parte 3] y las dos medias

Escribo $s_d(\lambda)=\sqrt\lambda d^{1/3}$, $w_d(\lambda)=2\lambda d^{2/3}$ y
$$
 a(\lambda)=\lambda+2\sqrt\lambda,\qquad b(\lambda)=1+\lambda^{-1/2}.
$$
En todo el argumento se debe distinguir $b(\lambda)$ de una pendiente de apoyo $b_\lambda$ de la forma. Cada ley de franja tiene $d$ filas independientes, con intervalos cerrados para las visitas. $K^{\rm raw}$ puede valer $-\infty$, $K^f$ tiene piso negativo de grado fijado en [55] y $K^0$ tiene piso cero. Los dos pisos se aplican al máximo ya calculado. En la convención de grado $N$, el primero es $-\ell^{10+4N}$. La prueba básica (B) compara en las dos leyes $\mathbb E(M-z)_+$ a todo umbral y también $\mathbb E M$, donde $M$ es el máximo del núcleo normalizado con un perfil determinista sumado en cada punta. El error permitido es $e_d R^{10000}$ con los soportes en un intervalo de longitud $R\ge1$. Los topes auxiliares de diámetro son $R_c=\ell^{1/1000000}$ y $R_e=\ell^{1/10000}$.

### 2.1. Órdenes de momento y un perfil por vez

Fijados el grado $N$ de [55] y el orden $p$ del momento, las partes 1 y 2 contienen (B) a alturas anteriores hasta $R_c$ y las comparaciones completas de cartas. Para $d>m_b$ sirven por ello [45, §1] con el centro definitivo y [46, §§1 y 5]. Las pendientes de la franja anterior en la bisección están disponibles por el ensanchamiento de los dominios $J_j$ al bajar la altura. En la base sirven [44, §§3–4] y la bisección corta de [46, §3]. Aquí
$$
 m_0=\lceil\ell^{1/50}\rceil,\qquad m_b=\lfloor\ell^{1/20}\rfloor,\qquad
 e_j=\ell^{-1/500}j^{1/(2000N)}.
$$
La amplificación de [45, §§2–3] se hace a un exponente $P$ fijo elegido tan alto como haga falta. El número de cajas por anillo es constante y la suma del término con una sola pieza excepcional se hace pequeña por $1.10^{-P}$. Se elige luego el nivel inicial $u_0(P)$ para el término de dos piezas. La comparación en alturas menores sólo se usa para niveles acotados según ese $u_0$. En [45, §4] el costo de la familia de elecciones de extremos es sumable en la norma de momento $p'>4$, por la serie de razón $2^{-1/3+4/(3p')}$. En §5 se pueden pagar $O(R^2)$ cajas con una potencia $R^\rho$ arbitrariamente pequeña, tomando $p'\ge\max(p,2/\rho)$ suficientemente grande. Los errores de cambio de centro son acotados pues $e_d R_e^2\to0$ y $R_e^3m_0^{-1/3}\to0$.

En [46, §§4–5], la cola para un nivel de bisección $k$ se suma eligiendo un orden auxiliar $P$ con $P\beta>7/3$ y $P>p+2$. Para dos filas interiores el ensayo ampliado usa a lo sumo $C R^2$ veces la cuenta de parejas, con $rR^{\chi'}$ en la desviación y basta además $P\chi'>2$. En efecto el radio ampliado en unidades del padre es $O(rR^{\chi'}+R)=O(rR)$ para $r,R\ge1$. El tope $r\le\ell^{1/20000}$ mantiene el producto dentro de $\ell^{1/10000}$. La extensión de la cola más allá de ese rango usa una cota determinista polinómica por monotonía de los cortes y la potencia de fallo en el borde, aumentada según $p,N$. Es importante aquí la prueba con mallas en **cada nodo**. Encerrar por dos trayectorias extremas sólo a partir de las puntas originales dejaría sin control la diferencia entre esas dos extremas en una fila interior. Los parámetros auxiliares se fijan para la cota que se desea, sin pedir órdenes crecientes al avanzar en la inducción de altura.

Para revisar [47, (1)] basta incluso [46, (4)] con uno de los dos índices en un extremo. Fijado $t\in(0,1/4)$, $l=\lfloor td\rfloor$ y $0<\chi<1/100$, el corte a $l$ filas del final de cualquier óptimo está a distancia $O(t^{2/3-2\chi})$ de la salida en unidades del padre, fuera de un error $O_q(t^q)$ para $\ell$ suficientemente grande según $t,q$. Para todas las salidas a distancia $\le t^{2/3}$ bastan $O(t^{-2/3})$ ventanas deterministas de tamaño $O(t^{-2\chi})$ en unidades de la pieza. Por [45, (2)], usando $\rho_0\le1/4$ y un orden alto, el costo de la norma de la pieza, incluida la parábola, es $O(t^{-4\chi})$ salvo el mismo tipo de fallo. Cambiar el centro de la pieza por el del padre agrega $O(e_l(1+t^{-2\chi}))$ en unidades de la pieza. Se conserva el corte óptimo para comparar con la otra salida y se invierten las salidas. El costo es $O(t^{1/3-4\chi})$ en unidades del padre. Lo mismo en la entrada prueba la oscilación tomando primero $\ell\to\infty$ y después $t\downarrow0$. Las elecciones de cortes pueden depender de los relojes porque las ventanas ya cubren todo el rango.

Para [47, (2)] hace falta (B) en la propia altura. Está disponible al concluir las partes 1 y 2 de [55]. Tras normalizar $\max f=0$, la norma y el módulo de la salida se dominan por los del núcleo. Dos leyes límites de las interpolaciones de la salida coinciden por las pruebas finitas explicadas en §5.2 de esta auditoría. Esto permite acoplar una salida por vez y recuperar las filas por desintegración. La formulación de la portada distingue correctamente [47, §2] de [47, §3]. En la identificación de [58] bastan (B) y los momentos en ventanas fijas. Se evita inferir una ley conjunta en varias entradas a partir de [47, (2)].

### 2.2. Centro de medias y ley puntual de visitas

En $V_0=d\lambda,\ V_1=d\lambda+w_d$, la probabilidad de inviabilidad es menor que toda potencia prefijada de $\ell^{-1}$ por [44, §2]. Así, pasar de $K^f$ a $K^0$ cuesta en media a lo sumo esa probabilidad por $\ell^{10+4N}$. Aplicando (B) a esos dos puntos y a la media se obtiene para $j=0,1$
$$
 \left|M_d(V_j)-d(A_d-a)-j w_d(B_d-b)\right|\le C e_d s_d,\qquad
 M_d(V)=\mathbb E K_d^0(0,V)-\mathbb E P_d^{\rm raw}(0,V).
$$
La primera desigualdad y la diferencia de ambas dan [55, (4)]. Es esencial restar la media browniana cruda $V+\sqrt V\,\mathbb E L_d^B(0,1)$. En el punto de desplazamiento cero queda en la referencia la variable $d^{1/6}(L_d^B(0,1)-2\sqrt d)$, con límite Tracy–Widom GUE, sin restar la media de esa ley. La transferencia escalar de §5.2 da [55, (5)] para $K^f$. Las dos otras versiones coinciden con ella salvo el fallo de viabilidad. La integrabilidad uniforme de potencias fijas se deduce para las versiones finitas por [45, (2)] con un orden mayor y la cota del cambio de piso. Para $K^{\rm raw}$ la afirmación puntual se interpreta en la recta extendida, con masa en $-\infty$ que tiende a cero.

## 3. [56] por presupuesto de duración

### 3.1. Duraciones que pueden mirar todos los relojes de la franja

El espacio de configuraciones de cada fila puede tomarse como el de medidas de conteo localmente finitas en la recta. Es boreliano estándar, igual que el producto numerable de filas. En todo intervalo acotado, enumerar las marcas y calcular el máximo da una función boreliana de las filas y de la duración $V$. El tiempo de terminación de las primeras visitas $T_r$ es mínimo por inducción. Al entrar en la fila siguiente el tiempo acumulado depende de otras filas, por lo cual el tiempo de espera tiene ley exponencial estándar independiente de las esperas anteriores. Así $T_r\sim\Gamma(r,1)$, con el segundo parámetro de tasa. Tomando $T=T_r+r(\lambda-1)$ se tienen las $r$ visitas y, después de la primera llegada a la última fila, un tiempo añadido con media de cuentas $r(\lambda-1)$. Esto prueba $g(\lambda)\ge\lambda$.

La estimación uniforme en toda duración es necesaria para las reglas de (1). Para $N=\lfloor V\rfloor$, una lista de cortes redondeados da
$$
 0=n_0\le n_1\le\cdots\le n_r=N,\qquad
 \sum_{i=1}^r Q_i([n_{i-1},n_i+1])\ \sim\ {\rm Pois}(N+r)
$$
con la lista fijada de antemano. En ella quedan incluidas todas las marcas de la trayectoria correspondiente. Hay $\binom{N+r-1}{r-1}\le2^{N+r}$ listas. Aplicando el parámetro exponencial uno y sumando los $N\ge0$, la probabilidad de exceder $C(r+V)+z$ para algún $V$ es a lo sumo
$$
 e^{-z}\sum_{N\ge0}\exp\{(e-1+\log2-C)(N+r)\}\le C'e^{-z-r}
$$
si $C\ge e+\log2$. El supremo es medible también por aproximación de la punta derecha desde arriba. Esta cuenta prueba [56, (3)] para el libre y paga cualquier $T$ de media finita aun elegido después de conocer el futuro. No habría justificación para asignar media $T$ a las cuentas de una fila condicionalmente a un $T$ de esa generalidad.

Para concatenar, dada la ley conjunta de filas y duración se puede muestrear la duración con su ley condicional dadas las filas, usando una uniforme adicional. Se conserva la ley del peso porque es función de filas y duración. Al pasar a la franja siguiente, el desplazamiento del origen ya está determinado por la primera y las filas nuevas son independientes. Para cada valor del desplazamiento la traslación conserva su ley. Las parejas duración-peso son por tanto independientes y se puede repetir la construcción, incluso para reglas anticipativas en su propia franja. En filas distintas no hay marcas simultáneas casi seguramente. Por [44, (2)] el peso de la concatenación es al menos la suma de los pesos, también con las puntas elegidas de esta manera.

Finitud y monotonía de $g$ resultan de la envolvente y del presupuesto. Para mezclar dos reglas de longitudes $r,s$, usar $a s$ y $b r$ copias da exactamente la proporción $a/(a+b)$ de filas del primer tipo. Tomar reglas arbitrariamente próximas a sus supremos da concavidad para pesos racionales. Aproximar la combinación de pendientes por valores inferiores y usar monotonía da la desigualdad para todos los pesos reales, incluso sin suponer continuidad. La continuidad interior y la existencia de pendientes de apoyo se deducen de la concavidad finita. Toda pendiente de apoyo es $\ge1$ por $g(\mu)\ge\mu$ y el apoyo global al dejar $\mu\to\infty$.

### 3.2. Regreso a duración fija

Fijemos $1<\mu<\lambda$ con $g(\mu)>g(\lambda)-\epsilon$. Se eligen una longitud $r$ y una regla cuyo valor por fila supera $g(\mu)-\epsilon$. Para $d=nr+j$, $0\le j<r$, se toman $n$ copias y luego las primeras visitas en las $j$ filas restantes. El residuo temporal es acotado en probabilidad uniformemente en $j$. La ley de los grandes números para las parejas de §3.1 da, con probabilidad tendiente a uno, duración $\le d\lambda$ y peso $\ge d(g(\lambda)-3\epsilon)$. El máximo en duración fija en el ambiente original es al menos ese peso en el acierto. El evento sobre el máximo depende sólo de los relojes, así que su probabilidad tiene la misma cota al olvidar la aleatoriedad añadida.

Para la otra dirección, $T=\max(d\lambda,T_d)$ satisface
$$
 \mathbb E T/d=\lambda+\mathbb E(T_d/d-\lambda)_+\longrightarrow\lambda
$$
y proporciona viabilidad. Por inclusión y por no negatividad del peso viable,
$\mathbb E K_d^0(0,d\lambda)/d\le g(\mathbb E T/d)$. El límite superior es $\le g(\lambda)$ por continuidad. La parte negativa de $K_d^0/d-g(\lambda)$ está acotada por $g(\lambda)$ y tiende a cero en probabilidad. Por la cota de media se anula también la media de la parte positiva. Esto prueba [56, (2)] sin aplicar superaditividad a pesos recortados.

Dos consecuencias útiles para verificar límites posteriores se obtienen sin un teorema ergódico adicional. La monotonía de $K_d^0$ en $V$ y la continuidad de $g$ permiten encerrar cualquier sucesión determinista de pendientes convergentes a un punto interior. Incluso en todo compacto $I\subset(1,\infty)$ se tiene
$$
 \left\|\sup_{\lambda\in I}\left|K_d^0(0,d\lambda)/d-g(\lambda)\right|\right\|_p
 \longrightarrow0,\qquad 1\le p<\infty .
$$
Basta una malla finita con variación pequeña de $g$ en cada paso, la convergencia en los vértices y la cota de todos los momentos de la envolvente de §3.1 hasta $\max I$. El límite es a pendientes en un compacto fijo. La extensión a $\lambda\asymp\ell\to\infty$ se obtiene en el siguiente apartado por otra estimación.

## 4. [57] y [60, (1)] a pendientes grandes

### 4.1. Dominio y tres regímenes de duración

Fijado el grado requerido $\nu\ge1$, se pide [55] con $N=\nu+3$ y su correspondiente exponente de $e_d$ y de piso. Para
$$
 q=\lfloor\ell^{\nu+2}\rfloor,\quad 0.9\ell\le\lambda\le1.1\ell,\quad
 A=A_q(\lambda),\quad B=B_q(\lambda),\quad Z(V)=q(A-\lambda B)+BV
$$
se dispone de todo el segmento $[0.75\ell,1.25\ell]$ en $J_q$, pues $\ell^{-1/1000}\log(q/m_0)=o(1)$. Comparando con $m_0$ en [55, (2)],
$$
  |A-a|\le C\sqrt\lambda\, m_0^{-2/3} e_{m_0},\qquad
  |B-b|\le C\lambda^{-1/2}m_0^{-1/3} e_{m_0}.
$$
De aquí $B\in[1+c/\sqrt\ell,2]$, $A-\lambda B\ge c\sqrt\ell$ y [44, (7)] para $q$. El origen entero $j$ del ensayo [57, (4)] es fijo. Por estacionariedad los cálculos en $j=0$ sirven para cualquier $j$, sin una unión infinita de fallos por origen.

**Duraciones centrales.** Si $\mu=V/q\in[0.75\ell,1.25\ell]$, escribamos $z=(V-q\lambda)/w_q(\lambda)$. La pérdida exacta de las tangentes brownianas en unidades $s_q(\lambda)$ es $-4z^2/(1+\sqrt{\mu/\lambda})^2$. La corrección en [43, (4)] es $\le C e_q(1+|z|)^2$ en módulo. Vale aun si $|z|>R_e$, ya que [43, §2] suma comparaciones de medias locales a lo largo de todo el segmento de pendientes. Ninguna prueba probabilística se está pidiendo en una ventana de ese diámetro. Para $\ell$ grande el cambio de centro es a lo sumo $C'e_q-c'z^2$. En la carta de $\mu$ se evalúa en el origen, con $s_q(\mu)/s_q(\lambda)$ acotado. Por [55, parte 3] el momento de orden $k$ de la parte positiva con centro $Z$, dividida por $s_q$, es uniformemente acotado para cada $V$. El piso negativo sólo aumenta el peso. El máximo sobre los enteros de este tramo cuesta $O_k(\ell^{\nu+3})$ en el momento de orden $k$.

**Otras duraciones hasta $\ell^{\nu+6}$.** El cociente $V/(q\lambda)$ se aparta de uno por una constante uniforme, incluso en las dos fronteras interiores del rango. La pérdida de [44, (8)] es al menos $c q^{2/3}$ en módulo y absorbe $C\ell^{-1/200}q^{2/3}+C\log^C\ell$. La parte positiva es nula salvo fallo de potencia arbitraria. En dicho fallo la cuenta total en las $q$ filas tiene momentos de orden $2k$ con raíz de ese orden $O_k(1+\ell^{2\nu+8})$, y $Z(V)>0$. Aumentar la potencia del fallo paga el máximo en todo el tramo.

**Duraciones mayores.** Por el redondeo de §3.1 hay a lo sumo $(V+1)^q$ listas en duración entera $V$. Para cada una, con $\theta=c_1/\sqrt\ell$,
$$
 (V+q)(e^\theta-1)-\theta[Z(V)+s_q x]
 \le -\theta\big[(B-1)V+q(A-\lambda B-1)\big]
       +C\theta^2(V+q)-\theta s_q x .
$$
Elegir $c_1$ suficientemente pequeño deja $\le-c_2V/\ell-c_1 q^{1/3}\sqrt{\lambda/\ell}\,x$. En $V>\ell^{\nu+6}$ se tiene $q\ell\log(V+1)/V=O(\ell^{-3}\log\ell)$ uniformemente, por monotonía de $\log(1+V)/V$. Tras el costo de las listas queda la serie $\sum_{V>\ell^{\nu+6}}\exp(-c_2 V/(2\ell))$ acotada. Se conserva una cola exponencial en $x$. En conjunto se obtiene para $X(j)$ de [57, §2]
$$
 p_x=\Pr\{X(j)>x\}\le C_k\ell^{\nu+4}x^{-k}\quad(x\ge1).
$$

### 4.2. Un número arbitrario de bloques a $\ell$ fijo

Fijemos $n$ bloques disjuntos de $q$ filas. Se permite que los cortes se elijan con todo el ambiente. Para que $l$ bloques superen el nivel $x$ en posiciones enteras no decrecientes de $0$ a $D=\lfloor nq\lambda\rfloor$ basta contar **sólo** los $l$ índices y sus posiciones. En cada término, esas posiciones son deterministas y hay independencia entre los bloques, con dependencia arbitraria dentro de cada uno. Por tanto
$$
 \Pr\{L_n(x)\ge l\}
 \le\binom nl\binom{D+l}{l}p_x^l
 \le \big[Cq\ell p_x(n/l)^2\big]^l.
$$
La segunda binomial permite empates. Con $a_x=\sqrt{C q\ell p_x}$, si $na_x\ge1/2$ se suman a lo sumo $2na_x$ términos con la cota uno y la cola con $4^{-l}$. Si $na_x<1/2$ basta la serie de $(na_x)^{2l}$. Se obtiene $\mathbb E L_n(x)/n\le C\min(1,a_x)$. En la integración por niveles se usa
$$
 \max_{\mathbf j}\sum_i X_i(j_i)
 \le\int_0^\infty\max_{\mathbf j}\sum_i{\bf1}_{\{X_i(j_i)>x\}}\,dx .
$$
La posición óptima de la derecha puede variar con $x$. Dividiendo la esperanza por $n$ y cortando en $\ell^\beta$ se obtiene
$$
 C\ell^\beta+C_k\ell^{(2\nu+7)/2+\beta(1-k/2)}
 \le C_\beta\ell^\beta
$$
para $k>\max(2,(2\nu+7)/\beta)$. El orden de momento depende sólo de cantidades fijas.

Al redondear los comienzos de todos los bloques hacia abajo y los finales hacia arriba se conservan las visitas de cada bloque por separado. El solapamiento de los intervalos agrandados no requiere volver a concatenarlos. El costo de centro por bloque es $\le2B$, y en las duraciones sin redondear las rectas suman $nq A$. También si el peso con piso cero es cero el lado derecho de la cota de [57, §3] es positivo. Ahora se puede tomar $n\to\infty$ con $\ell,\lambda,q$ fijos y aplicar [56, (2)]. En particular se evita pedir una estimación simultánea de [44] en un intervalo de longitud $nq\lambda$ sin tope para $n$.

Para la desigualdad opuesta, $T=\max(q\lambda-1,T_q)$ cumple el presupuesto de [56] porque
$$
 \mathbb E(T_q-q\lambda+1)_+\le 2^{q+1}e^{-(q\lambda-1)/2}<1 .
$$
El peso domina $K_q^0(0,q\lambda-1)$. En la carta de $\lambda$ el desplazamiento es $-1/w_q$ y el centro es $qA-B$. El primer momento absoluto de la desviación en unidades $s_q$ está acotado para $K_q^f$ por [55, parte 3]. Como $K_q^0\ge K_q^f$ basta ese lado. Junto con la mayoración anterior para $\beta=1/10$ se ha probado directamente
$$
 q|g(\lambda)-A_q(\lambda)|\le C\ell^{1/10}s_q(\lambda)
 \qquad(0.9\ell\le\lambda\le1.1\ell).                         \tag{A.1}
$$

### 4.3. Dos escalas para las pendientes de apoyo

Para $m_0\le d\le\ell^\nu$ la cota (A.1) y [55, (2)] dan
$$
 \frac{d|g(\lambda)-A_d(\lambda)|}{s_d}
 \le C e_d+C\ell^{1/10}(d/q)^{2/3}\le C'e_d .
$$
Aquí $d/q\le2\ell^{-2}$ y $e_d\ge\ell^{-1/500}$. En $0.95\ell\le\lambda\le1.05\ell$, con $\Delta=\sqrt{e_d}\,w_d/d$, se conservan las dos pendientes $\lambda\pm\Delta$ dentro del intervalo de (A.1). Aplicando el último control de valor y [43, (4)] en $z=\pm\sqrt{e_d}$ se obtiene
$$
 |g(\lambda\pm\Delta)-g(\lambda)\mp B_d(\lambda)\Delta|
 \le C e_d s_d/d .
$$
Para todo $b_*\in\partial^+g(\lambda)$, la secante derecha es $\le b_*$ y la izquierda es $\ge b_*$. El error en $w_d|b_*-B_d|/s_d$ queda acotado por $C\sqrt{e_d}$. Ésta es la afirmación usada en la prueba del campo.

Para verificar separadamente [60, (1)] hay que evitar aplicar [57, (1)] en $d=q$, altura que excede su dominio. El argumento correcto usa (A.1) a las tres pendientes $\lambda,\lambda\pm w_q(\lambda)/q$, donde [43, (4)] cuesta $O(1)$ en las unidades de $q$. Las dos secantes ahora dan
$$
 w_q|b_*-B_q|/s_q\le C\ell^{1/10}.
$$
Al volver por [55, (2)] a la altura de observación, el error en las unidades de $d$ es
$$
 \frac{w_d|b_*-B_d|}{s_d}
 \le C e_d + C\ell^{1/10}(d/q)^{1/3}
 \le C e_d + C'\ell^{-17/30}\le C''e_d .
$$
La cota por (A.1) estaba probada antes del cambio de altura, lo que evita circularidad. En $d<m_0$ los coeficientes se mantienen en $a,b$ y ambos factores $d/s_d,w_d/s_d$ son crecientes con $d$. Sirve la cota en $m_0$ con $\widetilde e_d=e_{\max(d,m_0)}$. Para las dos medias de caja en $d\ge m_0$ se suma [55, (4)].

Como consecuencia $b_*=1+\lambda^{-1/2}+o(\lambda^{-1/2})$, $g(\lambda)=\lambda+2\sqrt\lambda+o(\sqrt\lambda)$ y $c_\lambda=g(\lambda)-\lambda b_*\sim\sqrt\lambda$. Las estimaciones valen simultáneamente para toda elección de apoyo. Incluso la cota de [57] en $d=\lfloor\ell^\nu\rfloor$, $\ell=\lambda$, da diámetro $O_L(\lambda^{-L})$ para cada $L$ fijo, tomando $\nu$ fijo suficientemente grande según $L$. Eso deja abierta la existencia de esquinas de tamaño muy pequeño. La derivada derecha existe por concavidad y es una elección válida sin ninguna hipótesis de diferenciabilidad.

## 5. [58, §§1–3] de la comparación escalar a la ley conjunta

### 5.1. Normalización y franjas bajo el umbral de [55]

En [58] $K$ es real, $K,\ell\to\infty$, $K\le\ell^\nu$, $s_K=\sqrt\ell K^{1/3}$, $w_K=2\ell K^{2/3}$. La fila de inicio es la última excluida. Entre $i=\lfloor Ks\rfloor$ y $j=\lfloor Kt\rfloor$ se recorren $i+1,\ldots,j$ y se toman los tiempos físicos $i\ell+w_Kx,j\ell+w_Ky$. Escribamos $d=j-i$, $a_n=d/K$. La duración es $V=d\ell+w_K(y-x)$. En cada compacto de $U$ se tiene $d\asymp K$ y $V/(d\ell)=1+O(K^{-1/3})$. Una ampliación fija del grado de altura cubre los múltiplos fijos de $K$ para cualquier compacto. El centro aditivo es
$$
 c_\ell d+b_\ell V=d g(\ell)+b_\ell(V-d\ell).
$$
La diferencia con el de [55], en unidades propias en $|y'-x'|\le R$, es a lo sumo $C(\widetilde e_d+R\sqrt{\widetilde e_d})$ por [57, (1)]. Por eso basta [57] en este paso. La cota reforzada de [60] es posterior.

Para $d\ge m_0$ las ventanas fijas tienen los momentos de [55, parte 3]. El costo de centro anterior se propaga por la propiedad 1-Lipschitz del máximo de sumas frente a la norma uniforme del núcleo, incluso para umbrales o valores de perfiles que varíen. Para $d<m_0,\ d\to\infty$ se requiere un argumento separado. En una ventana fija de longitud $R$, para $d$ suficientemente grande según $R$, todas las duraciones son $\ge d\ell/2$ y el intervalo abarcador mide $\le C_R d\ell$. Por [44, (4)] el costo del acoplamiento por filas dividido por $s_d$ es
$$
 O_R(\ell^{-19/100}d^{2/3})=O_R(\ell^{-19/100+1/75}).
$$
Para imponer las visitas, en el acierto de huecos y cuentas de [44, (4a)] se interpola cada corte hacia la recta con peso $2L/\ell$ y $L=C_A\log\ell$. Cada fila recibe al menos $L$, cada corte cambia en $\le C_RdL$, el costo en marcas es $\le C_R d^2L$. En unidades de $s_d$ esta segunda pérdida es $O_R(\ell^{-1/2+1/30}\log\ell)$. Los dos términos se anulan con margen y las excepciones tienen potencia arbitraria frente a las cuentas, las oscilaciones brownianas y el piso polinómico. El resultado se conserva en todo momento fijo. Son pruebas simultáneas en la ventana. La traslación de ambas puntas por un origen determinista conserva la ley.

Para la referencia, restar la deriva $V$, reescalar el tiempo por $d\ell$ y enumerar las filas en orden decreciente de $d$ a $1$ da exactamente
$$
 P_d(x',y')\ \stackrel{\rm ley}=\ 
 d^{1/6}\left(
 L^B_d(2x'd^{-1/3},1+2y'd^{-1/3})
       -2\sqrt d-2(y'-x')d^{1/6}\right).
$$
La varianza por fila es uno. Esto coincide con [DOV, Teorema 1.3, pp. 3–4](https://arxiv.org/pdf/1812.00309v7#page=3) en la versión 7. Su acoplamiento da error en compactos que se anula con momentos de todo orden. Para la hoja en un compacto basta además [DOV, Proposición 10.6, p. 58](https://arxiv.org/pdf/1812.00309v7#page=58) con duración uno, restituyendo la parábola acotada. Por [DOV, Definición 1.4 y fórmula de escala, p. 5](https://arxiv.org/pdf/1812.00309v7#page=5), la hoja de duración $a>0$ tiene ley $a^{1/3}\mathcal S(a^{-2/3}x,a^{-2/3}y)$. Denoto por $D_d$ el peso con piso negativo centrado en $c_\ell d+b_\ell V$ y dividido por $s_d(\ell)$, en las coordenadas propias de $d$. El campo $\mathcal H$ de [58, (1)] usa el peso crudo, el mismo centro y el divisor $s_K$. Al pasar a las unidades globales de [58] la versión de $\mathcal H$ con piso tiene ley
$$
 a_n^{1/3}D_d(a_n^{-2/3}x,a_n^{-2/3}y),\qquad a_n=d/K\to t-s .
$$
La normalización produce la parábola $-(x-y)^2/(t-s)$ con la orientación de espacio indicada. En particular para $t-s=1,\ x=y=0$ la ley es Tracy–Widom GUE por [DOV, Observación 1.1, punto 6, p. 4](https://arxiv.org/pdf/1812.00309v7#page=4).

### 5.2. Identificación de una salida completa para un dato

En $U\cap\mathbb Q^4$ se sustituye por cero el **valor normalizado** no finito, para trabajar en un producto numerable de rectas. Por (3) de [58] y la viabilidad en listas finitas se tiene tensión marginal. Para cada $\epsilon>0$ elegir intervalos compactos coordenada a coordenada con errores $\epsilon 2^{-j}$ da tensión del producto, ampliando si hace falta los intervalos para cubrir los primeros índices. Sea $M$ un límite subsucesional del vector numerable.

Para $s<t$ racionales, un perfil $f$ finito en un conjunto racional finito no vacío y $-\infty$ fuera de él, salidas racionales diferentes $y_j$ y umbrales arbitrarios $u_j$, se prueba la ley del escalar
$$
 W=\max_{x,j}\{f(x)+M(x,s;y_j,t)-u_j\}.
$$
La segunda entrada es $-u_j$ en las salidas y $-\infty$ en el resto. En las unidades propias se reubican ambas entradas y se dividen sus alturas por $a_n^{1/3}$. El costo de (B) se multiplica por $a_n^{1/3}$ al regresar, pues $(aX-z)_+=a(X-z/a)_+$ para $a>0$. Los soportes caben en un compacto fijo. El costo tiende a cero por §5.1, y sustituir la versión con piso por la de ceros del vector racional cambia la ley escalar a lo sumo en la probabilidad de fallo en la lista finita.

En detalle, si dos variables finitas $X,Y$ verifican $\sup_b|\Delta\mathbb E(\cdot-b)_+|\le\delta$, al restar dos pruebas se obtiene
$$
 \Pr(X>b+v)
 \le v^{-1}\mathbb E\big[(X-b)_+-(X-b-v)_+\big]
 \le \Pr(Y>b)+2\delta/v,\qquad v>0.
$$
También con $X,Y$ intercambiadas. En puntos comunes de continuidad se pasa a los límites escalares y después se hace $v\downarrow0$ por niveles de continuidad. Así las leyes completas coinciden. Se puede ahora evaluar en cero, sin una hipótesis sobre átomos en cero. La identidad
$$
 \{W\le0\}=\bigcap_j\{\max_x[f(x)+M(x,s;y_j,t)]\le u_j\}
$$
da todas las distribuciones finito-dimensionales de una salida. Los máximos aquí son de listas finitas, luego continuos en las coordenadas reales del producto. La ley de la referencia en el límite viene de §5.1. Esta comparación por sí sola deja abierta la dependencia entre salidas de **entradas distintas**.

### 5.3. Hipótesis exactas de la caracterización de Dauvergne y Zhang

Contrasté [DZ, (2), p. 2](https://arxiv.org/pdf/2412.13032v3#page=2), [la fórmula variacional (6), p. 4](https://arxiv.org/pdf/2412.13032v3#page=4) y [el Teorema 1.3, p. 5](https://arxiv.org/pdf/2412.13032v3#page=5) en la versión 3. El espacio $\mathrm{UC}_0$ admite valores $-\infty$, exige semicontinuidad superior, excluye la función idénticamente $-\infty$ y pide $\limsup_{|x|\to\infty} f(x)/x^2\le0$. El conjunto $\mathrm{NW}$ de entradas es numerable, con soporte finito racional no vacío y alturas finitas racionales sobre éste. En el operador a tiempo cero se toma la identidad. Para $s<t$, se define primero $\mathcal K_{s,t} f$ en las salidas racionales por el máximo del apartado anterior. Las condiciones se comprueban como sigue.

1. **Marginal del punto fijo.** Para cada $f\in\mathrm{NW}$ el vector racional de salida tiene la ley de la restricción de $h_{t-s}f$ por (6) de DZ. Es un máximo finito de traslaciones de las secciones continuas de la hoja. Sobre el evento de extensión continua, las interpolaciones en mallas racionales convergen en cada compacto y proporcionan la extensión medible. Ese evento se puede construir por el criterio de Cauchy en compactos de las interpolaciones y la comprobación en cada racional. Tiene probabilidad uno por la ley del vector, y se intersecta para los $s,t,f$ numerables. La extensión tiene la ley en funciones continuas del perfil anunciado, y por ello pertenece a $\mathrm{UC}_0$ casi seguramente. También se deduce la pérdida cuadrática de la Proposición 10.6 de DOV en cajas diádicas, usando por ejemplo el umbral $C_b=b$ para su constante aleatoria y sumando $c b^{12}e^{-d b^{3/2}}$ para $b=2^k$. A duración fija el término aleatorio resultante es $O(b\log^{4/3}b)$, menor que la pérdida en el anillo de radio $b$. La condición de crecimiento es medible con evaluaciones racionales para funciones continuas y el paso de éstas a hipógrafos es medible.
2. **Independencia.** Para intervalos disjuntos, aun adyacentes, los índices de filas $(\lfloor Ks\rfloor,\lfloor Kt\rfloor]$ son disjuntos. Se obtiene incluso independencia de las familias de todas las subfranjas racionales incluidas en bandas temporales disjuntas. Para cada lista finita de coordenadas por banda las leyes se factorizan en cada índice, y al pasar al límite se conserva el producto, ensayando productos de funciones continuas acotadas. Los cilindros dan la independencia de los vectores numerables por banda. Las extensiones medibles determinadas por sus propias coordenadas conservan esa independencia. En particular la franja futura es independiente de la familia pasada con intervalos que pueden solaparse entre sí. Esto cubre la independencia usada en la [prueba de DZ, (31)–(32), pp. 29–30](https://arxiv.org/pdf/2412.13032v3#page=29), sin inferir independencia frente al pasado completo de una mera independencia por pares.
3. **Monotonía requerida.** Para $s<r<t$ y $x,u,y$ racionales se concatena en la misma fila de corte $\lfloor Kr\rfloor$ y en el mismo tiempo $\ell\lfloor Kr\rfloor+w_Ku$. Los centros son exactamente aditivos por alturas y duraciones. En el acierto de viabilidad de la terna se cumple la desigualdad triangular inversa para los crudos. El conjunto de tres valores reales con esa desigualdad es cerrado. Por Portmanteau el límite la cumple casi seguramente. Se intersecta sobre todas las ternas racionales antes de tomar la condición $g_0\le\mathcal K_{s,r} f$. En ese evento, para cada $u$ del soporte de $g_0$ y salida racional $y$,
$$
 g_0(u)+M(u,r;y,t)
 \le\max_x\{f(x)+M(x,s;u,r)+M(u,r;y,t)\}
 \le\mathcal K_{s,t} f(y).
$$
   El máximo en $u$ y la continuidad de ambas salidas dan la desigualdad en la recta. Para $s=r$ se usa monotonía del máximo directamente.
4. **Traslación vertical.** Una constante racional añadida a $f$ sale del máximo para cada realización y luego de la extensión continua. En particular se tiene la igualdad simultáneamente en todas las entradas pedidas.

El Teorema 1.3 de DZ representa simultáneamente estos operadores por un directed landscape. La entrada puntual de altura cero en $x$ racional recupera la coordenada $M(x,s;y,t)$. Queda determinada la ley conjunta del vector racional completo de cualquier límite subsucesional. La unicidad permite pasar de la tensión a la convergencia de toda la sucesión.

### 5.4. Recuperación de todos los relojes

Se aplica Skorohod al vector numerable de reales con sustitución por cero. La restricción racional del límite determina por extensión continua un campo en $C(U)$ de la ley del paisaje. Para cada índice se dispone de una ley condicional del producto de filas dado su vector racional. Se muestrea con ese núcleo sobre el nuevo acoplamiento y, por numerabilidad, se pueden realizar todos los índices así. La ley conjunta de filas y vector en cada índice es la original y el vector es efectivamente la evaluación de las filas recuperadas casi seguramente. La ley condicional de los relojes dado el vector suele diferir de su marginal. Ésta se recupera al integrar.

La convergencia casi segura de las coordenadas sustituidas sólo permite de momento convergencia en probabilidad para los crudos en listas finitas. Por ejemplo, una probabilidad pequeña de inviabilidad en cada índice carece en general de sumabilidad a lo largo de una sucesión arbitrariamente lenta. El refuerzo de [60] usa otro acoplamiento, revisado en §9.1.

## 6. [58, §§4–5] encierro uniforme

### 6.1. Geometría a todas las escalas que se usan

En la malla de [58] se tiene $\delta_l=8^{-l}$, $a_l=4^{-l}$, $s_l=\delta_l\lfloor s/\delta_l\rfloor$, $x_l=a_l\lfloor x/a_l\rfloor$, $p_l^-=(x_l,s_l-\delta_l)$ y $p_l^+=(x_l,s_l+2\delta_l)$. Elijo $L$ máximo con $\delta_L\ge K^{-1/2}$. Las cifras siguientes incluyen los tiempos y posiciones negativos porque el redondeo es hacia abajo en mallas anidadas.

* Para $l<L$ vale $s_{l+1}-s_l\in\{0,\ldots,7\}\delta_l/8$. Ambos incrementos temporales de los enlaces orientados $(p_l^-,p_{l+1}^-)$ y $(p_{l+1}^+,p_l^+)$ están en $[7/8,14/8]\delta_l$. Los últimos, entre las mallas y $p$, están en $[1,2]\delta_L$. El desplazamiento espacial de cada enlace de nivel $l$ es $\le a_l$.
* El redondeo físico de filas cambia la altura en menos de una fila respecto de $K$ multiplicado por el incremento temporal. Para $K$ grande $K\delta_l/2\le d\le3K\delta_l$ y $d\ge\sqrt K/2$ uniformemente. En la escala propia basta un intervalo de longitud $a_l(K/d)^{2/3}\le2^{2/3}$, trasladando simultáneamente ambas puntas en espacio. La duración física es $d\ell+O(w_d)$ y por ello comparable con $d\ell$, aun en el último nivel.
* Un rectángulo fijo de puntos espacio-temporales tiene $O(\delta_l^{-5/3})$ puntos de malla por nivel. Incluso el producto de las cardinalidades de dos niveles consecutivos es $O(\delta_l^{-10/3})$. En el último nivel hay a lo sumo $C\delta_L^{-5/3}K$ pares de celda y fila móvil. De $\delta_L/8<K^{-1/2}$ se obtiene $K<64\delta_L^{-2}$, y por tanto la cuenta es $O(\delta_L^{-11/3})$. Una vez fijada la fila móvil, la coordenada temporal de $p$ deja de intervenir en el tiempo físico de [58, (1)]. La coordenada espacial recorre una celda contenida en **una sola** prueba de norma en unidades propias. Esto cierra la cuenta uniforme de $C\delta_l^{-4}$ pruebas por nivel, sin discretizar la posición arbitraria de una marca.
* Todas las ventanas se incluyen en una única región determinista de tamaño polinómico en $\ell$. El evento que garantiza una marca interior en cada subintervalo de longitud $c\ell$ en cada fila allí considerada tiene fallo de potencia arbitraria por la malla entera de [44, §2]. Asignar subintervalos sucesivos a las filas garantiza la viabilidad simultánea necesaria. No hay pérdida por uniones sobre un continuo de tiempos.

### 6.2. Pérdidas y orden de límites

Cada norma de prueba con el piso negativo, expresada en unidades $s_K$, tiene norma $L^k$ a lo sumo $C_k\delta_l^{1/3}$ por §5.1 y $s_d/s_K=(d/K)^{1/3}$. Por Markov el fallo de una cota inferior $-\delta_l^{1/4}$ en alguna prueba del nivel cuesta $\le C_k\delta_l^{k/12-4}$. El exponente es al menos dos para $k\ge72$. Se suman los niveles $l_0\le l\le L$, se retira el piso en el evento común de viabilidad y se concatenan los enlaces, con suma de pérdidas $\le C\delta_{l_0}^{1/4}$ en cada lado. Se ha probado [58, (7)] en el rectángulo entero.

Dado un compacto $\mathcal C\subset U$, sea $\Delta=\min_{\mathcal C}(t-s)>0$. Para $4\delta_{l_0}<\Delta/2$, las parejas interior y exterior están en un compacto ampliado de $U$ independiente de $l_0$ y distan de las originales en $O(a_{l_0})$. Para la cota inferior se añade a la pareja interior un enlace en cada lado. Para la superior se prolonga la trayectoria consultada hacia la pareja exterior. Así, con $D=C\delta_{l_0}^{1/4}$ se tiene
$$
 \mathcal H(p_{l_0}^+;q_{l_0}^-)-2D
 \le \mathcal H(p;q)
 \le \mathcal H(p_{l_0}^-;q_{l_0}^+)+2D .
$$
El signo del segundo error procede de restar dos enlaces acotados por debajo. Sólo se concatena con crudos viables y un centro común aditivo. La incertidumbre superior de cada enlace por sí solo no entra en esta estimación.

Para $l_0$ fijo hay una lista finita de parejas racionales en la desigualdad. En el acoplamiento de §5.4 el máximo de sus errores tiende a cero en probabilidad al tomar $K,\ell\to\infty$. El fallo del encierro tiene límite superior $\le C\delta_{l_0}^2$. El módulo de continuidad del paisaje a distancia $C a_{l_0}$ en el compacto ampliado se anula casi seguramente al aumentar $l_0$. En ese orden se obtiene [58, (2)]. El acoplamiento de §5.4 se eligió para todas las coordenadas racionales antes de fijar el compacto.

## 7. [59] de las visitas al modelo gráfico

### 7.1. Ley inicial, extremos de intervalos y centro

La regla de llegada $h(l)\leftarrow1+\max(h(l),h(l-1))$ coincide con [la formulación local de referencia, (2.1)–(2.2)](../tex/osbd_revised.tex). Para el reinicio se usan ambas columnas de borde y el vecino externo izquierdo vale $-\infty$. En orden temporal, en cada marca de $l$ se puede recogerla desde $l$ o desde $l-1$, o dejarla pasar. Tomarla desde $l$ nunca da menos que omitirla, incluso si ambos valores son $-\infty$. Por inducción el máximo de las cadenas ponderadas con su dato inicial coincide con la altura. La misma prueba en cada lista finita vale simultáneamente para todos los intervalos y perfiles en realizaciones localmente finitas sin tiempos coincidentes.

Toda cadena de visitas completas es realizable desde la semilla. Toda cadena no vacía que termina en $j$ recoge marcas en todas las columnas de un sufijo y sólo en ellas, pues cualquier avance recoge una marca de la columna nueva. La primera columna elegida para iniciar la cadena puede quedar sin marca. La cadena vacía desde el dato en $j$ contribuye a lo sumo cero y para el plano da exactamente cero. Por tanto en la convención $[u,v)$, si
$$
 [u^+,v^-]\subset [u,v)\subset [u^-,v^+],\qquad M=j-i+1,
$$
se tiene
$$
 K[M]\,(u^+,v^-)\le B^{S,{\rm raw}}\le B^{G,{\rm raw}}
 \le B^{F,{\rm raw}}\le\max_{0\le h\le M}K[M-h]\,(u^-,v^+)
$$
con los pesos cerrados de los sufijos, $K[0]=0$. Ningún paso exige que la columna inicial de toda cadena de la semilla reciba una marca.

Las inclusiones de [59, §2] se conservan aun si $u$ o $v$ son marcas, por el paso adicional hacia el interior. Para los reinicios semiabiertos con redondeo a una malla determinista, la malla numerable casi seguramente carece de marcas. Hay una justificación que cubre además todas las alteraciones simultáneas $|r_1|,|r_2|\le R$ de los tiempos. Se toma el intervalo cerrado interior $[u+R+1,v-R-1]$ y el exterior $[u-R-1,v+R+1]$. Para $K,\ell$ grandes son válidos en el compacto y las inclusiones son estrictas en los extremos relevantes. Así se evitan excepciones por puntas aleatorias o por familias de redondeos.

Para las puntas sin cambiar,
$$
 V=v-u=K\ell(t-s)+\tau(y-x),\qquad M=K(t-s)+O(1).
$$
Si $V'=v'-u'$ corresponde a cualquiera de los dos intervalos,
$$
 c_\ell(M-h)+b_\ell V'-\chi(z)
 =-c_\ell h+c_\ell(M-K(t-s))+b_\ell(V'-V).
$$
El resto es $O_R(\sqrt\ell+1)=o(s_K)$ por §4.3. La cancelación exacta de $b_\ell\ell K(t-s)$ impide un costo de orden $\ell$ por redondeo de una fila. Se mantiene aquí $s_K$ como divisor hasta concluir el encierro.

### 7.2. Sufijos con $0\le h\le\sqrt K$

Sea $d=M-h$ y $l=j-d=i-1+h$. Los puntos
$$
 p'=\left((u'-l\ell)/w_K,(l+1/2)/K\right),\qquad
 q'=\left((v'-j\ell)/w_K,(j+1/2)/K\right)
$$
dan exactamente las filas $(l,j]$ y los tiempos $u',v'$ en [58]. Por ejemplo $Ks-l=\{Ks\}+1-h$. La distancia a $z$ es
$$
 O_{\mathcal C,R}\left(|\tau/w_K-1|+(1+h)K^{-2/3}
                  +w_K^{-1}+(1+h)/K\right)=o(1)
$$
uniformemente, incluso si $h$ se elige mirando los relojes. [58, (2)] en un compacto ampliado, la continuidad del paisaje y §7.1 dan
$$
 \frac{K[M-h]\,(u',v')-\chi(z)}{s_K}
   =\mathcal L(z)-c_\ell h/s_K+o_{\mathbb P}(1)                \tag{A.2}
$$
simultáneamente en las puntas y esos $h$. El signo del término con $h$ es negativo. La rama inferior tiene $h=0$ y por tanto converge al paisaje. El extremo superior, restringido a estos $h$, queda mayorado por el mismo paisaje más un error uniforme. Para $h$ cercano a $\sqrt K$ el término $c_\ell h/s_K$ puede divergir, lo que explica la precaución con el divisor.

### 7.3. La cota unitaria de [59, (7)]

Fijemos antes de muestrear la banda de $d\asymp K$ filas, $\mu\asymp\ell$ y $u_0$. En las ventanas de [59, §4] vale
$$
 \lambda'=V'/d=\mu(1+O(d^{-1/3})),\qquad
 z'=(V'-d\mu)/w_d(\mu)=O(1).
$$
Los dos extremos en la carta de $\mu$ caben en un intervalo propio de tamaño fijo. Como $d\le C K\le C\ell^\nu$ y $\mu\asymp\ell$, basta usar un grado fijo mayor con parámetro de crecimiento $\mu$. Tanto $\mu$ como $\lambda'$ están dentro del intervalo de [57] para ese parámetro, con el mismo umbral $m_0(\mu)$. Se elige cualquier apoyo determinista en $\mu$. Por [57, (1)] para ambos valores de forma y para la pendiente en $\mu$, y [43, (4)],
$$
 \frac{d g(\mu)+b_\mu(V'-d\mu)-d g(\lambda')}{s_d(\mu)}
 =\frac{4(z')^2}{(1+\sqrt{\lambda'/\mu})^2}+o(1).
$$
El error es uniforme en desplazamientos acotados. En $d<m_0(\mu)$ se usa la identidad de las tangentes de $a$ sin correctores. En particular el lado izquierdo es acotado por arriba. Esta dirección **requiere** la comparación local de cartas, pues la concavidad en $\mu$ por sí sola sólo da la cota inferior cero. Para el segundo paso sí basta el apoyo global en $\ell$,
$$
 d g(\lambda')\le c_\ell d+b_\ell V'.
$$
Se combina con [58, (3)] en la carta de $\mu$ y $s_d(\mu)\asymp s_K$. La versión con piso domina a la cruda para la parte positiva y la parte positiva es cero en inviabilidad. Resulta [59, (7)] en todo $L^q$ fijo. Las cartas auxiliares de $\lambda'$ sirven sólo en una desigualdad determinista uniforme. No hace falta elegir una rama medible de coeficientes a una pendiente aleatoria.

### 7.4. Sufijos con $h>\sqrt K$, incluido el vacío

Tómese $L=\ell^{1/4}$. Se cubren las filas y los tiempos necesarios, incluyendo una extensión de tamaño $O_{\mathcal C}(K L)+O_R(1)$, por una ventana polinómica. Una unión sobre subintervalos interiores de malla entera de longitud $\ge L/2$ da, salvo fallo $O_A(\ell^{-A})$ para cada $A$, una marca interior en cada intervalo de longitud $L$ de cada fila. En ese evento se pueden anteponer
$$
 r=\lfloor h/2\rfloor,\qquad d=M-h+r=M-\lceil h/2\rceil\asymp_{\mathcal C} K
$$
visitas a las $M-h$ columnas finales, una en cada intervalo anterior de longitud $L$ en la columna correspondiente. También si $h=M$ se obtiene una trayectoria válida. Se omite la ganancia de las $r$ marcas y se mayora la rama por $K[d]\,(u^--rL,v^+)$.

Para cada terna determinista $i,j,h$ se toma la banda de las últimas $d$ columnas y
$$
 u_0=i\ell-rL,\qquad \mu=(M\ell+rL)/d,\qquad u_0+d\mu=(j+1)\ell .
$$
Entonces $\mu\asymp\ell$ y ambas puntas difieren de las nominales en $O_{\mathcal C,R}(w_K)$. Los términos $rL$ se cancelan en esos errores. Importa incorporarlos en la carta, ya que $KL$ podría exceder $w_K$. Se unen $O_{\mathcal C}(K^3)$ ensayos de §7.3 antes de elegir ninguna terna. El exceso en unidades $s_K$ supera $K^{1/12}$ con probabilidad total $\le C_qK^{3-q/12}=o(1)$ para $q>48$. Se aplica la probabilidad marginal de cada ensayo y se suma aparte el fallo de huecos, sin condicionar los relojes a la ausencia de huecos.

La penalización determinista restante es
$$
 c_\ell(h-r)-b_\ell rL-O_R(\sqrt\ell+1)\ge c\sqrt\ell\, h
 \ge c s_K K^{1/6}
$$
para $\ell,K$ suficientemente grandes porque $h-r\ge h/2$, $r\le h/2$, $b_\ell\le2$ y $L=o(\sqrt\ell)$. Domina el exceso $s_K K^{1/12}$. Así todas esas ramas centradas tienden uniformemente a $-\infty$ en unidades $s_K$, en probabilidad. La única unión que cuesta potencias de $\ell$ se hizo en el evento de huecos, con su cola exponencial. El argumento funciona para $K$ de crecimiento arbitrariamente lento.

### 7.5. Ambos signos y una altura original

La norma del paisaje es casi seguramente finita en el compacto. Por §§7.1–7.4, la semilla y el plano quedan encerrados entre dos cantidades que convergen en probabilidad al mismo campo, uniformemente. Por monotonía, el máximo del error absoluto de todo perfil intermedio se alcanza en uno de los dos extremos. Una vez controlado el campo completo se multiplica por $s_K/\sigma\to1$ y se obtiene [59, (2)]. Esto evita pedir una tasa de equivalencia a $\sigma$.

Para la altura en la columna $k$ se trasladan las etiquetas a $0,\ldots,k-1$, se usa $K=k$, $\ell=t/k$, $\tau=w_K$, $\sigma=s_K$, y las puntas $(0,0)$ y $(\ell/w_K,(k-1)/k)$. Éstas corresponden exactamente a $(0,0)$ y $(t,k-1)$ en tiempo físico y etiqueta. El centro de la caja es
$$
 (k-1)g(\ell)+b_\ell\ell=k g(\ell)-c_\ell,\qquad
 c_\ell/s_K\to0,\qquad s_K=\sqrt t\,k^{-1/6}.
$$
La evaluación se acerca a $(0,0;0,1)$ en un compacto fijo. Para cada tiempo determinista no hay marca en él casi seguramente, por lo que vale también la altura por la derecha. La ley puntual es la de §5.1. La diferencia normalizada entre plano y semilla tiende a cero en probabilidad en la ley original de los relojes, porque en el acoplamiento se conserva su ley conjunta por índice. El argumento admite elecciones de $G$ dependientes del ambiente, incluso si su regla de selección depende de las etiquetas. La traslación de los relojes del cálculo puntual sólo necesita las dos alturas extremas.

Si $K=T^{a+o(1)}$ con $0<a<1$ fijo, entonces $\log K/\log\ell\to a/(1-a)$ y basta tomar $\nu>\max(1,a/(1-a))$. Lo mismo vale para $k,t$. Esta conversión no da una cota cuando el cociente de logaritmos puede divergir.

## 8. [60, §1] interpretación del centro y forma física

### 8.1. Escala no entera

La mejora de pendiente ya se probó en §4.3. Para $d=\lfloor K\rfloor$ sea $(\widehat A,\widehat B)$ el par de medias de [55, (3)] si $d\ge m_0$, o $(a(\ell),b(\ell))$ en el rango inferior. La diferencia entre el centro del teorema B y $K\widehat A(t-s)+\widehat B\,\tau(y-x)$, dividida por $\sigma$, está acotada en el compacto por
$$
 C_{\mathcal C}\frac{s_d}{\sigma}\left(\frac Kd+\frac{\tau}{w_d}\right)
 \widetilde e_d=O_{\mathcal C}(\widetilde e_d).
$$
Se conserva $K$ como multiplicador de la altura por fila. En el resultado puntual $d=k$ y sólo se usa la primera coordenada de la receta. La elección de dos medias determina un par canónico, sin elegir de modo coherente calibraciones para distintos grados.

### 8.2. Una pendiente fija y el perfil plano

Sea $M=m$ o $m+1$ y $V=m\lambda$, con $\lambda>1$ fija. Casi seguramente los extremos deterministas no contienen marcas. El peso del plano es exactamente el máximo de cero y los pesos viables de los sufijos sobre $[0,V]$. La cota superior se vio en §7.1 y cada sufijo viable se alcanza iniciando en la primera columna de ese sufijo. La rama $d=M$ con piso cero, dividida por $M$, converge en $L^1$ a $g(\lambda)$ por [56, (2)] con $V/M\to\lambda$.

Para mayorar, se fija $J\ge1$, $D_j=\lceil jM/J\rceil$, $1\le j\le J$. Redondear $d$ hacia arriba a $D_j$ pide $r=D_j-d\le M/J+1$ visitas adicionales en $[-2M/J,0)$. Para $r>0$ el fallo por ese $d$ está acotado por
$$
 \Pr(\Gamma(r,1)\ge2M/J)\le2^r e^{-M/J}\le 2e^{-(1-\log 2)M/J}.
$$
Se unen todos los $d$ antes de elegir el sufijo. En el acierto el plano queda mayorado por el máximo de $J$ pesos $K^0$ en las últimas $D_j$ columnas del intervalo extendido. La contribución al primer momento del plano dividido por $M$ en el fallo se anula por Cauchy–Schwarz, pues el libre de las $M$ columnas domina el plano y §3.1 da momentos uniformes con esa normalización.

Con $J$ fijo, $x_j=j/J$, las variables de la lista divididas por $M$ convergen en $L^1$ a $x_j g((\lambda+2/J)/x_j)$. Esto basta para el máximo finito sin independencia. Por apoyo en $\lambda$,
$$
 x_jg((\lambda+2/J)/x_j)
 \le g(\lambda)-(1-x_j)c_\lambda+2 b_\lambda/J .
$$
Cuando $\lambda$ es suficientemente grande, §4.3 da $c_\lambda>0$. Se obtiene la cota superior al dejar $J\to\infty$ después de $M\to\infty$. La rama inferior y $M/m\to1$ dan [60, (2)]. Esta deducción usa una pendiente fija grande y el signo dado por [57]. El límite físico de [60, (2)] no interviene en la construcción de $g$.

### 8.3. Una comprobación adicional sobre el alcance en pendiente fija

Se puede verificar la restricción sobre el signo con una fórmula más general que se deduce de la misma prueba. Es una consecuencia separada y prescindible para los teoremas. Defínase $g(1)$ por el límite derecho, finito por monotonía y §3.1. Para cada $\lambda>0$ fija, en las mismas convenciones sobre columnas y tiempo,
$$
 \frac{h_F(m\lambda,M)}{M}\longrightarrow
 \max_{0\le x\le \min(1,\lambda)} H_\lambda(x)
 \quad\text{en }L^p,\quad 1\le p<\infty,\qquad
 H_\lambda(x)=
 \begin{cases}
 x\,g(\lambda/x),&x>0,\\
 \lambda,&x=0 .
 \end{cases}                                                \tag{A.3}
$$
La continuidad en cero se sigue de $g(v)/v\to1$ por §4.3. Para la minoración basta usar el sufijo de longitud $\lfloor xM\rfloor$ en cada $0<x<\min(1,\lambda)$ y aproximar el máximo por continuidad. Para la mayoración se repite §8.2 con un descarte previo. Salvo fallo de probabilidad tendiente a cero a $J$ fijo, todo sufijo viable tiene $d/M\le\lambda+1/(2J)$. En efecto en caso contrario la duración disponible es $\le d-M/(2J)$ y la primera cadena de visitas necesita un tiempo de ley $\Gamma(d,1)$. La cota de Chernoff es $\le \exp(-cM/J^2)$ uniformemente en esos $d\le M$, y se unen a lo sumo $M$ posibilidades. Por ejemplo se aplica el parámetro $-1/(2J)$ y $\log(1+u)\ge u-u^2/2$.

Para los $d$ restantes, al redondear hacia arriba a $D_j$ se cumple $x_j\le \lambda+3/(2J)$. Por ello $(\lambda+2/J)/x_j>1$ en toda la lista que queda, incluso cuando $\lambda\le1$. Se aplica [56, (2)] a esa lista finita con $J$ fijo. Para el límite superior al crecer $J$, todo límite de una subsucesión de $x_j$ que realiza un máximo está en $[0,\min(1,\lambda)]$. Si es positivo se usa la continuidad de $g$ con su extensión en uno. Si vale cero se usa $g(v)/v\to1$. Se concluye la cota en probabilidad y los momentos se deducen por el libre de §3.1. Esto prueba (A.3). Para pendientes suficientemente grandes el apoyo de §8.2 fuerza el máximo en $x=1$ y devuelve exactamente [60, (2)]. La fórmula (A.3) no contiene ninguna afirmación sobre fluctuaciones a pendiente fija.

## 9. Medibilidad, acoplamiento y modos de convergencia

### 9.1. [58, §5], [59, §6] y [60, §2]

La proyección boreliana utilizada en el manuscrito da medibilidad de los supremos en la compleción. En particular un conjunto definido por existencia de $z$ en un compacto con error $>a$ es proyección de un conjunto boreliano del producto de los datos con el compacto. Es analítico y universalmente medible. Se incluyen los cambios acotados de tiempos como dos coordenadas compactas adicionales. En los perfiles se reduce exactamente al máximo de los errores de $S,F$ por orden. No hay que proyectar sobre un espacio de todas las elecciones de un perfil por punto.

Para estos campos cabe comprobar incluso la medibilidad boreliana directamente. Fijados el índice y un compacto, sólo se consultan finitas filas en una ventana temporal determinista acotada. Se separa por número de marcas, etiquetas y orden, y se enumeran los tiempos de la lista por funciones borelianas de la configuración. Para cada lista y cada par de índices de filas posibles, fijar qué marcas caen dentro de la caja deja un número finito de condiciones débiles o estrictas en las puntas, los dos desplazamientos y los tiempos de la lista. Lo mismo ocurre con el redondeo de filas. En cada caso el máximo crudo de visitas o la altura extrema de OSBD están determinados por la lista de etiquetas y el orden, incluida la posibilidad de inviabilidad. Para una función continua de comparación $F$ la desigualdad de error $>a$ en una rama finita añade una condición estricta continua en $(F,z)$ sobre el compacto. Las ramas inválidas o no finitas dan error infinito por convención.

Cada desigualdad estricta se escribe como unión numerable de desigualdades cerradas con margen $1/b$, $b$ entero positivo. La proyección de cada conjunto cerrado en este cálculo, tomando como variables libres los tiempos de las marcas y la función continua, es cerrada al eliminar las puntas y desplazamientos por compacidad de su dominio. La unión numerable y la composición con las listas borelianas prueban la afirmación. Así se puede evitar toda suposición de separabilidad de los campos discontinuos con la norma uniforme y también la de que bastaría tomar el supremo en un denso de las puntas crudas.

Las interpolaciones de [58] se construyen en mallas deterministas sobre $\mathbb R^4$, con cero para el valor **centrado y escalado** de cada vértice no admisible o no finito. Son variables en $C(U)$, espacio polaco para la topología localmente uniforme. En un compacto, todos los vértices relevantes se incluyen finalmente en un compacto ampliado de $U$. Allí, fuera del fallo de viabilidad común, la distancia de la interpolación al paisaje se acota por el máximo de los errores en los vértices y el módulo de continuidad del paisaje a la escala de la celda. Esto prueba convergencia en ley en $C(U)$ por agotamiento. También se aproxima en probabilidad el campo crudo en el compacto. Para [59] se aplica el mismo argumento usando el mayor error de semilla y plano. La sustitución por cero en vértices no finitos podría invertir el orden, de modo que el uso del orden se restringe al acierto de finitud común. Con perfiles elegidos mediante información adicional basta comparar las interpolaciones con las de la semilla en la ley original. Se necesitan elecciones medibles sólo en los vértices para afirmar la convergencia en ley de esas interpolaciones.

Para verificar el refuerzo casi seguro, sea $C_j=[-j,j]^4\cap\{t-s\ge1/j\}$ y sea $F_n$ la interpolación de visitas de [58] construida a partir de los relojes originales del índice $n$. Para cada $j$ se registra el escalar $Z_{n,j}$ de [60, (3)], con los errores verdaderos antes de aplicar el tope uno. Por [58, (2)] y el encierro de §7 con $R=j$, $Z_{n,j}\to0$ en probabilidad. Ambos errores se comparan en el mismo acoplamiento con el mismo paisaje. El escalar, que sólo involucra las filas de ese índice, tiene por ello la convergencia indicada bajo su ley original. Una cota por la cola de $\sum_j2^{-j}$ y la convergencia en las primeras coordenadas dan convergencia en probabilidad en el producto. Por Slutsky,
$$
 (F_n,(Z_{n,j})_{j\ge1})\ \Longrightarrow\
 (\mathcal L,0)\qquad\text{en }C(U)\times[0,1]^{\mathbb N}.
$$
Se aplica Skorohod a **esta pareja** y se recuperan las filas por desintegración dada la pareja entera, como en §5.4. Si se usan versiones borelianas de escalares de la compleción, coinciden con los verdaderos supremos casi seguramente después de recuperar las filas, simultáneamente por numerabilidad de $n,j$.

Para cada $j$ el error truncado finalmente es menor que uno y por tanto coincide con el error original, que tiende a cero casi seguramente. Todos los campos son finalmente finitos en $C_j$ en esa realización, simultáneamente en los perfiles y desplazamientos cubiertos. Como todo compacto de $U$ pertenece a algún $C_j$, se obtiene la afirmación para todos ellos sobre un solo evento de probabilidad uno. No se ha exigido convergencia casi segura en una dependencia entre índices fijada de antemano. La ley de todas las filas de cada índice queda preservada.

### 9.2. [60, §3] momentos de las versiones finitas

Sea $\mathcal H^0$ la franja de visitas con $K^0$ en el numerador antes de restar el centro. Para un compacto fijo se toma $l_0$ como en §6.2 y se llama $Y_{n,l}$ al máximo de las normas absolutas de las pruebas de enlaces del nivel $l$ con piso negativo y unidades $s_K$. Por la cuenta de §6.1,
$$
 \|Y_{n,l}\|_k^k\le C_k\delta_l^{-4}\delta_l^{k/3},
 \qquad \sum_{l=l_0}^L\|Y_{n,l}\|_k
 \le C_k\sum_{l\ge l_0}\delta_l^{1/3-4/k}<\infty\quad(k>12).
$$
A diferencia de una mera estimación de probabilidad con $l_0$ fijo, para momentos se conserva el error aleatorio $2\sum_lY_{n,l}$ en el encierro de §6.2. En el evento de viabilidad de todas las cajas y enlaces los pisos coinciden con los crudos. Los valores con piso de la lista finita en $l_0$ tienen momentos uniformes por [58, (3)–(4)]. En el complemento, de probabilidad $O_A(\ell^{-A})$ para toda potencia prefijada, el máximo del valor absoluto de la versión con cero se domina por la cuenta total en la ventana ampliada más el centro en módulo, dividido por $s_K$. Sus momentos crecen a lo sumo polinómicamente en $\ell$. Se usa Cauchy–Schwarz con $A$ mayor según $k,\nu$. Se obtiene así
$$
 \sup_{n\text{ grande}}\left\|\sup_{\mathcal C}|\mathcal H^0|\right\|_p<\infty
 \qquad(1\le p<\infty)
$$
por elección de $k>\max(p,12)$. Esta prueba no intenta poner un piso dentro de una composición.

En OSBD se usa $B_+^G=(\max(0,B^{G,{\rm raw}})-\chi)/\sigma$, diferente de la parte positiva de la variable normalizada. Para controlar la parte negativa basta la rama inferior con piso cero de §7.1. Para la parte positiva de la rama superior con $h\le\sqrt K$ se aplica la cota recién probada de $\mathcal H^0$ en el compacto ampliado de §7.2 y se descarta $-c_\ell h$. No se paga una unión por cada $h$. Para $h>\sqrt K$ sea $E_n$ el evento de ausencia de huecos de §7.4 y sea $W_n$ el máximo de los excesos positivos de esas ramas, con centro $\chi$ y unidades $s_K$. En el evento $E_n$, una superación del nivel $x\ge0$ obliga a algún ensayo de §7.3 a superar $x+cK^{1/6}$. Formalmente,
$$
 \Pr\{E_n,\ W_n>x\}\le C_q K^3(x+cK^{1/6})^{-q}.
$$
Esta lectura como intersección evita cualquier hipótesis de que la ley de una franja sea invariante al condicionar en los huecos. Aun como probabilidad condicional basta dividir por $\Pr(E_n)\ge1/2$ para $n$ grande. Al integrar,
$$
 \mathbb E[{\bf1}_{E_n}W_n^k]
 \le C_{q,k}K^{3+(k-q)/6}\int_0^\infty y^{k-1}(1+y)^{-q}\,dy
 \longrightarrow0 \quad(q>k+18).
$$
En $E_n^c$ bastan las cuentas y los centros como antes. Se ha probado acotación de momentos de todo orden fijo para la norma de $B_+^G$ uniforme en los perfiles. Cambiar a $\sigma\sim s_K$ preserva la cota.

En el acierto de viabilidad de las visitas de todas las cajas interiores la altura de la semilla es no negativa, por lo que el piso cero deja todas las alturas iguales a las crudas. Se tiene entonces convergencia en probabilidad en cualquiera de los dos acoplamientos de [59] y [60]. La norma del paisaje tiene momentos de todo orden por Fatou en una subsucesión de convergencia casi segura, o por DOV en el compacto. La integrabilidad uniforme a orden $p$ se obtiene aumentando el orden del momento. Esto prueba [60, (4)]. Para la sucesión móvil de puntos del resultado puntual se incluye toda su cola y el límite en un compacto fijo. La continuidad del paisaje y su norma integrable a orden mayor permiten pasar en $L^p$ a la evaluación límite.

### 9.3. [60, §4] cadenas casi óptimas

Sea $h$ el número de columnas de la caja estrictamente anteriores a la columna de la primera marca recogida. Ello incluye la columna inicial si la cadena avanza desde ella sin recoger una marca allí. Para la cadena vacía se toma $h=M$. El valor inicial de cualquier cadena admisible es $\le0$. Su valor queda mayorado por el peso correspondiente del sufijo exterior y el óptimo de su propio perfil queda minorado por las visitas completas interiores. Para $\varepsilon K^{1/3}\le h\le\sqrt K$, al aplicar (A.2) de §7.2 a ambas ramas el paisaje se cancela y la brecha dividida por $s_K$ queda minorada por
$$
 \varepsilon c_\ell/\sqrt\ell-o_{\mathbb P}(1)
 =\varepsilon-o_{\mathbb P}(1).
$$
Para $h>\sqrt K$ la brecha tiende uniformemente a infinito en probabilidad por §7.4 y la tensión del extremo inferior. En particular, con probabilidad tendiente a uno la brecha es al menos $\varepsilon s_K/2$ para todas las cadenas indicadas, los reinicios del compacto y los perfiles. Esto implica el enunciado para toda $\eta_K\ge0$ determinista con $\eta_K\to0$, aun usando la desigualdad no estricta en la definición de casi óptima.

Hay también una reducción finita para medir la posible existencia de una cadena de este tipo en algún perfil. En una caja fija sea $N_r$ el máximo número de marcas de una cadena iniciada en $r$ y terminada en $j$, con $-\infty$ si no hay ninguna. Sean $G_r$ los datos en las columnas de la caja. El óptimo es $\max_r(G_r+N_r)$. Para una cadena determinada iniciada en $r$, admisible con $G_r$ finito y de $m'$ marcas, la brecha es al menos
$$
 \max(N_r-m', N_i-G_r-m')\ge\max(N_i,N_r)-m' .
$$
Se alcanza el último término con el perfil de valor cero en $i,r$ y $-\infty$ en las demás columnas. Por tanto para cada cadena basta ensayar ese perfil. Se pueden enumerar las cadenas mediante las mismas listas finitas de §9.1. La prueba del límite usa el encierro uniforme más sencillo, sin necesidad de seleccionar una cadena o un perfil óptimos de forma medible.

## 10. Pruebas de alcance y advertencias de lectura

Busqué en particular las siguientes versiones más fuertes, que las estimaciones revisadas evitan.

* **Momentos de los crudos.** Para la semilla y más de una columna, que falten todas las marcas en la última columna tiene probabilidad $e^{-V}>0$ y deja la altura en $-\infty$. Incluso perfiles de valores finitos pueden dar divergencia de momentos a la escala anunciada. Tómese $t=k^2$, $K=k$, $\ell=k$, $G(1)=0$ y $G(r)=-\exp(r^3)$ para $r>1$. Cuando no hay marcas en la última columna, de probabilidad $e^{-k^2}$, la altura sigue siendo $-\exp(k^3)$. El momento absoluto de orden $p\ge1$ de la variable centrada y normalizada es al menos $e^{-k^2}\exp(pk^3)/s_K^p$, que diverge. Esta secuencia sí satisface el teorema puntual en ley. Aplicar el piso antes del centrado evita este problema sin alterar el plano.
* **Cambio de escala conservando un centro inadecuado.** Si $\tau=w_K(1+\ell^{-1/4})$, reemplazar sólo en el centro $\tau$ por $w_K$ produce para $y-x=1$ una diferencia normalizada $\sim2\ell^{1/4}K^{1/3}$. En la receta de medias, reemplazar también el multiplicador $K$ por $\lfloor K\rfloor$ cuesta del orden de $\ell/s_K$ si la parte fraccionaria vale $1/2$ y $t-s=1$. Por ejemplo diverge para $\ell=m$, $K=m+1/2$. Las fórmulas de [59, (1)] y [60, §1] conservan los multiplicadores exactos.
* **Un tiempo de escala microscópica.** Si se deja que $t-s$ sea $1/(2K)$ con $s=0$, [58] da $i=j$ y valor no finito. El enunciado uniforme es sobre compactos fijos de $U$, separados de la diagonal. La malla de enlaces se detiene antes de esa dificultad y cierra con las pruebas de punta móvil de §6.
* **Convergencia casi segura sin elegir el acoplamiento.** Si se toman realizaciones independientes entre índices, las evaluaciones puntuales son independientes con límite no degenerado. Dos subsucesiones disjuntas por pares tienen como límite conjunto dos copias independientes de ese límite. Su diferencia no converge en probabilidad a cero. Por tanto no hay convergencia casi segura a una misma variable en esa realización. [60] permite modificar la dependencia entre índices y conserva la ley completa de cada índice.
* **Selección después de mirar el ambiente.** La independencia de bloques en [57] sólo se aplica a listas de posiciones deterministas antes de tomar máximos. La de [58] se verifica en bandas de filas disjuntas antes de extender los argumentos. La de [59] no se requiere entre un sufijo óptimo y sus visitas añadidas. El orden y la malla en la misma realización cubren todos los reinicios y perfiles. Los campos son de cajas reiniciadas y el perfil de cada una se mide desde su primera columna. No se deduce aquí la convergencia de una evolución global desde todo dato macroscópico del punto fijo.

**Conclusión.** Para la transferencia bastan el ensayo básico, los centros y los momentos de franjas en compactos indicados al comienzo, con la estimación gruesa de [44] en duraciones alejadas. El paso de las franjas al campo usa la caracterización de DZ para la dependencia conjunta, la concatenación cruda para el encierro y el signo de $c_\ell$ para los dos extremos de OSBD. El fortalecimiento de [60] es compatible con ese orden. Las advertencias anteriores delimitan los enunciados y no exigen recortar el rango $0<a<1$ fijo.
