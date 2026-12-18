# Segunda lectura de III.82 · Regularidad de potencia de la velocidad

14 de diciembre de 2026, Santiago de Chile (UTC−03). Revisión matemática independiente del original [V181](../../objetivo_2/forma/potencia_v.md), líneas 1–137. Los números de línea corresponden a las notas sueltas del directorio [forma](../../objetivo_2/forma/).

**Veredicto.** Verifiqué la implicación desde los enunciados anteriores de III.53–81, concedidos en sus versiones sin (CU). El argumento de V181 da para cada intervalo compacto $K\subset(-\infty,r_*)$ un exponente $\alpha_K>0$ y una constante $C_K<\infty$ con $|v'(x)-v'(y)|\le C_K|x-y|^{\alpha_K}$ en $K$. La revisión es local a esta implicación. No recalifica las pruebas de sus insumos. No usé duplicación, comparabilidad de $w_h$ con $h$, límite browniano, paisaje, pruebas posteriores ni dictámenes. Detallo en particular tres cuestiones que podrían invalidar la inferencia si se alteraran los cuantificadores.

1. La constante para el precio desplazado debe ser independiente de $A$. El índice a partir del cual sirve puede depender de $A$.
2. La independencia de losas se aplica a listas deterministas. La elección del camino y de las losas excepcionales puede depender de todos los relojes.
3. La probabilidad de éxito en una tira es uniforme en su centro determinista. Nunca se exige éxito simultáneo en todos los centros de la recta.

## 1. Fuentes y alcance

Recalculé SHA-256 sobre los archivos, con coincidencia en [VERSIONES.tsv](../VERSIONES.tsv). Todas las fechas de modificación de esta tabla son del **13 de diciembre de 2026** en Santiago (UTC−03).

| Versión | Fuente y líneas | Hora | SHA-256 |
| --- | --- | --- | --- |
| V181 | potencia_v.md 1–137 | 22:44:18 | b084356abe480c047822bfee72a0b4d0354b42341a762ab45d6639c2bfbdde03 |
| V156 | cruces.md 9–17, 25–32 | 23:32:23 | b68013866c326de8aee7209313d37967431cc92bb47b96c2dedaa0f373643921 |
| V170 | extremos.md 76 | 21:19:55 | c172d9a01a48a5ae8977708eda4c7cea09fb93012186e04cf8352be7f0513562 |
| V161 | diferenciabilidad.md 3–10 | 21:19:55 | 66bcc67313d20644df5ca3674427c072beaacad854f818c77a7078b350725d75 |
| V173 | limite_colas.md 3, 7–26 | 21:30:53 | e0074de208a575f187541ca9c281b07faec482e9d14d45867b2c9268817abcbb |
| V194 | velocidades.md 53–64 | 21:37:23 | 84b7c961c0f01467bec80e5426b58297a1137100392dfe41391d0b7b24ea7577 |
| V152 | concavidad.md 3–7, 42–46, 60–62 | 21:35:25 | 7b5e62a65e7d22d60dff61b10090cb2f044010bd18132c456eb951b4440e53fa |
| V195 | ventanas.md 80–101 | 23:31:07 | 81b66ee85660c0466d52cd0eaee6c4dab4cca993ab749be12104ee53fe4d056a |
| V169 | estirado.md 22–35, 51–55 | 22:30:18 | 5ff40caeb6be3b3d4e3f611a10861ee24e32fc3047785a103b59d402403406b7 |
| V162 | difusivo.md 3–19 | 22:41:07 | 028a437bd4957c861413b60c2eaac9fac04aceb9a63b2465d9a9bf82b46c0bff |
| V171 | franja.md 3–23, 54–56 | 22:39:32 | 6fa9b74269415414efc0118a44d5b53937cad982ddca3f582312f97d89df32ee |
| V189 | replicas.md 3–16, 65–69, 84–96 | 22:41:07 | 65cd418ae477337b412155dfa4acbc915cbba5fe1d3026b0cc6947c3472d8b88 |

Concedo la dualidad $g(c)=\min_r[v(r)-rc]$, $r=-g'(c)$, $c=v'(r)$, la continuidad y estricta monotonía de $v'$ interior y el equilibrio $\mu_r$ de gradientes $\eta_i=h_{i-1}-h_i$, estacionario y espacialmente invariante, con flujo $j=v(r)$ (V161, V173 y V152). Los cortes son ordinarios. Se parte de $\mu_r$ con relojes futuros independientes de tasa uno. Las alturas absolutas se pueden anclar en cero en la fila cero al inicio. Por conservación del gradiente medio y por el flujo, para $x,y\in\mathbb Z$ deterministas,
$$
X_{x,y}(t)=h_y(t)-h_x(0)+r(y-x)-jt,\qquad \mathbb E X_{x,y}(t)=0 .
$$
En el acoplamiento con esos relojes, $h_v(t)\ge h_u(0)+H(\pi)$ para cada camino válido $\pi$ de $u$ a $v$. Es la desigualdad iterada en cada marca. El premio de un camino cuenta sólo las marcas cobradas con la convención de V156. Para un máximo entre extremos inaccesibles se usa $H=-\infty$. La parte positiva del máximo vacío de excesos se toma cero. No se utiliza $H^+$ como testigo de acceso.

Escribo $Z_z(\pi)=H(\pi)+z\Delta i-v(z)\tau$ para duración $\tau$ y $Z=Z_r$. Para una franja determinista acotada en espacio y tiempo la información necesaria está en la restricción de las marcas a la franja. Basta enumerar los saltos y las marcas cobradas, y verificar los extremos de cada tramo lineal en coordenadas relativas. V170, línea 76, cubre la medibilidad con cortes variables. V171 permite tomar los límites a los dos lados de una marca. Las fronteras temporales deterministas de losas no contienen marcas casi seguramente, simultáneamente para las filas y losas numerables.

## 2. Elegir la escala y controlar las constantes de precio

**V181, líneas 11–52.** El caso de un solo punto en $K$ es inmediato. Si falla el enunciado en un intervalo no degenerado, para cada $\alpha_i\downarrow0$ con $0<\alpha_i<1/2$ se tiene $\sup_{u>0} m(u)u^{-\alpha_i}=\infty$. En efecto, los puntos medios de pares de $K$ pertenecen a $K$, y su semidistancia da el radio. La extensión constante de $v'$ desde $K'\supset K$ es continua, acotada y monótona. Aquí $K'$ es un compacto interior con margen positivo. Entonces $m(u)=\max_{x\in K}w_u(x)$ es continua y $0\le m\le1$. En $u$ mayor o igual a un umbral suficientemente pequeño existe un máximo del cociente de valor $>i$, pues éste decae a cero en infinito. Su radio $s_i$ cumple $s_i<i^{-1/\alpha_i}$ para $i>1$. En un centro maximizante $r=r_i$ y para $s=s_i$,
$$
w=w_s(r)>0,\qquad w_u(r)\le m(u)\le w(u/s)^{\alpha_i}\quad(u\ge s).
$$
Esto vale incluso donde el intervalo de radio $u$ cruza el borde de $K'$. Con $\eta_i=\min(e^{1/\sqrt{\alpha_i}},s_i^{-1/2})$, $h=\eta_i s$, se verifican $\eta_i\to\infty$, $\eta_i^{\alpha_i}\le e^{\sqrt{\alpha_i}}\to1$, $h\le\sqrt s\to0$. Sea
$$
a=v'(r-s),\quad c=v'(r),\quad b=v'(r+s),\quad
B=h^{-1},\quad R=B^2,\quad T=R/w .
$$
Las tres velocidades están en un compacto interior de $(0,1)$ para $i$ grande. En particular $a<c<b$ y $w=b-a$. Para todo $A\ge1$ fijo,
$$
0\le \rho_i(A)=\frac{w_{Ah}(r)-w}{w}\le(A\eta_i)^{\alpha_i}-1\longrightarrow0.
$$
Para $(e,\xi)=(a,-1)$ o $(b,1)$ y $z=r+\xi Ah$,
$$
v(z)-j-\xi Ah e
=\int_0^{Ah}\xi[v'(r+\xi u)-e]\,du
\le Ah\,w\,\rho_i(A).
$$
El integrando es no positivo hasta $s$ y luego está entre cero y $w_{Ah}(r)-w$ en ambos casos. La desigualdad sólo requiere una cota por arriba. Además, por el apoyo $r+\xi s$,
$$
0\le j-re-g(e)=\int_0^s \xi[e-v'(r+\xi u)]\,du\le sw,\qquad
\frac{swT}{B}=\frac{s}{h}\to0.
$$
En especial nada exige que los incrementos hacia izquierda y derecha sean comparables.

Para $|z-r|\le Ah$, la monotonía y la inclusión de intervalos dan
$$
\frac{\overline w_h(z)}w
\le\eta_i^{\alpha_i}\sum_{k\in\mathbb Z}2^{-|k|}(|k|+A+1)^{\alpha_i}
\longrightarrow 3\quad\text{en el miembro derecho}.
$$
Para cada $A$ fijo domina un múltiplo de $2^{-|k|}\sqrt{|k|+A+1}$. La cota $4$ a partir de un índice $i(A)$ sirve para todo $A$ prefijado. Tomo un compacto intermedio $K\subset K''\subset K'$, con margen positivo en ambas inclusiones, y aplico AnchuraLocal de V189 con intervalo $K''$ y extensión desde $K'$. Así
$$
\sup_{|z-r|\le Ah} U_z(T)\le C(h^{-1}+4hwT)=5CB .
$$
Aunque $A$ se elija muy grande, $C$ es el mismo por el compacto intermedio. En V189, líneas 8 y 65–69, la escala auxiliar para $r$ tiene primer término $h^{-1}+hw_h(r)T\le3B$ eventualmente y los otros tres términos se acotan tomando $A=1$. Por MomentoFranja, $\sup_{t\le T}\|X_{0,\lfloor ct\rfloor}(t)\|_p\le C_pB$.

Por DifusivoLibre, a tiempo determinista $u$, la oscilación
$$
O_u(x,L)=\max_{|q-x|\le L,\ q\in\mathbb Z}
|h_q(u)-h_x(u)+r(q-x)|
$$
tiene norma $p$ a lo sumo $C_p\sqrt{L+1}$ para $x$ entero. Para extender a la izquierda basta anclar en el extremo izquierdo de la ventana y usar dos veces el máximo hacia la derecha. Al cambiar el destino en el tránsito anterior resulta
$$
\sup_{\substack{t\le T,\ x,y\in\mathbb Z\\ |y-x-ct|\le C_0R}}\|X_{x,y}(t)\|_p\le C_{p,C_0}B .
\tag{1}
$$
El orden $p$ es fijo. Se controla la norma de cada tránsito, sin tomar dentro de la norma un supremo sobre tiempos.

## 3. Conteo a todas las variaciones y penalización de un camino largo

**V181, líneas 55–74.** Fijados $A,e,i$ admisibles, sea $\mathcal L_{k,n,l}$ la franja de radio $lR$ y centro $eu+nR$ con tiempo absoluto $u$ de la losa $k$. Los dos precios y las dos orientaciones de tiempo fijo en V171 producen cuatro máximos positivos. El centro puede moverse a velocidad $e$ aunque $v'(z)\ne e$. Cada máximo tiene cola exponencial a escala $C\sqrt l B$ por la sección anterior. El supremo $Y_{k,n}$ de la suma dividida por $Bl^{3/4}$ sobre $l\ge1$ entero satisface, para $x\ge1$,
$$
\mathbb P(Y_{k,n}>x)\le C\sum_{l\ge1} e^{-d x l^{1/4}}
\le Ce^{-d x/2}\sum_{l\ge1}e^{-d l^{1/4}/2}.
$$
Se ajustan constantes para obtener $Ce^{-d x}$ en $x\ge0$. No hace falta independencia entre máximos de la misma losa.

Para una lista de $N$ centros enteros desde $n_0=0$ de variación $\le qN$, $q=1,2,4,\dots$, si al menos $m$ valores superan $x$, elegimos $m$ de sus tiempos. En esos tiempos, los módulos de los incrementos de índices desde cero suman a lo sumo $qN$ por la desigualdad triangular. Por los signos y las composiciones débiles con holgura, la probabilidad de que exista tal lista queda acotada por
$$
\binom Nm 2^m\binom{qN+m}m(Ce^{-dx})^m
\le [C_1q(N/m)^2e^{-dx}]^m.
$$
Sólo se pide independencia en los $m$ tiempos especificados. Con $L=C_2\log(2+q)$, nivel $x=L+j'$ y $m=\lceil Ne^{-dj'/4}\rceil$, $j'\in\mathbb Z_{\ge0}$, el corchete es a lo sumo $(2q)^{-1} e^{-dj'/2}$ eligiendo $C_2$ suficientemente grande. Esta última cota es sumable en las parejas diádico–entero y el corchete elevado a $m$ converge a cero para cada pareja fija. Por convergencia dominada el costo de la unión es $o_N(1)$. En particular quedan cubiertos los niveles con $m=1$, que podrían corresponder a una única losa excepcionalmente rentable. En el complemento, la cantidad de excedencias es $<\lceil Ne^{-dj'/4}\rceil$ y por tanto $\le Ne^{-dj'/4}$. Por niveles,
$$
\sum_{k<N}Y_{k,n_k}^4
\le NL^4+N\sum_{j'\ge0}(L+j'+1)^4e^{-dj'/4}
\le C N\log^4(2+q).
\tag{2}
$$
Esta cota es simultánea en todas las listas y en $q$. Una suma sobre todos los enteros $q$ con el mismo mayorante no daría la sumabilidad usada aquí.

**V181, líneas 76–96 y V169, líneas 22–35.** Para cada $i$ fijo y suficientemente grande, $sw>0$ es fijo. Pongo $m=\lfloor eNT\rfloor$, $e_N=m/(NT)$. Por continuidad de $g$ y por $0\le j-re-g(e)\le sw$, para $N$ suficientemente grande se tiene $j-re_N-g(e_N)\le 3sw/2$. PuenteForma de V156 con tolerancia $sw/4$ da un camino de esos extremos con $Z\ge -2swNT$ con probabilidad que tiende a uno en $N$. Esta aplicación permite que la tasa de la cota de acceso degenere en $i$.

Escribo $R D_k=\sup_{0\le u\le T}|i(kT+u)-i(kT)-eu|$ y $Q=N^{-1}\sum D_k$. Al redondear $(i(kT)-ekT)/R$ al entero más próximo, resulta $\sum_{k=1}^{N-1}|n_k-n_{k-1}|\le N(1+Q)$. La trayectoria en cada losa está en $\mathcal L_{k,n_k,l_k}$ con $l_k=2+\lceil D_k\rceil\le3+D_k$. Corto donde se alcanza el supremo, admitiendo límite por la izquierda. El número de marcas sobre un trayecto es finito casi seguramente, pues se queda entre sus dos filas extremas. Si el máximo está justo antes del salto, el corte se aproxima por tiempos anteriores al salto, que pertenece así al sufijo. Si está justo después, el prefijo contiene el salto. Se permite que una de las piezas sea vacía. No se pierde ni se duplica el premio de una marca.

Sean $d_{k,1},d_{k,2}$ los desplazamientos menos $e$ por las duraciones. Se cumplen $|d_{k,1}|=RD_k$ y $\left|\sum_{k,j'}d_{k,j'}\right|\le1$ por el único redondeo del destino global. Luego
$$
\sum_{k,j'}(\xi d_{k,j'})^+
=\tfrac12\left(\sum_{k,j'}|d_{k,j'}|+\xi\sum_{k,j'}d_{k,j'}\right)
\ge (RNQ-1)/2 .
$$
En una pieza con $\xi d>0$,
$$
Z=Z_z-Ah\,\xi d+[v(z)-j-\xi Ah e]\tau .
$$
En las restantes se conserva $r$. Los prefijos usan el máximo de tiempo inicial fijo y los sufijos el de tiempo final fijo. Ambas piezas caben en la misma franja elegida por el centro al inicio de la losa. Esto permite usar V171 en lugar de importar las hipótesis de escala de V169. Con $hR=B$ y $hwT=B$ resulta
$$
\frac{Z(\pi)}{NB}
\le \frac1N\sum_{k<N} l_k^{3/4}Y_{k,n_k}
-\frac A2 Q+\frac A{2RN}+A\rho_i(A).
\tag{3}
$$
Eligiendo el diádico mínimo $q\ge1+Q$ en (2), por Hölder el primer sumando queda acotado por $C(1+Q)^{3/4}\log(3+Q)$. Para $\mu>0$ fijo, el cociente de esta función por $Q$ es acotado en $Q\ge\mu$ y tiende a cero en infinito. Elijo $A\ge1$ para que este cociente sea $\le A/4$. Tomo $i$ suficientemente grande para las cotas anteriores, $\rho_i(A)<\mu/16$ y $2s/h<A\mu/8$, y luego $N$ con $1/(2RN)<\mu/16$. Si $Q\ge\mu$, (3) da $Z/(NB)<-A\mu/8<-2s/h$. En consecuencia, para cada $i$ suficientemente grande, con probabilidad tendiente a uno al crecer $N$ existe un camino con
$$
Z/(NB)\ge-2s/h,\qquad Q\le\mu .
\tag{4}
$$
Incluso una sola excursión arbitrariamente grande se absorbe en (3). No se ha supuesto un control separado de la fila final de cada losa.

## 4. La tira delgada y la comparación con un único equilibrio

**V181, líneas 99–113 y adaptación de V195, líneas 80–101.** Denoto por $P(\delta)$ el máximo positivo de $Z$ a duración completa $T$ en la tira de radio $2\delta R$, velocidad $e$ e intercepto real $u_0$. Fijo $\epsilon>0$ y elijo enteros $x,y$ a distancia $\le1$ de los extremos de la recta central. Como $|y-x-cT|\le wT+2=R+2$, por (1) $X=X_{x,y}(T)$ está centrada y $\|X\|_2\le C B$. Con $p_X=\mathbb P(X>\epsilon B/2)$,
$$
\tfrac12\epsilon B p_X\le\mathbb E X^+=\mathbb E X^-
\le CB\sqrt{1-p_X}.
$$
Así $1-p_X\ge d_\epsilon=\min(1/2,\epsilon^2/(16C^2))>0$. Este paso de V195 sólo usa el segundo momento de la parte negativa. Aquí se aplica al tránsito ordinario.

Fijo $0<\gamma<1$ para el radio exterior $\gamma R$ (la $\alpha$ de V181, línea 113). Para $0<\delta<\gamma/8$ fijo e $i$ suficientemente grande, sirven las traslaciones enteras $j'\lceil4\delta R+3\rceil$ con $0\le j'\le\lfloor\gamma/(12\delta)\rfloor$. En efecto el paso es $\le6\delta R$ si $\delta R\ge2$, por lo que las tiras de radio $2\delta R$ quedan en el radio exterior y separadas por más de una fila. Los sucesos $P(\delta)>\epsilon B$ en estas copias son idénticos en ley e independientes. Sus conjuntos de espacio y tiempo son disjuntos. Aunque un mismo reloj de fila se observe a tiempos diferentes, sus restricciones a intervalos disjuntos son independientes.

Si una copia tiene éxito con puntas $u,v$, en **el mismo** equilibrio para todas,
$$
X\ge Z(\pi)+[h_u(0)-h_x(0)+r(u-x)]
              -[h_v(T)-h_y(T)+r(v-y)] .
$$
Por lo tanto el éxito de alguna copia implica $X>\epsilon B/2$ salvo que $O_0(x,\gamma R+2)+O_T(y,\gamma R+2)>\epsilon B/2$. Esta excepción cuesta a lo sumo $C(\sqrt\gamma+B^{-1})/\epsilon$, uniformemente en la cantidad de réplicas. Elijo primero $\gamma$ suficientemente pequeño y luego $i$ grande para hacerla $\le d_\epsilon/2$. No se ha condicionado el equilibrio al éxito de la trayectoria. Si $p_*$ es la probabilidad ordinaria de éxito de una copia y $M$ su número,
$$
(1-p_*)^M\ge d_\epsilon/2,\qquad p_*\le M^{-1}\log(2/d_\epsilon).
$$
Al tomar $\limsup_i$ y luego $\delta\downarrow0$ se obtiene probabilidad nula en el límite, uniformemente en $u_0$ y las dos velocidades.

Para $\delta\le1/2$ el máximo positivo está dominado por el de V171 en radio $R$, de tiempo final fijo. Por $U_r(T)\le CB$ existe $\lambda>0$ independiente de $\delta$ tal que $\mathbb E e^{2\lambda P(\delta)/B}\le C$. Separando en el nivel $\epsilon B$ y aplicando Cauchy–Schwarz,
$$
1\le\mathbb E e^{\lambda P(\delta)/B}
\le e^{\lambda\epsilon}+\sqrt{C p_*}.
$$
Primero $i\to\infty$, luego $\delta\downarrow0$ y al final $\epsilon\downarrow0$ prueban TiraPotencia. El uso de una franja mayor evita restricciones sobre el radio mínimo de V171. No se requieren las prolongaciones de semilla de V195.

## 5. Losas ordinarias y excepcionales

**V181, líneas 115–123 y adaptación de V194, líneas 53–64.** Supongo que para $\epsilon,\delta>0$ fijos, en una subsucesión hay un centro determinista y una de las dos velocidades con probabilidad $\ge p>0$ de que falte un camino de duración $T$ en radio $\delta R$ con $Z\ge-\epsilon B$. Tanto la velocidad como el centro podrían depender de $i$. Elijo $\eta>0$ con $4\eta<\min(\delta,1)$. Es un parámetro nuevo, distinto del factor de aumento $\eta_i$ de la escala. Por TiraPotencia, achicando $\eta$ y avanzando en la subsucesión,
$$
\sup_{u_0,e}\log\mathbb E e^{\lambda P(\eta)/B}
\le\lambda\epsilon p/32 .
\tag{5}
$$
Esta elección es anterior a la de $\mu$ y $A$.

Para cada lista determinista de centros laterales de paso $\eta R$, considero las $N$ tiras de radio $2\eta R$, una en cada losa con velocidad $e$ y su correspondiente centro. Cada una, una vez trasladada en tiempo y por un número entero de filas, cabe en la tira original de fallo, porque $(\delta-2\eta)R>1$ para $i$ grande. La traslación de tiempo incorpora el corrimiento $ekT$ de la recta. Por inclusión de sucesos y estacionariedad, cada fallo $F_k$ a nivel $-\epsilon B$ tiene probabilidad $\ge p$. Los indicadores son independientes entre losas a lista fija. Para $t=\log 2$,
$$
\mathbb P\!\left\{\sum_k\mathbf1_{F_k}<pN/2\right\}
\le e^{tpN/2}\big(1-p(1-e^{-t})\big)^N
\le e^{-p(1-\log 2)N/2}.
$$
Los máximos $P_k(\eta)$ también son independientes entre losas a lista fija. Por (5),
$$
\mathbb P\!\left\{\sum_k P_k(\eta)>\epsilon p NB/16\right\}
\le e^{-\lambda\epsilon p N/32}.
$$
Se suman los dos costos por unión. No se necesita independencia entre $F_k$ y $P_k(\eta)$.

Sea $\theta=\mu/\eta$. La lista del camino de (4) se construye en la coordenada $y_k=i(kT)-ekT$. Se parte de centro cero. Si $y_k$ dista a lo sumo $\eta R$ del último centro se lo conserva. En otro caso se redondea $y_k$ al múltiplo más cercano de $\eta R$. Desde el cambio anterior, incluido el inicio, se gastó al menos medio paso de variación de la sucesión $y_k$. El salto del centro cuesta a lo sumo esa variación más un paso, luego a lo sumo tres veces la variación gastada. Los tramos entre cambios son disjuntos y $\sum_k|y_{k+1}-y_k|\le R\mu N$. La variación de los índices es $\le3\theta N$. Con $d=\lfloor3\theta N\rfloor$, hay a lo sumo $2^d\binom{N+d}{d}$ listas por signos y composiciones débiles. Si $d>0$,
$$
\frac1N\log\left(2^d\binom{N+d}d\right)
\le \frac dN\log\!\left(\frac{2\mathrm e(N+d)}d\right)
\le 3\theta\log\!\left(\frac{2\mathrm e(1+3\theta)}{3\theta}\right).
$$
Para $d=0$ el costo es cero. Esta tasa tiende a cero con $\theta$. Eligiendo $\theta$ suficientemente pequeño se preservan las dos estimaciones simultáneamente en las listas, con probabilidad tendiente a uno en $N$.

Fuera de $E=\{k:D_k>\eta\}$ la trayectoria cabe en la tira de radio $2\eta R$. Además $|E|\le\theta N$. Para las excepciones uso la lista gruesa de (3), de paso $R$ y variación $\le2N$ si $\mu\le1$. Aunque $E$ dependa de todo el camino, (2) con $q=2$ y Hölder dan
$$
\frac1{NB}\sum_{k\in E} Z(\pi_k)^+
\le \frac1N\left(\sum_{k\in E}l_k\right)^{3/4}
                 \left(\sum_{k<N}Y_{k,n_k}^4\right)^{1/4}
\le C(3\theta+\mu)^{3/4}\le C'\theta^{3/4}.
$$
Aquí $\sum_E l_k\le3|E|+\mu N$ y la pieza completa usa el máximo del precio $r$. Este cálculo vale para cualquier subconjunto admisible y evita contar $E$ o pedir momentos condicionales en él. La constante $C'$ puede fijarse antes de $A$ por las secciones 2 y 3.

Pido además $\theta\le p/4$ y $C'\theta^{3/4}\le\epsilon p/16$. Quedan al menos $pN/4$ fallos fuera de $E$. En esas losas cada camino de la tira paga al menos $\epsilon B$. En las demás losas fuera de $E$ basta pagar los máximos positivos. Así el camino de (4) satisface
$$
\frac{Z(\pi)}{NB}\le-\epsilon p/4+\epsilon p/16+\epsilon p/16=-\epsilon p/8 .
$$
Tomo los parámetros en el orden $\epsilon,\delta,p$, luego $\eta$, después $\theta,\mu=\eta\theta$ y luego $A$ en (3). Elijo un índice de la subsucesión suficientemente avanzado para todos los umbrales y $2s/h<\epsilon p/8$. A ese índice fijo hago crecer $N$. La intersección de los sucesos de (2), (4) y los dos controles sobre las listas tiene probabilidad tendiente a uno y es imposible. Se obtiene así la afirmación de V181, línea 117. En particular no se intercambian los límites en $i,N$.

## 6. Contradicción y alcance del resultado

**V181, líneas 125–137.** En una misma realización del equilibrio a $r$ pongo $m_e=\lfloor eT\rfloor$, $X_e=X_{-m_e,0}(T)$. La recta desde $-m_e$ con velocidad $e$ acaba a distancia $<1$ de cero. Para $\epsilon,\delta>0$ fijos el fallo $F_e$ de la sección anterior en esa tira tiene probabilidad $o_i(1)$. Por la comparación de trayectorias de la sección 4, en el éxito
$$
X_e^-\le\epsilon B+O_0(-m_e,\delta R+1)+O_T(0,\delta R+1).
$$
En el fallo se tiene $\mathbb E[X_e^-\mathbf1_{F_e}]\le CB\sqrt{\mathbb P(F_e)}$ por (1). No es necesario conocer la ley de los gradientes condicionada al fallo. Usando el centrado,
$$
\frac{\mathbb E|X_e|}{B}
=\frac{2\mathbb E X_e^-}B
\le 2\epsilon+C(\sqrt\delta+B^{-1})+C\sqrt{\mathbb P(F_e)} .
$$
Se toma $\limsup_i$ y luego $\epsilon,\delta\downarrow0$. Ambas primeras normas son $o(B)$, sin independencia entre los dos extremos. Sea $n=m_b-m_a=R+O(1)\to\infty$. El signo de la resta, con $S_n=h_0(0)-h_n(0)$, es
$$
X_a-X_b=h_{-m_b}(0)-h_{-m_a}(0)-rn
\ \stackrel{\mathrm{ley}}{=}\ S_n-rn .
$$
Por tanto $\|S_n-rn\|_1=o(B)$. Por PisoLibre de V162, líneas 11–19, $\inf_{r\in K}v(r)/v'(r)>0$ y para $n$ grande se tiene $\|S_n-rn\|_2\ge d\sqrt n$ uniformemente. DifusivoLibre a orden cuatro da $\|S_n-rn\|_4\le C\sqrt n$. Interpolando,
$$
\|S_n-rn\|_1
\ge\frac{\|S_n-rn\|_2^3}{\|S_n-rn\|_4^2}
\ge d^3C^{-2}\sqrt n\sim d^3C^{-2} B .
$$
Es la contradicción buscada incluso para pendientes variables $r_i$ que converjan al borde de $K$. El margen se toma en $K'$ y no se exige uniformidad al acercarse a $r_*$ o a $-\infty$. La prueba proporciona existencia del exponente local, sin fijar su valor ni deducir una cota inferior de orden lineal para el ancho.
