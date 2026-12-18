# Revisión adversarial independiente de [370] · Exigencias intermedias y borde

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [370, §§1–3](370_parejas_con_exigencias_intermedias_y_borde_exacto.md), SHA-256 `cf0dcf710ba14ce9f613d7905a36fd96b10f5cae6d0cdfb402d77da5a6756a01`. Considero demostradas (1)–(4) y la cuenta final del árbol en el alcance indicado. La extensión a visitas intermedias conserva la ganancia por distancia para cada conjunto determinista. No hallé una brecha en las dos comparaciones de máximos ni en el signo del borde.

## 1. Versiones y alcance

Los identificadores abreviados son prefijos SHA-256. Contrasté las pruebas originales y los alcances de las siguientes entradas.

* [141, §§1–5](141_interaccion_de_filas_no_consecutivas.md) `3278f133bd31a67e` y su [revisión, en particular §6](revision_141.md) `96caacbf0a2d4779`. El texto vigente ya distingue las dos ventanas en banda común y la asignación de las llegadas.
* [252, §§1–4](252_amplificar_con_las_visitas_exteriores_fijas.md) `0ae71438f3f3acc1` y su [revisión](revision_252.md) `7b620a2a49404686`. Se adapta la prueba de amplificación con las visitas fijas. El enunciado de esa nota por sí solo cubre dos intervalos exteriores.
* [117, (1)–(2)](117_diferencias_mixtas_con_exigencias_previas.md) `ae6c38970910ce94`, [127, §§1–3](127_dos_omisiones_de_optimos_con_visitas_previas.md) `1389e6ea8700092d`, [10, (1)](10_cortes_canonicos.md) `01bd2f9fcbc64b07` y [138, (1) y §2](138_margenes_mas_alla_de_tres_medios.md) `b12ddea5a2ca3d20` para la identidad, los presupuestos y el alcance del control en un intervalo.
* [01, §§2–4](01_dos_omisiones.md) `c21cb3320a0ff2fc`, [08, (2) y §3](08_geometria_minima.md) `e290b22afb1755c4`, [D, §9, (Par1)–(Par2)](../notas/OSBD_despues_de_3_4.md) `2d8851047eafffaf`, [auditoría del ahorro, §§2–3](auditoria_coeficiente_ahorro.md) `0f57d66886d63ce5` y [119, (1)](119_anticoncentracion_con_testigo_de_un_solo_lado.md) `7841aac02710d3de` para listas, tiempos, gradientes y separación.
* [142, (2)](142_reduccion_a_una_pareja_de_vecinas.md) `b6e1f399152abcd5`, [144, (1)](144_cambio_de_raiz_de_la_interaccion_vecina.md) `5c480726e44fae04`, [160, (1)](160_tasa_de_raiz_cuadrada_en_la_ley_de_una_pareja.md) `1372af17861c2b17`, [265, §2](265_forma_con_el_grupo_interior_y_corrimiento_logaritmico.md) `afb4f0a5c0201a82` y [369, §§1–2 y 5](369_tres_correcciones_hasta_orden_nueve_cuartos.md) `964e2af86621338f` para el borde, su media y la normalización por nivel.

Se trabaja en la raíz determinista ordinaria de Poisson con $\ell^{1+c}\le M\le\ell^P$ y $\lambda/\ell$ en un compacto positivo, con ambos lados de los cortes. La ventana polinómica se amplía para cubrir la duración. Los márgenes proporcionales de $Q$ dan márgenes $\gg\ell$ a ambos lados de las bandas. Las constantes pueden depender de las potencias fijas y de esos márgenes. En inviabilidad se anulan conjuntamente las pérdidas y las diferencias. La probabilidad de inviabilidad es $\le M e^{-\lambda}$ reservando para cada fila una ventana de duración $\lambda$. Las otras excepciones de potencia arbitraria se pagan por momentos polinómicos del total de marcas antes de integrar. Al comparar máximos auxiliares se mantiene $-\infty$ para una clase vacía.

## 2. Los dos signos y los dos tamaños de déficit

Escribo $Si=S\cup\{i\}$, y análogamente para los otros conjuntos. Por [117, (1)],
$$
 \delta=L_S+L_{Sij}-L_{Si}-L_{Sj}
       =D_{Si}+D_{Sj}-D_S-D_{Sij}.
$$
Si $\delta>0$, ningún óptimo de $S$ puede visitar $i$ ni $j$, pues, por ejemplo, $L_S=L_{Si}$ implicaría $\delta\le0$. Se usa ese óptimo junto con uno de $Sij$. Si $\delta<0$, los óptimos de $Sj$ y $Si$ omiten respectivamente $i$ y $j$. En ambos casos compartir una marca de fila estrictamente intermedia permitiría intercambiar las colas a partir de ella y obtener para los otros dos problemas la suma estrictamente mayor. Cada una de las dos cadenas resultantes conserva todas las visitas de $S$, incluida la fila de la marca común si la exige. El razonamiento cubre cualquier elección de óptimos del lado mayor.

Para $H\le\ell^{3/2-\zeta}$, [127, §2] y [138, (1)] dan simultáneamente
$$
 \frac{D_Q}{D}\le C\ell^{-\zeta}
       +C_\theta\big(\ell^{-1/2+\theta}
                     +\ell^{-1/4-\zeta/2+\theta}\big)=o(1),
 \qquad D=\sqrt\lambda .
$$
La monotonía $0\le D_{S'}\le D_Q$ evita una unión por subconjuntos. A altura $p\asymp m_0=\lceil\Lambda^{12}\rceil$, [08, (2)] admite también fracciones fijas de la banda. Para déficit hasta $2D$ el error relativo de duración es $O(p^{-1/3}\sqrt{\Lambda+2D/s_p})=o(1)$. La reparación de [127, §2] en una banda de $p$ filas y duración $V\asymp p\lambda$ mueve los cortes interiores por a lo sumo $2pw$, $w=C\log(2+\ell)$, y reserva tiempo $2w$ por fila. Por las cuentas y huecos simultáneos cuesta a lo sumo un polilogaritmo $K$. Mantiene los cortes extremos y satisface incluso todas las visitas de la banda.

Se deducen tres consecuencias. Cada óptimo original tiene déficit local $\le K$ en esas bandas por sustitución. Cada incremento al exigir una fila adicional cuesta $\le K$. Los dos pesos del lado mayor pertenecen a $[L_S-K,L_S]$ aumentando $K$ para dos incrementos, y $|\delta|\le K$ por diferencia de incrementos. El precio polilogarítmico es necesario en los gradientes y al contar índices del casi empate. El presupuesto libre global, que puede ser mayor, basta para listas, duración y separación. Para $h=1$ se aplica ya la primera parte de [127, (1)] con su extensión explícita a cualquier exigencia previa.

## 3. Llegadas y átomo de Poisson para $h\ge2$

Rehice la prueba de [141] con el presupuesto anterior. Si $h\le4m_0$ se usa la banda de $12m_0$ filas con márgenes $\ge3m_0$. Si $h>4m_0$ se usan dos bandas disjuntas de $2m_0+1$ filas. Las cadenas no pueden omitir un tramo de $\lfloor m_0/10\rfloor$ filas consecutivas, pues podrían atravesarlo en tiempo cero contradiciendo [08, (2)]. Los saltos ensayados tienen ambas marcas y longitud menor que $m_0/4$. La primera marca estrictamente posterior en filas a cada omisión queda a distancia temporal $\ge c_1m_0\lambda$ de ambos cortes de su banda.

Con el exterior de las bandas fijo, [01, §2] localiza las llegadas en sendas ventanas de longitud $\le K\lambda$. En banda común se toman **dos** celdas de entrada con repetición, una por testigo, pagando el segundo momento del tamaño de la lista. En bandas separadas se toman la primera entrada y la última salida, pagando el producto de tamaños. Estos momentos son polilogarítmicos. Las listas cubren a todas las cadenas de déficit libre $\le2D$, sin usar la geometría de $S$.

Se aplica Mecke simple a una llegada común y doble a dos marcas distintas, incluso si tienen igual etiqueta. Para un salto de $l$ a $r$ en $t$, la sustitución local conservando la llegada o suprimiéndola da las dos pruebas $A_r(t-)-A_l(t-)\le K$ y $C_l(t)-C_r(t)\le K+1$. Aquí se compara con el libre de la banda. El presupuesto local ya incorpora la posible pérdida al no respetar las visitas en una optimización libre. Los dos puntos de Mecke se conservan en los máximos con requisitos y se quitan en los gradientes reiniciados, aumentando en dos los umbrales. Tras deducir las condiciones necesarias se retiran las regularidades. La cota de [D, (Par1)] se aplica a aristas distintas de una misma orientación y tiempo de lectura, con $N\asymp m_0$ filas y duración $V\ge256N$. El error exponencial en $N$ tolera las integraciones polinómicas. Para dos aristas y $V<256N$ basta uno, absorbido en $K/(1+V)$.

Una llegada común exige un salto de longitud $\ge h+2\ge4$ en la cadena que omite $i$ y es imposible para el signo negativo porque esa cadena debe visitar $j$. Se pagan cuatro gradientes en cada sentido, a precio conjunto $K\lambda^{-4}$ por unidad de tiempo, y $K\lambda^{-3}$ integrado.

Para llegadas distintas $u<v$ en banda común, $a=v-u$ y $a_*=\min(a,\lambda)$, los pares de aristas $\{i,i+1\}$ y $\{j,j+1\}$ son disjuntos incluso para $h=2$. Si $a\le\lambda$ se reinicia directamente en $u-\lambda$ y en sentido inverso en $v+\lambda$, admitidos para ambas cadenas por los márgenes. En cada nivel, el incremento en el tramo intermedio es $a+O(K\sqrt{1+a})$ por las cuentas por fila y la suma sobre una partición de $O(m_0)$ términos. Al trasladar al extremo exterior el par de la otra llegada se paga allí umbral $K\sqrt{1+a}$. Después se olvida la regularidad de ese tramo. Los dos exteriores cuestan juntos
$$
 K\lambda^{-2}\min(1,(1+a)/\lambda)^2.
$$
Cuando $a>\lambda$ basta el par propio de cada exterior. Los dos reinicios en sentido contrario en las franjas de largo $a_*/8$ contiguas a las llegadas cuestan conjuntamente $K/(1+a_*)^2$. Se usan cuatro intervalos disjuntos y ninguno lee $(u+a_*/4,u+a_*/2)$.

En esa ventana la primera cadena, parametrizada cambiando de fila en cada llegada, no comparte marcas con la otra. Para signo positivo ya pasó $i$ pero aún no pasó $j$, que omite. Para signo negativo, si cruza primero $i$, la primera cadena usa filas $>i$ y la segunda aún está en filas $<j$. Si cruza primero $j$, los rangos de filas son disjuntos. Esto permite que la segunda marca señalada pertenezca a ambas cadenas. La disjunción requerida sólo afecta a la ventana abierta. En bandas distintas se usa $(u+\lambda/4,u+\lambda/2)$. Para $a<\lambda$ las cadenas entonces son distintas y cada una permanece en su banda por los márgenes temporales, aunque la marca en $v$ esté dentro de la ventana en otra fila. Para $a\ge\lambda$ rige el argumento anterior. Los cuatro pares de gradientes en bandas distintas, leídos a duración $\lambda/8$, cuestan $K\lambda^{-4}$ por independencia de las bandas y de los dos sentidos en cada una.

Hay un subintervalo abierto de la partición en $4N$ piezas en el que la primera cadena permanece en una fila $e$. Recoge todas sus marcas por maximalidad, y la otra cadena ninguna de ellas. Para cada una de las $\le4N^2$ elecciones, fijamos el exterior del rectángulo en $e$, incluidos los puntos de Mecke. Los ensayos de gradientes ya son medibles allí. Con $Z>0$ marcas dentro, el óptimo restringido en la primera clase vale $P_0+Z$. $P_0$ optimiza los dos tramos exteriores con filas respectivamente $\le e,\ge e$ y todas las exigencias salvo posiblemente $e$, que queda satisfecha por $Z>0$. El óptimo de la segunda clase que evita el rectángulo queda fijo. Son clases con exigencias determinadas antes de leer $Z$, en un número acotado de asignaciones. En la realización testigo ambos máximos coinciden con los originales. Agregando $Z=0$, sólo quedan $2K+4$ cuentas posibles como máximo en el caso viable. El átomo máximo de Poisson da el factor $K/\sqrt{1+a_*}$, o $K/\sqrt\lambda$ en bandas distintas. Este paso sería inválido si se optimizara sobre conjuntos $S$ elegidos con los relojes.

En banda común y $0<a\le\lambda$ la integral es a lo sumo
$$
 K\lambda^{-3}\int_0^\lambda(1+a)^{-1/2}\,da\le K'\lambda^{-5/2}.
$$
Para $a>\lambda$ y en bandas distintas se paga $K\lambda^{-9/2}$ por área $\le K\lambda^2$. Filas, listas y el tope de $|\delta|$ sólo agregan polilogaritmos. Así queda (2) para la extensión de altura. Con $\eta=\epsilon/2$ y $0<\gamma<\min(\epsilon,1/10)$ se tiene $\ell^\eta h^{1/3}\le\ell^\epsilon$ si $2\le h<\ell^\gamma$.

## 4. Distancias de potencia y amplificación con $S$ dentro de la banda

Para $h\ge\ell^\gamma$ los mismos óptimos satisfacen $S$, están a distancia $\le K$ de $L_S$ y tienen déficit libre $o(D)$. El déficit respecto del libre en un tramo entre cortes propios no supera el global. En el tercio central las duraciones son comparables por [08, (2)] y $o(D)\ll s_h/\Lambda$. Por [08, §3] aplicado a una subfranja interior de altura comparable con $h$ hay una frontera $f$ de una lista determinista de $O(K)$ elementos con separación $u_0=a_0w_h/\Lambda^3$ para $a_0>0$ fijo suficientemente pequeño. Se puede reducir el exponente mínimo de altura al tomar una fracción de $h$. Las bandas de omisión y las $m_0$ filas $V$ posteriores a $f$ son disjuntas. No se necesita liberar un conjunto intermedio, operación que podría destruir la disjunción.

Para $f$ e $I=[z,z+m_0\lambda)$ fijos, $u_0/(m_0\lambda)\to\infty$ como potencia salvo logaritmos. El tránsito de la otra testigo evita por completo $J_I=[z-m_0\lambda,z+4m_0\lambda]$, pues ambas duran entre $m_0\lambda/2$ y $2m_0\lambda$. Los márgenes hacen caber la ampliación. En la lista uniforme de [252, §3], a exterior fijo y cuenta $n$, cada máximo de las clases respectivas se halla entre $L_S(n)-K$ y $L_S(n)$ en el suceso fuente. En particular $|P_n-P_*|\le K$ con ambos finitos. $P_*$ se define por un cruce enteramente exterior, por tanto es fijo aunque $S$ contenga todas las filas de $V$. El centro $L_S(n)$ puede variar.

Un óptimo finito de $P_n$ se elige antes de revelar los puntos siguientes, con cortes medibles por enumeración de las subpalabras y los huecos. Sobre su intervalo de cruce se pueden admitir simultáneamente todos los puntos nuevos que caigan en la fila activa. La probabilidad por punto es al menos $(m_0\lambda/2)/(5m_0^2\lambda)=1/(10m_0)$. No se quita ninguna marca ni se altera una visita obligatoria. Para $l_0=\lceil m_0^3 K\rceil$ la media de aciertos es al menos $m_0^2K/10$. Chernoff y una unión polinómica dan $P_{n+l_0}>P_n+2K$ para cada índice central con $P_n$ finito, salvo fallo de potencia arbitraria. Por monotonía quedan a lo sumo $l_0$ índices fuente, aun si las clases eran inviables en índices anteriores.

En el paso a la imagen es crucial aplicar $L(n+d)\le L(n)+d$ al **libre**. Como prueba de la distinción, en la palabra $133323$ imponer la fila dos da máximo tres. Insertar un dos después del uno permite longitud seis. El libre en cambio pasa de cinco a seis. En [370] se usa la desigualdad correcta. Para $1\le d\le\lfloor D\rfloor$, las dos cadenas originales mantienen sus marcas y cortes, déficit libre $\le2D$, separación y ensayos locales de omisión, pues las bandas de omisión no se modificaron.

Sea $\mu=5m_0^2\lambda$ y $\pi_\mu$ la masa de Poisson correspondiente. Para $|n-\mu|\le C\Lambda\sqrt\mu$,
$$
 \frac{\pi_\mu(n+d)}{\pi_\mu(n)}
   =\prod_{j=1}^d\frac{\mu}{n+j}
   \ge \exp[-C'(D\Lambda/\sqrt\mu+D^2/\mu)]\ge c'>0.
$$
Los dos términos son de orden $\Lambda/m_0$ y $m_0^{-2}$. El rango central se exige sólo en la fuente. Sea $E_I(n)$ la fuente regular a índice $n$, y $F_I(k)$ la intersección en la imagen de $T_f(2D)$ a separación $u_0$, los ensayos de omisión $\mathcal B$ y la condición de que la lista de entrada a $V$ allí calculada intersecta $I$. Se agrega como alternativa a $F_I$ el fallo de cobertura simultánea de las listas de la imagen. A exterior y lista uniforme fijos, excluido el fallo de Chernoff,
$$
 \lfloor D\rfloor\sum_n\pi_\mu(n){\bf1}_{E_I(n)}
 \le C l_0\sum_k\pi_\mu(k){\bf1}_{F_I(k)} .
$$
En efecto cada $k$ admite a lo sumo $l_0$ orígenes y cada origen determina $d=k-n$. Al integrar se restaura la ley de Poisson de cada imagen. Se paga en ella la excepción de cobertura antes de la unión polinómica. Las listas se recalculan, sin exigir que se conserven las de la fuente. Al sumar en $I$ se obtiene [252, (4)] con
$$
 \frac{C l_0}{D}\mathbb E[Z {\bf1}_{\mathcal B}{\bf1}_{T_f(2D)}]
$$
más un error de potencia arbitraria. Aquí $Z$ cuenta las celdas que tocan la lista de entrada a $V$. Cada intervalo de longitud $K\lambda$ de esa lista toca a lo sumo un polilogaritmo de celdas. La cota de momentos de todos los órdenes de [01, §2] se transfiere a $Z$.

Para $0<\rho<\epsilon/8$ se truncan $Z$ y los tamaños $Z_1,Z_2$ de las listas de omisión a $\ell^\rho$ con fallo arbitrario por momentos. Se acota $Z$ por ese tope y se elimina su condición, que puede leer las bandas de omisión. Los tamaños $Z_1,Z_2$ sí se conocen dado el exterior $\mathcal E$ de ambas bandas. En [127, (2)] el costo condicional de los ensayos viejos en este rango es $\le K\ell^{-2+2\rho}$. Aquí las bandas son distintas, así que bastan dos gradientes por lado de una llegada en cada banda, a costo $K\lambda^{-2}$ por unidad de tiempo y $K/\lambda$ por ventana.

Remuestreando sólo esas dos bandas como en [01, §4], el libre en cada una a cualquier duración $v\le C m_0\lambda$ es $v+O(KD)$ en la muestra original y en la copia. Esto sigue de la concentración simultánea por filas. Por [08, (2)] cumplen esa restricción las dos testigos originales a déficit $2D$ y un óptimo libre de la copia. Al transferir éste al entorno original reoptimizando las bandas a cortes fijos resulta $\widetilde L\le L+KD$. Recíprocamente los pesos transferidos de las testigos son $\ge L-2D-KD$ y los cortes en $f$ no cambian. Se obtiene $\widetilde T_f(K'D)$ fuera de fallo arbitrario en la ley conjunta.

Retiradas las regularidades, la separación en la copia es independiente de los ensayos viejos **dado** $\mathcal E$. Se acota condicionalmente sólo el costo de los ensayos y al integrar queda la probabilidad ordinaria de $\widetilde T_f(K'D)$. Para [119, (1)] con test seguro se cumplen el margen proporcional de $f$, $1\le u_0\le w_M$ y $K'D/\sqrt{u_0}\le K''h^{-1/3}\le\ell^{-\gamma/4}$. La probabilidad es por tanto $\le KD/s_h$ más error arbitrario. Este uso evita las restricciones de tamaño de $h$ del enunciado de [01, (1)].

La esperanza en [252, (4)] se acota así por $K\ell^{-2+3\rho}D/s_h$ más error arbitrario. Se puede ceder $\rho$ adicional como en [370]. Tras el factor $C l_0/D$, el tope de $|\delta|$ y la unión en $f$ queda $K\ell^{-2+4\rho}/s_h$, suficiente para (1). Ninguna de las dos comparaciones de máximos autoriza tomar allí el supremo en $S$ dentro de la esperanza.

## 5. Signos, suma y escala del árbol

En [117, (2)] las listas $r,r-1,\ldots$ y $r+1,r+2,\ldots$ dejan para $(i,j)$ exactamente el conjunto previo $[i+1,j-1]$. La única pareja a distancia uno da $+Z_r$ en $\delta(A,J)$ y por tanto $-Z_r$ en $D_Q=D_A+D_J-\delta(A,J)$. Para cada fila del lado más corto se suma a lo sumo $\sum_{h=2}^H h^{-1/3}\le C H^{2/3}$. El otro lado tiene al menos $H/2$ filas, lo que da (3). Al ir imponiendo cada $j$ en orden creciente y enumerar las anteriores en orden decreciente se recupera [142, (2)] para cualquier altura como identidad
$$
 D_Q-\sum_{i\in Q}c_i+\sum_{i,i+1\in Q}Z_i
   =-\sum_{\substack{i,j\in Q\\j-i\ge2}}\delta(i,j\mid[i+1,j-1]).
$$
Hay $H-h$ sumandos por distancia, de donde (4). Para $H=1,2$ el residuo es cero. Las identidades son exactas también en inviabilidad por la anulación conjunta.

En [369] se usa la raíz ordinaria de $M=\lceil\ell^{120}\rceil$ y $\lambda=\ell$. Los nodos deterministas interiores de altura $H\le\ell$ cumplen las hipótesis de (3), por ejemplo con $\zeta=1/2$. Para $H=\ell^{1+x}$ la razón del error al retener $Z_r$ respecto de $P_H$ es a lo sumo
$$
 C_\epsilon H^{2/3}\ell^{-5/2+\epsilon+11/6+\Gamma}
     =C_\epsilon\ell^{\epsilon+2x/3+\Gamma}.
$$
El rango $x\le-3\Gamma/2$ llega a hojas unitarias para $0<\Gamma<2/3$. Al dividir por la altura total se paga el costo por fila en cada nivel. Se puede absorber el número logarítmico de niveles en una pérdida arbitraria o sumar la progresión de $H^{2/3}$. Cada pareja vecina se separa en un único padre.

Al completar las parejas de niveles más altos se usa la **media con signo** de [265, §2]. Por [144, (1)] con ambas alturas $M$ y radio $\lceil\ell^{30}\rceil$ y por [160, (1)],
$$
 \mathbb E Z_i=\ell^{-2}j(\ell)+O_\epsilon(\ell^{-12+\epsilon})
               =O(\ell^{-2}).
$$
Esta cuenta es por pareja interior en esa raíz y no exige que la altura del padre sea la longitud del intervalo de [265]. La cota de (1) para $\mathbb E|Z_i|$ por sí sola arrastraría una pérdida $\ell^\epsilon$. Una pareja por padre cuesta $O(\ell^{-2}/H)=O(\ell^{-3-x})$ por fila en media. Para $x\ge-3\Gamma/2$ basta
$$
 3-3\Gamma/2\ge11/6+\Gamma
    \quad\Longleftrightarrow\quad \Gamma\le7/15.
$$
El extremo se admite también sumando en los niveles, pues $1/H$ decrece geométricamente. Para $\Gamma=5/12$ de [369] el punto de cambio es $x=-5/8$ y el precio del borde omitido queda en $O(\ell^{-19/8})$ por fila, con margen $1/8$ frente a $9/4$. En los padres mayores sigue haciendo falta el control separado de la interacción. El paso de las hojas no aumenta por sí solo el exponente global.

## 6. Intento finito de refutación

Enumeré en memoria las 38 245 palabras de longitud nueve sobre cinco letras que contienen $12345$ como subsecuencia. Para cada máscara de letras visité las extensiones débilmente crecientes guardando todas las máscaras de posiciones de peso óptimo y después maximicé sobre superconjuntos de la máscara requerida. Entre 3 059 600 elecciones de palabra, pareja y exigencias deterministas obtuve 3 408 diferencias positivas y 1 824 negativas, con 144 no nulas que incluyen exigencias estrictamente intermedias. Por ejemplo $121132435$ con $i=2$, $j=4$, $S=\{3\}$ da $(L_S,L_{Si},L_{Sj},L_{Sij})=(6,6,6,5)$ y $\delta=-1$.

Verifiqué las omisiones y la disjunción de las 6 336 parejas de óptimos del lado mayor, la identidad de (3) en 764 900 divisiones y la de [142, (2)] en 573 675 intervalos no vacíos. Este control sólo examina consistencia combinatoria. La uniformidad y las potencias proceden de los argumentos anteriores.
