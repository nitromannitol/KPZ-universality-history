# Segunda lectura de III.96 · Rectas en el pasado y coronas temporales

**Dictamen independiente.** Verifiqué [N121](../prueba/40_pasado.md) y [N122](../prueba/41_coronas.md) concediendo sus insumos de los capítulos 01–39 con sus hipótesis. No encontré una brecha ni un uso de (CU). La sustitución de los equilibrios auxiliares de V155 por rectas deterministas es válida. Detallo el alcance para la preparación de V150 y los ensayos exteriores de V158. Quedan fuera de este dictamen la recuperación, la deducción de (CambioLibre) y la cadena posterior de identificación. Reconstruí los dos argumentos y confronté las fuentes antes de consultar N035 y N118.

Trabajo en la ley estacionaria ordinaria bilateral, para $r$ determinista, $j=v(r)$, $c=v'(r)$, con cotas uniformes en cualquier compacto interior. Fijo los exponentes en una ampliación compacta y $0<\xi<\theta/8$ antes de los ensayos. La uniformidad permite sucesiones deterministas de pendientes. En los máximos uso $H=-\infty$ sin acceso, en los momentos de los puentes $H^+$ antes de centrar y pago aparte la ausencia de acceso. Una única constante aditiva basta para $h(t,i)=h_i(t)+ri-jt$ en los cálculos de déficit.

## 1. Rectas que llegan de horizontes distintos

**N121, líneas 3–40.** Pongo $B_L^*=\sqrt L$, $s=2^kb^2t_r(B_L^*)$, $u=(b2^k)^{-\theta/2}/B_L^*$, $B'=B_s(r)$, $a=uB'$, $A=w_u(r)/w_{1/B'}(r)$. Por N068, líneas 5–45,
$$
 a\ge d b^\theta (b2^k)^{\theta/2},\qquad A\ge d a^\alpha,\qquad
 s w_u(r)=A(B')^2.
$$
Las pendientes de dos rectas consecutivas del mismo signo están separadas por $(1-2^{-\theta/2})u$. El intervalo entre ellas contiene uno de radio proporcional a $u$ centrado a distancia $\le u$ de $r$. Primero comparo masas a radio $u$ cambiando de centro, después reduzco el radio por un factor fijo. Así la diferencia de velocidades es $\ge d w_u(r)$, incluso al comparar con $r$. El factor $d$ puede depender de $\theta$.

El caso peligroso es $a$ muy grande a $L$ fijo. No se puede invocar literalmente N076, líneas 15–19. Tampoco se deduce de (Radios) que $B_{2s}(z)=O(B')$. Para probar este último límite del argumento, considérese sólo como modelo de medida local $dv'(x)=|x|\,dx$ alrededor de $r=0$, con velocidad central interior. Sus masas $w_h(x)\asymp h(|x|+h)$ satisfacen (Radios), pero $t_0(B')=(B')^4$ y $t_u(B)=B^3/(2u)$ para $uB>1$. Por tanto $B_{2s}(u)/B'=(4a)^{1/3}$ cuando $a$ es grande. Esta prueba de esfuerzo concierne a la comparación abstracta de radios, sin atribuir esa medida al modelo OSBD.

Para **cada** $|z-r|\le u$ basta la siguiente desigualdad.
$$
 w_{1/B'}(z)\le C a^{-\alpha}w_u(z)
 \le C' a^{-\alpha}w_u(r).
$$
Se usa que $2u$ queda en el régimen de radios pequeños. Tomo $b'=C_0 B'\sqrt{A a^{-\alpha}}\ge B'$ con $C_0^2\ge 2C'$ suficientemente grande. La monotonía del radio da $2s w_{1/b'}(z)\le (b')^2$ y por inversión $R_{2s}(z)\le C_0^2 a^{-\alpha} A(B')^2$. Es crucial usar $2s$ para la recta más antigua.

**N121, líneas 45–51.** La salida $F_z(y)$ en un destino $y$ desde la recta de edad $t=s$ o $2s$ verifica
$$
 F_z(y)+zy-tv(z)
 =\max_i\{H_{t_*-t,t_*}(i,y)+z(y-i)-tv(z)\}.
$$
Tiene ley $W_t(z)-tv(z)$ y cada óptimo realiza ese premio centrado. Por N068, líneas 47–64, Markov para el déficit y (Celda) confinan **todo el camino**, incluido el corte intermedio, a distancia $\le C H_0 R_t(z)$ de su característica salvo probabilidad $C_p H_0^{-p}$. Para el equilibrio real uso directamente el confinamiento de N068 a edad $s$. Con $H_0=\eta a^\alpha$, primero $\eta$ pequeño y después $b_0$ grande, los errores espaciales son menores que un cuarto del hueco previsto $d A(B')^2$. La variación de destinos cuesta $L\le(B')^2$ y cabe en otro cuarto. Sólo se consultan dos destinos por perfil. Los conos son finitos y la elección inferior es monótona también para rectas reales de soporte infinito por restricción a esos conos y reordenamiento (N017, líneas 7–22, N033, línea 5, N107, líneas 48–50). El exponente $p$ puede crecer hasta que $p\alpha\theta/2\ge q$.

Si $z_1>z_2$ e $i<y$, cruzo el elegido de $z_1$ hacia $y$ con el de $z_2$ hacia $i$ en el tramo común. Los dos valores iniciales se conservan y
$$
 F_{z_1}(y)+F_{z_2}(i)\le F_{z_1}(i)+F_{z_2}(y).
$$
La desigualdad persiste sumando el centrado común. Por tanto el extremo inferior de los incrementos lo da el signo positivo. Sin fallos entre rectas, ese extremo sube con $k$ y el del signo negativo baja. La comparación con el perfil verdadero falla con probabilidades sumables. Borel–Cantelli, sin independencia, lo encierra eventualmente, y por encaje también a nivel cero. La comparación con ese perfil queda fuera de $E_k$. Incluirla haría injustificada la localidad temporal posterior.

**N121, líneas 54–60.** A $z=r\pm u_0$ se comparan los relojes **a altura $\sqrt L$**, donde el cambio de centro es a lo sumo un radio. Así $t_z(\sqrt L)\asymp t_r(\sqrt L)$ y
$\sqrt L\le B_{s_0}(z)\le C b^{2\Theta}\sqrt L$. Los destinos caben en una cantidad acotada de celdas de salida. N078, líneas 3–9, controla el exceso. Para el piso elijo una sola entrada a la característica del centro, cubro todos los destinos con N076, líneas 3–11 y 51–60, y excluyo la falta de algún acceso a costo $C e^{-d s_0}$. Si $V$ denota el mayor módulo centrado dividido por $B_{s_0}(z)$ en acceso total, tomado cero en otro caso, $\|V\|_p\le C_p$. El cambio de centrado cuesta $u_0 L\le\sqrt L$. El fallo de oscilación tiene probabilidad
$$
 \le C e^{-d s_0}+C_p b^{-p(1-2\Theta)}.
$$
El margen $1-2\Theta>0$ permite todo $q$. Esto completa la cobertura casi segura por eventos de relojes en las últimas $2s_k$ unidades. Los conjuntos nulos se unen sobre los ensayos numerables requeridos.

**Contraste.** V155, líneas 7–35, usa la estacionariedad de entradas auxiliares en el corte común. En N121 el confinamiento del óptimo de la recta **en toda su duración** reemplaza esa comparación, y el cálculo anterior reemplaza la oscilación estacionaria del primer nivel. V097, líneas 89–112, usa (CU), tubos a dirección exacta y el plazo $b L^{3/2}$ para la oscilación. Aquí basta $b^2t_r(\sqrt L)$. No se deducen de N121 los otros dos certificados de V097.

## 2. Costo de las cajas y composición

**N122, líneas 3–49.** Fijo un centro determinista y escribo $j_1$ para el índice de caja. Para cada $k$ uso N071, líneas 3–19, en las dos losas de duración $2^k$, agregando la interior de duración dos sólo en $k=0$. La constante se puede tomar como la envolvente de los controles simultáneos de esa losa, medible por agotamiento de filas y conos finitos, con las dos caras de las marcas. Los bordes deterministas son nulos para el Poisson. El máximo $W_k$ usa sólo esos relojes. Por tanto los $W_k$ son independientes en $k$ para este centro, aunque dos cajas vecinas compartan casi todos sus relojes.

Escribo $Y_k=(3+(16/\theta)\log_2^+(W_k/L_0))\mathbf1_{W_k>L_0}$. Si falla (Interior) por $k$, entonces $1\le j_1+2-k<(16/\theta)\log_2(W_k/L_0)$. De ahí la dominación del número de índices fallidos por $\sum Y_k$. Para $a>0$ fijo, $\sup_k\mathbb E 2^{aY_k}\to1$ por un momento de $W_k$ de orden mayor que $16a/\theta$. El costo de exceso de $\epsilon N/3$ es a lo sumo
$$
 2^{-a\epsilon N/3}(\sup_k\mathbb E2^{aY_k})^{a_2 N+2}.
$$
Tomo $a\epsilon/3>M+A_0+3$ y después $L_0$ grande.

Para la suma tomo $D_*$ igual a la suma de **oscilaciones completas** de los trozos divididas por $R$, también en la concatenación existencial. Cada extremo intermedio tiene módulo normalizado $\le |x|/R+D_*$. Con $\sigma=2^k/S$ el factor positivo, salvo las constantes y el peso de posición, es
$$
 \le C\sigma^e\min(1,\delta/\sigma)^{3\theta/4},
 \qquad e=\theta(1-2\xi-1/16)>3\theta/4.
$$
Se usó $R/R_{2^k}=(B/B_{2^k})^2$ y $\sigma\le2$, con cambio acotado para la parte central. La suma sobre $\sigma\le\delta$ cuesta $O(\delta^e)$ y la otra $O(\delta^{3\theta/4})$. El descuento de cada oscilación es al menos $d\delta^{-\theta}$ porque $B/B_{2^k}\ge d\sigma^{-\theta}$ y $(1+s_k')/2^k\le\delta/\sigma$. Al absorber $C L_0\delta^{\theta/2}D_*^\xi$ queda la mitad del descuento y $C_{L_0}\delta^{\theta/2}$ por $\delta\le9$. Las dos orientaciones de conexión usan la misma cuenta desde la punta fijada. Los premios se suman una sola vez en cada marca.

**N122, líneas 51–77.** La primera ventana que cubre una fila de posición $x$ tiene $2^m\le C(1+|x|/R)$. La oscilación $2 L_0 B2^{3m/4}$ basta en el corte inferior. El plazo relativo máximo en el ensayo $(k,m)$ es
$$
 \frac{2s_k}{S}\le C 2^k L_0^2 2^{m(1/2+1/(2\theta))}
$$
por la cota inferior de (Reloj) al invertir en $2\cdot2^{m/2}B$. Para el $l$ de N122, línea 65, la unión $A_{j_1,l}$ de los certificados de ese tamaño se lee en tiempos a distancias hacia atrás desde $u_0$ entre $4\cdot 2^{j_1}$ y **menos** de $4\cdot2^{j_1+l+1}$. Elijo $C'$ fijo para esta última desigualdad estricta. Así dos intervalos enteros disjuntos implican independencia incluso entre las uniones completas. Dentro de cada unión basta sumar. En efecto hay $O((l+1)^2)$ parejas y $l+1\le C''(1+k+\log_2 L_0+m/4)$, de modo que aumentando el orden en N121 se obtiene $C_q 2^{-q(l+1)}$ uniformemente en $L_0$ grande.

Se extrae de un testigo por índice fallido una familia disjunta por longitud decreciente. Cada elegido de cardinal $l+1$ cubre junto a sus descartes a lo sumo $3(l+1)$ enteros. Para sumar probabilidades se vuelve a las familias **prefijadas** y se multiplica sólo dentro de cada una. Con $a\epsilon/9>M+A_0+3$, luego $q>a+1$ y por último $L_0$ suficientemente grande para ambos cálculos, el mayorante es
$$
 2^{-a\epsilon N/9}
 \left(1+\sum_{l\ge\log_2 L_0} C_q 2^{-(q-a)(l+1)}\right)^{1+a_2 N}
 =O(n^{-M-A_0-2}).
$$
La selección aleatoria de testigos no introduce condicionamiento. Los costos de caja y de corte se suman. En particular no se multiplican las probabilidades de fallos de alturas de equilibrio en cortes distintos. Ésta es la selección de V117, líneas 94–104, con el plazo de V155, líneas 74–88.

Para propagar la cota inferior se usa $-Z_r/B\le C(1+|x|/R)^\xi-k'D$ del enlace hacia la fila. Junto a la cota del dato a distancia $D$ queda un término $C D^{3/4}-k'D$ acotado. La superior usa el mismo cálculo para todo camino. Para controlar por separado el desplazamiento del enlace, como en V155, línea 88, se suman las dos desigualdades de signo opuesto sobre **ese mismo camino**.

## 3. Condicionamiento, límites de la afirmación y usos

**N122, líneas 79–110.** En cada clase módulo $l_0$ con $2^{l_0}>D/d$ los intervalos son disjuntos. Para pruebas de pasado elimino por la torre la última en tiempo físico, para las de futuro la primera. La medibilidad del resto en la sigma álgebra condicionante da $p^m$. Con $p$ suficientemente chico a $l_0$ fijo, $l_0 2^{1+a_2N}p^{\epsilon' N/l_0}$ paga la unión polinómica. Se reserva antes una parte de $\epsilon N$ para cada grupo y se trabaja por orientación. Los éxitos de otros grupos no son condiciones de muestreo. V117, líneas 113–134, y V155, líneas 91–102, tienen este mismo alcance.

El déficit es aditivo y no negativo por N017, líneas 17–22. Una punta en compacto y déficit $\le AB$ dan $D\le C_A+C'(1+D)^{3/4}$, luego el mismo presupuesto en cada subtramo y $Z_r\ge-C_A'B$ allí por (Entorno). Esto da (Camino-caja). Para pasar el módulo de N073, líneas 12–27, al máximo se toma el corte anterior del mismo lado, se amplía la caja si hace falta y se conserva un conjunto común de orígenes. El ensayo de acceso y módulo sólo lee las losas laterales. La localización se usa en la intersección final. El truncamiento conserva al elegido si retiene su origen, por N107, líneas 48–50. En N115, líneas 3–24, las listas han de ser conjuntamente independientes de la losa. Las diferencias de alturas reancladas en el corte inicial se leen en el pasado por N019, línea 28, o N111, línea 17. Los premios posteriores en lectura inversa sólo usan el futuro.

Hay que restringir tres posibles extensiones. Si se omite la medibilidad al fin del ensayo directo, se puede repetir el mismo evento de probabilidad $p$ situado más allá de todas las ventanas. Su costo condicional al comienzo de cada una vale $p$ y el costo conjunto sigue siendo $p$. Además, la ampliación de N122, línea 110, cubre simultáneamente las **cajas** para $\lambda$ en compacto por un desplazamiento fijo de índice. Los ensayos adicionales requieren la cota condicional para la unión efectivamente pedida. Una familia infinita de pruebas a distintas filas independientes, con costo $p>0$ por fila, puede fallar en alguna con probabilidad uno. Tampoco se debe interpretar el exponente $\xi$ como una simultaneidad con constante uniforme al bajar hasta cero, pues los conteos verticales en infinitas filas no tienen máximo finito.

**V150, líneas 15–35, y V072, líneas 31–65.** La preparación admite todos los centros enteros del volumen polinómico antes de seleccionar $(i,\lfloor u\rfloor)$. Los desplazamientos de tiempo menores que una unidad conservan márgenes. Las ventanas y el piso se fijan con (Entorno), (Camino-caja) y (Cuatro) a duración separada de cero. Para las continuaciones se antepone el segmento de $Y$ desde la separación, de modo que el déficit total hasta cualquier corte intermedio es a lo sumo $D(u+S_j)$ en los índices usados. Primero se fija la separación $d$ por (Rival) y el paso $\omega$ por el módulo. Después se reduce $r_0$ por (Estabilidad) para los comienzos temporales de la malla, simultáneamente en las posiciones. Se usan grupos separados para la entrada en $.2$ y las listas futuras en $.9$. La uniformidad en fracciones permite escoger después $\zeta$, ensayando sólo el valor determinista elegido. La lista espacial ya es finita al reducir $\zeta$ por N119, líneas 62–76. Finalmente para cada franja se suman los costos de N108, líneas 16–26 y 77–84, sobre $w\ge w_0$, dominados por $C(1+m_w^{2\Theta})e^{-d m_w}$. No se condiciona en que el índice tenga pérdida pequeña ni en el suceso de separación. Todo esto justifica los insumos de frecuencia, sin decidir V150, líneas 38–83.

**V158, líneas 29–69, y V137, líneas 49–96.** Para cada centro entero fijo hay $O(1)$ celdas candidatas por índice, admitiendo el desplazamiento de tiempo hasta una unidad. El corrimiento de sus centros cuesta $O(S)$ en tiempo y $O(R)$ en transversal. Se toma $J=j+k_0$ fijo en su desplazamiento, con $2^J$ comparable a $S=2^j/c$. N122 localiza ambas ramas y los continuadores de déficit acotado, y permite los ensayos de (Cuatro) entre los cortes $2,3$ en corona positiva. El argumento de puertos necesita además (CambioLibre), que N122 por sí solo no prueba.

Para el fondo condicional uso **el mismo $W_k$ del centro entero** al variar las celdas y los índices. La versión de la probabilidad condicional por integración del Poisson dentro del recinto determinista $U_C$ depende únicamente de los relojes de la corona $k$ exteriores a ese recinto. Para $l=J+2-k\ge1$, Markov da al fallo de la condición de V158, línea 59, el costo
$$
 C_m p_0^{-1}L_0^{-m}2^{-l(m\theta/16-1)} .
$$
Para cada $k$ el máximo $l$ fallido, cero si no hay, domina el número de índices fallidos por su causa, pues a cada $l$ corresponde un único $j$. Los máximos son independientes en $k$ y al aumentar primero $m$ y luego $L_0$ sus momentos exponenciales a parámetro fijo tienden uniformemente a uno. Esto da Chernoff como antes, uniformemente para cada $W$ fijo. Para N125, líneas 28–47, $E$ queda en $U_C$. La media ordinaria de $\mathbb P(G^c\mid E,\mathcal O_C)$ vale $\mathbb P(G^c\mid E)\le\pi$ por independencia de $E$ y $\mathcal O_C$. El fallo al umbral $\sqrt\pi$ cuesta $\sqrt\pi$ y sólo lee el exterior de esa losa. Se fijan opciones, separación y cantidad de pruebas antes de disminuir $\pi$. Se aplica la torre por lado a las opciones alejadas. Bajo $\nu_n$ sólo se transfieren condiciones exteriores por N111, líneas 23–51 y 71, con la palabra dentro de todas las cajas pertinentes. No se está aplicando independencia de las coronas bajo la ley marcada.

## Versiones

Lectura local en America/Santiago, 2026-12-14T22:01:37-03:00. Se cotejaron los archivos con VERSIONES.tsv. Los identificadores N035 y N118 indican contraste posterior, sin uso como hipótesis.

| ID | Fuente | Modificación local | SHA256 |
| --- | --- | --- | --- |
| N121 | [40_pasado.md](../prueba/40_pasado.md) | 2026-12-14T21:56:09-03:00 | `c514ad9164977e020ecea2a1f685bc4d6a2e3ae7edbc3d6922003e5e20583c19` |
| N122 | [41_coronas.md](../prueba/41_coronas.md) | 2026-12-14T21:57:42-03:00 | `37a6de390ae7ee37c49e9c7d2c7df5a1673fec30e78b76f1d8339e291fa72d2f` |
| V155 | [coronas.md](../../objetivo_2/forma/coronas.md) | 2026-12-13T23:17:24-03:00 | `50c22f822cb8a8019fb855456b24131be227f10034ff64cff84b4cb15744092a` |
| V117 | [coronas.md](../../objetivo_2/coronas.md) | 2026-12-13T18:20:18-03:00 | `02375be77a99a038a9b26691e664e4e3d8ee8c1970316acfe8ab010435e0d1e3` |
| V097 | [celdas.md](../../objetivo_2/celdas.md) | 2026-12-13T17:38:19-03:00 | `f61953b217b5c49bf3d334c8c799857aa07333d5dde8df8cd4fb2a2e252fa216` |
| V150 | [cambio.md](../../objetivo_2/forma/cambio.md) | 2026-12-13T23:42:17-03:00 | `715ea81cce729e5f52511ee7f9b7f073b924f23b0523cf87e569d6d1253f854e` |
| V072 | [cambio_destino.md](../../objetivo_2/cambio_destino.md) | 2026-12-13T19:05:51-03:00 | `715753f6115f66fe34e9d1676ebf77a70601ea5097726c2292e61dd6819279ff` |
| V158 | [datos.md](../../objetivo_2/forma/datos.md) | 2026-12-13T23:18:14-03:00 | `65c9dce21ba3c3c408cc331a5bda09c38c0f8649fefaadab363462e49cf644f8` |
| V137 | [datos_exteriores.md](../../objetivo_2/datos_exteriores.md) | 2026-12-13T21:08:04-03:00 | `a41c23d1742e0d8f30df1812ac1ddfebb615204e0df4c19d10e23ba94864eba7` |
| N017 | [01_modelo.md](../prueba/01_modelo.md) | 2026-12-14T18:43:33-03:00 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N019 | [03_equilibrio.md](../prueba/03_equilibrio.md) | 2026-12-14T18:43:54-03:00 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| N033 | [08_umbral.md](../prueba/08_umbral.md) | 2026-12-14T19:01:49-03:00 | `9b95059957277a425ac265e4c5ca046486538a09b0df3f8a8e0d1900ec8fa359` |
| N068 | [22_escalas.md](../prueba/22_escalas.md) | 2026-12-14T20:46:50-03:00 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| N076 | [23_puentes.md](../prueba/23_puentes.md) | 2026-12-14T20:56:07-03:00 | `adf0a143f3460292679926aa96087ac66b82ee9a2b2c373d09bd5c74d8373099` |
| N071 | [24_tramos.md](../prueba/24_tramos.md) | 2026-12-14T20:50:43-03:00 | `8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a` |
| N078 | [25_excesos.md](../prueba/25_excesos.md) | 2026-12-14T20:56:08-03:00 | `4ef92aba93c3821ebfec5ea82c83b0ddfc8debb411e4820a6a09f583c663d2bb` |
| N073 | [26_cuatro.md](../prueba/26_cuatro.md) | 2026-12-14T20:54:22-03:00 | `cd5d885f26906a7bf1aa6659ee579f0eb629d1415311efb979aa13da627069a9` |
| N107 | [33_ramas.md](../prueba/33_ramas.md) | 2026-12-14T21:39:00-03:00 | `bfcd774af48f57022c083c67be240efe2fa77ec712ac2f236663142af36511d3` |
| N111 | [34_palabra.md](../prueba/34_palabra.md) | 2026-12-14T21:41:55-03:00 | `ae3358b0a97c75edf0c7a815fdba0e7e4ac4c8f4e7148f9770f6d8bb6cf92db6` |
| N108 | [35_franja.md](../prueba/35_franja.md) | 2026-12-14T21:41:44-03:00 | `ee89d1bd3f7bf51390dc00fb683408615c600777072f5ba78edac04cfefb083b` |
| N115 | [36_estabilidad.md](../prueba/36_estabilidad.md) | 2026-12-14T21:45:19-03:00 | `966a54cbd5451d8fbc0c1e48dcfc9bd526369afb0262758180b806489deabd2a` |
| N119 | [38_relleno.md](../prueba/38_relleno.md) | 2026-12-14T21:52:10-03:00 | `6e75dfbf408a2af266dc81706338544a992492363928588d3bb0f439a7f325dc` |
| N125 | [39_premios.md](../prueba/39_premios.md) | 2026-12-14T21:58:39-03:00 | `9fd6dc7502382f2aef056436c35d594eb9e71b94fb06e3d3294b36aac0695862` |
| N035 | [empalme.md](empalme.md) | 2026-12-14T19:00:44-03:00 | `27f33f757b9846874c6566e4815e523000d67d641063667a494971ef40a201bc` |
| N118 | [estabilidad.md](estabilidad.md) | 2026-12-14T21:50:37-03:00 | `97d9a32b3a6ae2d190aac3a1c0342f9d28879ce29a68202e23ac7ed651527865` |
