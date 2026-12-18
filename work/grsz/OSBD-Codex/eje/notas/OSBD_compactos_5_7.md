# OSBD y la convergencia en compactos

El paso del defecto puntual al campo con centrado corregido

PROBABILIDAD · NOTA DE TRABAJO · 11 DE DICIEMBRE DE 2026

[Índice de las notas](00_Indice_OSBD.md)

---

**Resultado.**

Tomamos los resultados puntuales de [4] como lemas. Mostramos que el paso a la topología uniforme sobre compactos conserva el rango $0<a<5/7$. La cota inferior uniforme para la altura llega incluso a $0<a<3/4$ y sólo usa el signo más sencillo de [4]. El argumento es para el campo reiniciado, simultáneamente en los dos extremos y en los perfiles entre semilla y plano.

Sean $T=T_n\to\infty$, $K=K_n=T^{a+o(1)}\in\mathbb{N}$ y, como en [M, (14.5)–(14.6)],

$$
\ell=T/K,\quad D=\sqrt\ell,\quad Q=K^2/T,\quad
 \beta=1+\ell^{-1/2},\quad \sigma=\sqrt T K^{-1/6}\beta^{2/3},
 \quad\tau=2T K^{-1/3}\beta^{1/3}.
$$

Para $z=(p,q)=(x,s;y,t)\in\mathcal{U}=\{s<t\}\subset\mathbb{R}^4$, ponemos $h=t-s$, $\zeta=y-x$ y

$$
\Psi_n(x,s)=(Ts+\tau x,\lfloor Ks\rfloor),\qquad
 \chi_n(z)=(T+2\sqrt{TK})h+\beta\tau\zeta .
$$

En los mismos relojes, $P^{\mathrm{raw}}$ es el máximo libre y $B^{G,{\mathrm{raw}}}$ la altura reiniciada con perfil trasladado $S\le G\le F$, evaluados entre $\Psi_n(p)$ y $\Psi_n(q)$. Escribimos $\kappa=\kappa_\infty$ para la constante de Palm de [L]. Definimos

$$
P_n=\frac{P^{\mathrm{raw}}-\chi_n}{\sigma},\qquad
 \widehat\chi_n=\chi_n-\kappa Q h,\qquad
 \widehat{B}_n^G=\frac{B^{G,{\mathrm{raw}}}-\widehat\chi_n}{\sigma}.
$$

**Teorema de transferencia.**

Para todo compacto $\mathcal{C}\subset\mathcal{U}$ se tiene

$$
\sup_{z\in\mathcal{C}}\sup_{S\le G\le F}(P_n(z)-\widehat{B}_n^G(z))_+
       \xrightarrow{\mathbb{P}} 0 \qquad (0<a<3/4), \tag{1}
$$

<a id="eq-2"></a>

$$
\sup_{z\in\mathcal{C}}\sup_{S\le G\le F}|P_n(z)-\widehat{B}_n^G(z)|
       \xrightarrow{\mathbb{P}} 0 \qquad (0<a<5/7). \tag{2}
$$

Por [M, Prop. 14.14], en el acoplamiento del campo libre se sigue para $0<a<5/7$

$$
\boxed{\quad
 \sup_{S\le G\le F}\ \sup_{z\in\mathcal{C}}|\widehat{B}_n^G(z)-\mathcal{L}(z)|\xrightarrow{\mathbb{P}}0 .
 \quad} \tag{3}
$$

En el entorno original esto da convergencia en ley en la topología localmente uniforme. El acoplamiento gráfico por sí solo ya da (1) y (2).

**Idea de la prueba.**

La semilla es superaditiva. Los conectores dirigidos hacia el interior dan el piso y los dirigidos hacia el exterior dan el techo. Ambos requieren la misma cota de cola inferior. La corrección $-\kappa Qh$ es aditiva, aun cuando $Q/\sigma$ diverja.

<a id="sec-1"></a>

## 1. La única entrada de un punto que hace falta en las escalas pequeñas

Para $d\ge1$ cambios de fila y duración física $V=d\lambda$, escribimos $m=d+1$, $\ell'=V/m$ y $B(d,\lambda)$ para la altura semilla sin centrar. Sus relojes se usan en un intervalo semiabierto $[u,u+V)$. Sean

$$
c(d,\lambda)=d(\lambda+2\sqrt\lambda-\kappa/\lambda),\qquad
 s_d(\lambda)=\sqrt\lambda\,d^{1/3}.
$$

Se cuenta el número de cambios en $c$, de modo que al partir $d$ a pendiente fija la suma de los centros es exacta. El centro puntual para $m$ filas difiere en

$$
\left|V+2\sqrt{Vm}-\kappa m^2/V-c(d,\lambda)\right|
 \le C(\sqrt\lambda+1/\lambda). \tag{4}
$$

Si $d\to\infty$ este error es $o(s_d(\lambda))$.

**Lema.**

Fijados $A>1$ y $0<a<3/4$, para $1\le d\le AK$ y $\ell/A\le\lambda\le A\ell$ la familia de partes positivas

<a id="eq-5"></a>

$$
\frac{(c(d,\lambda)-B(d,\lambda))_+}{s_d(\lambda)} \tag{5}
$$

es asintóticamente tensa. Se permite $+\infty$ si el camino es inviable. Precisamente, el límite al mandar $x\to\infty$ del límite superior en $n$ de las probabilidades de exceder $x$, supremizadas en $d,\lambda$, es cero.

**Prueba.**

Por subsucesiones basta tratar $d$ acotado o $d\to\infty$ con $\log m/\log V\to a'\in[0,a]$. Si $d$ es acotado, en cada uno de los $d$ intervalos consecutivos de longitud $\lambda$ se puede saltar a la fila siguiente en una de sus marcas, salvo probabilidad $\le d e^{-\lambda}$. Las oscilaciones de los $d+1$ relojes compensados hasta $V$ son $O_{\mathbb{P}}(\sqrt V)$ por la desigualdad maximal. Esta trayectoria pesa al menos $V-O_{\mathbb{P}}(\sqrt V)$.

Si $d\to\infty$, el campo libre dista de $V+2\sqrt{Vm}$ en $O_{\mathbb{P}}(s_d)$ por [M, Lema 14.13]. Por [M, Teo. 3.3] el paso del plano a la semilla cuesta $O(\log^5(2+mV))=o(s_d)$ salvo un suceso de probabilidad tendiente a cero. Definamos

$$
E_m=L(V,m)-h_F(V,m),\qquad Q'=m^2/V,\qquad \sigma'=\sqrt{\ell'}\,m^{1/3}.
$$

Se tiene $\sigma'\sim s_d$. Basta ver que $(E_m-\kappa Q')_+/\sigma'\xrightarrow{\mathbb{P}}0$. Para $a'<9/13$ se usa [M, Teo. 3.2] con $\epsilon$ menor que el margen hasta el umbral. Para $a'=0$ vale también esa cota, pues $m=V^{o(1)}$.

Para $9/13<a'<3/4$, [4, (U1)] y [2, Prop. 1] dan, denotando $N=N^{\mathrm{pp}}$ y $p=(1+\sqrt{\ell'})^{-2}$,

$$
\begin{aligned}
 \mathbb{E}(E_m-\kappa Q')_+
 &\le \mathbb{E}(E_m-\kappa N)_++\kappa\mathbb{E}|N-mp|\\
 &\le C\log^C(2+mV)(\sqrt m+Q'/\sqrt{\ell'})+o(\sigma').
 \end{aligned}
$$

Aquí el $o(\sigma')$ de [2] se suma *fuera* de los logaritmos y $mp\le Q'$. Las razones de los otros términos a $\sigma'$ son $m^{1/6}/\sqrt{\ell'}$ y $m^{2/3}/(\ell')^2$, que decrecen como potencias.

**El exponente intermedio $a'=9/13$.**

Este caso aparece entre los conectores incluso si $a>9/13$ es fijo. [2, Prop. 1] incluye la igualdad. En [4, §1] la cota (U1) está formulada en el intervalo abierto, pero su prueba unilateral conserva margen cuando $m=(\ell')^{9/4+o(1)}$. Detallamos el punto. Las ventanas de [2, §2] para $r_*\ge\sqrt m\log^4(2+mV)$ siguen disponibles. En la parte de (U3) que cuenta saltos y huecos se usa la suma de los anchos de ventana divididos por $r_*$, acotada por $O_{\log}(\ell' m^{2/3})$. La fibra de longitud logarítmica al cuadrado sigue siendo admisible. De allí y del test de (U4) se obtienen los mismos costos

$$
O_{\log}\big(\sqrt m+Q'/\ell'+m^{2/3}/\ell'
                     +\sqrt{Q'}+Q'/\sqrt{\ell'}\big).
$$

El primer término cubre el recorte. La suma diádica usa $H_i\le\ell'$ y la frecuencia de fallo del nivel siguiente. No se divide por $Q'/\sigma'$. Los cinco términos son $o(\sigma')$ con margen de potencia. Esto cierra el caso intermedio y la prueba de (5). En particular, esta entrada no requiere el argumento FKG de [4, §6].

<a id="sec-2"></a>

## 2. Amplificación por bisección

Damos una versión elemental del mecanismo de [E, Lema 1]. Para cualquier $p_0>5$ existe $C_{p_0}$ tal que, en la familia de (5), para $n$ grande y $x>0$,

<a id="eq-6"></a>

$$
\mathbb{P}\{B(d,\lambda)<c(d,\lambda)-x s_d(\lambda)\}
      \le C_{p_0} x^{-p_0} + d e^{-\lambda}. \tag{6}
$$

Sólo hace falta alguna potencia estrictamente mayor que cinco.

Para tratar la inviabilidad, sea $\mathcal{A}_d$ el evento de que, en el $i$-ésimo intervalo determinista de longitud $\lambda$, haya al menos una marca en la $i$-ésima fila de llegada, para cada $1\le i\le d$. Se cumple $\mathbb{P}(\mathcal{A}_d^c)\le d e^{-\lambda}$. Sea $Y_d$ la variable (5) en $\mathcal{A}_d$ y cero fuera. Si $d\ge2$ cortamos en $d_1=\lfloor d/2\rfloor$, $d_2=d-d_1$ con duraciones $\lambda d_1,\lambda d_2$. El evento $\mathcal{A}_d$ es la intersección de los dos eventos correspondientes. Por superaditividad de la semilla y aditividad exacta de $c$,

$$
Y_d\le (d_1/d)^{1/3}Y_{d_1}^{(1)}+(d_2/d)^{1/3}Y_{d_2}^{(2)}
       \le r(Y_{d_1}^{(1)}+Y_{d_2}^{(2)}),\qquad r=(2/3)^{1/3}.
$$

Fuera de $\mathcal{A}_d$ la desigualdad es trivial. Los dos términos son independientes porque sus intervalos de tiempo físico son disjuntos, aunque compartan la fila de corte.

Fijamos $u=1.10$, $v=0.04$. Entonces $r(u+v)<1$. Si $Y_d>x$, algún hijo excede $ux$ o ambos exceden $vx$. Para $p\ge\max(16,p_0)$ tenemos $2u^{-p}<1/2$. Por (5) elegimos $x_0$ y $n_0$ de forma que para $n\ge n_0$,

$$
\sup_{d,\lambda}\mathbb{P}(Y_d>x_0)\le v^p/2 .
$$

El caso $d=1$ tiene momentos de todo orden uniformes para $\lambda\ge1$. En $\mathcal{A}_1$ la trayectoria que salta en la primera marca de llegada tiene peso al menos el total de marcas en la fila de llegada, de ley marginal $\operatorname{Pois}(\lambda)$. La cola inferior de Poisson da la afirmación sin condicionar esa ley.

Elegimos $C_p$ para cubrir $d=1$ y $x\le x_0/v$. Para $x>x_0/v$ usamos inducción en $d$. Con la cota de tensión en uno de los factores del producto, resulta

$$
\mathbb{P}(Y_d>x)\le 2C_p(ux)^{-p}
                     +(v^p/2) C_p(vx)^{-p}\le C_px^{-p}.
$$

Añadiendo $\mathbb{P}(\mathcal{A}_d^c)$ y ajustando la constante para $x<1$ queda (6).

<a id="sec-3"></a>

## 3. Conectores con el centrado aditivo

Para $p=(x,s)$ sea $h_j=2^{-j}$. Redondeamos $x$ al múltiplo más cercano de $h_j^{2/3}$, con un desempate fijo, y llamamos $p_j^+$ y $p_j^-$ a los puntos con esta coordenada espacial y tiempos respectivos

$$
h_j(\lceil s/h_j\rceil+1),\qquad
       h_j(\lfloor s/h_j\rfloor-1).
$$

Dado un conjunto acotado $D_0$ de puntos, afirmamos para cada $\varepsilon>0$ que

$$
\lim_{L\to\infty}\limsup_{n\to\infty}
 \mathbb{P}\!\left\{
 \inf_{p\in D_0}\min\{\widehat{B}_n^S(p,p_L^+),\widehat{B}_n^S(p_L^-,p)\}
               <-\varepsilon\right\}=0. \tag{7}
$$

**Geometría y centros.**

Tomamos $J=\lfloor(7/10)\log_2 K\rfloor$. Las cadenas son $p,p_J^+,p_{J-1}^+,\ldots,p_L^+$ y $p_L^-,\ldots,p_J^-,p$. Un enlace de nivel $j$ tiene duración macroscópica $h\asymp h_j$, desplazamiento espacial $|\zeta|\le C h_j^{2/3}$, número de cambios $d=Kh+O(1)$ y duración física $V=Th+\tau\zeta$. Uniformemente en $j\le J$,

$$
d\asymp Kh\gtrsim K^{3/10},\quad V\asymp Th,\quad
   \lambda=V/d\asymp\ell,\quad s_d(\lambda)\asymp\sigma h^{1/3}.
$$

En efecto, $|\tau\zeta|/(Th)=O((Kh)^{-1/3})=o(1)$. La diferencia entre $V+2\sqrt{Vd}$ y $\chi_n$ está acotada por

$$
C\sqrt\ell+C\frac{\sqrt{TK}\,h\,|\tau\zeta|^2}{(Th)^2}
                 \le C\sigma h^{1/3}.
$$

El primer término proviene del redondeo de filas y el segundo de Taylor en $V$ a $d=Kh$. La parte nueva del cálculo es

<a id="eq-8"></a>

$$
\left|\frac{d^2}{V}-Qh\right|
 \le \frac{C}{\ell}\left(1+(Kh)^{2/3}\right),\qquad
 \frac{|d^2/V-Qh|}{\sigma h^{1/3}}
 \le C\frac{(Kh)^{-1/3}+(Kh)^{1/3}}{\ell^{3/2}}=o(1). \tag{8}
$$

Se usó $K^{1/3}/\ell^{3/2}\to0$, con margen para $a<3/4$. Así $|c(d,\lambda)-\widehat\chi_n|\le C\sigma h^{1/3}$, sin pagar $Qh$ en cada enlace.

**Suma en las mallas.**

En una región acotada hay $O(2^{5j/3})$ enlaces entre los niveles consecutivos $j$ y $j+1$. Cada punto de la malla fina tiene un número acotado de posibles sucesores. Para $L$ suficientemente grande según $\varepsilon$, (6) y (8) dan

$$
\begin{aligned}
 &\mathbb{P}\{\text{algún enlace entre mallas de nivel }j\ge L
               \text{ tiene }\widehat{B}_n^S<-\varepsilon/j^2\}\\
 &\hspace{15mm}\le C_p\varepsilon^{-p}
             \sum_{j\ge L}j^{2p}2^{-(p-5)j/3}+o_n(1).
 \end{aligned} \tag{9}
$$

El término de inviabilidad se suma sobre una familia de tamaño polinómico y $\ell$ crece como potencia de $K$. La serie es convergente por $p>5$.

**Conectores terminales con un extremo arbitrario.**

En los dos enlaces restantes, entre $p$ y $p_J^\pm$, se tiene $d\le CK^{3/10}$ y $V\le H=CTK^{-7/10}$. Como en [M, (14.22)], con probabilidad tendiente a uno todos los huecos de los relojes en la ventana de trabajo son $\le w=C\log(2+TK)$, y los conteos por fila en intervalos de longitud $l\le H$ son al menos

$$
l-C\big(\sqrt{H\log(2+TK)}+\log(2+TK)\big).
$$

Bastan una unión en filas y tiempos enteros, Chernoff y redondeo interior. La trayectoria que hace los $d$ saltos en las primeras marcas disponibles y luego permanece en la última fila emplea $\le dw=o(V)$ para llegar. Su peso es al menos $V-dw-O(\sqrt{H\log(2+TK)}+w)$. Por otro lado $\widehat\chi_n-V\le C D K^{3/10}$, pues el nuevo término tiene signo favorable. Al dividir por $\sigma$ el error total es

$$
O\left(K^{-1/30}+\frac{K^{3/10}w}{\sigma}
                     +K^{-11/60}\sqrt w+\frac{w}{\sigma}\right)=o(1).
$$

El campo $\widehat{B}_n^S$ es superaditivo porque $\widehat\chi_n$ es una diferencia de potenciales. Sumando los enlaces de cada cadena y usando (9) se obtiene (7).

<a id="sec-4"></a>

## 4. Dos redondeos de los extremos del rectángulo

Sea $\mathcal{C}\subset\mathcal{U}$ compacto. Su duración mínima es estrictamente positiva. Fijamos $L$ grande, y para $z=(p,q)\in\mathcal{C}$ ponemos

$$
z_{\mathrm{int}}=(p_L^+,q_L^-),\qquad
           z_{\mathrm{ext}}=(p_L^-,q_L^+).
$$

Todos estos pares pertenecen a un compacto fijo $\mathcal{C}'\subset\mathcal{U}$ y están a distancia a lo sumo $C2^{-2L/3}$ de $z$. Para cada $L$ forman una familia finita y determinista. Su orden físico vale para $n$ suficientemente grande.

**Comparación en la familia finita.**

Para cada par fijo de duración $h>0$, $m=Kh+O(1)$ y $V=Th+O(TK^{-1/3})$. Entonces $\sigma'\asymp\sigma$ y $|m^2/V-Qh|=o(\sigma)$ por (8), con constantes de $\mathcal{C}'$. Las mismas comparaciones de un punto que en la sección 1 prueban

$$
(P_n(z)-\widehat{B}_n^S(z))_+\xrightarrow{\mathbb{P}}0
                     \qquad (0<a<3/4). \tag{10}
$$

Para el signo opuesto, si $a<9/13$ basta $B^{S,{\mathrm{raw}}}\le P^{\mathrm{raw}}$ y $Q/\sigma\to0$. Si $9/13<a<5/7$, usamos [4, (A′)] para el plano y el orden $B^{S,{\mathrm{raw}}}\le B^{F,{\mathrm{raw}}}$. El término que resta, salvo logaritmos, es

$$
\frac{Q'(\ell')^{-1/6}}{\sigma'}
       =\frac{m^{2/3}}{(\ell')^{5/3}}
       =O_{\mathcal{C}'}\left(\left(\frac{K}{T^{5/7}}\right)^{7/3}\right)
       =o(1)
$$

con margen de potencia. Por tanto

$$
|P_n(z)-\widehat{B}_n^S(z)|\xrightarrow{\mathbb{P}}0
                         \qquad (0<a<5/7). \tag{11}
$$

Explicitamos a continuación la justificación en el exponente intermedio de (11).

**Sucesiones $K=T^{9/13+o(1)}$.**

Si $Q'/\sigma'$ permanece acotado se aplica [L, (G2)], es decir $E_m/Q'\to\kappa$ en $L^1$ en este régimen. Si $Q'/\sigma'\to\infty$, basta la versión preliminar de [4, §§2–5] con error $O_{\log}(Q'(\ell')^{-1/8})$. Detallamos la extensión a esta frontera de su rango escrito. En las secciones 2–4 de [4] las alturas locales son potencias de $\ell'$ fijadas allí, sin referencia al exponente global. En la sección 5, en el evento $E_m\le\kappa Q'$, el umbral de altura $g-O_{\log}(Q')$ se deduce de $\sigma'\le Q'$ y de la cola de una punta. Las dos reservas tienen altura $\lceil m(\ell')^{-1/8}\rceil=(\ell')^{17/8+o(1)}$, que domina a $(\ell')^{5/4}$. El costo de forma de omitir una reserva domina $Q'$ por una potencia. Para la duración en (K) de [4] basta

$$
(\ell')^{5/12}\big((\ell')^{-11/16}
                  +(\ell')^{-17/24+o(1)}\big)\to0
$$

con margen de potencia. Así siguen valiendo la lista exterior y el promedio de (F) de esa nota. El error normalizado es $(\ell')^{-1/8+o(1)}$. Los dos casos bastan por extracción de subsucesiones.

**El uso de los conectores en ambos sentidos.**

Fuera del fallo de (7) en el conjunto de extremos de $\mathcal{C}$, la superaditividad de la semilla da simultáneamente

$$
\boxed{\quad
 \widehat{B}_n^S(z_{\mathrm{int}})-2\varepsilon
       \ \le\ \widehat{B}_n^S(z)\
       \le\ \widehat{B}_n^S(z_{\mathrm{ext}})+2\varepsilon .
 \quad} \tag{12}
$$

La desigualdad derecha se obtiene concatenando los tramos $p_L^-\to p$, $p\to q$ y $q\to q_L^+$. Sólo se minoran el primer y el último tramo. En particular, el techo en (12) no requiere ninguna cota de cola superior sobre los conectores.

Sea $\omega_n(\delta)$ el módulo de oscilación de $P_n$ en $\mathcal{C}'$ a distancia $\delta$. La convergencia compacta del libre a un campo continuo implica

$$
\lim_{\delta\downarrow0}\limsup_n
                  \mathbb{P}\{\omega_n(\delta)>\varepsilon\}=0.
$$

Por (12) el supremo en $\mathcal{C}$ del error absoluto de la semilla queda acotado por

$$
2\varepsilon+\omega_n(C2^{-2L/3})
     +\max_{z'\ \mathrm{de\ la\ malla}}|P_n(z')-\widehat{B}_n^S(z')|.
$$

Usamos primero (11) con $L$ fijo, después (7) y el módulo al enviar $L\to\infty$, y finalmente $\varepsilon\downarrow0$. Queda (2) para la semilla. Para (1) sólo se usa el lado izquierdo de (12) y (10). Como $\widehat{B}_n^G\ge\widehat{B}_n^S$, esto ya prueba (1) para toda la familia.

<a id="sec-5"></a>

## 5. Plano y perfiles reiniciados

Para completar (2) falta el techo del plano. La comparación entre condiciones iniciales de [M, Teo. 3.3] es puntual. Damos un argumento para aplicarla simultáneamente sin tener que condicionar a extremos aleatorios.

Para $z\in\mathcal{C}$ sean $u,v$ los tiempos físicos. Agrandamos el intervalo a $[\lfloor u\rfloor,\lceil v\rceil)$ manteniendo ambas filas. Esta modificación define $z^\circ$ en las coordenadas del campo manteniendo $s,t$ y cambiando $x,y$ en a lo sumo $1/\tau$. Para $n$ grande, $z^\circ$ pertenece a un compacto fijo ligeramente mayor y

$$
B^{F,{\mathrm{raw}}}(z)\le B^{F,{\mathrm{raw}}}(z^\circ),\qquad
  |\widehat\chi_n(z^\circ)-\widehat\chi_n(z)|\le 2\beta .
$$

La primera desigualdad se obtiene prolongando el camino en sus filas inicial y final.

Hay $O((KT)^2)$ rectángulos físicos ampliados distintos, con $m\asymp K$, $V\asymp T$. Escribamos $\Lambda=\log(2+KT)$. Por [M, Teo. 3.3], la probabilidad de que en alguno de ellos el plano exceda a la semilla por más de $C\Lambda^5$ es a lo sumo

$$
C(KT)^{-18}+C_b(KT)^4\Lambda^{C_b}\ell^{-b}=o(1).
$$

En ese teorema se elige primero el tamaño fijo de bloque para poder tomar $b>4(1+a)/(1-a)$. La condición de aspecto $\ell\gg\Lambda^6$ es automática. En el evento complementario,

$$
\widehat{B}_n^F(z)-P_n(z)
 \le \widehat{B}_n^S(z^\circ)-P_n(z^\circ)
      +\omega_n(2/\tau)+\frac{C\Lambda^5+2\beta}{\sigma}.
$$

Usamos la conclusión uniforme para semilla en el compacto ampliado. El orden $\widehat{B}_n^S\le\widehat{B}_n^G\le\widehat{B}_n^F$ completa la demostración de (2). El acoplamiento de [M, Prop. 14.14] se puede enriquecer con los relojes según sus leyes condicionales dado el campo libre. Se conserva así la ley gráfica a cada $n$, lo que da (3).

<a id="sec-6"></a>

## 6. Alcance y reducción al problema escalar

**El centrado.**

Con la convención de [M] para el campo original $B_n^G$, el resultado equivale a

$$
\sup_{S\le G\le F}\sup_{z\in\mathcal{C}}\left|B_n^G(z)+\kappa\frac{Q}{\sigma}(t-s)-\mathcal{L}(z)\right|
           \xrightarrow{\mathbb{P}}0,\qquad 0<a<5/7,
$$

en el acoplamiento de (3). Para $a<9/13$ la corrección desaparece. Si $K/T^{9/13}\to b\in(0,\infty)$, el límite sin corregir es $\mathcal{L}-\kappa b^{13/6}(t-s)$. Para $9/13<a<5/7$, el campo con el centrado original tiende uniformemente a $-\infty$ en cada compacto, pues su duración mínima es positiva.

**Qué queda para $3/4$.**

Dentro de $0<a<3/4$, una vez establecida (1), para obtener (2) es suficiente probar la convergencia marginal de la semilla corregida a la ley de $\mathcal{L}(z)$ para cada $z$ fijo de un conjunto denso que contenga las mallas. En efecto, en un límite conjunto subsecuencial de $(P_n(z),\widehat{B}_n^S(z))$, (1) ordena las dos variables y sus leyes marginales son iguales. Deben coincidir casi seguramente, lo que implica (11) en el acoplamiento gráfico. La prueba desde (12) permanece idéntica. En particular también basta la cota inferior de media de [4, §7] para cada sucesión de rectángulos deterministas de la malla.

**Extremo $5/7$.**

El argumento no incluye $K\sim cT^{5/7}$. El término $Q\ell^{-1/6}/\sigma$ ya es de orden uno antes de los logaritmos. Si el exponente de logaritmo en [4, (A′)] se denota por $B$, la misma prueba incluye las sucesiones de exponente $5/7$ que satisfacen $(K/T^{5/7})^{7/3}\Lambda^B\to0$. Es un criterio suficiente, sin afirmación de optimalidad.

**Uniformidad y mensurabilidad.**

En un compacto fijo y para $n$ grande, el rango de filas y tiempos físicos está acotado. Dados los relojes, los valores sin centrar de los perfiles extremos son constantes por celdas delimitadas por los saltos de los índices de fila y los tiempos de las marcas. Los supremos se pueden entender en la compleción de la ley de los relojes, por proyección de sucesos borelianos sobre el compacto de parámetros. Para el supremo en el perfil bastan los dos extremos por monotonía.

**Dependencias.**

Esta nota prueba la transferencia condicional a los insumos indicados. Si se usa sólo la cota preliminar de [4] y se deja pendiente su sección 6, la conclusión bilateral se obtiene para $a<39/55$. La conclusión unilateral (1) no usa esa sección ni la cota preliminar del signo opuesto.

## Referencias

- **[\[M\]](osbd_revised.md)** *Near-axis fluctuations in one-sided ballistic deposition*. Manuscrito revisado. §§2–3 y 14. En particular, Lema 14.13, Proposición 14.14 y conectores de la prueba del Teorema 14.16.

- **[\[2\]](OSBD_conteo_geodesico_3_4.md)** *Las filas omitidas por la geodésica canónica de Poisson LPP*. Proposición 1 y ventanas de la sección 2.

- **[E]** *OSBD. Escala crítica y convergencia en compactos*. Lema 1 y sección 3. Aquí se incluye una prueba de la amplificación suficiente para la malla.

- **[\[L\]](OSBD_ley_critica_demostracion_completa.md)** *La ley límite de OSBD en la ventana crítica*. Estimación (G2).

- **[\[4\]](OSBD_estimacion_4.md)** *Dos cotas para el defecto de OSBD*. Nota del 11 de diciembre, `OSBD_estimacion_4.pdf`. Se usan (U1), la cota preliminar de la sección 5 y (A′) de la sección 6. Estas estimaciones puntuales se toman como hipótesis para la transferencia.
