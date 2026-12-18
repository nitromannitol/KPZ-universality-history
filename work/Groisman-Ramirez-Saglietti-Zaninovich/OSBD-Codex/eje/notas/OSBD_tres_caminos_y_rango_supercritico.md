# Tres caminos disjuntos y ley límite supercrítica en OSBD

Revisión de E1–E4, de los cálculos de Charlier y de los retornos de Palm

KPZ UNIVERSALITY · NOTA DE INVESTIGACIÓN · 9 DE DICIEMBRE DE 2026

[Índice de las notas](00_Indice_OSBD.md)

---

**Rango para la altura.**

Sea $L(t,k)$ el máximo libre de Poisson LPP en filas y $h_F(t,k)$ la altura de OSBD con perfil plano, en el acoplamiento gráfico. Escribimos

$$
\ell=t/k,\quad Q=k/\ell,\quad \sigma=\sqrt\ell\,k^{1/3},\quad
 E_k=L(t,k)-h_F(t,k),\quad g=t+2\sqrt{tk}.
$$

Tomamos la constante de Palm de [L], $\kappa=\kappa_\infty=(\tfrac{1+\sqrt5}{2}+\tfrac{9\sqrt3}{4\pi}-\tfrac23)^{-1}$. Si $k=t^{a+o(1)}$ con

$$
\boxed{\displaystyle \frac9{13}<a<\frac{1131}{1631}},
$$

entonces, para toda condición inicial entre semilla y plano $S\le G_t\le F$,

$$
\frac{\mathbb{E}|E_k-\kappa Q|}{\sigma}\longrightarrow 0,
 \qquad
 \frac{h_{G_t}(t,k)-(g-\kappa Q)}{\sigma}
          \ \Longrightarrow\ {\mathrm{TW}}_{\mathrm{GUE}}.
$$

El lado nuevo es $\mathbb{E}(\kappa Q-E_k)_+=o(\sigma)$. El otro lado proviene de [S] y vale hasta $a<12/17$. La ley enunciada es puntual. El extremo $1131/1631\simeq0.693440$ surge de las cotas de la demostración.

**Tres caminos.**

Para el campo libre se demuestra E4, la cota de hipógrafo [D3]. Más generalmente, para cada rango fijo $r$, el máximo de $r$ cadenas disjuntas en marcas converge conjuntamente con el campo escalar a $\mathcal{L}_r$, uniformemente en compactos de $s<t$, incluso con extremos repetidos. En una franja de $h$ filas, tres cadenas con entradas en un intervalo de anchura $\delta w_h$ y salidas en un intervalo de radio $R_1 w_h$ tienen probabilidad a lo sumo $C_b(1+R_1)^3\delta^b$ para todo $b<3/2$ en las escalas y bajo la tolerancia de (B).

**Cómo entra el exponente.**

Escribiendo $Q/\sigma=\ell^{\xi+o(1)}$, se obtiene $\xi<1/125$. El puntaje local se observa hasta $\ell^{1/5}$ y las visitas se confinan hasta $\ell^{2/5}$. Esto permite pagar cada retorno descartado por el puntaje de su fila. Se prueba simultáneamente la separación de las líneas en las filas utilizadas. El [D3] de [N3], que postula una estimación más fuerte por fila, sigue abierto.

**Normalización del campo.**

Para $K=K_n\to\infty$, $T=T_n$ y $K/T\to0$, sean $\beta=1+\sqrt{K/T}$, $\sigma_n=\sqrt T K^{-1/6}\beta^{2/3}$ y $\tau_n=2T K^{-1/3}\beta^{1/3}$. El punto $(x,s)$ tiene fila $\lfloor Ks\rfloor$ y tiempo físico $Ts+\tau_n x$. El centrado es la suma sobre componentes de $(T+2\sqrt{TK})(t-s)+\beta\tau_n(y-x)$. $\mathbb{R}^r_{\le}$ denota los vectores de $r$ coordenadas no decrecientes. El símbolo [Esc] designa la convergencia escalar de [M, Prop. 14.14] para potencias, con la extensión de [D] al régimen general. Se adoptan los lemas internos previos de [M,D,U,L,S] como insumos en sus rangos respectivos. En las estimaciones de cajas, $\Lambda$ denota un logaritmo de los parámetros físicos, de orden $O(\log\ell)$ para las potencias fijas.

**La ventana crítica.**

El resultado previo [L] da, si $k/t^{9/13}\to\lambda\in(0,\infty)$, el límite $\chi-\kappa\lambda^{13/6}$ para $(h_{G_t}-g)/\sigma$, con $\chi\sim {\mathrm{TW}}_{\mathrm{GUE}}$. En efecto $Q/\sigma=(k/t^{9/13})^{13/6}$. Para $a>9/13$ ese desplazamiento diverge, por lo que el resultado bilateral exige determinar el defecto con error $o(\sigma)$.

**Lectura de la prueba.**

Las secciones 1–2 identifican el campo de caminos disjuntos. Las secciones 3–6 hacen la localización multiescala y la selección de las franjas. Las estimaciones de los perfiles y el control de los retornos se usan en la caja determinista. La sección 14 combina las tasas para obtener la ley de la altura. Se indican en cada paso los resultados previos del proyecto que se utilizan.

<a id="sec-1"></a>

## 1. Disjunción, origen común y compacidad espacial

Fijamos la multiplicidad $r\ge1$, una franja determinista $s<t$ y $h=t-s$. Escribimos $c^r=(c,\ldots,c)$, $X,Y\in\mathbb{R}^r_{\le}$. El campo $P_n^{(r)}$ cuenta la suma de los pesos de $r$ cadenas que no comparten marcas. Se resta la suma de los $r$ centros escalares afines y se divide por $\sigma_n$. Los cortes se efectúan entre filas, de modo que al concatenar franjas cada marca se asigna una vez.

**De cadenas a caminos esencialmente disjuntos.**

Numeremos las $m\ge r$ filas de entrada a salida por $1,\ldots,m$. En una caja física finita, casi seguramente todos los tiempos de las marcas son distintos. Quitamos por un momento las marcas en los tiempos físicos de entrada o salida de alguna cadena, a lo sumo $2r$. Cada cadena admite una trayectoria de fila no decreciente cuyos saltos interiores ocurren fuera de los tiempos de las marcas. En cada instante ordenamos las filas de las $l$ trayectorias activas de menor a mayor, $f_1\le\cdots\le f_l$. La trayectoria con entrada y salida más tempranas ocupa la posición superior (la de mayor fila). Al entrar una nueva trayectoria se inserta una fila $1$ a la izquierda, y al salir una trayectoria se quita una fila $m$ a la derecha. Los estadísticos de orden son no decrecientes entre estos sucesos. Esto da las conexiones ordenadas entre los extremos aunque se hayan completado cadenas que se cruzan.

Para obtener filas distintas y preservar todas las marcas de la unión, reemplazamos la lista activa por

$$
d_i=\max_{1\le j\le i}(f_j+i-j),\qquad
 b_i=\min\{d_i,m-l+i\},\qquad 1\le i\le l .
$$

Ambas sucesiones son estrictamente crecientes y $1\le b_i\le m$. Toda fila presente entre los $f_i$ sigue presente entre los $b_i$. En efecto, $d_i=\max(f_i,d_{i-1}+1)$ para $i>1$. Después del último índice $j\le i$ en que $d_j=f_j$, la sucesión recorre todos los enteros de $d_j$ a $d_i$, entre los que está $f_i$. Si el tope $m-l+i$ modifica algún $d_i$, modifica un sufijo y lo reemplaza por enteros consecutivos que llegan a $m$. Toda fila original en ese sufijo que se pudiera perder está entre el primer tope del sufijo y $m$.

Cada $b_i$ es no decreciente en los $f_j$. En una entrada, el nuevo $d_{i+1}$ de un camino antiguo es $\max(d_i,i+1)$ y su tope sigue igual. En una salida, los $d_i$ de los restantes se mantienen y sus topes aumentan una unidad. Así, ningún camino retrocede al empalmar. Las entradas o salidas múltiples admiten el mismo argumento una a una. Se completan los saltos verticales en los extremos. Quedan trayectorias estrictamente ordenadas mientras están activas en un intervalo abierto. Conservan todas las marcas iniciales y, a la inversa, de cualquier familia esencialmente disjunta se obtienen cadenas asignando cada marca de la unión a un camino que la cubre. La convención en los tiempos de los extremos cuesta a lo sumo $2r$ marcas aun si se eligen los extremos después de observar el ambiente.

Para aplicar identidades en líneas continuas, en cualquier caja sustituimos cada átomo por una rampa continua creciente de masa uno, sobre intervalos disjuntos en el tiempo físico. Se descartan las rampas que contienen algún tiempo de entrada o salida, a lo sumo $2r$. Para realizar una familia discreta en las demás rampas se mantiene constante la lista de filas sobre cada rampa, desplazando los saltos a los huecos. Recíprocamente, la masa total ganada en una rampa es a lo sumo uno por disjunción esencial. Si es positiva se asigna su átomo a un camino que haya ganado masa en ella. El orden de los intervalos conserva el de las marcas asignadas. Los máximos continuos y discretos difieren así en $O_r(1)$ simultáneamente para todos los extremos de la caja. La misma comparación para los pesos de Greene de multiplicidades $1,\ldots,r$ y sus diferencias controla por $O_r(1)$ las primeras $r$ líneas del melón abierto en cualquier origen común. En particular podemos usar Cor. 6.5 de [DNV] para sus versiones regularizadas.

**Perfil de origen común.**

Sea $M=(M_1,\ldots,M_m)$ el melón de las filas regularizadas abierto en el tiempo físico de $(c,s)$, con valor inicial cero. Si $v_1\le\cdots\le v_r$ son las salidas físicas y $v_1$ supera ese tiempo de entrada, el valor sin centrar se obtiene de las primeras $r$ líneas mediante el funcional

$$
\Phi_r(M;v)=\sum_{i=1}^r M_i(v_1)
       +M[(v_1^r,r)\to(v,1)].
$$

En el segundo término usamos la convención de [DZ] de numerar las líneas desde arriba. La isometría de RSK y el Lema 2.12 de [DZ] permiten elegir un optimizador cuyos $r$ caminos ocupan exactamente las líneas $1,\ldots,r$ hasta $v_1$ y optimizan después en ellas. Los saltos de duración cero en $v_1$ incluyen las salidas coincidentes. Al restar una misma función afín a todas las líneas, la suma de los incrementos a lo largo de cada caminata telescopa. Por tanto $\Phi_r$ da también el valor centrado con las líneas y coordenadas centradas correspondientes.

Sobre un compacto, $\Phi_r$ depende de la norma uniforme de las primeras $r$ líneas de manera Lipschitz, con constante a lo sumo $r+2r^2$, pues cada camino visita a lo sumo $r$ líneas. Para líneas continuas también es continuo en $v$, incluidas las colisiones. Para verlo, parametrizamos los caminos por sus tiempos de entrada y salida de cada línea. Las restricciones son desigualdades débiles entre dos tiempos: cada camino llega antes de partir y entra en la fila común después de la salida de su predecesor. Se admiten visitas de duración cero. Así se obtiene un conjunto finito parcialmente ordenado de variables $a$ y nodos de borde $p$ con valores prescritos $v_p$; cada variable queda entre dos bordes. Para $v'$ ordenado, pongamos $L_a=\max_{p\le a}v'_p$ y $U_a=\min_{a\le p}v'_p$, donde los índices $p$ van por los bordes. Siempre $L_a\le U_a$. Dada una asignación admisible $q_a$ para $v$, el valor $q'_a=\min(\max(q_a,L_a),U_a)$ es creciente en el orden parcial, coincide con los bordes nuevos y dista de $q_a$ a lo sumo $\|v-v'\|_\infty$. Los incrementos de las líneas cambian por tanto en total a lo sumo $(r+2r^2)$ veces su módulo común de continuidad a esa distancia. La construcción es simétrica en $v,v'$.

La franja tiene $m=K_nh+O(1)$ filas y duración de referencia $T_nh$. Las escalas locales vertical y horizontal son asintóticamente $h^{1/3}\sigma_n$ y $h^{2/3}\tau_n$, respectivamente. El error por redondeo en la tangente tiene orden $O(\sqrt{T_n/K_n})=o(\sigma_n)$ en compactos. Por [DNV, Cor. 6.5], como en [D], las primeras $r$ líneas centradas convergen conjuntamente, en compactos, a

$$
A_i^c(y)=h^{1/3}\mathcal{A}_i^{\mathrm{par}}
              ((y-c)/h^{2/3}),\qquad 1\le i\le r .
$$

Al aplicar $\Phi_r$ obtenemos convergencia en ley de todo el perfil $P_n^{(r)}(c^r,s;\cdot,t)$ al perfil de $\mathcal{L}_r(c^r,s;\cdot,t)$. En efecto, la Proposición 5.9, ec. (62), de [DZ] identifica $\Phi_r(\mathcal{A}^{\mathrm{par}};y)$ para todo $y$ con el perfil de la hoja extendida desde $0^r$. Se usan después traslación y escalamiento.

**Tensión espacial.**

Abreviamos $P_n(X,Y)=P_n^{(r)}(X,s;Y,t)$. Si $X$ tiene coordenadas en $[-R,R]$ y $Y\le Y'$ coordenada a coordenada, la desigualdad cuadrangular [DZ, Lema 2.4] en las líneas regularizadas da

$$
\Delta P_n((-R)^r)\le \Delta P_n(X)\le \Delta P_n(R^r),
 \qquad \Delta P_n(X)=P_n(X,Y')-P_n(X,Y),
$$

con error $O_r(1/\sigma_n)$ al volver a las cadenas. Los incrementos del centro son independientes de $X$. Ambos extremos tienen módulo de continuidad tenso por el resultado del ancla. Para salidas incomparables se pasa por su mínimo coordenada a coordenada. La inversión simultánea del tiempo físico y del orden de las filas preserva en ley el ambiente Poisson y da la cota de módulo análoga en $X$. Con la tensión en un punto, esto prueba la tensión localmente uniforme en $(X,Y)$ con límites continuos. Vale conjuntamente para una colección numerable de franjas fijas por tensión en el producto numerable.

<a id="sec-2"></a>

## 2. Identificación simultánea de las métricas de rango fijo

Sea $P_n^{(j)}(X,s;Y,t)$ el máximo centrado de $j$ cadenas disjuntas en marcas, con $X,Y\in\mathbb{R}^j_{\leq}$. Sean $T_n,K_n$ los parámetros de [Esc], con $K_n\to\infty$ y $K_n/T_n\to0$. Suponemos la convergencia escalar de [Esc] y usamos las anclas de Charlier de la sección anterior. Para cualquier entero fijo $r$, en cualquier familia finita de franjas deterministas $s<t$, los campos de los rangos $1\le j\le r$ convergen conjuntamente en ley, en la topología uniforme local en $(X,Y)$, a las métricas extendidas $\mathcal{L}_j$ construidas a partir del mismo paisaje escalar $\mathcal{L}$. Además, en un acoplamiento subsecuencial como el de la prueba, para $s_n\to s<t\leftarrow t_n$ y $X_n\to X$, $Y_n\to Y$ se tiene

$$
\limsup_n P_n^{(r)}(X_n,s_n;Y_n,t_n)
       \le \mathcal{L}_r(X,s;Y,t).
 \tag{Hᵣ}
$$

La afirmación es simultánea para sucesiones de extremos, aun cuando sus límites se eligen después de observar el paisaje. El caso $r=3$ da [D3].

**Acoplamiento y datos con origen común.**

Sea $D$ la unión de $\mathbb{Q}$ y los extremos temporales de las franjas prescritas. Se cortan las filas en sus fronteras, con una convención común en todos los rangos. El centrado tangente es aditivo en los tiempos y en los desplazamientos de cada camino. Usamos la tensión espacial demostrada antes y la tensión escalar de [Esc]. En toda subsucesión hay una subsucesión con límite conjunto en el producto numerable de estos espacios. Lo realizamos mediante Skorokhod, con convergencia uniforme local de los campos escalares en $s<t$ y de los campos de rangos mayores en los extremos espaciales de cada franja fija de $D$ (se pueden utilizar las interpolaciones continuas de la sección anterior). Se restituye en cada $n$ el entorno de Poisson conforme a su ley condicional dados todos los campos representados, lo que conserva la existencia de los optimizadores discretos y sus relaciones de corte. Denotamos sus límites por $\mathcal{L}$ y $F^{(j)}_{u,v}$. La concatenación de cadenas a ambos lados de una frontera de filas da, para $u<v<w$ en $D$,

$$
F^{(j)}_{u,w}(X,Z)\ge
 F^{(j)}_{u,v}(X,Y)+F^{(j)}_{v,w}(Y,Z).
 \tag{1}
$$

Vale simultáneamente en todos los argumentos espaciales por continuidad.

Precisamos cómo las leyes marginales de las anclas identifican su acoplamiento. Para extremos estrictamente ordenados $X,Y$ de coordenadas racionales, tómese un optimizador disjunto en $\mathcal{L}$ para el problema de $j$ caminos [DZ, Teo. 1.7]. Las componentes tienen separación mínima positiva en el intervalo cerrado. En una partición suficientemente fina por tiempos de $D$, aproxímense sus posiciones interiores por puntos racionales. Los conectores escalares del paisaje entre estos puntos permanecen en tubos disjuntos, por el Lema 6.8 de [DZ] y la continuidad de las componentes. Lo mismo ocurre para los conectores discretos para $n$ grande, por la estabilidad escalar de [M, Lema 14.11], aplicada en el suceso simultáneo para extremos deterministas del conjunto numerable. Para una partición fija, la aproximación racional puede hacerse de modo que el cambio en la suma de valores escalares sea a lo sumo $\epsilon$. Antes de aproximar, esta suma domina la suma de longitudes de los caminos, por definición de longitud. La concatenación en los tubos y $\epsilon\downarrow0$ dan $F^{(j)}_{u,v}(X,Y)\ge\mathcal{L}_j(X,u;Y,v)$. La continuidad extiende esta desigualdad a vectores con repeticiones. Por las anclas de Charlier, para cada $c$ y $Y$ deterministas $F^{(j)}_{u,v}(c^j,Y)$ tiene la ley de $\mathcal{L}_j(c^j,u;Y,v)$, donde $c^j=(c,\ldots,c)$. Dos variables finitas y ordenadas con igual ley coinciden casi seguramente. Se obtiene, primero en puntos racionales y luego por continuidad,

<a id="eq-2"></a>

$$
F^{(j)}_{u,v}(X,Y)\ge\mathcal{L}_j(X,u;Y,v),\qquad
 F^{(j)}_{u,v}(c^j,Y)=\mathcal{L}_j(c^j,u;Y,v)
 \quad (u<v\text{ en }D).
 \tag{2}
$$

Este paso permite usar un centro $c$ elegido a partir de la configuración.

**Localización para extremos vectoriales.**

Para un grupo de $k\le r$ componentes se aplica [DZ, Lema 6.8] con los dos vectores ordenados completos $U,V\in\mathbb{R}_{\leq}^k$. Si $Z$ es la posición intermedia de un optimizador entre tiempos $a<b$, entonces, para $a<w<b$,

$$
\left\|Z-\frac{(b-w)U+(w-a)V}{b-a}\right\|_2
 \le C R G(U,V,a,b)^\eta [(w-a)(b-w)]^{1/3}.
 \tag{3}
$$

Aquí $R$ es la variable casi seguramente finita del Lema 6.7. Para espacios y tiempos en un compacto y $d=b-a\le1$, $G\le C(1+d^{-2/3})(1+d^{-1})(1+|\log d|)$. Tomando $\eta$ suficientemente pequeño, (3) da una cota $\rho(d)\to0$, uniforme en todos esos extremos e instantes. El centro en (3) interpola cada coordenada con su pareja. En particular, las coordenadas de un grupo pueden tener extremos distintos, incluso muy separados entre sí. También se deduce del Lema 6.7 que en compactos

$$
\mathcal{L}_k(c^k,a;c^k,b)\longrightarrow0,\qquad
 \sup_{x,y}\mathcal{L}(x,a;y,b)\le o(1)\quad(d\downarrow0).
 \tag{4}
$$

En la segunda cota, el supremo recorre un compacto espacial fijo y se descarta el término parabólico negativo.

**Compacidad de las componentes discretas.**

En una franja fija y para extremos fijos, tómese un optimizador ordenado de rango $j$. El peso centrado de cada componente es uniformemente acotado inferiormente, ya que el total converge y los otros $j-1$ pesos están acotados superiormente por sendos valores escalares. Sirve el mismo argumento para extremos móviles con total acotado inferiormente. Como en [D], prolongamos cada componente hasta dos puntos fijos en tiempos estrictamente exteriores, usando conectores escalares. El peso prolongado sigue acotado inferiormente. Si el grafo alcanza $\pm A$, lo acota superiormente la suma de los dos valores escalares a través de ese punto. Para $A$ fijo esta suma converge uniformemente en el tiempo de cruce. La cota parabólica uniforme del paisaje la hace tender a $-\infty$ cuando $A\to\infty$. Así se obtiene confinamiento en un compacto espacial. Un desplazamiento espacial macroscópico en un intervalo temporal que tiende a cero tendría valor escalar tendiendo a $-\infty$. En efecto, añádase a cada extremo un conector vertical de duración $h>0$, antes y después del intervalo respectivamente. Por composición, el valor central está acotado por el valor entre extremos prolongados menos los dos conectores. Tras pasar al límite en $n$ con $h$ fijo, el término prolongado contiene la penalización $-|x-y|^2/(2h)$ para $x\ne y$, y los dos conectores verticales tienden a cero al hacer $h\downarrow0$ por (4). Los otros dos tramos del camino prolongado tienen pesos acotados superiormente. Esto contradice la cota inferior. La compacidad de los grafos completos da, tras extracción, funciones continuas y ordenadas $\Pi=(\pi_1,\ldots,\pi_j)$, y las posiciones en todo corte fijo convergen a $\Pi$ en ese corte.

**Inducción y tramos anteriores a la colisión total.**

El rango uno es [Esc]. Supongamos identificados todos los campos de rango menor que $j$, simultáneamente en $D$. Fijemos $s<t$ en $D$ y dos extremos racionales de rango $j$. En cualquier intervalo cerrado $[a,b]\subset [s,t]$ con $a,b\in D$ donde nunca coinciden todas las componentes de $\Pi$, definimos

$$
g=\min_{v\in[a,b]}\max_{1\le i<j}(\pi_{i+1}(v)-\pi_i(v))>0.
$$

Tomamos una partición por puntos de $D$ tan fina que la oscilación de cada componente en cada subintervalo es menor que $g/8$ y la cota $\rho$ de (3) es menor que $g/8$ para todos los rangos hasta $j$. En cada subintervalo $[p,q]$, elíjase un índice $i$ que alcanza la brecha máxima en $p$. Separemos los índices en los bloques consecutivos $I$ y $J$ a ambos lados de esa brecha. El peso discreto de los dos bloques está acotado por la suma de sus máximos de rangos $i$ y $j-i$ entre los cortes respectivos. La hipótesis inductiva, uniforme espacialmente, acota su límite superior por

$$
\mathcal{L}_i(\Pi_I(p),p;\Pi_I(q),q)
 +\mathcal{L}_{j-i}(\Pi_J(p),p;\Pi_J(q),q).
$$

Esta suma es realizable en el problema continuo de rango $j$. En efecto, se eligen optimizadores disjuntos dentro de cada bloque [DZ, Teo. 1.7]. Las cuerdas de los bloques quedan separadas al menos $3g/4$ en cada instante. Por (3) las optimizaciones separadas producen familias disjuntas entre bloques. Su unión es admisible en el intervalo abierto $(p,q)$, aun si varias componentes de un mismo bloque comparten algún extremo. Así la suma está acotada por $\mathcal{L}_j(\Pi(p),p;\Pi(q),q)$. Sumando la partición y aplicando la composición métrica [DZ, Prop. 6.9] se obtiene

<a id="eq-5"></a>

$$
\limsup_n\operatorname{peso}_n(\Pi_n|_{[a,b]})
 \le \mathcal{L}_j(\Pi(a),a;\Pi(b),b).
 \tag{5}
$$

En (5) la partición y la elección de bloques pueden depender de $\Pi$. Se usa un suceso común en todas las franjas de $D$ y todos los argumentos espaciales.

**Primera colisión total.**

Si $X=c^j$, se aplica (2). Si no hay colisión total en $[s,t]$, (5) da el resultado directamente. Si la primera colisión ocurre sólo en $t$, se aplica (5) hasta $u\uparrow t$ en $D$ y se acota cada componente del tramo restante por su máximo escalar. La segunda cota de (4) y la continuidad de $\mathcal{L}_j$ dan la desigualdad deseada. Queda la primera colisión total en $\alpha\in(s,t)$, con $\Pi(\alpha)=z^j$. Para $s<v<u<\alpha$ en $D$, (5) en el prefijo, la optimalidad libre como cota en el sufijo y (1)–(2) dan

$$
\begin{aligned}
 F^{(j)}_{s,t}(X,Y)
 &\le \mathcal{L}_j(X,s;\Pi(u),u)+F^{(j)}_{u,t}(\Pi(u),Y)\\
 &\le \mathcal{L}_j(X,s;\Pi(u),u)
      +\mathcal{L}_j(z^j,v;Y,t)-\mathcal{L}_j(z^j,v;\Pi(u),u).
 \end{aligned}
$$

Primero $u\uparrow\alpha$ con $v$ fijo y después $v\uparrow\alpha$. El término sustraído tiende a cero en ese orden por continuidad y (4). La composición en $(z^j,\alpha)$ da $F^{(j)}_{s,t}(X,Y)\le\mathcal{L}_j(X,s;Y,t)$. Con (2) se obtiene igualdad, primero en extremos racionales, luego en todos los extremos por continuidad. Esto cierra la inducción.

**Tiempos móviles y sentido del acoplamiento.**

Dada una sucesión como en (Hᵣ), extraemos una subsucesión que realiza el límite superior con pesos totales acotados inferiormente, salvo que el límite sea $-\infty$. La compacidad anterior da un límite $\Pi$. Para $s<u<v<t$ racionales usamos máximos escalares en los tramos extremos y el máximo de rango $r$ en la franja central. El límite superior resulta acotado por

$$
\sum_i\mathcal{L}(X_i,s;\pi_i(u),u)
 +\mathcal{L}_r(\Pi(u),u;\Pi(v),v)
 +\sum_i\mathcal{L}(\pi_i(v),v;Y_i,t).
$$

Enviando $u\downarrow s$, $v\uparrow t$, (4) y la continuidad prueban (Hᵣ). La convergencia en puntos racionales aporta las sucesiones de recuperación por diagonalización y da convergencia del hipógrafo en $s<t$. Todo límite conjunto es la misma ley porque $\mathcal{L}_j$ es función medible de $\mathcal{L}$ [DZ, Teos. 1.6–1.7]. En consecuencia se tiene convergencia conjunta en ley. En un acoplamiento prefijado donde el escalar converge en probabilidad al paisaje dado, las distancias de los campos de franja a sus límites correspondientes convergen en probabilidad, por unicidad del límite conjunto al añadir ese paisaje al vector. La realización de Skorokhod da convergencia casi segura en un acoplamiento elegido. La conclusión para un acoplamiento prefijado permite extraer subsucesiones casi seguras y alcanza para las estimaciones en probabilidad.

**Corolario. Convergencia uniforme también en los tiempos.**

Bajo las mismas hipótesis, para $r$ fijo la convergencia conjunta en ley es uniforme sobre compactos de todas las variables de $s<t$. Damos el límite inferior que complementa (Hᵣ). Sea $G_j(x,y)$ el máximo bruto entre $j$ copias de $x$ y $j$ copias de $y$ en una franja con $m$ filas, $G_0=0$, y $W_j=G_j-G_{j-1}$. Para el máximo bruto $G(X,Y)$ de rango $r$, [DZ, Lema 2.8] da

<a id="eq-6"></a>

$$
G(X,Y)\ \ge\ \sum_{i=1}^r W_r(x_i,y_i).
 \tag{6}
$$

En enlaces con extremos físicos deterministas la probabilidad de marcas en ellos es cero. La aproximación por rampas de la sección anterior transfiere (6) a esta convención (un error acotado por $C_r$ también basta). Para $m\ge r$ y $V=y-x\ge m$, $W_r$ tiene la ley de la $r$-ésima partícula de Charlier, contada desde arriba, menos $m-r$. Su marginal es logcóncava [Baslingker–Krishnapur–Madiman, Cor. 1, arXiv:2412.15116]. Sea

$$
b=V+2\sqrt{Vm},\qquad
 v=\sqrt V\,m^{-1/6}(1+\sqrt{m/V})^{2/3}.
$$

El Corolario 6.5 de [DNV] da un $A_r<\infty$ con $\mathbb{P}(|W_r-b|\le A_r v)\ge3/4$ para todo $m$ suficientemente grande y $V\ge m$. Si fallara esta uniformidad habría una sucesión $m\to\infty$, $V\ge m$ que contradiría la convergencia a la $r$-ésima partícula de Airy. El desplazamiento de orden $r$ entre convenciones de centrado se absorbe en $v$. La función de distribución de una masa logcóncava en los enteros es logcóncava. Aplicando esta concavidad en los puntos $\lfloor b-A_r v\rfloor-1$ y $\lceil b+A_r v\rceil$, separados por $O_r(v)$, se obtiene, para $z\ge0$,

$$
\mathbb{P}(W_r<b-zv)\le C_r e^{-c_r z}.
 \tag{7}
$$

La deducción usa sólo cuantiles de una marginal, y vale para todos los $V\ge m$ anteriores.

Para hacer el encadenamiento fijemos un compacto espacial y temporal. Aproximamos cada extremo por las mallas de [M, Prop. 14.14], de pasos $2^{-j}$ en tiempo y $2^{-2j/3}$ en cada coordenada espacial. Se redondean las $r$ coordenadas con la misma regla monótona. Los aproximantes posteriores y anteriores distan entre $2^{-j}$ y $2^{1-j}$ del tiempo del extremo. Un enlace consecutivo tiene duración $h\asymp2^{-j}$ y desplazamientos espaciales $|\xi_i|\le C h^{2/3}$. Hasta $J=\lfloor(3/4)\log_2 K_n\rfloor$ tiene $m=K_nh+O(1)\gtrsim K_n^{1/4}$ filas y duraciones físicas $V_i=T_nh+\tau_n\xi_i\asymp T_nh\ge m$. La expansión de la forma de [M, Prop. 14.14] da $|V_i+2\sqrt{V_i m}-\chi_i|\le C\sigma_n h^{1/3}$ para su centrado aditivo $\chi_i$ y $v(V_i,m)\asymp\sigma_n h^{1/3}$. Por (6)–(7) y una unión en $i$, la probabilidad de peso de rango $r$ menor que $-\epsilon/j^2$ en cada enlace es a lo sumo $C_r\exp(-c_r\epsilon 2^{j/3}/j^2)$ para $j$ suficientemente grande. Hay $O_r(2^{(1+2r/3)j})$ enlaces de nivel $j$ en la caja, pues cada nodo tiene un número acotado de vecinos. La suma sobre $j_0\le j\le J$ de las probabilidades de fallo tiende a cero cuando $j_0\to\infty$, uniformemente para $n$ grande.

En el último enlace, entre un extremo arbitrario y su aproximante de nivel $J$, las duraciones físicas son a lo sumo $H=C T_n2^{-J}$ y hay $\gtrsim K_n^{1/4}$ filas. Se eligen $r$ filas interiores distintas y en cada una se recoge el intervalo de marcas correspondiente a una componente. En el sentido de avance de las filas, las componentes con índice mayor se desplazan primero, preservando el orden. Para controlar todos los intervalos, divídase la ventana física de longitud $O(T_n)$ en bloques de longitud $H$, y aplíquese en cada fila y bloque la desigualdad maximal exponencial del proceso de Poisson compensado. Una unión sobre $O(K_n(1+T_n/H))=O(K_n^{7/4})$ pares de fila y bloque da, con probabilidad tendiente a uno, para cualquier intervalo $I$ de longitud a lo sumo $H$,

$$
N_i(I)\ge |I|-C\{\sqrt{H\log(2+K_n)}+\log(2+K_n)\}.
$$

Cada intervalo toca a lo sumo dos bloques, salvo puntos de borde absorbidos en la constante. Al restar el centrado aditivo de los $r$ intervalos se obtiene, simultáneamente en los extremos, la cota inferior

$$
-C_r\left(K_n^{2/3}2^{-J}
 +K_n^{1/6}2^{-J/2}\sqrt{\log(2+K_n)}
 +\frac{\log(2+K_n)}{\sigma_n}\right)=o(1).
$$

Aquí $\sigma_n\asymp\sqrt{T_n}K_n^{-1/6}$ y en el término de forma se usa $V_i\asymp T_n2^{-J}$. El conteo por bloques da $\log(2+K_n)$ aun si $K_n$ crece más despacio que cualquier potencia de $T_n$.

En un compacto del dominio, $t-s$ está separado de cero. Con $j_0$ fijo suficientemente grande, el aproximante posterior del inicio precede al anterior del final. Concatenando los enlaces anteriores, el valor en los extremos originales domina el valor central en la malla de nivel $j_0$ menos $2\epsilon\sum_{j\ge j_0}j^{-2}+o(1)$ en el suceso descrito. En la malla finita ya hay convergencia conjunta. Al hacer $j_0\to\infty$, la continuidad uniforme de $\mathcal{L}_r$ en un compacto ampliado da el límite inferior uniforme en probabilidad en la realización subsecuencial. Junto con (Hᵣ), prueba el corolario. Los rangos son fijos, y los compactos permanecen en tiempos estrictamente ordenados. La conclusión en un acoplamiento prefijado conserva el sentido en probabilidad indicado arriba.

<a id="sec-3"></a>

## 3. Localización en las escalas intermedias y amplificación

Usamos cortes entre filas. Para $r$ filas y pendiente temporal $\lambda$ escribimos $w_r(\lambda)=\lambda r^{2/3}$, $s_r(\lambda)=\sqrt\lambda\,r^{1/3}$. Cuando se omite el argumento se toma la pendiente global $\ell$. Las filas de franjas contiguas son disjuntas. El déficit de cualquier subtramo respecto al óptimo libre entre sus extremos está acotado por el déficit de la cadena entera, mediante reemplazo. Esta afirmación se aplica también a cada cadena de una familia cuya suma de déficits libres es pequeña.

**Un lema local con constantes uniformes.**

Sean dos franjas contiguas con $d_1,d_2$ filas, $d_i/n\in[1/A,A]$, donde $A$ es una constante numérica. En sus tres fronteras tomamos intervalos deterministas $I_-,I,I_+$ de anchura $\le A w_n(\lambda)$. Sean $u,v$ los centros exteriores, $(v-u)/(d_1+d_2)\in[\lambda/3,3\lambda]$, y sea $b_*=(d_2u+d_1v)/(d_1+d_2)$. Supongamos $n,\lambda$ suficientemente grandes. Si $j=\operatorname{dist}(b_*,I)/w_n(\lambda)$, sea $F(a,b,c)=L_1(a,b)+L_2(b,c)$ y sea $W$ el supremo de $F(a,b,c)-F(a,b_*,c)$ sobre $a\in I_-$, $b\in I$, $c\in I_+$ con $a\le b\le c$. Para cada $D$ fijo,

$$
\mathbb{P}\{W\ge-Ds_n(\lambda)\}\le C_{A,D}e^{-c_{A,D}j}. \tag{1}
$$

El punto $b_*$ es factible para todos los pares exteriores, pues las anchuras son $O(\lambda n^{2/3})$ y ambas distancias características son de orden $\lambda n$. Cuando $b\ge b_*$ la desigualdad cuadrangular permite sustituir simultáneamente $a,c$ por los extremos derechos, y cuando $b\le b_*$ por los izquierdos. La factibilidad se conserva en ambos casos.

Para cada pareja fija resultante $(a',c')$, sea $\mu=(c'-a')/(d_1+d_2)$, comparable con $\lambda$, y pongamos $T_i(t)=(1+\mu^{-1/2})t+d_i\sqrt\mu$. La suma de $T_i$ es la misma al cortar en $b$ o en $b_*$. El corte sobre la recta de $(a',c')$ dista $O(w_n(\lambda))$ de $b_*$. En la referencia, la diferencia entre $T_i(t)$ y la forma $g_i(t)=t+2\sqrt{d_i t}$ es $O(s_n(\lambda))$ por Taylor, pues $|g_i''(t)|=O(\lambda^{-3/2}/n)$ allí. El Lema 14.13 de [M] da

$$
\mathbb{P}\{L_i(\text{referencia})-T_i(t)<-u s_n(\lambda)\}
 \le C e^{-cu},\qquad u\ge0.
$$

Para los dos tramos candidatos aplicamos [U, (S1)] con pendiente $\mu$ y $d_i$ filas. El extremo fijo pertenece a una celda y el extremo móvil a lo sumo a $C_A$ celdas de anchura $w_{d_i}(\mu)$. Los índices de entrada y salida difieren al menos en $c_Aj-C_A$, pues el corte en la recta dista $O(w_n(\lambda))$ de $b_*$. La traslación del origen de las celdas es libre en (S1). Por Markov, para cierto $c_0>0$ pequeño y cada uno de los dos tramos,

$$
\mathbb{P}\{\sup_{b\in I}(L_i(\text{candidato})-T_i(t))
                   \ge-c_0 j s_n(\lambda)\}\le C e^{-cj}.
$$

En esta expresión $t$ es la duración correspondiente a $b$, y el supremo se toma sólo sobre enlaces factibles. Usamos la equivalencia uniforme $s_{d_i}(\mu)\asymp s_n(\lambda)$. Comparando con los dos valores de referencia a umbral $-c_0j s_n(\lambda)/2$ obtenemos (1) para $j>2D/c_0$. Los otros $j$ se absorben en la constante. En esta prueba no se exige independencia entre el candidato y la referencia.

**La malla de cortes.**

Sea $M\ge64$ entero, $h_0=\lfloor\delta^{3/2}h\rfloor\ge1$, $h_k=M^kh_0$ y $K=\lfloor\log_M\delta^{-3/2}\rfloor$. Tomemos primero una ventana terminal de anchura $O(w_h)$ centrada en $\lambda h$, con $\lambda\in[\ell/2,2\ell]$. El origen inicial varía en $[0,\delta w_h]$, de anchura $O(w_{h_0})$, y el déficit es $\le s_{h_0}$. Fijado $0<\eta<1/4$, para $K\ge K_\eta$ y $\ell$ suficientemente grande, salvo probabilidad $\delta^{10}$, simultáneamente para todas esas cadenas, al menos $(1-\eta)K$ de los $K$ cortes satisfacen

<a id="eq-2"></a>

$$
|x(h_k)-\lambda h_k|\le R_0 w_{h_k},\qquad R_0=C_\eta\log M. \tag{2}
$$

Una ventana unitaria permite controlar el último vértice respecto a la recta de pendiente $\lambda$.

Omitimos los primeros cortes con $h_k<n_*=(C(1+\log(1/\delta)))^4$. El número omitido es $O(1+\log_M(1+\log(1/\delta)))$ y por tanto $\le\eta K/8$ para $K$ grande en función de $\eta$, uniformemente en $M\ge64$. Partimos del primer $h_j\ge n_*$, conservamos todos los $h_k$ desde $h_j$ hasta $h_{K-1}$ y terminamos en $h$, omitiendo $h_K$ del recuento si fuera necesario. En cada hueco cuya razón de extremos es $q$ insertamos $\lfloor\log_8 q\rfloor$ intervalos de igual razón antes de redondear a la fila más próxima. Todos los $q$ son $M$ salvo el último, que está en $[M,2M^2]$. Para $n_*$ grande, la malla resultante $n_0<\ldots<n_L=h$ tiene cocientes en $[7,24]$ y $L\le C K\log M$. Anteponemos la frontera de entrada a nivel $0$. Contamos $n_0$ y $h_K$ como cortes no controlados si conviene.

**Pendientes admisibles en la malla.**

Para cada par consecutivo $(n,n')$, probamos un enunciado simultáneo para los prefijos desde un $a$ en la ventana inicial hasta un $c$ en $n'$ con $|(c-a)/n'-\lambda|\le\lambda/3$. Si $b$ es un corte en $n$ de un prefijo de déficit $\le s_{h_0}$, entonces, fuera de probabilidad $Ce^{-c n^{1/4}}$,

$$
\left|\frac{b-a}{n}-\frac{c-a}{n'}\right|
                   \le C\lambda n^{-1/12}. \tag{3}
$$

En efecto, $a$ recorre un número acotado de celdas de anchura $w_n(\lambda)$ y $c$ a lo sumo $C n^{1/3}$ de ellas. Para cada par de celdas usamos (1) con $d_1=n$, $d_2=n'-n$. Si falla (3), el corte $b$ dista al menos $c n^{1/4}w_n(\lambda)$ del interpolante de los centros, ya que $1-1/12-2/3=1/4$. Sumamos la cola geométrica en las celdas de $b$. Todo prefijo próximo al óptimo satisface la comparación con el interpolante por reemplazo.

En $h$ la pendiente del prefijo difiere de $\lambda$ en $O(\lambda h^{-1/3})$. Descendiendo por la malla en (3) y usando $\sum_i n_i^{-1/12}\le C n_0^{-1/12}$, todas las pendientes de prefijos están, por ejemplo, en $[0.9\lambda,1.1\lambda]$ para $n_*$ suficientemente grande. La unión cuesta $Ce^{-c n_0^{1/4}} \le \tfrac12\delta^{10}$ si se aumenta $C$ en $n_*$. Como $n_{i+1}/n_{i-1}\ge49$, las secantes de los centros de las celdas visitadas en $n_{i-1}$ y $n_{i+1}$ están en $[\lambda/3,3\lambda]$. El posible error de esos centros es $O(\lambda n_{i+1}^{-1/3})$ en pendiente. El mismo argumento vale desde la ventana inicial al nivel $n_1$.

**Suma sobre itinerarios.**

En $n_i$, usemos celdas de centros $\lambda n_i+z_i w_{n_i}(\lambda)$, $z_i\in\mathbb{Z}$. Así $|z_L|\le C$. Para $1\le i<L$, el interpolante de los centros en $n_{i\pm1}$ tiene coordenada $\alpha_i z_{i-1}+\beta_i z_{i+1}$ en unidades de $w_{n_i}(\lambda)$, donde

$$
\begin{aligned}
\alpha_i&=\frac{n_{i+1}-n_i}{n_{i+1}-n_{i-1}}
          \left(\frac{n_{i-1}}{n_i}\right)^{2/3}\le7^{-2/3},
 \\
 \beta_i&=\frac{n_i-n_{i-1}}{n_{i+1}-n_{i-1}}
          \left(\frac{n_{i+1}}{n_i}\right)^{2/3}\le7^{-1/3}.
\end{aligned}
$$

Para $i=0$ tomamos $n_{-1}=0$ y el centro real de la ventana inicial, que aporta un $O(1)$ tras normalizar. Definimos $\Delta_i$ como la distancia normalizada entre el centro en $n_i$ y dicho interpolante. Como $7^{-1/3}+7^{-2/3}<1$,

$$
\sum_{i=0}^{L-1}\Delta_i\ge
 (1-7^{-1/3}-7^{-2/3})\sum_{i=0}^{L-1}|z_i|-C.
$$

Fijemos sólo itinerarios cuyas secantes sean admisibles. En cada índice se cumple la comparación de (1) por reemplazo, y la distancia del intervalo central difiere a lo sumo en una unidad de $\Delta_i$. En cada paridad los sucesos locales son independientes porque se apoyan en pares de franjas disjuntos. Cauchy–Schwarz entre paridades da la cota $C^L\exp(-c\sum_i\Delta_i)$. Sumando sobre itinerarios y reservando la mitad del exponente se obtiene

$$
\mathbb{P}\{\exists\text{ itinerario admisible próximo al óptimo con }
                 \sum_{i<L}|z_i|\ge V\}\le e^{CL-cV}.
$$

El factor entrópico procede de $(\sum_{j\in\mathbb{Z}}e^{-c'|j|})^L$. Si más de $\eta K$ cortes originales incumplen (2), al menos $\eta K/2$ quedan en la malla y tienen $|z_i|\ge cR_0$. Por tanto $V\ge c\eta K R_0$. Usando $L\le C K\log M$ y aumentando $C_\eta$ se obtiene la otra mitad de $\delta^{10}$ y queda probada (2).

**Ventana terminal variable.**

Si su semianchura es $R_1 w_h$, con $1\le R_1\le c h^{1/3}$, la cubrimos por $C(1+R_1)$ ventanas unitarias. Para cada una usamos su pendiente central $\lambda$, que cumple $|\lambda-\ell|\le C(1+R_1)\ell h^{-1/3}$ y $\ell/2\le\lambda\le2\ell$ para $c$ pequeño. La cota simultánea de fallo en (2) es $C(1+R_1)\delta^{10}$. Para todos los cortes con $h_k\le c' h(1+R_1)^{-3}$, las coordenadas centradas en $\lambda$ y en $\ell$ difieren en $O(1)$ en unidades $w_{h_k}$. Se pierden así a lo sumo $J\le 3\log_M(1+R_1)+C$ cortes finales, los mismos para todas las cadenas. En particular, para $R_1\le M^{1/3} C_\eta\log M$ se pierden $O(1)$ cortes, absorbibles en $\eta K$ cambiando la tolerancia de (2). E1 tal como figura en la nota tiene una excepción real para $K$ pequeño. Si $K=1$, $\delta=M^{-2/3}$ y $M$ divide a $h$, el único corte es $h$ y un óptimo con extremo $\ell h+R_1w_h$, $R_1>R$, viola la conclusión con probabilidad uno. Para la amplificación los $K$ acotados se absorben en la constante final.

**Amplificación de la cota tripartita.**

Supongamos que, para $M$ suficientemente grande y después fijo, el evento local de tres cadenas disjuntas casi óptimas entre ventanas de semianchuras $R w_{h_{k-1}}$ y $R w_{h_k}$, centradas sobre la pendiente $\ell$, tiene probabilidad $\le M^{-0.95}$ uniformemente en los niveles, para $R=C\log M$, $h_0,\ell$ suficientemente grandes y $B_0/s_{h_0}$ suficientemente pequeño. El uniforme aquí requerido depende sólo de $M$ una vez fijada la tolerancia. Con $\eta=1/30$, aplicamos (2) a las tres cadenas en sus respectivas ventanas terminales. Fuera del fallo conjunto, los dos cortes que delimitan una franja son buenos para las tres cadenas en al menos $(1-6\eta)K-J-C$ franjas. Las franjas son independientes y el déficit local total es a lo sumo $B_0$ por reemplazo. En consecuencia,

$$
\mathbb{P}(\mathcal{T}_3)\le C(1+R_1)\delta^{10}+
 2^K\big(M^{-0.95}\big)^{(4/5)K-J-C}
 \le C_M(1+R_1)^3\delta^{11/10}.
$$

Para la última desigualdad basta tomar fijo $M$ tal que $\tfrac32(0.95\cdot4/5-\log_M 2)>11/10$. Si el número de franjas retenidas es negativo, la misma expresión sigue siendo una cota vacía válida. El único insumo de tres caminos de este argumento es la probabilidad local enunciada al principio del párrafo. Si la cota local permite $M^{-1+\rho}$ para cada $\rho>0$ fijo al aumentar $M$, el mismo argumento da cualquier exponente $1+\theta<3/2$. Basta elegir $\eta,\rho$ con $(3/2)(1-6\eta)(1-\rho)>1+\theta$, y después $M$ que absorba $2^K$. La pérdida por radio variable continúa siendo a lo sumo $C_M(1+R_1)^3$.

<a id="localizacion-borde"></a>

**Localización en un borde de la caja de selección.**

Sean dos celdas de anchura comparable a $w_m(\ell')$ y centros separados por $m\ell'$, donde $\ell'\asymp\ell$. Sean $h=\lfloor vm\rfloor$, $h/m\le1/64$ y $B_0\le C s_h(\ell')$. Para $h,\ell$ suficientemente grandes, salvo un evento de probabilidad

$$
C v^{-2/3}\bigl(e^{-c h^{1/4}}+
              \exp\{C(1+\log(m/h))-cR\}\bigr),
$$

toda cadena de déficit $\le B_0$ entre las celdas satisface $|x(h)-x(0)-h\ell'|\le (R+C)w_h(\ell')$. En efecto, particionamos la entrada en $O(v^{-2/3})$ intervalos de anchura $O(w_h(\ell'))$. Para cada uno trasladamos el origen a su centro $a$ e inclinamos la recta hacia el centro de la celda de salida, con pendiente $\lambda$. La demostración anterior se aplica a la malla de extremos $h,m$ subdividida en razones entre $7$ y $24$, con menos de $C(1+\log(m/h))$ cortes y frontera inicial en cero. La reducción a pendientes admisibles cuesta $Ce^{-c h^{1/4}}$. El incumplimiento en el primer corte exige $|z_0|\ge cR-C$, por lo que la suma de itinerarios da el segundo término. Se tiene $|\lambda-\ell'|h\le C(h/m)^{1/3}w_h(\ell')$ y $|x(0)-a|\le Cw_h(\ell')$. La unión sobre las celdas da la afirmación. Si $m$ crece a lo sumo como una potencia de $\ell$ y $h$ crece al menos como una potencia positiva de $\ell$, basta tomar $R=C_A\log\ell$ para una probabilidad de fallo $O_A(\ell^{-A})$. La reflexión da la misma cota en el borde de salida.

<a id="sec-4"></a>

## 4. Tres caminos entre una ventana pequeña y una ventana macroscópica

Supongamos $h_0=\lfloor\delta^{3/2}h\rfloor$, $R_1\ge1$ y $R_1\le c h^{1/3}$. Sea $\mathcal{T}_3$ el evento de tres cadenas disjuntas en marcas, con las tres entradas en $[0,\delta w_h]$, las tres salidas en $h\ell+[-R_1,R_1]w_h$ y suma de los déficits respecto de sus tres valores libres a lo sumo $B_0$. Permitir las tres entradas arbitrarias también cubre la variante de E2 con entradas $0,x,\delta w_h$. Para todo $0<b<3/2$ existen $C_b,H_b,L_b$ y $e_b>0$ tales que

<a id="eq-b"></a>

$$
\mathbb{P}(\mathcal{T}_3)\le C_b(1+R_1)^3\delta^b
 \qquad
 (h_0\ge H_b,\ \ell\ge L_b,\ 0\le B_0\le e_b s_{h_0}).
 \tag{B}
$$

En particular se permite un radio terminal polilogarítmico. No se afirma la potencia extrema $b=3/2$.

**Paso a una franja fija del paisaje.**

Sea $N=h_k-h_{k-1}=(M-1)h_{k-1}$. Con la escala transversal canónica de este rectángulo, las dos semianchuras $Rw_{h_{k-1}},Rw_{h_k}$ se transforman, respectivamente, en cantidades a lo sumo $C RM^{-2/3},CR$, para $M\ge64$. El factor $C$ también permite redondear filas. En coordenadas normalizadas la suma de los tres máximos escalares menos el óptimo triple es un campo no negativo. El evento de franja exige que su ínfimo sobre el compacto de extremos sea a lo sumo $B_0/\sigma_N$, con $\sigma_N\asymp\sqrt\ell N^{1/3}$. Por [D3] y la convergencia escalar, primero en un acoplamiento subsecuencial, si los tamaños de franja y la pendiente divergen y ese cociente tiende a cero, el evento límite requiere igualdad para algún par de vectores del compacto. [DZ, Teo. 1.7] da allí un optimizador disjunto. Cada componente alcanza su máximo escalar, pues la suma de sus pérdidas no negativas es cero. Para aplicar un enunciado que exija disjunción también en los dos tiempos extremos se restringen las tres geodésicas a $[u,1-u]$. Por continuidad, para $u\downarrow0$ las nuevas ventanas quedan en una ampliación, por ejemplo por un factor dos, de las iniciales. Fatou, la estacionariedad temporal y el escalamiento vuelven a dar la cota de un trapecio de tiempo uno con las anchuras anteriores, aumentando $C$.

La referencia cuantitativa es Agarwal–Sarkar–Virág [ASV, Teo. 1.7, reformulado como 6.1]. Para $y\ge1$ y cada $\zeta>0$ dan

$$
\Pr\{\text{tres geodésicas disjuntas entre }[-x,x]\text{ y }[-y,y]\}
       \le C_\zeta x^{3/2-\zeta}y^3 \tag{T}
$$

en tiempos $0,1$. El Lema 4.5 de [Da] usado en E2 caracteriza estrellas a partir de las líneas de Airy. La potencia que se necesita aquí viene de (T). Con $R=C_\eta\log M$, la cota local es, en el límite superior, $C_{\eta,\zeta}(\log M)^{9/2-\zeta} M^{-1+2\zeta/3}$. Dado $d<1$, eligiendo $\zeta$ pequeño y después $M$ fijo grande, esta cota es estrictamente menor que $M^{-d}$. Por contradicción secuencial, la cota $M^{-d}$ vale para todas las franjas discretas con $h_0,\ell$ suficientemente grandes y $B_0/s_{h_0}$ suficientemente pequeño. Así se evita exigir una tasa de convergencia Poisson–paisaje. Para rangos polinómicos basta la convergencia escalar de [M]; el resto del enunciado usa su extensión en [D].

**El exponente.**

La cuenta de escalas de la sección anterior da, con el mismo número determinista de escalas finales perdidas $J\le 3\log_M(1+R_1)+C$,

$$
\Pr(\mathcal{T}_3)\le C(1+R_1)\delta^{10}
      +2^K M^{-d[(1-6\eta)K-J-C]}.
$$

Para $b<3/2$ se eligen $\eta>0$ pequeño, $d<1$ cercano a uno y $M$ grande con $(3/2)[d(1-6\eta)-\log_M 2]>b$. Como $K=\lfloor(3/2)\log_M(1/\delta)\rfloor$, el segundo término es a lo sumo $C_b(1+R_1)^{3d}\delta^b$. Los $K$ acotados entran en la constante. Esto prueba (B) y permite tomar $b=1+\theta$ con cualquier $0<\theta<1/2$ en el lema de rejilla.

<a id="sec-5"></a>

## 5. Transferencia desde una rejilla de extremos deterministas

En una franja de $m$ filas, sea $P(x,y)$ el máximo libre y $K_J(x,y)$ el máximo entre las cadenas que recogen al menos una marca en cada fila de $J$. Si no hay tal cadena, ponemos $K_J=-\infty$. Sean $h=\lfloor vm\rfloor$, $0<v<1/4$, y $J\subset\{h+1,\ldots,m-h\}$. Escribimos $D_J=P-K_J$. Elegimos las dos fronteras interiores inmediatamente después de la fila $h$ e inmediatamente antes de la fila $m-h+1$. Así ningún corte en una franja de borde suprime una marca exigida en $J$.

Consideremos dos celdas de extremos de anchura $O(w_m)$, con pendiente de referencia $\ell'$ que une sus centros, $w_j=\ell' j^{2/3}$. Partimos ambas en intervalos de longitud a lo sumo $\delta w_h$. Se pueden usar intervalos iguales de longitud entre $\delta w_h/2$ y $\delta w_h$, salvo cuando una celda entera es más corta. Sea $n$ el mayor número de intervalos en una de las dos celdas. Se cumple

$$
n\le C(1+v^{-2/3}\delta^{-1})
$$

si $vm\ge2$. Para cada pareja de vértices de rejilla elegimos la geodésica libre extrema izquierda. Se pueden elegir simultáneamente de manera que al aumentar ambos extremos la geodésica se desplace a la derecha. En efecto, el mínimo y el máximo transversales de dos geodésicas con extremos ordenados dan dos caminos con los extremos en el orden original y el mismo peso total. Ambos vuelven a ser máximos. Al usar el extremo izquierdo para cada pareja, su camino inferior en el orden transversal es el que sale del extremo menor. Este argumento vale también con uno de los extremos iguales.

**Convención de encuentro.**

Representamos las cadenas mediante caminos continuos dirigidos, completando los saltos de fila con segmentos verticales de peso cero. Un encuentro es un punto geométrico común, aun cuando en él no haya marca. Se puede cortar y empalmar en ese punto. En un punto marcado contamos la marca una sola vez, asignándola siempre al tramo precedente, con una misma convención para todos los pesos y para los extremos globales. Equivalentemente se pueden dividir los vértices marcados en entrada y salida y dar peso uno a la arista que los une. Si tres caminos no tienen encuentro geométrico en una franja, sus listas de marcas en ella son disjuntas. Esta implicación permite usar una cota de brazos formulada para disjunción en marcas. La implicación inversa no se necesita. En los cortes entre filas no hay marcas.

**Lema de rejilla.**

Para cada subintervalo inferior $I=[l,r]$ fijamos un intervalo $T_I$ de salida en la primera frontera interior, y análogamente $T'_{I'}$ en la última para cada subintervalo superior $I'=[l',r']$. Sea $F$ el evento de que, para toda pareja $(I,I')$, las dos geodésicas $\gamma_{l,l'}$ y $\gamma_{r,r'}$ cruzan las respectivas fronteras en $T_I$ y $T'_{I'}$. Sea $A_I$ el evento de tres geodésicas libres en la franja inferior, con marcas disjuntas, dos de las cuales salen de $l,r$ y la tercera de algún $x\in I$, y que llegan a $T_I$. Definimos $A'_{I'}$ en sentido inverso. Para cualquier $b>0$,

<a id="eq-rg1"></a>

$$
\big\{\inf_{x,y}D_J(x,y)<b\big\}
 \ \subset\ F^c\ \cup\ \bigcup_I A_I\ \cup\ \bigcup_{I'}A'_{I'}
        \ \cup\ \bigcup_{i,j}\{D_J(x_i,y_j)<b\}, \tag{RG1}
$$

donde $x_i,y_j$ recorren los vértices de rejilla. El mismo lado derecho sirve para la pérdida de un camino que deba visitar más filas que $J$.

En efecto, fijemos un camino testigo $\pi$ que visita $J$ y tiene déficit menor que $b$. Sustituimos los tramos inicial y final, hasta sus propios puntos de corte, por geodésicas libres con los mismos extremos. El camino $\widetilde\pi$ conserva las visitas a $J$ y su déficit no aumenta. En la franja inferior, mientras $\widetilde\pi$ no encuentre a $\gamma_{l,l'}$ ni a $\gamma_{r,r'}$, queda entre ambas por planaridad. Si los dos flancos se encuentran en la franja, el camino intermedio ya encontró a uno de ellos a más tardar en ese encuentro. Si alcanza la frontera sin encontrar ninguno, las tres restricciones son geodésicas sin encuentro y el extremo intermedio pertenece a $T_I$ en $F$. Esto implica $A_I$. El mismo argumento en sentido inverso da un encuentro en la franja superior. Los encuentros en las fronteras mismas son admisibles.

Si ambos encuentros son con un mismo flanco, lo usamos como $\gamma$. Si el de abajo es con $\gamma_{l,l'}$ y el de arriba con $\gamma_{r,r'}$, usamos $\gamma_{l,r'}$. Al comienzo este último está a la izquierda de $\widetilde\pi$; al encontrarse $\widetilde\pi$ con $\gamma_{l,l'}$ está a su derecha o en el mismo punto. Por continuidad hay un encuentro inferior con $\gamma_{l,r'}$. La comparación con $\gamma_{r,r'}$, leída desde $r'$, da un encuentro superior. Si los flancos aparecen en el orden contrario, usamos $\gamma_{r,l'}$. En todos los casos obtenemos puntos $p,q$ sobre una misma geodésica de vértices de rejilla, uno por debajo y otro por encima de las filas de $J$. Sea $\pi^*$ el empalme del prefijo de $\gamma$ hasta $p$, el tramo $\widetilde\pi[p,q]$ y el sufijo de $\gamma$ desde $q$. Sus extremos son $(x_i,y_j)$ y visita $J$. Por optimalidad de los tramos de $\gamma$ y superaditividad,

$$
D_J(x_i,y_j)\le P(x_i,y_j)-|\pi^*|
 =P(p,q)-|\widetilde\pi[p,q]|
 \le P(x,y)-|\widetilde\pi|<b.
$$

Esto prueba (RG1). La construcción adapta el empalme de [ASV, prueba de la Proposición 8.2] y muestra por qué basta localizar los flancos libres en las dos fronteras. No hay que localizar previamente a $\pi$. Los tres brazos que intervienen tienen déficit exactamente cero.

**Número de ensayos y potencias admisibles.**

Al centrar $T_I$ usando el extremo izquierdo de $I$ y la pendiente de referencia del enlace, basta un radio $R_1w_h$ con $R_1=C_A\Lambda^2$ en el rango de (ER). La contribución de la anchura de $I$ queda dentro del mismo radio. Se usa la estimación del cruce sólo para las geodésicas de las $\le(n+1)^2$ parejas deterministas. Si se aplica por separado, se aumenta la potencia de la cola antes de esa unión. Supongamos que la cota por intervalo para $A_I,A'_{I'}$ es $C(1+R_1)^c\delta^{1+\theta}+O((1+R_1)^c e^{-c'h_0})$, $h_0=\lfloor\delta^{3/2}h\rfloor$, y que el máximo de las probabilidades de fallo de una caja determinista para $D_J$ es $p_{\mathrm{det}}(b)$. Hay $\le2n$ sucesos de brazos. El suceso $A_I$ abarca todas las salidas en $T_I$ y todas las elecciones de la celda final. Por (RG1),

$$
p_{\mathrm{enlace}}(b)\le\mathbb{P}(F^c)
   +2n\max\big\{\max_I\mathbb{P}(A_I),\max_{I'}\mathbb{P}(A'_{I'})\big\}
   +(n+1)^2p_{\mathrm{det}}(b). \tag{RG2}
$$

Por ejemplo, con $v=\ell^{-\nu}$, $\delta=\ell^{-\beta}$, $m=\ell^{1+\alpha+o(1)}$, $p_{\mathrm{det}}(b)\le\ell^{-d+o(1)}$ y $\mathbb{P}(F^c)=O_A(\ell^{-A})$, las dos potencias de decaimiento en (RG2) son $\theta\beta-2\nu/3$ y $d-2\beta-4\nu/3$. Para conseguir $o(\ell^{-3\xi})$ mediante un único nivel de (SC) basta elegir

$$
\frac{3\xi+2\nu/3}{\theta}<\beta<
 \min\left\{\frac{d-3\xi-4\nu/3}{2},
                \frac{2}{3}(1+\alpha-\nu)\right\}. \tag{RG3}
$$

La última restricción garantiza que $h_0$ crece como potencia. Para $b=(\kappa_\infty-u)q$ se elige $v$ de modo que el recorte de las filas exteriores tenga costo $O(vq)$ dentro de la tolerancia $uq$. Al cambiar la pendiente entre vértices se usa $q$ de la caja respectiva o se descuenta su diferencia en $b$. Esta prueba suministra la parte determinista del lema C1 invocado en [N2]. La probabilidad $p_{\mathrm{det}}(b)$ para las filas interiores, uniformemente en la pendiente y en $v$ variable, y las tasas de separación y retornos que se usen para estimarla constituyen entradas adicionales a (RG2).

<a id="sec-6"></a>

## 6. Un conteo más fino para la selección del camino físico

En las franjas de altura equilibrada $m_i\sim m$, con celdas de ancho $w_m=\ell m^{2/3}$ y escala vertical $s_m=\sqrt\ell\,m^{1/3}$, sea $U_i^{\mathrm{lib}}(v,z)$ el máximo libre normalizado, menos la tangente aditiva, sobre un enlace entre dos celdas. Los índices transversales son enteros y se escribe $d=z-v$. Si $H=m^{1/3}$ y $J_H(d)=\min(d^2,H|d|)$, se tiene uniformemente

$$
\mathbb{E}\exp U_i^{\mathrm{lib}}(v,z)
      \le C\exp\{-cJ_H(d)\}. \tag{Q}
$$

El corte en la rama lineal importa para duraciones alejadas del aspecto característico.

**Prueba.**

Recordemos la identidad estacionaria en la prueba de [U, (S1)]. Escribamos $s=s_m$, $u=1/s$, $V_0=m_i\ell$, $V-V_0=(d+1)w_m$, $\beta=1+\ell^{-1/2}$ y $\zeta=\log\beta$. Se omiten los enlaces vacíos. Para los dos parámetros $a_+,a_-$ de Burke tomamos $a_+-a_-=3u$ y

$$
\tfrac12(a_++a_-)=\zeta-Ku\,\mathrm{sgn}(d+1),\qquad
 K=4+c_0\min(|d+1|,H).
$$

Para $m,\ell$ grandes y $c_0$ pequeño se tiene $e^w-1\asymp \ell^{-1/2}$ en $[a_-,a_+]$. Las dos variables de borde de [U, (S1)] son supremos de un Poisson compensado en un intervalo de ancho $w_m$ más deriva. Sus log-momentos de parámetro $3u$ son $O(1+K)$: $|\beta-e^{a_-}|w_mu\le C(1+K)$, $u^2w_m=1$ y la martingala exponencial de parámetro $6u$ controla uniformemente la parte centrada. El log-momento del término de punto fijo es

$$
\int_{a_-}^{a_+}\!
 \left[\frac{V_0(e^w-\beta)^2}{e^w-1}
             +(V-V_0)(e^w-\beta)\right]dw.
$$

La primera integral es $O(1+K^2)$, pues $V_0\sqrt\ell\,u^3=O(1)$. La segunda es a lo sumo $-cK|d+1|$ si $d+1\ne0$, por la elección de signo y $K\ge4$. Aplicando Hölder a los tres sumandos y escogiendo $c_0$ pequeño, $C(1+K^2)-cK|d+1|\le C'-c'J_H(d)$. Esto demuestra (Q).

**Presupuesto cuadrático y enlaces excepcionales.**

Al sumar sobre itinerarios y usar independencia entre filas de bloques, (Q) implica que, salvo probabilidad $e^{-cN}$, todo itinerario de peso al menos $g-A Ns_m$ satisface $\sum_{i=1}^N J_H(d_i)\le D N$ para $A$ fijo y $D=D(A)$ grande. En efecto se reserva la mitad del exponente para esta restricción y se suma el resto usando $\sum_{d\in\mathbb{Z}}e^{-cJ_H(d)/2}\le C$. Hay a lo sumo $DN/H^2$ enlaces con $|d_i|>H$, y para los demás $\sum_{|d_i|\le H}d_i^2\le DN$. Más generalmente, para $1\le B\le H$ la fracción de pasos mayores que $B$ es a lo sumo $D/B^2$.

Sea $U_i(v,z)\in[0,1]$ una pérdida definida sobre la pareja de celdas, nula en los enlaces descartados $|z-v|>B$, con independencia entre franjas y $p(u)=\sup_{i,v,z}\mathbb{P}(U_i(v,z)>u)$. Entonces

$$
\mathbb{E}\sup_{\sum J_H(d_i)\le DN}
       \frac1N\sum_i U_i(z_{i-1},z_i)
       \le C_D\int_0^1 p(u)^{2/5}\,du ,\qquad z_0=0 . \tag{SC⁺}
$$

Si un itinerario recoge $j$ enlaces marcados, sus $j$ índices se eligen de a lo sumo $(eN/j)^j$ maneras. Los desplazamientos desde la salida del enlace marcado anterior hasta la siguiente entrada tienen variación total $\le DN$ porque $|d|\le J_H(d)$ para enteros y $H\ge1$. Pueden codificarse de a lo sumo $(C_D N/j)^j$ maneras. Los $j$ incrementos de los propios enlaces marcados cumplen $\sum d^2\le DN$. Hay a lo sumo $(C_D\sqrt{N/j})^j$ posibilidades: se multiplica la cuenta por $e^{j}$ y se usa $\sum_{b\in\mathbb{Z}}e^{-jb^2/(DN)}\le C_D\sqrt{N/j}$. Cada lista paga $p(u)^j$ por independencia. De aquí la cola $\min(1,[C_Dp(u)(N/j)^{5/2}]^j)$ y, sumando como en [S, (SC)], una fracción esperada $\le C_Dp(u)^{2/5}$. La integración en $u$ prueba (SC⁺).

Para precisión $\sigma/Q=\ell^{-\xi+o(1)}$ se pueden ignorar $|d|>\ell^{\xi/2+\eta}$ cuando el corte está por debajo de $H$. A un solo nivel $u=o(\sigma/Q)$ basta $p(u)=o((\sigma/Q)^{5/2})$. Si se dispone de una desviación cuadrática de la pérdida uniforme en la pareja de celdas $\mathbb{E}U_i^2=O(q^{-1})$, el lado derecho de (SC⁺) es $O(q^{-2/5})$ por integración de $u^{-4/5}$. En esa situación basta $q\gg (Q/\sigma)^{5/2}$. La condición de uniformidad sobre la pareja completa de celdas sigue siendo necesaria en esta aplicación.

<a id="sec-7"></a>

## 7. Separación de las dos primeras líneas en los cruces óptimos

Sea $t=m\ell$, $m\asymp\ell^{1+\alpha}$ para $\alpha\ge0$ fijo y acotado. Cortamos entre las filas $r$ y $r+1$. Escribimos $A_r(z)$ y $C_r(z)$ para los máximos del prefijo y del sufijo en ese corte. Un cruce óptimo $u$ es cualquier punto donde $A_r(u)+C_r(u)=L(t,m)$, incluyendo los intervalos de cruces entre dos marcas sucesivas. Sea $\Gamma^-(r,z)$ el doble del máximo del prefijo menos su máximo de dos cadenas disjuntas, y $\Gamma^+(r,z)$ la cantidad análoga del sufijo. Son las diferencias de las dos primeras filas de la forma RSK; el hueco de partículas con desplazamiento de escalera añade una unidad. Sean

$$
D=\sqrt\ell,\quad s_m=Dm^{1/3},\quad
 v=m^{-d},\quad T_*=\ell m^{2/3-2p},
 \qquad 1/6<p<1/3.
$$

Fijemos $0<p_0<2p-1/3$ y $0<d<\min(3p_0,1/2)$. Para cada $C<\infty$ existen $c,\gamma>0$ tales que, para todo $m,\ell$ grandes,

$$
\mathbb{P}\left\{
 \begin{array}{l}
 \exists\,r\in[vm,(1-v)m],\ u\ \text{cruce óptimo},\ |z-u|\le CT_*:\\
 \min(\Gamma^-(r,z),\Gamma^+(r,z))\le m^{-p}s_m
 \end{array}\right\}\le c m^{-\gamma}. \tag{4}
$$

La misma conclusión para $|z-u|\le C\ell^{1+\beta}$ sólo necesita $0<p_0<p<1/3$ y $\beta/(1+\alpha)<1/3-p_0$, con el mismo rango de $d$. Todos los parámetros precedentes son fijos en el límite.

**Pérdida al mover el cruce.**

En estas filas la cota de localización por forma de [M, §10] coloca simultáneamente todos los cruces óptimos en la región de regularidad de [M, Lema 9.2], con probabilidad $1-O(m^{-10})$. En efecto, al cortar entre filas se usa $q=r$, $p'=m-r$ en la misma comparación del perfil con su valor en el tiempo característico. El argumento acota el supremo en el complemento de la ventana y sirve para todos los máximos. Los errores de forma de [M, Lemas 10.1–10.3] son dominados en el interior, pues $vm\gg\sqrt m\log^4(2+mt)$. Los intervalos adicionales de longitud $CT_*$ permanecen en la región regular ya que $T_*=o(vm\ell)$. Por una unión sobre filas, también se tiene para los dos perfiles la estimación del Lema 9.2 en todos los incrementos de longitud $h\le\ell$, respecto a la pendiente de módulo uno. Para $h>\ell$ se suman tramos de longitud $\ell$ y un resto. Con $\Lambda=\log(2+mt)$ resulta, para cualquier cruce óptimo $u$ y $|z-u|\le H$,

$$
0\le L(t,m)-A_r(z)-C_r(z)
 \le C\big((H/\ell)D\sqrt\Lambda+\sqrt{H\Lambda}+\Lambda\big)=:e(H).
$$

Los términos lineales de los dos perfiles se cancelan. Para las convenciones de corte a izquierda o derecha se añade una constante.

Si $\Gamma^-(r,z)\le m^{-p}s_m$, hay dos cadenas de prefijo disjuntas en marcas cuya suma de déficits frente a $A_r(z)$ es a lo sumo $m^{-p}s_m$. Prolongamos ambas con un mismo sufijo óptimo desde $z$. Cada cadena completa tiene déficit a lo sumo $B'=m^{-p}s_m+e(H)+O(1)$, y ambas son disjuntas hasta la fila $r$. No se impone disjunción después de esa fila. Para $H=CT_*$ se tiene $e(H)/s_m=O(m^{1/3-2p}\Lambda)$; para $H=C\ell^{1+\beta}$ se tiene $e(H)/s_m=O(m^{\beta/(1+\alpha)-1/3}\Lambda)$. Con $h_0=\lfloor m^{1-3p_0}\rfloor$ se concluye $B'=o(s_{h_0})$.

**Dos brazos desde una entrada fija.**

Apliquemos la localización de la sección 3 en la malla *fina* de razón $64$, en la caja global con ambos extremos fijos y $\delta\asymp m^{-2p_0}$. Hay $K=(3p_0+o(1))\log_{64}m$ niveles y todos los caminos de déficit $\le B'$ están en el tubo de radio $R=C_\eta\log64$ en al menos $(1-\eta)K$ niveles, fuera de probabilidad $O(\delta^{10})$. Para controlar el prefijo usamos únicamente los niveles hasta $vm/2$. Quedan $K'=(3p_0-d+o(1))\log_{64}m$; elegimos $\eta$ tan pequeño que $4\eta K/K'<1/10$. Cada uno de los dos caminos cumple la misma localización, aunque sus elecciones de niveles buenos difieran.

Sea $L$ un entero grande que fijaremos después de $R$. Agrupamos $L$ escalas finas consecutivas usando cada una de las $L$ fases posibles. Para dos caminos dados hay, al sumar sobre las fases, a lo sumo $4\eta K$ bloques con un extremo malo: cada nivel malo aparece como frontera a lo sumo dos veces. Despreciando $O(L)$ bloques o niveles de borde, en *alguna* fase al menos $3/4$ de sus $N\asymp K'/L$ bloques tienen los cuatro extremos en sus tubos. En cada uno de esos bloques los dos caminos son disjuntos y ambos tienen déficit $\le B'$ entre sus extremos, por reemplazo individual. El radio $R$ se obtuvo a razón $64$ y permanece fijo al incrementar $L$.

En unidades de una franja de razón $64^L$, la ventana de ingreso tiene radio $a_L=O(R64^{-2L/3})$ y la de salida radio $2R$ (un cambio constante de la unidad horizontal sólo cambia esos radios por un factor fijo). En el paisaje consideremos el evento de dos geodésicas disjuntas desde algún par ordenado en $[-a_L,a_L]$ hasta algún par en $[-2R,2R]$. Es cerrado en el espacio de campos, pues equivale a que el mínimo en esos compactos de

$$
\mathcal{L}(x_1,0;y_1,1)+\mathcal{L}(x_2,0;y_2,1)
       -\mathcal{L}_2((x_1,x_2),0;(y_1,y_2),1)
$$

sea cero [DZ, Teo. 1.7]. La continuidad y la compacidad de los extremos muestran que al hacer $L\to\infty$ el evento decrece al de dos brazos disjuntos desde el punto determinista $(0,0)$. Éste tiene probabilidad cero [Da, Teo. 1.5, ausencia de puntos racionales con dos estrellas]. Esta conclusión incluye llegadas coincidentes y distintas. Para alguna $L=L(R)$ fija la probabilidad es menor que $1/100$; ampliamos apenas los compactos en caso necesario. Por la convergencia conjunta de rangos uno y dos en franjas fijas y $B'/s_{h_0}\to0$, la probabilidad discreta de dos cadenas disjuntas con los extremos indicados y déficit individual $\le B'$ es menor que $1/25$ para $\ell$ grande, uniformemente en estos bloques. De lo contrario, una sucesión de bloques con altura al menos $c h_0\to\infty$ y pendiente $\ell$ contradiría la cota por extracción. Aquí sólo se usa convergencia para los radios *ya fijados*.

En cada fase, las variables indicadoras de esos eventos corresponden a conjuntos disjuntos de filas. Por independencia, la probabilidad de satisfacer al menos $3N/4$ vale a lo sumo $2^N(1/25)^{3N/4}$. La unión sobre las $L$ fases cuesta un factor constante. Así se obtiene $O(m^{-\gamma})$ para la existencia de dos cadenas globales con el defecto anterior que son disjuntas hasta *algún* $r\ge vm$. La reflexión demuestra la cota del sufijo; queda probada (4) sin una unión sobre $m$ eventos de dos brazos.

**Alcance para la desintegración.**

Por ejemplo, $p=1/4$, $p_0=1/12$, $0<d<1/8$ y $\beta=1/12$ permiten $4\ell^{1+\beta}=o(T_*)$. Además, en ventanas de longitud $H=O(\ell^{1+\beta})$ la oscilación de la primera línea respecto a su cuerda está acotada por $O(e(H))$ y es $o(m^{-p}s_m)$ si $\beta/(1+\alpha)<1/3-p$. En el caso de igualdad de exponentes no se puede absorber $\sqrt\Lambda$; por ejemplo para $\alpha=0$ se toma $\beta=1/16$ con el mismo $p,p_0,d$. Se obtiene la separación de las paredes y las cuerdas en $H_1,H_0,B_0$ de [L] con estas elecciones. En el entorno original, un cruce que omite la fila $r$ y sigue siendo óptimo al retirarla satisface la misma comparación: se prolonga la cadena sin usar la fila omitida. Para la desintegración del rectángulo con una fila especificada borrada, aplíquese el resultado a su ley marginal (es un rectángulo de $m-1$ filas con pendiente $t/(m-1)$). Esto da el control uniforme por fila antes de aplicar (M2) a los datos exteriores que allí correspondan. En el rectángulo original la cota global simultánea se aplica a los prefijos y sufijos en las respectivas fronteras adyacentes a una fila efectivamente omitida, usando el mismo tiempo de cruce. No se toma una unión sobre todos los entornos borrados. La estimación controla las brechas en torno a cruces óptimos. Para (P6) aún es preciso excluir dos cruces casi máximos separados entre sí; ambas cadenas pueden haber coincidido antes de llegar a esa zona.

**Ventana mayor por la comparación estacionaria centrada.**

La estimación de salida estacionaria del paso 1 de [N, N5] permite valores $p$ menores en la longitud de la ventana. Precisamente, sean

$$
0<p_0<p_{\mathrm{w}}<p<1/9,\quad
 0<d<\min(p,3p_0),\quad
 U=\ell m^{2/3-2p},\quad v=m^{-d}.
$$

En (4) se puede sustituir $T_*$ por $U$ y el umbral de brecha por $m^{-p_{\mathrm{w}}}s_m$. En todo $[u-CU,u+CU]$ la oscilación de cualquiera de las interfaces respecto a su cuerda es $o(m^{-p_{\mathrm{w}}}s_m)$. El exponente $\gamma>0$ puede depender de estos cuatro parámetros.

Para ver el dominio de comparación, la cola de celda [U, (S1)] y la cota inferior puntual [M, Lema 14.13] dan, fuera de $O_A(m^{-A})$, para cualquier corte interior óptimo, $|u-r\ell|\le C_A\Lambda w_m$. En detalle, el valor global excede su tangente menos $C_A s_m\Lambda$. Para un candidato en un intervalo a distancia $j w_m$ de la característica, las dos franjas de $n=r,m-r$ filas ven una desviación de al menos $c j w_m/w_n$ celdas. En cada franja, salvo probabilidad $C\exp(-c j w_m/w_n)$, el máximo de celda menos la tangente es menor que $-c(jw_m/w_n)s_n\le -c j s_m$. Se usan los signos correspondientes para la entrada o la salida, normalizando en cada franja; la tangente es la misma por tener pendiente global $\ell$. Basta dividir primero el eje en intervalos de anchura $\min(w_r,w_{m-r})$ para asegurar que cada trozo intersecta a lo sumo dos celdas de cada franja. Sobre cada sentido del desplazamiento sólo hay un número polinómico de trozos y filas, pues $t=m\ell$ crece polinómicamente en $m$. Una unión con $j>C_A\Lambda$ excluye todos esos candidatos. La comparación vale también para déficit $O(s_m)$ aumentando $C_A$.

En el perfil de $q$ filas, $q\in[vm,(1-v)m]$, tómese una ventana determinista $|y-q\ell|\le C'_A\Lambda w_m$ que incluya las ampliaciones $CU$ anteriores. Escribamos $a_m=K_A\Lambda m^{-1/3+d}$, $\rho_\pm=1+(1\pm a_m)/D$ y $\beta=1+1/D$. Para los extremos $y$ de la ventana, $|(y/(q\ell))-1|\le C'_A\Lambda m^{-1/3+d}$. Eligiendo $K_A$ grande, la distancia con el signo correspondiente entre $\log\rho_\pm$ y $\log(1+\sqrt{q/y})$ está entre $c a_m/D$ y $C a_m/D$. La cota de salida del paso 1 de [N, N5] pierde entonces a lo sumo

$$
C\exp\{-c(y/\sqrt{q/y})(a_m/D)^3\}
 \le C\exp\{-c q a_m^3\}
 \le C\exp\{-c K_A^3\Lambda^3 m^{2d}\}.
$$

Se usa la tasa inferior en el extremo derecho y la superior en el izquierdo. La monotonía de la salida y la desigualdad cuadrangular dan, en toda la ventana, incremento del perfil de origen cero entre los de las dos salidas estacionarias. En efecto, para la salida alta el maximizador del extremo izquierdo parte a la derecha del origen; para la baja el maximizador del extremo derecho parte a la izquierda. Análogamente en el sufijo reflejado. Se precisan sólo las leyes de Poisson de cada salida de Burke. La unión sobre las filas y la cota exponencial de incrementos en intervalos (con redondeo de extremos a enteros) prueban, con el mismo error $O_A(m^{-A})$, que para $l\le CU$,

$$
|\Delta A-\beta l|\ \vee\ |(-\Delta C)-\beta l|
   \le C_A\{\sqrt{l\Lambda}+\Lambda+(a_m/D)l\}.
$$

En $U$ esto es, en unidades $s_m$, $O_A(\sqrt\Lambda\,m^{-p}+\Lambda m^{-2p+d}+\Lambda/s_m) =o(m^{-p_{\mathrm{w}}})$. También controla el doble de la oscilación necesaria para comparar con una cuerda. El empalme produce dos cadenas globales de déficit $(m^{-p_{\mathrm{w}}}+o(m^{-p_{\mathrm{w}}}))s_m=o(s_{h_0})$, donde $h_0=\lfloor m^{1-3p_0}\rfloor$. Se aplica la prueba anterior sin cambiar la fase ni unir sobre los entornos borrados. En particular son admisibles $p=1/40$, $p_{\mathrm{w}}=1/80$, $p_0=1/160$ y $0<d<1/100$. El margen de las paredes domina tanto la oscilación anterior como $\sqrt{U\Lambda}$, que es la requerida por la aceptación de puentes en una ventana de esa longitud.

**Exponente explícito por el déficit cuadrangular escalar.**

En las dos variantes anteriores es admisible todo

<a id="eq-5"></a>

$$
0<\gamma< p_0-d/3. \tag{5}
$$

Para ello usamos directamente la malla de razón entera $M$, que se elige grande después de fijar $\eta$. Su radio es $R=C_\eta\log M$. Mostramos que, para cada $b<1/3$ y $M$ suficientemente grande, la probabilidad de dos brazos en cualquiera de sus franjas es $\le M^{-b}$ cuando $m,\ell$ son suficientemente grandes. La convergencia conjunta de los rangos uno y dos reduce la cota a geodésicas disjuntas en el paisaje con entrada en $[-x,x]$, $x=C R M^{-2/3}$, y salida en $[-y,y]$, $y=C R$. Los factores constantes cubren el redondeo y los cambios entre escalas horizontales.

Las geodésicas entre los extremos deterministas del mismo orden son únicas casi seguramente. Encierran a todos los caminos geodésicos con extremos en las ventanas por planaridad: una salida al exterior permitiría sustituir, entre dos encuentros, un tramo de una de las geodésicas extremas y contradecir su unicidad. Si el déficit cuadrangular $\Delta$ de esas cuatro esquinas vale cero, las geodésicas entre las parejas del orden opuesto se cortan en un punto interior. Intercambiando sus colas se obtienen dos geodésicas del mismo orden que se tocan allí, pues la suma de sus pesos ya es el máximo de las dos parejas. Por unicidad, las extremas se tocan y toda geodésica encerrada pasa por ese punto. Así, dos brazos disjuntos implican $\Delta>0$. Este argumento se hace en el paisaje, donde las cuatro geodésicas para extremos deterministas son únicas casi seguramente.

Acotemos $\mathbb{P}(\Delta>0)$ mediante el límite de las cuatro evaluaciones escalares. En el pre-límite se invierte tiempo y orden de filas para que la anchura de *salida* sea $2xw_n$, y la de *entrada* sea $2yw_n$, con $n$ filas (se absorbe la constante asintótica de la unidad horizontal). Tomemos $\lambda\ge C(1+y+x)$. En la prueba de [N, N5], se hacen entrar las dos salidas estacionarias con tasas $1+D^{-1}(1\pm\lambda n^{-1/3})$ por los lados correctos *para ambos orígenes*. En efecto, en los extremos del intervalo de salida, trasladados por cualquiera de los extremos de entrada, la duración física es $n\ell+O((x+y)w_n)$. Por ello ambas inclinaciones tienen distancia $\asymp\lambda n^{-1/3}/D$ y el signo requeridos respecto a la inclinación característica, si $C$ es grande y $n\ge C\lambda^3$. La cota de salida de N5 cuesta $C e^{-c\lambda^3}$. Fuera de ese fallo, el déficit entero está acotado por la diferencia de incrementos de las dos salidas estacionarias en el mismo intervalo de longitud $2x w_n$, pues ambas encierran los incrementos de cada origen. El acoplamiento de Burke y la cota de servicios no utilizados [N, N5, pasos 2–3] dan

$$
\mathbb{P}(\Delta_n\ge1)
  \le C e^{-c\lambda^3}+C\lambda\sqrt{x}+C\lambda^2 x.
$$

Aquí $\Delta_n$ es el déficit bruto, sin dividir por $s_n$. La convergencia escalar y la desigualdad de Portmanteau para $(0,\infty)$ dan $\mathbb{P}(\Delta>0)\le \liminf_n\mathbb{P}(\Delta_n\ge1)$. Con $\lambda=C'(1+R)$, el lado derecho es a lo sumo $M^{-1/3+o(1)}$ cuando $M\to\infty$. Se fija primero $M$ con holgura antes de transferir mediante los campos de rango dos el evento cerrado de dos brazos de déficit $o(1)$.

Hay $(3p_0-d+o(1))\log_M m$ escalas antes de $vm/2$, y las cuatro fronteras de los dos caminos pierden a lo sumo $(12\eta p_0+o(1))\log_M m$ de ellas. La unión sobre subconjuntos y la independencia de franjas dan un exponente de decaimiento en $m$ de al menos $(3p_0-d-12\eta p_0)b-(3p_0-d)\log_M2-o(1)$; el fallo de localización cuesta $O(m^{-20p_0})$. Se eligen $b<1/3$ próximo a $1/3$, $\eta$ pequeño y después $M$ grande para obtener (5). Por ejemplo, $p=1/40$, $p_{\mathrm{w}}=1/80$, $p_0=1/160$ y $d\le1/1000$ permiten tomar $\gamma=1/200$.

**Comparación con [N3, D0–D3].**

Hay una excepción concreta al enunciado de D0 para $h\ge1$: si $h=1$ las dos cadenas, disjuntas en marcas, reciben en total a lo sumo $\operatorname{Pois}(\ell)$, mientras que el piso anunciado es $2\ell-O(\sqrt\ell\,\Lambda^{O(1)})$ en las cajas polinómicas. La prueba escrita comienza en $h>10$. D1 usa D0 para $h_2=r_{j+1}-r$, que toma el valor uno en el penúltimo nivel de un bloque. Una malla que propague hasta el segundo nivel de rejilla posterior evitaría ese caso cuando $\Delta r\to\infty$. Sigue haciendo falta comparar los cruces de los distintos niveles: la frase que acota $|\sigma_{r'}-\sigma_r-(r'-r)\ell|$ usa una estimación simultánea que D1 no demuestra. Para los perfiles privados de dos filas borradas, los dos máximos proceden además de entornos distintos. Si se eligen las posiciones de una sola geodésica global, hay que formular y demostrar la correspondiente localización de esa geodésica. Los enunciados D1 y D3 fijan $\delta>0$ y permiten constantes $C_\delta$; sustituir $\delta=m^{-d}$ requiere un control de su dependencia.

En la prueba de D3, extraer dos factores de Vandermonde del determinante de correlación de orden tres deja un determinante de diferencias divididas del núcleo. Para deducir (Rep-3) todavía se requieren cotas uniformes de esas diferencias a escala $s_m$ y su suma en las posiciones de la partícula superior. Tampoco se desarrolla la comparación estacionaria de las tres primeras líneas ni la comparación entre puentes condicionados y el cono browniano que interviene en los casos (b) y (d). La demostración de (4) da directamente el control simultáneo que usa la desintegración, con la tasa (5); queda abierta en esta revisión la cota más fuerte por fila $O(\varepsilon^{3+c_0}\Lambda^C)$ que propone [N3].

<a id="sec-8"></a>

## 8. Dos casi máximos del perfil en un corte

Fijamos un corte determinista. Escribimos $S(x)=A(x)+C(x)$ para su puntuación en el intervalo físico de cruces. Aquí $A$ es la línea superior de Charlier del prefijo y $C$ es independiente de todo ese conjunto de líneas. Se puede invertir la orientación y usar la línea del sufijo. Elegimos con una regla medible un maximizador $Z$ de $S$, por ejemplo el último punto de su grafo completo que alcanza el máximo; las convenciones unilaterales en las marcas sólo añaden una constante a la tolerancia.

**Lema de anticoncentración.**

Partimos el eje en celdas de longitud $L$. Para cada celda central $J$ considerada, el intervalo ampliado $I_J$ es la unión de $J$ y sus dos celdas vecinas, todas dentro del dominio del proceso $A$. Escribimos $B_J$ para el número de saltos de $A$ en las dos celdas vecinas juntas y $K_J$ para el número en la vecina izquierda. Tomemos $b\ge1$, $a\ge1$ y $H\ge0$. Sea $E_{\mathrm{reg}}$ el evento de que la celda $J$ de $Z$ pertenezca a la colección considerada y cumpla

$$
B_J\ge b,\qquad K_J-B_J/2\le a\sqrt{B_J}.
$$

Entonces, con $c$ absoluto,

<a id="eq-ac"></a>

$$
\mathbb{P}\{\exists x:\ |x-Z|\ge 3L,\ S(x)\ge S(Z)-H\}
 \ \le\ \mathbb{P}(E_{\mathrm{reg}}^{\,c})
           +c\,(H+1)(1+a)b^{-1/2}.
 \tag{AC}
$$

En particular, el segundo término es independiente del número de celdas consideradas, de la ley de la segunda línea y del perfil independiente $C$. Para las dos orientaciones de la distancia a $Z$ se usa la misma estimación.

**Demostración.**

Fijamos una celda $J$ y condicionamos en $C$, en las otras líneas y en $A$ fuera de $I_J$. La propiedad de remuestreo de Charlier expresa la ley de $A$ dentro de $I_J$ como un puente de Poisson entre sus extremos condicionado a permanecer sobre la línea inferior, con el desplazamiento de escalera que corresponda. Se obtiene también de la construcción por procesos de Poisson que no colisionan: fijados los extremos, los factores de la transformada de Doob se cancelan. Para una sola línea se omite el piso.

En el puente libre, fijamos el número y las ubicaciones de los saltos en $J$. Queda fijado $B=B_J$. Por las longitudes iguales de las celdas vecinas, su reparto izquierdo $K$ tiene ley $p_k=2^{-B}\binom{B}{k}$. Generamos dos listas auxiliares de $B$ tiempos uniformes independientes en los respectivos intervalos vecinos, en orden de generación. Con $K=k$ se usan los primeros $k$ tiempos de la lista izquierda y los primeros $B-k$ de la derecha, ordenándolos después por tiempo físico. La construcción da exactamente los saltos condicionales del puente libre. Al aumentar $k$ en una unidad, un salto pasa del intervalo derecho al izquierdo. Por ello la línea entera aumenta punto a punto entre esos dos tiempos y se mantiene fuera de ellos. Para las listas fijadas, la condición del piso tiene así la forma $k\ge k_0$. Al condicionar por ese evento, incluso si la probabilidad de aceptación es muy pequeña, el peso de $k$ sigue siendo proporcional a $p_k$ en esa cola. Los valores de $k_0$ con cola vacía no aportan a la ley condicionada.

En esos datos, $M_J=\sup_J S=c_J+k$ y $M_o=\sup_{I_J^c}S$ es constante. Se omite una celda si su exterior en el dominio de cruces está vacío. Sea $j$ factible con $|c_J+j-M_o|\le H$ y $j-B/2\le a\sqrt B$. Para $B\ge b$ pongamos $d=\lfloor c_1\sqrt B/(1+a)\rfloor$, con $c_1>0$ absoluto pequeño. Basta probar (AC) cuando $(H+1)(1+a)/\sqrt b$ es menor que una constante absoluta suficientemente pequeña. En ese caso $d\ge 4(H+1)$ y $j+d\le B$. Para todo entero $j\le k\le j+d$ vale $p_k\ge c_2 p_j$. En efecto, el cociente $p_{i+1}/p_i=(B-i)/(i+1)$ es al menos uno por debajo del centro salvo redondeo. Desde el centro hasta $j+d$ su logaritmo se acota inferiormente por $-c_3(1+a)/\sqrt B$, usando la condición de pequeñez anterior. El producto de a lo sumo $d$ cocientes conserva una fracción fija de $p_j$.

Para $j+2H+1\le k\le j+d$ se cumple $M_J>M_o$, de modo que todo ganador se encuentra en $I_J$. Esos rangos son todos factibles por el orden del piso. Hay al menos una fracción fija de $d$ de ellos. Dentro de la ley condicionada, la masa del rango $j$ es entonces a lo sumo $c(1+a)B^{-1/2}$ veces la probabilidad condicional de $Z\in I_J$. La condición $|c_J+j-M_o|\le H$ permite a lo sumo $2H+2$ valores de $j$. Al integrar los datos condicionados obtenemos

$$
\mathbb{P}\{B_J\ge b,\ K_J-B_J/2\le a\sqrt{B_J},\
                 |M_J-M_o|\le H\}
 \le c(H+1)(1+a)b^{-1/2}\,\mathbb{P}\{Z\in I_J\}.
$$

Si se verifica el evento de la izquierda de (AC) y $E_{\mathrm{reg}}$, el competidor $x$ está fuera del intervalo ampliado de la celda de $Z$, por lo que su celda verifica esta última prueba. Las probabilidades de $Z\in I_J$ suman a lo sumo cuatro, incluso con extremos cerrados. Sumando y pagando $\mathbb{P}(E_{\mathrm{reg}}^{\,c})$ queda probado el lema.

**Regularidad de los conteos por secantes.**

Damos una forma de verificar $E_{\mathrm{reg}}$ con las colas escalares de una punta. Para $q$ filas, sea $g_q(z)=z+2\sqrt{qz}$ y considérese el corredor determinista $z\asymp q\ell$ con $q\to\infty$. Escribimos $s_q=\sqrt\ell\,q^{1/3}$, $w_q=s_q^2$ y $\Lambda=\log(2+mt)$. Uniformemente en cualquier colección de a lo sumo $(mt)^C$ intervalos deterministas $[x,y]$ en ese corredor, con $1\le l=y-x\le w_q$, se tiene fuera de probabilidad $O_A((mt)^{-A})$

<a id="eq-mc"></a>

$$
|A(y)-A(x)-g'_q(x)l|
 \le C_{A,C}\big(\sqrt{l\Lambda}+\Lambda+l\Lambda/s_q\big).
 \tag{MC}
$$

Se usan aquí las colas exponenciales de una punta en su aspecto local, por [M, Lema 14.13] y la cota superior de [U, (S1)] con la tangente en esa punta, tal como en la sección de localización. En particular se puede exigir $|A(z)-g_q(z)|\le C_{A,C}s_q\Lambda$ simultáneamente en un conjunto polinómico de puntos del corredor ensanchado.

Para demostrar (MC), en todo intervalo determinista $[u,v]$ con $n=A(v)-A(u)$ saltos, el número $K$ de la primera mitad domina estocásticamente una $\operatorname{Bin}(n,1/2)$, condicionando en las puntas y en el piso. En efecto, se repite la construcción de listas crecientes anterior en las dos mitades, sin celda central. Para cada par de listas $K$ es una binomial truncada por abajo. La cota de Hoeffding sobrevive a la mezcla de las listas. Así, con probabilidad de fallo arbitrariamente pequeña como potencia de $mt$, $K\ge n/2-c\sqrt{n\Lambda}$ simultáneamente en una familia polinómica de intervalos. Para $n=0$ vale idénticamente.

Sea $M=n/(v-u)$ la secante de ese intervalo, y $M_D,M_I$ las secantes de sus mitades derecha e izquierda. Todas son no negativas. La desigualdad anterior implica

$$
\sqrt{M_D}\le \sqrt M+c'\sqrt{\Lambda/(v-u)},\qquad
 \sqrt{M_I}\ge \sqrt M-c'\sqrt{\Lambda/(v-u)} .
$$

La segunda se obtiene de $M_I\ge M-2c\sqrt{M\Lambda/(v-u)}$ elevando al cuadrado la parte positiva de la cota propuesta; si $\sqrt M$ es menor que el término de error, es inmediata. Para acotar por arriba la secante de $[x,y]$, duplicamos ese intervalo hacia la izquierda, dejando fijo $y$ en todas las ampliaciones. Para acotarla por abajo lo duplicamos hacia la derecha, dejando fijo $x$. En ambos casos paramos al alcanzar una longitud en $[w_q,2w_q)$. Como $w_q/(q\ell)=q^{-1/3}$, las puntas ampliadas siguen en el corredor ensanchado. Sólo se usaron $O(\log(mt))$ intervalos por cada intervalo inicial. La suma de los errores en las raíces de las pendientes es $O(\sqrt{\Lambda/l})$ por suma geométrica.

En los dos intervalos terminales las colas de una punta y $|g''_q(z)|=O(1/(\ell^{3/2}q))$ dan secantes $g'_q(x)+O_{A,C}(\Lambda/s_q)$, con $g'_q(x)\asymp1$. Cuando $s_q\gg\Lambda$, al volver a elevar al cuadrado se obtiene (MC); ésta es la condición aplicada en las cajas. Con extremos físicos continuos y $l\ge1$ se puede usar además la malla unitaria: por monotonicidad se acota el incremento entre los intervalos redondeados interior y exterior, con error en la tangente $O(1)$. Para $l<1$ basta la cota superior de un intervalo de longitud dos de la misma malla.

En particular, en una celda ampliada del corredor con $\Lambda^2\ll L\le w_q$, los dos intervalos vecinos obedecen (MC). El cambio de la pendiente nominal entre ellos cuesta $O(L^2/(\ell^{3/2}q))=O(\sqrt L)$ al multiplicar por $L$. Se obtiene $B_J\asymp L$ y $K_J-B_J/2\le C_{A,C}\sqrt L\,\Lambda$. Por tanto, si el ganador está en ese corredor salvo probabilidad $\varepsilon_{\mathrm{loc}}$, (AC) con $b=cL$, $a=C_{A,C}\Lambda$ da

$$
\mathbb{P}\{\exists x:\ |x-Z|\ge3L,\ S(x)\ge S(Z)-H\}
 \le \varepsilon_{\mathrm{loc}}
      + O_A((mt)^{-A}) + C_{A,C}(H+1)\Lambda/\sqrt L .
$$

Puede elegirse la cara más larga del corte para asegurar $q\ge(m-1)/2$. En la ley del rectángulo con una fila fija suprimida, esta elección y las cotas de una punta se aplican en el rectángulo de $m-1$ filas.

<a id="sec-9"></a>

## 9. Dos cruces casi máximos alejados de una fila fija

En el ambiente privado de una fila interior, escribimos $Z(z)=A(z)+C(z)$ para la suma de los dos perfiles libres independientes, el primero creciente en $z$ y el segundo creciente en tiempo invertido. Sea $z_*$ el maximizador seleccionado por la convención de Palm de [L]. El proceso $W(u)$ de [L, (P6)] es la diferencia $Z(z_*)-Z(z_*\pm u)$ en el lado correspondiente, con un posible ajuste acotado al abrir un extremo marcado. La caja tiene $m$ filas, $t=m\ell$, $m\asymp\ell^{1+\alpha}$, $D=\sqrt\ell$, $s_m=Dm^{1/3}$, $w_m=\ell m^{2/3}$ y $\Lambda=\log(2+mt)$. Eliminar una fila cambia el número total en una unidad. La pendiente característica y la recta que la representa se calculan en la caja así obtenida.

Tomemos $0<d<p<1/3$, $r,m-r\ge m^{1-d}$ y $T=w_m m^{-2p}$. Para $A_0>0$ fijo,

$$
\Pr\{\exists z:\ |z-z_*|\ge T/4,\quad Z(z_*)-Z(z)\le A_0D\Lambda+2\}
    \le C\Lambda^C m^{-1/3+p}. \tag{DG}
$$

La cota es por fila determinista y admite una constante uniforme en las filas de ese rango. El máximo puede caer entre marcas. La prueba utiliza los supremos de las funciones escalonadas con la convención del modelo y admite los valores laterales con un cambio de dos unidades en el umbral.

**Un módulo de los incrementos con la inclinación correcta.**

Denotemos por $r'$ el número de filas de un perfil unilateral y por $s$ su tiempo físico. En el tubo $|s-r'\ell|\le C\Lambda^{C_1}w_m$ los tiempos son comparables a $r'\ell$ para $d<1/3$. El cruce $z_*$ pertenece a ese tubo con excepción $O_A(m^{-A})$. Para este enunciado se aplica el lema de localización en el borde de la sección 3 al óptimo de extremos fijos, desde la frontera más próxima si $r/m$ o $1-r/m$ es pequeño. Para filas interiores de proporción acotada basta [U, (S1)] en los dos subrectángulos comparando el corte con la recta y [M, Lema 14.13] para el valor en la recta. El error $O(1)$ del cambio de fila sólo traslada el centro en $O(\ell)$, que queda incluido en el tubo.

Particionamos el tubo en intervalos $I$ de longitud $L=T/16$ y usamos el ampliado $I^+$ que añade un intervalo de longitud $L$ a cada lado. Para cubrir el tubo empleamos celdas de una malla global, sin recortar las dos celdas de borde. Para tiempos invertidos se refleja el mismo argumento. En cada intervalo determinista $[s_-,s_+]=I^+$, tomamos los perfiles estacionarios de tasas

$$
\rho_- =1+\sqrt{r'/s_+}\,(1-c_1\Lambda r'^{-1/3}),\qquad
 \rho_+ =1+\sqrt{r'/s_-}\,(1+c_1\Lambda r'^{-1/3}).
$$

El paso de salida de [N, demostración de N5, paso 1] da fallo $\le 2\exp(-c\Lambda^3)$ para que el último origen del perfil de tasa baja en $s_+$ esté a la izquierda de $0$ y un origen del de tasa alta en $s_-$ esté a la derecha de $0$. En efecto, en ese cálculo la escala de la perturbación del logaritmo de la tasa en $s_\pm$ es $\asymp\Lambda\sqrt{r'/s_\pm}\,r'^{-1/3}$ y $r'\gg\Lambda^3$. Por el orden monótono del último origen y la desigualdad cuadrangular, los dos procesos de salida estacionaria encierran todos los incrementos del perfil libre en el intervalo. Para ver el sentido inferior se usa un origen no positivo del óptimo estacionario al extremo final del incremento. Al comparar con ese mismo origen en el extremo inicial se obtiene una cota superior por el incremento libre desde $0$. Para el sentido superior se usa el origen positivo al extremo inicial. Cada salida tiene incrementos Poisson de su tasa por Burke. La comparación no requiere independencia de ambas salidas.

Sea $b_*=1+1/D$. Si $s_\pm$ pertenecen al tubo ampliado,

$$
|\rho_\pm-b_*|
 \le\frac{C\Lambda^{C_1+1}}D
       \left(m^{-1/3+d}+r'^{-1/3}\right)
 \le\frac{C\Lambda^{C_1+1}}D m^{-1/3+d}.
$$

Usamos $|s_\pm-r'\ell|/(r'\ell) \le C\Lambda^{C_1}m^{-1/3+d}$. La desigualdad maximal de Poisson, aplicada a ambos relojes desde $s_-$, acota simultáneamente sus incrementos centrados dentro de $I^+$ por $C_A(\sqrt{L\Lambda}+\Lambda)$ salvo $O_A(m^{-A})$. En consecuencia, en todos los subintervalos $[a,b]\subset I^+$,

$$
|A(b)-A(a)-b_*(b-a)|
 \le C_A\left(\sqrt{L\Lambda}+\Lambda+
           \Lambda^{C_1+1} L m^{-1/3+d}/D\right)
 \le C_A\Lambda^{C_1+2}\sqrt L . \tag{MD}
$$

En la última desigualdad se usó $\sqrt L/D\asymp m^{1/3-p}$ y $d<p$. Con otro $C_A$ vale para todos los intervalos de la malla y, si se requiere, para todos los perfiles de los cortes en un mismo ambiente, por unión polinómica. No se condiciona en el cruce seleccionado al obtener (MD). La estimación (MC) de la sección anterior proporciona otra prueba para las dos cuentas de los márgenes: basta usar el lado con al menos $(m-1)/2$ filas, pues en ambos márgenes se cancela la misma pendiente local hasta el error de curvatura de (MC).

**Aplicación de la anticoncentración.**

En cada $I^+$ se condiciona en el segundo perfil completo, las líneas inferiores del primero y su primera línea fuera de $I^+$. La ley del tramo restante es el puente de Poisson de extremos dados condicionado por la barrera inferior de Charlier. Con la notación del lema (AC), $B$ es el total de saltos de los dos márgenes de longitud $L$ y $K$ la cuenta en el margen izquierdo. Por (MD), en el evento de regularidad $B\asymp L$ y $|K-B/2|\le C\Lambda^C\sqrt B$. Esto es una consecuencia del evento global y se usa como restricción sobre el valor observado de $K$, sin condicionar el puente a ese evento. El máximo del segundo perfil más el primero dentro del intervalo central es $K$ más una constante en la fibra de (AC). Por el contrario, el máximo fuera del ampliado está fijado. El nivel $U=A_0D\Lambda+O(1)$ satisface

$$
(U+1)\Lambda^C/\sqrt L\le C\Lambda^{C+1}m^{-1/3+p}=o(1).
$$

Si el maximizador $z_*$ está en $I$ y existe el testigo a distancia $T/4$, éste queda fuera de $I^+$. Por (AC) la contribución de $I$ es a lo sumo $C\Lambda^{C+1}m^{-1/3+p}$ por la probabilidad de que un maximizador elegido esté en $I^+$. La suma de estas últimas probabilidades está acotada por cuatro por solapamiento, incluso si el máximo se alcanza en una frontera. Se agregan los fallos de localización y de (MD). Esto da (DG) en una orientación y también para los dos lados simultáneamente al definir el suceso mediante $|z-z_*|$.

**Uso después del corte.**

Para $T/4>H_1$ el fallo de [L, (P6)] se expresa con el valor al corte y los incrementos exteriores de $W$ a distancias superiores a $T/4$, y es medible en $\mathcal{D}_{H_1}$ de [L]. En el evento exterior de separación y regularidad terminal de [L, (M2)] el precio por fila con supervivencia en los dos lados es por tanto $C\ell^{-1}\Lambda^C m^{-1/3+p}$, sin condicionar la desintegración al evento global. Al sumar las $O(m)$ filas se obtiene $Cq\Lambda^C m^{-1/3+p}$, $q=m/\ell$. La excepción al evento global, cuando se necesite para las otras partes de la estimación, se paga una sola vez por caja.

También se deduce de (MD) que la primera línea está a distancia $O(\sqrt T\,\Lambda^C)$ de su cuerda en cualquier ventana de longitud $O(T)$ del tubo. Si una aplicación posterior requiere aceptación uniforme de los muros, una brecha $m^{-p_1}s_m$ con $p_1<p$ en esa ventana basta, porque $\sqrt T=s_m m^{-p}$. Por ejemplo, $p=1/4$, $p_1=1/5$ permiten usar la sección 7, pues $T$ es menor que la ventana $w_m m^{-2p_1}$ allí admitida. En (DG) la cota (AC) ya incorpora la restricción del muro en cada fibra.

**La escala del primer blindaje basta para la continuación.**

Tomemos $H_1=\ell^{1+\beta_1}$, con $0<\beta_1<2(1+\alpha)/3$, y $T=4H_1$, de modo que $L=H_1/4$. En (DG) esto corresponde, hasta un factor fijo, a $p=1/3-\beta_1/[2(1+\alpha)]$. Elijamos $d<p$ con margen. Con excepción de probabilidad $C\Lambda^C\ell^{-\beta_1/2}$ por fila determinista, se obtiene simultáneamente en los dos lados

$$
W(v)>4AD\Lambda\qquad (H_1\le v\le b_*). \tag{DG1}
$$

Aquí $b_*$ es el horizonte físico del lado y $A$ puede ser cualquier constante fija suficientemente grande. La constante aditiva de (DG) cubre las convenciones en los tiempos de salto.

Recordemos el evento físico de servicio de [L, (P4)]: en cada lado $P(v,u]\ge (1+3c_0/D)(u-v)-AD\Lambda$ para $H_1\le v\le u\le b_*$. La prueba por el perfil estacionario de tasa $1+1/(4D)$ y una unión sobre inicios físicos tiene error $O_A(m^{-A'})$ para $A'$ prescrito al aumentar $A$; se usa el tubo de localización para mantener $b_*\le 2r'\ell$ y $r'\ge m^{1-d}$. Más explícitamente, en el único extremo $y=2r'\ell$ se inclina la tasa característica hacia abajo por $C\Lambda {r'}^{-1/3}/\sqrt{2\ell}$. La tasa resultante supera $1+1/(3D)$ y la cota de salida de N5 garantiza un origen no positivo en $y$, con excepción $O(e^{-c\Lambda^3})$. Por monotonía de la salida y la desigualdad cuadrangular, domina inferiormente todos los incrementos en $[0,y]$. Esta cobertura se aplica al prefijo hasta $z_*$ y al sufijo reflejado hasta $t-z_*$. En los datos exteriores sólo se retiene la desigualdad física sobre $P$. El reloj independiente de la fila insertada verifica, para los mismos tiempos, $N(v,u]\le (1+c_0/D)(u-v)+AD\Lambda$ con la misma precisión por la martingala exponencial de Poisson. Puede imponerse este último evento para todos los inicios físicos de la caja o sobre los relojes posteriores a $H_1$ después de fijar los datos anteriores.

En supervivencia hasta $H_1$, la identidad física [L, (P7)] expresa $J(u)$ como el mínimo entre $J(H_1)+P(H_1,u]-N(H_1,u]$ y $\inf_{H_1\le v\le u}(W(v)+P(v,u]-N(v,u])$. Por (DG1), el segundo término es al menos $2AD\Lambda$. Para $u\ge2H_1$ el primero es al menos $2c_0H_1/D-2AD\Lambda$. Ambos exceden $b=O(q)$ si $q=o(D\Lambda)$, como sucede para los exponentes pequeños de selección. Por (M2) y la suma sobre filas, la pérdida de probabilidad por este tramo de retornos, además de la excepción global de los datos terminales, es

$$
O(q\Lambda^C\ell^{-\beta_1/2})+O_A(m^{-A'}). \tag{DG2}
$$

El fallo de (DG1) es exterior en $\mathcal{D}_{H_1}$: utiliza la diferencia respecto del valor del perfil en el propio corte y los valores a partir de $H_1$ en cada lado. El precio de (M2) se aplica antes de descartar el evento global. Así la continuación a partir de $2H_1$ sólo utiliza el servicio global y (DG1); el intervalo anterior al primer blindaje requiere su correspondiente estimación de retornos.

**Alcance de Q1–Q3 de [N2].**

En el Lema 0.1 de [N2] el traslado de $j$ saltos conserva la barrera. El cociente de las masas multinomiales para tres intervalos de proporciones $1/4,1/2,1/4$ da el producto que allí figura. El núcleo de traslado se toma restringido a $N_3\ge j$ y da una subprobabilidad antes del cambio de medida. Los sucesos con mínimos, o con diferencias de máximos, en bandas disjuntas sí pueden sumarse. El aspecto que exige precisión al variar las escalas es la estimación incondicional de regularidad (R1).

En efecto, sea $n=r-1$, $a_0=n\ell$, $b_0=a_0+2\delta_1 w_m$. Si se centra la tasa baja de [N2] en $a_0$, el origen característico evaluado en $b_0$ es

$$
b_0-\frac{n}{(\rho_- -1)^2}
 =\left(2\delta_1-2(n/m)\lambda_0
       +O((n/m)\lambda_0^2m^{-1/3})\right)w_m .
$$

Puede quedar a la derecha de cero para $\lambda_0=2$. Centrar cada tasa en su propio extremo, como en (MD), repara el signo. Para $a_0\asymp n\ell$, una ventana de longitud $L=2\delta_1w_m$ y $n\gg\lambda_0^3$, la diferencia de medias de las dos cuentas de borde en unidades $\sqrt L$ queda entonces acotada por

$$
C\left[\lambda_0\sqrt{\delta_1}\,(m/n)^{1/3}
          +\delta_1^{3/2}\,m/n\right].
$$

Para $n/m$ separado de cero y $m,\ell$ en el rango polinómico, este cálculo y Chernoff justifican el uso de las imágenes del Lema 0.1 en Q1 y la parte local de Q2, eligiendo las constantes en función de $\inf n/m$. Se requiere además que el parámetro de regularidad sea admisible en el propio Lema 0.1. En el régimen $n/m\ge m^{-d}$ la dependencia explícita anterior importa. Para la localización de máximos móviles se necesita una cota simultánea en el perfil: el Lema 14.13 de [M] es una estimación puntual. El enunciado Q3 de [N2] no indica la tasa de su error. La comparación estacionaria en intervalos de (MD), la repulsión de la sección 7 y (DG1) proporcionan cotas explícitas en las escalas usadas aquí.

<a id="sec-10"></a>

## 10. Retornos cuantitativos bajo la desintegración de Palm

Escribimos $D=\sqrt\ell$, $q=m/\ell$, $\Lambda=\log(2+m^2\ell)$, $T=\ell^\tau$, $H_1=\ell^{1+\beta}$, $H_0=2H_1$, con $0<\tau<1$, $\beta>0$. Los enteros se redondean cuando corresponde. Sea $b\ge1$ el nivel de pérdida, y $v=c_0\ell$ con $c_0>0$ fijo. Para una fila borrada empleamos las variables de [L, sección del costo]: $I,J$ son el estado de la cadena muerta en $\zeta$, $W=I+J=P-Q$ en la supervivencia $S_s=\{\zeta>s\}$, $F(i,j)=i+j+1$, $h_2(w)=w+1$, $h(i,j)=(j+1)(j+2i+2)$. Los signos $+$ y $-$ designan las dos semiventanas.

**Insumos exteriores y conclusión.**

Para el horizonte de observación $s$, usemos una desintegración de duración $B\ge 2s\Lambda^4$, con $B=O(s\Lambda^6)$; para concretar se puede tomar $B=4s\Lambda^6$. En los datos exteriores $\mathcal{D}_B$ de la fila borrada se exige en ambos lados

$$
\begin{gathered}
 \mathbb{P}(\text{aceptar paredes}\mid\text{puente ordenado})\ge\tfrac12,\\
 1+c/D\le n'/B\le n/B\le1+C/D,\qquad n-n'\le C\Lambda\sqrt B .
\end{gathered}\tag{RT1}
$$

Las constantes son fijas. Las dos últimas condiciones se comprueban en los conteos de los extremos; la última también se deduce de una cota $C\sqrt{B\Lambda}$ para la desviación de cada perfil respecto de su propia cuerda a ambos lados del cruce maximizador. Para ello se suman $F_*(z)-F_*(z-B)$ y $F_*(z)-F_*(z+B)$, donde $F_*$ es la suma de los dos perfiles y $z$ su maximizador. Las pendientes de las cuerdas se cancelan en esta segunda diferencia, y ambos sumandos son no negativos. Se deben usar cuerdas en una misma ventana que incluya los tres puntos. Para los retornos anteriores a $H_0$ sólo se usa (RT1) con $s=H_0$.

Sea $G$ un suceso global que en cada salto contado garantiza estos requisitos exteriores, para los horizontes especificados. Si $N_{[T,H_0]}$ cuenta los saltos en los que un lado vive hasta $H_0$ y visita $[0,b]$ entre $T$ y $H_0$, con el otro lado vivo hasta $H_0$, entonces, para dimensiones polinómicas en $\ell$ y cada $A_0$ fijo, vale

$$
\mathbb{E}[\mathbf{1}_G N_{[T,H_0]}]\le
 Cq\left[
 \min\{1,(b+1)/\sqrt T\}+
 \sqrt{\frac{\ell}{H_0}}+\frac{b+1}{D}\right]
 +O_{A_0}(\ell^{-A_0}).
 \tag{RT2}
$$

Las cotas se aplican a cualquier subconjunto de las filas descritas. Para contar los saltos de la canónica basta mayorar su selector por las dos supervivencias. El precio de $G^c$ se añade una vez por caja.

**La visita temprana.**

Para un retorno en $[T,v]$ observamos físicamente hasta $2v$, pues el salto implica supervivencia también en $[v,2v]$. El Lema 7.1 de [M] y la aceptación en (RT1) dominan el puente por $CF(I_{2v},J_{2v})$ sobre $S_{2v}$ respecto de tres relojes independientes de tasas $(a,1,a')=(n/B,1,n'/B)$, salvo masa $O(B^2e^{-cB})$. Usamos la Proposición 4 de *Retornos tardíos y costos de inserción* (10 de noviembre), con exponente de costo cero, duración $2v$ y nivel $b+1$. La hipótesis $\sqrt{2v}(|a-1|+|a'-1|)\le C$ se cumple por (RT1). Da exactamente

$$
\mathbb{E}_o^{(a,1,a')}[F(I_{2v},J_{2v});S_{2v},
                     \inf_{T\le s\le v}J_s\le b]
 \le C D^{-1}\min\{1,(b+1)/\sqrt T\}.
$$

En esa estimación se detiene el paseo en su primera visita $\tau$ a la banda después de $T$. En $\{\tau\le v\}$ quedan al menos $v$ unidades de tiempo; el núcleo uniforme desde cualquier estado (Prop. 1 de la misma nota) aporta $Ch(I_\tau,J_\tau)/\sqrt v$. En la banda $h(I_\tau,J_\tau)\le2(b+1)F(I_\tau,J_\tau)$; la estimación de parada del Lema 2 y el núcleo entre el origen y el tiempo $T$ aportan $C/\sqrt T$. La cota sin el factor de retorno se toma del mismo núcleo. El lado opuesto cuesta $C/D$ por ese núcleo con estado inicial $o$. La estimación [N3, Teo. 0.1, paso 1] con la supervivencia detenida en $v$ da una potencia menor que $2/3$ del cociente $(b+1)/\sqrt T$. El margen de supervivencia en $[v,2v]$ permite la primera potencia y se encuentra disponible en el selector físico.

**Visitas entre $v$ y $H_0$.**

Sea $s=H_0$, $\mu=(n+n')/(2B)$ y $e=1-1/\mu\asymp1/D$. Hasta $s$ las tasas $(n/B,n'/B)$ pueden cambiarse a $(\mu,\mu)$ con densidad mayorada por

$$
\exp\{(n-n')W_s/(2\mu B)\}
 \le \exp\{C\Lambda\sqrt{s/B}\,W_s/\sqrt s\}.
$$

Se usó $\log(1\pm d/\mu)\le\pm d/\mu$; las compensaciones de tiempo se cancelan exactamente. El parámetro del último exponencial es $O(\Lambda^{-1})$. El factor de orden de [M, Lema 7.1] es a lo sumo $C(W_s+1)$ salvo $P(s)>3n/4$; el evento excepcional tiene masa $O(B^2e^{-cB})$ bajo los puentes, por Chernoff y la probabilidad de orden inicial al menos $(n+1)^{-1}$. Se puede por tanto usar la ley $\mathbb{P}_o^{h_2}$ de las tasas comunes con el factor exponencial escrito, multiplicando por a lo sumo dos para imponer las paredes.

Bajo esa ley la estimación de muerte tardía de [L, sección del costo] da $\mathbb{P}^{h_2}_o(s<\zeta<\infty)\le C(s^{-1/2}+(es)^{-1})$. La masa de supervivencia infinita es $e$. Condicionalmente a ella se usa $\phi_\mu$ de [P, Teo. 15], para la cual la estimación de parada de [L] da $\mathbb{P}_o^{\phi_\mu}(\inf_{u\ge v}J_u\le b)\le C(b+1)/D$. Así, llamando $K=\{\inf_{v\le u\le s}J_u\le b\}$,

$$
\mathbb{P}_o^{h_2}(S_s,K)\le
 C e\{\sqrt{\ell/s}+(b+1)/D\},\qquad
 \mathbb{P}_o^{h_2}(S_s)\le C e .
$$

En $W_s\le C_{A_0}\sqrt{s\Lambda}$ la densidad anterior es a lo sumo $\exp(O_{A_0}(\Lambda^{-1/2}))$. Bajo $h_2$ el complemento cuesta $O_{A_0}(\ell^{-A_0})$, aumentando $C_{A_0}$: por reflexión, la masa de $W_s=d$ es $(d+1)(p_s(d)-p_s(d+2))$, con $p_s$ el núcleo libre simétrico de tasa $\mu$. Chernoff en el núcleo libre da la cola gaussiana hasta $d$ de orden $s$, y la de Poisson a continuación. Los factores polinómicos se absorben aumentando el umbral, pues $s,\ell,m$ son de órdenes polinómicos. Incluso al multiplicar por $\exp(O(W_s/(\Lambda\sqrt s)))$ se conserva cualquier potencia prescrita del error, bien por la misma suma, bien por Cauchy–Schwarz y el momento exponencial ordinario de $W_s/\sqrt s$ a parámetro fijo [L, sección de los servicios]. El costo físico del lado con visita es por tanto $Ce[\sqrt{\ell/s}+(b+1)/D]+O_{A_0}(\ell^{-A_0})$, y el otro lado cuesta $Ce$ con la misma excepción. Esta truncación, posible por la dilatación del horizonte, evita usar la estimación de [L] para un parámetro exponencial creciente. Las semiventanas son independientes dados los exteriores antes de introducir $G$. Se suman las $m$ filas aumentando el exponente inicial para absorber este factor en el error final. Queda probada (RT2).

**La continuación y sus datos exteriores.**

Sea $L\gg H_0$ un horizonte para la repulsión macroscópica: se requiere $W(u)\ge 4AD\Lambda+b+2$ desde $L$ hasta el extremo de cada lado. Supongamos que $G$ implica (RT1) tanto para $s=H_0$ como para $s=2t$ con $t=2^jH_1\le L$; si $2t$ sobrepasa el extremo físico, se necesita únicamente hasta $L$. En esta aplicación se exige que cada puente completo disponible tenga horizonte $B\ge2s\Lambda^4$; bajo el recorte interior $r_*\ge vm$ basta $L\Lambda^6=o(vm\ell)$. Se presupone también la consecuencia exterior de (M2) en $H_1$ (aceptación y pendientes en $H_1$), garantizada en $G$. Para el fallo $K_t=\{\inf_{t\le u\le 2t} W(u)\le 4AD\Lambda+b+2\}$ en un lado, la parada del paseo $h_2$ con la superarmónica $1/(W+1)$ da $\mathbb{P}_o^{h_2}(K_t)\le C(D\Lambda+b+1)/\sqrt t$. Su prueba usa $\mathbb{E}_o^{h_2}[1/(W_t+1)]\le C/\sqrt t$ por reflexión. El momento exponencial *sin* supervivencia de $W_{2t}/\sqrt{2t}$ bajo $h_2$ es acotado a cada parámetro fijo, también por reflexión. Por el corte en $W_{2t}$ y el cambio de tasas anteriores,

$$
\mathbb{P}(K_t,\ \text{datos (RT1) en }B)
 \le C(D\Lambda+b+1)/\sqrt t+O_{A_0}(\ell^{-A_0}).
$$

Este cálculo se hace en la ley ordinaria de la fila borrada. El suceso de la izquierda sólo involucra los perfiles desde tiempo $H_1$ en adelante y los exteriores de $B$; pertenece a $\mathcal{D}_{H_1}$. Ahora se aplica (M2) con los datos buenos en $H_1$ y las dos supervivencias, que están implicados por el salto en $G$. No se condiciona al suceso $G$ en ninguna de las dos desintegraciones. Tras sumar la serie diádica y las filas, la esperanza del número de saltos afectados sobre $G$ es a lo sumo

$$
C q(D\Lambda+b+1)/\sqrt{H_1}
 +O(\ell^{-A_0})
 \tag{RT3}
$$

para cualquier $A_0$ fijo, si las dimensiones crecen polinómicamente.

Para aplicar la identidad de reflexión (P7) de [L] se requieren además los servicios del perfil $P$ con deriva al menos $1+3c'/D$ y error $AD\Lambda$ en cada intervalo físico después de $H_1$. Valen con la comparación estacionaria inferior usada para (P4) en [L] y la versión uniforme de (P2) desde todos los orígenes físicos, dentro de la región de localización. El reloj independiente $N$ satisface la análoga cota superior con deriva $1+c'/D$ y error $AD\Lambda$, con fallo menor que cualquier potencia si $A$ es grande. Para este último paso se conserva sólo el selector por las dos supervivencias hasta $H_1$, sus datos buenos y los datos exteriores del servicio. El Poisson posterior a $H_1$ es entonces independiente. Para $u\ge H_0$ la contribución en (P7) originada en $H_1$ supera $b$ si $H_1/D\gg D\Lambda+b$; las originadas en $w\in[H_1,u]$ superan $b$ porque $W(w)> 2AD\Lambda+b$ por (RT3) y la repulsión desde $L$. Si la repulsión macroscópica se ha demostrado directamente desde $H_1$, basta aplicarla en toda la segunda rama de (P7) y se omite (RT3). Con ello (RT2)–(RT3) controlan todos los retornos en $G$ y en esos datos macroscópicos. Si la repulsión desde $L$ se conoce sólo en el rectángulo sin una fila con fallo ordinario $p_{\mathrm{mac}}$, se suma $O(qp_{\mathrm{mac}})$ siempre que el fallo esté formulado en $\mathcal{D}_{H_1}$. Una cota global en las filas efectivamente omitidas se paga una sola vez.

**Pérdida de puntajes en la caja.**

En el cobro de [L, (D1)] basta conservar los saltos individuales sin retorno. Una cadena con déficit $\le b$ entre los extremos globales de ese enlace queda anclada en cada salto conservado y se cobra su puntaje como en [L]. Los saltos restantes cuestan a lo sumo $B_{\mathrm{loc}}$ cada uno en la suma de los puntajes, con $B_{\mathrm{loc}}=O(\Lambda)$. Es irrelevante si la cadena utiliza la misma fila descartada varias veces: no se le cobra ningún arco allí y el puntaje descartado aparece una sola vez en la suma. Sea $N_{\mathrm{ret}}$ el número de saltos descartados por algún retorno. La probabilidad de que el descuento exceda $u q$ dentro de $G$ está acotada por $B_{\mathrm{loc}}\mathbb{E}[N_{\mathrm{ret}}\mathbf{1}_G]/(uq)$. Por tanto, con $b\asymp q=\ell^\alpha$, $T=\ell^\tau$, $\alpha<\min(1/2,\tau/2)$, y cualquier

$$
c_{\mathrm{ret}}<\min\{\tau/2-\alpha,\;\beta/2,\;1/2-\alpha\},
$$

la contribución de (RT2)–(RT3) a la probabilidad de fallo de una caja es $O(u^{-1}\ell^{-c_{\mathrm{ret}}})$, absorbiendo los logaritmos en el margen. Si la repulsión exterior por fila tiene probabilidad de fallo $p_{\mathrm{mac}}$ bajo la ley ordinaria, con su suceso en $\mathcal{D}_{H_1}$, aporta $O(B_{\mathrm{loc}}p_{\mathrm{mac}}/u)$ por (M2). Se añade una sola vez $\mathbb{P}(G^c)$ y análogamente para los demás datos formulados globalmente. La cota de primer momento es más favorable que exigir que no haya retorno en ninguna de las filas; en particular no se multiplica por $q$ en la cota de probabilidad para una caja.

<a id="sec-11"></a>

## 11. Datos terminales en las escalas de la caja determinista

Sea $m\asymp\ell^{11/10}$, $D=\sqrt\ell$, $\Lambda=\log(2+m^2\ell)$ y $s_m=Dm^{1/3}$. Fijamos

$$
\begin{gathered}
 v=m^{-1/100},\quad g_*=m^{-1/8}s_m,\quad h_0=\lfloor m^{1-3(7/60)}\rfloor,\\
 H_1=\ell^{6/5},\quad H_0=2H_1,\quad
 B_{\mathrm{out}}=4H_0\Lambda^6,\quad U=\ell^{121/100}.
\end{gathered}
$$

Con probabilidad $1-O(m^{-11/100})$, en toda fila interior $r\in[vm,(1-v)m]$ omitida por una cadena máxima y en el último cruce $z$ del ambiente privado de esa fila se cumplen, en cada lado y simultáneamente para $H_1\le B\le U$, los requisitos

<a id="eq-6"></a>

$$
\begin{gathered}
 1+c/D\ \le\ n'/B\ \le\ n/B\ \le\ 1+C/D,\qquad
 0\le n-n'\le C\sqrt{B\Lambda},\\
 \mathbb{P}(V_B\mid\text{puente ordenado y datos exteriores})
 \ge 1/2 .\end{gathered} \tag{6}
$$

Aquí $n,n'$ son los totales de las dos interfaces con las convenciones de [M, Def. 8.1] y $V_B$ es la aceptación de las paredes. El horizonte $B_{\mathrm{out}}$ pertenece al intervalo indicado para $\ell$ grande. La misma demostración da (6) en el rectángulo privado de una fila *determinista*, con la misma probabilidad y constantes uniformes en ella.

**Paredes en el ambiente físico.**

Aplicamos la variante de horizonte $C\ell^{1+\beta}$ de la sección 7, con $\beta=21/100$, $p_{\mathrm{w}}=1/8$, $p_0=7/60$ y $d=1/100$. Se verifican

$$
\begin{gathered}
 e(2U)=O(\ell^{71/100}\Lambda) = o(g_*),\qquad
 g_*\asymp\ell^{35/48}=o(s_{h_0}),\\
 s_{h_0}\asymp\ell^{443/600},\qquad
 11/100<7/60-(1/100)/3=17/150.
\end{gathered}
$$

Por la cota de dos brazos con exponente (5), las brechas entre primera y segunda línea en las dos fronteras de cada cruce óptimo superan $g_*$ en su vecindad de radio $2U$, salvo $O(m^{-11/100})$. El recorte se puede ampliar por una fila o sustituir $vm$ por $vm/2$; sólo cambia en $O(1)$ el número de escalas de la prueba. Si la fila $r$ está omitida por algún máximo, retirarla conserva el valor global. Toda pareja de máximos privados que realiza el cruce $z$ produce, por concatenación, un máximo de la caja original que atraviesa ambas fronteras adyacentes a $r$ en $z$. La primera línea y la pared del prefijo en la frontera anterior son las privadas de ese prefijo, y lo mismo vale para el sufijo en la frontera posterior. La convención de marca de cruce cuesta a lo sumo una unidad. Así se puede pagar una sola excepción global para todos los saltos omitidos; no se unen las probabilidades de los rectángulos con filas suprimidas.

**Totales en ventanas de centro móvil.**

La localización por las dos celdas de [U, (S1)], probada en la sección 7, encierra todos los cruces en $|z-r\ell|\le C_A\Lambda w_m$ salvo $O_A(m^{-A})$, $w_m=\ell m^{2/3}$. Las ventanas de radio $2U$ caben en el mismo corredor ampliado, puesto que $U=o(w_m)$, y caben también en el dominio físico por $w_m\Lambda=o(vm\ell)$. Se absorbe el traslado de $O(\ell)$ por una fila. En el ambiente con una fila especificada borrada se usa la pendiente $t/(m-1)$, que altera la pendiente tangente en $O((mD)^{-1})$.

Para cada perfil de $j\ge vm/2$ filas en su corredor, [N, N5, paso 1] lo compara en incrementos con las salidas estacionarias de tasas $1+(1\pm a_m)/D$, con $a_m=K_A\Lambda m^{-1/3+1/100}$. Se usa la salida de tasa alta al extremo inicial y la de tasa baja al extremo final; el fallo es $O(\exp(-c j a_m^3))$ por perfil. Como en (MD) de la sección 9, por Burke y Chernoff, en todos los intervalos del corredor, de longitud $l\le 4U$,

$$
\big|\Delta X-(1+1/D)l\big|
 \le C_A\big(\sqrt{l\Lambda}+\Lambda+(a_m/D)l\big). \tag{TT}
$$

En el sufijo se lee el tiempo hacia atrás. Se redondean hacia dentro y fuera los extremos físicos antes de aplicar la unión sobre un número polinómico de intervalos y filas; al incluir valores laterales en marcas se añade $O(1)$. Se usa un suceso de incrementos del propio perfil. No se condiciona en el cruce al aplicar Chernoff. En $H_1\le B\le U$,

$$
\begin{gathered}
 (a_m/D)\sqrt B\le C_A\Lambda
   \ell^{-1/2+(121/100)/2+(11/10)(-1/3+1/100)}
   =O_A(\Lambda\ell^{-94/375}),\\
 {D\sqrt{\Lambda}}/{\sqrt B}=O(\sqrt{\Lambda}\ell^{-1/10}).
\end{gathered}
$$

En particular, ambos totales son $(1+1/D)B+O_A(\sqrt{B\Lambda})$, y el error es $o(B/D)$. Esto da, por ejemplo, $c=1/2$ y $C=2$ para $\ell$ grande, y $|n-n'|\le C_A\sqrt{B\Lambda}$. El signo $n\ge n'$ es el de la selección del último maximizador [M, Lema 4.2]; se emplea la misma convención de marca al definir los dos conteos. Esta prueba controla cada lado por separado.

**Aceptación y uso en las dos desintegraciones.**

En cualquier semiventana de longitud $B$ sobre el mismo suceso, (TT) para todos sus subintervalos da desviación de cada primera línea respecto a su propia cuerda $\le C_A(\sqrt{B\Lambda}+\Lambda)$, por sustracción de la tangente afín. Es $o(g_*)$ uniformemente, porque $g_*^2/U\asymp\ell^{35/24-121/100}$ crece como potencia. En la representación de las dos interfaces reconstruidas desde el cruce, cada cuerda queda por ende a distancia $g_*/2$ de su pared en el sentido requerido por $V_B$. Esta última condición depende sólo de la pared y de los extremos de la cuerda. En particular es exterior para la desintegración; no hace falta que el suceso de cercanía de la primera línea a su cuerda sea exterior.

Dados los extremos, dos puentes de Poisson independientes son muestras uniformes ordenadas. Por la desigualdad de desviación uniforme del puente empírico, la probabilidad de exceder $g_*/4$ respecto de alguna cuerda es $\le 4\exp(-c g_*^2/B)$, ya que $n,n'\le 2B$. Condicionar al orden cuesta a lo sumo $(n+1)/(n-n'+1)\le n+1$ por el escrutinio de [M, Lema 7.1]; la convención al desplazar una marca cambia sólo las constantes. Así el rechazo bajo el puente ordenado es $O(B\exp(-c g_*^2/B))=o(1)$, lo que prueba (6).

Sea $E_{r,B}$ el evento de datos exteriores que verifica el orden y las dos cotas de totales de (6), además del margen de cuerdas $g_*/2$. Para un salto seleccionado, el suceso global bueno implica $E_{r,B}$; al acotar el conteo se conserva $E_{r,B}$ y las dos supervivencias y entonces se desintegra en $\mathcal{D}_B$, sin condicionar los puentes al suceso global. Los dos lados tienen su ley producto en [M, Prop. 8.2]. Para la aplicación de (M2) en $H_1$ se hace lo mismo con $E_{r,H_1}$. Cada lado cuesta $O(D^{-1})$: se observa la supervivencia sólo hasta $c_0\ell$, se aplica [M, Lema 7.1] con totales de (6) y el núcleo de costo cero de [C], pues $\sqrt{c_0\ell}\,|n/H_1-1|+\sqrt{c_0\ell}\,|n'/H_1-1|=O(1)$. Un evento ulterior medible en $\mathcal{D}_{H_1}$ puede entonces pagarse con el factor $O(\ell^{-1})$ por fila. El control global para los saltos y este control marginal para un ambiente privado se usan en esos respectivos pasos.

Para (RT2) se toma $B=B_{\mathrm{out}}$. Si se aplica (RT3) a $t_j=2^jH_1$, con horizonte de observación $2t_j$, el requisito $4(2t_j)\Lambda^6\le U$ obliga a detener la malla en $t_j\le U/(8\Lambda^6)$. La repulsión de dos casi máximos (DG) se puede aplicar directamente desde $H_1$ tomando su malla de ancho $H_1/16$ y umbral $4AD\Lambda+b+2$, con $b=O(\ell^{1/10})$. El argumento (MD)–(AC) en ese ancho da fallo por fila $O(\Lambda^C D/\sqrt{H_1})=O(\Lambda^C\ell^{-1/10})$ y es exterior en $\mathcal{D}_{H_1}$ cuando se formula en términos de $W(u)$ para $u\ge H_1$. Ésta cubre el tramo posterior con (M2) sin requerir un puente de duración mayor que $U$.

<a id="sec-12"></a>

## 12. Conteo y blindajes para el recorte móvil

Sea $m\asymp\ell^{1+\alpha}$, $t=m\ell$, $D=\sqrt\ell$, $q=m/\ell$, $p=(1+D)^{-2}$ y $J=[v,1-v]$. Aquí $v\asymp u$, $\ell^{-\xi-\zeta}\le u\le u_*$ con $u_*$ fijo pequeño. $C_J$ cuenta los saltos de dos filas de la canónica con fila omitida en $mJ$, en sus ventanas características. $C_J^{\mathrm{mal}}$ cuenta los que fallan los blindajes o los totales para la ventana física $H$. En estas definiciones no interviene la longitud de la fibra espacial que se usa para estimar los conteos. En particular podemos elegirla de modo distinto para los dos observables.

**Estimación del conteo.**

Con $n=\lfloor\ell^{1/30}\rfloor$, para $\xi+\zeta<1/60$, valen

$$
\mathbb{P}\{|C_J-(1-2v)q|>C u q\}
  \le C\Lambda^C\big[q^{-1}u^{-2}+n^7m^{-1/3}u^{-1}\big]
                  +O(\ell^{-10}), \tag{CC1}
$$

$$
\mathbb{E} C_J^{\mathrm{mal}}/q
  \le C\Lambda^C(H/D+m^{-1/3})+O(\ell^{-10}) . \tag{CC2}
$$

Las constantes son uniformes en el recorte; el exponente 10 se puede reducir para las cotas de error de [M] que tienen potencia fija.

Para (CC1), basta estimar el conteo en las ventanas temporales $[2vt,(1-2v)t]$ y $[vt/2,(1-v/2)t]$, que encierran inferior y superiormente al conteo buscado fuera de un evento despreciable por localización de [2]. Las diferencias deterministas en las fracciones son $O(v)$. La localización usada aquí es la de [2] para todos los cortes que pueden ser óptimos a una unidad. En particular, para todos los cortes relevantes, $r_*=\min(h,m-h+1)\ge c vm$ y $|s-h\ell|\le C\ell m^{1/6}\sqrt{r_*}\Lambda^C$. Su anchura es $o(vt)$ bajo las potencias indicadas. Se puede empezar la localización grosera fuera del interior por la comparación de formas centradas a escala $\sqrt t$ de [2]: una discrepancia de $v m$ filas entre $h$ y $s/\ell$ pierde al menos $cDm v^2$, que domina $(D\sqrt m +m)\Lambda^C$ para las elecciones $v$ precedentes y $\alpha=1/10$. Para $h,s/\ell$ interiores se aplica la localización fina en $\mathcal{W}_h$.

Sobre las fibras buenas de [U, sec. 1] la probabilidad condicional de las dos partes iniciales nulas de ambas composiciones es $S=p^2(1+O(\varepsilon_n))$, donde en nuestro rango $\varepsilon_n\le C\Lambda^C/\sqrt n$. En efecto, para los extremos $X,Y$ de las composiciones sirve $X,Y=nD(1+O(\Lambda^C/\sqrt n))$: las pendientes características $\sqrt{s/h}$ y $\sqrt{(t-s)/(m-h)}$ difieren relativamente de $D$ en $O(m^{-1/3}v^{-1/2}\Lambda^C+n/(vm))$ en la ventana. Para precisar la comparación estacionaria de [2], se pueden tomar tasas de entrada $1+(1\pm K/\sqrt n)/D$. Su punto característico de entrada para $h$ o $h+n$ filas es $z_0=s-h'/(\rho-1)^2$, con el signo correspondiente, de módulo $\asymp r\ell/\sqrt n$, con $r=h'$ en el prefijo. La forma estacionaria en una entrada $z$ es $s+(\rho-1)z+2\sqrt{r(s-z)}$. Entre $z_0$ y el mejor punto del semieje de signo contrario hay margen $\ge c rD/n$. Este margen domina $C(D\sqrt r+r)\Lambda^C$ pues $r\ge c vm$ y $n=\ell^{1/30}$. En $|z|\le C r\ell$ la comparación uniforme de forma [M, Lema 13.3] y la cota Poisson de la entrada dan ese último error. Para $z<-C r\ell$ la pérdida es $\ge c |z|/D$, que domina $C(\sqrt{|z|}+r)\Lambda^C$ y permite sumar las coronas diádicas mediante las colas del mismo lema (o [M, Prop. 6.2], en su prueba, para el horizonte negativo). Sólo las entradas $z\le s$ intervienen. Las entradas estacionarias tienen así el signo deseado salvo un error menor que la potencia usada aquí. La desigualdad cuadrangular entre las fuentes sitúa el incremento de $n$ filas entre los correspondientes incrementos estacionarios. Para la cota superior se usa la entrada negativa del máximo estacionario a nivel $h$, y para la inferior la entrada positiva del máximo estacionario a nivel $h+n$. Cada incremento estacionario es una suma de $n$ geométricas independientes de media $1/(\rho-1)$ por Burke [M, sec. 5]. Chernoff y reflexión para el sufijo prueban la cota de $X,Y$. Los cocientes de composiciones en [U] dan entonces la cota de $S$, incluido el error $O(1/n)$ por el orden. Estos argumentos se pueden integrar en $s$ para las medidas de flujo; las potencias de las excepciones dominan el número de filas y la longitud del intervalo.

Las fibras con tubos irregulares tienen masa de pivotes a lo sumo $C\Lambda^C\ell m^{2/3}n^2$. En efecto, [2, (6)] da $C n^2\Lambda^C/r_*$ al integrar los niveles de fallo en un corte, y $\sum_h|\mathcal{W}_h|/r_*\le C\Lambda^C\ell m^{2/3}$. Vale el requisito $n\ll r_*^{1/6}$ en todo el recorte. En el caso de brecha futura $g\ge D$, la probabilidad de selección en estas fibras es $\le Cn^5 p^2$ por [U]; queda una masa de saltos $\le C\Lambda^C q n^7 m^{-1/3}$. Con $g<D$, la cota de repulsión de [M, Prop. 5.8] lleva $m-h+1$ en su denominador. Reteniendo los dos ceros iniciales del pasado como en [U], la probabilidad conjunta es $\le Cn^2p/(r_* D^2)$ en el corte determinista. La misma suma da una masa $O(\Lambda^Cq n^2m^{-1/3})$. La contribución de pivotes de tubos malos con peso $p^2$ es menor que la cota con $n^7$. Todas estas cotas son de primera media y se paga $u^{-1}$ por Markov.

En la parte regular, el paso del compensador al conteo y el transporte de las aristas de [U] dan errores con norma $L^2$ de orden $\sqrt q$. Para la proyección centrada se usa la fibra inicial de tamaño fijo $j=50$ dentro de la grande, como en [U, sec. 2]. El argumento de la ley beta-binomial y de las barreras de esa sección es uniforme con $n=\ell^{1/30}$: la probabilidad excesiva de los extremos cortos es $O(n\exp[-c\sqrt{n\Lambda}])$. La energía de la primera proyección es $O(q)$ y la segunda es $O(q n^3/D^2)=o(q)$. Las cotas se aplican a los tests temporales de ventanas deterministas por el mismo método de energía inversa. El sesgo $S/p^2-1$ en las fibras buenas puede cobrarse punto a punto entre $-C\varepsilon_n$ y $C\varepsilon_n$ veces el compensador positivo de todos los pivotes multiplicado por $p^2$, por proyección de esa desigualdad de medidas. No hace falta tratar ese sesgo por una desigualdad de primer momento.

El compensador de pivotes ordinarios en una ventana de duración $t'$ difiere de su conteo por $O_{L^2}(\sqrt t)$. El conteo de todos los hits de la canónica está entre $L(t,m)$ menos los dos máximos libres en los intervalos temporales complementarios, y el máximo libre en el propio intervalo; los hits con desplazamiento positivo suman a lo sumo $m$. Las cotas de forma o la cota superior de [M, sec. 5] y el Poisson de una fila para la cota inferior colocan este conteo entre $t'\pm C(Dm+m+\sqrt t)\Lambda^C$ salvo probabilidad despreciable. Por tanto, ponderando por $p^2$, el compensador es $q(t'/t)+O(q\ell^{-1/2}\Lambda^C)$ más un error de segundo momento $O(q)$; se usó $tp^2/q=1+O(D^{-1})$. En el evento en que el error de tamaño $\sqrt q$ es menor que $u q$ también se cobra el sesgo relativo de las fibras porque $\varepsilon_n=o(u)$. Al unir los errores de segundo momento por Chebyshev, los de primer momento por Markov y utilizar el encaje de ventanas, se obtiene (CC1).

**Las banderas físicas.**

Para (CC2) repetimos el cálculo de primer momento usando $n_{\mathrm{bl}}=\lceil C\Lambda^2\rceil$ en las composiciones. El observable $C_J^{\mathrm{mal}}$ sigue siendo el mismo. Los tubos malos cuestan ahora sólo $O(\Lambda^C q m^{-1/3})$, con las dos estimaciones anteriores para $g$. Sobre tubos buenos, el cociente de composiciones para una parte adicional $\le10H$ después de los dos ceros de cada lado da un costo relativo $O(n_{\mathrm{bl}}H/D)$ por [S, prueba de (A2')]. Se retienen los huecos en ambos lados y los totales de los relojes en $[s-H,s+H]$. La regularidad física de [M, Lema 9.2] y el control simultáneo de los relojes de Poisson pierden probabilidad de orden polinómico arbitrariamente pequeño en estas escalas; se aumenta la constante de la tolerancia. Los huecos $>10H$ y esa regularidad implican los blindajes del futuro y del pasado [L]. Para las anclas con margen $b\asymp q$, $q=o(H)$ permite absorber ese margen y conservar marcas externas con los mismos datos o por el control uniforme de las ventanas físicas de duración $T\gg\Lambda$. Ello prueba (CC2). Si se impone por conveniencia la fibra $n$ de (CC1) también aquí, la cota es $C\Lambda^C(nH/D+n^7m^{-1/3})$.

<a id="sec-13"></a>

## 13. Cobro con dos horizontes y un solo blindaje

En una caja determinista escribimos $P$ para el máximo libre, $\pi$ para su canónica y $K$ para el máximo con visita obligatoria a las filas de un intervalo central $J$. Sea $q=m/\ell$ y supongamos

$$
q\asymp\ell^{1/10},\qquad T_s=\lfloor\ell^{1/5}\rfloor,\qquad
 T_l=\lfloor\ell^{2/5}\rfloor,\qquad
 H=\lceil100\ell^{2/5}\rceil,\qquad H_1=\ell^{6/5}.
 \tag{CT1}
$$

Los centros de los saltos de dos filas en $J$ se puntúan con el observable $0\le f_s\le B_{\mathrm{loc}}=C_1\Lambda$ de [S, B1], calculado en las dos ventanas de longitud $T_s$ a cada lado del salto. Usamos $b=\lceil2(1+\kappa_\infty)q\rceil$ como presupuesto total. Para distintos enlaces se usa la pendiente efectiva y su propio $q$.

**Los saltos conservados.**

En un salto de $h$ a $h+2$ en el instante $s$ escribimos $r=h+1$. Trabajamos con los blindajes ordinarios de B1 en $[s-H,s+H]$. Conservamos sólo los centros que satisfacen simultáneamente

$$
\begin{aligned}
J^\pm(v)&>b &&(v\ge T_l\ \text{hasta el extremo de su lado}),\\
 J^\pm(v)&>B_{\mathrm{loc}} &&(T_s<v\le T_l).
\end{aligned}
$$

El cobro de [L, (D1)] se aplica con margen $b$ en las anclas de horizonte $T_l$. Detallamos las dos diferencias de escala.

En el lado del pasado el blindaje afirma $A_h(s-H)>A_{h-1}(s+H)$. La extensión de cualquier prefijo óptimo por las marcas de su última fila da

$$
\begin{aligned}
 A_h(s-2T_l)-A_{h-1}(s+2T_l)
 \ \ge\ &A_h(s-H)-A_{h-1}(s+H)\\
 &+N_h(s-H,s-2T_l]+N_{h-1}(s+2T_l,s+H].
\end{aligned}
$$

En el lado futuro se obtiene la desigualdad invertida en tiempo y en filas, para $C_{h+2}(s+2T_l)-C_{h+3}(s-2T_l)$. Por Chernoff y una unión sobre filas e intervalos con extremos enteros, simultáneamente todo intervalo físico de longitud $H-2T_l$ contiene al menos $(H-2T_l)/3$ marcas en cada fila, y todo intervalo de longitud $T_l$ contiene al menos una. Las cajas tienen dimensiones polinómicas y las excepciones cuestan $O_A(\ell^{-A})$ para cada $A$ fijo. Los intervalos móviles contienen subintervalos de extremos enteros con pérdida de longitud a lo sumo dos. Como $H-2T_l\gg b$, quedan probados los dos blindajes con margen $b$ de [L, (D5)] a distancia $2T_l$ y la existencia de las marcas de flanco en $(s-2T_l,s-T_l)$ y $(s+T_l,s+2T_l)$. Sólo se usan para saltos localizados en el interior temporal. En los mismos blindajes de B1, los tres relojes físicos de $f_s$ representan los perfiles usados en el costo dentro de $T_s$.

**La desigualdad por centro.**

Si $P-K>b$ la cota inferior de interés ya se cumple; lo mismo ocurre si $K=-\infty$. Supongamos $P-K\le b$ y sea $\gamma$ un optimizador de $K$. La cadena usa la fila $r$. Si todas sus marcas en ella son anteriores a $s$, el déficit es al menos $J^-(u)$ para la primera, en $s-u$. Si todas son posteriores, es al menos $1+J^+(v)$ para la última, en $s+v$. Si hay marcas en ambos lados, el déficit es al menos $J^-(u)+1+J^+(v)$ para la primera y la última, respectivamente [L, prueba de (D1)]. En una omisión canónica $J^-,J^+$ son no negativas. La primera condición de retorno implica, en los tres casos, que todas las visitas de $\gamma$ a $r$ están en $[s-T_l,s+T_l]$.

El blindaje con margen obliga a $\gamma$ y a $\pi$ a haber recogido una marca de $h$ antes de $s-2T_l$ y a recoger una de $h+2$ después de $s+2T_l$. Por ejemplo, sin aquella primera marca en $h$ se puede reemplazar el prefijo de $\gamma$ por el libre que pesa $A_h(s-2T_l)$, conservando sus marcas posteriores de $h$ antes de llegar a $r$. La ganancia excedería $b$ en el problema libre. Por optimalidad, ambas cadenas recogen cada marca compatible de los intervalos de flanco. Al cortar por sus marcas comunes, todas las visitas a $r$ pertenecen al mismo arco, y los arcos asignados a distintos centros conservados son diferentes. Para dos centros $r,r+2$ los separa la marca común en la fila intermedia $r+1$. No se exige un distanciamiento entre centros en unidades de filas o tiempo.

Injertar un único arco de $\gamma$ en $\pi$ produce una cadena libre con déficit igual al déficit de ese arco. Las tres cotas anteriores se aplican a todas sus visitas a $r$. Cada marca testada a distancia $\le T_s$ aporta un término al menos $f_s$ por la definición del mínimo truncado, con el $+1$ en el lado futuro. Para una marca a distancia entre $T_s$ y $T_l$ el término supera $B_{\mathrm{loc}}\ge f_s$. En el caso cruzado basta un lado, ya que el otro término es no negativo. El factor $+1$ se asigna siempre al término futuro. Los arcos sin cobro tienen déficit no negativo por optimalidad libre. De aquí

<a id="eq-ct2"></a>

$$
P-K\ge\sum_{r\text{ conservado}}f_{s,r}
      \qquad\text{en }\{P-K\le b\}.
 \tag{CT2}
$$

En particular la tolerancia del puntaje no depende del número de veces que un tramo de $\gamma$ visite la misma fila.

**Costo de los descartes.**

Los fallos de los blindajes se pagan con (CC2) y la contribución $H/D=O(\ell^{-1/10})$, salvo logaritmos. Los fallos de la primera condición de retorno se pagan por (RT2) con $(T,b)=(T_l,b)$, la continuación (P7) y la repulsión de máximos con umbral $4AD\Lambda+b+2$. El factor temprano es $(b+1)/\sqrt{T_l}=O(\ell^{-1/10})$; en la franja intermedia $\sqrt{\ell/H_0}=O(\ell^{-1/10})$ y $(b+1)/D=O(\ell^{-2/5})$, con $H_0=2H_1$. Para los fallos de la segunda condición basta la estimación temprana de (RT2) con $(T,b)=(T_s,\lceil B_{\mathrm{loc}}\rceil)$, porque $T_l<c_0\ell$. El factor es $O(\Lambda\ell^{-1/10})$. La esperanza del número de centros afectados sobre los datos buenos es por tanto $O(q\Lambda^C\ell^{-1/10})$, más los errores exteriores especificados en la sección 10. Cada centro afectado quita a lo sumo $B_{\mathrm{loc}}$ en (CT2). Para descontar $u q$ se paga por Markov $O(u^{-1}\Lambda^C\ell^{-1/10})$ y los errores exteriores correspondientes. Así los dos requisitos de retorno admiten cualquier exponente fijo $c_0<1/10$ para la caja determinista. El uso del horizonte corto en B1 conserva los errores de su núcleo, de órdenes $\sqrt{T_s/H}$ y $T_s^{3/2}/H$, ambos $O(\ell^{-1/10})$ salvo logaritmos.

<a id="sec-14"></a>

## 14. Ley límite con el centrado corregido

Para $\kappa=\kappa_\infty$, en el acoplamiento gráfico del perfil plano se tiene

$$
\frac{\mathbb{E}|L(t,k)-h_F(t,k)-\kappa k/\ell|}{\sigma}\longrightarrow0,
 \qquad \ell=t/k,\quad \sigma=\sqrt\ell\,k^{1/3},
 \quad k=t^{a+o(1)},\quad \frac9{13}<a<\frac{1131}{1631} . \tag{TW1}
$$

Para todo perfil admisible $S\le G\le F$, incluso variable con $(t,k)$, resulta

$$
\frac{h_G(t,k)-[t+2\sqrt{tk}-\kappa k/\ell]}{\sigma}
                 \ \Longrightarrow\ {\mathrm{TW}}_{\mathrm{GUE}}. \tag{TW2}
$$

Escribimos $Q=k/\ell$, $g=t+2\sqrt{tk}$ y $Q/\sigma=\ell^{\xi+o(1)}$, con $\xi=(13a-9)/(6(1-a))$. El rango corresponde a $0<\xi<1/125$. Todas las estimaciones que siguen tienen margen antes de tomar el límite.

**La caja de extremos deterministas.**

En una caja de $m\asymp\ell^{11/10}$ filas y pendiente $\ell$ pongamos $q=m/\ell$, $u_0=\ell^{-\xi-\zeta}$, $u_0\le u\le u_*$, $u_*>0$ fijo pequeño. Recortamos una fracción $v\asymp u$ en los dos extremos, dejando $J=[v,1-v]$. Sea $D_J=P-K_J$ el déficit del mejor camino que recoge una marca de cada fila de $J$. La conclusión local es, para todo $c_0<1/10$ y $\zeta>0$ suficientemente pequeño,

$$
\mathbb{P}\{D_J<(\kappa-Cu)q\}\le C\Lambda^C\ell^{-c_0}u^{-2} .\tag{CA}
$$

Se permiten las constantes fijas de comparabilidad del aspecto y $J$, y $\Lambda=O(\log\ell)$. Especificamos los costos antes de que los extremos puedan elegirse mirando los relojes.

Tomamos los horizontes de (CT1) con $H_1=\ell^{6/5}$. La sección 11 prueba (RT1) con $p_{\mathrm{w}}=1/8$, $p_0=7/60$ y $d=1/100$ en una ventana exterior de radio $\ell^{121/100}$. El recorte satisface $r_*\ge c v m\ge m^{1-d}$ para $\xi+\zeta<(11/10)d$. El fallo global es $O(m^{-11/100})=O(\ell^{-121/1000})$. Para los retornos tardíos (AC) con $L=H_1/4$, aplicado en la fila borrada, da $O(\Lambda^C\ell^{-1/10})$ de fallo de la separación entre el máximo elegido y otro a distancia $\ge H_1$, al umbral $4AD\Lambda+b+2$ con $b=O(q)=o(D)$. En efecto $(D\Lambda+b+2)/\sqrt{H_1}=O(\Lambda\ell^{-1/10})$. El fallo para esa distancia se expresa en $\mathcal{D}_{H_1}$; (M2) lo cobra por fila al precio $C/\ell$. La continuación (P7) usa (P4) uniformemente en los orígenes físicos, y el Poisson independiente después de $H_1$. Así (RT2) y (CT2) con los dos horizontes dan una esperanza $O(q\Lambda^C\ell^{-1/10})$ del número de centros descartados por retornos sobre la caja buena. El fallo del evento bueno global se paga una sola vez en probabilidad. La distinción entre las dos formas de descarte evita un factor $m$.

Sea $C_J$ el conteo, $A_r$ el indicador de blindajes y totales físicos buenos en el salto $r$, $f_r$ su puntaje de horizonte $T_s$ y $\bar f$ la media del puntaje bajo las dos leyes de Palm límite independientes. Todos los puntajes crudos se truncan en $[0,B_{\mathrm{loc}}]$ aun sobre fibras no blindadas. Tomamos $B_{\mathrm{loc}}=C_1\Lambda$. Según [L,S], $\bar f\ge\kappa-O(\ell^{-1})$ aumentando $C_1$: el mínimo en tiempo truncado supera el infinito, la cola del costo límite es exponencial y la excepción de que falte la primera marca futura en $T_s$ es exponencial salvo un factor polinómico en $T_s$. Bajo la transformada $h$ esta última cota se verifica integrando su densidad polinómica en los conteos frente a los tres Poisson independientes. (CC1)–(CC2) dan

$$
\Pr\{|C_J-(1-2v)q|>C u q\}\le C\Lambda^C\ell^{-1/10}u^{-2},\quad
 \mathbb{E} C_J\le Cq,\qquad
 \mathbb{E}\sum_{r\in C_J}(1-A_r)\le Cq\Lambda^C\ell^{-1/10}.
$$

La cota de la media del conteo viene directamente de los flujos de [U] o de la descomposición usada en (CC1). En particular $u_0\gg\Lambda^C\ell^{-1/60}$, necesario para su sesgo.

Para precisar la concentración de la suma cruda, sea $X=\sum_{r\in C_J}(f_r-\bar f)$ y $y=uq$. El test $\tanh(X/y)$ de [L, sec. 6] satisface

$$
\mathbb{E}[(X/y)\tanh(X/y)]\le C\left[
 \frac{B_{\mathrm{loc}}^2\,\mathbb{E}C_J}{y^2}
 +\frac{B_{\mathrm{loc}}}y\left(\mathbb{E}\sum_{r\in C_J}(1-A_r)+ e\,\mathbb{E}C_J\right)\right] .\tag{CM}
$$

Aquí $e$ es la cota de variación total de la ley producto de la fibra terminal en el evento $A_r=1$. Por [S, (A1')], $e\le C\Lambda^C\ell^{-1/10}$ con $T_s\asymp\ell^{1/5}$ y $H\asymp\ell^{2/5}$. En cada fibra de Mecke seleccionada y buena, al retirar los centros de distancia en filas $\le2$ el test depende del exterior; su variación cuesta $5B_{\mathrm{loc}}/y$ por la constante de Lipschitz. La media del término centrado en esa fibra tiene módulo $\le B_{\mathrm{loc}}e$. En el complemento basta acotarlo por $B_{\mathrm{loc}}$. Estas son las tres contribuciones de (CM). Se usa la desintegración de [L] con los totales fijados y, si se precisan, los dos estados terminales de [S]. El conteo se restringe sólo por la fila y la ventana temporal de cada centro. El test recorre los puntajes crudos incluso cuando el otro centro no pasa su blindaje; no se necesita la mensurabilidad de ese otro blindaje. Como $z\tanh z\ge\tanh(1)$ en $|z|\ge1$, queda la cota $C\Lambda^C\ell^{-1/10}u^{-2}$ para $|X|>uq$. En (CT2) cada centro descartado cuesta a lo sumo $B_{\mathrm{loc}}$. Markov en el evento bueno y las estimaciones anteriores, incluida su probabilidad de fallo, prueban (CA). Si $P-K_J>b$, la misma conclusión inferior es inmediata.

**Las celdas y la elección de la rejilla.**

Para un enlace de pendiente de centros $\ell'$ comparable a $\ell$, sea $q'=m/\ell'$. Definimos $U$ como el máximo en ambas celdas de $[\kappa-(P-K_{\mathrm{int}})/q']_+$, donde $K_{\mathrm{int}}$ exige la visita de todas las filas interiores, con $U=0$ si no hay pares temporales admisibles. Así $0\le U\le\kappa$ y el observable es el mismo en todos los niveles $u$. La pérdida requerida para el enlace real queda acotada por $q'U$. Como las duraciones reales y las de los centros difieren en $O(w_m)$, en todos los vértices de la rejilla $m/\ell_{xy}$ difiere relativamente de $q'$ en $O(m^{-1/3})=o(u_0)$, uniformemente en los enlaces considerados. Se permite así una constante $C$ fija en el nivel $Cu$ de (CA). Una cadena que visita todas las filas interiores visita las del recorte $J$ utilizado a ese nivel.

Usamos (RG2), la localización de flancos (ER) y la cota de E2 para cualquier $1+\theta<3/2$, con $\theta>0$. Para $h\asymp vm$, un intervalo de prueba tiene amplitud $\delta w_h$ y hay $O(v^{-2/3}\delta^{-1})$ de ellos por lado. El flanco terminal necesita sólo radio $O(\Lambda^2)$ en sus unidades locales. Su cobertura cuesta un polinomio en $\Lambda$. Los dos factores de conteo en (RG2) y (CA) dan, con $v\asymp u$,

$$
\Pr(U>Cu)\le C\Lambda^C\big[u^{-2/3}\delta^\theta+
                 u^{-4/3}\delta^{-2}\ell^{-c_0}u^{-2}\big]+O_A(\ell^{-A}).
$$

Se toma $\delta=(\ell^{-c_0}u^{-8/3})^{1/(2+\theta)}$. Para $\xi<1/125$ se eligen, sucesivamente, $c_0<1/10$ y $\theta<1/2$ próximos a los extremos para obtener $\xi<2c_0\theta/[5(2+\theta)]$. Se fija $\zeta>0$ suficientemente pequeño para que $8(\xi+\zeta)/3<c_0$, $\xi+\zeta<\min(1/60,11/1000)$ y, si se desea, $\xi+\zeta<2c_0\theta/[5(2+\theta)]$. Las rejillas tienden a cero, $h_0=\lfloor\delta^{3/2}h\rfloor$ crece como potencia y los residuos exponenciales, aun después de la unión, cuestan menos que cualquier potencia. En efecto $h\gtrsim\ell^{11/10-\xi-\zeta}$ y $\delta\gtrsim\ell^{-c_0/(2+\theta)}$. Los tres brazos del argumento de rejilla son geodésicos de déficit cero. Para $p(z)=\sup\Pr(U>z)$ en los enlaces moderados resulta

$$
\int_0^\kappa p(z)^{2/5}\,dz \le C u_0+
 C\Lambda^C\ell^{-2c_0\theta/[5(2+\theta)]}
 \left(1+\int_{u_0}^{u_*}u^{-\frac25(\frac23+\frac{8\theta}{3(2+\theta)})}\,du\right)
 +O_A(\ell^{-2A/5})=o(\sigma/Q). \tag{IS}
$$

Sobre $z>Cu_*$ basta la monotonía de la cola. El exponente del integrando es a lo sumo $12/25$, por lo que el integral está uniformemente acotado. El margen estricto absorbe los factores $\ell^{o(1)}$ en $\sigma/Q$.

**Suma en las filas físicas.**

Dividamos las $k$ filas en $N=\lfloor k/\ell^{11/10}\rfloor$ franjas disjuntas de alturas equilibradas $m_i\in\{\lfloor k/N\rfloor,\lceil k/N\rceil\}$ y usemos $w_m=\ell(k/N)^{2/3}$ como anchura de celda. El centro característico del corte $i$ está en $\ell\sum_{j\le i}m_j$. Sean $q_i=m_i/\ell$ y $q_{\max}=\max_i q_i\asymp Q/N$. Vale exactamente $\sum_i q_i=Q$. Para cualquier camino físico, incluidos los cortes virtuales de peso cero antes o después de su extremo libre, se particionan sus marcas entre estas franjas. Si $x_i$ son los tiempos de corte y $\omega_i$ los pesos físicos de los tramos, la concatenación de máximos libres entre los mismos cortes da

$$
L-h_F\ \ge\ \sum_i\big(P_i(x_{i-1},x_i)-\omega_i\big),\qquad
 P_i(x_{i-1},x_i)-\omega_i\ge0,
$$

para un camino que alcanza $h_F$. Se corta entre filas sin contarlas dos veces. Cuando un salto de tiempo coincide con una marca, se puede situar el corte en el intervalo contiguo entre los dos tiempos de marca de franjas consecutivas; para los cruces con duración nula se usa el corte virtual de [U]. Equivalentemente se usa siempre $(x_{i-1},x_i]$. Por ello la concatenación no necesita pagar un error unitario por franja.

Escribamos $d_i=z_i-z_{i-1}$ para el itinerario en celdas y $M=(k/N)^{1/3}$. En $\{L-h_F\le\kappa Q\}$, excepto con probabilidad $O_A(\ell^{-A})$, el peso físico supera $g-Ns_m$: en efecto $q_{\max}=o(s_m)$ y $L\ge g-C_A\sigma\Lambda$ por [M, Lema 14.13], con $\sigma\Lambda=o(Ns_m)$. Por (Q), salvo además probabilidad $O(e^{-cN})$, el itinerario satisface $\sum_i\min(d_i^2,M|d_i|)\le DN$. En los enlaces con $|d_i|\le cM$ para una constante fija pequeña $c>0$, la pendiente $\ell'_i$ entre los centros es comparable a $\ell$ y

$$
|q'_i-q_i|\le C q_i |d_i|/M,
 \qquad q'_i=m_i/\ell'_i,
 \qquad \sum_{|d_i|\le cM}|q'_i-q_i|\le C Q/M.
$$

La última desigualdad usa $\sum|d_i|\le DN$. Los enlaces restantes son a lo sumo $C DN/M^2$, de costo nominal total $O(Q/M^2)$. Las franjas virtuales con todos sus cruces en $0$ o en $t$ tienen $|d_i|\ge M(1-o(1))$ y ya están en ese descarte. Puede quedar una única franja parcialmente visitada en el extremo libre. Cuesta a lo sumo $\kappa q_{\max}$, sin exigir visitas allí. En todas las demás franjas de desplazamiento moderado la regla física obliga al camino a recoger una marca de cada fila interior. En consecuencia, en el evento de presupuesto, para el óptimo de déficit $\le\kappa Q$,

$$
(\kappa Q-(L-h_F))_+
  \le C Q(M^{-1}+M^{-2}+N^{-1})
      +C q_{\max}\sup_{\sum\min(d_i^2,M|d_i|)\le DN}
                \sum_i U_i(z_{i-1},z_i).
$$

Se pone $U_i=0$ en los enlaces largos. Las pérdidas de un itinerario determinista dependen de franjas disjuntas y son independientes; no se requiere independencia entre los enlaces posibles de una misma franja. El test se aplica simultáneamente a todo itinerario por (SC⁺), con un cambio constante de escala si $U_i$ no está en $[0,1]$. Por (IS) el último término tiene media $o(\sigma)$. Los tres errores deterministas son también $o(\sigma)$: $M\asymp\ell^{11/30}$ y $N=\ell^{23/20+3\xi/2+o(1)}$. Las excepciones cuestan a lo sumo $\kappa Q$ cada una pues $L-h_F\ge0$. Así $\mathbb{E}(\kappa Q-(L-h_F))_+=o(\sigma)$. El lado contrario es [S, (A2'), A3] ya que $1131/1631<12/17$, lo que completa (TW1).

Finalmente el máximo libre centrado en $g$ y dividido por $\sigma$ converge a ${\mathrm{TW}}_{\mathrm{GUE}}$ [M, sec. 14]; su escala exacta tiene factor adicional $(1+1/\sqrt\ell)^{2/3}\to1$. Slutsky da (TW2) para el plano. El acoplamiento entre semilla y plano de [M, Teo. 3.3] da la misma afirmación en probabilidad de aproximación, y por ende en ley, uniformemente en $S\le G\le F$. La afirmación de media de (TW1) corresponde al perfil plano, que es finito en cada realización.

## A. Cota de hipógrafo por intercambio de colas

Sea $d$ una multiplicidad fija y $K_n/T_n\to0$, con $K_n\to\infty$. En una franja fija de duración reescalada uno, escribimos $F_n$ para el campo de $d$ cadenas y $H_n$ para el escalar. Tomamos las escalas y el centrado aditivo de [M]. Para un compacto espacial dado, trasladamos el ancla de las líneas de Charlier de manera que todas las entradas reescaladas $x_i$ sean positivas, y trasladamos también las salidas. Consideramos un acoplamiento subsecuencial en el que $H_n$ converge con el paisaje escalar completo a $H(x,y)=\mathcal{L}(x,0;y,1)$ y las primeras $m$ líneas del melón convergen localmente de manera uniforme a las de un conjunto parabólico $A$, para cada $m$ fijo. Los insumos son [M, Prop. 14.14] y la convergencia de las líneas de Charlier [DNV, Cor. 6.5]. Denotamos por $J$ y $J_d$ las hojas escalar y extendida construidas en $A$ para entradas positivas [DZ, Props. 5.2 y 5.8]. Inicialmente sólo conocemos sus leyes marginales.

**Corte y localización.**

Tomemos extremos móviles $(x^n,y^n)\to(x,y)$ y una subsucesión realizadora del límite superior con $F_n(x^n,y^n)\ge-C$. En el melón, sean $z_i^n$ los tiempos reescalados de entrada de los caminos óptimos en la fila $m$, y sean $L_m^n,L^n_{m,d}$ los valores escalar y conjunto en las filas $m,\ldots,1$. Para $Y_i\ge z_i^n$,

$$
F_n(x^n,y^n)\le\sum_i H_n(x_i^n,Y_i)
       + L^n_{m,d}(z^n,y^n)-\sum_i L^n_m(z_i^n,Y_i)+o_n(1). \tag{7}
$$

Se usa la isometría càdlàg de Dauvergne–Nica–Virág, *RSK in last passage percolation: a unified approach*, Prop. 3.12(i). Se separan las filas $m+1,\ldots,K_n$ de las filas $1,\ldots,m$ y se concatena cada prefijo por separado con una continuación escalar óptima a $Y_i$. El centrado afín se cancela por aditividad. Se puede sumar la masa de los prefijos para una cota superior; en las filas de arriba se cuenta la masa de la unión de los sufijos. La convención sobre marcas en los $2d$ extremos cuesta $O(d/\sigma_n)$. A $m$ fijo y para entradas y salidas compactas, el límite superior del funcional conjunto está acotado por el funcional de $A$. Se extraen los tiempos de salto de los caminos y se usa que la disjunción esencial es cerrada. La longitud de cada camino en $A$ es una suma de a lo sumo $m$ incrementos, y los saltos reescalados del melón en compactos tienden a cero. Para el funcional escalar hay convergencia, por continuidad del máximo sobre el símplice de tiempos de salto.

La equivalencia con cadenas disjuntas en marcas tiene una verificación discreta. Suprimamos las marcas situadas exactamente en los extremos móviles, a un coste de a lo sumo $2d$ unidades. Orientamos las filas de $1$ a $K_n$. Completamos cada cadena por un camino de etiquetas no decrecientes, y en cada instante de marca ordenamos las $j$ etiquetas activas $v_1\le\cdots\le v_j$. Para que sean estrictas definimos

$$
t_i=\min\left(K_n-j+i,\ \max_{1\le b\le i}(v_b+i-b)\right),\qquad 1\le i\le j.
$$

Antes del mínimo, las posiciones se asignan de izquierda a derecha al primer entero libre mayor o igual que $v_i$. Si uno de los valores $v_i$ ya fue ocupado, queda cubierto; en caso contrario, su propio paso lo ocupa, pues los puestos asignados tras alcanzar o sobrepasar $v_i$ forman un tramo consecutivo a través de $v_i$. El mínimo final sólo sustituye una cola superior por el intervalo de enteros hasta $K_n$, conservando los valores distintos de $v$ allí ocupados. Así los $t_i$ son estrictos y su conjunto contiene todos los valores distintos de $v$. Entre dos extremos sucesivos los $t_i$ son no decrecientes en el tiempo, porque lo son las estadísticas de orden. Un alta por la izquierda inserta $v=1$, incrementando en uno el rango de los activos sin bajar ninguno de sus $t_i$; una baja por la derecha elimina la etiqueta de salida $K_n$, lo que sólo puede aumentar las cotas superiores de los demás. Se conectan estas posiciones en los huecos sin marcas, avanzando primero el camino más a la derecha, y se asignan los extremos en su orden original. El resultado es una familia ordenada esencialmente disjunta que conserva cada marca puntuada. En el sentido recíproco, se asigna cada átomo de la unión a uno de los caminos que lo visita. Para $d$ fijo se tiene $K_n\ge d$ para todo $n$ suficientemente grande.

El déficit de cada componente del óptimo es acotado por una constante $D$, porque la suma de los óptimos escalares menos $F_n$ está acotada. Con $b_m(u)=-\sqrt{m/(2u)}$, para racionales $0<u<x_i<v$ y todo $m$ suficientemente grande se tiene

<a id="eq-8"></a>

$$
b_m(u)\le z_i^n\le b_m(v)
 \quad\text{para todo } n \text{ suficientemente grande, dependiendo de }m\text{.} \tag{8}
$$

Para descartar $z_i^n<b_m(u)$ se elige $Y<y_i$ fijo. Para $m$ grande $b_m(u)<Y$, y la concatenación escalar y la desigualdad cuadrangular dan

$$
-D\le H_n(x_i^n,Y)-H_n(x_i^n,y_i^n)
       +L_m^n(b_m(u),y_i^n)-L_m^n(b_m(u),Y)+o_n(1).
$$

Si hubiera infinitos $m$ con violaciones para infinitos $n$, al tomar primero $n\to\infty$ y luego $m\to\infty$ la derecha daría $H(x_i,Y)-H(x_i,y_i)+J(u,y_i)-J(u,Y)$ por [DOV, Def. 1.2; DZ, Lema 2.24]. Este límite tiende a $-\infty$ con $Y\to-\infty$, porque ambas hojas tienen parábola $-(x-Y)^2$ y error $o(|Y|)$ para entradas en compactos [DZ, Lema 6.7, con $0<\eta<1$]. La violación superior se descarta con $Y\to+\infty$ y $v>x_i$. En esa rama $z_i^n\le y_i^n<Y$ hace válida la comparación. El argumento permite que $H$ y $J$ sean hojas acopladas de forma arbitraria.

En el caso escalar se toma $D=0$. Fijados $x>0$, $y<Y$, aplicar (7) al óptimo escalar terminado en $y$ y acotar $L_m(z,y)-L_m(z,Y)$ con $z\ge b_m(u)$ da $H(x,y)-H(x,Y)\le J(u,y)-J(u,Y)$. Haciendo $u\uparrow x$ se obtiene la desigualdad en un sentido. Usar el óptimo terminado en $Y$ con salida de prueba $y$, ahora con $z\le b_m(v)$ y $v\downarrow x$, da la inversa. Para $x$ racional los promedios espaciales de cada proceso $H(x,Y)+(Y-x)^2$ y $J(x,Y)+(Y-x)^2$ convergen casi seguramente a la misma media determinista, por la ergodicidad de la primera línea de Airy [DZ, Lema 2.23 y ec. (21)]. Por tanto la constante $H(x,\cdot)-J(x,\cdot)$ es cero. La continuidad da $H=J$ simultáneamente para $x>0$.

**Barreras y reemplazo por caminos infinitos.**

Fijados $e>0$ y los extremos límite, elegimos racionales $0<u_1<\cdots<u_d$ con $u_i<x_i$, y salidas racionales $Y_1<\cdots<Y_d$ mayores que todos los $y_i$, de modo que

$$
|J(x_i,Y_i)-J(u_i,Y_i)|<e/d,\qquad
 |J_d(u,y)-J_d(x,y)|<e,
$$

y que $\Delta J(u_{i-1},u_i;Y_{i-1},Y_i)>0$ para $i\ge2$. Aquí $\Delta J(a,b;c,d)=J(a,c)+J(b,d)-J(a,d)-J(b,c)$. Primero fijamos por continuidad un radio para la segunda desigualdad. Elegimos $Y_1$ y luego $u_1$ próximo a $x_1$. Ya elegidos $u_{i-1},Y_{i-1}$, hay un racional $v$ estrictamente entre $u_{i-1}$ y $x_i$, incluso si $x_{i-1}=x_i$. La parábola da un $Y_i>Y_{i-1}$ con $\Delta J(u_{i-1},v;Y_{i-1},Y_i)>0$. Se elige $u_i\in(v,x_i)$ suficientemente próximo a $x_i$. La desigualdad cuadrangular conserva el incremento positivo al aumentar $v$ a $u_i$. Todas las elecciones aleatorias pertenecen a conjuntos numerables.

Sea $\Gamma_i$ una geodésica parabólica en $A$ de dirección $u_i$ con salida $Y_i$ [DZ, Lema 4.2]. Las gráficas completas de dos geodésicas consecutivas son disjuntas. En un punto común, el intercambio de sus continuaciones conservaría la suma de longitudes por [DZ, Lema 4.3], contradiciendo el incremento rectangular positivo. El orden de los extremos ordena las curvas de izquierda a derecha. El tiempo $c_i(m)$ en que $\Gamma_i$ entra al conjunto de filas $1,\ldots,m$ satisface $c_i(m)/\sqrt m\to-1/\sqrt{2u_i}$, por inversión de la definición de dirección parabólica [DZ, ec. (40)]. Con un racional entre $u_i$ y $x_i$ en (8), para $m$ suficientemente grande todo límite de entradas $z_i^n$ cumple $c_i(m)<z_i<\min(y_i,Y_i)$.

Fijemos uno de esos $m$ y extraigamos $z^n\to z$ a partir de la subsucesión realizadora. Pasamos en (7) al ambiente $A$. Sea $\pi$ una tupla óptima de $A$ desde $(z,m)$ hasta $(y,1)$ y sea $\gamma_i$ la parte de $\Gamma_i$ en las filas $1,\ldots,m$. De izquierda a derecha sustituimos $\pi_i$ por $\pi'_i=\pi_i\wedge\gamma_i$, tomando el mínimo en las coordenadas de cruce por filas. La otra rama $\pi_i\vee\gamma_i$ va de $(z_i,m)$ a $(Y_i,1)$. La identidad de suma de pesos del mínimo y el máximo [DZ, prueba del Lema 2.2] implica

$$
w(\pi_i)-L_m(z_i,Y_i)\le w(\pi'_i)-w(\gamma_i).
$$

El cambio aparta el camino de sus vecinos a la derecha. A la izquierda, el vecino modificado satisface $\pi'_{i-1}\le\gamma_{i-1}$, y $\gamma_i$ es estrictamente disjunta de $\gamma_{i-1}$. Además, $\pi_i$ ya era esencialmente disjunto de $\pi'_{i-1}$. Ello conserva la disjunción esencial de la tupla, incluso con salidas coincidentes.

A cada $\pi'_i$ le anteponemos el prefijo de $\Gamma_i$ hasta su entrada en las primeras $m$ filas. Los prefijos son mutuamente disjuntos y sus tramos horizontales pertenecen a filas $>m$, mientras que los de los nuevos sufijos pertenecen a filas $\le m$. Las coordenadas de entrada están ordenadas. La tupla infinita resultante es por tanto admisible. El camino $i$ coincide con $\Gamma_i$ en toda una cola hacia $-\infty$, y su longitud parabólica es $J(u_i,Y_i)+w(\pi'_i)-w(\gamma_i)$ por [DZ, Lema 4.3]. La suma es a lo sumo $J_d(u,y)$ por [DZ, Prop. 5.8]. Con (7) se obtiene

$$
\limsup_n F_n(x^n,y^n)
 \le J_d(u,y)+\sum_i[J(x_i,Y_i)-J(u_i,Y_i)]
 \le J_d(x,y)+2e .
$$

Basta hacer $e\downarrow0$. El uso de los prefijos infinitos permite prescindir de una convergencia multipunto con entradas deterministas $b_m(u_i)$.

**Identificación con el mismo paisaje.**

Para extremos racionales estrictamente ordenados, un optimizador disjunto de $\mathcal{L}_d$ [DZ, Teo. 1.7] tiene separación positiva en el intervalo de tiempo cerrado. La recuperación por tubos de [D, desigualdad de recuperación] se aplica a sus $d$ componentes. Se fija una partición fina y se aproximan las posiciones en sus cortes por racionales. La localización uniforme de los conectores cortos del paisaje [DZ, Lema 6.8] y la estabilidad de geodésicas escalares discretas [M, Lema 14.11] mantienen los conectores en tubos disjuntos. La suma de los valores escalares sobre la partición domina la suma de las longitudes límite. La concatenación y aproximaciones arbitrariamente precisas dan $\mathcal{L}_d(x,0;y,1)\le\liminf_n F_n(x,y)$. Por la cota superior, $\mathcal{L}_d(x,0;y,1)\le J_d(x,y)$ casi seguramente en este conjunto numerable. Sus miembros tienen la misma ley marginal [DZ, Teos. 1.2–1.3 y 1.6], luego coinciden en el propio acoplamiento. La continuidad extiende la igualdad a los extremos repetidos. Resulta

$$
\limsup_n F_n(x^n,y^n)\le\mathcal{L}_d(x,0;y,1)
$$

para toda sucesión convergente en el compacto. Esto vale casi seguramente en cualquier acoplamiento con las convergencias conjuntas iniciales para el ancla del compacto. La formulación subsecuencial en ley se obtiene extrayendo simultáneamente las líneas para una familia numerable de anclas.

## Referencias y resultados previos

- **[\[M\]](osbd_revised.md)** *Near-axis fluctuations in one-sided ballistic deposition*, manuscrito revisado del proyecto.

- **[D]** *Dos caminos disjuntos en Poisson LPP cerca del eje*, 8 de diciembre de 2026. Convergencia escalar, estabilidad, convención de filas y caso de rango dos.

- **[\[U\]](OSBD_umbral_critico_y_omisiones.md), [\[L\]](OSBD_ley_critica_demostracion_completa.md), [\[S\]](OSBD_cotas_supercriticas.md)** Notas del proyecto *El umbral del centrado de Poisson en OSBD*, *La ley crítica de OSBD* y *Cotas supercríticas para el defecto de OSBD*.

- **[\[2\]](OSBD_conteo_geodesico_3_4.md)** *Las filas omitidas por la geodésica canónica de Poisson LPP*, 31 de octubre. Flujos, localización y fibras espaciales.

- **[\[P\]](palm_fila_omitida.md), [R], [\[C\]](OSBD_cierre_Palm_sin_logaritmo.md)** *La ley de Palm de una fila omitida* (v3), *Revisión de la ley de Palm* y *OSBD: cierre de la estimación de Palm*, 9 de noviembre. Para la visita temprana se usa también *Retornos tardíos y costos de inserción*, 10 de noviembre, Props. 1 y 4.

- **[N]** *Nota de trabajo OSBD*, v2, 8 de diciembre. En particular, N5 sobre comparación estacionaria en un rectángulo.

- **[N1]–[N3]** Notas citadas por el borrador. [N1] trata las fluctuaciones supercríticas, [N2] las estimaciones de Charlier y C1, y [N3] la separación y los retornos físicos. El [D3] de esta revisión es E4 del borrador. [N3] usa la misma etiqueta para un resultado de separación distinto.

- **[DNV]** D. Dauvergne, M. Nica y B. Virág. *Uniform convergence to the Airy line ensemble*, Cor. 6.5. [arXiv:1907.10160](https://arxiv.org/abs/1907.10160). De los mismos autores, *RSK in last passage percolation: a unified approach*, Prop. 3.12. [arXiv:2106.09836](https://arxiv.org/abs/2106.09836).

- **[DOV]** D. Dauvergne, J. Ortmann y B. Virág. *The directed landscape*. [arXiv:1812.00309](https://arxiv.org/abs/1812.00309).

- **[DZ]** D. Dauvergne y L. Zhang. *Disjoint optimizers and the directed landscape*. Numeración del preprint. [arXiv:2102.00954](https://arxiv.org/abs/2102.00954).

- **[Da]** D. Dauvergne. *The 27 geodesic networks in the directed landscape*. [arXiv:2302.07802](https://arxiv.org/abs/2302.07802).

- **[ASV]** P. Agarwal, S. Sarkar y B. Virág. *The roads taken in the directed landscape*, Teos. 1.7 y 6.1. [arXiv:2611.18360](https://arxiv.org/abs/2611.18360).

- **[BKM]** J. Baslingker, M. Krishnapur y M. Madiman. *Log-concavity in one-dimensional Coulomb gases and related ensembles*, Cor. 1. [arXiv:2412.15116](https://arxiv.org/abs/2412.15116).
