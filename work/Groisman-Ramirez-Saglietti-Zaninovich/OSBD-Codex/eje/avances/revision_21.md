# Revisión adversarial de las dos sumas con duración canónica

**13 de diciembre de 2026.** Versión de [21](21_sumas_con_duracion.md) de SHA256 857b17578673f55760ae4092c6db3d910feb66d21943e1b7ac2284dbc02d3986. Las fórmulas sin prefijo son las de esa versión.

**Dictamen favorable a (1)–(8) bajo los insumos declarados.** Tomo como entradas [18, (1)](18_conteo_con_duracion.md), versión 7c1fcb182bb0, y [20, (2), (7), (8)](20_pisos_y_costos.md), versión 016fb3c3576a, con sus leyes de caja determinista. En §§5–6 reviso expresamente los pasos de sus pruebas que se reutilizan en una altura mayor o por fila. No hace falta una versión de [18, (1)] con error $\sqrt q$ a altura $\ell^{120}$ ni deducir una cota por fila dividiendo una cota agregada. Doy dos alternativas en esos apartados para la media auxiliar, por si se desea evitar las extensiones de prueba. En particular, para (3) basta **el enunciado agregado** de [20, (8)] junto con [12, (2)].

**Segunda lectura.** Revisé también la versión d0b31862d180 de [21] con [20] ebd67293dde3. Ahora [21, §5] atribuye explícitamente la cota individual a la **prueba** de [20, (8)]. La versión revisada de [20, §3] incluye [20, (6)] para $M\ge\ell$ y explica la cota de inserción de potencia logarítmica fija, de acuerdo con [revisión de 20, §5](revision_20.md). La precisión sobre la contribución del fallo de pisos tras la selección es compatible con los precios por fila de §6 de este dictamen. Mantengo la conclusión y las dos variantes de la media auxiliar.

## 1. El evento de inducción y los dos centros

Las filas de la ventana son Poisson independientes de tasa uno. Las pendientes temporales son duración por fila y, divididas por $\ell$, pertenecen a compactos positivos que pueden ampliarse por constantes fijas. Se permiten los dos lados en los cortes. Mantengo $B(u)=1+\sqrt{u/\ell}$ y $s_u=\sqrt\ell\,u^{1/3}$. $K$ designa polilogaritmos. Los centros $\kappa_D$ y $\varphi_r$ se calculan en la **pendiente global** de la madre, con $D=\sqrt\lambda$. Los relojes y la canónica determinan $\widehat c_i^{\,r}$, las omisiones y las duraciones, sin usar esa pendiente como parámetro de la regla de lectura. Se conserva el mismo $K_*$ de [20, §3] en todas las cajas.

La hipótesis inductiva $\mathcal H(u_0)$ pide, en cada ventana polinómica de grado fijado y con fallo de potencia arbitraria, (1) con exponente fijo $\eta$ para todos los intervalos de tamaño $\le u_0$ en **cualquier madre** de la ventana. Para $A$ se incluyen extremos físicos. Para $Z$ hay que tener las $r$ filas de lectura por lado. La restricción sobre $u_0$ no se aplica a la altura de la madre. La media [18, (1)] y el test [20, (8)] se usarán únicamente en cajas deterministas con $u\le M\le2u\le2\ell^6$ y con márgenes proporcionales. El uso posterior de [20, (8)] en la auxiliar está dentro de su propio tope $2\ell^{120}$. Las medias armónicas de $\varphi_r$ quedan fijadas con la precisión y horizonte de [20, §3]. No se las recalcula en madres de grado superior.

Por [08, (2)](08_geometria_minima.md) aplicado a la canónica de la madre, en toda altura $u$ de potencia se tiene $|V_J-\lambda u|\le K\ell u^{2/3}$. Para $u$ menor que el mínimo polilogarítmico de esa estimación se amplía $J$ al mínimo dentro de la madre, o a la madre entera si es más corta. Por monotonía de los cruces resulta $V_J\le K\ell$. En la base hasta $\ell^{1+3d_0}$ se tiene $B(u)\le 2\ell^{3d_0/2}$. De [08, (5)], $|p'|\lesssim\ell^{-2}$ y $|\varphi_r|\le C/\ell$ por [20, (7)] resulta
$$
 |A|+|Z|\le C K\ell^{\eta/4}(1+q_u)
       \le C'K\ell^{\eta/4+3d_0/2}B(u)
$$
donde se incluye sólo $A$ si la lectura de $Z$ no está disponible. Esto prueba la base con holgura.

Para comparar en una tira de altura $u$ de potencia, sea $x=V_J/u$ y $\Delta=|\lambda'-\lambda|/\ell\le K u^{-1/3}$. Si $|x-\lambda|/\ell\le K u^{-1/3}$, tanto $x$ como ambas pendientes permanecen en el compacto ampliado. Las tangentes de $p$ se comparan en el **mismo** $x$. Como $|p''|\lesssim\ell^{-3}$,
$$
 |A(J;\lambda')-A(J;\lambda)|
 \le C u\ell^{-3}\big((x-\lambda)^2+(x-\lambda')^2\big)
 \le K q_u u^{-2/3}.
$$
Para $Z$ el cambio está acotado por
$$
 N_J|\kappa_D-\kappa_{\sqrt{\lambda'}}|
      +u|\varphi_r(\lambda')-\varphi_r(\lambda)|.
$$
Se usa [20, (2)] con error de potencia al menos 100, [20, (7)] y la cota de [08, (5)] sobre $N_J$. Los residuos se absorben porque $u\le\ell^6$. Esto da (4), ya que
$$
 \frac{q_u u^{-2/3}}{\sqrt{q_u}}=\ell^{-1/2}u^{-1/6},
 \qquad
 \frac{q_u/s_u}{\sqrt{q_u}}=\frac{u^{1/6}}{\ell}\le1 .
$$
No se han comparado restricciones de dos geodésicas que hayan elegido diferentes tiempos.

## 2. Taylor en la altura ya controlada

En la caja de §3 de [21], $u\ge\ell^{1+d_0}$, $u\le u_0$ y $u\ge M/2$. Los dos márgenes de $J$ son $\ge c_0 M\gg r$. Así [18, (1)] vale con $q=M/\lambda\asymp q_u$, en las alturas y márgenes pedidos. Para el sumando $X_i$ de $Z$, por [08, §5] a una fila interior y el tope de [20],
$$
 |X_i|\le K{\bf1}_{O_i}+C/\ell,\qquad
 \sum_{i\in J}\mathbb E(|X_i|+X_i^2)\le K q_u .
$$
El test del primer orden debe quedar dentro de cada esperanza. La desigualdad que se usa con $a=\ell^{2\eta/3}B(u)$ y $\Phi(x)=\sqrt{a^2+x^2}$ es
$$
 \mathbb E|P_u|\le a+\sum_{k\ {\rm diádico},\,k<u}
          \sum_i|\mathbb E[X_iT_{i,k}]|+K q_u/a .
$$
En efecto $\Phi'(0)=0$, el último $k$ satisface $2k\ge u$ y el telescopado da $\Phi'(P_{i-1})$. El incremento $P_{i-k}-P_{i-2k}$ es una tira de a lo sumo $k$ filas de la misma caja. Incluso si el extremo izquierdo se trunca al inicio de $J$, se conserva la lectura. En $\mathcal H(u_0)$ se sigue $|T_{i,k}|\le D_k=C\ell^\eta B(k)/a$. Siempre se reemplaza por su recorte determinista a $[-D_k,D_k]$, con error agregado en esperanza a lo sumo $K u(1+\log u)\Pr(\mathcal H(u_0)^c)$ por $|T_{i,k}|\le2$. No se agrega el indicador de $\mathcal H(u_0)$ al test.

Si la primera fila de $J$ es $p_0+1$, el último reloj o marca de la canónica que interviene en $T_{i,k}$, con $i$ numerado desde uno dentro de $J$, está a lo sumo en $p_0+i-k+r$. Para $i-k\le0$ el test es cero. Con $k\ge\ell^{1+2\delta}$ y $0<c_1<\min(c_0/20,1/4)$ se tiene para $\ell$ grande
$$
 r\ell^{\delta/2}\le m=\lfloor c_1 k\rfloor\le
           \min\{c_0 M/10,\ k-r-1\}.
$$
Así la lectura termina en o antes de $p_0+i-1-m$. Dividir el recorte por $D_k$ da un test admisible de [20, (8)], con **el mismo** $m$ en toda la suma de filas para cada $k$. El costo tras multiplicar de vuelta por $D_k$ es
$$
 C_\alpha\ell^{\eta+\alpha}(q_u/a) B(k)/s_k.
$$
Para $k<\ell^{1+2\delta}$ el primer momento de $|X_i|$ da $C K\ell^{\eta+\delta}q_u/a$. Se tiene $B(k)/s_k=1/s_k+k^{1/6}/\ell\le2$ en el rango. Con $q_u/a\le\ell^{-2\eta/3}B(u)$, la cota de Taylor es
$$
 C K\big(\ell^{2\eta/3}+\ell^{\eta/3+\max(\alpha,\delta)}
                            +\ell^{-2\eta/3}\big)B(u),
$$
que da (5) tomando $\alpha<d_0$.

**Uniformidad en $\delta$.** La cuenta escrita vale para cada $\delta>0$ fijo suficientemente pequeño según $\epsilon$. Si se requieren constantes y umbral uniformes incluso para $0<\delta<d_0/10$, se puede usar el corte de retardos $\ell^{1+d_0/2}$. Por debajo $B(k)\le 2\ell^{d_0/4}$. Por encima $m/r\gtrsim\ell^{2d_0/5}$, de modo que se puede fijar $\gamma=d_0/5$ en [20, (8)]. La potencia en Taylor conserva la holgura y basta una unión sobre $O(\log\ell)$ valores diádicos de $r$ con parámetros comunes.

## 3. Recortes y extremos móviles

En (6) se transfiere $|A(J;\lambda_0)|+|Z(J;\lambda_0)|$ con la **misma** $\lambda_0$ en cada recorte. En el cálculo local de $A$ se buscan los dos primeros instantes de marcas recogidas en filas posteriores a las respectivas fronteras y se usan sus lados izquierdos. Si se salta más de una fila, varios cruces pueden coincidir en ese mismo límite. Para un corte interior se podría posponer hasta allí cualquier cruce previo sin perder peso. La prioridad de últimos cruces lo fija. En el fallo de lectura se adopta cero para $A$ en esta transferencia. La excepción se paga por una potencia de la ventana, pues $0\le N_J\le u$, la duración está en ella y $Z$ usa un tope por fila. Por [08, (2)] con déficit cero, $r$ filas consecutivas sin marcas recogidas permitirían realizar una subfranja de potencia con duración nula. Esto descarta simultáneamente los fallos de lectura interior. El $A$ auténtico en un borde físico sigue usando la hora prescrita.

Los anclajes de $\widehat c_i^{\,r}$, las marcas intermedias que puede consultar y la omisión están en el soporte ampliado por $r$ filas. Cuando dos canónicas coinciden en ese soporte el valor local de ambos términos se conserva, incluso con la regla para marcas ausentes. Los supremos de las celdas se reducen a palabras finitas y sus dos lados. En particular los tiempos de $V_J$ en la regla local son marcas de la palabra o se activa el convenio de fallo.

Para [02, §2, (TRm)](02_induccion_cajas.md) con [07, (B3)](07_tres_brazos.md) se puede quitar hasta $\lceil\Lambda\rceil$ franjas de $\lfloor c_0 M/(8\lceil\Lambda\rceil)\rfloor$ filas en los bordes. Se conservan márgenes proporcionales alrededor de la lectura y $u\le M'\le M\le 2u$ para cada recorte. La altura de cada franja quitada crece como potencia. La duración y cobertura de [13, §2](13_sumas_canonicas.md) dan pendiente $\lambda'$ de cada vértice determinista con $|\lambda'-\lambda_0|/\ell\le K M^{-1/3}$. Por §1 y [08, (2)] el costo de pasar en la misma geodésica de $\lambda'$ a $\lambda_0$ es $C_\alpha K\ell^{2\alpha}B(u)$, más el precio del fallo. [18, (1)] y (5) dan la media en $\lambda'$. El gasto polilogarítmico de transferencia cabe entre las potencias $3\eta/4$ y $4\eta/5$. En la rama sin encuentro se usan el test ampliado de tres brazos y el supremo del resto sobre filas disjuntas después de retirar la regularidad interior. Nunca se evalúa la media de vértices condicionando en el par elegido. Queda (6).

## 4. Paso inductivo, bordes y regla afín

Sea $u_0\ge\lfloor\ell^{1+3d_0}\rfloor$ y $u_0<u\le\min(\ell^{d_0}u_0,\ell^6)$. Con $b_0=\lceil 2\ell^{d_0}\rceil$, el menor grupo tiene al menos $c\ell^{1+2d_0}$ filas y el mayor a lo sumo $\lceil u_0/2\rceil$. Por tanto se cumple el mínimo $\ell^{1+d_0}$ y todos los $u_i$ ya están controlados. Además
$$
 B(u_i)\le C b_0^{-1/2} B(u)
$$
porque $q_{u_i}$ crece como potencia. Para la aditividad se usa una única madre y un único parámetro $\lambda$. Las duraciones de dos grupos contiguos se suman exactamente porque comparten el corte, incluso su lado. Los extremos de la tira usan los cortes auténticos. Las dos piezas extremas cuestan $o(\ell^\eta B(u))$ por $\mathcal H(u_0)$ en la madre. Cuando $J$ no tiene margen $r$ se prueba sólo $A$ y los extremos sólo precisan la cota anterior para $A$.

Cada grupo interior se amplía en $\lfloor u_i/4\rfloor$ filas de cada lado, disponibles en los vecinos. La altura $M_i$ satisface $u_i\ge M_i/2$, los márgenes se pueden tomar $\ge M_i/8$ y el soporte de lectura cabe allí. La restricción de la madre entre sus cortes es la canónica de esa ampliación por herencia. La distancia en filas entre la entrada de la tira y la entrada de la ampliación es al menos $u_1-\lfloor u_2/4\rfloor$, de orden al menos potencia. Por eso [08, (2)] localiza esta segunda entrada en radio $K w_u$ alrededor de la recta predicha desde la primera. Para la duración de la ampliación se usa $K w_{M_i}$. La primera posición se cubre por $K(w_u/w_{M_i})\le K' b_0^{2/3}$ celdas y por cada una son suficientes $K$ celdas de salida. Se usan los verdaderos números de filas redondeados de cada grupo.

Se fijan un origen temporal entero y una pendiente de malla de paso $\ell^{-P-3}$ para un grado $P$ suficientemente grande que cubra la ventana. La perturbación de las rectas es acotada por una constante. Para el costo de redondear en todos los puntajes, la derivada de $p(\lambda)u_i+p'(\lambda)(V_i-\lambda u_i)$ es $p''(\lambda)(V_i-\lambda u_i)$. El cambio total en $A$ es $\le K u\ell^{-P-5}$. Para $Z$ se usa $N_J\le u$, [20, (2), (7)] y $\Delta\le\ell^{-P-4}$. El cambio agregado es
$$
 O_\alpha\big(K\ell^\alpha u(\ell^{-P-9/2}+\ell^{-100})\big)=o(1).
$$
En ambas cuentas se pueden sumar módulos por grupo. Así se dominan también los errores individuales antes del recorte.

Para cada dato de malla **fijo** el máximo de los supremos de (6) en las celdas de la ampliación se trunca a $C_1\ell^\eta B(u_i)$. Antes de truncar, el máximo cubre los extremos verdaderos en el evento de duración. El tope los cubre por la hipótesis anterior en la madre y el pequeño error de redondeo. Incluso si sólo se está probando $A$, los grupos interiores tienen la lectura de $Z$ y se dispone de las dos cotas. Se quita el indicador de todos los eventos comunes antes de concentrar. En cada clase módulo tres las ampliaciones son disjuntas en filas, y las variables resultantes son independientes. Con $T=\ell^\eta B(u)$ la suma de sus medias es
$$
 \le C K b_0^{5/3}\ell^{4\eta/5} B(u)=o(T)
$$
por $5d_0/3<\eta/5$. El tope común es $R_0=C b_0^{-1/2}T$. Para cada clase el argumento de [13, §3] por convexidad de la exponencial da costo $\exp(-c b_0^{1/2})$ para superar $T/6$. La unión sobre posiciones, longitudes, origen entero y pendiente redondeada es polinómica. Se añaden las excepciones comunes, ajustables porque hay sólo $O(1/d_0)$ pasos de inducción con ampliaciones fijas de compactos. Se obtiene (1) en las madres de cualquier grado fijo. Para esta simultaneidad no se utilizó [20, (8)] en una madre aleatoria de altura enorme.

Sumando $Z+\kappa_D A$ resulta el centro $u a_r(\lambda)$ y el coeficiente de duración $\kappa_D p'(\lambda)$. Por [20, (2)], cambiarlo a $d(\lambda)=\kappa p'(\lambda)$ cuesta $Kq_u/s_u$ en tamaños de potencia o superiores al mínimo polilogarítmico de duración y a lo sumo $K$ en los menores. Esto da (2). Para (8) se escribe $a_r=\kappa p+(\kappa_D-\kappa)p+\varphi_r$. La primera parte paga el resto de segundo orden de $p$, y las restantes, después de multiplicar por $\ell$, cuestan $C_\alpha K\ell^\alpha(\ell^{-1/2}\Delta+\ell^{-100})$ por (2) y (7) de [20]. Se reduce el exponente de entrada para absorber $K$. El coeficiente $d$ es negativo y no se afirma que sea la derivada exacta de $a_r$.

## 5. Identificación de la media de omisión a altura $\lceil\ell^{120}\rceil$

En esta sección $M=M_0$, $q=M/\lambda$ y $J$ es la mitad central determinista redondeada hacia arriba. La altura excede el enunciado de [18, (1)]. Revisé la detención propuesta con $n_*$ el mayor $2^j n_0\le M^{1/3}$. Aquí $n_*\asymp M^{1/3}$ y todos los niveles $h-1,\ldots,h+2n+3$ permanecen interiores. El grado de ventana cubre tiempos de orden $\ell^{121}$. Las pérdidas de potencia arbitraria en las comparaciones a corte fijo se eligen antes de integrar los volúmenes polinómicos.

* En [18, §3], los errores de pendientes en unidades $Da_n$ están acotados por $C(\sqrt n M^{-1/4}+n^{3/2}/M+K\sqrt n M^{-1/3})=o(1)$ para $n\le n_*$. Esto conserva la herencia y los umbrales. En los tamaños grandes **no** vale $np=O(1)$. La serie completa de [18, (5)] es necesaria. Sin las paredes y manteniendo el orden, la probabilidad de los $j$ ceros se calcula con $H_{n-j}/H_n$ y las dos composiciones a totales fijos. Para $n\ge n_0^3$ el error relativo es $O(K/n)$ respecto de $v^j$, uniformemente en $j\le n_0$. La suma absoluta ponderada por $v^j$ cuesta $O(p^2)$ y la suma con signos es $(v-p)^2/(1-v)^2$. Por tanto $|S_n|\le Kp^2/n$ sin restricción $n\le\ell$. Para $n<n_0^3$ el cálculo inicial sí admite $np=O(1)$. Retirar las paredes y la excepción de la fibra restringida cuesta una potencia arbitraria, pues el orden pierde a lo sumo un factor $n$.
* En [18, §4] el corredor de pivotes requiere la pendiente de tamaño $n_0$ para el salto al índice $-1$. La tolerancia posterior $H_1=K D\sqrt n$ tiene razón $H_1/s_M\lesssim K M^{-1/6}$ y la malla de paso $n\lambda$ está dentro de la escala del módulo. Las pendientes de las dos caras cancelan. La unión por fila cuesta $K n^{7/2}M^{-5/3}$, con el tope de volumen obtenido antes por los momentos de la lista. Son exactamente los requisitos de la prueba de [18, (6)] detallados en [revisión de 18, §§3–4](revision_18.md). No se necesita la extensión propuesta en el §6 de aquel dictamen.
* Las cuentas de energía de [18, §§2 y 5] utilizan la cota por fila de [08, §5] a márgenes proporcionales y la proyección restringida. La martingala y el gasto inicial tienen costo cuadrático $Kq$, y cada paso posterior $K q/\ell$. El mal tubo inicial cuesta en primera media $C_\alpha\ell^\alpha K q\ell^2 M^{-5/3}$. Los cambios de indicador se suman por $n^{5/2}$ hasta $n_*$ y cuestan $C_\alpha\ell^\alpha K q M^{-5/6}$. Finalmente queda $Kq/n_*$. Para volver a $N_J-p|J|$ se agrega $K\sqrt q$ y el término lineal acotado por $K q M^{-1/3}$ por [08, (2)]. Al dividir por $|J|\asymp M$, los órdenes son, salvo polilogaritmos,
$$
 \ell^{-60.5},\quad
 \ell^{\alpha-199},\quad
 \ell^{\alpha-101},\quad
 \ell^{-41}.
$$
Con $\alpha<1$ se obtiene el error $\le\ell^{-37}$ para la media de la mitad central.

**Verificación alternativa con una sola escala.** Para la media con signo se puede omitir todo gasto de energía en esta auxiliar. Por Mecke y el pivote de [05, §2, (4)](05_conteo_interior.md), con test constante uno,
$$
 \mathbb E Y_J=\int_0^{M\lambda}\!\int W\,d\nu_z\,dz .
$$
En efecto una inserción de desplazamiento $j$ y predecesor $h$ contribuye justo en el pivote con $W_j=1$. No hay precio de trasladar un test constante. Se desintegra **una sola vez**, en $n=n_*$. En $G_n$ el integrando promediado es $S_n$ porque $G_n$ es exterior. Se usa $|S_n|\le Kp^2/n$ y masa integrada $\lesssim M\lambda$. En $G_n^c$ basta $|W|\le K$ y [18, (6)] en el rango verificado arriba. Por tanto
$$
 |\mathbb E Y_J|\le K q/n+C_\alpha K\ell^\alpha q\ell^2 n^{7/2} M^{-5/3}
       \lesssim K q M^{-1/3}+C_\alpha K\ell^\alpha q\ell^2 M^{-1/2}.
$$
La última contribución dividida por $|J|$ es $O_\alpha(K\ell^{\alpha-59})$. Basta [05, §1, (1)] por la cuenta de desplazamientos y duración, válida a esta altura por [08], para pasar a $N_J-p|J|$ con costo $K(1+q M^{-1/3})$. Esta variante sólo da el sesgo necesario en la auxiliar.

**De la media de $J$ a cada fila.** En [12, (2)](12_reinsercion.md) usar la regla de omisión en un mismo índice central redondeado de la banda de $9r_0$ filas, $r_0=\lceil\ell\rceil$. [08, (6)] da (G) con $g=\ell^{-1}$. Se fija como margen la menor entre una constante interior de $J$ y la de la fila en cuestión. Tomar $m=\lfloor c_1 M\rfloor$ con $c_1$ pequeño deja $m\le f/2$ para el prefijo de cada banda y $m\ge r_0\ell$. La duración nula de la banda cuesta sólo una excepción por [08, (2)]. Con un mismo horizonte y test uno, todas las probabilidades están a distancia $O_\alpha(\ell^{\alpha-1}(r_0/M)^{1/3})$ del mismo número $z_{r_0}(\lambda)$. Ese precio es $O_\alpha(\ell^{\alpha-122/3})$. Aplicar el triángulo a la media central y a cada fila da (7), sin intercambiabilidad de filas bajo la selección canónica.

## 6. Costo medio en una fila de la auxiliar

**Alcance de la derivación por fila.** La desigualdad impresa en [20, (8)] es una suma de módulos de esperanzas, acotada en unidades de $q_M$. Elegir un singleton sólo proporciona esa misma cota y no autoriza dividir por $M$. En cambio, tomando como entradas los pasos de la prueba de [20], la lectura por fila de [21, §5] es válida.

Para $p_i=\Pr(O_i)$, [08, §5] da $p_i\le K/\ell$ en cada fila con márgenes fijos. Con $m=\lfloor c_1 M\rfloor$, $c_1$ menor que el margen dividido por 20, $s_m\asymp s_M$. En [20, §2] los errores previos a sumar filas tienen los siguientes precios.

1. Si falla todo radio, en el mínimo se paga $K\ell^\rho p_i/s_m$ por [04, (R2)](04_costos_y_omision.md) o $C_\alpha K\ell^{\alpha+\rho}/(\ell s_M)$ por [20, (4)]. En el máximo elegido el error es $Kp_i/\sqrt{H_{\max}}=K\ell^\rho p_i/s_m$ más la excepción.
2. Para un radio inferior $H$ seguido de $W$, el fallo del test de prefijo al tamaño $W$ usa [04, (R2)–(R3)] con precio $K(1+\sqrt{W/H})p_i/s_m$. El fallo de pisos a ese tamaño usa [20, (4)–(5)] con precio $C_\alpha K\ell^\alpha(1+\sqrt{W/H})/(\ell s_M)$. En los retornos con umbral $u$ se divide la cota con factor $u+1$ por el nivel comparable de $1+j$ antes de sumar los niveles diádicos. Los radios tienen $\sqrt{W/H}\le\ell^{2\rho}$. Aquí se usan las cotas conjuntas del retorno, sin producto de probabilidades marginales.
3. Los bloques de [04, (R2)–(R3)] caben a distancia de orden $m$ dentro de los márgenes fijos. Sus presupuestos son a lo sumo $K s_m\ell^{-\rho}$. Los tiempos de [03, (8)](03_puente_todas_las_escalas.md) están entre potencias fijas, incluso para esta altura. La regularidad [04, (T)] da la cota adicional del estado para retirar y reponer los pisos. Las excepciones se pagan por fila, usando momentos polinómicos y potencias suficientemente grandes. Todo esto deja $C_\alpha\ell^\alpha/(\ell s_m)$ para el costo global contra test uno, ajustando las pérdidas internas.

Al pasar al costo local, $h'$ de [20, §3] está entre $m/200$ y $m/100$, porque $m\gg r$ y $h_*\gg M$. [20, (6)] cuesta $K/(\ell s_{h'})$ en la fila. La cola de medias se suma por $h^{-1/3}$ y deja $C_\alpha\ell^\alpha/(\ell s_m)$. Cada diferencia centrada de radio $h\le m\ell^{-\gamma'}$ usa [12, (2)] con precio $C_\alpha\ell^\alpha g_h s_h/s_m=C_\alpha\ell^\alpha/(\ell s_m)$ en esa fila, con $g_h=1/(\ell s_h)$. Las demás cuestan $C_\alpha\ell^{\alpha+\gamma'/3}/(\ell s_m)$ por módulos. Reducir $\alpha,\gamma'$ y sumar da la cota individual invocada, siempre que se admitan los pasos de [20, §§1–3]. Esto verifica la dependencia de la prueba por fila, sin efectuar una nueva auditoría de la construcción de [20].

**Prueba de (3) con el enunciado agregado de [20, (8)].** Se evita incluso esa dependencia adicional. Primero, para la misma mitad central $J$, [20, (8)] con todos los tests uno y $m=\lfloor c_1 M\rfloor$ da
$$
 \left|\frac1{|J|}\sum_{j\in J}\mathbb E\widehat c_j^{\,r}
      -\kappa_D\frac{\mathbb E N_J}{|J|}-\varphi_r(\lambda)\right|
 \le C_\alpha\ell^\alpha/(\ell s_m).
$$
Se ha dividido por $|J|\asymp M$ sólo para la media. Se usan $r\ell\le m$, $M\le 2\ell^{120}$ y márgenes fijos. Por §5 y $\kappa_D=O(1)$, la media de $\widehat c_j^{\,r}$ está a distancia $O(\ell^{-37})$ de $a_r(\lambda)$.

Ahora se usa [12, (2)] para **el propio costo local** $\widehat c_i^{\,r}$ en la fila central de $9r$ filas, sin restar ningún parámetro dependiente de $\lambda$. La regla de [20, §3] tiene lectura en $[i-r,i+r]$, es hereditaria al restringir la canónica y está acotada por el polilogaritmo fijo $K_*$. Basta (G) con $g=1$, ya que $K_*\le C_\epsilon\ell^\epsilon$ para toda $\epsilon>0$. Los márgenes y la duración son como en el paso final de §5, y se usa un único horizonte suficientemente grande para la auxiliar. Cada media de costo en las filas de $J$ y en la fila interior elegida dista de un mismo número en
$$
 C\ell(r/M)^{1/3}+O_A(\ell^{-A})=O(\ell^{-115/3}),
$$
permitiendo pérdida uno y usando $r\le\ell^2$. Este número es la media de referencia de la regla entera, sin identificarlo con $a_r$ ni con las medias de las diferencias de radio. Por el triángulo con la media de $J$ se concluye (3) con holgura.

**Límite del dictamen.** Los resultados revisados son para las dos sumas canónicas, el coeficiente de duración y el centro parcial. La ampliación a visitas completas con una función afín, los perfiles de OSBD y la convergencia del campo en otro rango requieren pruebas adicionales. Las variantes de una escala en §5 y de la media agregada en §6 quedan identificadas para segunda lectura si se incorporan.

