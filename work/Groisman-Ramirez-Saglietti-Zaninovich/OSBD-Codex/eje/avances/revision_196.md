# Revisión independiente de [196] · Separación máxima de geodésicas

**13 de diciembre de 2026. Dictamen favorable.** Revisé [196, §§1–3](196_separacion_maxima_de_geodesicas.md), versión con SHA-256 `0b3090e55996511cd37b66e7d51c824573510b9f771ff6bb8c21b74ca2e222e3`. El conteo simultáneo, las estimaciones de cola y los momentos se sostienen en los rangos indicados. No encontré una brecha matemática. Detallo dónde se usa que la lista de entradas es determinista y numerable, aunque las subfamilias y los instantes de separación puedan depender de la realización.

## 1. Conteo de posiciones y de intervalos

Fijemos $s,t,y$, $H=t-s>0$ y $I=[a,a+r/4]$ deterministas. Sea $F$ la lista de [196, §2] con las dos puntas incluidas. Por [183, §3](183_curvas_de_accion_casi_maxima_en_el_paisaje.md) existe simultáneamente para cada $x\in F$ una única geodésica $\Gamma_x$ hasta $(y,t)$, casi seguramente. Si dos se encuentran, la sustitución del sufijo de una por el de la otra conserva la acción por optimalidad de ambas restricciones y aditividad de [188, §2]. De aquí la coincidencia desde ese momento por unicidad para las puntas originales. Esto vale también para un encuentro aleatorio. Por continuidad, $x\mapsto\Gamma_x(v)$ es no decreciente en $F$ para todos los tiempos simultáneamente.

Para $0<h\le H$ sea $\phi_h(x)=\Gamma_x(s+h)$ y $D_h=|\phi_h(F)|$. Dividiendo $I$ en $\lceil r/(4h^{2/3})\rceil$ trozos, [195, (2)](195_confluencia_hasta_un_tiempo_fijo.md) y la desigualdad triangular dan
$$
                \|D_h\|_{2p}\le C_p(1+r/h^{2/3}),\qquad p\ge1 .
$$
Se puede agotar cada sublista por listas finitas y pasar por monotonía. La uniformidad en el horizonte en [195] es pertinente aquí. Al normalizar el tramo inicial con tiempo $h$ y espacio $h^{2/3}$ y quitar la recta del primer origen al destino, las entradas quedan en un intervalo de longitud uno y el horizonte es $H/h\ge1$. [191, (1)] controla la ventana de posiciones a tiempo uno con una variable de cola exponencial en la potencia $3/2$. Una curva por posición distinta da en ese tramo curvas disjuntas incluso en las puntas. Por eso [195, (1)] se aplica en cada ventana unitaria de salida. Para obtener orden $2p$ en la cuenta con ventana aleatoria se dispone del orden $4p$ en cada ventana fija, por [194, (1)] con $k$ suficientemente grande según $p$, como en [195, §§1–2]. No se presupone independencia al usar Cauchy con la cola de la ventana.

Considérese cualquier familia finita de subintervalos disjuntos en interiores, reteniendo los pares que se separan más de $r$ en algún instante de $[s+h,t]$. Ordenemos esos pares como
$$
                 a_1<b_1\le a_2<b_2\le\cdots\le a_m<b_m .
$$
Los instantes de separación pueden ser distintos. Por la coincidencia después de un encuentro se tiene
$$
   \phi_h(a_1)<\phi_h(b_1)\le\phi_h(a_2)<\phi_h(b_2)
                    \le\cdots\le\phi_h(a_m)<\phi_h(b_m).
$$
Se obtienen al menos $m+1$ posiciones distintas, incluso si dos intervalos comparten una punta. Así $m\le D_h-1$. Esta deducción evita tener que hablar de dos entradas consecutivas de una lista posiblemente densa.

Para $N_r(I)\ge m$ basta la existencia de una familia finita de $m$ intervalos. Es una unión numerable de eventos medibles, por elección medible de las geodésicas de [183, §3] y continuidad temporal. También $D_h$ es medible por agotamiento finito. Se puede tomar supremo sobre todas las familias sin elegir una familia maximizante.

## 2. De una sección a todos los tiempos

Tomo $h_0=\min(H,r^{3/2})$ y $h_j=2^{-j}h_0$ para $j\ge1$. En cada tramo $[s+h_j,s+2h_j]$ la separación de un par interior implica la separación de las dos geodésicas extremas de $I$ en ese mismo instante por orden. Sea $E_j$ el evento para estas últimas. El instante inicial no sirve a ningún par, por la longitud de $I$. Por la cuenta anterior y porque los tramos cubren el resto hasta $s+h_0$,
$$
   N_r(I)\le (D_{h_0}-1)
        +\sum_{j\ge1}(D_{h_j}-1)\mathbf 1_{E_j}.
$$
Esta desigualdad vale por realización. Aunque un par cuente varias veces, el lado derecho es común a todas las familias. Basta la intersección numerable de los eventos empleados para estos $h_j$.

Las dos rectas de referencia distan a lo sumo $r/4$. En $E_j$ al menos una de las dos geodésicas se aparta de su recta más de $3r/8$. Para cada extremo $z$ de $I$ aplico [191, (2)](191_control_local_sin_logaritmo_del_horizonte.md) con $B=2$, centro $(z,s)$, escala $h_j$, pendiente $(y-z)/H$ y déficit cero. Como $2h_j\le H$, la estimación cubre todo el tramo usado. Por unión y la cola de [191],
$$
                   \Pr(E_j)\le C e^{-c r^{3/2}/h_j}.
$$
Se ajusta la constante si el umbral de la variable de [191] está por debajo de uno. Por Hölder,
$$
 \|D_{h_j}\mathbf 1_{E_j}\|_p
      \le\|D_{h_j}\|_{2p}\Pr(E_j)^{1/(2p)}
      \le C_p(1+(2^j M)^{2/3})e^{-c_p 2^j M},
         \qquad M=\max(1,r^{3/2}/H).
$$
La suma de estas cotas es $\le C'_p e^{-c'_p M}$ al absorber la potencia en parte de la exponencial y usar $M\ge1$. El término $D_{h_0}-1$ se anula si $h_0=H$. En el otro caso su norma está acotada pues $h_0^{2/3}=r$ y entonces $r^{3/2}/H\le1$. Minkowski para las sumas parciales y convergencia monótona dan exactamente (4).

## 3. Ley de los incrementos y dos colas

Para desplazar las entradas en $\alpha$ y conservar el destino se usa la función afín
$$
                       \Delta_\alpha(v)=\alpha(t-v)/H .
$$
En [166, (1), §4](166_ley_conjunta_de_observaciones_cercanas_y_separadas.md) corresponde a escala uno, traslación temporal cero, traslación espacial $\alpha t/H$ y velocidad $-\alpha/H$. En toda partición la corrección de peso se suma hasta la misma corrección en el par de puntas. Así, si $\mathcal L'$ es el paisaje transformado, entonces $\Gamma^{\mathcal L}_{x+\alpha}(v)=\Gamma^{\mathcal L'}_x(v)+\Delta_\alpha(v)$ para todos los tiempos en el acierto de unicidad. El proceso de diferencia entre dos geodésicas a distancia inicial $d$ tiene la misma ley al desplazar las dos entradas, incluida su norma uniforme. Este paso usa la invariancia de un campo común a ambas. No se deduciría sólo de conocer por separado las leyes de las geodésicas.

Si $r\ge8d$, la lista determinista puede incluir los puntos $x+i d$ para $0\le i\le m=\lfloor r/(4d)\rfloor$ en $I=[x,x+r/4]$. Los intervalos sucesivos que cumplen el evento de separación forman una familia admisible en la misma realización. El número esperado es $m\Pr\{S_d(x)>r\}$ sin ninguna independencia entre pares. Como $m\ge r/(8d)$, (4) para $p=1$ da (2). Para $r<8d$ se tiene $\min(1,d/r)\ge1/8$, suficiente para la cota superior restante.

Para la cota inferior con $d\le r$, elijo primero $A\ge1$ con $C/A\le1/4$ para la constante de [195, (3)], luego $0<c_0\le 2^{-2/3}/A$. Así $h=(Ar)^{3/2}\le H/2$ en el rango de (1) y $d\le h^{2/3}=Ar$, hipótesis necesaria de [195, (6)]. La media de [195, (7)] sigue también del desplazamiento anterior con $\alpha=d$, usando la integrabilidad de [183, (4)]. Se tiene
$$
 \mathbb E[V_h\mathbf 1_{\{V_h>r\}}]
      \ge d(1-h/H)-r\Pr\{V_h>0\}\ge d/4,
       \qquad \mathbb E V_h^2\le C A d r .
$$
Cauchy da $\Pr\{S_d(x)>r\}\ge d/(16 C A r)$. Esto cubre el umbral estricto $r=d$, donde mirar sólo el instante inicial no alcanzaría. Para $d>r$ la probabilidad es uno.

Si se varía el destino, se intercambian prefijos, se observa en $t-h$ y se toma $\Delta_\alpha(v)=\alpha(v-s)/H$. En la versión hacia atrás de [191, (2)] la pendiente se toma en sentido temporal creciente. Así se conservan las cotas de las dos rectas, la ley de los incrementos y la media $d(1-h/H)$ mirando hacia atrás. No se necesita una simetría adicional de inversión temporal.

## 4. Órdenes de momentos y alcance

Sea $L=H^{2/3}$ y $0<d\le L$. La integral de cola de orden $p\ge1$ hasta $d$ da $d^p$. Entre $d$ y $8L$ la cota superior es
$$
                  C p d\int_d^{8L}r^{p-2}\,dr .
$$
Desde $8L$ se aplica (2) y el cambio $r=L u$ da a lo sumo
$$
              C p d L^{p-1}\int_8^\infty u^{p-2}e^{-c u^{3/2}}\,du,
$$
finito incluso para $p=1$. Así se obtiene la cota superior de (3). Para $d<c_0 L/2$ el tramo $[d,c_0 L]$ aporta por abajo $c d\log(c_0 L/d)$ en orden uno y
$$
       \frac{c p d}{p-1}\big((c_0 L)^{p-1}-d^{p-1}\big)
                       \ge c'_p d L^{p-1}\qquad(p>1).
$$
En orden uno, al agregar $d$ se obtiene comparabilidad con $d(1+\log(L/d))$ porque $c_0$ es absoluto. Para $d\ge c_0 L/2$ basta $S_d(x)\ge d$ en ambos casos.

La cota de $N_r(I)$ permite elegir familias con el paisaje dentro de la lista determinista. Las cotas de una pareja son uniformes en los parámetros deterministas y no autorizan su elección adaptativa. En la frase inicial de [196] el orden $d/r$ se entiende en $d\le r\le c_0 H^{2/3}$, con saturación para $r<d$. La mejora exponencial de (2) se aplica para $r\ge8d$. Como detalle de edición, en §2 falta abrir la fórmula $D_{h_j}\mathbf 1_{E_j}$ después de «a lo sumo».
