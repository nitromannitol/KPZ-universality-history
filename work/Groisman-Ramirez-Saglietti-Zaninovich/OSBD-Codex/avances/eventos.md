# Palm por eventos, vaciado de una fila y un límite de la estabilidad local

**Estado.** Los §§1–2 son resultados para OSBD bajo (CU). Los §§3–8 construyen una familia auxiliar de entradas que pasa por las colas auténticas de OSBD. Descarta una inferencia a partir de la estabilidad aproximada en ventanas, aun para muchas filas. **No es un contraejemplo a (Objetivo)**. En particular se detecta un defecto de orden $\delta^2$ en una identidad exacta del equilibrio. El §9 corrige esa identidad en la primera fila mediante una segunda construcción. El §10 determina el orden en que la primera construcción recupera la calibración en promedio. Sigue abierto aprovechar la calibración simultánea en todas las filas para excluir los huecos largos.

En todas las cotas se fija un compacto interior de pendientes en el intervalo abierto de (CU) y se deja margen en un compacto mayor para todas las pendientes auxiliares. Las constantes son uniformes allí. Se usan equilibrios enteros de [A] con $\eta_i=h_{i-1}-h_i$, $f(x)=1+x^+$. Cada pareja se acopla en los mismos relojes. Las esperas se miden en tiempo físico.

## 1. El evento que vacía el inventario

Sean $A^0,A^1$ las dos corrientes temporales de entrada a una fila, de pendientes $\rho,\rho+\delta$. Las anclamos en cero. Se conoce la pareja bilateral completa, independiente del reloj de tasa uno $N$ de la fila. Para los argumentos de causalidad e independencia véanse [A] §5 y [colas_palm.md](colas_palm.md) §1. Aplicamos en ambas entradas

$$
U_NA(t)=\sup_{s\in N,\,s\le t}\{A(s)+1+N(s,t]\}.
$$

En una época de $N$ la diferencia entre la salida y la altura de entrada se actualiza según [A] (Lind). Con $X_n^i$ la masa llegada desde la marca anterior y $W_n^i$ ese desfase posterior en el perfil $i$, se tiene

$$
W_n^i=1+(W_{n-1}^i-X_n^i)^+,\qquad Y_n^i=1+(X_n^i-W_{n-1}^i)^+ .
$$

Aquí $Y_n^i$ es el aumento de salida y $W_n^i$ **no** es el tiempo de espera de una unidad. Las dos identidades resultan de tomar el máximo entre la salida previa y la entrada actual y sumar uno. Definimos $L=\eta^1-\eta^0$ en la fila. Antes de una marca se tiene $\eta^i=X_n^i-W_{n-1}^i$. Si $L>0$ la masa de discrepancias que sale es $\min(L,(\eta^1)^+)$. Así hay un evento de desacuerdo si y sólo si $L>0$, $\eta^1>0$. En tal caso $W_n^1=1$ y la marca vacía todas las discrepancias si y sólo si $\eta^0\ge0$. El inventario posterior es $W_n^0-1$.

Sea $a$ la intensidad por **evento de desacuerdo** de salida, $\nu=v(\rho+\delta)-v(\rho)$ la intensidad por **unidad**. Por [palm_unidades.md](palm_unidades.md) (Int), $a\asymp\nu\asymp\delta$. Escribimos $\mathbb E_e$ para Palm por evento, con un evento en cero, $G$ para el tiempo al siguiente evento y $E$ para la indicación de que el evento de cero agotó el inventario. En ley **ordinaria** definimos

$$
T=\inf\{t>0:A^1(t)>A^0(t)\},\qquad
\lambda_e(A)=\mathbb P_N\{L(0-)>0,\ \eta^1(0-)>0,\ \eta^0(0-)\ge0\mid A^0,A^1\}.
$$

El símbolo $\mathbb P_N$ integra el reloj independiente y los gradientes se calculan por $\eta^i=A^i-U_NA^i$. El observable $\lambda_e$ sólo usa el pasado de ambas entradas. $T$ es un funcional de sus incrementos futuros y **no se postula independencia**. Para todo funcional no negativo $F$ de la pareja,

$$
a\mathbb E_e[\mathbf1_E F(A)]=\mathbb E[\lambda_e(A)F(A)]. \tag{Ins}
$$

En efecto, por la fórmula de inserción de Poisson una marca local en cero no altera ninguna entrada ni la memoria estrictamente anterior. El indicador previo de la marca de vaciado es predecible en la filtración que revela todas las entradas y el reloj local hasta el instante considerado. Para $F$ que lee el futuro de las entradas también se puede aplicar directamente la inserción condicional en dichas entradas. Se integra sobre una unidad de tiempo y se usa estacionariedad.

En el muestreo de salida, dado el estado anterior y las dos entradas, las marcas locales futuras son Poisson independientes. Desde el desfase alto reiniciado en uno, el primer índice $n\ge1$ de un nuevo desacuerdo es el primero que satisface a la vez

$$
X_n^1>W_{n-1}^1,\qquad E^c\ \text{o}\ \ A^1(T_n)-A^0(T_n)>0,
$$

donde $T_n$ es el tiempo de esa marca. Antes del primer desacuerdo el inventario sólo aumenta por las llegadas. Esta descripción permite tanto fusiones como particiones de lotes. Por ejemplo, cuando queda inventario tras el evento de cero puede producirse el siguiente desacuerdo sin una nueva llegada de discrepancias.

## 2. Una identidad truncada con un observable causal

En Palm por evento de salida ponemos $S=\mathbf1_E T$. Hay un resto $R=G-S\ge0$ con

$$
\mathbb E_e e^{bR}\le C,\qquad a\mathbb E_e[G e^{bR}]\le C \tag{Rest}
$$

para algún $b>0$. En consecuencia, para todo $t\ge0$,

$$
\boxed{0\le a\mathbb E_e(G-t)^+-\mathbb E[\lambda_e(A)(T-t)^+]\le C\min\{\delta,(1+t)^{-1}\}.} \tag{Vac}
$$

**Prueba del borde.** Numeramos las unidades en orden de llegada como en [colas_palm.md](colas_palm.md) §1. A las entradas $\tau_j$ les corresponden las salidas $\sigma_j$. Escribimos $W=\sigma_j-\tau_j$, $W'=\sigma_{j+1}-\tau_{j+1}$, $g=\tau_{j+1}-\tau_j$, $g'=\sigma_{j+1}-\sigma_j$, sin los índices de las épocas de (Lind). Bajo Palm por unidad de entrada $\mathbb E_*$ se tiene $g'=g+W'-W$. Contar **eventos** de salida equivale a trasladarse a $\sigma_j$ y conservar sólo las unidades con $g'>0$, exactamente una por evento. La intensidad antes de restringir es $\nu$, por transporte. Si $g'>0$ y la salida agota el inventario, $\tau_{j+1}>\sigma_j$ y $S=\tau_{j+1}-\sigma_j$. En caso contrario $\tau_{j+1}<\sigma_j$, $S=0$. No hay marcas simultáneas de filas diferentes. En ambos casos se obtiene $0\le R\le W'$ y $G=g'\le g+W'$. Por tanto

$$
\begin{aligned}
a\mathbb E_e e^{bR}&\le \nu\mathbb E_* e^{bW'},\\
a\mathbb E_e[G e^{bR}]&\le\nu\mathbb E_*[(g+W')e^{bW'}].
\end{aligned}
$$

Usamos (PesoT) de [palm_unidades.md](palm_unidades.md), reduciendo $b$ si hace falta. Para (Vac), la diferencia de partes positivas es a lo sumo $R\mathbf1_{\{G>t\}}$. Aplicar (Ins) y las dos estimaciones de (Rest) concluye la prueba.

En particular $\mathbb E[\lambda_e T]=1+O(\delta)$ porque $a\mathbb E_e G=1$. Además $\mathbb P(T>t)=a\mathbb E_e(G-t)^+$ por el punto fijo y el conteo de intervalos. Por tanto la pregunta del *goal* sobre la fracción residual se reduce a controlar

$$
\mathbb E[\lambda_e(A)(T-A_0\delta^{-2})^+]
$$

cuando primero se toma $\limsup_{\delta\downarrow0}\sup_\rho$ y luego $A_0\to\infty$. La transferencia a $J_\delta$ sólo necesita $\mathbb P(J_\delta>n)\le\mathbb P(T>n/2)+Ce^{-cn}$ por la cadena ordenada de marcas futuras de [I] §10.1. La parte que sigue sin cota es la dependencia entre la intensidad de vaciado y el tiempo de la entrada hasta la siguiente discrepancia. Una estimación del tiempo de servicio del reloj local sólo mejora el error de (Vac).

## 3. Una inferencia falsa sobre la estabilidad de la cola

Construiremos un par auxiliar $\widetilde A=(A^0,\widetilde A^1)$ de entradas enteras, estacionarias en incrementos, con tasas **deterministas exactas** $v(\rho),v(\rho+\delta)$ y soporte común de Poisson de tasa uno. Aplicaremos [A] (Cola) simultáneamente con relojes frescos, sin cambiar la regla de servicio. Sea $\mathsf P$ el núcleo de un paso, reanclando las dos salidas en cero. Denotamos por $\Pi$ la ley de las entradas auxiliares y por $\|\cdot\|_w$ la distancia de variación total en todos los incrementos en una ventana determinista de longitud $w$. Usaremos $2<\gamma<3$ admisible por [G] (Pol), con

$$
p=\frac{\gamma+1}{\gamma-1},\qquad \alpha=1-1/\gamma=2/(p+1),\qquad \xi=\gamma/(\gamma+1).
$$

El ejemplo tiene las propiedades siguientes.

1. La intensidad de discrepancias por evento es comparable a $\delta$, con momentos uniformes de los tamaños de lote en Palm. Los tiempos de servicio a la salida de una fila conservan momentos uniformes incluso al ponderar por la duración del intervalo de entrada.
2. $\|\Pi\mathsf P-\Pi\|_w\le C(1+w)\delta^\gamma$ para todo $w>0$. Para cualesquiera $3\le r<\gamma+1$ y $0<z<\gamma$,

   $$
   \sup_{0\le m\le\delta^{-r}}\|\Pi\mathsf P^m-\Pi\|_{\delta^{-z}}\longrightarrow0. \tag{Aprox}
   $$

   Esta última aproximación también vale en Palm por evento para ventanas centradas en el desacuerdo.
3. El tiempo $\widetilde T$ hasta el primer desacuerdo de entrada desde el origen ordinario tiene momentos de todo orden a escala $\delta^{-\gamma}$. Sin embargo, para todo $z<\gamma$ y $A_0>0$ fijo,

   $$
   \liminf_{\delta\downarrow0}\inf_\rho \mathbb P(\widetilde T>A_0\delta^{-z})\ge \tfrac12 . \tag{Largo}
   $$

   La misma conclusión vale para las salidas con $m\le\delta^{-r}$, por (Aprox) con un exponente de ventana ligeramente mayor. En particular vale para $z=2$.

Así, ni la pequeña distancia en la **ley de los caminos completos en las ventanas**, ni el control de las permanencias locales y la potencia previa permiten por sí mismos mejorar la escala. Se sacrifica el punto fijo exacto. En §5 se identifica un observable que revela el defecto aunque no se compare una ventana grande.

### Construcción

En el acoplamiento estacionario auténtico tomamos pendientes $\rho$ y $\rho+s$, donde $s$ es la única solución en $(\delta,2\delta)$ de

$$
v(\rho+s)-v(\rho)=2\nu=2(v(\rho+\delta)-v(\rho)).
$$

Existe por (CU), la continuidad y el crecimiento estricto de $v$. Escribamos $A^0,A^+$ para las corrientes y $D=A^+-A^0$ para el conteo bilateral de unidades. En cálculos sin reanclar extendemos las alturas con $A^0(0)=A^+(0)=0$. Definimos

$$
M=\lceil\delta^{1-\gamma}\rceil,\qquad
F(0)=0,\qquad F(k)-F(k-1)=\mathbf1_{\{(k+U)\bmod 2M<M\}},\quad k\in\mathbb Z,
$$

con $U$ uniforme en $\{0,\ldots,2M-1\}$ independiente de todos los relojes y perfiles. La función $F$ es no decreciente, de Lipschitz uno y $\mathbb E_U F(k)=k/2$ también para $k<0$. Se ponen

$$
\widetilde A^1(t)=A^0(t)+F(D(t)).
$$

La nueva corriente conserva exactamente $M$ unidades de cada período de $2M$, incluso si una marca contiene varias. Al trasladar el origen a $u$ se cambia la fase por $U+D(u)$ módulo $2M$, que sigue siendo uniforme condicionalmente en todas las corrientes originales. Esto prueba estacionariedad. Como $|F(k)-k/2|\le M$ y las dos corrientes reales tienen ley fuerte bilateral, las tasas deterministas son las anunciadas. La ordenación de incrementos permite iterar las colas sin problemas de existencia. En efecto, entre dos entradas ordenadas en incrementos la diferencia de alturas con la entrada local, $A(t)-U_NA(t)$, está ordenada al escribirla como ínfimo de incrementos de $A$ menos los costos del reloj. Los saltos de salida son entonces ordenados por $f$. La salida intermedia queda entre las dos auténticas en incrementos en cada fila. Para la existencia en cada paso, al restar el valor en un instante fijo, todas las entradas hacia el pasado quedan acotadas superiormente por la de pendiente baja con el mismo anclaje. Su tasa es mayor que uno, por lo que la opción vertical inicial en (Cola) deja de competir al retroceder indefinidamente.

## 4. Colas y Palm en las entradas auxiliares

Escribimos $X(t)=D(t)-D(0)$ para $t\ge0$. De [I] (TubDos) a $p$ y [F] (EspP), para cada $q\ge1$ fijo,

$$
\|X(t)-2\nu t\|_q\le C_q t^\alpha,\qquad t\ge1 . \tag{Mom}
$$

En efecto en cada pendiente se resta el incremento desde el punto inicial a distancia $\lfloor v'(r)t\rfloor$. El centrado sobre esa característica tiene norma $O_q(t^{1/p})$ y la suma inicial centrada $O_q(t^\alpha)$. No se usa una cota difusiva. En $t\ge C M/\nu$ el evento $\{\widetilde T>t\}$ exige $X(t)\le M$, por las rachas máximas de ceros de $F$. La probabilidad es a lo sumo $C_q(t\delta^\gamma)^{-q/\gamma}$ por (Mom). Integrando con $q$ grande probamos los momentos anunciados. También los incrementos temporales auxiliares centrados tienen norma $O_q(t^\alpha)$ para $t\ge1$. Si $t\ge\delta^{-\gamma}$ basta el error determinista $M$ de la selección. Si $t<\delta^{-\gamma}$ se usa el orden y $\nu t\le Ct^\alpha$.

Para (Largo), dado $X(t)=k$ la probabilidad de que ninguna unidad quede seleccionada es al menos $1/2-k/(2M)$. Esto incluye $k=0$. Promediamos y obtenemos

$$
\mathbb P(\widetilde T>t)\ge\tfrac12-\nu t/M.
$$

La intensidad $\widetilde a$ de marcas con discrepancia está entre la mitad y la totalidad de la intensidad para el par de amplitud $s$, pues se retiene la primera unidad de cada lote con probabilidad $1/2$. La comparación (Int) de [palm_unidades.md](palm_unidades.md) da $\widetilde a\asymp\delta$. Por dominación de los lotes, (Mult) de esa nota da momentos exponenciales uniformes en Palm por evento o unidad. En particular, si $\widetilde G$ es el siguiente intervalo en Palm por evento de entrada, el conteo por longitud da

$$
\widetilde a\,\mathbb E_{\tilde e}(\widetilde G-t)^+=\mathbb P(\widetilde T>t),\qquad
\frac{\mathbb E_{\tilde e}\widetilde G^2}{\mathbb E_{\tilde e}\widetilde G}=2\mathbb E\widetilde T\asymp\delta^{-\gamma}.
$$

La cota inferior en la segunda fórmula se obtiene tomando $t=M/(4\nu)$ en el minorante anterior. Es un ejemplo con el cociente de Palm en la escala previa, incluso para el truncamiento de la pregunta.

### El servicio visto desde un hueco largo

En esta subsección $\mathbb E_*$ es la Palm por unidad de entrada del **par de amplitud $s$** con intensidad $2\nu$, y $\tau_j$ las épocas correspondientes. Para $n\ge1$ se tiene

$$
2\nu\,\mathbb E_*[(\tau_{j+n}-\tau_j-t)^+]=\mathbb E[(n-X(t))^+]. \tag{Bloque}
$$

Para un instante ordinario $u$ se cuentan los índices con $\tau_j\le u$ y $\tau_{j+n}>u+t$. Son exactamente $(n-(D(u+t)-D(u)))^+$. Integrar y transportar a $\tau_j$ da (Bloque) con empates incluidos. Para $n=M$ la variable $(2\nu/M)(\tau_{j+M}-\tau_j)$ tiene momentos uniformes de todo orden. En efecto el lado derecho de (Bloque) dividido por $M$ es a lo sumo $\mathbb P(X(t)<M)$, controlada por (Mom) para $t\ge C M/\nu$, y $M/\nu\asymp\delta^{-\gamma}$. La cola de la variable normalizada en $2y$ se obtiene dividiendo su exceso medio sobre $y$ por $y$. La misma conclusión vale para $M+1$ y para intervalos hacia atrás por traslación de etiquetas en Palm.

Sea $U_j$ la espera desde $\tau_j$ hasta la primera marca de salida con gradiente bajo **estrictamente positivo**. Cualquier unidad retenida en ese instante espera a lo sumo $U_j$, pues allí sale todo el inventario pendiente. La misma espera se puede usar en el sistema original y en el seleccionado porque la corriente baja no cambia. De (Serv) y (Bordes) de [palm_unidades.md](palm_unidades.md), exactamente como en la prueba de (PesoT), para $g_j=\tau_{j+1}-\tau_j$ y $q\ge1$ fijo,

$$
\mathbb E_* U_j^q+2\nu\mathbb E_*[g_j(U_j^q+U_{j+1}^q)]\le C_q .
$$

En Palm por unidad retenida, la etiqueta $j$ tiene la ley de $\mathbb E_*$ y su posición entre las $M$ elegidas es uniforme e independiente de los relojes originales. Salvo en la última posición, la distancia temporal a la siguiente elegida es $g_j$. En la última es $\tau_{j+M+1}-\tau_j$. Así, para la brecha retenida $\widetilde g$ y la permanencia de su primera unidad $\widetilde W$,

$$
\nu\mathbb E_{\tilde *}[\widetilde g\,\widetilde W^q]
\le \nu\mathbb E_*[g_j U_j^q]+\frac{\nu}{M}\mathbb E_*[(\tau_{j+M+1}-\tau_j)U_j^q]\le C_q.
$$

El último paso usa Cauchy–Schwarz y (Bloque). Para el otro extremo se transporta a la unidad siguiente y se usa la misma prueba hacia atrás. En particular valen análogos de (PesoT) para el par auxiliar, con cualquier momento fijo e incluso con una exponencial pequeña de la permanencia. El cambio de muestreo hacia el extremo derecho no puede hacerse sustituyendo dos intervalos consecutivos por independientes.

El olvido exponencial al iniciar la cola $l$ unidades antes de una entrada funciona aquí también. En (Olv) de [palm_unidades.md](palm_unidades.md) basta exigir que la corriente **baja** sea mayor que $(1+3b)l$, el gradiente **alto de amplitud $s$** en $-l$ a lo sumo $bl$ y el conteo a lo sumo $(1+b)l$. El orden en incrementos y gradientes da simultáneamente (Olv) para el par auxiliar. La misma espera $U_j$ domina las dos esperas truncadas antes del fallo de memoria. La prueba de (MemG) de esa nota controla el indicador de la excepción común en Palm del par de amplitud $s$, con y sin el peso $2\nu g_j$ y en ambos extremos, por (Local), (Losa), (Serv) y (Bordes). El cálculo de la última fórmula con ese indicador en lugar de $U_j^q$ y Cauchy–Schwarz conserva una tasa exponencial bajo el peso $1+\nu\widetilde g$. Por tanto la persistencia de (Largo) es compatible con el olvido exponencial en una fila.

## 5. Un paso exacto y el defecto de segundo orden

Sea $h_m^0,h_m^+$ el par de salidas auténticas tras $m$ aplicaciones de (Cola), sin reanclar entre aplicaciones, y $\widetilde h_m$ la salida de la entrada intermedia con los mismos relojes. Escribimos

$$
D_m=h_m^+-h_m^0,\quad \widetilde D_m=\widetilde h_m-h_m^0,\quad
Z_m=F(D_m)-\widetilde D_m.
$$

En particular $D_0=D$ y $Z_0=0$. La ley de los incrementos del par $h_m^0,h_m^0+F(D_m)$ es exactamente $\Pi$. Los dos verdaderos perfiles tienen en esa fila la ley de entrada y el cambio de fase por $D_m(0)$ es uniforme condicionalmente en todo el sistema auténtico.

Para un extremo $(m,t)$ el máximo iterado de (Cola) consta de candidatos con una época de entrada $u$ en la primera fila y un premio $b$ independiente del perfil que se evalúa. Aquí «independiente» significa que se usa el mismo $b$ al comparar los tres perfiles en la misma lista de marcas. El supremo se alcanza por iteración finita de máximos alcanzados. Si $u_0,u_+$ son las épocas elegidas por los máximos auténticos se tiene

$$
D(u_0)\le D_m(t)\le D(u_+),\qquad 0\le Z_m(t). \tag{Enc}
$$

La primera pareja de desigualdades usa cada óptimo como candidato del otro. Para la segunda, todo candidato desde $u$ en la salida intermedia satisface

$$
A^0(u)+b+F(D(u))-h_m^0(t)\le F(D(u))-(D(u)-D_m(t))^+\le F(D_m(t)),
$$

por monotonía y Lipschitz. Si $F$ es constante en el intervalo entero de $D(u_0)$ a $D(u_+)$ la opción baja alcanza la cota. Si tiene pendiente uno en él, la alcanza la opción alta. Por tanto, poniendo $N_t=D(u_+)-D(u_0)$,

$$
0\le Z_m(t)\le N_t,\qquad \mathbb P_U(Z_m(t)>0)\le N_t/M,
\qquad \mathbb E_U Z_m(t)\le N_t^2/M. \tag{Quiebre}
$$

En efecto el intervalo de etiquetas contiene un cambio entre las dos pendientes de $F$ con probabilidad a lo sumo $N_t/M$. Aquí los máximos originales no consultan $U$.

Para $m=1$ y $t$ determinista o con una marca local insertada en $t$, elegimos para $u_0$ la última marca maximizadora. Toda marca con gradiente bajo estrictamente positivo olvida las opciones anteriores. Por tanto $N_t\le D(t)-D(u_0)$ está acotado por el número de unidades del par de amplitud $s$ que entraron en épocas $\tau_j\le t$ y para las cuales $U_j>t-\tau_j$. En el caso de inserción se puede usar $U_j$ **sin** la inserción, pues ésta sólo puede adelantar la primera marca estricta o dejarla intacta hasta $t$. Para cada $q\ge1$ fijo,

$$
\mathbb E N_t^q\le C_q\nu. \tag{Rec}
$$

Para justificar los momentos, en la banda $(t-l-1,t-l]$, $l\ge0$ entero, denote $H_l$ el número de todas las unidades de entrada y $B_l$ el de las que esperan la primera marca estricta durante más de $l$. Por (Serv) en Palm por unidad, $\mathbb E B_l\le C\nu e^{-cl}$. Además $\mathbb E H_l^{2q}\le C_q\nu$. En efecto, $H_l^{2q}$ se suma como $H_l^{2q-1}$ por unidad de entrada de esa banda. En Palm por unidad el número de entradas en la unidad anterior y posterior, incluyendo el lote central, tiene momentos uniformes. Para verlo se aplica Mecke en el reloj de entrada, con peso previo $d_i/(2\nu)\le C L_i/s$. Antes de la inserción, el crecimiento en una unidad de tiempo de una fila se acota por el máximo de marcas en un camino en el cono más la suma de los valores absolutos de los gradientes iniciales de ese cono. El máximo y el radio del cono tienen momentos de todo orden bajo el peso por (Losa) y [A] (Cam). Cada gradiente inicial tiene momentos uniformes por (Local) a antigüedad uno. Sumar las normas de $|\eta_{i-k}|\mathbf1_{\{\text{radio}\ge k\}}$ por Hölder da una serie convergente por la cola de Poisson. La marca insertada añade a lo sumo $f(\eta_i^{\rho+s}(0-))$ al usar el perfil superior y trasladar la marca al origen temporal. Este incremento tiene momentos uniformes por (Local) y el máximo no amplifica la perturbación en norma uniforme. Esto prueba la estimación de $H_l$. Así $\mathbb E B_l^q\le(\mathbb E H_l^{2q})^{1/2}\mathbb P(B_l>0)^{1/2}\le C_q\nu e^{-cl/2}$. Sumando por Minkowski se obtiene (Rec).

Por (Quiebre)–(Rec), tanto $\mathbb P(Z_1(t)>0)$ como $\mathbb E Z_1(t)$ son $O(\nu/M)=O(\delta^\gamma)$. Las tres salidas sólo cambian en marcas locales. Controlando el instante inicial y todas las marcas de la ventana por la versión con inserción y Mecke se obtiene la cota anunciada

$$
\|\Pi\mathsf P-\Pi\|_w\le C(1+w)\delta^\gamma . \tag{UnPaso}
$$

La primera diferencia relevante con el equilibrio auténtico aparece al medir el gradiente medio. El inventario de la primera fila intermedia es $\widetilde L_1=F(D)-\widetilde D_1$. Por la fase uniforme,

$$
\mathbb E\widetilde L_1=\tfrac12\mathbb E(D-D_1)+\mathbb E Z_1= s/2+O(\delta^\gamma),\qquad \mathbb E Z_1\ge0.
$$

Por (CU), para algún $u\in(s,2\delta)$,

$$
\boxed{\delta-\mathbb E\widetilde L_1
=\frac{v(\rho+2\delta)-2v(\rho+\delta)+v(\rho)}{2v'(\rho+u)}-\mathbb E Z_1
\asymp\delta^2>0.} \tag{Cal}
$$

El numerador es la integral en $[0,\delta]$ de $v'(\rho+\delta+y)-v'(\rho+y)$, de orden $\delta^2$. El error es $o(\delta^2)$. En el punto fijo auténtico la identidad de inventario daría exactamente $\mathbb E L_1=\delta$. La diferencia de espera media por unidad es de orden $\delta$, al dividir (Cal) por $\nu$. Aun con las tasas temporales calibradas exactamente, la corrección de segundo orden es indispensable para distinguir este ejemplo a través de esa media.

## 6. Aproximación después de muchas filas

Verificamos (Aprox). Fijamos $3\le r<\gamma+1$, $0<z<\gamma$ y elegimos una sola vez

$$
\max\{r\xi,r-1,z\}<\beta<\gamma,
\qquad L=\delta^{-\beta},\quad S=C_0\delta^{-r}.
$$

Las desigualdades son posibles porque $\xi=\gamma/(\gamma+1)$. $C_0$ es una constante grande tal que $v'(\rho) S>3\delta^{-r}$ en todo el compacto. El error denotado por $O_N(\delta^N)$ admite cualquier $N$ fijo cambiando constantes.

**Localización de las entradas.** Fijemos $1\le m\le\delta^{-r}$ y una ventana $I$ centrada en cero de longitud a lo sumo $4(1+\delta^{-z})$. Excepto con probabilidad $O_N(\delta^N)$, para todos los tiempos de $I$ se pueden elegir los dos máximos auténticos en (Enc) con épocas de entrada en

$$
J=[-m/c-L,-m/c+L],\qquad c=v'(\rho).
\tag{Vent}
$$

Para verlo, en cada aplicación de (Cola) tomamos la última época maximizadora. Para una entrada dada esta elección es no decreciente en el tiempo de salida. En efecto se maximiza $A(s)+1-N(s)$ sobre un conjunto creciente de marcas $s\le t$, con el conteo bilateral anclado en cero. La composición de las selecciones es no decreciente. Basta controlar los dos tiempos extremos de $I$ para cada perfil.

En cada extremo $t$ de $I$, miramos la losa de duración $S$ hacia atrás. El óptimo obtenido al iterar (Cola), hasta que cruza de la fila 1 a la fila cero, es parte de un óptimo de equilibrio en esa losa. Si cruza antes de terminar la exploración hacia atrás, se prolonga con un óptimo desde el perfil de equilibrio hasta su época de entrada. Si todavía no cruzó al llegar al corte, la altura en el punto de corte es la altura de equilibrio, pues un prefijo mejor aumentaría el valor final. El mismo principio de optimalidad vale en una marca consultando ambos límites. Por [G] (TubM) a exponente $p$, el radio del tubo alrededor de la característica es menor que $bL$ excepto con probabilidad $C_q(S^\xi/L)^q=O_N(\delta^N)$, con $b$ pequeño fijo y $q$ suficientemente grande. Aquí se usan los perfiles originales, sin condicionar en la máscara o en una transmisión. El argumento de (TubM) usa (OriM) a las dos pendientes y la malla diádica de tiempos. En cada celda de duración $S2^{-j}$ la holgura $b' L 2^{-j/4}$ dividida por la escala de origen es proporcional a $(L/S^\xi)2^{j(\xi-1/4)}$. La unión sobre $O(2^{5j/4})$ celdas y puntos por nivel se suma aumentando el orden. Esto permite el radio elegido uniformemente en $m$.

Como $\beta<\gamma<3\le r$, el tubo en el corte está estrictamente a la izquierda de la fila cero. Debe haber habido un cruce a la fila cero. Si su época es $u_i$ y su velocidad $c_i$, el tubo da $|t-u_i-m/c_i|\le (bL+1)/c_i$. Por (CU), $|m/c_i-m/c|\le C\delta m=o(L)$, mientras $|t|=o(L)$. Elegimos $b$ según la velocidad mínima. Esto prueba (Vent).

**Igualdad de los procesos en una ventana.** En el evento de (Vent), si $F$ tiene pendiente constante en el intervalo de etiquetas abarcado por $D(J)$, entonces $Z_m(t)=0$ en todo $I$ por (Enc). El coste condicional de un quiebre, dados ambos perfiles y todos los relojes, es a lo sumo $X_J/M$ donde $X_J$ cuenta la masa del par auténtico en $J$. No se usa independencia de las épocas seleccionadas. En media este costo es $4\nu L/M=O(\delta^{\gamma-\beta})$. El acoplamiento con la imagen ideal $h_m^0+F(D_m)$ da

$$
\|\Pi\mathsf P^m-\Pi\|_{|I|}\le C\delta^{\gamma-\beta}+O_N(\delta^N). \tag{Muchos}
$$

Para cada $m$ las tasas temporales de las salidas siguen siendo las de entrada. En efecto, los gradientes de las filas intermedias están entre los gradientes originales, con primeros momentos finitos y estacionariedad temporal. Por conservación, la discrepancia entre entrada y salida de una fila en un lapso $[0,t]$ es un término de borde de gradientes. Dividido por $t$ converge a cero casi seguramente en enteros por integrabilidad y Borel–Cantelli, y la monotonía de las corrientes permite los demás tiempos. El argumento es para cada $\delta$ y cada $m$ finitos.

**Versión en Palm por evento.** Consideramos la ley de las dos trayectorias de incrementos alrededor de una marca de desacuerdo de la fila de salida, con una ventana centrada de longitud $\delta^{-z}$. La marca de origen se incluye. Para calcular las dos medidas finitas de Palm sin normalizar, sumamos en $(0,1]$ y usamos una $I$ algo mayor que contenga todas las ventanas correspondientes. El número de marcas consideradas por cualquiera de las dos medidas está dominado por $H$, la masa de discrepancias del par auténtico a la salida en $(0,1]$, ya que la imagen ideal y la salida intermedia están entre los dos perfiles en orden de incrementos. La prueba de (Rec) y la estacionariedad dan $\mathbb E H^2\le C\nu$. En el acoplamiento, la distancia entre las medidas finitas está acotada por

$$
C (\mathbb E H^2)^{1/2}O_N(\delta^{N/2})+\frac{C}{M}\mathbb E[H X_J].
$$

Es importante no pagar el factor $1/\nu$ sobre la probabilidad de (Muchos) sin ponderar. Para estimar el producto promediamos la posición del origen de la ventana en $[0,L]$ por traslación temporal del par auténtico en ambas filas a la vez. La unión de las trasladadas de $J$ está en una ventana $J'$ de longitud $3L$. La integral de la masa de salida en las trasladadas de $(0,1]$ está acotada por su masa en $(0,L+1]$. Por (Mom) y Cauchy–Schwarz,

$$
\mathbb E[H X_J]\le C L^{-1}(\nu L+L^\alpha)^2.
$$

Después de dividir por $\nu M$ la última cota tiende a cero, pues $\nu L\le C L^\alpha$ y

$$
\frac{L^{2\alpha-1}}{\nu M}\le C\delta^{(\gamma-\beta)(1-2/\gamma)}\to0.
$$

La intensidad de la imagen ideal es $\widetilde a\asymp\nu$. Las masas totales de las dos medidas finitas difieren en $o(\nu)$, de modo que la normalización de ambas es legítima y la distancia de variación total en Palm por evento tiende a cero. Esto completa (Aprox) también en esa ley. El argumento controla las trayectorias en la ventana, incluido cualquier estadístico acotado de todos sus saltos. No controla una función de las dos trayectorias en el pasado ilimitado.

## 7. Alcance de la obstrucción

Los insumos específicos de la potencia $\gamma$ son (Mom) y (TubM), ya disponibles sin (Objetivo) a $\gamma=\gamma_0$ en cada compacto ampliado donde se emplea [G] (Pol). La construcción funciona a cualquier $2<\gamma<3$ con esos insumos. El control (UnPaso) y el defecto (Cal) usan sólo los momentos locales de [palm_unidades.md](palm_unidades.md). El signo y el tamaño de (Cal) muestran por qué una aproximación local a la estacionariedad al orden $o(\delta^2)$ en pruebas acotadas de una ventana fija no garantiza la identidad de la pendiente. Esta última es información independiente de las tasas y del olvido exponencial si sólo se exige invariancia aproximada.

En particular, el ejemplo no permite desechar una vía que use la invariancia **exacta** de la ley temporal para todas las filas, que controle las medias de los gradientes con error $o(\delta^2)$ o que distinga las marginales de entrada a las pendientes verdaderas. Tampoco es una construcción de dos equilibrios espaciales auxiliares de esas pendientes. La pregunta que queda para la vía de (Vac) es cómo usar la calibración de segundo orden del inventario para controlar la correlación entre el vaciado en el pasado y el siguiente desacuerdo de entrada.

## 8. El defecto de calibración persiste a través del tándem

La discrepancia de orden $\delta^2$ de §5 sigue presente en el inventario promedio hasta una cantidad de filas de orden estrictamente mayor que $\delta^{-3}$. Para toda constante $3\le r<\gamma+1$, escribiendo $\widetilde L_i$ para la diferencia de gradientes entre el perfil intermedio y el bajo a la salida de la fila $i$ en el instante cero, vale uniformemente en $1\le m\le\delta^{-r}$

$$
\frac1m\sum_{i=1}^m\mathbb E\widetilde L_i
=\frac{s}{2}+\frac{\mathbb E Z_m(0)}{m}=\frac{s}{2}+o(\delta^2).
\tag{CalM}
$$

En particular $\delta$ menos este promedio sigue siendo positivo de orden $\delta^2$.

La igualdad es conservación y promedio en la fase. El error se obtiene de la primera estimación de (Transicion) en §10, pues $m\delta^{\gamma+1}\le\delta^{\gamma+1-r}\to0$.

## 9. Prueba adversarial de la calibración en una sola fila

La identidad de primer inventario sí distingue el ejemplo de §3, pero tampoco basta en general. Construimos una segunda ley auxiliar $\widehat\Pi$ que cumple **exactamente** $\mathbb E\widehat L_1=\delta$ y conserva (Aprox), (Largo), el control de los lotes y las permanencias, y

$$
\|\widehat\Pi\mathsf P-\widehat\Pi\|_w\le C(1+w)o(\delta^2).
\tag{Afin}
$$

El $o(\delta^2)$ es uniforme en el compacto e independiente de $w$. Se conserva la corriente baja auténtica y las dos tasas temporales deterministas correctas. Se permite una mezcla global de dos leyes. No se asegura ergodicidad temporal ni calibración a través del tándem para esta segunda construcción.

### 9.1. Una perturbación que encarece la primera espera

Ahora la entrada está en la fila cero, la primera salida en la fila uno. Escribamos $P$ para el reloj de la fila cero, $A^0$ para su corriente baja auténtica. Para un entero $d\to\infty$ que crece lentamente, por ejemplo $d=\lfloor\log\log(e^e/\delta)\rfloor$, seleccionamos entre las marcas $t\in P$ las que satisfacen

$$
P(t-d-1,t-d]\ge d^2,\qquad P(t-d,t)=0.
$$

Además pedimos que pase una prueba Bernoulli independiente por marca, de probabilidad $\nu/\pi_d$, con

$$
\pi_d=e^{-d}\mathbb P\{\mathrm{Pois}(1)\ge d^2\}=\delta^{o(1)}.
$$

La estimación se sigue del solo término $d^2$ y $\log((d^2)!)\le d^2\log(d^2)$. En particular $\nu/\pi_d<1$ para $\delta$ pequeño. Llamemos $P_d$ al proceso de las marcas seleccionadas. Por inserción su tasa es $\nu$. Tiene ley fuerte temporal porque la selección en una ventana depende sólo del reloj marcado desde $d+1$ unidades antes de su inicio. Se puede aplicar la ley fuerte a intervalos unitarios de cada clase módulo $d+3$, en ambos sentidos, a $\delta$ fijo. Definimos la perturbación

$$
A^{\rm pert}(t)=A^0(t)+P_d(t),
$$

con conteos anclados en cero. El par tiene soporte común de marcas Poisson y tasas exactas. La selección no consulta el futuro del reloj de entrada ni los relojes de salida. Los gradientes en la primera fila y las corrientes existen por (Cola). Para cualquier fila posterior se itera la misma construcción. En detalle, la ley fuerte con tasa $v>1$ da finitud del máximo y los incrementos quedan ordenados respecto de la entrada baja. En una fila, la parte negativa del gradiente está dominada por la de la fila auténtica baja. La parte positiva está acotada por las llegadas desde la última marca del reloj local, que es independiente de la entrada. La edad tiene media uno y las llegadas tienen intensidad finita. Por tanto el gradiente es integrable. La conservación y el argumento de §6 dan la ley fuerte con la misma tasa y, por estacionariedad del gradiente, la misma media de corriente. Se repite para cualquier número finito de filas.

Denotemos por $l_{\rm pert}$ la media del inventario de discrepancias en la primera fila para este par. Se tiene

$$
l_{\rm pert}\ge c\nu d. \tag{Caro}
$$

En efecto, en Palm por marca seleccionada se inserta una marca en cero y se condiciona el pasado del reloj $P$ en el evento de la ráfaga y el silencio. El filtro Bernoulli de la marca insertada no sesga las demás variables. En ese muestreo se cumplen simultáneamente las siguientes condiciones con probabilidad tendiente a uno.

* el gradiente bajo de la fila cero en $-d-1$ es a lo sumo $d^2/4$,
* la corriente baja de la fila $-1$ entre $-d-1$ y $d/8$ no supera $d^2/4$,
* hay a lo sumo $d/4$ marcas de la fila cero en $(0,d/8]$ y al menos $d/2$ marcas de la fila uno en $(-d,0)$.

Los dos primeros marginales conservan su ley por independencia del reloj de la fila cero después de $-d-1$ y unilateralidad de la evolución aguas arriba. Bastan los primeros momentos, uniformes en la pendiente. Para los últimos se usa independencia y la cola de Poisson. No hace falta independencia mutua entre las condiciones.

Por la ráfaga, la altura baja de cero en $-d$ ya excede la altura baja de $-1$ en $d/8$, pues cada marca añade al menos una unidad. Por ello la corriente baja de entrada aumenta en uno en la marca insertada y en cada marca hasta $d/8$. No hay otra selección en $(0,d/8]$ por la condición de silencio. Mientras tanto, entre $-d$ y cero la entrada perturbada queda constante, de modo que la salida perturbada en la fila uno llega al instante $0-$ por encima de esa entrada en al menos $d/2$. Basta considerar el primer salto de uno en ese intervalo y todos sus saltos posteriores. La nueva masa de entrada en $[0,d/8]$ es a lo sumo $2+d/4$. Para $d$ grande el gradiente alto en uno queda negativo durante todo el tramo, y la unidad elegida no puede salir antes de $d/8$. Por el conteo de área del inventario, $l_{\rm pert}$ es $\nu$ por la espera media de la unidad. Este argumento de conservación no requiere que la ley de la salida coincida con la de la entrada. Se obtiene (Caro).

### 9.2. Mezcla y comprobación de las escalas

Sea $l_{\rm per}=\mathbb E\widetilde L_1$ el primer inventario para la máscara periódica de §3. Según (Cal) y (Caro), $l_{\rm per}<\delta<l_{\rm pert}$ para $\delta$ pequeño. Definimos

$$
w_d=\frac{\delta-l_{\rm per}}{l_{\rm pert}-l_{\rm per}}\le C\delta/d,
\qquad \widehat\Pi=(1-w_d)\Pi+w_d\Pi_{\rm pert}.
$$

La mezcla tiene exactamente el inventario medio buscado y la intensidad por unidad es $\nu$ en ambas componentes, determinista en el sentido de la ley fuerte. Para la componente perturbada, tanto la entrada como la primera salida difieren de la pareja de dos copias idénticas de la corriente baja en una ventana de largo $w$ con probabilidad a lo sumo $\nu w$. Se usa la misma corriente baja para comparar en cada caso y se aplica Markov al conteo de unidades. La ley de esa pareja diagonal es un punto fijo. Así (UnPaso) y la desigualdad triangular dan

$$
\|\widehat\Pi\mathsf P-\widehat\Pi\|_w
\le C(1+w)\delta^\gamma+2w_d\nu w\le C(1+w)(\delta^\gamma+\delta^2/d),
$$

que prueba (Afin). En cualquier ventana después de cualquier $m$ filas, la contribución a la distancia en ley ordinaria por sustituir la mezcla por $\Pi$ es a lo sumo $w_d$. En Palm por evento la contribución es $O(w_d)$ para los $m$ de (Aprox), pues la intensidad de la componente perturbada es a lo sumo $\nu$ en toda fila y la de la primera componente es comparable a $\nu$ por §6. Se conservan por tanto (Aprox) y (Largo).

**Momentos y olvido en la entrada y en la primera fila.** La probabilidad ordinaria de que $P_d$ no tenga puntos durante $t$ es $\le C e^{-c\nu t}$ con constantes uniformes. En intervalos de longitud $d/2$ hay a lo sumo una selección, de modo que la probabilidad de una selección es exactamente $\nu d/2$. Tomar intervalos de esa longitud cuyos inicios disten $3d$ garantiza independencia por las ventanas de decisión. Esto da la cota por producto. Por (Ord) o el conteo de longitud de los intervalos, la brecha $G_d$ vista desde un evento seleccionado tiene $\nu G_d$ con momentos de todo orden uniformes. Por ejemplo, $\nu\mathbb E_e(G_d-t)^+\ge\nu t\mathbb P_e(G_d>2t)$.

En la primera fila cada unidad seleccionada espera a lo sumo la primera marca de aumento bajo mayor que uno. Bajo la inserción de una marca ordinaria en la fila cero esa espera tiene cola exponencial por (Serv) de [palm_unidades.md](palm_unidades.md) con peso uno. Al condicionar en la selección de la marca se pierde a lo sumo $\pi_d^{-1}$. Para el peso adicional $\nu G_d$ en cualquiera de los extremos se usa Cauchy–Schwarz y el segundo momento recién demostrado. En la mezcla el factor $w_d\pi_d^{-1}=o(1)$ absorbe ambos costos y quedan los momentos exponenciales de las permanencias en los dos muestreos. La marca perturbada sólo contiene una unidad de discrepancia. Para las multiplicidades de salida basta observar que el número de unidades en una transmisión está acotado por el inventario anterior. En la ley perturbada ese inventario tiene una cola exponencial ordinaria uniforme. En efecto está dominado por la suma de la parte negativa del gradiente bajo y la positiva del perturbado. Esta última es a lo sumo la masa de la entrada perturbada desde la última marca de la fila uno, dominada a su vez por la corriente baja más el conteo del reloj de cero en ese lapso. Para un umbral $y$ basta exigir edad $\le by$ con $b>0$ pequeño, y usar [G] (LinQ) y la cola de Poisson en el intervalo determinista de longitud $by$. Por compensación de la marca de salida y la cota $w_d/\nu\le C/d$ estos términos conservan momentos exponenciales uniformes en Palm en la mezcla.

La misma estimación de gradiente positivo, (Lin) de [colas_palm.md](colas_palm.md) y la cola de Poisson aseguran (Olv) para ambos perfiles salvo probabilidad $Ce^{-cl}$ al iniciar $l$ unidades antes de una marca ordinaria insertada en cero. La inserción no altera el pasado de la selección. Se repiten la división por $\pi_d$, Cauchy–Schwarz y el promedio en la mezcla. Junto con §4 esto conserva el olvido exponencial en ambos extremos. Las brechas ordinarias de la mezcla tienen los momentos a escala $\delta^{-\gamma}$ de §4 y mantienen el minorante de (Largo).

**Conclusión de la prueba adversarial.** El espaciado macroscópico puede coexistir con una calibración exacta en el primer paso, un defecto de invariancia $o(\delta^2)$ en ventanas fijas y la proximidad en ventanas críticas durante $O(\delta^{-3})$ filas. Esto descarta usar sólo esas propiedades. No se ha hecho invariante la ley auxiliar en el tándem, ni se ha recuperado la ley de equilibrio de la pendiente alta. En particular no se infiere nada negativo sobre (Objetivo) a partir de esta mezcla.

## 10. Escala de recuperación de la calibración del ejemplo periódico

Retomamos exclusivamente la primera construcción, con $M=\lceil\delta^{1-\gamma}\rceil$. Para $m\ge1$ y $y=m\delta^{\gamma+1}$ escribimos

$$
\bar l_m=\frac1m\sum_{i=1}^m\mathbb E\widetilde L_i.
$$

La transición del inventario medio del ejemplo periódico se produce a escala $\delta^{-(\gamma+1)}$. Más precisamente, para cualquier $0<e<\gamma-2$ fijo,

$$
\boxed{\begin{aligned}
0\le\bar l_m-s/2&\le C_e\delta^2 y^{(\gamma-2-e)/(\gamma+1)},&&0<y\le1,\\
|\bar l_m-\delta|&\le C\delta^2 y^{-1/\gamma},&&y\ge1 .
\end{aligned}} \tag{Transicion}
$$

La primera desigualdad refuerza (CalM). Como $\delta-s/2\asymp\delta^2$, para $y$ pequeño fijo la distancia a $\delta$ sigue siendo de orden $\delta^2$. Para $y$ grande se vuelve una fracción arbitrariamente pequeña de esa escala. No se infiere una velocidad de convergencia de la ley completa a partir de la media.

### 10.1. Tubos a todas las escalas

Sea $a_m=m^\xi+\delta m$ y $t_m=-m/c$, con $c=v'(\rho)$. Para las épocas $u_0,u_+$ de §5 hacia $(m,0)$ y $k\ge1$ se tiene

$$
\mathbb P\{\max_{i=0,+}|u_i-t_m|>C_0 k a_m\}\le C_q k^{-q} \tag{Ep}
$$

para todo $q$ fijo. Para $ka_m\le m$ se mira una losa hacia atrás de duración $C_1 m$ con $C_1$ grande y se aplica (TubM) con radio $b k a_m$ y velocidades de los dos perfiles. La relación entre el radio y la escala natural es al menos $c_1 k$. Para $ka_m>m$ la duración elegida es $C_1 k a_m$ y la relación entre el mismo radio y la escala natural es al menos $c_1 k^{1-\xi}$, suficiente aumentando el orden. La separación entre los dos centros es $O(\delta m)$. En ambos casos los caminos cruzan la fila cero dentro de la losa en el evento favorable, como en (Vent).

### 10.2. Antes de la transición

Sea $y\le1$, por lo que $m^\xi\ge\delta m$ y $\delta m^\xi\le m^{1/p}$. En las ventanas $J_j$ de radio $2^j C_0 a_m$ alrededor de $t_m$, $j\ge0$, sea $X_j$ la masa de discrepancias auténticas de amplitud $s$. Las cotas de §4 dan

$$
\mathbb E X_j\le C 2^j\delta m^\xi,\qquad
\|X_j\|_q\le C_q 2^j m^{1/p}.
$$

Sea $E_j$ el evento de que $J_j$ sea la primera ventana que contiene a $u_0,u_+$. En él $N_0$ de (Quiebre) está acotado por $X_j$. Por (Ep), $\mathbb P(E_j)\le C_Q2^{-jQ}$ para todo $Q$ fijo. Para $q>(1+e)/e$, por Hölder,

$$
\mathbb E[X_j^2\mathbf1_{E_j}]
\le (\mathbb E X_j)^{1-e}\|X_j\|_q^{1+e}\mathbb P(E_j)^{e-(1+e)/q}.
$$

La suma converge tomando $Q$ grande. Por (Quiebre) y (CalM),

$$
\frac{\bar l_m-s/2}{\delta^2}
\le\frac{C_e(\delta m^\xi)^{1-e}m^{(1+e)/p}}{M m\delta^2}
\le C'_e (m\delta^{\gamma+1})^{(\gamma-2-e)/(\gamma+1)}.
$$

Se usó $\xi(1-e)+(1+e)/p-1=(\gamma-2-e)/(\gamma+1)$. Así se conserva el margen hasta una fracción fija pequeña de la duración de transición.

### 10.3. Después de la transición

Acoplamos también la entrada auténtica $A^1$ de pendiente $\rho+\delta$ en los mismos relojes que $A^0,A^+$. Sus incrementos y los de $\widetilde A^1$ están entre los de $A^0$ y $A^+$. Los máximos en la última época posible en cada cola están ordenados con respecto al orden de incrementos de las entradas. En efecto, al aumentar una entrada por una función no decreciente, el último maximizador de $A(s)+1-N(s)$ no puede moverse a la izquierda. Además esa última época es no decreciente en el tiempo de observación por §6. Las dos propiedades se conservan al componer las colas, porque sus salidas tienen también incrementos ordenados. Por tanto para ambas entradas intermedias se pueden elegir óptimos con épocas de entrada entre $u_0$ y $u_+$, aunque esas dos intermedias no estén ordenadas entre sí.

Sea $V(u)=\widetilde A^1(u)-A^1(u)$ y $h_m^1$ la salida auténtica desde $A^1$. Comparando cada óptimo intermedio como candidato para el otro se obtiene en $E_j$

$$
|\widetilde h_m(0)-h_m^1(0)-V(t_m)|\le \sup_{u\in J_j}|V(u)-V(t_m)| .
$$

Como las tasas medias de las dos entradas comparadas son exactamente iguales, $\mathbb E V(t_m)=0$. Por la construcción,

$$
V(u)=\tfrac12(A^0(u)+A^+(u))-A^1(u)+F(D(u))-D(u)/2.
$$

El último término de error tiene módulo a lo sumo $M$. En el paréntesis de corrientes auténticas con sus coeficientes se cancelan las pendientes **temporales**. Por la misma estimación marginal de (Mom), la norma dos del máximo a la derecha de la desigualdad anterior es a lo sumo $C(M+(2^j a_m)^\alpha)$. Detallamos el paso al máximo. Para cada corriente centrada en una ventana de longitud $l\ge1$, se suman los máximos de los incrementos en una malla diádica hasta intervalos entre uno y dos. En norma $q>2$ fija grande cada nivel cuesta $C_q l^\alpha 2^{j'(1/q-\alpha)}$, por unión sobre $2^{j'}$ incrementos. El resto dentro de una celda final se domina por la masa no centrada de esa celda más una constante, por monotonía de las corrientes. El máximo sobre esas celdas cuesta $O_q(l^{1/q})$. Elegir $1/q<\alpha$ concluye el encadenamiento.

Sumamos en $E_j$ por Cauchy–Schwarz y (Ep) sin condicionar los incrementos en las épocas óptimas. Por conservación, al usar las alturas de entrada ancladas en cero,

$$
m|\bar l_m-\delta|=|\mathbb E(\widetilde h_m(0)-h_m^1(0))|\le C(M+a_m^\alpha).
$$

Si $y\ge1$, $a_m\le2\delta m$ y $M\le C(\delta m)^\alpha$. Por tanto el lado derecho dividido por $m$ es a lo sumo $C\delta^2 y^{-1/\gamma}$, como se quería.

El mismo argumento de esta última subsección da una cota de interés si se intenta mejorar el exponente del ejemplo por hipótesis de concentración marginal. La parte determinista $M/m$ procede de la propia elección de bloques, aunque se mejoren las fluctuaciones de las tres corrientes. Así el ejemplo puede conservar la escala lenta que se le impone sin contradecir una posible concentración más rápida en el verdadero punto fijo.

## 11. Por qué la igualdad de leyes completa es más fuerte

Para precisar el alcance de los ejemplos, supongamos una pareja de corrientes enteras de incrementos estacionarios que sea punto fijo de $\mathsf P$. Supongamos tasas deterministas $v(\rho),v(\rho+\delta)$ en ambos sentidos temporales y que los dos gradientes $A(0)-U_NA(0)$ sean integrables. Bajo (CU) la pareja tiene necesariamente la ley temporal auténtica de [A]. En particular la calibración en toda fila se deduce si se dispone del punto fijo exacto y estas hipótesis.

**Prueba.** En cualquier conjunto de filas consecutivas $i,\ldots,j$ partimos de la entrada en $i-1$ con la ley dada y de relojes completos independientes en las filas siguientes. Calculamos las corrientes y gradientes por (Cola). La invariancia exacta da consistencia al retirar cualquier número de filas por la izquierda. Por la derecha basta la causalidad espacial. Se obtiene una realización bilateral en el espacio por extensión de las leyes finitas. Hay estacionariedad temporal por la invariancia en incrementos. En cualquier tiempo fijo el perfil actual es independiente de los relojes estrictamente futuros, como se comprueba en toda caja finita iniciando a la izquierda de las coordenadas y relojes relevantes y usando la causalidad temporal de (Cola). La regla local de actualización es la de OSBD. Los gradientes tienen leyes estacionarias en espacio y tiempo de primer momento finito.

Para cada perfil sea $\bar r$ su densidad espacial de Birkhoff, inicialmente posiblemente aleatoria. La corriente en la fila cero dividida por $t$ converge en probabilidad a $v(\bar r)$ por [A] §2.1. En efecto, condicionalmente en cada perfil inicial típico se usa que su distancia máxima a la recta de pendiente $\bar r$ en $[-2t,0]$ tras anclar en cero es $o(t)$, el cono de Poisson hasta el instante $t$ y la ley de grandes números en la recta de esa pendiente. Se integra la probabilidad de fallo por convergencia dominada. La hipótesis de tasa determinista fuerza $v(\bar r)=v(r)$, con $r=\rho,\rho+\delta$ respectivamente. Como $v$ es no decreciente en toda la recta y estrictamente creciente en un entorno de cada $r$ por (CU), se tiene $\bar r=r$. Usamos entonces la unicidad y la representación como función de los relojes pasados de [A] §3 para cada una de las dos pendientes. Los relojes son los mismos y fijan el acoplamiento. Recuperamos así la ley conjunta de corrientes a través de los saltos en las marcas del reloj de cada fila.

El argumento no proporciona una tasa para pasar de (Aprox) a ese punto fijo al variar $\delta$. Las construcciones anteriores cuantifican precisamente una pérdida de uniformidad de tal paso.

**Una prueba que separa la segunda ley auxiliar.** Para $\delta$ fijo pequeño la mezcla de §9 tampoco es punto fijo exacto. En Palm de todas las marcas de entrada (sin sesgo por masa ni desacuerdo) condicionamos en

$$
P(-d-1,-d]\ge n,\qquad P(-d,0)=0,
$$

con $n\ge d^2$ y hacemos $n\to\infty$ manteniendo $d,\delta$ fijos. El soporte de marcas se lee en la corriente baja, pues todos sus saltos son positivos. En la mezcla la probabilidad condicional de desacuerdo en cero es al menos $w_d\nu/\pi_d>0$ para todo $n$. En efecto, la componente de perturbación tiene la misma ley del soporte, y en ella sólo queda la prueba Bernoulli.

En la ley auténtica un desacuerdo exigiría $\eta_0^{\rho+\delta}(0-)>0$. Por conservación y las $n$ marcas previas de aumento al menos uno, esto exige

$$
\eta_0^{\rho+\delta}(-d-1)+J_{-1}^{\rho+\delta}(-d-1,0)>n.
$$

La suma de la izquierda es finita y su ley no cambia con el condicionamiento en el reloj de la fila cero en $(-d-1,0)$ ni con la inserción en cero. Esto último usa la independencia conjunta de los estados iniciales y las filas aguas arriba con respecto a ese reloj futuro. La probabilidad condicional tiende a cero. La mezcla tiene tasas deterministas e inventarios integrables, así que por la unicidad recién probada queda excluida como punto fijo. La distinción utiliza eventos cuya probabilidad puede ser muy pequeña. No proporciona la cota requerida para las ventanas vacías ordinarias.
