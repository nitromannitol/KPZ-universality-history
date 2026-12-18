# Revisión independiente de [311] · Premio local y cambio de perfil

**15 de diciembre de 2026 UTC. Dictamen favorable a (1)–(9) en la versión precisada.** Revisé [311](311_un_premio_local_y_el_cambio_de_perfil.md), SHA-256 0f4f187dabbaba6ea19aaf7a1766945e8c92dab852fe2fe5e1ff677d9a3a6b22. Comprobé que respecto de 3c1b4ac8e0d44391 se incorporaron exactamente las dos precisiones sobre duración completa en la línea 53 y losas disjuntas en tiempo en la línea 90. No encuentro una brecha restante. El encuentro que aquí se certifica es por cada pareja de ganadores en un mismo reemplazo. La marca compartida pertenece a la losa, sin garantía adicional de que esté en el núcleo ni de que sea una misma marca para todas las parejas.

## 1. Fuentes, unidades y orden de elecciones

Usé [307, §§1–2, (4)–(6)](307_exceso_de_tramos_y_cola_derecha_uniformes.md), 06e004084e229077, [287, (1)](287_puentes_simultaneos_entre_ventanas_con_escala_variable.md), a4f395a2b61a147b, y la asociación de [309, §3](309_probabilidad_de_casi_empate_en_una_franja.md), 86c7826cf9b6f1aa. Los identificadores cortos son prefijos SHA-256. Verifiqué el alcance en los [dictámenes de 307](revision_307.md) y [309](revision_309.md), incluida la precisión de [287] sobre traslaciones y umbrales de $M$. Cotejé en sólo lectura [38, líneas 3–104](../../avances/auditoria_kpz/prueba/38_relleno.md), 6e75dfbf408a2af2, y su [segunda lectura, §§1–3](../../avances/auditoria_kpz/lecturas/relleno.md), f547c0d274156aeb. Las estimaciones de la adaptación provienen de las notas del eje. No se necesita la hipótesis de [305, (1)] ni un equivalente absoluto del reloj.

Con $M=c^{-1/2}$ la coordenada transversal es $(i-u-z_0)/R$ en la época reducida $u$, con centro $z_0$ determinista. La duración física es $M^2t$, $t=\sigma S$. El premio corregido es
$$
 U=\frac{H/M+p\,\Delta i-Mjt}{B},\qquad B=B_S,\quad R=B^2 .
$$
Para la lista de niveles finita y fija, por [307, (1)]
$$
 d l\sigma^{-\theta}\le lB/B_t\le C l\sigma^{-\Theta},\qquad
       lB/t\le C l S^{\Theta-1}/\sigma ,
       \quad \theta=8/25,\quad\Theta=7/20 .
$$
Se hace $\sigma$ pequeño y luego $S$ grande según $\sigma$ para entrar en $[B_t,a_0t]$, con $M$ por encima de los umbrales de las entradas. El reloj $t(b)=4b^2/w_{1/b}(p)$ da exactamente $lB=t b_l/t(b_l)$, $B_0\le b_l\le B_t$. Escribiendo $X_l=B/b_l$,
$$
 d_l\sigma^{-\theta(1+\omega)}\le N_l=lX_l=t/t(b_l)
                        \le C_l\sigma^{-\Theta(2-\omega)} .
$$
Aquí se usó $N_t(B_t)=1$. Al comparar dos niveles directamente por [307, (6)] las constantes de (1) son independientes de ellos.

Para la excursión la oscilación física en filas es $DR$. En el evento de (2) resulta
$$
 Z/b_l+k_2DR/b_l^2\ge
       D\big(k_2X_l^2-C_0(1+\delta^{-1})X_l\big)
           \ge C_2N_l+(k_2\delta/4)X_l^2
$$
para $\sigma$ pequeño. Se aplica [307, (4)] a la duración completa con toque en una de $O_{C_0}(1+\sigma^{-2\Theta})$ celdas. $X_l^2$ domina el logaritmo de esa cantidad y cualquier múltiplo fijo de $N_l$. Esto verifica ambos costos de (2).

## 2. Probabilidades de banda y selección del nivel

Las filas más próximas al centro tienen desplazamiento físico en filas a distancia a lo sumo uno de $t$. Sirve [307, (5)] con radio propio fijo. Para $S$ grande un escape de ese camino con $U\ge l$ exige $D\ge r_0/2$. Por (2) se resta un error despreciable frente al piso $e^{-C N_l}$ y se absorbe el factor dos en el exponente. En la cota superior libre se prescribe toque en una celda de salida y se absorbe la unión polinómica en $1/\sigma$. El cociente $q_l/p_l$ exige otra cuenta. Se descartan las oscilaciones $\ge r_0/4$ por (2) y se cubre la entrada de $K_1$ con 40 intervalos de longitud $r_0/2$. Cada trayectoria restante está a distancia $\le r_0/2$ del centro de uno de ellos. Una traslación entera prefijada deja un error $\le1/R$, que cabe en el margen para $S$ grande. La ley trasladada da $p_l$ para cada banda. Así se puede fijar $C_1$ absoluto en (3).

Sean $N=N_{\lambda_0}$ y $x_l=-\log p_l$. Si falla en cada par la desigualdad deseada para $q_J^2$, el uso de $q_J\le C_1p_J$ da
$$
 x_{\gamma^m\lambda_0}>
  2^m x_{\lambda_0}-(2^m-1)(d'N+2\log C_1).
$$
Con $d'<d/4$ y $\sigma$ pequeño el paréntesis es $\le dN/2$, mientras $x_{\lambda_0}\ge dN$. Un $m$ absoluto contradice $x_{\gamma^m\lambda_0}\le C'\gamma^{m(2-\omega)}N$ porque $\gamma^2<2$. Tomando $C_2'=\gamma^m$, (1) y (3) permiten fijar $C_3$ grande para que $dN_{C_3\lambda_0}\ge C N_{\gamma J}+d'N$ en toda la lista. Se pueden elegir esos factores antes de reducir $\sigma$ porque sólo se comparan constantes universales de (1) y (3). La lista se completa incluyendo $C_3\lambda_0$. El primer índice válido para la ley y la fase dadas sirve como $J$ determinista antes de observar los relojes.

## 3. Éxitos condicionales

Escribo $E_i$ para el éxito $i$, $p_0=p_{\gamma J}$ y $\mathcal O$ para los relojes exteriores al núcleo determinista. $E_1$ depende sólo del interior, pues se exige la contención incluyendo las dos caras de cada salto. La probabilidad condicional de $E_1$ es $p_0$. La existencia de un camino de premio $\ge J$ entre las puntas admitidas por $q_J$ es creciente. Conservar todos sus cobros conserva cada salto y toda estancia cobrada. Las filas son monótonas entre extremos acotados, por lo que el ensayo se verifica en un recinto finito. BK en la ley ordinaria da $\Pr(E_2^c)\le q_J^2$ aunque las dos trayectorias se escojan después de observar los relojes.

En $E_3^c$, $D\ge9r_0$, $|x|,|y|\le r_0+D$ y $10C(w(x)+w(y))\le40C(1+D)$. Escribiendo $p_0\ge e^{-C_*N_{\gamma J}}$ por (3), aplico (2) a $l=\gamma J$ con exponente $C_*+1$. Como $N_{\gamma J}\ge N$, se obtiene un costo $\le e^{-N}p_0$ para $\sigma$ pequeño. Sumando el de $E_2^c$ y el de $E_4^c$ por (4), Markov al umbral condicional $p_0/4$ da una excepción exterior $\le4C'e^{-d'N}\le\sigma^a/2$.

En $E_5$ para cada salida se elige la fila inicial obtenida redondeando el desplazamiento característico hacia dentro de la banda. El desajuste es a lo sumo una fila. Cada celda transversal de salida de ancho $R_t$ queda cubierta, junto con sus partidas, por las dos ventanas de [287, (1)] con un mismo desplazamiento determinista y radio propio ampliado por una constante. Pidiendo el acceso aparte del momento de la variable con piso, el costo total de fallo a orden $h$ es a lo sumo
$$
 C_h(1+\sigma^{-2\Theta})
    \left(H^{-h}\sigma^{h\theta}+e^{-dM^2t}\right).
$$
Basta $h\theta>a+2\Theta$, con el correspondiente umbral de $M$, y $S$ grande tras fijar $\sigma$. Markov lleva el costo $\sigma^a/8$ a una excepción exterior $\le\sigma^a/2$ para el umbral $1/4$.

En cada exterior admisible los sucesos $E_1,E_5$ son crecientes en la muestra interior ordinaria. Su intersección tiene probabilidad condicional $\ge3p_0/4$ por asociación, incluso si las trayectorias de $E_5$ pasan por el núcleo. Restar directamente un fallo de orden $\sigma^a$ de $p_0$ no daría el resultado. Se resta sólo $p_0/4$ y queda $p_0/2$, con ínfimo positivo en $S,M$ para cada $\sigma$ fija por el techo de $N_{\gamma J}$ y la lista finita. Los éxitos 3 y 4 en la muestra original tienen también el costo ordinario declarado. No se ha condicionado la prueba en la selección posterior de una banda ni en el éxito original.

## 4. Ganadores y perfil completo

Se requiere que $h_+$ sea la evolución original de $h_-$ con ancla común. Por (6)–(7) la pérdida del candidato de $E_1$ respecto de $F+\gamma J$ es a lo sumo $1+C(1+2\cdot2^{3/4})\le1+5C$. Un camino que evita el núcleo conserva su lista física de cobros y su factibilidad, luego vale a lo sumo $F+1$. Una visita con punta exterior queda por debajo de $F+1$ por un margen de al menos $9C(w(x)+w(y))$. Entre puntas de $K_1$ el aporte ajeno al premio está acotado por $F+1+2C\,11^{3/4}$. La diferencia da (8) ya que $(\gamma-1)J\ge20(C+1)>19C+2$. Esto vale a la vez para todos los ganadores, también en empate, y las listas admisibles con máximos alcanzados. $E_2$ impone el cobro común por pareja en esa misma losa.

Para (9) se vuelve a la entrada original. Un nuevo ganador que aumente el valor debe visitar el núcleo y tener ambas puntas en $K_1$. El aumento es entonces $\le H+14C$ por el techo nuevo y (6). En una salida exterior a $K_1$ el éxito 3 original obliga al ganador original a evitar el núcleo, de modo que tampoco puede haber disminución. Dentro de $K_1$ el enlace de $E_5$ da al menos $b-7C-H$ frente al techo original $b+7C$. El argumento es simultáneo en todas las filas.

Para losas disjuntas en tiempo, si $\Delta$ es el error uniforme anterior en altura física, la contracción del mapa de evolución nuevo y (9) aplicado a la entrada original dan un error posterior $\le\Delta+MB(H+14C)$ usando la escala de esa losa. En los intervalos sin cambios el error no crece. La suma se obtiene por inducción. Al usar además (8) en otra losa se debe mantener la hipótesis de entrada a distancia a lo sumo uno en sus propias unidades y verificar (7) para cada lista posterior empleada. $\square$
