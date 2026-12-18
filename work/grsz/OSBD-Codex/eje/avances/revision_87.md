# Revisión independiente de la tasa del campo en un dominio creciente

**13 de diciembre de 2026. Dictamen favorable a [87, (1) y (10)](87_tasa_del_campo_en_un_dominio_creciente.md)**, versión de prefijo SHA-256 6f965dc4c61a8fb4. Tomé como insumos [86, §1](86_acoplamiento_uniforme_de_una_franja.md) y [82, (1)](82_variacion_hoja_browniana.md) sin juzgar aquí sus demostraciones. No encontré una implicación inválida. El caso de crecimiento subpolinómico de $K$ en $\ell$ queda cubierto. Identifiqué una dificultad en la prueba impresa del módulo de [DOV], ajena al enunciado que se cita. En §4 doy una deducción directa de las dos cotas del paisaje usadas en [87].

## 1. Parámetros y comparación en alturas pequeñas

Con $\nu'=3\nu+3$, [83, (1)](83_geometria_de_la_sustitucion.md) y [84, (7)](84_bifurcaciones_en_celdas_activas.md) permiten fijar $p,\eta>0$ antes de $K,\ell$. En particular $\epsilon=\omega\eta/10^4<10^{-29}/(\nu'+1)$. Se siguen las dos comparaciones de $R^{1000}$ de [87, §1], $q\ge K^{0.99}$ y $\Delta\asymp R^{-20}$. La ventana de tiempos e índices necesaria cabe en una de grado fijo en $\ell$. Incluso para desplazamientos de módulo $R^4$ la distancia al tiempo nominal es $O(\ell K^{2/3}R^4)=o(\ell q)$, pues $K^{-1/3}R^{24}\to0$. Para $d\ge K/(5R)$ y argumentos de módulo $\le4R$, el error relativo de duración es $O(R^2K^{-1/3})$.

Si $K<\ell^{1/100}$, tenemos $d\le10KR<\ell^{1/50}$. Para [60, (1)](60_centro_fisico_y_topologia.md), [57, §1](57_centro_de_forma.md) extiende a esas alturas los coeficientes de base y [55, §1](55_comparacion_en_ley.md) da $\widetilde e_d=O(\ell^{-3/2000})$ incluso con el aumento del grado. El cambio de centro cuesta en unidades $s_K$ a lo sumo
$$
 C(s_d/s_K)(1+8R w_K/w_d)\widetilde e_d
       \le C R^2\ell^{-3/2000}.
$$
Tras multiplicar por $R^{10}$ queda $o(1)$ porque $R^{12}=o(\ell^{12/10000})$. El costo de [71, (5)](71_acoplamiento_diadico.md) después de la misma multiplicación está acotado por
$$
 C_A R^{10+1/3}\ell^{-1/2+1/30}\log^{11}(2+\ell)=o(1).
$$
Se aplica una sola vez a todas las filas de la ventana. Esto prueba (3) sin suponer que $\log\ell$ sea menor que una potencia de $K$.

Para [74, (1)–(4)](74_cortes_con_dos_leyes.md) ambos exponentes $\eta_0$ de [87, §2] son menores que $\kappa/100$ con $\kappa=1/1000$. Cuando $K\ge\ell^{1/100}$, $q\ge\ell^{0.0099}$ y $\ell^{\epsilon/200}\le R^{1/2}$. En el régimen pequeño, si $W$ es un movimiento de la referencia, $W'(u)=\sqrt{K/\ell}\,W(\ell u/K)$ tiene de nuevo la ley requerida. En duración $V$ y altura $d$ el valor browniano centrado es el máximo sin deriva menos $(d\sqrt\ell+V/\sqrt\ell)$. Con duración $KV/\ell$ y parámetro $K$ toda esta diferencia se multiplica por $\sqrt{K/\ell}$, igual que $s_d$. El cambio conserva los óptimos y multiplica sus tiempos por $K/\ell$. La ventana resultante es de grado fijo en $K$, y $q\ge K^\kappa$. Así se obtiene la pérdida anunciada incluso si $\ell$ supera toda potencia de $K$. Las excepciones de orden arbitrario en $\ell$ o en $K$ se convierten en excepciones de orden arbitrario en $R$.

## 2. Ley conjunta de los bloques y de los relojes

La [Definición 1.4 de DOV](https://arxiv.org/pdf/1812.00309v7#page=5) da independencia para los intervalos abiertos contiguos. La escala de la hoja es $\Delta^{1/3}$. En cada bloque se traslada el origen físico a $i\ell$ y se ordenan las filas por recorrido como en [44, §2](44_base_de_la_induccion.md). El núcleo en las unidades del campo se obtiene del de altura $q$ multiplicando sus argumentos por $\Delta^{-2/3}$ y su valor por $\Delta^{1/3}$. No se desplaza ninguna de las dos puntas por una fila adicional en este paso.

Sea $\kappa_i(S_i,\cdot)$ la ley condicional de las filas en el acoplamiento de una franja. Si sólo se usó una restricción de la hoja, se puede evaluar el núcleo condicional en esa restricción. Son espacios de Borel estándar. Dado el paisaje se toma el producto de estos núcleos y de la ley original para las demás filas. Al integrar se obtiene el producto de las marginales originales, por independencia de las $S_i$. En el régimen pequeño se aplica después el núcleo de los relojes dadas **todas** las filas brownianas del acoplamiento de [71, §§3–4]. Por integración se recupera exactamente la ley conjunta de [71]. La probabilidad de fallo de (3) es la incondicional. Una cota de esa magnitud para cada trayectoria browniana condicionante no sería consecuencia de la desintegración y tampoco se utiliza.

En [86, §1] se admite toda altura $q\to\infty$ hasta $\ell^{\nu'}$, lo cual importa cerca de $K=\ell^{1/100}$, donde $q$ puede estar debajo del umbral de [83]. Para la otra ley sirve el acoplamiento maximal de [82, (1)] y la extensión condicional a los movimientos. En ambas aplicaciones hay margen porque
$$
 R^4\Delta^{-2/3}\le 2^{2/3}R^{52/3},\qquad
 q^{\omega\eta}\ge R^{9900},\qquad
 q^{-20p}\le q^{-\omega/2000}\le R^{-4.95/\eta}.
$$
Además $q^{\omega\eta}\le q^p$. La suma de las probabilidades de fallo sobre $O(R^{21})$ bloques es $O(R^{-100})$. En visitas la cota inferior finita de [74, (2)] permite retirar el piso simultáneamente. Un bloque comparte las mismas filas en todas las consultas que lo atraviesan.

## 3. Composición, localización y márgenes de la malla

Por [44, (2)] se componen los crudos con tiempos cerrados, sin coincidencias de marcas entre filas casi seguramente. La referencia admite cortes no decrecientes. Dentro de cada ley el mismo centro afín es aditivo. Para un corte a distancia $d'\ge q$ desde la entrada, la interpolación lineal en unidades $w_K$ queda en $[-4R,4R]$. La desviación de [74, (4)] en esas unidades es a lo sumo
$$
 C R^{1/2} w_{d'}(\theta)/w_K\le C' R^{7/6},
 \qquad \theta\asymp\ell,\quad d'\le 8KR .
$$
La cota incluye todos los cortes de todos los óptimos. En sentido inverso, cualquier lista restringida a $[-R^4,R^4]$ da duraciones admisibles por §1.

Por [DOV, Corolario 10.7](https://arxiv.org/pdf/1812.00309v7#page=59) se tiene (5), tomando norma euclídea. Con $C_*\le R$ y puntas de módulo $\le4R$, $1/(5R)\le h\le8R$, el módulo del paisaje es $\le CR^3$. Al pasar por $|z|\ge R^4$ cada pieza tiene $h\le8R$ y desplazamiento $\ge |z|/2$. En la suma, el término positivo $C R^{4/3}\log^2(2+|z|)$ es $o(z^2/R)$ uniformemente, también al tender una duración a cero por la acotación de $h^{1/3}|\log h|^{4/3}$ en $(0,1]$. La penalización es al menos de orden $R^7$. El [Lema 10.8 de DOV](https://arxiv.org/pdf/1812.00309v7#page=60) da máximos simultáneos. En una lista óptima, reemplazar todos los sumandos a cada lado de un corte por los de la composición directa sólo puede aumentar la suma hasta el valor total. Por tanto la lista utiliza un máximo entre los extremos originales en cada corte, y la restricción también vale para el paisaje. En ese producto común la pérdida es $\le CR^{21}R^{-1000}\le R^{-900}$.

Los cuatro enlaces de [87, (7)] miden entre $q$ y $2q$ filas, con pendiente nominal. Los índices exteriores quedan dentro de $4KR$ en módulo y la separación interior es al menos $K/(3R)-4q\ge K/(5R)$. La minoración de los enlaces se suma para obtener la cota inferior y se resta para la superior. Su costo es $O(R\Delta^{1/3})=O(R^{-17/3})$. En el régimen pequeño se usa (3) para el intervalo consultado completo, sin requerirla para los enlaces.

## 4. Verificación directa de las cotas de DOV

El enunciado de la [Proposición 10.5 de DOV](https://arxiv.org/pdf/1812.00309v7#page=57) da exactamente el primer renglón de [87, (8)] con $b=4R$, separación mínima $a=1/(5R)$ y $\rho\le a^3/b^3$, holgada para $\rho\le C\Delta$. El prefactor de la cola es $O(R^{16})$. En la [prueba, después de (105)](https://arxiv.org/pdf/1812.00309v7#page=58), los radios escritos $b^3/a^3$ para el [Lema 2.8](https://arxiv.org/pdf/1812.00309v7#page=17) exceden el alcance $a^3/b^3$ de (105). Además la caja allí parametrizada por tiempo inicial y duración permite tiempo final $3b$. Para que el dictamen sea independiente de esas líneas, deduzco (5) y (8) a las escalas necesarias.

Escribo $J(p)=\mathcal L(p)+(x-y)^2/h$, $h=t-s$. Para $b=2^j$, $j\ge1$, y $\delta=2^{-n}$, $n\ge0$, uso la malla de paso $\delta$ en $[-2b,2b]^4$ con $h>0$. Con una misma constante aleatoria $M\ge1$ de cola $\Pr(M>m)\le Ce^{-cm^{3/2}}$ se tienen las siguientes tres cotas simultáneas, con $N=j+n$.

1. En los puntos de la malla, $|J(p)|\le M h^{1/3}N^{2/3}$ por el escalamiento, la [estacionariedad tras sumar la parábola](https://arxiv.org/pdf/1812.00309v7#page=46) y [DOV, Teorema 2.3](https://arxiv.org/pdf/1812.00309v7#page=15).
2. Para pares distintos a distancia en norma máxima $\le4\delta$ con ambas duraciones $\ge b\delta^{1/3}$, se tiene $|J(p)-J(p')|\le M\delta^{1/3}N^{2/3}$. En el [Lema 10.4 de DOV](https://arxiv.org/pdf/1812.00309v7#page=56), la distancia temporal es $O(\delta)$ y la discrepancia espacial tras proyectar sobre la recta del segundo par es $\chi\le C\delta(1+b/h')\le C'\delta^{2/3}$.
3. En la malla más fina de paso $\delta^2$, para pares con tiempos idénticos y distancia espacial positiva $\le4\delta$ en norma máxima, vale $|J(p)-J(p')|\le M\delta^{1/2}N^{1/2}$. Basta el mismo lema haciendo tender a infinito el parámetro de cola temporal, pues la distancia temporal es cero.

En efecto hay a lo sumo $C(b/\delta^2)^8$ ensayos en cada $(j,n)$. Los fallos individuales al nivel $m$ son $\le C\exp(-cm^{3/2}N)$ para $m\ge1$. La suma para $m$ grande da la cola afirmada. Para $p\in[-b,b]^4$ y $b\delta^{1/3}\le h/8$, redondeamos cada coordenada al punto de malla más cercano y repetimos en pasos $\delta/2,\delta/4,\ldots$. Las duraciones redondeadas son al menos $h/2$. Los redondeos consecutivos coinciden o forman un par del punto 2 en el nivel más fino. Por continuidad y suma geométrica el error desde el primer redondeo es $\le C M\delta^{1/3}N^{2/3}$.

Para (5) elegimos $b\in[r,2r)$, $r=2+\|p\|_2$, y $\delta$ la mayor potencia diádica $\le(h/(8b))^3$. Por el punto 1 y el error de redondeo resulta $|J(p)|\le C M h^{1/3}N^{2/3}$. Como $h\le\sqrt2\,r$, las cantidades $\log r,\log(2r/h)$ están separadas de cero y $N\le C(\log r+\log(2r/h))$. Esto implica (5).

Para (8) tomamos $4R\le b<8R$ y variamos primero los tiempos y luego el espacio. Para una distancia temporal positiva $\rho\le C\Delta$ tomamos $\delta\in[\rho,2\rho)$ y usamos el punto 2 entre redondeos, más los errores hasta las puntas reales. Se obtiene $CM\rho^{1/3}\log^{2/3}(1/\rho)$. Para distancia espacial positiva $\xi\le C\Delta$ tomamos $\delta\in[\xi,2\xi)$ y redondeamos las cuatro coordenadas a paso $\delta^2$, conservando la coincidencia de tiempos. Si los redondeos coinciden, su diferencia es cero. En otro caso el punto 3 da $CM\xi^{1/2}\log^{1/2}(16R/\xi)$ y el error de redondeo es $O(M\xi^{2/3}\log^{2/3}(16R/\xi))$, absorbible. En ambos casos $b\delta^{1/3}\le h/8$ para $R$ grande. Al retirar la parábola sus derivadas cuestan $O(R^4\rho+R^2\xi)$. Con $M\le R$ el total es $O(R^{-17/3}\log^{2/3}R+R^{-9}\sqrt{\log R}+R^{-16})=o(R^{-5})$. Esto verifica la simultaneidad de (8) con excepción de potencia arbitraria.

## 5. Redondeos, elecciones adaptativas y momentos

Para $z\in\mathcal D_R$ la separación en filas de [58, (1)](58_campo_de_visitas.md) es $\ge K/R-1$. En [59, (1)](59_transferencia_osbd.md) se pasa a la banda $(i-1,j]$. Con $\{a\}=a-\lfloor a\rfloor$ se tiene
$$
 x'=(\tau/w_K)x+\frac{1+\{Ks\}}{2K^{2/3}},\quad
 y'=(\tau/w_K)y+\frac{\{Kt\}}{2K^{2/3}},\quad
 M_0=j-i+1=K(t-s)+1+\{Ks\}-\{Kt\}.
$$
Las fórmulas incluyen tiempos negativos. Los dos pares están en el dominio de (9) y los movimientos de puntas son $o(\Delta)$, también con los factores de $\beta$ por concavidad. Para los dos redondeos de [59, §2] basta $B_0\ge1$. El centro de visitas menos $\chi$ es $c_\ell(M_0-K(t-s))$, positivo y de tamaño $O(\sqrt\ell)$ por [57, (2)]. En unidades finales se pagan $O(K^{-1/3})$ y $O(R^3\ell^{-1/2})$ por centro y divisor, ambos $o(R^{-4})$.

Escribiendo $a=B_0\log(2+\ell)$, se aplica [61, (1)](61_bordes_logaritmicos.md) con exterior $[u-a,v+a]$, interior $(u+a,v-a)$ y ancho $2B_0$. Ambas duraciones son comparables con $M_0\ell$. Los valores crudos de todas las elecciones y las visitas nominales cerradas quedan entre visitas completas interiores y plano exterior, con diferencia $\le C_A\log(2+\ell)$. Dividida por $s_K$ es $o(R^{-4})$. La viabilidad interior fuerza positividad para todos los perfiles. Para el supremo exacto de los errores de OSBD se puede usar semilla en el interior abierto y plano en el exterior cerrado por monotonía. Son evaluaciones conjuntamente medibles, y la proyección en las puntas da medibilidad en la compleción como en [58, §5]. El evento cubre también elecciones según los relojes, sin condicionar en la caja elegida.

Para (10) basta la cota marginal de momentos de [60, §3]. Su argumento para visitas usa [58, (3)] y $O(\delta_l^{-4})$ pruebas por nivel de enlaces, con norma de orden $k$ del máximo $\le C_k\delta_l^{1/3-4/k}$, sumable para $k>12$. Prescinde de la identificación de operadores de [58, §3]. Se puede aplicar directamente esta cota de visitas con piso cero en un compacto fijo ampliado que contenga las puntas $(x',(i-1)/K;y',j/K)$. En el acierto de [61] vale la comparación anterior. En el complemento los valores crudos con piso quedan entre cero y la cuenta de toda la ventana, de momentos polinómicos en $\ell$, y el centro tiene la misma propiedad. Por Hölder y elección de la potencia de excepción en [61], el complemento cuesta $O_A(\ell^{-A})$ en cualquier norma de orden fijo. Así se obtiene la cota de orden $2p$ uniforme para los perfiles perturbados en el acoplamiento nuevo. Para el paisaje basta (5). En el evento bueno de (1) el piso es inactivo y en su complemento Hölder cuesta $C(R^{-100})^{1/(2p)}$, exactamente el segundo término de (10).

Finalmente, para paso $\le R^{-20}\le2\Delta$ los vértices que contribuyen en un compacto fijo están en $\mathcal D_R$ para $K$ grande. La interpolación convexa conserva el error de los vértices y (8) controla el del paisaje. Para paso tendiente a cero sin tasa basta continuidad en el compacto ampliado. La desintegración a lo largo de una sucesión conserva las probabilidades marginales con un paisaje común. Por sí sola (1) no da convergencia casi segura si los fallos no son sumables, ni (10) momentos de la semilla sin piso. Para $K=T^{a+o(1)}$, $0<a<1$ fijo, se puede tomar $\nu>a/(1-a)$ con $\nu\ge1$ y se obtienen las potencias de $T$ anunciadas.
