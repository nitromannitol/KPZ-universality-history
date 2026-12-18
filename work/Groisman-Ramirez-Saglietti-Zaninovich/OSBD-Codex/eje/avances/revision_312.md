# Revisión independiente de [312] · Reunión y premios locales

**15 de diciembre de 2026 UTC. Dictamen favorable, tomando [311] como insumo.** Verifiqué [312](312_reunion_y_premios_con_precision_prescrita.md), SHA-256 dc5c2156690227fc41b644027f49a2116667afd5721b1118503c019682d25eac. Se sostienen (1)–(5), la reunión de §1 y el alcance para dos ambientes de §§2–4. No encontré una brecha. Frente a la primera versión 02a3068201fe4e5e, las líneas 5 y 9 precisan correctamente la dependencia de las elecciones en la ley y el carácter determinista del tramo de (1).

El resultado de §1 da un punto común de **todos los óptimos exactos** y un cobro común **por pareja** para los caminos a tolerancia uno. En los dos ambientes la conclusión de §2 es por pareja de activos del mismo centro a nivel al menos $H_i-1$. La cuenta probabilística final requiere que la muestra ordinaria común se genere dada la pareja de exteriores.

## 1. Fuentes y escala del tramo

Tomé como hipótesis [311, §§1–3](311_un_premio_local_y_el_cambio_de_perfil.md), 0f4f187dabbaba6e, incluidas sus uniformidades y las cinco condiciones para caminos de duración completa. Contrasté [286, (1) y §4](286_cotas_simultaneas_de_tramos_con_reloj_variable.md), e6572efdd3fd8256, [287, (1)](287_puentes_simultaneos_entre_ventanas_con_escala_variable.md), a4f395a2b61a147b, [307, §§1–2](307_exceso_de_tramos_y_cola_derecha_uniformes.md), 06e004084e229077, y la ordenación de [308, §2](308_ramas_y_localizacion_uniforme_del_contacto.md), f0e7c89fde017d84. En sólo lectura cotejé [39, líneas 3–118](../../avances/auditoria_kpz/prueba/39_premios.md), 9fd6dc7502382f2a, y [su segunda lectura, §§4–6](../../avances/auditoria_kpz/lecturas/relleno.md), f547c0d274156aeb. Ésta corresponde a la versión anterior 174342d34adb23bb, como indica [312]. Las constantes del eje se obtienen con los insumos locales.

Para $\xi=1/40$ el último paso de [286] suma, a orden $q>\max(100,1/\xi)$ suficientemente grande según el momento pedido,
$$
 \sum_{k\ge0}2^{k(1-q/100)}
          \sum_{j\in\mathbb Z}(1+|j|)^{-q\xi}<\infty,\qquad
 \theta-1/100-2\Theta\xi=117/400>1/4 .
$$
La posterior absorción del término en $D^\xi$ sólo exige subir el orden fijo. En el tramo determinista de duración $aS\ge1$ el parámetro temporal propio está entre uno y dos. Con $\rho=B_{aS}/B\le1$, las coordenadas y la oscilación propias se dividen por $\rho^2$ y el premio se multiplica por $\rho$ al volver a $U$. Por tanto
$$
 U\le C V\rho(1+|x|/\rho^2)^\xi-kD/\rho
    \le C' V a^{\theta(1-2\xi)}(1+|x|)^\xi-k'a^{-\theta}D .
$$
Se usa [307, (1)] y se pueden reunir las dos puntas de referencia en un control tomando el máximo. Es uniformidad de normas para cada porción determinista, sin seleccionar la época de la porción con los relojes.

## 2. Reunión en una losa

Los dos tramos exteriores duran $(1-\sigma)S/2\in[S/3,S/2]$. En sus unidades las ventanas están en radios acotados por constantes según $D_0,r_0$. Se puede trasladar cada marco por filas enteras y absorber un redondeo de una fila. [287, (1)] da simultáneamente los dos pisos y techos de magnitud $C$ en las parejas pedidas, sumando aparte el fallo de acceso porque la norma de esa nota usa el piso. Para la punta interior libre $z$ la oscilación en unidades $R$ es al menos $|z|-D_0$. La punta externa está en una de una cantidad acotada de celdas de la escala del tramo. La cota [307, (2)] desde esa punta o hacia ella da el techo $C-k_0|z|$ uniformemente en $\sigma$ pequeña. Se eligen $k_0>0$ pequeño y $C\ge1$ grande para conservar conjuntamente probabilidad al menos $3/4$.

El ensayo de techo en los caminos que evitan $K_0$ sólo depende del exterior de ese núcleo, considerando ambas posiciones de cada salto. Por (1) basta que el coeficiente positivo sea menor que $\min(1,k_0)$, pues $(1+|x|)^\xi\le 1+|x|$. Esto da probabilidad tendiente a uno para el ensayo exterior, aunque el control $V$ utilizado para probarla pueda depender de todo el tramo. La intersección con los exteriores admitidos por [311, §3] a constante $C+J_0$ tiene probabilidad al menos $1/2$ para $\sigma$ pequeña. Se muestrea luego el núcleo con el piso condicional de [311]. Las dos losas temporales exteriores son independientes de este procedimiento. Así se conserva un piso positivo uniforme para $\sigma$ fija, por ejemplo $3/8$ del piso condicional.

El camino del primer éxito de [311] empalma con todas las parejas de puntas exteriores a costo total a lo sumo $2C$. El que evita el núcleo tiene techo
$$
 C-k_0|x|+1+k_0|x|+C-k_0|y|\le2C+1 ,
$$
y una visita con punta exterior a $K_1$ tiene techo $2C$ por el tercer éxito. Como $\gamma=6/5$ y $J\ge100(C+J_0+1)$, se cumple
$$
 \gamma J-2C\ge J_0,\qquad
 \gamma J-2C-1>2C+1,\qquad \gamma J-4C-1\ge J.
$$
Todo casi óptimo del enunciado tiene ambas puntas breves en $K_1$ y cobra al menos $J$ en esa porción completa. El segundo éxito excluye dos listas de cobros disjuntas.

El costo de ordenar dos caminos por mínimo y máximo es cero en la suma. En una marca se conservan los saltos válidos y la multiplicidad de la fila de cobro en la cara posterior. Los avances y duraciones se suman igual. Al ordenar un óptimo arbitrario con el inferior entre las dos puntas mínimas se mantienen las parejas de extremos y el mínimo también debe ser óptimo para la pareja mínima. Por extremalidad coincide con el inferior. El argumento del superior es idéntico tomando la pareja máxima. Se incluyen los empates con puntas extremas. Como los dos extremos cobran una misma marca en la losa breve, todos los óptimos exactos coinciden en su fila posterior. La marca pertenece al tercio medio por $\sigma<1/3$.

## 3. Elecciones y costos de $E$

El orden de los parámetros es consistente. Se fija el $C_3$ independiente de radios y niveles de [311, (4)] y luego $H_0>20C_3+2$. Con los datos de §2 se fijan $l_*=\varepsilon/(100C_3)$, $m$ con $(m-1)\gamma l_*>H_{\max}$, $d=2m-1$, $\lambda>0$ con $d\lambda\le\varepsilon/100$ y los dos números $e,L'$ de las líneas 80–84. También se fijan las listas candidatas para $20,l_*$ con sus sucesores y techos, incluyendo $1$ para comparar tasas. Siguen $\sigma$, después $b$, después $\delta<\sigma/(2m)$ y por último los umbrales de $M,S$. Los niveles $J$, representantes $v$ y prefijos se eligen para las leyes a las escalas dadas antes de ver las marcas.

Cada $V_*$ y cada exclusión se refieren a caminos que recorren el componente completo. El éxito dentro del núcleo fuerza $V_*\ge\gamma J$. El exceso sobre $C_3\lambda_0$ cuesta a lo sumo $q_{C_3\lambda_0}$. Dos recorridos de premio $\ge J$ en la banda con cobros disjuntos dan certificados disjuntos del evento que define $q_J$, de costo $\le q_J^2$ por [307, §2]. Se impone la exclusión sólo para recorridos contenidos en la banda, de modo que el requisito es local. [311, (4)] deja al menos $p_{\gamma J}/2$ al reducir $\delta$. Dividir el rango conservado en intervalos de longitud $\le\lambda$ permite tomar como fracción
$$
 c_{\lambda,\lambda_0}=\frac{1}{2(1+\lceil C_3\lambda_0/\lambda\rceil)} .
$$
Se puede elegir el primer intervalo con esa masa relativa y cerrar sus extremos. No se exige ausencia de átomos. El primer representante es menor que $H_0$ y satisface $v-J\ge J/5\ge4$. Los siguientes están entre $\gamma l_*$ y $\varepsilon/100$. La suma alcanza el objetivo y su primer exceso es a lo sumo $\varepsilon/100$.

Para los conectores, $a=(\sigma-m\delta)/(m-1)\in[\sigma/(2m),\sigma]$ y
$$
 bR/R_{aS}\le C b\,a^{-2\Theta}\le C,\qquad
 B_{aS}/B\le C\sigma^\theta .
$$
En cada centro, [287, (1)] asegura acceso y premio $\ge-\lambda$ para todas las parejas entre las ventanas con error pequeño. Se descuentan los escapes a distancia $r_0/2$ con ese piso mediante [311, (2)]. Se puede usar una banda de toque fija de radio que cubra los centros y un precio de pérdida que domine $\lambda$. Estos errores son uniformes al reducir $\sigma$ antes de elegir $b,\delta$, tomando al final $S$ grande por el menor valor de $a$. En cada omitido sólo se piden dos filas deterministas cercanas al centro. Una vez fijado $b$ se reduce $\delta$ y se usa el mismo cálculo con escape $b/2$. Los redondeos quedan dentro de la banda para $S$ grande. Cada requisito conserva al menos $1/2$ de probabilidad.

Los eventos se definen por la existencia de enlaces confinados y las exclusiones locales, sin imponer los ensayos globales usados para estimar sus costos. Los dos centros usan regiones disjuntas y los trozos sólo comparten cortes deterministas sin marcas. La probabilidad de $E$ se minora multiplicando los factores anteriores. A $\delta$ fija, [311, (1),(3)] da una cota inferior positiva para cada $p_{\gamma J}$ de la lista finita, uniforme en $M,S$ grandes. Este piso puede depender de $\sigma$ y de los demás parámetros. La concatenación elegida pierde a lo sumo $d\lambda$, pues se unen exactamente las filas de los ganadores de $V_*$ con los otros tramos.

## 4. Los dos costos al condicionar

Para un componente, sean $I$ sus centros designados, $o$ su número de omitidos, $A_i$ el éxito en cada núcleo original, $p_i=\Pr(A_i)$ y $c_i$ la fracción conservada. Sea $N'$ el componente con los núcleos designados repuestos por copias ordinarias independientes. Para toda función no negativa del componente completado,
$$
 \mathbb E[f(N')\mid E]\le
 \frac{\mathbb E[f(N')\prod_{i\in I}\mathbf1_{A_i}]}
      {2^{-o}\prod_{i\in I}c_i p_i}
 =2^o\prod_{i\in I}c_i^{-1}\,\mathbb E_{\rm ord}f .
$$
Aquí se cancelaron por independencia los otros trozos. Los $A_i$ sólo miran las regiones antiguas reemplazadas y son mutuamente independientes. El costo está acotado independientemente de las tres fracciones pequeñas y de $M,S$. En cada conector basta el factor cuatro. Si se evitan todos los núcleos designados la trayectoria y el premio sobreviven a la reposición. Con (1) basta entonces imponer $k a^{-\theta}\ge L'$ y $CVa^{\theta(1-2\xi)}\le e$, usando $a=\delta$ para los componentes. Se alcanza la probabilidad de error prefijada por trozo con un orden fijo de momento.

Para las visitas con $D\ge b/2$ no cabe reponer el núcleo. Fallar (5) exige $U\ge-L'D$. En [311, (2)] se fija la banda de toque de modo que cubra ambos centros y una constante de pérdida al menos $L'$. Con $l=1$ y duración $\delta S$ el costo ordinario es $o_\delta(1)e^{-H N_1}$ para cualquier $H$ fijo. Aun con dos designados el inverso de la probabilidad de los requisitos de ese componente es $\le C e^{C'N_1}$ por [311, (1),(3)], ya que las razones $N_{\gamma J}/N_1$ están acotadas sobre las listas fijas. Así se elige $H>C'$ antes de reducir $\delta$. Los $d$ trozos se fijaron antes de $\sigma$ y basta repartir entre ellos el costo $\pi$. Esto prueba $\Pr(G^c\mid E)\le\pi$.

## 5. Activos, inactivos y muestra común

Un trozo localizado se queda a distancia a lo sumo $b/10+b/2<b$ del centro. Un ganador de $V_*$ con oscilación $\ge b/2$ contradiría (5), pues sus puntas están en la banda y $e(3+A)^\xi<\gamma l_*$. Por tanto el concatenado ya construido es activo. En un activo sólo puede haber premios localizados de su propio centro. Su suma con los otros términos queda por debajo de $H_i+3\varepsilon/100$. Si el primer componente diera menos de $J$, se perderían al menos cuatro frente al primer representante antes de esos errores, incompatible con el nivel $H_i-1$. Si diera al menos $J$ sin ser localizado, contradiría (5) con $|x|\le A+1$. Luego el primer componente está contenido en su banda de control y la exclusión de dos certificados disjuntos asegura el cobro común. Dos activos de sendos ambientes exitosos con las mismas decisiones y los mismos relojes locales en ese centro se comparan allí en una sola realización.

Para un inactivo sin localizados, la suma de las oscilaciones es al menos $D$. Con alguno localizado el recorrido salió del radio $r_0$ de ese centro. Se tiene $D\ge r_0-b$ y la suma de las oscilaciones no localizadas es al menos $D-mb\ge3D/4$. La suma de premios localizados queda cubierta por $M_0$ incluso si se visitan ambos centros. Tomando cualquiera de las dos puntas globales, en toda punta intermedia se usa $|x'|\le |x|+D$. Las constantes dan $2de\le\varepsilon$ y, en el caso con salida,
$$
 (3L'/4-L-de)D\ge M_0 .
$$
Esto absorbe el término constante y el lineal de la línea 97 y da (3). En el caso sin localizados basta $L'-de\ge L$.

Finalmente, para el exterior $\mathcal O$ de la región determinista que contiene los radios, $\Pr(E\mid\mathcal O)=\Pr(E)$, de donde $\mathbb E[\Pr(G^c\mid E,\mathcal O)]\le\pi$. La excepción de Markov cuesta $\sqrt\pi$ por opción prefijada, con la unión hecha antes de seleccionar. Dados dos exteriores buenos, la misma muestra interior de ley ordinaria **condicionalmente a ambos juntos** conserva el piso de $E$ y, dado ese evento común, los dos fallos cuestan juntos a lo sumo $2\sqrt\pi$. El piso conjunto es útil para $\pi<1/4$. La sola corrección de las dos marginales por separado no permitiría este condicionamiento. Tampoco se deduce la reunión simultánea de todos los óptimos de ambientes distintos por compartir únicamente los núcleos.
