# OSBD después de tres cuartos

La segunda corrección de la forma y el límite del campo

**Nota de trabajo · 11 de diciembre de 2026**

**Pregunta.** Para $k=t^{a+o(1)}$ ponemos $\ell=t/k$, $D=\sqrt\ell$, $g=t+2\sqrt{tk}$, $Q=k/\ell$, $\sigma=Dk^{1/3}$ y $E_k=L(t,k)-h_F(t,k)$. La nota [34] propone el centro $g-\kappa Q$ hasta $0<a<3/4$. El próximo término que sugiere el modelo de Palm tiene escala

$$
R=\frac QD=\frac{k^{5/2}}{t^{3/2}},
\qquad \frac R\sigma=\left(\frac{k}{t^{3/4}}\right)^{8/3}.
$$

En esta nota $R$ es una escala, salvo cuando designa el umbral entero en la sección de puentes. Los subíndices $\log$ en estimaciones permiten factores $C\log^C(2+kt)$.

**Resultado condicionado a la tensión previa.** Suponemos sólo la tensión puntual de la altura centrada en $g-\kappa Q$ para cada exponente fijo $0<a<3/4$, además de los insumos del manuscrito [M]. Es una parte de la conclusión propuesta en [34]. Escribamos

$$
\gamma(\ell)=\lim_{n\to\infty}\frac1n\mathbb{E} h_F(n\ell,n+1),\qquad
b_\ell=\ell^{3/2}\left(\gamma(\ell)-\ell-2\sqrt\ell+\kappa/\ell\right).
$$

Para cada $\varepsilon>0$ obtenemos $|b_\ell|\le C_\varepsilon\ell^\varepsilon$ y, para $3/4<a<1$ fijo,

$$
\boxed{\displaystyle
\left\|\frac{h_F(t,k)-g+\kappa Q}{R}-b_\ell\right\|_2
\ \le\ C_\varepsilon\,\frac{\ell^{3/2+\varepsilon}}{\sqrt k}
\ =o(1) .}                                                       \tag{I}
$$

En la última igualdad se elige $\varepsilon$ pequeño según $a$. Hay una versión uniforme en compactos en probabilidad. El resultado identifica la parte determinista a esta escala, aun si $b_\ell$ no tiene límite. La escala de (I) es mayor que la de Tracy–Widom.

**Signo de la corrección.** Con los insumos adicionales de conteo, Palm, selección y reparación citados en las secciones 5 a 10, obtenemos

$$
\boxed{\displaystyle
\liminf_{\ell\to\infty} b_\ell\ge b_P=0.6187045487\ldots>0,}
\qquad \kappa=0.4562340729\ldots .
$$

Así, bajo esos insumos y (I), para todo $3/4<a<1$ el centrado $g-\kappa Q$ produce divergencia hacia $+\infty$ en unidades KPZ, también en compactos con el centrado afín correspondiente. El centro sugerido por las visitas individuales es $g-\kappa Q+b_P R$. La igualdad $\lim b_\ell=b_P$ queda abierta.

**Qué se extiende y qué falta.** La sección 10 obtiene una cota inferior de la altura media con error $o(\sigma)$ hasta $a<195/259$ en el rango que empieza en $3/4$. La sección 11 reduce el problema a las fluctuaciones de los costos individuales y al ahorro de las excursiones largas. Explica qué estimaciones darían Tracy–Widom y el límite del campo hasta $a<15/19$. Estos límites siguen abiertos desde $3/4$. La nota usa los lemas previos del proyecto sin una verificación independiente de todos ellos.

## 1. De la tensión puntual a las colas en ambas direcciones

Escribimos $n$ para el número de avances, con $n+1$ filas, $H(v,n)=h_F(v,n+1)$ para el plano y $B(v,n)=h_S(v,n+1)$ para la semilla. El núcleo semilla entre las filas $i\le j$ durante un intervalo de duración $v$ se denota $B_v(i,j)$, de ley $B(v,j-i)$ y valor $-\infty$ si no es viable. Permitimos extender los relojes a todas las filas enteras. Para $b$ real fijo definimos

$$
c_b(v,n)=v+2\sqrt{vn}-\kappa n^2/v+b n^{5/2}/v^{3/2},
\qquad s(v,n)=\sqrt v\,n^{-1/6},\qquad
\phi_b(r)=c_b(r,1).
$$

La diferencia de evaluar el centro en $n+1$ o en $n$ es $O(\sqrt{v/n})$ si $v/n\to\infty$, despreciable frente a $s(v,n)$ si $n\to\infty$.

**Hipótesis puntual.** Fijamos $0<a_*<1$, $\nu_*=a_* /(1-a_*)$. Suponemos que para cada sucesión $n=v^{a+o(1)}$ con $0<a<a_*$ y $v\to\infty$

$$
\frac{H(v,n)-c_b(v,n)}{s(v,n)}
\quad\text{es asintóticamente tensa.}                                  \tag{Tᵦ}
$$

Para $b=0$ y $a_*=3/4$ esto es una consecuencia de la propuesta de la nota de tres cuartos junto con los resultados del rango inferior. Un umbral mayor constituye una hipótesis nueva.

**Amplificación.** Para $0<p<\nu_*$ y $A>1$ fijos, uniformemente en $1\le n\le A\ell^p$, $\ell/A\le v/n\le A\ell$, para $\ell$ suficientemente grande y $x>0$, se tiene, con $s=s(v,n)$,

$$
\begin{aligned}
\mathbb{P}\{H(v,n)>c_b(v,n)+xs\}&\le C e^{-c x},\\
\mathbb{P}\{B(v,n)<c_b(v,n)-xs\}&\le C e^{-c x}+n e^{-v/n}.
\end{aligned}                                                  \tag{Am}
$$

Los $c,C$ en las cotas son independientes de $x,n,v,\ell$ en ese rango.

**Tensión uniforme.** Una subsucesión de cualquier familia de estas cajas satisface $\log n/\log\ell\to u\in[0,p]$. Para $u>0$ aplicamos $(T_b)$ con $a=u/(1+u)$ y [M, Teo. 3.3] para pasar a semilla. Para $u=0$ y $n\to\infty$ usamos el límite libre y la reparación de [M] en el rango inferior, donde $n\log^C(2+vn)=o(s)$ y $n^2/v=o(s)$. Para $n$ acotado bastan los conteos de Poisson centrados y sus máximos en tiempo para el techo. Una trayectoria que sigue la semilla en la primera marca de cada fila de llegada y permanece después en la última fila pierde un tiempo tenso antes de llegar a ella. Esto da el piso. Queda probada la tensión uniforme, también si se amplía $A$ por un factor fijo.

**Cola inferior.** Seguimos la partición de [K, §2]. Sea $\mathcal{A}$ el evento de que en cada uno de los $n$ intervalos sucesivos de longitud $v/n$ haya una marca en la correspondiente fila de llegada. Su complemento cuesta $\le ne^{-v/n}$. Ponemos $Y=(c_b-B)_+/s$ en $\mathcal{A}$ y cero fuera. Al bisecar $n\ge2$ en dos enteros equilibrados, manteniendo $v/n$, obtenemos

$$
Y\le (2/3)^{1/3}(Y_1+Y_2)
$$

con hijos independientes por disjunción de tiempos, pues el centro es aditivo a pendiente fija y $\mathcal{A}$ es la intersección de los eventos correspondientes. Para $n=1$ la semilla en $\mathcal{A}$ recoge al menos todas las marcas de la fila de llegada y se usa la cola inferior de Poisson.

Para precisar la inducción exponencial, si $Y>x$, existen umbrales $z_1,z_2\ge0$ en múltiplos de $x/100$, cada uno a lo sumo $1.2x$, con $Y_i\ge z_i$ y $z_1+z_2\ge1.1x$. Basta truncar y redondear hacia abajo. La hipótesis inductiva $2e^{-\theta x}$ para las colas, incluida la cota trivial en cero, da $C e^{-1.1\theta x}$ por independencia y suma finita. Esto cierra para $\theta x\ge M$ con $M$ fijo grande. Para $\theta x<M$ elegimos primero $x_0$ con cola uniforme a lo sumo $e^{-M}$ en $x_0$ por tensión y después $\theta$ suficientemente pequeño para que $2e^{-\theta x_0}\ge1$. La base $n=1$ se cubre reduciendo $\theta$ si hace falta. Se pueden usar colas con $\ge$ en la inducción. Esto prueba el segundo signo de (Am).

**Cola superior y corte determinista.** La composición exacta a tiempo $u=v/2$ es

$$
H(v,n)=\max_{0\le q\le n}\{H_1(u,q)+B_{2,u}(q,n)\},
$$

numerando desde cero. Los índices 1 y 2 corresponden a mitades de tiempo independientes. Escribimos $r=v/n$. El techo libre y [M, Lema 14.13] prueban directamente la cola para

$$
x\ge C_0(1+n^{2/3}r^{-3/2}).
$$

En efecto, la diferencia entre el centro libre con $n+1$ filas y $c_b$ es $O(\sqrt r+n/r)$ y la escala libre es comparable con $s$. Para números de filas menores que el mínimo de ese lema basta la desigualdad maximal exponencial de los pocos relojes centrados. La misma observación se aplica a cada mitad en lo que sigue.

Basta entonces tratar $x\ge 2C_0$ por debajo de ese umbral. En particular $n\gtrsim r^{9/4}$. Sea $\Lambda=\log(2+\ell)$. Los cortes con $|q-n/2|> n/\Lambda^2$ cuestan en conjunto $\le C e^{-c x}$. En efecto, la pérdida al sumar las dos formas libres de anchos $q,n-q$ es al menos $c n\sqrt r/\Lambda^4$ por concavidad cuantitativa. Los dos cambios de convención de fila cuestan $O(\sqrt v)$, y el cambio de centro global $O(n/r)$. Ambos son despreciables frente a esa pérdida. Distinguimos dos regiones para la estimación probabilística.

**Cortes muy alejados.** Para $q<n/4$ o $q>3n/4$, en cada mitad se usa la tangente libre en los anchos $n/4,3n/4$, respectivamente, colocando la tangente menor en ancho en el hijo estrecho. Su suma queda por debajo de la forma global en $c n\sqrt r$, pues en el límite de la región ya se pierde esa cantidad y la suma decrece al alejarse. El techo estacionario de [M, Lema 5.2] da, para $a\asymp r^{-1/2}$, $j\ge0$, $0\le z\le c a$ y $V>0$,

$$
\log\mathbb{E} e^{z L(V,j+1)}
\le z\big[(1+a)V+(j+1)/a\big]
+C z^2\big[V+(j+1)r\big].                                 \tag{Et}
$$

Se aplica Cauchy–Schwarz al conteo de fuente de tasa $1+a$ y a la suma de los $j+1$ huecos geométricos independientes de media $1/a$, usando sus generatrices para el parámetro $2z$. Tomando $a=\sqrt{(n/4)/u}$ o $\sqrt{(3n/4)/u}$ según la tangente y $z=c_0/\sqrt r$ con $c_0$ pequeño, la unión cuesta $\le C(n+1)e^{-cn}$. En los demás cortes alejados ambos anchos son comparables a $n$, así que las escalas son $O(s)$ y la unión cuesta $C(n+1)e^{-c n^{2/3}/\Lambda^4}$. Ambas cotas son $\le C e^{-cx}$ para cualquier $p$ fijo.

**Celdas cuyo tamaño depende de la desviación.** En los cortes restantes agrupamos $q$ en celdas de ancho $w=\delta\sqrt x\, n^{2/3}$, centradas en $n/2+jw$ con $j\in\mathbb{Z}$. Aquí $\delta>0$ es fija y pequeña. Puesto que $w/n\le C\delta r^{-3/4}$, cada centro difiere de $n/2$ en $O(n/\Lambda^2)$. Por Taylor, $-\partial_{qq}c_b(u,q)\asymp \sqrt r/n$ en esa banda. Por homogeneidad y concavidad, la pérdida $c_b(v,n)-c_b(u,q)-c_b(u,n-q)$ en la celda es al menos $(D_j-x)s$, con

$$
D_j=x\big[1+c_1\delta^2(|j|-1)_+^2\big].
$$

Llamemos $X_1,X_2$ a los supremos, sobre $q$ en la celda, de $H_1(u,q)-c_b(u,q)$ y $B_{2,u}(q,n)-c_b(u,n-q)$, respectivamente, en unidades $s$. Son independientes. El suceso buscado requiere $(X_1)_++(X_2)_+\ge D_j$ en alguna celda.

Para un hijo, $q_c$ denota el centro de sus anchos, y $d$ su ancho variable ($q$ o $n-q$). Tomamos $\eta=1/16$ y $N$ el entero más próximo a $(1+2\eta)q_c$. Extendemos el primer hijo hacia el futuro con un conector semilla de duración $\eta v$ y ancho $N-d$, terminando en la fila fija $N$. Al segundo se le antepone un conector semilla de igual duración y ancho $N-d$, que comienza en la fila fija $n-N$. Así el resultado es, respectivamente, un plano o una semilla mayorada por un plano, de ley superior $H(u+\eta v,N)$. Las extensiones se ensayan por separado al estimar cada probabilidad. El ancho $d$ que maximiza el hijo se escoge antes de revelar el conector, de modo que con probabilidad condicional al menos $1/2$ éste pesa $\ge c_b(\eta v,N-d)-C_\eta s$ por la tensión uniforme. Por Taylor alrededor del reparto proporcional exacto $d=N/(1+2\eta)$,

$$
0\le c_b(u+\eta v,N)-c_b(u,d)-c_b(\eta v,N-d)
\le C_\eta (1+\delta^2 x)s .
$$

Primero escogemos $\delta$ pequeña y después $x_0$ grande para que el costo total, incluyendo el conector, sea $\le0.01 xs$ para $x\ge x_0$. Además $s(u+\eta v,N)/s=(9/16)^{1/3}+o(1)<0.85$. Así cada cola de $X_i$ en $z>0$ se acota por el doble de la cola puntual del plano ampliado al nivel $(z-0.01x)_+/0.85$, usando la cota trivial uno cuando el nuevo umbral es cero.

**Cierre de la recurrencia.** Cada descendiente conserva un ancho menor que $0.6n$ y su pendiente se modifica por un factor $1+O(\Lambda^{-2})$. La profundidad máxima es $O(\log\ell)$ y en todo el árbol las pendientes permanecen entre $\ell/(2A)$ y $2A\ell$ para $\ell$ grande. Los conectores también tienen pendientes comparables. Se hace inducción en este árbol de cajas, usando la tensión uniforme en el rango ampliado. No se multiplican por una constante fija las cotas de pendiente en cada paso.

Redondeamos las partes positivas de $X_i$, truncadas en $D_j$, hacia abajo en múltiplos de $0.01D_j$. Los dos umbrales obtenidos suman al menos $0.98D_j$. Tras las extensiones, los umbrales en unidades propias suman al menos $0.96D_j/0.85>1.1D_j$. Aplicando la hipótesis inductiva $2e^{-\theta x}$, independencia y la unión sobre la cantidad acotada de repartos y todas las celdas, queda la cota

$$
C e^{-cx}+C\sum_{j\in\mathbb{Z}}e^{-1.1\theta D_j}.
$$

Si $\theta x\ge M$ con $M$ suficientemente grande, la suma es a lo sumo $C_\delta e^{-1.1\theta x}$ y la inducción cierra con $0<\theta<c/2$. Para $\theta x<M$ se usa la misma elección de $x_0$ y $\theta$ por tensión que en la cola inferior. Las cajas de base se cubren por el techo libre. Esto demuestra (Am).

## 2. Una tasa bilateral para la forma

La representación reflejada de [M] permite concatenar los óptimos $H(v,n)$ y $H(w,m)$ en intervalos de tiempo disjuntos. En la segunda losa se comienza en la fila en que terminó el primer óptimo y se disponen allí $m$ avances. La segunda altura tiene la ley indicada independientemente de la primera. Así, por superaditividad de las medias y el techo libre estacionario,

$$
\gamma(r)=\lim_{j\to\infty}\frac{\mathbb{E} H(jr,j)}{j}
=\sup_{j\ge1}\frac{\mathbb{E} H(jr,j)}{j}\le r+2\sqrt r .
$$

Bajo $(T_b)$, para cualquier $0<p<\nu_*$ y $n=\lfloor\ell^p\rfloor$ probaremos, con $v=n\ell$, $s=s(v,n)$,

$$
\boxed{\quad |\gamma(\ell)-\phi_b(\ell)|\le C_p\,s/n
=C_p\sqrt\ell\, n^{-2/3}.\quad}                 \tag{Fo}
$$

El piso sigue de $\gamma(\ell)\ge \mathbb{E} H(v,n)/n$ y (Am) integrando hasta $c_b(v,n)/s$, pues $H\ge0$ y $(v+n)n e^{-\ell}$ es despreciable.

**Techo por celdas.** Sea $A(q)=c_b(v,n)+\partial_n c_b(v,n)(q-n)$ la tangente a tiempo fijo, cuya pendiente es positiva para $\ell$ grande. En una losa de duración $v$ dividimos las filas en celdas $I_u$ de $w=\lfloor n^{2/3}\rfloor$ enteros consecutivos. Para $j\ge i$ definimos

$$
Z_{u,z}=\sup_{i\in I_u,\,j\in I_z,\,i\le j}
[B_v(i,j)-A(j-i)]/s,\qquad q_0=(z-u)w .
$$

El supremo vacío vale $-\infty$. Para algún $\theta>0$ fijo,

$$
\sup_z\sum_u \mathbb{E} e^{\theta Z_{u,z}}\le C .        \tag{Ce}
$$

En efecto, si $n/2\le q_0\le 2n$, por curvatura se tiene $A(q)-c_b(v,q)\ge c s((q_0-n)/w)^2-Cs$ para $|q-q_0|\le w$. Al par que maximiza $B_v(i,j)-c_b(v,j-i)$ se le agregan dos conectores independientes, uno antes y otro después de la losa. Tienen duración $\eta v$ y se fijan los extremos exteriores en los centros de las celdas trasladados hacia afuera en $\eta q_0$, con redondeo. Sus anchos son $\eta q_0+O(w)$. Por el mismo argumento de (Am), con probabilidad condicional $\ge1/4$ ambos superan su centro menos $Cs$. La suma de los tres centros difiere del centro de la caja ampliada en $O(s)$ por Taylor en el reparto proporcional. Como el ancho ampliado es comparable a $n$, (Am) implica una cola exponencial uniforme para el supremo de $[B_v(i,j)-c_b(v,j-i)]/s$ en ese par de celdas. Su momento exponencial para $\theta$ pequeño queda acotado. La suma de las contribuciones se domina por una serie gaussiana desplazada.

Si $q_0<n/2$ o $q_0>2n$ y la pareja es viable, con $q=j-i$, usamos (Et) con $r=\ell$ y tangente libre en $3n/4$ o $3n/2$, respectivamente. La correspondiente recta, incluido el costo de una fila adicional, queda por debajo de $A(q)$ en al menos $c\sqrt\ell(n+q)$. Esto se verifica dividiendo las dos rectas por $n\sqrt\ell$ tras restar $v$ y usando $q/n\le1/2+o(1)$ o $q/n\ge2-o(1)$. La corrección de la tangente de $\kappa,b$ es $O((n+q)/\ell)$. Al poner el parámetro $\theta/s$ en (Et), el término cuadrático es $O(\theta^2(n+q)n^{-2/3})$. Por unión sobre a lo sumo $w^2$ pares, la contribución de la celda está acotada por $Cw^2\exp\{-c\theta(n+q_0)n^{-1/3}\}$, sumable uniformemente. Esto prueba (Ce).

En $H(Nv,Nn)$ el óptimo plano parte de una fila libre $i_0\ge0$ y termina en $Nn$. Una vez fijadas las filas de corte, cada tramo se mayora por su semilla, incluido el primero desde $i_0$. Si $q_j$ son los avances, $\sum_j q_j\le Nn$ y por tanto $\sum_j A(q_j)\le N c_b(v,n)$. La celda final es fija. Sumando hacia atrás los momentos exponenciales sobre los itinerarios de celdas, por la independencia temporal y (Ce),

$$
\mathbb{E} \exp\{\theta[H(Nv,Nn)-N c_b(v,n)]/s\}\le C^N .
$$

Jensen, división por $Nn$ y $N\to\infty$ dan el techo de (Fo). No hay pérdida logarítmica en esta comparación con una caja finita.

## 3. Concentración alrededor del centro termodinámico

En esta sección basta $(T_b)$ con $0<p<\min(\nu,\nu_*)$ fijo. Tomemos $\ell\to\infty$, $k=\ell^{\nu+o(1)}$ para $\nu>0$ fijo, $t=k\ell$ y $\Lambda=\log(2+kt)$. Con $E_k=L(t,k)-h_F(t,k)$ y $d_\ell=\ell(\ell+2\sqrt\ell-\gamma(\ell))$,

$$
\boxed{\quad
\|h_F(t,k)-k\gamma(\ell)\|_2+
\|E_k-d_\ell k/\ell\|_2
\le C\sqrt k\,\ell^{1/2-p/6}\Lambda^2 .
\quad}                                                          \tag{Co}
$$

En particular, si $\nu_*=3$ y $\nu\ge3$, a la derecha se puede tomar $C_\epsilon\sqrt k\,\ell^\epsilon$. La prueba adapta el argumento de la forma en [F]. La posibilidad de tratar $k$ mucho mayor que la escala de las cajas proviene de controlar los anchos en todos los niveles de una partición binaria.

**Un modelo modificado que mayora al original.** Ponemos $N=\lceil k/\ell^p\rceil$, $m=k/N\sim\ell^p$, $v=t/N=m\ell$, $s=\sqrt\ell\,m^{1/3}$. El parámetro $m$ puede ser real. Para $k/2\le q\le2k$ entero escribimos la composición exacta

$$
H(t,q)=
\max_{0=i_0\le i_1\le\cdots\le i_N=q}
\left\{H_1(v,i_1)+\sum_{j=2}^N B_{j,v}(i_{j-1},i_j)\right\}.
$$

En esta fórmula el primer núcleo ya absorbe toda la libertad del inicio plano. En la primera losa $i_1$ es el ancho disponible y puede exceder el número de avances efectuados. Trabajamos a tiempo fijo con la función $f(x)=c_b(v,x)$ en $m/3\le x\le3m$, prolongada por sus rectas tangentes en ambos extremos. Es cóncava y en la parte central satisface

$$
c\sqrt\ell/m\le -f''(x)\le C\sqrt\ell/m .
$$

Para cada entrada $W$ de las losas anteriores, con ancho $x$, definimos $\widehat W=\max(W,f(x)-D_0 s)$, donde $D_0=C_0\Lambda$. Sea $\widehat H$ el máximo modificado. En particular $\widehat H\ge H$, sin excepciones.

En la losa $j$, sea $U_j$ el máximo de $|\widehat W-f(x)|/s$ para sus entradas entre filas $0$ y $2k$. Las $U_j$ son independientes y, para $C_0$ suficientemente grande,

$$
\mathbb{E} \exp\{U_j/(C\Lambda)\}\le2 .
$$

En efecto la parte negativa está truncada. Para $m/4\le x\le 4m$, $f(x)\ge c_b(v,x)$ por concavidad en ese intervalo y se aplica (Am) al plano que domina el núcleo. Para $x<m/4$ o $x>4m$ se usa (Et) con las tangentes libres en $7m/24$ o $7m/2$ respectivamente. Estas tangentes, incluyendo una fila extra, están por debajo de $f(x)$ en al menos $c\sqrt\ell(m+x)$, por la misma comparación de rectas de (Ce). El parámetro $c'/s$ da una cola exponencial uniforme. La unión sobre $O(k^2)$ entradas por losa da la cota de momento anterior.

Para cada $A>0$ elegimos $C_0$ suficientemente grande. Salvo un evento de probabilidad $O_A((kt)^{-A})$ se tienen $U_j\le D_0$ en todas las losas y $\widehat W=W$ en todas las entradas con $m/3\le x\le3m$. Para esto último se usa la segunda cota de (Am). La suma de los términos de inviabilidad es despreciable ya que $\ell$ crece como potencia de $k$.

**Los anchos en el óptimo modificado.** En el evento anterior tomemos un óptimo de $\widehat H$. Cualquier intervalo de losas es óptimo entre sus propios cortes para los núcleos modificados. Si contiene la primera losa, la comparación incluye de nuevo el plano en ella. Bisecamos recursivamente el conjunto de losas en mitades de cardinalidades equilibradas. En un nodo de $r\ge2$ losas, sea $a$ la media de sus anchos. Supongamos $0.4m\le a\le2.5m$, lo que se cumple en la raíz. Si $a_1,a_2$ son las medias en sus hijos y $\omega_i$ sus proporciones de losas, entonces $\omega_i\ge1/3$. La comparación con anchos $\lfloor a\rfloor,\lceil a\rceil$ de la misma suma y la concavidad en cada hijo dan

$$
0\le f(a)-\sum_{i=1}^2\omega_i f(a_i)
\le 2D_0s+C\sqrt\ell/m .
$$

El último error es el de redondeo por Taylor, pues se cancelan los términos lineales. La diferencia entre la tangente en $a$ y $f(z)$ es al menos $c(\sqrt\ell/m)\min\{(z-a)^2,m^2\}$ para todo $z\ge0$. En efecto la curvatura anterior rige hasta una distancia $c'm$ de $a$ y, más allá, la diferencia sigue siendo no decreciente en la distancia a lo largo de cada dirección. Cada una de las dos diferencias en los hijos está acotada por tres veces el último techo. Se sigue

$$
|a_i-a|\le C m^{2/3}\sqrt{D_0} .
$$

Como $\log(2N)m^{2/3}\sqrt{D_0}=o(m)$, la inducción a partir de $q/N\in[m/2,2m]$ mantiene todas las medias en $[0.4m,2.5m]$. En particular cada hoja es central y su entrada es la original. Obtenemos $\widehat H(t,q)=H(t,q)$ simultáneamente en toda la banda de $q$. Este argumento evita comparar una sola losa desfavorable con un error sumado sobre las $N$ losas.

**Desviaciones respecto de la media.** Las alturas y sus sustitutos tienen momentos de orden fijo acotados por polinomios en $kt$, por el conteo total de Poisson y las rectas de truncamiento. Eligiendo $A$ suficientemente grande se tiene $\|\widehat H-H\|_2=o(1)$ uniformemente en la banda. Al cambiar sólo la losa $j$ por una copia independiente se altera el máximo modificado a lo sumo en $s(U_j+U'_j)$, conservando el itinerario de cortes. Para la martingala de revelación de las losas su diferencia $\Delta_j$ tiene así valor absoluto a lo sumo $s(U_j+\mathbb{E} U_j)$. Por el momento anterior, el centrado condicional y la expansión de la exponencial,

$$
\mathbb{E}\left[e^{z\Delta_j}\mid\mathcal{F}_{j-1}\right]
\le \exp(C z^2s^2\Lambda^2),\qquad |z|s\Lambda\le c .
$$

Sumando las varianzas o iterando esta desigualdad, y escribiendo $F(q)=\mathbb{E} H(t,q)$, obtenemos

$$
\|H(t,q)-F(q)\|_2\le C s\sqrt N\Lambda,\qquad
\mathbb{E} e^{\lambda(H(t,q)-F(q))}\le C,\qquad
\lambda=\frac{c_0}{s\sqrt N\Lambda}.                  \tag{Mg}
$$

Para la segunda cota se usa $H\le\widehat H$ y $\mathbb{E}\widehat H-F(q)=o(1)$. Por eso no se paga una exponencial del máximo libre en el evento excepcional.

**El sesgo de caja finita.** Recordemos la concavidad discreta de $F$. En los mismos relojes consideramos los óptimos planos en los intervalos de filas $[0,j+1]$ y $[1,j]$, terminando en la última de cada intervalo. Si el primero parte de una fila mayor o igual a uno, ya son candidatos para $[1,j+1]$ y $[0,j]$. Si parte de cero, los órdenes inicial y final obligan a un encuentro porque los avances son unitarios. Intercambiar los sufijos en el encuentro, contando el salto en el prefijo, da dos candidatos para $[0,j]$ y $[1,j+1]$ que conservan la suma. Tomando esperanzas queda $F(j+1)+F(j-1)\le2F(j)$. Además $F$ es no decreciente por inclusión de las filas iniciales disponibles.

Uniformemente para $q\in[k/2,2k]$,

$$
F(q)=t+2\sqrt{tq}+o(k\sqrt\ell).
$$

El techo sigue del libre estacionario. Para el piso basta el itinerario equilibrado de las $N$ losas en el evento regular. La pérdida frente a $t+2\sqrt{tq}$ es a lo sumo $C(k/\ell+ND_0s+N\sqrt\ell/m)=o(k\sqrt\ell)$, y fuera del evento se usa la no negatividad de $H$. En consecuencia, por secantes en $(1\pm\varepsilon)k$ y luego $\varepsilon\downarrow0$, toda superpendiente $\beta_k$ de $F$ en $k$ satisface $\beta_k=(1+o(1))\sqrt\ell$. También $0\le F(k)-F(k-1)\le C\sqrt\ell$.

Para $\lambda$ de (Mg) introducimos

$$
Z=\sum_{q\ge0}
\mathbb{E}\exp\{\lambda[H(t,q)-F(k)-\beta_k(q-k)]\}.
$$

En la banda $[k/2,2k]$, por concavidad y (Mg), la suma es $O(k)$. Fuera usamos (Et) con $r=\ell$ y las tangentes en $k/2$ para $q<k/2$, y $2k$ para $q>2k$. Por las dos equivalencias anteriores estas rectas quedan por debajo de $F(k)+\beta_k(q-k)$ en $c\sqrt\ell(k+q)$, para $\ell$ grande. El término cuadrático se absorbe porque $\lambda\sqrt\ell\to0$. La suma exterior está acotada por $\sum_{q\ge0}\exp\{-c\lambda\sqrt\ell(k+q)\}=o(1)$, pues $\lambda k\sqrt\ell\gg\log k$. Así $Z\le C k$.

Finalmente dividimos $H(Jt,Jk)$ en $J$ intervalos de duración $t$. Como en la composición inicial, el primer ancho absorbe el inicio plano y los restantes núcleos semilla son mayorados por sus planos. Los anchos suman exactamente $Jk$. Para cada sucesión de anchos los valores de las losas son independientes, y la corrección lineal $\sum_i\beta_k(q_i-k)$ se anula. Al mayorar el máximo exponencial por la suma, olvidando después la restricción de suma total, resulta

$$
\mathbb{E} e^{\lambda(H(Jt,Jk)-JF(k))}\le Z^J .
$$

Por Jensen y $J\to\infty$,

$$
0\le k\gamma(\ell)-F(k)
\le\lambda^{-1}\log Z
\le C s\sqrt N\Lambda^2 .
$$

Junto con (Mg), el paso de $H(t,k)$ a $H(t,k-1)=h_F(t,k)$ en las medias y $s\sqrt N=\sqrt{k\ell}\,m^{-1/6}$, esto prueba el primer término de (Co). Para el segundo se usa $\|L(t,k)-t-2\sqrt{tk}\|_2\le C\sqrt\ell\,k^{1/3}\le C s\sqrt N$ por [M, Lema 14.13].

## 4. Qué puede verse por encima de tres cuartos

Aplicamos ahora las estimaciones anteriores con $a_*=3/4$ y $b=0$. Escribimos $\nu=a/(1-a)$, de modo que $k=\ell^{\nu+o(1)}$. Por (Fo) con $p$ arbitrariamente próximo a tres por la izquierda,

$$
\left|\gamma(\ell)-\ell-2\sqrt\ell+\kappa/\ell\right|
\le C_\epsilon\ell^{-3/2+\epsilon}.                     \tag{D1}
$$

Para cualquier $\nu>3$, la estimación de concentración y sesgo da $\|h_F(t,k)-k\gamma(\ell)\|_2\le C_\epsilon\sqrt k\,\ell^\epsilon$. El ajuste de una fila se puede hacer tomando $n=k-1$ y pendiente $t/n$ o por concavidad de la media en filas. En efecto, $\gamma(r)-r=O(\sqrt r)$ y las secantes de la función cóncava $\gamma(r)-r$ en $r/2,r,2r$ acotan sus pendientes en $O(r^{-1/2})$. El cambio al evaluar $n\gamma(t/n)$ cuesta $O(\sqrt\ell)$. La concavidad resulta concatenando bloques de dos pendientes en proporciones racionales y usando la monotonía y finitud de la forma. Esto prueba (I). Para $\nu>3$ se tiene $\sigma=o(\sqrt k)$ y $\|L-g\|_2=O(\sigma)$ por [M, Lema 14.13], de donde

$$
\left\|\frac{\kappa Q-E_k}{R}-b_\ell\right\|_2
\le C_\epsilon\ell^{(3-\nu)/2+\epsilon+o(1)} .                   \tag{D2}
$$

En particular es posible estudiar $b_\ell$ en cajas de tamaño bastante mayor que el de la ventana, sin estimar las fluctuaciones en escala KPZ.

### 4.1. Versión uniforme a escala $R$

Usamos las coordenadas de [K]. Sean $K=T^{a+o(1)}$, $\ell=T/K$, $\beta=1+\ell^{-1/2}$, $\tau=2TK^{-1/3}\beta^{1/3}$, $\sigma_n=\sqrt T K^{-1/6}\beta^{2/3}$, $Q=K/\ell$, $R=Q/\sqrt\ell$. Escribimos $h=t-s$, $\zeta=y-x$,

$$
\Psi_n(x,s)=(Ts+\tau x,\lfloor Ks\rfloor),\qquad
\chi_n=(T+2\sqrt{TK})h+\beta\tau\zeta .
$$

Sea $B_n^{G,\mathrm{raw}}$ la altura reiniciada sin normalizar entre los extremos transformados. Para cada compacto $\mathcal{C}\subset\{s<t\}$ y $3/4<a<1$ se tiene

$$
\boxed{\displaystyle
\sup_{\mathcal{C}}\sup_{S\le G\le F}
\left|\frac{B_n^{G,\mathrm{raw}}-\chi_n+\kappa Q h}{R}
-b_\ell h\right|\ \xrightarrow{\mathbb{P}}\ 0.}      \tag{DC}
$$

**Prueba.** Para el plano se usan primero tiempos enteros hacia afuera y hacia adentro. La cantidad de pares de filas y tiempos a ensayar es $O((KT)^2)$. La cota de concentración por losas, con umbral aumentado por una potencia de logaritmo, y la cota de sesgo dan error simultáneo $O(\sqrt K\,\ell^\epsilon)=o(R)$ con probabilidad tendiente a uno. Se usa la comparación [M, Teo. 3.3] en esos mismos rectángulos para la semilla. Su primera probabilidad de error es $O((KT)^{-20})$ y la segunda se hace menor que ésta fijando el parámetro de bloques suficientemente grande. Los extremos reales se encierran por monotonía en el intervalo temporal, y los perfiles intermedios por orden.

Si $m=Kh+O(1)$ y $V=Th+\tau\zeta+O(1)$, entonces $r=V/m=\ell+O(\ell K^{-1/3})$ uniformemente en el compacto. La parte libre $V+2\sqrt{Vm}$ difiere de $\chi_n$ en $O(\sigma_n)$. Para $\gamma_0(r)=r+2\sqrt r$, la concavidad de $\gamma$ y (D1), por secantes en $r\pm1$, dan

$$
\left|\gamma'_\pm(r)-\gamma_0'(r)\right|
\le C_\epsilon \ell^{-3/2+\epsilon},\qquad r\asymp\ell .
$$

Aquí la variación de $-\kappa/r$ en un intervalo unitario es $O(\ell^{-2})$. Por tanto la diferencia entre $m(\gamma-\gamma_0)(r)$ y $Kh(\gamma-\gamma_0)(\ell)$, dividida por $R$, está acotada por

$$
C_\epsilon\left(\frac{\ell^{1+\epsilon}}{K^{1/3}}
+\frac{\sqrt\ell}{K}\right)=o(1).
$$

Finalmente $Kh(\gamma-\gamma_0)(\ell)=-\kappa Qh+b_\ell Rh$. Esto prueba la afirmación incluso si los coeficientes $b_\ell$ oscilan.

### 4.2. Una condición necesaria para cualquier nuevo centro

Si la tensión de $(T_b)$ vale para algún $a_*>3/4$, entonces necesariamente

$$
\left| b_\ell-b\right|\le C_p\,\ell^{2-2p/3},
\qquad 3<p<a_* /(1-a_*) .                             \tag{D4}
$$

Se aplica (Fo) directamente en esas potencias. Así, para pasar de $3/4$ con un coeficiente constante es necesario que exista su límite y que la convergencia tenga una tasa de potencia. En particular, si $b_\ell\to b\ne0$, el centrado anterior produce divergencia con signo $\operatorname{sgn}(b)$ en unidades KPZ para cualquier $3/4<a<1$, por (I). La sola existencia de $b$ no implica una ley límite en esas unidades.

Hay una versión en la ventana exacta. Supongamos que el centro $c_b$ da el mismo límite puntual de Tracy–Widom a lo largo de todas las sucesiones con $n\to\infty$, $r=v/n\to\infty$ y $n/r^3$ acotado. Entonces $b_\ell\to b$. En efecto, tomemos $n=\lfloor A\ell^3\rfloor$ para $A$ fijo. En la prueba de (Am), las constantes de tensión se pueden tomar independientes de $A$ para $\ell$ suficientemente grande según $A$. Para $n$ divergente el límite supuesto es el mismo en toda subsucesión con razón acotada. Para $n$ acotado se usa el argumento de pocas filas. Más precisamente, para cada umbral de cola fijo se cubren los $n$ grandes por contradicción subsecuencial, y los límites con $n$ fijo tienen colas uniformemente tensas en $n$, por el límite libre en el rango $n=r^{o(1)}$ y extracción diagonal. Los conectores y los descendientes sólo cambian la cota de la razón por factores fijos. Así (Fo) da $\limsup_{\ell\to\infty}|b_\ell-b|\le C A^{-2/3}$ con $C$ independiente de $A$. Enviamos $A$ al infinito.

## 5. La corrección que sí se identifica en el conteo libre

En esta sección se toma como insumo la transferencia (TRm) de [34], que usa la cota de tres brazos. Las demás herramientas son la identidad de flujos y la comparación de energías de [2], las estimaciones de perfiles empleadas en [4] y la localización (Dur) de [34]. Escribimos $p=(1+D)^{-2}$ y $N=N^\mathrm{pp}$.

**Proposición.** Si $k=\ell^{\nu+o(1)}$ con $\nu>2$ fijo, entonces

$$
\boxed{\displaystyle
\mathbb{E}|N-kp|\lesssim_{\log}
\ell+\sqrt Q+\frac{k^{2/3}}{\ell}.}                   \tag{C1}
$$

En particular $N-kp=o_{L^1}(\sigma)$ para $2<\nu<9/2$, o sea $2/3<a<9/11$. En el intervalo $3\le\nu<15/4$ se obtiene

$$
N=Q-2Q/D+o_{L^1}(\sigma).                             \tag{C2}
$$

En efecto, $kp=Q(1+D^{-1})^{-2}=Q-2Q/D+O(Q/D^2)$. El último error dividido por $\sigma$ vale $O(k^{2/3}/\ell^{5/2})$. La afirmación (C2) identifica un término del conteo. El paso de $\kappa N$ al defecto físico requiere otra estimación.

**El peso que se transporta.** A cada marca de la canónica libre le corresponde el salto $B$ desde la etiqueta de la marca precedente, con etiqueta inicial cero. Sea $I_t$ la última etiqueta y pongamos

$$
g_p(d)=(d-1)_+-2pd+p^2(d+1).
$$

La identidad [2, (1)] da, con $g=t+2\sqrt{tk}$,

$$
N-kp=\sum_\mathrm{hits}g_p(B)+(1-p)^2(k-I_t)-p^2(L-g),
$$

pues $p^2(k+g)=pk$. Los dos últimos términos cuestan $O(1+p^2\sigma)$ en primera media por las cotas de bloque y de una punta usadas en [2]. Fijamos $n_0=\lceil C\Lambda^2\rceil$. Se omiten los saltos $B>n_0$ con error despreciable por el mismo argumento de bloques, fijando primero el tamaño constante necesario para la potencia $\nu$ considerada. El primer salto cuesta $O_{\log}(1)$.

Para una banda de filas $J$ usaremos el puntaje

$$
Y_J=\sum_{\substack{\text{hits con predecesor en }J\\ B\le n_0}}
g_p(B).
$$

Es una función de las marcas recogidas en $J$ ampliada en $n_0$ filas a la derecha. Se cuentan los pares consecutivos contenidos allí, con origen en $J$ y desplazamiento permitido. Un sucesor fuera de la ampliación no puede contribuir. La ventaja es que el peso se centra antes de mover los extremos de la caja. Se usa el mismo $p$ global durante todo el argumento.

### 5.1. Estimación a extremos deterministas

Sea una caja de $M\ge\ell^{8/5}$ filas, de duración $V=M\lambda$, con $\lambda/\ell=1+O_{\log}(M^{-1/3})$, y sea $J$ un intervalo con márgenes de proporción fija. Escribimos $q=M/\ell$. Vamos a probar uniformemente

$$
\mathbb{E}|Y_J|\lesssim_{\log}\sqrt q+q M^{-1/3}.         \tag{C3}
$$

Usaremos los cortes deterministas de [2, §1], con $h\in J$ y el tiempo $z$ integrado en toda la caja. La restricción al predecesor $h$ es compatible con el traslado de todas sus aristas al mismo pivote. El corredor $|z-h\lambda|\lesssim_{\log}\ell M^{2/3}$ basta salvo masas de potencia arbitraria. En efecto, en el pivote $A_h(z)+C_h(z)\ge L(V,M)-1$. El empalme de los dos tramos da una cadena de déficit a lo sumo uno con un corte en la fila $h$. Aplicar (Dur) a las primeras $h-1$ y $h$ filas encierra $z$ entre dos tiempos del corredor. Se puede usar también la localización para puntos interiores de [4, §2].

**Fibras más largas.** Sean $n=2^i n_0$ hasta la última longitud $n_*\le M^{1/3}$. Usamos $G_n$ de [4, §2] para los puentes de composiciones, con pendiente $\sqrt\lambda$ en las dos caras. La medida del pivote ordinario se denota $d\nu_z$, sumada sólo en $h\in J$. En este rango vale

$$
p^2\int_0^V\nu_z(G_n^c)\,dz
\lesssim_{\log} q n^{9/2}M^{-5/3}.                          \tag{C4}
$$

Detallamos el cambio respecto de (CB5) de [34]. No se usa aquí la segunda comparación de fuentes con error adicional $M$. La primera comparación de [4, §2], que es la de [2, §2], da en un bloque de hasta $n+\lceil\sqrt n\rceil+3$ filas del corredor, en unidades $\sqrt\lambda$, un error a lo sumo

$$
O_{\log}(\sqrt n+nM^{-1/4}+n^2/M+nM^{-1/3})
=O_{\log}(\sqrt n).
$$

La prueba con fuentes de [2] sólo usa niveles comparables a $M$, $z\asymp M\lambda$ en cada cara y la cota superior de [M, Lema 5.4] con error $O_{\log}(\sqrt V)$. El sesgo relativo de las fuentes es $O(\sqrt\Lambda M^{-1/4})$ y no exige $n\le D$. En particular, con $n\le M^{1/3}$ los tres términos adicionales se absorben incluso en $O(\sqrt{n\Lambda}+\Lambda)$. Los incrementos individuales se controlan en sus propios niveles.

Si falla el tubo se obtiene pues una brecha a lo sumo $H=O_{\log}(D\sqrt n)$ en uno de $O(n)$ niveles. Para cada nivel la condición de techo del pivote, el cociente de tres puentes en las dos semiventanas y la repulsión cúbica, exactamente como en [4, (A1$'$)], cuestan $O_{\log}((H/(DM^{1/3}))^7)$. Aquí $H/(DM^{1/3})$ tiende a cero como potencia y $n\ll M^{2/3}$, como requiere ese argumento. El volumen total de filas y ventanas es $O_{\log}(\ell M^{5/3})$. Esto prueba (C4). Usamos también la herencia de [2, §6] entre escalas consecutivas. La masa de $G_{2n}\cap G_n^c$ es de potencia arbitrariamente pequeña. Las diferencias de cuerdas en los índices comunes siguen controladas por la estimación espacial anterior y se elige la constante del radio del tubo después de la de pendientes.

**El cero doble en la proyección.** En la notación de [2], $m$ es el número de pares iniciales de incrementos nulos a la derecha del pivote. Al trasladar los saltos truncados se obtiene el peso

$$
W=\Psi_p(m\wedge n_0),\qquad
\Psi_p(j)=p^2-2p(1-p)j+(1-p)^2\binom j2.
$$

Es la suma de $g_p(d)$ desde $d=0$ hasta $d=m\wedge n_0$. Sea $S_n$ la media de $W$ dados el exterior $\mathcal{O}_n$ y el pivote, y sean $X,Y$ los totales en las dos caras. En $G_n$, para $v=n^2/((n+X)(n+Y))$,

$$
|v-p|\lesssim_{\log}p(n^{-1/2}+M^{-1/3}),\qquad
S_n=\left(\frac{v-p}{1-v}\right)^2+O_{\log}(p^2/n).
$$

La segunda fórmula es el cálculo del bloque de [2, §3], con la truncación y las paredes tratadas como en [2, §6]. Los extremos son de orden $nD$, el costo del orden es a lo sumo $n$ y la pérdida por truncación es de potencia arbitraria por $n(Cp)^{n_0}$. El parámetro $p$ de la recompensa entra sólo en el polinomio $\Psi_p$. Así

$$
|S_n|\lesssim_{\log}p^2/n
\quad\text{sobre }G_n .                    \tag{C5}
$$

El desplazamiento de la pendiente de la caja entra al cuadrado.

**Energía inicial y transporte.** En $G_{n_0}$ las medias de $W_j=\mathbf{1}_{\{m\ge j\}}$ son $O(p^j)$ para $j=1,2$. En el complemento basta el peso bruto $O_{\log}(1)$, pues (C4) da

$$
\int_0^V\nu_z(G_{n_0}^c)\,dz
\lesssim_{\log}q\ell^2 M^{-5/3}
\lesssim q M^{-1/3}.
$$

En particular la media del número de saltos con $h\in J$ y $2\le B\le n_0$ es $O_{\log}(q)$ por las identidades de flujo. La isometría del compensador y el transporte de [2, §1] cuestan cada uno $O_{\log}(q)$ en segundo momento. En efecto, los saltos ordinarios aportan a lo sumo $Cp^4\mathbb{E} L(V,M)$, los unitarios $Cp^2 M$ y los demás su conteo por un polilogaritmo. Para el transporte, Cauchy–Schwarz sobre los $n_0$ canales y $w_d\le w_*$ dan esa misma cota para el término con denominador $w_*$.

En la fibra inicial buena se proyecta primero $W$ sobre los datos exteriores y el pasado interior, como en [34, (CB8)]. El test trasladado sólo depende de estos datos. Si $X_0$ es esa proyección, su segundo momento condicional es $O_{\log}(p^3)$. En efecto $|W|\lesssim_{\log} p^2+pW_1+W_2$. Para $W_1$ se usa Jensen. Para $W_2$ la media es $O(p^2)$ y su proyección es $O(p)$, retirando por FKG la restricción creciente sobre el futuro y usando el puente libre en el tubo bueno, como en [4, §2]. Por [2, (5)] la energía integrada de $\mathbf{1}_{G_{n_0}}(X_0-S_{n_0})$ es a lo sumo $O_{\log}(V\ell n_0^3p^3)=O_{\log}(q)$.

**Suma diádica.** Escribimos $G_n$ también para su indicador. Usamos [2, (10)]

$$
G_n S_n-G_{2n} S_{2n}
=G_{2n}(S_n-S_{2n})
+G_n(1-G_{2n})S_n-(1-G_n)G_{2n}S_n .
$$

El primer peso está centrado en la fibra de $2n$ por la torre. En $G_n\cap G_{2n}$ su cuadrado está acotado por $O_{\log}(p^4/n^2)$ por (C5), y en $G_{2n}\cap G_n^c$ la masa es despreciable incluso con los factores polinómicos de [2, (5)]. Por tanto su energía integrada está acotada por

$$
O_{\log}(V\ell n^3 p^4/n^2)
=O_{\log}(q n/\ell).
$$

Para el segundo peso se usan (C4) y (C5) en primera media, obteniendo $O_{\log}(q n^{7/2}M^{-5/3})=O_{\log}(qM^{-1/2})$. Por herencia el último peso es despreciable. El término terminal $G_{n_*}S_{n_*}$ cuesta $O_{\log}(q/n_*)$ por la masa integrada $O(V)$ de los pivotes. Usando la desigualdad temporal de [2, §1] y sumando las normas se obtiene (C3), pues $\sqrt{q M^{1/3}/\ell}=qM^{-1/3}$.

### 5.2. Del conteo local al global

Agrupamos los predecesores según su distancia al borde más cercano. A cada lado se usan bandas de distancias $[m,2m)$ con $m$ diádico entre $\ell$ y $k/2$, cortando la última si hace falta y asignando una sola vez la fila central. Se amplía cada banda en $\lfloor m/4\rfloor$ filas por extremo. El número $M$ de filas resultante es comparable a $m$ y la banda, incluso con sus $n_0$ filas adicionales, deja márgenes de proporción fija. Los dos cortes de la canónica en la ampliación están a distancia $O(m)$ en filas del mismo extremo global. Por (Dur) están en ventanas deterministas de radio $O_{\log}(\ell m^{2/3})$ alrededor de sus tiempos característicos. Bastan pues $O_{\log}(1)$ pares de celdas para aplicar [34, (TRm)] a $|Y_J|$. Truncamos el puntaje en $(kt)^3$ para usar ese lema, con error despreciable por la cola del número total de marcas. La herencia de la canónica identifica su restricción con la canónica de la ampliación. En las cajas deterministas de (TRm) la altura $M'$ sigue siendo comparable a $m$ y la pendiente cumple $\lambda/\ell=1+O_{\log}((M')^{-1/3})$.

Cuando $M'<\ell^{8/5}$ usamos, en lugar de (C3), la cota bruta $O_{\log}(M'/\ell)$ por (CB1) de [34]. En efecto, los saltos de longitud al menos dos se cobran a las omisiones dentro de la banda ampliada en $n_0$ filas, los de longitud uno cuestan $O(pM')$ y los ordinarios tienen costo medio $O(p^2M'\ell)$. Esta contribución es a lo sumo $O_{\log}(\ell^{3/5})$ por banda.

Restan $O(\ell)$ filas por extremo. La suma de sus desplazamientos positivos truncados es $O(\ell+n_0)$ por monotonía. Los ordinarios cuestan $p^2$ por marca y, por (Dur), todos están dentro de rectángulos extremos de duración $O(\ell^2)$ y $O(\ell)$ filas salvo excepción de potencia arbitraria. El máximo libre en cada uno tiene media $O(\ell^2)$. Sumando en las bandas, aplicando la identidad global y absorbiendo $p^2\sigma$ se deduce (C1).

## 6. El segundo y el tercer coeficiente en el modelo local

El cálculo de esta sección es para el modelo estacionario de [P, §5]. Se consideran dos lados independientes con relojes exteriores de tasa $\mu=1+D^{-1}$ y reloj insertado de tasa uno, bajo la ley de omisión de [P, Teo. 15]. Sean $p=(1+D)^{-2}$ la probabilidad bilateral de omisión y $\kappa_D$ la media condicional del costo óptimo de insertar una fila. Con

$$
s_*=\frac{9\sqrt3}{4\pi}-\frac23,\qquad
\kappa=\left(\frac{1+\sqrt5}{2}+s_*\right)^{-1},\qquad
B_*=s_*+\frac16+\frac3{2\sqrt5},
$$

la revisión [RP] da $C_1=\kappa^2 B_*$. Obtenemos además

$$
C_2=\kappa^3 B_*^2+
\kappa^2\left(\frac{16}{27}-\frac{10s_*}{9}
-\frac12-\frac{13}{10\sqrt5}\right).
$$

En particular, al poner $b_P=2\kappa-C_1$ y $c_P=3\kappa-2C_1+C_2$,

$$
\begin{aligned}
\kappa_D&=\kappa+C_1D^{-1}+C_2D^{-2}+O(D^{-3}\log D),\\
p\kappa_D&=\kappa D^{-2}-b_P D^{-3}+c_P D^{-4}
+O(D^{-5}\log D),\\
C_1&=0.2937635971\ldots,\qquad C_2=-0.0453018490\ldots,\\
b_P&=0.6187045487\ldots,\qquad c_P=0.7358731756\ldots .
\end{aligned}                                                     \tag{PL}
$$

El signo de $b_P$ combina el aumento del costo medio condicional y la disminución de la densidad respecto de $D^{-2}$. El segundo efecto domina.

**Demostración.** Según [RP, Teo. 1], si $z(\mu)$ es la raíz mayor de $z+z^{-1}=2+\mu^{-1}$, entonces

$$
\kappa_D=\big(z(\mu)-\mu G_\mu\big)^{-1},\qquad
G_\mu=\sum_{m\ge n\ge0}
\frac{N!(d+1)(d+2)}{(m+2)!(m+1)!\,n!}
\frac{\mu^{2m}}{(2\mu+1)^{N+1}},
$$

donde $N=2m+n$ y $d=m-n$. Denotemos por $W_{m,n}$ el sumando en $\mu=1$ y por $S_f$ la suma de $f W_{m,n}$. Así $S_1=G=1-s_*$. Para tres relojes independientes de tasa uno, en orden débil decreciente desde $(0,0,0)$ y con muerte al perder ese orden, $W_{m,n}$ es la ocupación esperada de $(m,m,n)$. En efecto, el primer cociente es el número de palabras ordenadas por la fórmula de ganchos y cada palabra aporta $3^{-N-1}$.

Sean $j,g$ los dos huecos consecutivos de esos tres relojes. Las funciones $g+1$ y $(g+1)(2j+g+1)$ son armónicas para los incrementos $(1,0),(-1,1),(0,-1)$ de tasa uno en el plano. Al matar, el generador pierde sobre $j=0$ los términos $g+2$ y $g(g+2)$, respectivamente, y sobre $g=0$ el salto hacia $g=-1$ no aporta corrección. La esperanza de ambas funciones sobre la supervivencia tiende a cero. En las coordenadas estrictas iniciadas en $(2,1,0)$, la fórmula de Karlin–McGregor de [P, prueba del Teo. 10(b)] da la masa terminal $t^{-3}\Delta(y)\prod_{i=1}^3 \mathbb{P}(\mathrm{Pois}(t)=y_i)$ en $y_1>y_2>y_3$, con $\Delta(y)=\prod_{i<j}(y_i-y_j)$. Al multiplicar por un polinomio cuadrático en las diferencias e integrar, los momentos centrados dan $O(t^{-1/2})$ para $t\ge1$. Por Dynkin resulta

$$
S_{d+2}=1,\qquad S_{d(d+2)}=1,\qquad
S_d=1-2G,\qquad S_{d^2}=4G-1 .
$$

Por otra parte, $3(n+1)(d+2)W_{m,n+1}=(N+1)dW_{m,n}$, con el convenio $W_{m,m+1}=0$. Al sumar primero en $n$ con $m$ fijo se cancelan los términos con $Nd$ y quedan los pesos $3N$ a la izquierda y $2d^2+7d$ a la derecha. Por tanto $3S_N=5-6G$.

Con esta información las dos derivadas en la unidad son

$$
G'_1=\tfrac23 S_{d-1}=2s_*-\tfrac43,\qquad
G''_1=\tfrac19 S_{4d^2-14d+8-2N}
=\tfrac{56}{9}G-\tfrac{64}{27}.
$$

Escribamos $x=\mu-1$. Para justificar las derivaciones y el resto, usamos como en [RP, §2.1] que $G_\mu=\int_0^\infty p_t^\mu\,dt$, donde para $M_1,M_2,N_0$ Poisson independientes de medias $\mu t,\mu t,t$,

$$
p_t^\mu=\sum_{m\ge n\ge0}\mathbb{P}(M_1=M_2=m,N_0=n)
\frac{(d+1)(d+2)}{(m+1)^2(m+2)} .
$$

Para $t\ge1$, $0\le u\le x\le1/2$ y $j=0,1,2,3,4$,

$$
\left|\partial_\mu^j p_t^\mu\big|_{\mu=1+u}\right|
\le C_j t^{(j-5)/2}(1+u^2t).                                 \tag{GP}
$$

La cota vale incluso sumando valores absolutos tras derivar. En efecto, derivar la masa conjunta $j$ veces la multiplica por una cantidad acotada por $C_j(t^{j/2}+|m-\mu t|^j)$, como se ve de su dependencia $e^{-2\mu t}\mu^{2m}$. Para $m\ge t/2$ el denominador es de orden al menos $t^3$ y el numerador se acota por $C(1+|m-\mu t|^2+|n-t|^2+u^2t^2)$. Se usa $\sup_m\mathbb{P}(M_1=m)\le C t^{-1/2}$ en uno de los dos factores y momentos centrados en los restantes. Para $m<t/2$ basta Chernoff y para $t\le1$ las derivadas están uniformemente acotadas. Esto permite integrar y sumar las dos primeras derivadas en la unidad. En $t\ge x^{-2}$ la integral del error de Taylor de orden dos es $O(x^3)$ por (GP) con $j=0,1,2$. En $t\le x^{-2}$, (GP) con $j=3$ da un resto $O(x^3\log(1/x))$.

El coeficiente de $x^2$ en $\mu G_\mu$ es $G'_1+G''_1/2=16/27-10s_*/9$ y el de $z(\mu)$ es $1/2+13/(10\sqrt5)$. La expansión del recíproco y la multiplicación por $p=x^2/(1+x)^2$ prueban (PL).

**El primer término logarítmico del modelo local.** De hecho, el resto de la segunda línea de (PL) es equivalente a $\kappa^2D^{-5}\log D/(3\pi\sqrt3)$. Sea $\varphi_0$ la densidad normal estándar. Se tiene

$$
\lim_{t\to\infty}t\,\partial_\mu^3 p_t^\mu\big|_{\mu=1}
= \Psi'''(0),\qquad
\Psi(h)=\int_{\mathbb{R}^2}\varphi_0(z-h)^2\varphi_0(w)(z-w)_+^2\,dz\,dw.
$$

En efecto, en $z=(m-t)/\sqrt t$, $w=(n-t)/\sqrt t$ acotados, el multiplicador de la tercera derivada dividido por $t^{3/2}$ tiende uniformemente a $8z^3-12z$, el multiplicador de la tercera derivada de $\varphi_0(z-h)^2$ en $h=0$. El cociente de polinomios con su indicador, multiplicado por $t^2$, converge uniformemente a $(z-w)_+^2$. El teorema local de Poisson y la suma de Riemann dan la integral en compactos. La cola es uniforme por el argumento de (GP) con dos momentos adicionales. Como $\Psi(h)=(2\sqrt\pi)^{-1}\mathbb{E}[(h+\sqrt{3/2}\,Z)_+^2]$ para $Z$ normal estándar, $\Psi'''(0)=1/(\pi\sqrt3)$. Aplicando Taylor a orden tres hasta $x^{-2}$, la integral del cuarto resto es $O(x^3)$ por (GP). Por lo tanto

$$
G_{1+x}-G_1-G'_1x-G''_1x^2/2
\sim \frac{x^3}{3\pi\sqrt3}\log(1/x).
$$

La afirmación se obtiene al expandir el recíproco. Ni este logaritmo ni los coeficientes de (PL) identifican por sí solos los del defecto físico. Para esa identificación hace falta estimar la transferencia a los perfiles elegidos y el efecto de imponer las visitas conjuntamente.

## 7. La media del costo individual en el rectángulo punto a punto

Recuperamos el primer término de corrección de Palm al promediar los perfiles exteriores seleccionados. Los insumos del proyecto para esta sección son [P, Lemas 1 y 6, Teo. 14], la precisión de [RP] sobre el Lema 6, las estimaciones de Charlier de [R, §§1–2] y [T, (MC)], y [34, (Dur), (TRm), (CB1) y el argumento de (AR)].

En la caja de $k$ filas y duración $t=k\ell$, sea $O_r$ la omisión de la fila $r$ por la canónica inferior. Escribimos $c_r$ para la diferencia entre el máximo libre y el mejor peso visitando $r$. Ponemos $c_r=0$ si no hay ninguna marca en $r$. Esta convención sólo afecta una excepción exponencial. Fuera de $O_r$ se tiene $c_r=0$. Definimos $S_k=\sum_r c_r$. Para $k=\ell^{\nu+o(1)}$ con $\nu>2$ fijo, afirmamos

$$
\boxed{\displaystyle
\sum_{r=1}^k\left|\mathbb{E}\left[\mathbf{1}_{O_r}(c_r-\kappa_D)\right]\right|
\lesssim_{\log} \ell+\frac{Q}{D^{1/2}k^{5/18}} .}             \tag{PI}
$$

En particular, junto con (C1),

$$
\mathbb{E} S_k=kp\kappa_D+o(\sigma),
\qquad 2/3<a<9/11.                               \tag{PM}
$$

En efecto, el segundo término de (PI) dividido por $\sigma$ vale $k^{7/18}/D^{7/2}$. El valor de $S_k$ permite optimizar la cadena por separado para cada fila. La diferencia con el costo simultáneo es una cuestión adicional.

### 7.1. Los dos puentes en un corte seleccionado

Escribimos $\Lambda=\log(2+kt)$ y usamos $m=\min(r-1,k-r)$, por ahora $m\ge\ell$. Con $s_m=Dm^{1/3}$, $w_m=s_m^2$, tomamos

$$
H=Dm^{5/9},\qquad
\frac{H}{D^2}\ge D^{1/9},\qquad
\frac{\sqrt H}{s_m}=D^{-1/2}m^{-1/18}.
$$

El perfil privado del prefijo hasta la fila $r-1$ es $A$ y el del sufijo desde $r+1$ es $C$, decreciente. Escribimos $L^\circ=\sup(A+C)$ y $s$ para el extremo derecho de la última meseta máxima. En $s$ hay una caída de $C$, salvo el caso de borde. Por [34, (Dur)] en la caja privada de $k-1$ filas, aplicado a la parte de $m$ filas,

$$
|s-t(r-1)/(k-1)|\lesssim_{\log}w_m
$$

salvo probabilidad de potencia arbitraria. Se admiten los dos límites laterales. Las ventanas de radio $H$ están dentro de la caja.

Leemos los incrementos desde $s$ como en [P, §1]. En el futuro $P(u)=C(s)-C(s+u)$ y $Q_0(u)=A(s+u)-A(s)$, en el pasado $P(u)=A(s)-A((s-u)-)$ y $Q_0(u)=C((s-u)-)-C(s-)$. En cada caso $N_0$ es la cuenta correspondiente de la fila $r$. Se usan $Q_0,N_0$ para distinguir estos relojes de la escala $Q$ y del conteo de omisiones. Ponemos

$$
T(u)=\sup_{v\le u}\{Q_0(v)+N_0(u)-N_0(v)\},\qquad
I=T-Q_0,\qquad J=P-T .
$$

La cadena vive si $J\ge0$. Por [P, Lemas 1 y 6], en el evento $O_r$ ambas cadenas viven hasta sus respectivos extremos y, si la fila contiene alguna marca, $c_r=\min(m^-,1+m^+)$, donde $m^\pm$ son los mínimos de $J$ justo después de los saltos de $N_0$ en cada lado. Los mínimos vacíos son infinitos. Para la prueba del Lema 6 se usa la corrección variacional de [RP, §1].

**Regularidad previa a la selección.** Salvo probabilidad $O_A(\ell^{-A})$, en los dos sentidos y en todas las ventanas indicadas, los incrementos de las dos primeras líneas de cada cara, en su orientación creciente y en subintervalos de largo $v\le 4H$, son $\mu v+O_{\log}(1+\sqrt v)$, con $\mu=1+1/D$. Para $N_0$ se usa tasa uno. En efecto [R, (MF)] y el argumento de secantes de [T, (MC)] se aplican por separado a una cara de $n\ge m$ filas. El corredor de esa cara está contenido en el suyo de anchura $O_{\log}(w_n)$ y los intervalos son menores que $w_n$. La versión para longitudes menores que $\ell$ se obtiene directamente por las duplicaciones de [R, §2] para la suma de las primeras una o dos líneas y luego por diferencia. Basta aplicar las cotas en extremos enteros y redondear por monotonía. Cambiar la pendiente privada $t/(k-1)$ por $\ell$ cuesta $O(v/(Dk))$, absorbible en el error. Aumentando las constantes se admiten las uniones polinómicas. En particular, en cada semiventana, si

$$
(u_1,u_2,u_3)=(P(H),Q_0(H),N_0(H)),\qquad i=I(H),\qquad j=J(H),
$$

entonces

$$
(u_1,u_2,u_3)=(\mu H,\mu H,H)+O_{\log}(\sqrt H),\qquad
i\lesssim_{\log}D .                                   \tag{PT}
$$

Para lo último se maximiza $-v/D+O_{\log}(1+\sqrt v)$.

**Separación respecto de los pisos.** En ambas mitades pedimos que cada cuerda de la primera línea quede a distancia al menos $\sqrt H\,\Lambda^{K_1}$ por encima de la segunda línea, con $K_1$ arbitrariamente grande pero fijo. La probabilidad de fallo, sin condicionar a la omisión, es a lo sumo

$$
O_{\log}\big((\sqrt H/s_m)^5\big).                    \tag{PF}
$$

Damos la adaptación de [R, (1)] a caras de tamaños desiguales. Por la regularidad ya probada, un fallo implica en un centro determinista $z$ de malla $H$ a distancia $\le H$ de $s$ una brecha $\le B_0=O_{\log}(\sqrt H)$ y un techo $A(v)+C(v)\le A(z)+C(z)+B_0$ en $[z-w_m,z+w_m]$. Se ensayan $O_{\log}(w_m/H)$ centros. Los incrementos de las dos líneas de la cara con brecha pequeña y de la primera de la otra en las dos mitades de largo $w_m$ son $\mu w_m+O_{\log}(s_m)$ por la misma estimación de secantes, ahora en longitud $w_m\le w_n$. En el centro, la probabilidad de la brecha es $O_{\log}((\sqrt H/s_m)^3)$ por [M, Prop. 5.8], usando $s_n\ge s_m$ y la pendiente local comparable con $\ell$. Fijadas las puntas, al retirar los pisos por FKG como en [R, §1], el cociente de tres puentes [R, (2)] acota la probabilidad del techo en cada mitad por $O_{\log}((\sqrt H/s_m)^2)$, pues los diámetros en los extremos son $O_{\log}(\sqrt H)$ y $O_{\log}(s_m)$. Los desplazamientos cruzados son comparables con $w_m$. Los módulos usados para pasar al centro se descartan antes de condicionar en las puntas. Multiplicar las tres cotas y sumar en los centros prueba (PF).

**Ley en las dos semiventanas.** En la medida con indicador $O_r$, fijamos $s$, los datos exteriores de $A,C,N_0$ fuera de las semiventanas, sus valores a ambos lados del corte, los pisos, los totales y, en cada lado, $I(H)=i$. Se obtiene un producto de dos leyes de tres puentes de Poisson, con los pisos indicados, supervivencia hasta $H$ y estado final $i$ para la primera coordenada. Para justificar la desintegración con $s$ aleatorio, se suma sobre las caídas de $C$ y se marca una en $s$. En una celda determinista que contiene a $s$, ampliada en $2H$ por lado, se usa la propiedad de Gibbs de Charlier. En la densidad de tiempos ordenados antes de imponer los pisos, distinguir uno de los saltos de $C$ deja, para $s$ fijo, densidad constante en los tiempos restantes. Se fija entonces el exterior hasta llegar a $s\pm H$. El salto distinguido no entra en los tres conteos. Por [P, Lema 1], pedir que sea la última salida del máximo privado y que haya omisión equivale a la supervivencia en las dos caras hasta los extremos físicos. En efecto $P\ge T\ge Q_0$ da la maximalidad privada con la unidad estricta en el futuro. El ensayo de la continuación a partir de $H$ depende sólo de los totales, de $i$ y del exterior por la recursión de $T$. Por tanto no repondera las palabras dentro de las semiventanas.

### 7.2. Una convolución exacta para el costo de un puente

Quitamos por el momento los pisos. Para $a_1\ge a_2\ge a_3\ge0$, $\mathcal{F}(a_1,a_2,a_3)$ denota el número de palabras que mantienen ordenados en sentido débil los tres conteos y terminan en $(a_1,a_2,a_3)$, y vale cero fuera de ese dominio. El número de palabras de totales $\mathbf{u}=(u_1,u_2,u_3)$ con supervivencia y $I(H)=i$ es

$$
\mathcal{F}(\mathbf{a}),\qquad
\mathbf{a}=(u_1,u_2+i,u_3-i),\qquad
j=a_1-a_2,\quad g=a_2-a_3,                                       \tag{PW}
$$

si $g\ge i$ y cero en otro caso. En la segunda identidad de [P, Teo. 14] se comparan los coeficientes de las tres tasas tras retirar la exponencial común. Para huecos finales $(j,g)$, el peso $(\lambda_Q/\lambda_N)^{g-i}$ convierte los conteos ordenados $(a_1,a_2,a_3)$ en los exponentes $(a_1,a_2-i,a_3+i)$ de $(\lambda_P,\lambda_Q,\lambda_N)$, lo que da (PW).

Bajo (PT) se tiene $g\sim H/D\gg i$. Por la fórmula de ganchos, con $n_0=\sum a_l$,

$$
\mathcal{F}(\mathbf{a})=\frac{n_0!}{a_1!a_2!a_3!}
\frac{(j+1)(g+1)(j+g+2)}{(a_1+1)(a_1+2)(a_2+1)}.               \tag{PH}
$$

Así la probabilidad de (PW) en tres puentes antes de imponer pisos es al menos $\exp(-\Lambda^{C})$ para algún $C$ fijo. En efecto el cambio de factoriales cuesta el producto de $(u_3-l)/(u_2+1+l)$ para $0\le l<i$, con logaritmo de magnitud $O_{\log}(1)$ por (PT). El otro factor es al menos de orden $H^{-3}$. Por la concentración de puentes uniformes la probabilidad de tocar los pisos separados es a lo sumo $C\exp(-c\Lambda^{2K_1})$ antes de condicionar. Elegimos $K_1$ después de los exponentes de (PT). Por división, trabajar sin pisos bajo (PW) cuesta una probabilidad de potencia arbitraria. Sólo se restringen los datos ya fijados, sin imponer las cotas de incrementos interiores al promediar el puente.

**Última subida desde el segmento inferior.** Usamos variables formales $x,y,z$ para las letras $P,Q_0,N_0$. Sea $F_i$ la serie que cuenta las palabras de (PW) para todos los totales y sea

$$
\mathcal{G}=\sum_{u\ge v\ge0}\mathcal{F}(u,u,v)(xy)^u z^v,\qquad
V_0=0,\quad V_1=1,\quad V_{l+1}=V_l-xy V_{l-1}.
$$

Para $R\ge1$ y $j\ge R$, la cantidad de esas palabras con $J\ge R$ justo después de todos los saltos de $N_0$ es

$$
[x^{u_1}y^{u_2}z^{u_3}]\,\Psi_R F_i,\qquad
\Psi_R=\frac{x^R}{V_{R+1}-xy\mathcal{G} V_R}.                       \tag{PC}
$$

En efecto, antes del primer acceso a $(0,R)$ sólo puede haber letras $P,Q_0$. La serie de primer arribo desde $(0,l)$, $0\le l<R$, es $x^{R-l}V_{l+1}/V_{R+1}$, por la recursión de dos pasos en el segmento. Desde $(0,R)$ la cadena trasladada en $J$ tiene las reglas originales, salvo que puede salir hacia abajo con $Q_0$ desde esa misma esquina. Cada salida con retorno contribuye $\mathcal{G}\,y\,xV_R/V_{R+1}$. Aquí $\mathcal{G}$ cuenta los tramos desde la esquina a sí misma por (PW). La descomposición en la última subida desde $R-1$ deja después una palabra contada por $F_i$, lo que demuestra (PC).

Evaluamos las series con las probabilidades de las tres letras,

$$
\boldsymbol\pi=(x,y,z)=\frac{(\mu,\mu,1)}{2\mu+1}.
$$

Entonces $\mathcal{G}(\boldsymbol\pi)=(2\mu+1)G_\mu$ y $\Psi_R(\boldsymbol\pi)=q_R^\mu$, la cola estacionaria unilateral de [RP, Teo. 1]. Esto sigue al dividir $V_l$ por $x^{l-1}$ en (PC). Ponemos $\Psi_0=1$. Si $\psi_{\mathbf{b}}$ son los coeficientes de $\Psi_R$ y $w=\sum b_l$, para $2\le B\le H$ tenemos uniformemente en $R$ la cota

$$
\sum_{\mathbf{b}}\psi_{\mathbf{b}}\boldsymbol\pi^{\mathbf{b}}
\sqrt{\min(w,B)}\lesssim 1+\log B.                   \tag{PG}
$$

Los tramos del segmento inferior tienen cola exponencial en su longitud porque no contienen $N_0$. El factor geométrico de retorno tiene masa $\le\mu G_\mu$, menor que una constante $<1$ para $D$ grande, pues $xV_R/V_{R+1}$ es una probabilidad y $y=x$. Para $\mathcal{G}$ se usa (GP) con $j=0$. La masa de sus palabras de longitud $\ge L$ es $O(L^{-1/2})$. En efecto, al integrar la probabilidad de estar vivo en la esquina a tiempos $\ge c L$, cada palabra de longitud $w\ge L$ aporta una fracción uniforme de su integral total por la cola de una gamma de forma $w+1$ y tasa $2\mu+1$, si $c>0$ es pequeño. La suma diádica da (PG) para este factor. La subaditividad de $\sqrt{\min(w,B)}$ y la suma geométrica prueban la cota para $\Psi_R$.

**Aproximación de los coeficientes cortos.** Tomamos $B=\lfloor H/\Lambda^{K_2}\rfloor$ para un $K_2$ fijo grande. Para $1\le R\le\Lambda^{C_0}$, con $C_0$ fijo, y bajo (PT), si $j\ge R$ se tiene

$$
\left|\sum_{w\le B}\psi_{\mathbf{b}}
\frac{[x^{u_1-b_1}y^{u_2-b_2}z^{u_3-b_3}]F_i}
{\mathcal{F}(\mathbf{a})}-q_R^\mu\right|
\lesssim_{\log} H^{-1/2}+\frac{1}{1+j}.                   \tag{PQ}
$$

La suma es sobre vectores $\mathbf{b}$. Damos los detalles porque aquí la aproximación debe tener error menor que $D^{-1}$.

Basta considerar $|b_l-w\pi_l|\le\sqrt{w}\,\Lambda^{K_3}$ para cada $l$, con $K_3$ grande y luego $K_2$ aún mayor. En efecto, las palabras del prefijo de longitud $w$ forman un subconjunto de todas las palabras de esa longitud, sin multiplicidad por la descomposición en el último ascenso. Su masa atípica es $O(e^{-c\Lambda^{2K_3}})$ por Hoeffding. El cociente de multinomiales de (PH), dividido por $\boldsymbol\pi^{\mathbf{b}}$, es

$$
\frac{\mathbb{P}(\mathrm{Mult}(n_0-w,\boldsymbol\pi)=\mathbf{a}-\mathbf{b})}
{\mathbb{P}(\mathrm{Mult}(n_0,\boldsymbol\pi)=\mathbf{a})}.
$$

El denominador es $\ge\exp(-\Lambda^C)$ por (PT) y Stirling, y el cociente de los factores restantes es a lo sumo polinómico. Así la parte atípica cuesta una excepción de potencia arbitraria.

Para los vectores típicos, este cociente es $1+O_{\log}(\sqrt{w/H})$. Para verlo se escribe el logaritmo de la masa en $(n,\mathbf{c})$ por Stirling como

$$
-n\sum_l r_l\log(r_l/\pi_l)-\log(2\pi n)
-\tfrac12\sum_l\log r_l+O(H^{-1}),\qquad r_l=c_l/n .
$$

Ambas proporciones distan $O_{\log}(H^{-1/2})$ de $\boldsymbol\pi$ y difieren en $O_{\log}(\sqrt w/H)$. La derivada tangencial de la entropía relativa es $O_{\log}(H^{-1/2})$ en el segmento y su valor es $O_{\log}(H^{-1})$. El error en el logaritmo es por tanto $O_{\log}(\sqrt{w/H})$, uniformemente pequeño al elegir $K_2$. Por la construcción, $\mathbf{b}=(u+R,u,v)$ para algunos $u,v$. El hueco $j$ se convierte en $j-R$ y el cambio del otro es a lo sumo $O_{\log}(\sqrt w+w/D)$. Como $g\sim H/D$ y $D\le\sqrt H$, sigue siendo mayor que $i$. Los factores restantes de (PH) aportan

$$
\left(1-\frac R{j+1}\right)
\left(1+O_{\log}(\sqrt{w/H})\right).
$$

Sumando con (PG) y acotando la cola de la propia $\Psi_R$ por $O((1+\log B)/\sqrt B)$ se obtiene (PQ).

### 7.3. Promedio de las caras y fin de la prueba

Para $a_0\le H$ y $b\ge0$, sea $\mathcal{R}(a_0,b)$ la unión de estos dos sucesos siguientes.

- existe $v$ a distancia $\ge a_0$ de $s$ con $A(v)+C(v)\ge L^\circ-b$, admitiendo valores laterales.

- existe una cadena de déficit $\le b$ respecto de $L^\circ$ con alguna marca de $r$ a distancia $\ge a_0$ de $s$.

Usamos, para $a_0$ entre $B/10$ y $H$,

$$
\mathbb{P}(O_r,\mathcal{R}(a_0,b))
\lesssim_{\log}\min\{1,(b+1)/\sqrt{a_0}\}\mathbb{P}(O_r)+O_A(\ell^{-A}).
\tag{PR}
$$

Explicamos la extensión de [34, (AR)] en la escala y en el tipo de competidor. En una celda de longitud $a_0/4$ que contiene $s$ se remuestrea $C$ para un competidor futuro y $A$ para uno pasado. Se reparte el total de las dos celdas vecinas con la binomial truncada por el piso, con las listas de [T, (AC)]. El total es comparable con $a_0$ y el desequilibrio es $O_{\log}(\sqrt{a_0})$ por las secantes ya usadas, pues $H\ll w_m$ y ambas caras tienen al menos $m$ filas. Subir la celda central en $d$ lleva el máximo privado a $L^\circ+d$, conserva su último cruce y mantiene $O_r$, porque todo competidor aumenta en a lo sumo $d$. Para un competidor futuro se mayoran los dos ensayos por los máximos con cruce privado, o con última marca en $r$, a la derecha de las tres celdas. Ambos máximos quedan fijos, pues sólo leen $C$ en el exterior de esas celdas. La cara pasada usa la primera marca. Hay a lo sumo $\lfloor b\rfloor+1$ repartos contribuyentes por máximo y al menos $\sqrt{a_0}/\Lambda^{C}$ imágenes de peso comparable hacia arriba por los cocientes binomiales. Se compara el mayor peso contribuyente con la suma de sus imágenes. Los sucesos $O_r$ con $s$ en celdas distintas son disjuntos, lo que da (PR) al sumar. No se impone regularidad en las imágenes.

**Tres aplicaciones de (PR).** Primero, para cada lado, si $j=J(H)\le b$ e $I(H)=0$, se tiene $P(H)-Q_0(H)\le b$, un cruce privado de pérdida a lo sumo $b+1$. Si $I(H)>0$, un punto que realiza el supremo en $T(H)$ usa un intervalo no vacío de marcas de $N_0$ y de longitud $<H/2$. En efecto, en cualquier subintervalo de longitud $\ge H/2$ la cuenta de $N_0$ es estrictamente menor que la de $Q_0$ por las cotas de incrementos y $\sqrt H/D\gg\Lambda^C$ para toda constante fija. Así hay una visita a distancia $\ge H/2$ con déficit $\le b+1$. La unidad cubre el desplazamiento futuro de [P, Lema 6]. Aplicando (PR) en niveles diádicos hasta $\sqrt H$ y usando la cota trivial por encima de ese nivel,

$$
\mathbb{E}\frac{\mathbf{1}_{O_r}}{1+j}
\lesssim_{\log} H^{-1/2}\mathbb{P}(O_r)+O_A(\ell^{-A}).              \tag{PJ}
$$

Aquí y abajo el término del lado izquierdo se interpreta como cero si el corte no admite las dos ventanas, caso incluido en las excepciones.

Segundo, si $j\ge R$ y el prefijo de (PC) tiene longitud $>B$, en su último ascenso se cumple $I=0$, $P-Q_0=R$. Ese instante queda a distancia $\ge B/10$ de $s$ salvo excepción de potencia arbitraria, pues las tres cuentas juntas en longitud $B/10$ son menores que $B$ por regularidad. Por (PR) con $b=R+1$ la masa total de esos prefijos en $O_r$ es $\lesssim_{\log}H^{-1/2}\mathbb{P}(O_r)+O_A(\ell^{-A})$. Esta cota se aplica en la ley original, donde los pisos están presentes. Para $j<R$ basta el error $R/(1+j)$ de (PJ).

Tercero, pasar del mínimo hasta $H$ al mínimo hasta el extremo físico, para umbrales $R\le\Lambda^{C_0}$, sólo puede cambiar una cola si hay una visita a distancia al menos $H$ de déficit $\le R+1$, por la fórmula de [P, Lema 6]. Esto se paga otra vez por (PR).

**Las dos caras.** Para $R\ge1$ aplicamos (PQ) al umbral $R$ en el pasado y $R-1$ en el futuro. Para umbral cero usamos probabilidad uno. Se multiplican las probabilidades de los dos ensayos cortos condicionados a los datos de la desintegración, con el error de retirar los pisos ya estimado. Como los factores son probabilidades, sumamos los errores. Obtenemos así, después de integrar (PJ), los dos descartes restantes de (PR) y (PF), que para $R\le\Lambda^{C_0}$,

$$
\left|\mathbb{P}(O_r,c_r\ge R)-\mathbb{P}(O_r)q_R^\mu q_{R-1}^\mu\right|
\lesssim_{\log} H^{-1/2}\mathbb{P}(O_r)+(\sqrt H/s_m)^5+O_A(\ell^{-A}).
\tag{PLT}
$$

La misma cota vale al introducir un test de valor absoluto $\le1$ medible en los datos fijados en la desintegración, en ambos términos y dentro de sus respectivas esperanzas. La cota de los prefijos largos se aplica a la diferencia de indicadores antes de estimar el test por uno.

La cola de $q_R^\mu$ es exponencial uniforme por [RP, Teo. 1]. En la caja original, salvo probabilidad $O_A(\ell^{-A})$, simultáneamente $c_r\le\Lambda^{C_0}$ para $C_0$ suficientemente grande, incluso en las filas de borde. Para verlo, si $s\le t/2$ tomamos la primera marca de $r$ posterior a $s$, a distancia $O_A(\Lambda)$, y pagamos como máximo el decremento de $C$ hasta esa marca. Si $s>t/2$ se usa la marca anterior y $A$. La cara utilizada tiene una duración de al menos $t/3$ en el intervalo examinado, y a lo sumo $k$ filas. Por la comparación estacionaria [M, Prop. 6.2 y Lema 9.2] sus incrementos en intervalos de longitud $O_A(\Lambda)$ son $O_A(\Lambda)$ tras redondear y unir sobre la malla entera. Aquí se puede usar una tasa de comparación constante grande, pues $k=o(t)$. Una cara vacía tiene incremento cero. Fuera del evento regular se paga el total de marcas por Cauchy–Schwarz. Así se puede sumar (PLT) hasta el corte y usar $\sum_{R\ge1}q_R^\mu q_{R-1}^\mu=\kappa_D$.

**Suma hasta los bordes.** Para las distancias $m\in[M,2M)$, $M\ge\ell$, la suma de las probabilidades de omisión es $O_{\log}(M/\ell)$. En efecto, se amplía la banda en $\lfloor M/4\rfloor$ filas por extremo y se aplican [34, (Dur), (TRm), (CB1)] como en el paso del conteo local al global. El número de celdas de extremos es polilogarítmico y el intervalo central deja márgenes fijos. Precisamos que (CB1) basta para las cajas deterministas de hasta $O(\ell^2)$ filas. Para las mayores, por (C3) se aplica la identidad del peso $g_p$ en la banda ampliada a la izquierda en $n_0$ filas. Los saltos que cubren las omisiones parten en esa banda salvo la excepción de bloques y $\sum(B-1)_+\le Y_J+2p\sum B\le |Y_J|+O(pM)$. Esto da la misma cota $O_{\log}(M/\ell)$ antes de aplicar (TRm). Como

$$
H^{-1/2}=D^{-1/2}m^{-5/18},\qquad
(\sqrt H/s_m)^5=D^{-5/2}m^{-5/18},
$$

la contribución por banda es $O_{\log}(D^{-5/2}M^{13/18})$. La suma geométrica está dominada por la última banda. Para las $O(\ell)$ filas restantes basta la cota simultánea del costo. Se obtiene (PI).

El test permitido en (PLT) no incluye automáticamente los costos de las demás filas, pues éstos pueden leer los relojes internos de los rectángulos que generan los perfiles privados. Por esta razón (PM) es una afirmación de media. Para concluir a escala de fluctuación aún hace falta justificar la concentración y la comparación entre $S_k$ y la pérdida de la altura física.

## 8. Excursiones largas con déficit polilogarítmico

**Lema.** Sea $k=\ell^{\nu+o(1)}$, con $3\le\nu<\infty$ fijo. Tomemos $B=\Lambda^{C_0}$ para $C_0>0$ fijo y $0<\delta<1/10$. En la caja libre entera de $k$ filas y duración $t=k\ell$, sea $\pi$ la canónica de menor etiqueta. Llamemos $\mathcal{R}$ al conjunto de filas $r$ omitidas por $\pi$ para las que existe una cadena rival de déficit global a lo sumo $B$ con la siguiente propiedad. Entre dos marcas comunes consecutivas de filas $i,j$, incluidos los extremos ficticios de filas $0,k+1$, se tiene $i<r<j$ y $j-i\ge\ell^\delta$. La rival puede depender de $r$. Entonces

$$
\mathbb{E} |\mathcal{R}|\lesssim_{\log}
\frac{Q}{D\ell^{\delta/3}} .                       \tag{AL}
$$

Tampoco se requiere que la rival recoja una marca en $r$.

**Prueba.** Usamos [34, (Dur), (Sep), (AC1)] en la caja global, con $s_h=Dh^{1/3}$ y $w_h=\ell h^{2/3}$. A diferencia de la aplicación de [34, §7], el déficit admisible está ya fijado en $B$ en todas las escalas. Los tres lemas se aplican con dimensiones polinómicas en $\ell$ y no se necesita la cota de dispersión (SP).

Fijemos $h$ diádico y consideremos longitudes $h\le j-i<2h$ con $h\ge\ell^\delta/2$. Dividimos las filas en bloques deterministas de $m=\lfloor h/32\rfloor$ filas, salvo un posible resto final. En cada bloque completo incluimos en una malla las fronteras de $\lceil\Lambda^2\rceil$ subbloques equilibrados. Retenemos los cortes $f$ entre las filas $f$ y $f+1$ con $\min(f,k-f)\ge h/16$. La familia $\mathcal{F}_h$ resultante tiene $O_{\log}(k/h)$ elementos y cada intervalo de $6h+2$ filas contiene $O_{\log}(1)$ de ellos.

Completamos $\pi$ por sus últimos cruces óptimos con las convenciones laterales de [34, §6.1]. Todo arco testigo contiene un bloque completo en cada una de las bandas comprendidas entre las fracciones $1/8$ y $1/4$, y $3/4$ y $7/8$, de su longitud en filas. En ambos bloques las dos restricciones son disjuntas en marcas y de déficit a lo sumo $B$ por sustitución entre los cortes propios. Por (Dur) la duración de la canónica es comparable con $m\ell$. Como $m\gg\Lambda^6$ y $B\ll s_m/\Lambda$, por (Sep) hay, en cada bloque, un corte de $\mathcal{F}_h$ con separación en tiempo al menos $c w_m\Lambda^{-4/3}\ge w_h/\Lambda^3$ para $\ell$ grande. Los dos cortes distan al menos $h/3$ filas entre sí. Estas conclusiones son simultáneas para todos los testigos, salvo un evento de probabilidad $O_A(\ell^{-A})$ para cualquier $A$ fijo.

Sea $\mathcal{A}_f$ el evento de que exista alguna cadena de déficit $\le B$ separada de $\pi$ en el corte $f$ por al menos $w_h/\Lambda^3$. Sea $W_f^-$ el número de omisiones de $\pi$ en las filas $r\le f$ con $|r-f|\le3h$ y $W_f^+$ el análogo en las filas $r>f$. Para cada $r$ con testigo de esta escala, uno de los dos cortes anteriores queda a distancia al menos $h/6$ de $r$, y ambos están a distancia a lo sumo $3h$. Por tanto, si $\mathcal{R}_h$ denota el conjunto de esas filas, fuera de la excepción

$$
|\mathcal{R}_h|\le
\sum_{f\in\mathcal{F}_h}\mathbf{1}_{\mathcal{A}_f}(W_f^-+W_f^+).
$$

La desigualdad es de conjuntos cubiertos. No se suman arcos ni se supone unicidad de la rival en un corte.

Cada $W_f^\pm$ se lee en la restricción de la canónica a su lado del corte. La versión canónica de (AC1), moviendo el perfil del lado opuesto, da

$$
\mathbb{E}[\mathbf{1}_{\mathcal{A}_f} W_f^\pm]
\lesssim_{\log} \frac{B+1}{s_h}\mathbb{E} W_f^\pm+O_A(\ell^{-A}),
$$

pues $h\ge\ell^{\delta/2}$ y $B/s_h$ decrece como potencia. Por el solapamiento de la malla, $\sum_f(W_f^-+W_f^+)\lesssim_{\log}N$ determinísticamente, y $\mathbb{E} N\lesssim_{\log} Q$ por (C1). Pagando la excepción inicial por $k$ y eligiendo $A$ antes de las uniones, obtenemos $\mathbb{E}|\mathcal{R}_h|\lesssim_{\log} Q/(D h^{1/3})$. Sumar la serie diádica prueba (AL).

## 9. Dos omisiones próximas en una caja determinista

Fijemos $0<\delta<1/10$, $M\asymp\ell^\delta$, $V=M\lambda$, $\lambda\asymp\ell$, $0<\alpha<1/2$ y $B=\Lambda^{C_0}$ con $C_0$ fijo. Trabajamos con $M$ filas y extremos temporales *deterministas* $0,V$. Una fila es evitable si alguna cadena de peso $\ge L(V,M)-B$ no recoge marcas en ella. Se permite una cadena distinta para cada fila. Entonces

$$
\boxed{\displaystyle
\mathbb{P}\big\{\text{al menos dos filas evitables en }
[\alpha M,(1-\alpha)M]\big\}
\lesssim_{\log} M^5/\ell^2 .}                             \tag{Par}
$$

La estimación no condiciona a que una geodésica exterior haya escogido los extremos de la caja.

**Una cota inferior simultánea para los gradientes.** Escribamos $A_i(s)=L(s,i)$, $A_0=0$, $y_i(s)=A_i(s)-A_{i-1}(s)$. Si $s\ge256 M$, para índices distintos $i$ de un conjunto $I\subset\{1,\ldots,M\}$ y $b_i\ge0$,

$$
\mathbb{P}\{y_i(s)\le b_i\text{ para }i\in I\}
\le \prod_{i\in I}\min\{1,16(1+b_i)\sqrt{M/s}\}+Ce^{-cM}.         \tag{Par1}
$$

Para probarlo añadimos una fila cero con fuente $P_\rho$ de tasa $\rho=1+\eta$, $\eta=16\sqrt{M/s}$, e inicializamos los gradientes en las filas $1,\ldots,M$ con geométricas independientes de media $1/\eta$, como en [M, Lema 5.2]. La altura inicial en $M$ es su suma $U$. Salvo probabilidad $Ce^{-cM}$,

$$
U\le\sqrt{Ms},\qquad
L(s,M)\le s+8\sqrt{Ms},\qquad P_\rho(s)\ge s+12\sqrt{Ms},
$$

por [M, Lema 5.1 y Cor. 5.3(b)] y Chernoff. Así, en cada nivel, las contribuciones que parten del borde inicial sin usar la fuente valen a lo sumo $U+L(s,M)<P_\rho(s)$. Las alturas estacionarias en $s$ coinciden simultáneamente con las del sistema de la misma fuente e inicialización nula.

Un reloj en la fila $i\ge1$ añade una unidad a $y_i$ y quita una al primer gradiente positivo de índice mayor, si existe. La operación preserva el orden coordenado. En efecto, si las dos extracciones ocurren en índices diferentes, la extracción del perfil mayor ocurre antes y en una coordenada nula del menor. La fuente adicional sólo quita una unidad al primer gradiente positivo. Por tanto el sistema de inicialización nula con fuente tiene gradientes menores o iguales que el original sin fuente. Usando la ley producto estacionaria a tiempo $s$ obtenemos (Par1). Lo mismo vale en la orientación inversa. También usaremos que reiniciar todos los gradientes en cero en un corte intermedio sólo los disminuye a tiempos posteriores en el sentido de lectura.

**Condiciones necesarias en la marca de llegada.** Sea $C_i(u)=L((u,V],\{i,\ldots,M\})$, y llamemos gradientes inversos a $C_i-C_{i+1}$. Por [34, (Dur)], salvo una excepción de potencia arbitraria, toda omisión interior de una cadena de déficit $\le B$ queda entre dos marcas consecutivas de esa cadena en filas $h$ y $j\ge h+2$. La segunda tiene tiempo $u\in[c_\alpha V,(1-c_\alpha)V]$, y ambas filas están en $[\alpha M/2,(1-\alpha/2)M]$ para $M$ grande. En efecto, no puede quedar vacía una subfranja de $\lfloor\alpha M/4\rfloor$ filas, pues los cortes pueden completarse con duración cero en ella. Los cortes inmediatamente antes y después de la fila de llegada localizan su tiempo por (Dur), aplicado a prefijo y sufijo.

Al conservar la marca de llegada y optimizar el prefijo hasta $j$, o bien al suprimirla y optimizar desde $h$ después de $u$, se obtiene

$$
A_j(u-)-A_h(u-)\le B,\qquad C_h(u)-C_j(u)\le B+1.                  \tag{Par2}
$$

Para un salto $j-h\ge3$ basta exigir los tres últimos gradientes de cada diferencia. Por Mecke en la marca $(u,j)$ y (Par1) en los dos exteriores independientes, su probabilidad, sumada en las filas e integrada en el tiempo, es $O_{\log}(MV\ell^{-3})$.

**Dos llegadas distintas.** Quedan dos saltos de longitud dos. Sus filas de partida $h,h'$ son distintas, ya que las filas omitidas lo son. Aplicamos Mecke doble a las marcas de llegada en $u<v$ y ponemos $H=v-u$. Usamos los perfiles sin las marcas distinguidas, aumentando en dos los umbrales de (Par2), pues cada valor de paso cambia a lo sumo en dos. Esto permite trabajar con relojes ordinarios a tiempos fijos.

En $[0,u)$ exigimos los dos gradientes directos de la primera llegada y en $(v,V]$ los dos inversos de la segunda. Para $H\le\ell$ podemos exigir además en cada exterior un gradiente distinto, procedente del otro salto, con cota $O_{\log}(\sqrt{1+H})$. En efecto los dos pares de índices tienen a lo sumo un elemento común. Además para cada nivel considerado

$$
A_i(v-)-A_i(u-)=H+O_{\log}(\sqrt{1+H}),\qquad
C_i(u)-C_i(v)=H+O_{\log}(\sqrt{1+H})
$$

salvo probabilidad de potencia arbitraria. La cota inferior usa el reloj de la propia fila. Para la superior aplicamos la prueba de [M, Prop. 6.2] en horizonte $v$ con $M$ filas, y en horizonte $V-u$ en sentido inverso. Ambas pendientes son comparables con $\ell$, los tiempos iniciales exceden el octavo del horizonte y el exceso de tasa $O_{\log}(\ell^{-1/2})$ se absorbe en el error. Las potencias de excepción se eligen antes de integrar en Mecke. Al restar niveles consecutivos se obtiene la afirmación. Descartamos la excepción antes de usar la independencia. Por (Par1) las condiciones necesarias de los dos exteriores cuestan en conjunto

$$
O_{\log}\left(\ell^{-2}
\min\{1,(1+H)/\ell\}\right).
$$

En el último tercio de $(u,v)$ reiniciamos los gradientes directos en cero y exigimos los dos de la segunda llegada a su término. En el primer tercio hacemos lo mismo en sentido inverso para la primera llegada. Son condiciones necesarias por la monotonía ya probada, y estos dos ensayos y los dos exteriores se leen en cuatro intervalos disjuntos. Cada ensayo interior cuesta $O_{\log}(M/(1+H))$ por (Par1) para $H/3\ge256M$ y por la cota trivial en el resto. Así, sumando los $O(M^2)$ pares de filas, la contribución es a lo sumo, salvo factores logarítmicos,

$$
C M^2 V\frac{M^2}{\ell^2}
\left(\int_0^\ell\frac{dH}{\ell(1+H)}
+\int_\ell^\infty\frac{dH}{(1+H)^2}\right)
\lesssim_{\log} M^5/\ell^2 .
$$

El término de una sola llegada se absorbe en esta cota. Esto prueba (Par).

## 10. Una desigualdad de signo para la corrección física

Tomamos $k=\ell^{\nu+o(1)}$ con $3\le\nu<\infty$ fijo y en el mismo entorno reflejado de [M] comparamos $E_k=L-h_F$ con el costo individual $S_k$. Los insumos adicionales de esta sección son [34, (AC2), (TRm)] y la reparación de [M, §12]. Proponemos la cota

$$
\boxed{\displaystyle
\mathbb{E}(E_k-S_k)_+\lesssim_{\log}
\ell+R\,\ell^{-1/32}.}                       \tag{Un}
$$

Para este signo basta construir una cadena admisible. La mejor de todas las cadenas admisibles podría ahorrar aún más.

### 10.1. Los conflictos cortos se pueden contar en cajas elegidas

Sea $d=\lceil\ell^\delta\rceil$, $0<\delta<1/10$, y tomemos $B=\Lambda^{C_0}$ suficientemente grande para acotar simultáneamente los $c_r$ salvo una excepción de potencia arbitraria. Reservamos $\lceil\ell\rceil$ filas en cada borde. Una omisión $r$ fuera de las reservas se declara en conflicto en cualquiera de los dos casos siguientes.

- Hay otra omisión de la canónica a distancia a lo sumo $6d$.

- Entre dos marcas de la canónica de filas $i<r<j$ con $j-i<d$ se puede sustituir el tramo, conservando ambas marcas y perdiendo a lo sumo $B$, de modo que se omite una fila $r'\ne r$ con $i<r'<j$.

Si $N_c$ es el número de omisiones en conflicto, entonces

$$
\mathbb{E} N_c\lesssim_{\log} Q d^5/\ell.        \tag{Con}
$$

Para probarlo, dividimos el interior en intervalos de $d$ filas, permitiendo el último más corto. Para cada uno añadimos $8d$ filas por lado y llamamos $J$ al resultado. Añadimos otras $10d$ filas por lado para obtener una caja $U$ de altura $M\asymp d$. El número de conflictos en el intervalo original se lee en la restricción de la canónica a $J$ y los relojes de $J$. En particular el segundo ensayo usa sólo reemplazos entre dos marcas comunes, con la pérdida medida respecto del tramo entre ellas. Es un puntaje no negativo, acotado por $d$, que se conserva al cambiar los bordes si se conserva el tramo canónico.

Por herencia podemos evaluarlo en la canónica local de $U$ entre los cortes de la global. Aplicamos (AC2) con déficit cero a este puntaje como función de los cortes en $U$. Hay espacio a ambos lados pues $d=o(\ell)$. Para cada par de celdas deterministas de (AC2) usamos (TRm) con la banda $J$. El costo en esperanza de cada intervalo queda mayorado, salvo logaritmos y errores de potencia arbitraria, por la mayor esperanza en cajas deterministas de tamaño comparable con $d$, pendiente comparable con $\ell$ y márgenes fijos para $J$. En cada caja un test positivo produce dos filas interiores distintas evitables con déficit a lo sumo $B$. Para la primera regla se usa dos veces la canónica, y para la segunda se usa también la cadena obtenida por el reemplazo. Por (Par) la esperanza es a lo sumo $O_{\log}(d\cdot d^5/\ell^2)$. Al sumar $O(k/d)$ intervalos se obtiene (Con). En particular el costo de elegir la posición temporal de las cajas ya está incluido.

### 10.2. Construcción simultánea de las visitas

Descartamos las omisiones de las reservas, las que están en conflicto y las de $\mathcal{R}$ en (AL). Sea $N_b$ el número descartado. Trabajamos primero en el evento en que cada fila tiene marcas, los costos son a lo sumo $B$ y la reparación global de la canónica de [M, (12.2)] satisface la regularidad de [M, Lema 12.1] y tiene rachas de longitud menor que una constante $c_*$, por [M, Cor. 12.5]. Se elige $c_*$ según la potencia fija $\nu$. Los errores en esperanza son despreciables por las cotas citadas y los momentos del total de marcas. Para el error de los eventos de reparación basta que la probabilidad sea $O((kt)^{-6})$.

Para cada omisión conservada $r$, elijamos un óptimo libre que visita $r$, de déficit $c_r$. Lo cortamos en las marcas comunes con la canónica, admitiendo los extremos ficticios. El único arco que contiene la fila $r$ tiene pérdida exactamente $c_r$. En efecto, las pérdidas de los arcos son no negativas y suman $c_r$, mientras que el injerto de ese solo arco visita $r$. Sus extremos distan menos de $d$ filas por la exclusión de $\mathcal{R}$ y son marcas reales por las reservas. La segunda regla de conflicto garantiza que la sustitución recoge una marca en cada fila estrictamente intermedia. Las filas de los extremos se visitan por las marcas conservadas. Por la primera regla, fuera de este arco y a distancia hasta $2d$ de $r$ la canónica visita las demás filas.

Justificamos la compatibilidad con la reparación global. Usamos como cortes libres en cada fila visitada antes de la última la última marca de esa fila, y en cada omitida repetimos el corte anterior. Esto da las mismas marcas de la canónica por maximalidad. La primera fila de cada racha mala es una omisión suya por la prueba de [M, Lema 12.2]. En una fila visitada y buena antes de la última el corte reparado es la última marca canónica. En efecto, si la llegada reparada no la precediera, la regla de reparación daría una fila mala, pues aquí el corte libre es una marca estrictamente anterior a $t$.

En particular, en las filas $r-2d$ y $r+2d$ el corte reparado es el canónico. Ambas son visitadas y están a más de $c_*$ de toda posible cabeza de racha. Entre esos dos cortes de la reparación colocamos el tramo canónico con la sustitución anterior. Este tramo visita todas las filas requeridas, y se recorre saliendo en la última marca escogida de cada fila. Si recoge marcas adicionales sólo mejora su peso. Los intervalos así definidos son disjuntos por la primera regla. Fuera de ellos se conserva la reparación global. Allí sólo se pierde en rachas que empiezan en omisiones descartadas y en la fila siguiente a cada una, a costo $O_{\log}(1)$ por racha, por [M, Lema 12.2]. Las rachas que empiezan en una omisión conservada, incluida su fila siguiente, están enteramente dentro de su intervalo. La trayectoria resultante es admisible para el plano, incluso si la reparación original termina antes de la última fila. Su costo prueba

$$
E_k\le\sum_{r\ \mathrm{conservada}}c_r+C\Lambda^C N_b
\le S_k+C\Lambda^C N_b .
$$

Por (AL) y (Con) se obtiene

$$
\mathbb{E}(E_k-S_k)_+\lesssim_{\log}
\ell+\frac{Q}{D\ell^{\delta/3}}+\frac{Q\ell^{5\delta}}{\ell}.
$$

Tomando $\delta=3/32$ se igualan los dos últimos términos y se prueba (Un).

### 10.3. Consecuencias para el centro y la ventana

Para $3\le\nu<9/2$, (PM), (PL) y (Un) implican

$$
\mathbb{E} h_F\ge \mathbb{E} L-\kappa Q+b_P R
-O_{\log}(\ell+R\ell^{-1/32})-O(Q/\ell)-o(\sigma).              \tag{Alt}
$$

En particular, en $3\le\nu<195/64$ o $3/4\le a<195/259$, se obtiene $\mathbb{E} h_F\ge\mathbb{E} L-\kappa Q+b_P R-o(\sigma)$ y también $\mathbb{E}(E_k-S_k)_+=o(\sigma)$. En efecto $R\ell^{-1/32}/\sigma=k^{2/3}\ell^{-2-1/32}$. Esta última extensión es de un solo signo y todavía no es una comparación con el libre en probabilidad al centro determinista.

Para la forma usamos $k_0=\lceil\ell^4\rceil$, $t_0=k_0\ell$. Como $k_0\gamma(\ell)\ge\mathbb{E} H(t_0,k_0)\ge\mathbb{E} h_F(t_0,k_0)$ y $|\mathbb{E} L(t_0,k_0)-g(t_0,k_0)|=O(\sigma_0)$, se sigue

$$
\boxed{\displaystyle b_\ell\ge b_P-O_{\log}(\ell^{-1/32}),
\qquad\liminf_{\ell\to\infty}b_\ell\ge b_P>0.}   \tag{Signo}
$$

Esta cota usa los lemas de conteo, Palm, selección y reparación. Para el paso de la media a la forma basta la superaditividad. Si se supone además la tensión previa de (I), para todo $3/4<a<1$ y todo $\eta>0$ se deduce

$$
\mathbb{P}\{h_F\ge g-\kappa Q+(b_P-\eta)R\}\longrightarrow 1 .
$$

En consecuencia la altura con el centrado anterior, dividida por $\sigma$, diverge hacia $+\infty$ en probabilidad. Por (DC) sucede lo mismo para el ínfimo en cada compacto no vacío del campo con ese centrado, pues $\inf_{\mathcal{C}}(t-s)>0$ y $R/\sigma_n\to\infty$. Si un nuevo coeficiente constante $b$ da tensión hasta algún $a_*>3/4$, entonces $b\ge b_P$ por (D4).

En la frontera $k\sim\lambda t^{3/4}$, (Alt) muestra que

$$
\liminf \frac{\mathbb{E} h_F-g+\kappa Q}{\sigma}
\ge \mathbb{E}\mathrm{TW}_{\mathrm{GUE}}+b_P\lambda^{8/3}.
$$

Se usó la integrabilidad uniforme del libre de [M]. Esta desigualdad de medias no determina por sí sola la ley en la frontera. Si el centrado antiguo diera el límite puntual de Tracy–Widom en todas las sucesiones con $k/\ell^3$ acotado y $k\to\infty$, el argumento de ventana que sigue a (D4) daría $b_\ell\to0$, contra (Signo).

## 11. Qué queda por calcular para OSBD

### 11.1. Cómo identificar el coeficiente en una sola familia de cajas

En el acoplamiento de [M] tomamos $S_k$ y $L$ en los mismos relojes reflejados que la representación de $h_F$. Sea

$$
J_k=E_k-S_k .
$$

Su signo queda libre. Una misma modificación puede resolver dos omisiones, y también puede ocurrir que las dos mejores modificaciones por separado sean incompatibles. Fijemos

$$
k_0=\lceil\ell^4\rceil,\qquad t_0=k_0\ell,\qquad R_0=k_0\ell^{-3/2}.
$$

Bajo las hipótesis de (I), (C1) y (PI),

$$
\boxed{\displaystyle
b_\ell=b_P-\frac{\mathbb{E} J_{k_0}}{R_0}
+O_\epsilon(\ell^{-1/2+\epsilon}).}           \tag{Test}
$$

En efecto, (D2) da $\mathbb{E} E_{k_0}=\kappa Q_0-b_\ell R_0+O_\epsilon(\ell^{2+\epsilon})$, con $Q_0=k_0/\ell$. Por (PM) y (PL), $\mathbb{E} S_{k_0}=\kappa Q_0-b_P R_0+O(\ell^2)$, pues $\sigma_0\asymp\ell^{11/6}$. Se resta y se divide por $R_0\asymp\ell^{5/2}$. Si se desea prescindir de (PI), la misma fórmula con $E_{k_0}-\kappa_D N$ en lugar de $J_{k_0}$ sigue de (C1) y (PL). También se puede usar directamente $(\kappa Q_0-\mathbb{E} E_{k_0})/R_0$ para estimar $b_\ell$ usando sólo (D2).

En particular, para un número real $j$ son equivalentes

$$
\lim_{\ell\to\infty}\frac{\mathbb{E} J_{k_0}}{R_0}=j
\quad\Longleftrightarrow\quad
\lim_{\ell\to\infty} b_\ell=b_P-j .
$$

Por (Un) necesariamente $j\le0$. La conjetura más sencilla es $j=0$. Un ahorro colectivo de orden $R$ aumentaría el coeficiente de la altura. Se puede buscar este límite sin probar previamente la ley de fluctuaciones en la ventana. Además, un error $O_\epsilon(\ell^{-1/2+\epsilon})$ en la primera convergencia daría la precisión necesaria en la forma para todas las potencias estrictamente menores que $15/19$.

### 11.2. Una reducción para las fluctuaciones

Sea $3\le\nu<15/4$, incluyendo las sucesiones de exponente límite tres. Escribamos

$$
U=\ell+\sqrt Q+\frac{k^{2/3}}{\ell}+\frac{Q}{\ell},\qquad
X_r=\mathbf{1}_{O_r}(c_r-\kappa_D),\qquad
X=\sum_r X_r=S_k-\kappa_D N.
$$

Una pareja de estimaciones suficientes, por demostrar, es

$$
\boxed{\displaystyle
\mathbb{E}|X|\lesssim_{\log}U,\qquad
\mathbb{E}|J_k-jR|\lesssim_{\log}U .}                                    \tag{Objetivo}
$$

Basta también estimar directamente $\mathbb{E}|E_k-\kappa_D N-jR|\lesssim_{\log}U$. Para alcanzar un intervalo más pequeño sirve cualquier cota $o(\sigma)$ en ese intervalo.

En efecto, $Q/\ell=k^3/t^2$. Los cocientes de los cuatro sumandos de $U$ por $\sigma$ son respectivamente

$$
\frac{\sqrt\ell}{k^{1/3}},\qquad \frac{k^{1/6}}{\ell},\qquad
\frac{k^{1/3}}{\ell^{3/2}},\qquad
\frac{k^{2/3}}{\ell^{5/2}}=
\left(\frac{k}{t^{15/19}}\right)^{19/6}.
$$

Todos tienden a cero con margen de potencia. Por (C1) y (PL), con $b=b_P-j$ resulta

$$
E_k=\kappa Q-bR+o_{L^1}(\sigma).
\tag{Comp}
$$

El término de orden $k^3/t^2$ explica el próximo umbral de esta estrategia. En la altura el aporte individual a ese orden es $-c_P k^3/t^2$. La interacción colectiva también puede contribuir a ese orden, aun si $j=0$.

**Cómo probar el primer objetivo con un test exterior.** Para $m\ge\ell$ en la notación de (PI), sea $\mathcal{D}_r$ la información exterior fijada en la desintegración de las dos semiventanas. Basta construir, en $O_r$, variables $Z_r$ medibles en esos datos tales que

$$
\sum_{r:\,m\ge\ell}\mathbb{E}\big[|X_r|\min\{2U,|X-Z_r|\}\big]
\lesssim_{\log} U^2 .                              \tag{Ext}
$$

En las excepciones sin corte tomamos cero. En efecto, sea $f(z)=z/(U+|z|)$. Se tiene $|X|\le U+Xf(X)$. Cambiar $f(X)$ por $f(Z_r)$ en el sumando de índice $r$ cuesta en total $O_{\log}(U)$ por (Ext), ya que $f$ está acotada por uno y es $1/U$-Lipschitz. Para el resto se usa (PLT) con test $f(Z_r)$, sumando umbrales como en (PI). Se obtiene

$$
\sum_{r:\,m\ge\ell}|\mathbb{E}[X_r f(Z_r)]|
\lesssim_{\log}\ell+Q D^{-1/2} k^{-5/18}
\lesssim U\,\log^C(2+kt).
$$

La última comparación usa $k^{1/18}\le D^{1/2}$. El borde cuesta $O_{\log}(\ell)$. Esto prueba la primera estimación de (Objetivo) bajo (Ext). La dificultad es que las dos caras privadas son perfiles de máximos. Borrar un intervalo de esos perfiles puede modificar la información sobre otras filas. Hace falta controlar esa modificación en promedio ponderado por la omisión de $r$.

**Qué se gana en los arcos al usar el costo exacto.** Trabajamos en la representación reflejada. Para la semilla basta visitar por lo menos una marca en cada fila $r<k$. En efecto, se sale en la última marca elegida en cada fila y se completa la última hasta el tiempo final. Inversamente cada camino semilla visita esas filas. En el evento de viabilidad tomamos una cadena óptima de este tipo y la dividimos junto con la canónica libre en arcos entre marcas comunes consecutivas, incluyendo los extremos ficticios. Si $d_e$ es la pérdida de un arco, $d_e\ge0$ y la suma es $L-h_S$. Asignamos a $e$ el conjunto $I_e$ de filas omitidas por la canónica, estrictamente entre las filas de sus dos extremos y con $r<k$. Cada una está en exactamente uno de esos conjuntos.

Injertar sólo el arco $e$ en la canónica produce una cadena libre que visita a cada $r\in I_e$. Por definición $d_e\ge c_r$ para todas ellas. De aquí se obtiene la desigualdad determinista

$$
S_k-E_k\ \le\ c_k+(h_F-h_S)+
\sum_{e:\,|I_e|\ge2}\left(\sum_{r\in I_e}c_r-d_e\right)_+ .        \tag{Arcos}
$$

Así se elimina por completo el cobro de los arcos con una sola omisión, incluso si se alejan mucho de la canónica. Se puede trabajar en el evento regular de [M, Teo. 3.3] donde $h_F-h_S$ es polilogarítmico. Fuera de él se estima directamente $(S_k-E_k)_+\le S_k$ por momentos y la probabilidad de excepción, sin integrar una altura infinita.

Para $j=0$ bastaría acotar la esperanza de la suma de (Arcos) en ese evento por $O_{\log}(U)$ y demostrar $\mathbb{E} J_k\le O_{\log}(U)$, pues $\mathbb{E}|J_k|=2\mathbb{E}(-J_k)_++\mathbb{E} J_k$. La construcción de (Un) ya controla el exceso de costo a escala $o(\sigma)$ hasta $195/259$. Para llegar a $15/19$ habría que mejorarla o estimar el balance de ambos signos directamente.

### 11.3. En el otro signo basta estudiar excursiones muy largas

Sea $A_{>}$ la suma del lado derecho de (Arcos), sin los términos $c_k$ y $h_F-h_S$, restringida a los arcos de longitud en filas mayor que $\ell^{61/32}$. Se toma cero fuera del evento regular de viabilidad mencionado allí. Usando ahora también [34, (SP), (P′), (Fₘ), §§7–8], se obtiene, para todo $\epsilon>0$,

$$
\mathbb{E}(S_k-E_k)_+
\le \mathbb{E} A_{>}+ C_\epsilon\big(\ell+
R\ell^{-1/32+\epsilon}\big) .            \tag{Largo}
$$

Los factores de logaritmo en las cotas que incluyen un borde se absorben con $R\ell^{-1/32+\epsilon}$, pues $\nu\ge3$.

**Primeras escalas.** Cada $c_r$ está acotado por $C\Lambda$ fuera de una excepción despreciable, como muestra la prueba de (PLT) usando una marca cercana en el lado más largo. Para longitudes menores que $d=\lceil\ell^{3/32}\rceil$ aplicamos la primera regla de (Con), pues un arco con ahorro requiere dos omisiones. Las omisiones de las reservas cuestan $O_{\log}(\ell)$. En las escalas diádicas $h\le j-i<2h$, $d/2\le h\le\ell^{93/64}$, el déficit de un arco con ahorro es a lo sumo $b_h=C\Lambda\ell^\rho(1+h/\ell)$, por [34, (SP)] con $\rho>0$ arbitrariamente pequeño. Esto se aplica al injerto del arco en la canónica. Como $b_h/s_h$ decrece con margen de potencia en todo este rango, la prueba de (AL) con $b_h$ en vez de $B$ acota el ahorro medio por escala por

$$
O_{\log}\left(Q\,\frac{b_h+1}{s_h}\right)
\lesssim_{\log} R\ell^\rho
\left(h^{-1/3}+\frac{h^{2/3}}{\ell}\right)
\lesssim_{\log}R\ell^{-1/32+\rho}.
$$

Aquí los conjuntos de omisiones de arcos distintos son disjuntos.

**Escalas intermedias.** Para $\ell^{93/64}<h\le\ell^{61/32}$ tomamos

$$
l=\left\lceil\max\{\ell^{4/3},\ell^{1/3}h^{2/3}\}
\right\rceil,\qquad q_l=l/\ell .
$$

Se cumplen $l\ll h$, $l\le 2\ell^{77/48}$ y $b_h\ll s_l$ con márgenes de potencia para $\rho$ pequeño. En efecto, para el segundo término del máximo, $b_h/s_l\lesssim_{\log} \ell^{\rho-29/18}h^{7/9}$. Repetimos el argumento de [34, (3)–(4)] en la caja global. Damos las precisiones requeridas por el cambio de puntaje. Dividimos las filas en intervalos $U$ de $l$ filas. En el interior estricto de un arco con ahorro tomamos los intervalos completos. Retiramos los que no dejan $3l$ filas a ambos lados en la caja global, y los que contienen la fila final. Los restos tienen longitud conjunta $O(l)$ en una cantidad acotada de intervalos y cuestan $O_{\log}(\ell^\rho q_l)$ por (SP). Para cada $U$ completo se resta el centro $\kappa q_l$ a los dos términos de la comparación. El déficit del arco domina la suma de los déficits por imponer todas las visitas en los $U$ entre los cortes de la rival, pues es posible optimizar todos esos tramos libremente a la vez.

En la rama canónica mayoramos $\sum_{r\in U}c_r$ por el puntaje de [34, §5] más $C\Lambda$ por omisión que no provenga de un salto de dos. Para un salto de dos el injerto entre marcas fijas es una opción para la visita libre, y se toma la truncación de [34] suficientemente grande. Este mayorante se lee en la canónica y los relojes al ampliar $U$ en $l$ filas a cada lado. Por [34, (P′)] el exceso positivo sobre el centro en celdas de extremos cuesta $O_{\log}(\sqrt{q_l})$ en media. El suplemento por las demás omisiones cuesta $O_{\log}(q_l(l^{-1/3}+\ell^{-1}))=O_{\log}(\sqrt{q_l})$ por [34, (TRm), (CB1)]. En la rama rival, la pérdida del centro frente al déficit de las visitas se controla por [34, (Fₗ)] con parámetro $\rho$ y exponente $4\rho$, pues $\ell^{4/3}\lesssim l\lesssim\ell^{5/3}$.

Como en (AL) hay dos cortes separados. Para cada intervalo se usa el que deja su ampliación de un lado, y se aplica (AC1) con la portadora correspondiente, seguido de (AC2) en ese lado una vez vuelto a la ley original. El supremo de (AC2) es admisible por $b_h\ll s_l$. Para la rival se conserva sólo la posibilidad de cruzar con déficit $\le b_h$ en los cortes especificados. El costo es una función de los cortes y de los relojes de $U$. Los restos usan (AC1) con peso uno. Hay $O_{\log}(k/h)$ cortes, cada uno interior a lo sumo a un arco de la partición, y $O(h/l)$ intervalos candidatos por corte. Así, el ahorro de la escala cuesta en media a lo sumo

$$
C\Lambda^C\frac kh\frac{b_h+1}{s_h}
\left(\ell^\rho q_l+\frac hl\ell^{4\rho}\sqrt{q_l}\right)
\lesssim_{\log}
R\ell^{5\rho}\frac{h^{2/3}}{\ell}
\left(\frac lh+\sqrt{\frac\ell l}\right).
$$

Para $h\ge\ell^{3/2}$ ambos productos del último factor con el paréntesis son de orden $h^{1/3}\ell^{-2/3}\le\ell^{-1/32}$. Por debajo de $\ell^{3/2}$ valen a lo sumo $C\ell^{1/3}h^{-1/3}$ y $C\ell^{-1/6}$, respectivamente. Al elegir $\rho$ suficientemente pequeño según $\epsilon$ y sumar se obtiene (Largo).

**Un objetivo inmediato.** En $3\le\nu<195/64$, bastaría demostrar $\mathbb{E} A_{>}=o(\sigma)$ y $\mathbb{E}|X|=o(\sigma)$ para concluir (Comp) con $j=0$. En la familia $k_0=\lceil\ell^4\rceil$, la sola cota $\mathbb{E} A_{>}=o(R_0)$ identificaría $b=b_P$ por (Un), (Largo) y (Test), sin necesitar concentración de $S_{k_0}$.

### 11.4. La ley puntual y el campo si se logra la comparación

Si (Comp) vale en el rango indicado, el límite libre de [M] y la comparación semilla–plano dan para $S\le G\le F$

$$
\boxed{\displaystyle
\frac{h_G(t,k)-\big(t+2\sqrt{tk}-\kappa k^2/t+
b\, k^{5/2}/t^{3/2}\big)}
{\sqrt t\,k^{-1/6}}\ \Longrightarrow\ \mathrm{TW}_{\mathrm{GUE}}.}        \tag{TW}
$$

Si $k\sim\lambda t^{3/4}$ con $0<\lambda<\infty$, al conservar el centrado anterior se obtendría $\mathrm{TW}_{\mathrm{GUE}}+b\lambda^{8/3}$.

Con las coordenadas de (DC) se debe restar el potencial

$$
\chi_n^{(b)}=\chi_n-\kappa Q(t-s)+bR(t-s).
$$

Si (Comp) vale para toda sucesión en $3\le\nu<15/4$ y se dispone del rango inferior de [34], en el acoplamiento de [K] se obtiene para cada $0<a<15/19$ y cada compacto $\mathcal{C}\subset\{s<t\}$

$$
\sup_{S\le G\le F}\sup_{\mathcal{C}}
\left|\frac{B_n^{G,\mathrm{raw}}-\chi_n^{(b)}}{\sigma_n}
-\mathcal{L}(x,s;y,t)\right|
\xrightarrow{\mathbb{P}}0 .                              \tag{DL}
$$

En el entorno original esto da convergencia en ley en la topología uniforme sobre compactos. Con el centrado anterior y $K\sim\lambda T^{3/4}$ el campo límite sería $\mathcal{L}(x,s;y,t)+b\lambda^{8/3}(t-s)$.

**Verificación de la transferencia.** En cualquier rectángulo fijo de las mallas de [K] se aplica (Comp) con las dimensiones locales y el acoplamiento gráfico de [M]. Para los conectores de [K, §3], con $m=Kh+O(1)$ y $V=Th+\tau\zeta+O(1)$, se tiene $|\tau\zeta|/(Th)=O((Kh)^{-1/3})$. Como en [K, (8)], por Taylor,

$$
\frac{|m^{5/2}/V^{3/2}-Rh|}{\sigma_n h^{1/3}}
\le C\frac{(Kh)^{-1/3}+(Kh)^{1/3}}{\ell^2}.
$$

Para $m^2/V-Qh$ se usa la misma expresión con $\ell^{3/2}$ en el denominador. Ambas son $o(1)$ pues $K^{1/3}=o(\ell^{3/2})$. En los últimos enlaces arbitrarios de longitud $h\asymp K^{-7/10}$ se tiene $Rh/\sigma_n=O(K^{-1/30}/\ell^2)=o(1)$. Para la cola inferior de los demás conectores se usa (Am), con $p$ estrictamente entre $\nu$ y $15/4$, pues (Comp) y el rango inferior implican $(T_b)$. La superaditividad se conserva por la aditividad exacta de $\chi_n^{(b)}$. Se aplican entonces el redondeo interior y exterior y el paso de semilla a plano de [K, §§3–5]. Esto justifica (DL) bajo la comparación puntual postulada.

**Estado.** La forma identifica un centro determinista a escala $R$ bajo la tensión previa. Las estimaciones de conteo y media individual usan los lemas de las notas citadas como insumos. La identificación del coeficiente físico, (Ext) y la estimación de las interacciones quedan abiertas. En particular (TW) y (DL) desde tres cuartos son implicaciones condicionales.

## Guía de resultados y dependencias

Las claves entre corchetes identifican notas previas. Las etiquetas entre paréntesis identifican fórmulas de esta nota salvo que se indique otra fuente. Las cotas se entienden para exponentes fijos.

**Forma y concentración.** **(I), (DC).** La tensión de un punto por debajo de $3/4$ y los lemas de [M] implican que el error a escala $R$ es asintóticamente determinista para $a>3/4$. A esta escala no se ve el campo límite. La estimación de la forma (Fo) también da una condición necesaria para cualquier nuevo coeficiente constante, expresada en (D4).

**Costo de visitar una fila por vez.** **(C1), (PL), (PI).** La intensidad de omisiones aporta $2\kappa$ al coeficiente de la altura. El costo condicional de insertar una fila aporta $-C_1$. Las estimaciones de conteo de [2], [4] y [34], junto con la desintegración de Palm de [P], [RP] y la separación de [R], [T], son los insumos para justificar el cálculo en media.

**Costo de las visitas simultáneas.** **(Un), (Alt), (Signo).** Se añaden los lemas de selección y anticoncentración de [34] y la reparación de [M]. Los conflictos locales y las excursiones de costo polilogarítmico dan un error menor que $R$ en el exceso de costo. Así se obtiene el signo de la corrección. El ahorro posible en sentido inverso se reduce en (Largo) a excursiones de más de $\ell^{61/32}$ filas, con el error allí especificado.

**Dos preguntas que siguen abiertas.** Para identificar la corrección sugerida por Palm basta acotar el ahorro en media en la familia $k_0=\lceil\ell^4\rceil$ de (Test). Para probar el límite de fluctuaciones se requiere un control en unidades $\sigma$. Los criterios (Ext) y (Objetivo) dan una vía suficiente. El paso de (Comp) al campo en (DL) utiliza los conectores de [K].

## Notas del proyecto utilizadas

- **[M]** *Near-axis fluctuations in one-sided ballistic deposition*, manuscrito revisado.

- **[34]** *OSBD hasta el exponente tres cuartos*, 11 de diciembre de 2026.

- **[K]** *OSBD y la convergencia en compactos*.

- **[F]** *OSBD, fijación y selección*.

- **[2]** *Las filas omitidas por la geodésica canónica de Poisson LPP*.

- **[4]** *Dos cotas para el defecto de OSBD*.

- **[L]** *La ley límite de OSBD en la ventana crítica*.

- **[P]** *La ley de Palm de una fila omitida*, versión 3.

- **[RP]** *La ley de Palm de una fila omitida. Auditoría, costo local exacto y corrección de primer orden*, 9 de noviembre de 2026.

- **[R]** *Separación en el cruce maximizador y fluctuaciones supercríticas de OSBD*.

- **[T]** *Tres caminos disjuntos y ley límite supercrítica en OSBD*.
