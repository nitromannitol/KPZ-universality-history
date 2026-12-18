# III.100 · Segunda lectura de la parada y la factorización

14 de diciembre de 2026, America/Santiago. **Verifico las dos desigualdades de (Comparar), N141, líneas 3–12, con error $C\exp(-d(\log_2 n)^{1/5})$**, a partir de los resultados anteriores en sus alcances indicados abajo. Reconstruí N141–143 antes de consultar los dictámenes. No se usa (CU), ni (IB), ni una comparación previa de masas. Esta revisión comprueba el uso de (Empalme), sin repetir la construcción geométrica completa de III.99.

Trabajo en un compacto interior de precios $r$, con $c=v'(r)$, el mismo en ambas experiencias, y $n\le n'\le2n$. Las constantes son locales uniformes en $r$, para filas y precios deterministas. En la segunda cota se fijan límites para el radio relativo, la cantidad de diferencias, la norma supremo y la constante de Lipschitz. Escribo $P$ para los relojes bilaterales ordinarios y uso las alturas relativas de equilibrio obtenidas de su pasado. La medida $\lambda$ es $P$ por conteo en $i$ y Lebesgue en $u<0$. En el fondo sin inserciones,
$$
 d\nu_n=I_{0n}\,d\lambda/M_n,\qquad
 Z_*=\frac{B_{0n}}{2 I_{0n}}\ \text{en }I_{0n}>0,\qquad Z_*=0\ \text{fuera}.
$$
Por N059, líneas 3–18 y 100–106, y N111, líneas 3–19, se tiene $I_{0n} Z_*=B_{0n}/2$, $0\le Z_*\le1$ y $E_{\nu_n}Z_*=v(r)/(2M_n)$, con $1/2\le v(r)/2\le M_n\le C$.

## 1. Qué cuestan las dos excepciones

**Desintegración y masa grande.** N141, líneas 14–51. En N129, líneas 3–32, las celdas se refinan exactamente y los recintos están anidados a lo largo de la descendencia. La hija $D$ determina su madre $C$. Se recuperan los relojes exteriores de la madre restringiendo los de la hija. El número de hijas $k$ niveles más abajo es $\le Cq^{-1-2\Theta}$ con $q=2^{-k}$. Por Tonelli en $I_{0n}$, la ley del dato $G_j=(C,\mathcal O_C)$ es $m_C(o)P_{\mathcal O_C}(do)/M_n$, sumando en $C$. Separando primero el punto según $D$ y después el relleno en $U_D$ y $U_C\setminus U_D$, la transición es
$$
 \Pi_{j,j-k}(G_j;D,d\omega)=
 \frac{m_D(o,\omega)}{m_C(o)}P_{U_C\setminus U_D}(d\omega).
$$
Su suma integrada vale uno en los datos de masa positiva y finita. Estas fórmulas por integración dan versiones comunes para la familia numerable a precio fijo. Sea $p_t=\nu_n(m_{C_j}>t)$. La unión ordinaria de los excesos cuesta a lo sumo $M_n p_t/t$. En (Exterior-directo), N059, líneas 124–133, cabe $\ell=\lfloor a t^{1/3}\rfloor$ para $t$ grande hasta cualquier potencia fija de $N=\log_2 n$, porque $S\ge n^{1/4}$ y $R\ge d n^{\theta/2}$. Luego
$$
 (1-Ca^3) M_n p_t\le C e^{-d\ell}.
$$
Elegir $Ca^3\le1/2$ da el exponente $t^{1/3}$. Mantener $p_t$ en la cota de la unión es indispensable para esta absorción.

**Fallo de una hija marcada.** N141, líneas 53–94. En la losa de la hija la duración redondeada en unidades de la madre es $\le5q$. N071, líneas 3–19, con $V\le q^{-\theta/4}$ y la recta de la madre da error $O(q^{\theta/2})$ en banda fija. Sumando los controles de ambos signos para el enlace a una salida prescrita se obtiene oscilación $O(q^{3\theta/2})$. Sirven las tolerancias divididas por diez y la penalización con $k_2$ fijo suficientemente pequeño de N131, líneas 26–42. El refuerzo es local incluso cuando se demuestra su costo usando relojes auxiliares. Para decidirlo basta enumerar dentro de la banda finita las listas de saltos, las posiciones de partida y las caras de corte. Entre marcas las restricciones sobre los dos tiempos de corte son combinaciones finitas de desigualdades afines, con máximos y mínimos calculados en puntas y saltos. Por eliminación de esos tiempos las pruebas son medibles. Por independencia del exterior para cada madre e hija deterministas, la unión ordinaria $A$ de fallos reforzados con $m_C\ge b_0$ cuesta
$$
 P(A)\le C_h q^{h-1-2\Theta}\sum_C P(m_C\ge b_0)
       \le C_h q^{h-1-2\Theta}M_n/b_0
$$
para cada $h>0$. Sólo se aplica independencia en $P$.

Comprobé el paso de esta unión a la ley marcada. Por N036, líneas 19–33, 53–57 y 75–111, y N058, líneas 171–186, se descarta $m_i+K_i>\ell$ con costo integrado $Ce^{-d\ell}$, pues $I>0$ exige $X_0>0,d_n>d_0$ e $I\le m_i^2$. A horizonte finito se toma una misma ancla anterior a las operaciones. La compresión de antecesoras cuesta a lo sumo $\mathrm e$ en densidad y la primera época nueva cuesta $\ell+1$. Antes de soltar restricciones se exige en la llegada que ésa sea la última marca de $i$ antes de la segunda y se usa $I\le\ell X_0$. El salto en la segunda marca cubre $X_0$ niveles en la ventana de $2\ell+1$ niveles de la altura terminal de llegada. Cada segunda marca tiene a lo sumo una primera elegible. Por Mecke para pares, N017, líneas 111–119, y monotonía del máximo estricto, el cargo acumulado en una realización de llegada está acotado por $\mathrm e\ell(\ell+1)(2\ell+1)\mathbf1_A$, si el suceso de partida fuerza el mismo $A$ para todos los pares. Agotar el horizonte prueba (Niveles-evento).

Para verificar esta implicación tomé $\ell=k$. El intervalo $[u-1,u]$ queda en la losa de la hija aun en el borde de su celda, con margen previo $3qS/2$ desde $u$. Las filas movidas quedan en el recinto materno y preservan $m_C$. Una inversión temporal entre marcas distantes podría cambiar caminos. Sin embargo, dos **cobros consecutivos** de un camino original están en filas iguales o consecutivas porque cada avance cobra. Conservan su orden al contraer. Se repiten los saltos, con las permanencias y posibles cobros adicionales, adelantando la punta inicial hasta una unidad como máximo, sin salir de la losa. Se mantiene la punta final. Las pérdidas en premio centrado y oscilación son $\le v(r)/B$ y $\le2c/R$, computando ambas caras de cada salto. El camino nuevo queda en radio tres si el inicial estaba en radio dos. El costo adicional del techo es $O(q^\theta)$ por N068, líneas 29–45. Para el enlace se combinan los dos enlaces reforzados exteriores a la unidad con la vertical durante ésta. Se pierde a lo sumo $q^{\theta/4}/5+v(r)/B$ en premio y la oscilación es $\le q^{\theta/2}/5+c/R$. La salida del segundo enlace al retroceder sigue en radio uno. Así el éxito reforzado en llegada implica el éxito simple en partida. Para $h>1+2\Theta$ resulta
$$
 \nu_n(m_{C_j}\ge b_0,F_j)\le C_{b_0,h}k^3 2^{-k(h-1-2\Theta)}+Ce^{-dk}
                  \le C_{b_0}e^{-d'k}.
$$
El mismo argumento con $\ell=\lceil C_p k\rceil$ y $h>p+1+2\Theta$ da $O_{b_0,p}(q^p)$ tomando $d C_p>p\log 2$.

## 2. Construir la transición conjunta

N142, líneas 4–33. Escribo $n^{(1)}=n$, $n^{(2)}=n'$, $\nu^{(a)}=\nu_{n^{(a)}}$ y $g_j^{(a)}=E_{\nu^{(a)}}(Z_*\mid G_j^{(a)})$. Dados **ambos exteriores** admisibles, los rellenos de III.99 tienen cada uno ley ordinaria, incluso tras integrar el segundo sorteo de las losas breves. Es el alcance de N133, líneas 4–11, y N134, líneas 20–27. Se retiene sin normalizar la medida $\rho$ de éxito sobre los datos hijos, de masa $\ge p_*$. La separación se registra en la fila inferior $i$. La marca en $i+1$ queda en $U_D$ por el margen de la hija y su borrado conserva el dato exterior ensayado. Para cada test $\psi\ge0$ de ese dato, se descarta el éxito y se mayoriza por la suma ordinaria en las separaciones de la celda. N116, líneas 3–37, con el exterior materno fijado, da en cada marginal $a=1,2$
$$
 \rho_a(\psi)\le2\sum_{D\subset C_a}\int\psi(D,\mathcal O_D)\,m_D
                           \,dP_{U_{C_a}\setminus U_D}
             = 2m_a\Pi_a(\psi).
$$
La desigualdad con $\psi=1$ implica $m_a\ge p_*/2$. La medida $\gamma=\rho/(2\max(m_1,m_2))$ tiene marginales $\le\Pi_a$ y masa $s\ge p_* /(2\max(m_1,m_2))$. Para $s<1$ se le agrega $(\Pi_1-\gamma_1)\otimes(\Pi_2-\gamma_2)/(1-s)$. En $s=1$ ya se tienen las dos transiciones. El indicador de aceptación señala la parte $\gamma$.

En la parte de aceptación se vuelven a llenar las dos hijas por un único Poisson ordinario trasladado, sin exigir que conserve la separación usada para escogerlas. El intervalo de la hija cae dentro de la zona común de la losa media, y toda la banda de las pruebas de regularidad es común. Las celdas están antes del presente. El traslado respeta las filas por $cS=2^j$, así como el conteo y Lebesgue. Por N131, líneas 7–24, y N135, líneas 6–19, en el éxito de las pruebas de reemplazo se identifican exactamente $I$ e $IZ_*$ para casi toda época. Esta conclusión se integra primero para cada realización del éxito materno. Las integrales obtenidas dependen sólo del par de datos hijos. Por ello basta la afirmación casi segura para la proyección de $\rho$, aun cuando tal par tenga distribución singular respecto del producto.

Sean $a_0,b_1$ las integrales comunes de $I,IZ_*$ en los reemplazos buenos. Para $a_0>0$ se pone $z=b_1/a_0\in[0,1]$. Si $r_a=\nu^{(a)}(F_j\mid G_{j-k}^{(a)})$, entonces
$$
 g_{j-k}^{(a)}=(1-r_a)z+e_a,\qquad 0\le e_a\le r_a .
$$
Las masas totales de las hijas pueden diferir. Los denominadores quedan incorporados en cada $r_a$. Para $a_0=0$ ambas probabilidades de fallo son uno porque $\gamma_a\le\Pi_a$ sólo carga hijas de masa positiva y finita. Queda (Proximidad) en los dos casos.

## 3. Por qué la parada permite cobrar por listas completas

N142, líneas 36–73. Escribo $\mathcal H_t$ para la historia conjunta tras $t$ pasos, incluidos los indicadores revelados. El índice actual $L_t$ y el siguiente $L_{t+1}$ se conocen en $\mathcal H_t$, pues la longitud se elige antes del próximo sorteo. Después de la primera aceptación o del agotamiento de los intentos se alcanza $j_1$ por transiciones verdaderas y luego se congela. Para un test acotado $\psi$ del dato en $j_1$, sea $h_j=E_{\nu^{(a)}}(\psi(G_{j_1})\mid G_j)$ en la marginal $a$. Integrando **también el próximo indicador**,
$$
 E\!\left[h_{L_{t+1}}(G_{L_{t+1}}^{(a)})\mid\mathcal H_t\right]
 =(\Pi_{L_t,L_{t+1}}h_{L_{t+1}})(G_{L_t}^{(a)})
 =h_{L_t}(G_{L_t}^{(a)}).
$$
Se puede trabajar simultáneamente fuera de nulos para todos los índices. En efecto, si el dato en un índice de llegada pertenece a un conjunto nulo de su ley marcada, la probabilidad de transición allí vale cero para casi todo dato de cualquier índice de partida. Por inducción en los pasos y suma finita sobre los índices, el dato de cada marginal en el evento de visitar un índice tiene ley absolutamente continua respecto de la marcada de ese índice. Esto basta para las versiones de la torre, aun bajo elección adaptativa.

Tras un número determinista acotado de pasos, la igualdad anterior para todo $\psi$ da exactamente la ley marcada de cada dato final. Las restricciones de este dato a los niveles superiores **determinan toda la lista**, incluidos los índices saltados, y coinciden con los datos vistos en los pasos efectivos. No se necesita independencia final entre listas.

Como prueba adversarial, si una transición de un bit justo tiene submedida de éxito $\delta_1/2$, observar el fracaso fuerza el bit a cero. Para la indicadora del cero, usar entonces la ley justa daría $1/2$ en lugar de uno. Análogamente, un fallo que coincida con la aceptación puede tener probabilidad condicional uno y probabilidad marginal muy pequeña. En N142 sólo se conservan las leyes completas tras promediar y se carga el error de la parada **con** su indicadora.

En detalle, si $A_j$ es la aceptación en el intento que sale de $j$, en $A_j$ se tiene $J=j-k$ y ambas masas maternas son $\ge p_*/2$. Por (Proximidad), al descartar las demás condiciones de $A_j$ en la lista completada,
$$
\begin{aligned}
 E[\mathbf1_{\cup_j A_j}|g_J^{(1)}-g_J^{(2)}|]
 &\le\sum_{j=j_1+k}^{j_0}\sum_{a=1}^2
 E_{\nu^{(a)}}[\mathbf1_{\{m_{C_j}\ge p_*/2\}}
             \nu^{(a)}(F_j\mid G_{j-k})]\\
 &=\sum_{j,a}\nu^{(a)}(m_{C_j}\ge p_*/2,F_j)
 \le CN e^{-dk}.
\end{aligned}
$$
La igualdad usa que $m_{C_j}$ se lee en el dato hijo. No se divide por la probabilidad de llegar a $j$ ni por la de aceptar allí.

## 4. Exponentes y etiqueta inicial

En N142, líneas 38–58, $j_0=\lfloor2N/5\rfloor$, $j_1=\lceil(N+1)/4\rceil$ están en la banda común porque $\log_2 n'\in[N,N+1]$. N129, líneas 43–48 y 121, da en cada lista marcada el costo $C\exp(-d\sqrt N)$ para más de $\eta\log_2 n^{(a)}$ fallos de las condiciones exteriores. La unión de los excesos de masa sobre las listas cuesta $CN\exp(-dt_*^{1/3})$. Fuera de estas excepciones y sin éxito, para $\eta<1/1000$ hay al menos
$$
             (j_0-j_1-k-4\eta N)/k\ge d_0 N/k
$$
intentos si $k=o(N)$. Si $B_m$ es realizar y fallar los primeros $m$ intentos y $D_m$ es llegar al comienzo del intento $m$, entonces $D_m\subset B_{m-1}$ con $B_0$ seguro. Al integrar la cota de fallo dada la historia al comienzo del intento en $D_m$ se obtiene $P_{\rm ac}(B_m)\le(1-p_* /(2t_*)) P_{\rm ac}(D_m)\le(1-p_* /(2t_*))P_{\rm ac}(B_{m-1})$ para la ley conjunta del acoplamiento. La frecuencia futura se mantiene fuera de esta cuenta.

Con $k=\lceil N^a\rceil$, $t_*=N^b$, los exponentes disponibles son $1/2$, $b/3$, $1-a-b$ y $a$ para frecuencia, masas, intentos y cobro en éxito. Exigir un exponente común $\delta$ obliga en esta cuenta a $a\ge\delta$, $b\ge3\delta$ y $1-a-b\ge\delta$, luego $5\delta\le1$. Con $a=1/5,b=3/5$ se alcanza $1/5$, absorbiendo los factores $N$ en una reducción de $d$. Esto optimiza este balance de potencias, sin afirmar optimalidad para el modelo.

Para la parada se toma $\psi=g_{j_1}$ en cada lista, de modo que $h_j=g_j$ por la torre. Detener las dos martingalas en el paso acotado que da $J$ y aplicar Jensen condicionado en la pareja inicial da
$$
 E|g_{j_0}^{(1)}-g_{j_0}^{(2)}|\le E|g_J^{(1)}-g_J^{(2)}|
 \le C e^{-d N^{1/5}} .
$$
La contribución sin aceptación usa $0\le g\le1$. En N142, líneas 75–79, tomar medias cuesta el factor $2M_nM_{n'}/v(r)\le C$ para pasar a $|M_n-M_{n'}|$. Con $n'=n$ la independencia de los datos iniciales y Jensen dado el primero dan $E_{\nu_n}|g_{j_0}-v(r)/(2M_n)|\le C e^{-dN^{1/5}}$.

## 5. Test y vuelta a la ley ordinaria

N143, líneas 4–27. Por N068, líneas 29–45,
$$
 d n^{1/(2\Theta)}\le T_n\le Cn^{1/(2\theta)},\qquad 1/(2\Theta)>1 .
$$
En N111, líneas 53–71, elijo $L=n^{\epsilon'}$ con $0<\epsilon'<\min(1/2,1/(2\Theta)-1)$. Salvo costo marcado $Ce^{-d\sqrt N}$ bastan las celdas de $j_0$ que intersectan $n\le-u\le n^{A'}$, $|i-cu|\le n^{3/2}$, para $A'>1+1/(2\theta)$. Hay una cantidad polinómica de candidatas. En ellas $t_+<0$ y $t_+-t_-=4S=O(n^{2/5})$. Los relojes antes de $t_-$ determinan la entrada reanclada por N111, línea 17. Los posteriores a $t_+$ también son exteriores. Omitir todos los relojes entre ambos cortes, en la recta entera, da por tanto un test medible en $G_{j_0}$, que se pone a cero fuera de la lista.

Para cada celda se controla en $P$ el cono de cada fila consultada hasta $t_+$ usando N017, líneas 7–22. Su alcance es de ley Poisson con parámetro $O(n^{A'})$. Para las filas del radio $n^{A'+2}$, el aumento sin centrar entre los cortes tiene norma de orden $h$ a lo sumo $C_h n^{2/5}$ por N033, líneas 51–55. Superar $n^{9/20}$ cuesta $C_h n^{-h/20}$ por fila. Sumando en la lista se obtiene costo $O(n^{-p})$ para cualquier $p$ fijo al elegir $h$ grande.

El fallo de la celda marcada implica el fallo de alguna candidata en la llegada de (Niveles-evento), con $\ell=\lceil N\rceil$. Los conos posteriores y la entrada al corte inferior quedan intactos. La contracción conserva el estado a $u$ y las inserciones sólo aumentan las alturas posteriores ancladas antes de la modificación. Por esto se ensayaron aumentos sin centrar y de una fila por vez. El costo marcado es $O(e^{-dN})$. Donde se cumplen los controles, (Caminos) da una variación por altura de a lo sumo $n^{9/20}$ en el mismo cono. En cada diferencia dividida por $\sqrt n$ se paga $2n^{-1/20}$. Resulta $E_{\nu_n}|\Phi-\widehat\Phi|\le Ce^{-d\sqrt N}$.

En N143, líneas 31–52, normalizo $\|\Phi\|_\infty\le1$ y escribo $\bar z=E_{\nu_n}Z_*$. Por la medibilidad de $\widehat\Phi$,
$$
 |\operatorname{Cov}_{\nu_n}(Z_*,\Phi)|
 \le E_{\nu_n}|g_{j_0}-\bar z|+E_{\nu_n}|\Phi-\widehat\Phi|.
$$
La función de alturas es invariante por constantes. Cada diferencia aporta dos costos Lipschitz de orden $n^{-1/2}$ y se suman si hay filas repetidas. Se agregan al test los destinos ausentes con costo cero. N059, líneas 73–106, es aplicable a la lista finita resultante y da exactamente
$$
 v(r)(E_{\nu_n}\Phi-E_P\Phi)
   =-2M_n\operatorname{Cov}_{\nu_n}(Z_*,\Phi)+O(n^{-1/2}).
$$
Dividir por $v(r)\ge1$ y multiplicar por $M_n\le C$ prueba la factorización. La traslación común de todas las filas, incluidos los destinos del contacto, usa invariancia espacial. Incluso para consultas alejadas se podría tomar la unión de los radios de alcance alrededor de cada fila consultada, con el mismo costo por estacionariedad espacial. Los factores acotados por arriba y separados de cero en las escalas se absorben en los límites del radio y de Lipschitz.

## Contraste posterior

V151, líneas 22–77, y V003, líneas 181–189, dan el balance anterior con palabra, $k$ del orden de $N^{1/3}$ y $t_*=N^{1/4}$. V002, líneas 149–162, coteja la parada en la ruta del tomo I. N136, líneas 49–64, y N139, líneas 9–74, discuten los dos traslados de pruebas locales. Ninguno de estos textos se empleó como premisa. La ganancia en N141–143 requiere la cuenta por niveles con el suceso en la llegada y la absorción con $\ell$ del orden de $t^{1/3}$. No detecté una brecha sustantiva en la comparación reforzada.

## Versiones comprobadas

Fechas de modificación en America/Santiago, UTC−03. Los archivos N están en la carpeta de prueba de la auditoría, salvo N136 y N139 en lecturas. V151 está en avances/objetivo_2/forma y V002–003 en CONSOLIDADO_DENSIDAD_FIJA/control. Se cotejaron los archivos contra VERSIONES.tsv.

| ID y archivo | Fecha local | SHA-256 |
|---|---|---|
| N141 · 49_masas.md | 2026-12-14 22:24:46 | 4b9bcdcc6c613f54b101b03b781770b6de39805a38b8e9c1236970bdb6b88fca |
| N142 · 50_acoplar.md | 2026-12-14 22:25:27 | 09bd61275e84ed8af6f6b5d747e9b28f94fde9ae1d0ea458a1dc7b24d88c12f8 |
| N143 · 51_factorizar.md | 2026-12-14 22:26:10 | f89b4836e4b2742a46b23006268fffa1c1f0915b05d5ab1b6e7d0deebc1fd90b |
| N017 · 01_modelo.md | 2026-12-14 18:43:33 | 93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9 |
| N033 · 08_umbral.md | 2026-12-14 19:01:49 | 9b95059957277a425ac265e4c5ca046486538a09b0df3f8a8e0d1900ec8fa359 |
| N036 · 09_intercambio.md | 2026-12-14 19:04:10 | e22f03afb8a2c04720e9b05b14263d66b934dfde61a589748eb083ff403178eb |
| N058 · 15_aristas.md | 2026-12-14 19:32:24 | 83f93389ec01586be202be1e94de3cba6dbed970474711f2c130f1582b714676 |
| N059 · 17_contactos.md | 2026-12-14 20:30:07 | 054ba929901b8b99ba560fffbe71605fc5541855076bca62d39083f1ab1e61c6 |
| N068 · 22_escalas.md | 2026-12-14 20:46:50 | c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae |
| N071 · 24_tramos.md | 2026-12-14 20:50:43 | 8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a |
| N111 · 34_palabra.md | 2026-12-14 21:41:55 | ae3358b0a97c75edf0c7a815fdba0e7e4ac4c8f4e7148f9770f6d8bb6cf92db6 |
| N116 · 37_borrar.md | 2026-12-14 21:46:18 | f55a19d6ebc8a32fa7ce63dd97b7ac150c0a7d42195993a2a5c8e98f26e5c94b |
| N129 · 44_datos.md | 2026-12-14 22:08:29 | c91e178c0ed9616e529f684cc056022407d3905c5e1a9c9f12fa89366daa4607 |
| N131 · 45_sustitucion.md | 2026-12-14 22:12:13 | e0e49d39dfbf6225bfeb841b8e96361457dcbf1054512730a22b3dce9be2fe6d |
| N133 · 46_conectores.md | 2026-12-14 22:15:16 | 56a738f6d3dae2844efdcfa7eef9c36cdabf96e7ffd69320cfa3256d75d3c5f2 |
| N134 · 47_hileras.md | 2026-12-14 22:16:16 | fb2469c572d3d46228a27c75de17a7ad7f8e6ccf04efb7ca584673eebc56973b |
| N135 · 48_empalme.md | 2026-12-14 22:16:43 | e671d5d1fe6297008f62c0a82cf97a4945c1433e7e96a033718e65d6b46cdcb7 |
| V151 · comparacion.md | 2026-12-13 23:23:29 | 0ef91ae336d78161ce57132a31b0f0ca0580d2c19e9633b40ce7e85134f1f061 |
| V003 · forma.md | 2026-12-14 17:19:15 | ccadfc8c44ba228af0475fd7231001cfd19b8e5b9beabaaef385eecb286b078d |
| V002 · equilibrio.md | 2026-12-14 17:20:07 | edcb723099e1a33349a00d6872d73fecdcfe1bbdd8d4abf27e2c97d99d1f59e7 |
| N136 · hija.md | 2026-12-14 22:17:40 | 2f21842414f66c4ab1c5303cae125c50746adead0106ecae4c88bf96b552f771 |
| N139 · traslado.md | 2026-12-14 22:23:58 | 3c87c8f9efbba787abf40c919fd53d7b0a9df9941c353006efe9951d9cf3024c |
