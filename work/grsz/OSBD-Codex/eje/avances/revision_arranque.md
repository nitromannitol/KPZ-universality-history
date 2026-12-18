# Revisión de la base elemental y de la bisección en franjas cortas

**13 de diciembre de 2026. Dictamen favorable.** Verifiqué directamente las dos versiones nuevas.

* [44, (4)–(9), incluidos (4a) y (6a)–(6c)](44_base_de_la_induccion.md), SHA-256 6534cdb4576aed83a36fa33d0016e934ebc528bee068b0d8182ba16fefc10aee.
* [46, §§1–5, en particular el último párrafo del §3](46_tubos_y_cortes.md), SHA-256 06194ba0dadb2fef4f29715ae32be2e66630decdefd492f985434cffa15759d4.

No encontré una implicación inválida. Las dos pruebas cubren los usos posteriores sin la comparación de ahorro colectivo de [25], las cotas del libre de [08] ni el lema de cortes casi óptimos (R6) de la revisión anterior. En §5 verifico la bisección corta a partir de la nueva comparación en ventanas unitarias y obtengo una cola más fuerte con una excepción arbitraria en $\ell$. En §7 doy una simplificación opcional del arranque.

## 1. Alcance y acoplamiento por filas

Se fijan de antemano los grados polinómicos que acotan las ventanas de tiempo físico y los índices de filas, y los factores de comparabilidad de las pendientes con $\ell$. La ley gráfica es la de Poisson de tasa uno en filas independientes, con puntas cerradas y sin coincidencias de tiempos entre filas, simultáneamente casi seguro. En [44, (4)] se consideran intervalos de duración no negativa. Para alturas por debajo de $m_0$ se usa la construcción en el intervalo físico abarcador. No se necesita que todas las parejas formales de argumentos de una ventana de diámetro $R_e$ den tiempos ordenados cuando, por ejemplo, $d=1$.

Tomo explícitamente $Z=N-1$ con $N\sim{\rm Pois}(1)$. La ley de $J$ de [44, §3] suma uno porque $\sum_{j\ge0}(j+1)p_j=\mathbb E N$. La probabilidad de terminar en $j\ge0$ es $p_j$, incluyendo el caso $J=0$ de tiempo nulo. El resto de la masa termina en $-1$. La media del tiempo es $\mathbb E J=\mathbb E[N(N-1)]=1$. El tiempo de salida de $(-1,j)$ es dominado por el de un intervalo simétrico de radio $1+j$, que tiene momentos de todo orden por escalamiento y una cola geométrica a escala $(1+j)^2$. La independencia de los umbrales y Markov fuerte permiten iterar aun si algunos tiempos son cero.

Con $T=\ell^{21/20}\log^2\ell$ y $n=\lceil T+4\rceil$, la probabilidad de un error de reloj mayor que $\ell^{56/100}$ en los primeros $n$ pasos de alguna de las $m_b$ filas está acotada por
$$
 C_q m_b n^{q+1}\ell^{-112q/100}
 \le C'_q\ell^{11/10-7q/100}(\log\ell)^{2q+2}.
$$
Se toma $q$ después de la potencia de fallo. En el movimiento ordinario, la oscilación sobre pares de distancia $\le\ell^{56/100}$ hasta $2n$ supera $C\ell^{31/100}$ con probabilidad acotada por un polinomio por $\exp(-c\ell^{6/100})$, usando reflexión en intervalos solapados. Las cuentas de los intervalos unitarios se controlan por Chernoff. Al colocar las marcas condicionalmente a las cuentas se obtienen los relojes correctos. Se comparan ambos límites del acumulado con la referencia con deriva. Para cada partición monótona se suman dos errores por fila. La cuenta cerrada usa el límite izquierdo en la punta inicial y el derecho en la final, también para un tramo degenerado. En el libre se admiten filas sin marca y el máximo sobre particiones coincide con el máximo sobre cadenas. Resulta [44, (4)] en toda esta longitud, simultáneamente sobre los subintervalos.

Esta construcción admite una ventana fija trasladada. Para trasladar **la desigualdad en la ley de Poisson** a numerosas cajas se pueden usar acoplamientos distintos, transferir la probabilidad de cada ensayo determinista y después unir los fallos de los relojes.

## 2. Pérdida de visitas y comparación en la base

Con $L=C'_A\log\ell$, cada intervalo de longitud $L$ contiene en su interior uno de extremos enteros y longitud $\ge L-2$. El fallo de ocupación para éste cuesta $\le e^{2-L}$. Cada intervalo de longitud $\le dL$ cabe en uno de extremos enteros y longitud $\le dL+2$. El fallo del tope $C dL$ cuesta $\le e^{-c dL}$ eligiendo $C$ grande. Se amplía la ventana por dos unidades y se suma sobre extremos enteros, filas y $1\le d\le m_b$. Queda un evento de probabilidad $1-O_A(\ell^{-A})$ para todos los cortes reales, aun elegidos con los relojes.

Para $V\asymp d\ell$ y $\ell$ grande, $1-dL/V>0$. La modificación de [44, (4a)] satisface
$$
 t'_i-t_i=L\big(i-d(t_i-u)/V\big),\qquad
 t'_i-t'_{i-1}=L+(1-dL/V)(t_i-t_{i-1}).
$$
Fija las puntas y garantiza al menos una marca interior por fila. Lo perdido en cada fila está contenido en dos intervalos cerrados de longitudes $\le dL$, aunque un corte original sea una marca. Se obtiene (4a) con pérdida $O_A(d^2\log\ell)$. Los costos respectivos de (4) y (4a), en unidades $\sqrt\ell\,d^{1/3}$, son a lo sumo
$$
 C\ell^{-19/100+1/30},\qquad C_A\ell^{-1/2+1/12}\log\ell.
$$
Ambos son $o(\ell^{-1/8})$. Para $m_0\le d\le m_b$, las duraciones de [44, (3)] con $|x-y|\le R_e$ son comparables con $d\ell$. En el fallo de la comparación se acotan las normas por las cuentas, el piso y las oscilaciones brownianas, con momentos de orden fijo a lo sumo polinómicos en $\ell$. Aumentando $A$ y usando Cauchy–Schwarz se recupera [44, (5)] también en cada $L^q$ fijo, con la constante indicada.

## 3. La tangente simultánea a toda duración

Por [Dauvergne, Ortmann y Virág, Teorema 1.3, pp. 3–4](https://arxiv.org/pdf/1812.00309v7#page=3), el error del núcleo de [28, (1)] con respecto a la hoja en un compacto fijo admite momentos exponenciales estirados de potencia $3/2$ uniformemente para alturas suficientemente grandes. La [Proposición 10.6, p. 58](https://arxiv.org/pdf/1812.00309v7#page=58) acota el paisaje con parábola agregada, suficiente en tiempo uno en dicho compacto. Se obtiene en particular la cola $C\exp(-c h^{3/2})$ para $d^{1/6}|L_d^B(0,1)-2\sqrt d|$ a nivel $h\ge1$. En las alturas acotadas se usan las oscilaciones en $[0,1]$ de las finitas filas, con cola gaussiana.

Para cada banda y dos puntas enteras fijas a distancia $v\le T+2$, se aplica §1 y se usa la ley $\sqrt v L_d^B(0,1)$ tras quitar la deriva. Para $v=0$ los enteros fijos carecen de marcas casi seguramente. Un umbral polilogarítmico en la cola anterior paga cualquier potencia prefijada de fallo en la unión polinómica sobre bandas y puntas. Esto da (6c) como evento de los relojes. Para $v\le T$ real, el redondeo exterior para la cota alta y el interior para la baja en duración comparable cambian $F_d(v)=v+2\sqrt{dv}$ a lo sumo en $2+2\sqrt{2d}$. El término dependiente de $\sqrt v$ cambia a lo sumo en $K_{\log}\sqrt2\,d^{-1/6}$. Para la cota baja se puede redondear sólo el libre y aplicar (4a) en el intervalo real.

La tangente $\mathcal T_{d,\theta}(v)=v+d\sqrt\theta+v/\sqrt\theta$ excede $F_d(v)$ en $\sqrt\theta\,d(\sqrt x-1)^2$ con $x=v/(\theta d)$. Para cualquier $K_{\log}\ge0$,
$$
 K_{\log} d^{1/3}\sqrt x
 \le K_{\log} d^{1/3}+\tfrac12 d(\sqrt x-1)^2
                          +\tfrac12 K_{\log}^2 d^{-1/3}.
$$
Al multiplicar por $\sqrt\theta$ queda la mitad de la pérdida para (6a). En $v/d\asymp\ell$ se tiene directamente (6b), pues $v\le T$ eventualmente y los restantes errores se absorben por §2.

Para $v>T$ se usa la unión determinista sobre los intervalos de una sola fila redondeados al exterior. Sumando sobre las duraciones $v_i\ge0$ de todas las filas de cualquier partición, $\sum_i\sqrt{v_i}\le\sqrt{dv}$. La cota de exceso sobre $v$ dividida por $v/\sqrt\theta$ es
$$
 O_A\left(\sqrt{\theta d\log\ell/v}
              +\sqrt\theta\,d\log\ell/v\right)=o(1)
$$
por $v/(\theta d)\ge c'\log^2\ell$. La tangente menos media pérdida es $\ge v+v/(2\sqrt\theta)$, lo que prueba (6a) en el rango largo. La pendiente se puede escoger después del evento simultáneo porque sólo interviene en las desigualdades deterministas de esta cuenta.

## 4. Los cuatro ensayos y la cota gruesa en todas las alturas

En [44, §4] los cuadrados unitarios trasladados a su pendiente propia tienen error browniano con todos los momentos en un compacto común. El resto de Taylor en la carta original cuesta $O(R_e^3m_0^{-1/3})=o(1)$. Para localizar la trayectoria browniana, el [Lema 9.3 de DOV, p. 47](https://arxiv.org/pdf/1812.00309v7#page=47) controla el conjunto de **todos** los máximos de la suma de dos líneas superiores independientes, invirtiendo el tiempo del segundo bloque. En un corte tras $a$ de $d$ filas y duración $V$ se usa la fracción $a/d$ y se multiplican las abscisas por $V$. Para $V\asymp\lambda d$ la escala de desviación es a lo sumo $C\lambda d^{2/3}$. El [Lema 3.6, p. 20](https://arxiv.org/pdf/1812.00309v7#page=20) da el orden para encerrar las puntas seleccionadas entre ensayos de malla. La suma en niveles de [44, §4] converge porque la cola en el nivel $k$ tiene exponente $-c r^{3/4}(k+1)^{3/2}$ frente al factor $O((1+r)^2 2^{7k/3})$. El costo de un nodo detenido dividido por $r w_m$ es $O(r^2(1+\log m)^6m^{-2/3})$, acotado hasta $r=m^{1/12}$. Así se dispone del acoplamiento de restricciones para la referencia.

En [44, §5] se toma $\zeta=1/(100(h+1))$. El costo $\le6\ell^{-1/8}$ por (5) da las pruebas fuertes para $D<\ell^\zeta$, pues $1/500+\zeta h<1/8$. En (S) se pagan la muestra común y dos copias con acoplamientos independientes. Para $D\ge\ell^\zeta$, la unión de $O(R_e^2)$ cuadrados unitarios queda cubierta aumentando el orden de momento según $\zeta>0$ fijo. Se tiene la cota de norma $D/4$ con fallo arbitrario en ambas leyes. Para las visitas, si $1\le j<m$ y un óptimo corta tras tiempo $v$, se aplica (6b) a la raíz y (6a) a sus dos partes, con $\theta=V/m$ común y los tiempos elegidos. Como $\mathcal T_{m,\theta}(V)=F_m(V)$,
$$
 \frac{(\sqrt v-\sqrt{\theta j})^2}{\sqrt\theta}
     \le K_{\log}\sqrt\ell\,m^{1/3},\qquad
 |v-j\theta|\le K'_{\log}\ell m^{2/3}.
$$
La última cota usa $\sqrt v+\sqrt{\theta j}\le2\sqrt V$. Vale simultáneamente incluso para duraciones de un trozo muy cortas. Agregar $O(\ell)$ cubre los intervalos horizontales de cada fila. Como $\sqrt D\ge\ell^{\zeta/2}$, el margen de los tubos de [44, §5] domina ese costo. Los haces de rectas mantienen el orden en cada fila por interpolación, de modo que las dos copias completadas son independientes. Para obtener igualdad de restricciones se necesitan las contenciones tanto en la muestra común como en las dos copias. La cota de norma descarta además los cruces. En los fallos la resta del valor determinista parabólico, igual en las versiones común y separada, permite Cauchy–Schwarz uniformemente en umbral y perfiles. El precio requerido es al menos una constante por $\ell^{-1/500-2h/10000}$, absorbible por una potencia de fallo suficientemente alta.

Para [44, §6], si $m>m_b$, las $\lceil m/m_b\rceil$ partes equilibradas tienen tamaños $d_i\in[m_b/3,m_b]$ para $\ell$ grande. La función $(\sqrt x-1)^2$ es convexa también en $x=0$. Aplicar Jensen con pesos $d_i/m$ a (6a) en los cortes escogidos por la cadena conserva la pérdida global. Para la cota baja los tiempos proporcionales hacen aditiva la forma $F_{d_i}$ y permiten concatenar (6b). En ambos casos
$$
 \frac{K_{\log}}m\sum_i d_i^{1/3}
       \le C K_{\log}m_b^{-2/3}=o(\ell^{-1/200}).
$$
Para $m\le m_b$ basta el término polilogarítmico en unidades $s_m$. Al cambiar de tangente bajo (7) se usa $|x-1|\le1+2(\sqrt x-1)^2$ y se absorbe parte de la pérdida. Esto verifica (8)–(9). En el borde de pendiente relativa $c r_0$, con $r_0=\ell^{-1/1000}$ y $c>0$ fijo, se tiene $\ell^{-1/200}=o(r_0^2)$ y $r_0^2 m^{2/3}$ domina cualquier polilogaritmo desde $m_0$.

## 5. Bisección corta de [46, §3] en las nuevas versiones

Sea $d_*=\lceil\ell^{1/200}\rceil$ y $d_{**}=\lceil\ell^{1/100}\rceil$. Fijemos $d_*\le l\le m_b$, $\lambda\asymp\ell$ y puntas deterministas de duración $l\lambda$. Escribamos $l_1=\lfloor l/2\rfloor$, $l_2=l-l_1$, y para el corte de desplazamiento $z$,
$$
 V_i(z)=\lambda l_i\pm 2\lambda l^{2/3}z,\qquad
 x_i(z)=V_i(z)/(\lambda l_i)
$$
con el signo positivo en la primera parte. En el rango factible $0\le x_i\le3$ y $|z|\le l^{1/3}/2$. Sea $G(z)$ la suma de los dos pesos crudos en esos intervalos, menos la suma de las dos tangentes de $\lambda$, dividida por $s_l$. Se mantiene $-\infty$ en la inviabilidad de alguna pieza. El centro total es constante en $z$.

**Zona de duraciones comparables.** Por ejemplo $c_1=1/20$ asegura $1/2\le x_i\le3/2$ en $|z|\le c_1l^{1/3}$. En un intervalo de longitud $\le1$ de esta zona elijamos $z_0$ determinista dentro del intervalo y $\mu_i=V_i(z_0)/l_i$. Las coordenadas propias en la carta trasladada de $\mu_i$ tienen módulo acotado por una constante, pues
$$
 \frac{w_l(\lambda)}{w_{l_i}(\mu_i)}
      =\frac{\lambda}{\mu_i}\left(\frac l{l_i}\right)^{2/3}.
$$
Se traslada la punta inicial de la segunda pieza por la posición del corte de $z_0$. La ventana física completa cabe en longitud $C\ell^{21/20}$. Los dos errores de §2 divididos por $s_l$ son $o(1)$. En consecuencia se pueden transferir ensayos de probabilidad en **cada intervalo determinista** con esa tolerancia y fallo $O_A(\ell^{-A})$. Basta tomar allí una copia de las filas brownianas. Las mitades tienen por lo menos $d_*/3\to\infty$ filas, de modo que se aplica la cota en compacto de §3 aun cuando $l_i<m_0$.

El signo de la resta de tangentes se verifica mediante
$$
 \frac{\mathcal T_{l_i,\lambda}(V_i)-F_{l_i}(V_i)}{s_l}
   =\frac{4(l/l_i)z^2}{(1+\sqrt{x_i})^2}\ge c z^2,\qquad
 \frac{\mathcal T_{l_i,\mu_i}(V_i)-F_{l_i}(V_i)}{s_l}
   =\frac{4(l/l_i)(\lambda/\mu_i)^{3/2}(z-z_0)^2}
            {(1+\sqrt{V_i/(\mu_i l_i)})^2}\le C .
$$
El primero se resta, el segundo se agrega al peso centrado en $\mu_i$. Para el intervalo $I$ resulta, con $h\ge1$,
$$
 \Pr\{\sup_{z\in I}(G(z)+c z^2)>C+h\}
    \le C e^{-c' h^{3/2}}+O_A(\ell^{-A}).
$$
Por la misma comparación en el corte recto, $\Pr\{G(0)<-C-h\}$ tiene esa cota, incluida la inviabilidad. Aquí se usa (4a) en duraciones comparables. Para ambas transferencias basta que el error de aproximación normalizado sea $\le1$ tomando $\ell$ grande según $A$.

**Zona restante.** La desigualdad inferior de la primera fracción sigue siendo válida hasta $x_i=0$. El libre domina las visitas, así que (6a) da $G(z)\le-c z^2+K_{\log}$ simultáneamente. Como $z^2\ge c_1^2 l^{2/3}\ge c_1^2\ell^{1/300}$, se reduce $c$ para obtener $G(z)\le-c z^2$ salvo fallo arbitrario. Aquí no se usa aproximación inferior en subintervalos de duración casi nula.

**Comparación con el testigo.** Para $r$ grande se separa $G(0)<-c r^2/2$. En el complemento un óptimo con $|z|>r$ debe satisfacer $G(z)+c z^2\ge c z^2/2$. Esto descarta la zona restante. En las dos mitades de la primera zona se suma sobre intervalos $j\le|z|\le j+1$ a partir de $j=\lfloor r\rfloor$. El costo es a lo sumo $C\sum_{j\ge\lfloor r\rfloor}\exp(-c' j^3)$ más el fallo de una unión de $O(l^{1/3})$ ensayos. Aumentando previamente la potencia de fallo resulta para toda $A$ fija
$$
 \Pr\{\text{algún óptimo tiene }|z|>r\}
            \le C e^{-c r^3}+O_A(\ell^{-A}),\qquad r\ge1.
                                                               \tag{R1}
$$
Para $r$ acotado se amplía $C$. Hasta $r\le l^{1/3}/2\le\ell^{1/60}$ se absorbe la excepción en $C_q r^{-q}$ para cada $q$ fijo. Más allá el evento es vacío. Así queda probado [46, (2)] en este rango sin utilizar una afirmación sobre posiciones de cortes casi óptimos de la referencia.

## 6. Paso a las demás alturas y usos posteriores

* En [45, §2] la parte de la base hasta $u=r_0^2d^{2/3}$ puede exceder el diámetro $R_e$. Permanece en duración comparable y longitud física $\le C\ell d$, suficiente para §§1–2. Más allá se emplea [44, (8)–(9)] en una ventana polinómica hasta el tope de [45, §2]. En [45, §3] los cortes remotos están cubiertos por (8), incluidos los casos de duración pequeña de alguna pieza. En los dos extremos variables de [45, §4] sigue disponible (5).
* Para $l>m_b$ en [46, §3] se usan [44, (7)–(8)], [45, (2)] de las mitades y [43, (3), (12)] de alturas menores. La cuenta de tangentes de [45, (6)] corresponde a la de §5 de este dictamen con el error adicional de los correctores. La pendiente del padre puede estar fuera de $J_l$, pero las de las mitades pertenecen a $J_{l_i}$ en la zona local por el margen $\log(l/l_i)\ell r_0$. En la zona lejana $|z|\ge10^{-3}r_0l^{1/3}$ se absorben el error grueso de (8) y el cambio de centro $O(e_{l_2}(1+|z|))$ frente a $z^2$. La comparación del testigo y la suma en intervalos de §5 funcionan con momentos altos, dando una cota $C_p r^{1-2p}$ más fallos arbitrarios antes de elegir $p$.
* En [46, §4] las pruebas de las mallas preceden a la selección de las trayectorias. El orden de §2 de esa nota es válido para cortes cerrados porque mínimo y máximo coordenados preservan las visitas y la suma de cuentas. El error relativo en pendientes de la bisección de nivel $k$ está acotado por $C r 2^{\beta k}l^{-1/3}=O(\ell^{1/10000+10^{-5}-1/600})=o(r_0)$ mientras $l\ge d_*$. Los redondeos conservan el margen y la suma de fallos converge para $p\beta>7/3$ con $p$ suficientemente grande según la potencia deseada de $r^{-1}$. En los nodos terminales se usa $d_*\le C d_{**}^{2/3}$. Para las dos filas interiores de [46, (4)] es suficiente la segunda prueba de su §5. Se amplía la malla a todas las puntas y se paga $R^2$ aumentando $p$ en el fallo con radio $rR^{\chi'}$. La cota $rR^{\chi'}\le\ell^{1/10000}$ sigue vigente.
* [47, §2] usa (4) de [46] para cortes cerca de las puntas. [48, §2] y [50, §2] pueden reunir pesos crudos con (1) de [46], el orden y la viabilidad simultánea. [49, §§1–4] y [51, §§3–4] requieren el acoplamiento a **todos** los niveles, que suministra [46, §5] con la nueva bisección, también para listas finitas de rectángulos separados pagando la unión. Los rectángulos se fijan antes de observar las piezas acopladas. Así [52, §1], [53, §§2–3] y [54, §§2–4] conservan sus entradas de una ley y [55, §3] su base. El argumento de [44, §5] para $D\ge\ell^\zeta$, por sí solo, no cubriría los niveles crecientes más lentos.
* La cota de [44, (8)] en [57, §2] se usa sólo hasta el tope polinómico $\ell^{\nu+6}$. Para el horizonte infinito esa nota hace una cuenta aparte. La comparación de [58, §2] para $d<m_0$ sigue de §§1–2 con $d\to\infty$, y la viabilidad simultánea de sus enlaces de §4 usa [44, §2]. Esto cubre la entrada de momentos de [59, §4] también con $\mu\asymp\ell$ como parámetro de crecimiento y un grado polinómico fijo ampliado. No se usó el costo $C\ell^{1/50}$ de la versión sustituida.

## 7. Opción de organización para el manuscrito

Se puede obtener el paso fuerte en la base sin distinguir dos rangos de $D$. En $m_0\le d\le m_b$, la bisección de §5 de este dictamen y la construcción de [46, §§4–5] usan únicamente [44, §§2–4.1]. En efecto todos los nodos internos tienen alturas entre $d_*$ y $m_b$. En ese rango el argumento que da (R1) prescinde de las hipótesis inductivas de [45]. Por ello se puede establecer el acoplamiento de [39, §2] en toda la base antes de [44, §5]. La norma de una sola ley a todo nivel sale de (5) en momentos y [44, §4].

Con $H\ge4h+4$, para cada uno de los costos fuertes $E$ se tienen simultáneamente la cota $6\ell^{-1/8}$ de [44, §5] y la cota de [39, (9)]. Por la media geométrica,
$$
 E\le C \ell^{-1/16} R^{\rho_0/2}
                    (1+D/R^{\rho_0})^{-H/4}
   \le e_d R^p(1+D/R^\rho)^{-h}
$$
para $\ell$ grande, pues $\rho_0\le\rho$, $p\ge1$ y $e_d\ge\ell^{-1/500}$. La potencia adicional de fallo se pide sólo en la base. Este orden alternativo evita repetir una localización de visitas en tubos grandes. El argumento actual de [44, §5] ya es suficiente para su enunciado.
