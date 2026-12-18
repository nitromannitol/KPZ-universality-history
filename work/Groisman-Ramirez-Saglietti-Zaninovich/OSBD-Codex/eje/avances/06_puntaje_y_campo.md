# Un costo local realizable y el campo completo

**13 de diciembre de 2026.** Refuerzo de [01] y [02]. Una misma comparación simultánea da ambos signos para el defecto físico, sin usar las colas de bisección ni la comparación puntual de perfiles. La convergencia del libre es una entrada separada. La revisión de los insumos geométricos se especifica en §6.

## 1. Puntaje de injertos aislados

Se mantienen la ley y las escalas de [02, §1]. En una ventana de altura y duración a lo sumo $\ell^P$ se usan relojes de Poisson independientes de tasa uno, extendidos cuando sea necesario. Las cajas son de $M$ filas con duración $V=M\lambda$, $\lambda/\ell$ en un compacto de $(0,\infty)$. $K_{\log}$ en una cota designa un polilogaritmo ajustable en la ventana. Las afirmaciones simultáneas tienen excepción de probabilidad $O_A(\ell^{-A})$ para cada $A>0$. Se permiten extremos arbitrarios, con los dos límites laterales. Usamos la orientación reflejada de [M, §2] con canónica libre inferior y último cruce. Escribimos $D_I$ para el costo de exigir una marca en cada fila del intervalo $I$, $E^G=L-h_G^\circ$ para el defecto del perfil $G$ y $S_I=\sum_{r\in I}c_r$ para los costos individuales, con las convenciones de [02]. Se mantendrá un tope $B_*$ polilogarítmico común a todas las alturas y todas las pendientes. Para cada potencia de excepción requerida se toma suficientemente grande antes de probar las cotas de media y de inducir. Fijamos
$$
 u=\lceil\ell^{1/8}\rceil,\qquad L_0=\lceil\ell\rceil,\qquad
 m=\left\lceil\log^{12}(2+\ell^{2P+4})\right\rceil .
$$
Se aumentará la potencia de $m$ si es necesario en (Dur). Las escalas son iguales en todas las cajas de la ventana.

En cada fila visitada por la canónica $\pi$ ponemos $\bar c_r=0$. En las omitidas, si distan menos de $10L_0$ de algún borde ponemos $\bar c_r=B_*$. En las demás consideramos reemplazos entre dos marcas de $\pi$ de filas $i<r<j$, manteniendo las marcas extremas. Se exige
* $j-i<L_0$, y ninguna otra omisión de $\pi$ a distancia $\le6d$ de $r$, donde $d=\max(u,j-i)$,
* la cadena de reemplazo visita todas las filas estrictamente intermedias.

El costo es la pérdida en peso entre las dos marcas. Si el costo mínimo es $<B_*$ ponemos $\bar c_r$ igual a ese mínimo y elegimos un minimizador. Llamamos a esa omisión resuelta. Si no hay tal opción, ponemos $\bar c_r=B_*$. Llamamos fallidas a todas las omisiones de puntaje $B_*$, incluidas las de borde. Escribimos $\bar S_I=\sum_{r\in I}\bar c_r$.

Los intervalos $[r-2d,r+2d]$ de las resueltas son disjuntos por la condición sobre la mayor de las dos distancias $d$. Sólo hay una omisión en cada uno. El puntaje se lee en la canónica y los relojes de radio $6L_0$ y la distancia al borde. Una restricción entre cortes canónicos que conserva la fila $r$ sólo puede aumentar su puntaje. En efecto, si pasa a la zona de borde lo aumenta hasta el tope cuando está omitida. Si permanece en el interior, se conservan todas las marcas canónicas y todos los relojes entre las marcas extremas de los candidatos, por herencia.

En una caja **determinista** de altura $\ell^{1+c}\le M\le\ell^Y$, $c>0$ fijo, $Y<8/3$, y un intervalo $J$ con márgenes $\alpha M$ para $\alpha>0$ fijo, [01, (4)] implica
$$
 \mathbb E\sum_{r\in J}|\bar c_r-c_r|
 \le C_{\epsilon,c,\alpha,Y}\,q_M\ell^{-5/6+\epsilon}.               \tag{1}
$$
Se elige $b=\ell^\delta$ como en [01, §5] y se trabaja donde los $c_r$ son estrictamente menores que $B_*$ por la inserción de tiempo logarítmico de esa sección. En toda fila omitida de $J$ fuera de $\mathcal X$, un óptimo que la visita aporta un arco entre marcas comunes consecutivas que la encierran, tomando extremos ficticios cuando haga falta. Injertado solo tiene costo exactamente $c_r$, por optimalidad de la visita y no negatividad de los demás déficits. Por no pertenecer a $\mathcal X$, la longitud es $<L_0$, los extremos son reales, y no hay ninguna otra fila evitable con presupuesto $b$ en el radio $6d$. El arco visita por tanto todas las intermedias, pues de faltar alguna sería evitable por el mismo injerto. También se cumple el aislamiento. De aquí $\bar c_r=c_r$ en esa fila. En $\mathcal X$ se usa el tope, y fuera de la regularidad se usan momentos polinómicos. Se aplicó [01] con pendiente comparable, manteniendo $L_0$ y $u$ de la escala común. Sus pruebas sólo usan comparabilidad en esos radios.
## 2. Reparación simultánea hasta la última fila

En el evento simultáneo de (Dur) para la geodésica libre, huecos máximos $\le w=C_A\log(2+\ell^{2P+4})$ y cuentas por fila en todo intervalo de longitud $v$ a lo sumo $C(v+w)$, se tiene para $M\ge m$
$$
 D_{\{1,\dots,M\}}\le \bar S_{\{1,\dots,M\}}+K_{\log}.              \tag{2}
$$
Lo probamos también con un extremo temporal superior que sea una marca. La construcción final deja una marca en la última fila **antes** del extremo. Los gastos polilogarítmicos en esta sección se fijan sin usar $B_*$.

Sean $v_i$ los cortes de la canónica en la última marca hasta la fila $i$, repitiendo el corte anterior en una omitida y terminando en $v_M=V$ tras trasladar el origen. Recogen la misma cadena por maximalidad. Aplicamos [M, (12.2)] para $i<M$. Si la última marca de $i$ hasta $v_i$ es estrictamente posterior al corte reparado $u_{i-1}$ se sale en ella. De lo contrario se sale en la primera marca posterior a $\max(u_{i-1},v_i)$ o se termina en $V$ si no cabe. Una vez terminado se mantienen los cortes en $V$. Sea una racha mala un intervalo maximal de $u_i>v_i$. Su cabeza es una omisión, pues $u_{i-1}\le v_{i-1}$ al comenzar. En la posición $l$ de la racha, $u_i-v_i\le lw$ por inducción. Además $v_i\le u_{i-1}+w$, por ausencia de marcas entre esos dos tiempos si $v_i>u_{i-1}$. Si hubiese $m$ filas consecutivas en la racha, la duración libre de las primeras $m$ sería a lo sumo $2mw$, contradiciendo (Dur) que la hace $\ge c m\ell$. Esto incluye el caso en que ya se terminó.

En una fila mala se pierden como máximo $C(m+1)w$ marcas por la duración anterior y la cota por fila. En una buena se pierde sólo si la anterior era mala, y a lo sumo la misma cota por el retraso en la entrada. En la última fila vale también esa segunda regla. La carga por racha con su sucesora es por tanto $\le C'(m+1)^2w$. En los dos cortes que delimitan las filas $r-2d+1,\ldots,r+2d$ de cada resuelta, la reparación coincide con la canónica. En efecto no hay cabeza de racha a distancia $m$ hacia atrás, las filas de corte se visitan y están en el interior. Reponemos en esas filas la canónica con el injerto elegido, sin tocar los cortes. Se pueden usar las últimas marcas de la cadena resultante en cada fila, pues recoge al menos las previstas y el corte final del intervalo se conserva. El costo allí es a lo sumo $\bar c_r$. Las rachas iniciadas en resueltas y sus sucesoras están dentro de los intervalos cambiados. Fuera de ellos sólo se cobra a las fallidas, cada una a costo $\le B_*$ eligiendo $B_*$ mayor que $C'(m+1)^2 w$ y que el tope para (1).

Resta llegar a la última fila aunque la reparación anterior haya terminado antes. Si $M>m$, por (Dur) en las últimas $m$ filas y el retraso anterior, $u_{M-m}\le V-c m\ell+mw<V-(m+2)w$. Este corte no se tocó, ya que las resueltas están a distancia $\ge10L_0$ del borde. Para $M=m$ se usa el tiempo inicial. Conservamos el camino hasta $V-(m+2)w$. Está en una de las últimas $m$ filas. Desde allí salimos a la primera marca estrictamente posterior en la fila actual, y repetimos hasta la última fila, donde también cabe una marca antes de $V$. Se conservan todas las visitas ya realizadas y se completan las restantes. El camino anterior podía recoger en ese tramo a lo sumo $C((m+2)w+mw)$ marcas por la cota de cuentas. Esto prueba (2). Si $M<m$, el argumento con todas las rachas de longitud $\le M$ y el mismo cierre desde $V-(M+2)w$ da $D_{\{1,\dots,M\}}\le K_{\log}$ siempre que $V>(M+2)w$.
## 3. Ambos signos simultáneos

Bajo [01, (4)] y los insumos de [02] con $\xi=5/6$, para cada $\epsilon>0$ se tiene simultáneamente en todas las cajas comparables con $1\le M\le\ell^P$
$$
 \boxed{\quad
 \sup_{S\le G\le F}\big| E^G-Mv(\lambda)\big|
 \le C_{\epsilon,A}\ell^\epsilon
       \left(1+\sqrt{M/\ell}+M\ell^{-11/6}\right).
 \quad}                                                        \tag{3}
$$
La misma cota vale para $D_{\{1,\dots,M\}}$. Se trata de una estimación en probabilidad con cualquier potencia de excepción. No se toma la esperanza de una altura que vale $-\infty$ en la inviabilidad.

**Inducción para el puntaje.** Para todo $1<Y<8/3$ y $\epsilon'>0$,
$$
 \bar S_I\le |I|v(\lambda)+\ell^{\epsilon'}\sqrt{q_M}
       \quad(\ell\le M\le\ell^Y)                                \tag{4}
$$
simultáneamente para todo intervalo $I$. En efecto en [02, (C)] se puede usar $\bar S_J$ en el primer signo. A extremos fijos la media del exceso se acota por (I) y (1), pues $\sqrt{q_M}\ell^{-5/6}$ tiende a cero con margen. En los recortes las filas de $J$ mantienen márgenes $\ge10L_0$ y también queda dentro el radio de lectura. El puntaje es canónico local y acotado por $M B_*$ antes de retirar cualquier excepción. La recursión (TRm) de [02, §2] se aplica con el centro original y las constantes del puntaje fijas. En concreto, en el caso de dos encuentros se conserva el puntaje en la geodésica de vértices por coincidencia entre encuentros. En el fallo se conserva al recortar por herencia. Para esta recursión bastan los tres caminos geométricamente disjuntos y ordenados en el borde que falla, como se precisa en §6.

La base de [02, §4] es válida por $\bar S_I\le B_*N_\pi(I)$ y (SP). En cada banda superior se copia el primer signo de la inducción de esa sección. En toda partición entre cortes de la canónica, los puntajes globales están mayorados por los restringidos por §1. Los parciales y hojas usan (4) anterior. En los nodos internos, el exceso del centro es dominado por el máximo sobre pares de celdas truncado en $3\ell^{\varepsilon_0}\sqrt{q_{M'}}$, $M'$ la altura del nodo, por (4) anterior. Las desviaciones de centro y los números de celdas son exactamente los de [02, (N)]. Por la media que acabamos de verificar, la suma de esperanzas es $o(\ell^{\varepsilon_0}\sqrt{q_M}/\log\ell)$, y la independencia por generación de las variables truncadas da la misma cota de fallo $\exp(-c\ell^{d/2}/J_*)$. Esta inducción sólo usa el primer signo. No requiere una cota de cola a extremos fijos mejor que la primera media. Fijar $B_*$ en la escala raíz antes de la inducción es compatible con todas sus uniones, ya que sólo cambia un polilogaritmo.

**Parte superior del defecto.** Si $M\le\ell$, (SP) da $N_\pi\le C\ell^{\epsilon/2}$ simultáneamente. Para $M$ menor que la escala mínima de la condición de duración se puede usar directamente $N_\pi\le M$. Así (2) y la versión para $M<m$ bastan. Si $\ell\le M\le\ell^Y$, usamos (2) y (4). Para alturas mayores se dividen todas las filas en bloques equilibrados de alturas $m_i\asymp l=\ell^Y$, $m_i\le\ell^Y$, y se usan los cortes de la canónica. Como en [02, (G1)], por restricción del puntaje y (Dur),
$$
 \bar S_{\rm total}\le M v(\lambda)+
 K_{\log}q_M l^{-1/3}+C\ell^{\epsilon'}(M/l)\sqrt{q_l}.
$$
Se elige $Y$ con $(Y-1)/2>5/6-\epsilon/4$, $Y<8/3$, y $\epsilon'<\epsilon/4$. Como $Y/3>(Y-1)/2$, la cota con (2) da el lado superior de (3) para las visitas totales. Una cadena que visita todas las filas puede salir en la última marca de cada una antes de la final y terminar en ésta. Luego $E^G\le E^S\le D_{\rm total}$.

**Parte inferior del defecto.** Basta $E^F$, ya que $E^F\le E^G$ y $E^F\le D_{\rm total}$. Para $M\le\ell$ basta cero. Para $M\ge\ell$ sólo se considera $E^F\le Mv(\lambda)$. El argumento de [02, (G2)] con las colas simultáneas del libre a alturas entre $M/2$ y $M$ da para la fila terminal $j$
$$
 (M-j+1)/M\le K_{\log}(M^{-2/3}+\ell^{-3/2}).
$$
Si $M\le\ell^Y$ se aplica directamente [02, (U)] en la caja con $I=\{1,\ldots,j-1\}$, usando $E^F\ge D_I$. Se pierde a lo sumo $K_{\log}q_M(M^{-2/3}+\ell^{-3/2})$ además de $\ell^{\epsilon'}\sqrt{q_M}$. Si $M>\ell^Y$, se usan los bloques anteriores entre cortes del óptimo del plano, prolongados hasta la última fila con duraciones cero. La cota de tangentes [02, (G3)–(G4)] con pendiente base $\lambda$ acota la fracción de filas en bloques con pendiente fuera de $[\lambda/2,2\lambda]$ por
$K_{\log}(\ell^{-3/2}+M^{-2/3}+l^{-2/3})$. En los restantes se aplica (U) al intervalo de visitas anteriores a $j$. Usando la tangente de $v$ en $\lambda$, de pendiente negativa y acotada superiormente por $C/\ell$ en todo argumento no negativo, se obtiene
$$
 M v(\lambda)-E^F\le
 K_{\log}q_M(\ell^{-3/2}+M^{-2/3}+l^{-2/3})
       +C\ell^{\epsilon'}(M/l)\sqrt{q_l}.
$$
En ambos cálculos $q_M M^{-2/3}\le\sqrt{q_M}$. Se usaron sólo cotas simultáneas de una punta a alturas que crecen como potencia, tangentes y (U). No interviene la restricción ilustrativa $\nu\ge3$ de [02, §6]. Con ello queda probado (3).
## 4. Ley puntual

Sea $k=t^{a+o(1)}$ con $0<a<7/9$ fijo, $\ell=t/k$, $\nu=a/(1-a)$, $Q=k/\ell$, $R=k/\ell^{3/2}$ y $\sigma_0=\sqrt t\,k^{-1/6}=\sqrt\ell\, k^{1/3}$. El centro es
$$
 c(t,k)=t+2\sqrt{tk}-\kappa Q+b_P R,\quad
 \kappa=\left(\frac{1+\sqrt5}{2}+s_*\right)^{-1},\quad
 s_*=\frac{9\sqrt3}{4\pi}-\frac23,\quad
 b_P=2\kappa-\kappa^2\left(s_*+\frac16+\frac3{2\sqrt5}\right).
$$
La reflexión de [M, (2.17)] es válida a los extremos deterministas. Como $k=\ell^{\nu+o(1)}$, los tres términos de error en (3) divididos por $\sigma_0$, antes de la pérdida $\ell^\epsilon$, son
$$
 \ell^{-1/2}k^{-1/3},\qquad k^{1/6}/\ell,\qquad k^{2/3}\ell^{-7/3}.
$$
Todos decrecen como potencia si $\nu<7/2$. Al elegir $\epsilon$ menor que los márgenes, se tiene en la ley gráfica, con excepción de cualquier potencia,
$$
 \sup_{S\le G\le F}\left|
 \frac{h_G(t,k)-c(t,k)}{\sigma_0}
 -\frac{L(t,k)-t-2\sqrt{tk}}{\sigma_0}\right|=o(1).              \tag{5}
$$
Se usa [M, (3.1)] para concluir Tracy–Widom GUE. La escala $\widehat\sigma=\sigma_0(1+\ell^{-1/2})^{2/3}$ es equivalente. La uniformidad permite elegir perfiles según los relojes si son medibles. Para alturas con semilla o perfil que puede ser inviable se afirma convergencia en distribución, sin conclusión de momentos sin truncar.

## 5. Campo reiniciado

En $Q_i$ independientes de tasa uno en toda la recta, $i\in\mathbb Z$, tomamos los núcleos libres $P^{\rm raw}$ y de OSBD $B^{G,{\rm raw}}$ de [M, §§2.4 y 14.2], con perfil trasladado en cada inicio. Se usan los tiempos físicos $[u,v)$, ambas filas extremas incluidas, y las marcas de llegada cuentan. Las filas son de índice creciente en el reloj original. En $G$ la primera fila vale cero, las demás entre $-\infty$ y cero. Para $K=T^{a+o(1)}$, $\ell=T/K$, $Q=K/\ell$, $R=K/\ell^{3/2}$, ponemos
$$
 \beta=1+\ell^{-1/2},\quad \sigma=\sqrt T\,K^{-1/6}\beta^{2/3},\quad
 \tau=2T K^{-1/3}\beta^{1/3},\qquad
 \Phi(x,s)=(Ts+\tau x,\lfloor Ks\rfloor).
$$
Para $z=(x,s;y,t)$, $h=t-s>0$, $\zeta=y-x$, se evalúan los dos núcleos entre $\Phi(x,s)$ y $\Phi(y,t)$. Definimos
$$
 \chi(z)=(T+2\sqrt{TK})h+\beta\tau\zeta,\qquad
 \widehat\chi(z)=\chi(z)-(\kappa Q-b_P R)h,
 \quad P_n=(P^{\rm raw}-\chi)/\sigma,\quad
 \widehat B_n^G=(B^{G,{\rm raw}}-\widehat\chi)/\sigma .
$$
Para todo compacto $\mathcal C\subset\{s<t\}$ se tiene en el acoplamiento gráfico
$$
 \sup_{z\in\mathcal C}\sup_{S\le G\le F}
 |\widehat B_n^G(z)-P_n(z)|\xrightarrow{\mathbb P}0 .             \tag{6}
$$
**Extremos y los dos redondeos.** Se aplica una sola reflexión global $(u,i)\mapsto(-u,-i)$ del campo de relojes. En una caja determinista la ley de las filas reflejadas es la de (3). El evento simultáneo en la ventana reflejada sirve para todos los rectángulos de una malla temporal determinista, sin requerir independencia entre ellos. Para atender incluso los extremos que son marcas, elegimos una malla de paso $\Delta=\ell^{-B}$ en la ventana original, con $B$ grande según su grado polinómico y la potencia de excepción buscada. Salvo esa excepción cada celda contiene a lo sumo una marca de todas las filas juntas por el segundo momento factorial, y los vértices no son marcas casi seguramente. Para un rectángulo arbitrario de tiempos $[u,v)$ se usan el interior $[\lceil u\rceil_\Delta,\lfloor v\rfloor_\Delta)$ y el exterior $[\lfloor u\rfloor_\Delta,\lceil v\rceil_\Delta)$ con idénticas filas. Los pesos del libre y de cada perfil están encerrados entre sus pesos en esos dos rectángulos. Se prolonga el camino en su fila inicial y en su fila final, manteniendo su aporte inicial. Esto admite también una primera llegada en $u$. Los dos libres difieren en a lo sumo dos, pues basta retirar las marcas en las celdas extremas. En ambos redondeos se aplica (3) vía [M, (2.14)] y su versión con perfil que sigue de la misma biyección. La diferencia en el corrector $M v(V/M)$ por redondeo es $\le C\Delta/\ell^2$ por derivación. En consecuencia (3) vale para el defecto gráfico en todos los rectángulos considerados, con un error adicional acotado. Este argumento no compara dos alturas de semilla por el número de marcas retiradas.

**Centro y escala.** En $\mathcal C$ se tiene $M=\lfloor Kt\rfloor-\lfloor Ks\rfloor+1=Kh+O(1)$, $V=Th+\tau\zeta$, $V/M=\ell(1+O_{\mathcal C}(K^{-1/3}))$ y $\sqrt{V/M}\,M^{1/3}\asymp_{\mathcal C}\sigma$. Se ha preservado la fila extra. De aquí
$$
 |M v(V/M)-(\kappa Q-b_PR)h|
 \le C_{\mathcal C}\ell^{-1}(1+K^{2/3})=o(\sigma),
$$
porque $K^{1/3}/\ell^{3/2}\to0$. Junto con el cálculo de (5) se prueba (6). El supremo se reduce a los dos perfiles extremos y se puede tomar en la compleción de la ley de los relojes, por proyección sobre los parámetros de un compacto de sucesos borelianos. La prueba da excepción de potencia arbitraria para una tasa de error que decrece como potencia, fijado $a$ en el rango.

Por [M, Prop. 14.14] existe un acoplamiento del libre con un directed landscape $\mathcal L$ con convergencia casi segura sobre cada compacto. Se reconstruyen los relojes por su ley condicional en ese acoplamiento, como en [M, §14.5], conservando la ley gráfica a cada $n$. Resulta
$$
 \sup_{S\le G\le F}\sup_{z\in\mathcal C}
 |\widehat B_n^G(z)-\mathcal L(z)|\xrightarrow{\mathbb P}0.
$$
Éste es el enunciado para los campos reiniciados sin interpolar. La ley boreliana en la topología uniforme de un campo con discontinuidades aleatorias puede no existir, como muestra [revisión de 06, §7](revision_06.md). Para la convergencia débil ordinaria en $C(\{s<t\})$ con topología localmente uniforme, se usa la interpolación multilineal $I_n^G$ de malla determinista $1/n$ en las cuatro coordenadas, poniendo cero en vértices fuera del dominio o con valor no finito. Es medible para cada sucesión medible de perfiles. En un compacto ligeramente ampliado $\mathcal C'\subset\{s<t\}$ todos los valores son finitos simultáneamente con probabilidad tendiente a uno, por (3) y los dos redondeos. Allí
$$
 \sup_G\|I_n^G-\widehat B_n^G\|_{\mathcal C}
 \le 2\sup_G\|\widehat B_n^G-\mathcal L\|_{\mathcal C'}
       +\omega_{\mathcal L,\mathcal C'}(2/n).
$$
Se usa la convexidad de la interpolación y el módulo de continuidad del paisaje. El máximo de las cuatro diferencias entre extremos interpolados y extremos crudos da una cota medible para la izquierda y satisface la misma desigualdad. Así la distancia de los campos crudos a las interpolaciones tiende uniformemente a cero en probabilidad en la ley original. Por agotamiento compacto, $I_n^G\Rightarrow\mathcal L$ en $C(\{s<t\})$. Equivalentemente hay convergencia débil por esperanzas exteriores de los campos crudos, por tensión de las interpolaciones y continuidad uniforme de los tests acotados continuos cerca de compactos, usando la distancia tras $\arctan$ si hay infinitos. Es un resultado para reinicios en cada origen, sin afirmación sobre evoluciones desde un dato inicial macroscópico.

## 6. Alcance de las dependencias

(1) usa [01, (4)] en la banda con márgenes. (2) usa sólo (Dur), regularidad elemental y la construcción de [M, (12.2)]. El signo alto del defecto usa además el conteo de [05] y [04, (CI)], el empalme y (SP). El signo bajo usa [02, (U)] completo con [01, (5)]. Para los empalmes de [02] y [34, (TRm), (OC)] debe leerse [T, (B)] en la versión de tres caminos ordenados y geométricamente disjuntos. En el borde sin encuentro, la testigo entra entre los dos flancos y queda entre ellos, los cuales tampoco pueden encontrarse. La condición se impone en la rejilla dirigida común, con distinción de los dos lados de cada marca. Al restringir esos caminos a las franjas sucesivas conservan el orden de sus extremos. No se usa la inclusión refutada en [revisión de 02, §7](revision_02.md). La auditoría de la estimación de tres brazos y de la cadena de insumos se lleva por separado. (5) y (6) distinguen lo que da la comparación de las entradas de límite para el modelo libre. La potencia $5/6$ deja de dar un error despreciable para $k$ del orden de $\ell^{7/2}$. Esta prueba no establece el extremo.
