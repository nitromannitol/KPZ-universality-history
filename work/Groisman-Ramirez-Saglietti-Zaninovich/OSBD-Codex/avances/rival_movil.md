# Rivales macroscópicos y proyección en ventanas móviles

**Resultado parcial bajo (CU).** En las escalas de récord del fallo de una potencia se mejora [multilineas.md](multilineas.md) §28 (RivalTres) para distancias proporcionales al período. Se permite que el contacto en el sitio observado ocurra sólo después de la marca de prueba. La mejora viene de hacer viajar un perfil de prueba a la velocidad característica y estimar la proyección de su variación por una suma diádica de diferencias. El argumento no requiere conocer la ley estacionaria explícita.

## 1. Enunciado

Tomamos las escalas de [cruces.md](cruces.md) §2 (Escala) con $2<p\le3$ en el fallo de la potencia $p$ sobre un compacto interior. En particular $H\to\infty$, $H^2=o(t)$ y $t\le H^p$. También se puede tomar la versión ordinaria con presión a potencia $p$ en un compacto ampliado, $H=t^{1/p}$. En ambos casos elegimos un período $P\asymp\sqrt{tH}$ y $r=k/P$, $k$ entero, en el compacto de trabajo. Para los récords exigimos además $|r-\rho|=O(H/P)$ con $\rho$ la pendiente seleccionada. Las constantes serán uniformes fijados esos márgenes y las constantes de comparación de escalas.

Como en [objetivo.md](objetivo.md) §14.1, $h,b$ son el directo y la máscara de alturas enteras y torsiones $-k,k$ con las leyes ordinarias de gradientes estacionarias, independientes entre sí. Sean $\Phi_i$ la marca directa y
$$
S_i=h_i+b_i,\qquad M=\max_j S_j,\qquad
p_i=M(\Phi_i h,b)-M(h,b),\qquad
u_i(h)=\mathbb E_b p_i,\qquad D=\mathbb E_h\sum_i u_i^2 .
$$
Los subíndices recorren el anillo salvo que se indiquen levantamientos. Escribimos $d_P$ para la distancia de grafo. Para $0<\delta<1/2$ y $z\ge0$ ponemos
$$
E_i(z,\delta)=\{\exists j:\ d_P(i,j)\ge\delta P,\ S_j\ge M-z\}.
$$

**Teorema.** Para cualesquiera $z\ge0$, $a>0$ se cumple
$$
\boxed{\displaystyle
\mathbb E_h\sum_i
\left(\mathbb E_b[(p_i\wedge a)\mathbf1_{E_i(z,\delta)}]\right)^2
\le C_\delta\frac{(z+a)^2}{t}.}
\tag{RivalMovil}
$$
Se pueden tomar $C_\delta=C/\delta^2$. En alturas enteras y con $a=1$ el peso es la indicadora de ganancia positiva. Esta indicadora vale uno en todo ganador antes de la marca. Si $D\ge cH^2/t$, al condicionar en un sitio de coincidencia de los ganadores de dos máscaras como en [multilineas.md](multilineas.md) (RivalCond), la probabilidad de que haya un rival lejano a déficit $z$ en alguna de las dos máscaras es a lo sumo
$$
C_\delta (1+z)/H .
\tag{RivalCondMovil}
$$
En efecto el costo sin condicionar es a lo sumo dos veces el producto de la raíz del lado derecho de (RivalMovil) con $\sqrt D$ por Cauchy–Schwarz. Se usa [objetivo.md](objetivo.md) §16 (Coincidencia) para el denominador. El teorema mismo no usa esa comparación.

## 2. Desplazamientos desde un extremo fijo de tiempo

Ponemos $c=v'(r)$ y $T=\kappa t$ con $\kappa$ pequeña y fija. Usamos una losa de duración $T$ y consideramos cualquiera de los experimentos siguientes.

* Un perfil directo estacionario al inicio y los óptimos hacia cada sitio al final, observados desde el final hacia atrás.
* Una máscara estacionaria al final y los óptimos desde cada sitio al inicio hacia esa máscara, observados desde el inicio hacia adelante.

La entrada en cada sentido es independiente de los relojes de la losa. El desplazamiento $n(w)$ en los primeros $w$ de observación del camino se toma positivo para un avance a la derecha en la orientación temporal directa, también al contar hacia atrás. Incluimos **todos** los óptimos y se trabaja en la recta levantada. Para $w_j=T2^{-j}\ge H^{9/10}$ afirmamos
$$
\left\|\max_{\rm óptimos}|n(w_j)-cw_j|\right\|_2
\le C P\,2^{-7j/12}.
\tag{SecanteMovil}
$$

**Insumos.** Escribimos $B_w=\min(\sqrt w,H(w/t)^{1/p})$ y $R_w=\sqrt{w B_w}$. Para $t^{1/4}\le w\le T$, usamos las cotas 1 y 2 de [vueltas.md](vueltas.md) §5.1. El exceso sobre $w v(y)$ del premio más $y$ por el desplazamiento, para todo camino de la losa de longitud $w$, se controla cubriendo el período por $O(1+P/R_w)$ ventanas. En cada ventana el error positivo cuesta $C_q B_w$ en norma $q$ para todo $q$ fijo. Lo mismo vale para el déficit de los mejores premios inclinados entre todos los extremos cuyo desplazamiento difiere de $w v'(y)$ en a lo sumo $C_0 R_w$, salvo falta de acceso de probabilidad menor que toda potencia inversa de $w$. En particular el segundo control se aplica para **extremos fijados después de observar la losa**. El rango de la entrada corregida por su pendiente tiene norma $q$ a lo sumo $C_q H$ por [cruces.md](cruces.md) (Rango).

Precisamos por qué son aplicables estos insumos. La prueba de los dos controles en [vueltas.md](vueltas.md) usa el máximo de la recta y puentes simultáneos hacia un punto común a mitad de losa. Es aplicable con la escala anterior para $p\le3$ por [cruces.md](cruces.md) §§2–3, que usa $B_w\ge w^{1/p}$, $B_w/H\le(w/t)^{1/3}$ y $R_w/\sqrt{tH}\ge(w/t)^{3/4}$. Tomamos $\kappa$ suficientemente pequeña para el ancho de los puentes. Admitimos $|y-r|\le C H^{-1/40}$ con cualquier constante fija. Esta ampliación es válida en aquella prueba porque es $o(d_0)$ para el margen $d_0\gtrsim H^{-1/10^8}$ del récord. Los desplazamientos adicionales de pendiente en las pruebas interiores son los mismos que allí. En la versión ordinaria $B_w=w^{1/p}$ y se usan [multilineas.md](multilineas.md) §§3, 7, 12 y (GlobalN) con una ampliación compacta fija. La duración mínima usada abajo cumple $H^{9/10}\ge t^{3/10}$.

**Prueba de (SecanteMovil).** Escribimos
$$
\theta_j=\sqrt{H/t}\,2^{5j/12},\qquad
w_j\theta_j=\kappa\sqrt{tH}\,2^{-7j/12},
\qquad w_j\theta_j^2=\kappa H 2^{-j/6}.
$$
Para $1\le B\le H^{1/100}$ pediremos simultáneamente
$$
|n(w_j)-cw_j|\le A B w_j\theta_j
\tag{BandaMovil}
$$
con una constante $A$ que quedará fija. Las pendientes auxiliares se apartan en $O_A(B\theta_j)$ de $r$, cantidad $O_A(H^{-1/40})$ porque
$$
\theta_j\le C\sqrt{H/t}\,(t/H^{9/10})^{5/12}
\le C H^{-1/24}
$$
al usar $t\ge H^2$.

Para cada $j$ tomamos una malla de paso $R_{w_j}/w_j$ en $|y-r|\le C_1 A B\theta_j$, ampliando por un paso a ambos lados e incluyendo $r$. El número de puntos es $O_A(1+B2^{j/6})$ porque $B_{w_j}/H\ge(w_j/t)^{1/2}$. Pedimos el control superior y el de puentes en esa losa para las pendientes de la malla, y los controles superiores en sus dos mitades para todas esas pendientes y sus traslaciones por $\pm\theta_j$. Sólo pedimos los de las mitades si se usa el nivel siguiente. Pedimos además el superior en $r\pm\theta_0$ en la losa inicial. Para cada control aceptamos error $B w_j\theta_j^2$, y para el rango de la entrada error $BH$. La constante $C_0$ de tolerancia del puente se toma mayor que dos más la constante de Lipschitz de $v'$ en el compacto ampliado.

La probabilidad de cualquier fallo es $\le C_{A,q}B^{-q}$ para todo $q$ fijo. En efecto, los cocientes entre umbral y $B_{w_j}$ son al menos $c_\kappa B2^{j/6}$ y el número de ventanas es $O_\kappa(2^{3j/4})$. Se aplica Markov con momento suficientemente alto y se suma. Las faltas de acceso se absorben por las potencias arbitrarias en $w_j\ge H^{9/10}$.

En el éxito comparamos el camino completo, de desplazamiento $n$, con el puente en $r$ desde o hacia el mismo extremo observado, de desplazamiento $\lfloor cT\rfloor$. La diferencia en el otro extremo cuesta el rango de la entrada corregida. Los mayorantes en $r\pm\theta_0$ y (CU) dan
$$
\theta_0 |n-cT|\le C B H .
$$
Esto inicia (BandaMovil) al tomar $A$ grande. Supongamos ahora dicha banda para el desplazamiento $n$ del tramo observado de longitud $w=w_j$. Hay $y$ de la malla con $|n-wv'(y)|\le C_0 R_w$ por la cota inferior de curvatura en (CU), con $C_1$ suficientemente grande. El tramo es óptimo entre sus extremos exactos, de modo que su premio inclinado por $y$ es al menos $w v(y)-B w\theta_j^2$. Si $n_1$ es el desplazamiento en la mitad observada primero, aplicamos a esa mitad el mayorante en $y\pm\theta_j$ y a la otra el mayorante en $y$. Resulta
$$
\theta_j|n_1-(w/2)v'(y)|\le C B w\theta_j^2,
\qquad
|n_1-n/2|\le C' B w\theta_j .
$$
Para la segunda cota se usó $R_w\le C_\kappa w\theta_j$. Las constantes de estas dos estimaciones son independientes de $A$. Tomando $A$ con $A/2+C'\le A2^{-7/12}$ se cierra la inducción. La malla y las probabilidades se fijan con ese $A$.

Para pasar a segunda norma se integran las colas en $B$ hasta $H^{1/100}$. En el fallo de la prueba con ese máximo se acota el desplazamiento por la cadena más rápida desde cada uno de los $P$ sitios en la orientación observada. Para un sitio la cadena cuenta a lo sumo una variable de Poisson de media $w_j$ por las esperas en filas sucesivas. El mismo argumento vale en tiempo inverso. Así la cuarta norma del máximo de los desplazamientos es $\le C(w_j+\log(2P))$. La probabilidad de fallo es menor que toda potencia inversa de $H$, y todas las escalas son polinómicas en $H$. Esto prueba (SecanteMovil).

## 3. Proyección de una ventana que viaja con el camino

Tomamos una losa de longitud $3T$, con directo estacionario ordinario a tiempo cero y máscara estacionaria ordinaria al final, independientes entre sí y de los relojes. Sean $h(s)$ la evolución directa hasta $s$ inclusive y $b(s)$ la evolución traspuesta de las marcas de $(s,3T]$ hacia atrás. En cada tiempo determinista sus gradientes son independientes y conservan sus respectivas leyes. Por trasposición $M=M(h(s),b(s))$ es constante en el corte temporal $s$. Sea $f$ una función de período uno con valores en $[0,1]$ y constante de Lipschitz $L$. Para $T\le s\le 2T$ definimos
$$
V_s=\max_j\{h_j(s)+b_j(s)+A f((j-cs)/P)\}-M,\qquad A>0 .
$$
El proceso no es adaptado. Se tiene $0\le V_s\le A$. Para $s,s+w_j$ del intervalo y $w_j\ge H^{9/10}$ se cumple
$$
\|V_s-V_{s+w_j}\|_2\le C A L 2^{-7j/12}.
\tag{PasoMovil}
$$
En efecto cada máximo perturbado es el mejor premio de camino completo más sus pesos de origen y destino y el suplemento en su sitio de corte. Conservemos el camino ganador con suplemento a tiempo $s$ para evaluarlo a tiempo $s+w_j$. Después de $s$ ese camino es óptimo desde la fila elegida hacia la máscara, también en el tramo de duración $T$ que empieza en $s$ si se usa la máscara en $s+T$. Por tanto la pérdida en el suplemento queda acotada en segunda norma por (SecanteMovil) multiplicado por $A L/P$. Para la otra dirección seguimos hacia atrás al ganador con suplemento a tiempo $s+w_j$. El tramo que termina en ese tiempo es ahora un óptimo directo hacia la fila elegida. No se condicionó en la fila ni en el resto del camino, pues (SecanteMovil) ya incluye todas las opciones. Para $1\le w_j<H^{9/10}$ la misma prueba con las cadenas de Poisson da
$$
\|V_s-V_{s+w_j}\|_2\le C A L (w_j+\log(2P))/P .
\tag{PasoCorto}
$$

Sea $J$ el último nivel con $w_J\ge1$ y $b_*(s)$ el extremo derecho de la celda de $[T,2T]$ de paso $w_J$ que contiene a $s$. Denotemos por $\Delta_{i,s}$ la diferencia al agregar una marca en $(i,s)$ y por $\mathcal F_{s-}$ el directo inicial y los relojes hasta justo antes de $s$. La máscara terminal está oculta. Afirmamos que
$$
\boxed{\displaystyle
\left(\mathbb E\int_T^{2T}\sum_i
\left|\mathbb E[\Delta_{i,s}V_{b_*(s)}\mid\mathcal F_{s-}]\right|^2ds\right)^{1/2}
\le C A(1+L).}
\tag{ProyeccionMovil}
$$

**Prueba.** Para una prueba previsible acotada $r_i(s)$ formamos la martingala
$$
N_u=\sum_i\int_T^u r_i(s)(dN_i(s)-ds)
$$
de los conteos de los relojes. Para el nivel $j$ sea $I_j$ la suma de $V_b(N_b-N_a)$ sobre las celdas $(a,b]$ de largo $w_j$. Por la fórmula de inserción de Poisson y previsibilidad, $\mathbb E I_J$ es el producto de $r$ con la proyección de (ProyeccionMovil), en el espacio de segunda norma con medida probabilidad por tiempo por conteo de sitios. La fórmula puede comprobarse primero para pruebas simples con cortes deterministas, condicionando en los conteos y las posiciones uniformes de las marcas. Tenemos $|\mathbb E I_0|\le A\|N_{2T}\|_2$. La diferencia $I_j-I_{j-1}$ suma, sobre las celdas de nivel $j-1$ con punto medio $d$, los términos
$$
(V_d-V_b)(N_d-N_a).
$$
Por Cauchy–Schwarz sobre las celdas y la probabilidad,
$$
|\mathbb E(I_j-I_{j-1})|
\le 2^{(j-1)/2}\sup_s\|V_s-V_{s+w_j}\|_2\,\|N_{2T}\|_2 .
$$
La contribución de (PasoMovil) es sumable por $7/12>1/2$. La suma para (PasoCorto), quitando el factor $C A L\|N_{2T}\|_2$, queda acotada por
$$
C\frac{\sqrt t}{P}\big(H^{9/20}+\log(2P)\big)\le C .
$$
Se aplica la isometría de los conteos compensados y dualidad en segunda norma. Esto demuestra la cota sin tomar límite de particiones hasta paso cero.

## 4. Cobro del rival en la celda final

Tomamos $A=z+a$. Para $s$ fijo escribimos $i$ por el sitio de inserción y usamos $p_i,E_i$ a tiempo $s$ antes de insertar, con la máscara $b(s)$ independiente del pasado. Dados $0<\delta<1/2$ y $x_i=(i-cs)/P$ módulo uno, pedimos que $f=0$ en la bola de centro $x_i$ y radio $\delta/200$. Decimos que el sitio $i$ está cubierto. Si ocurre $E_i(z,\delta)$ elegimos un rival $j$ por una regla fija, independiente de $f$, y pedimos también que $f=1$ en la bola correspondiente de $j$.

En el intervalo desde $s$ hasta $b_*(s)$, de longitud a lo sumo dos, salvo fallo $B_s$ de probabilidad $\le C P\exp(-c_1\delta P)$, todo camino cambia su posición corregida por el avance característico en menos de $\delta P/200$. Se usa la unión sobre los $P$ inicios y la cadena de primeras marcas. Para esta afirmación y la prueba siguiente basta $\delta P$ mayor que una constante numérica. Los caminos se observan desde el corte inmediatamente **posterior** a la inserción.

En el éxito, si $i$ está cubierto, todo camino que cobra la marca en $i$ tiene suplemento cero al tiempo $b_*(s)$. Los que no la cobran no pueden superar el máximo perturbado anterior. El máximo sin suplemento sube exactamente en $p_i$ por trasposición. Por lo tanto
$$
-\Delta_{i,s}V_{b_*(s)}\ge\min\{V_{b_*(s)},p_i\}
\qquad\text{si }i\text{ está cubierto y no ocurre }B_s .
$$
Cuando además hay rival y se cumple su condición sobre $f$, antes de la inserción vale $V_{b_*(s)}\ge A-z=a$ siguiendo un óptimo que pasa por $j$ en $s$. En el fallo basta la cota inferior $-A$ para la diferencia.

Usamos $f$ aleatoria auxiliar independiente de todos los datos. Dividimos el círculo en $m=\lceil4/\delta\rceil$ intervalos iguales con traslación uniforme. En la parte central de longitud $3/(4m)$ de cada intervalo damos a $f$ el valor de una moneda justa, con monedas independientes, y unimos linealmente los valores en los espacios restantes. Así $L\le4m$. Para dos sitios a distancia al menos $\delta P$, con probabilidad al menos una constante numérica $c_2>0$ se cumplen ambas condiciones de cobertura con los valores prescritos. En efecto la probabilidad de caer fuera de la parte central con el margen $\delta/200$ es $\le1/4+m\delta/100$ para cada sitio, y corresponden a celdas distintas. Por ello, si $C_i(f,s)$ indica la cobertura de $i$ con valor cero,
$$
\mathbb E_f[-C_i(f,s)\Delta_{i,s}V_{b_*(s)}]
\ge c_2(p_i\wedge a)\mathbf1_{E_i(z,\delta)}-2A\mathbf1_{B_s}.
$$
Dado $\mathcal F_{s-}$, el término principal a la derecha da exactamente $c_2$ veces el promedio de máscara de (RivalMovil) evaluado en $h(s-)$. El evento $B_s$ sólo consulta relojes estrictamente posteriores y su costo condicional conserva la cota ordinaria. A izquierda se aplica (ProyeccionMovil) para cada $f$ pues $C_i$ sólo depende de $f,i,s$. Tomando la segunda norma conjunta y usando estacionariedad,
$$
\sqrt T\left(\mathbb E_h\sum_i
\left(\mathbb E_b[(p_i\wedge a)\mathbf1_{E_i(z,\delta)}]\right)^2\right)^{1/2}
\le C A/\delta+C A \sqrt{TP}\,P\exp(-c_1\delta P).
$$
Con $\delta P\ge C_3\log(2P)$ y $C_3$ grande, esto prueba (RivalMovil). Para $\delta P<C_3\log(2P)$ basta el mayorante $D$ por el lado izquierdo de (RivalMovil). Por [objetivo.md](objetivo.md) §14 y [cruces.md](cruces.md) §3, $D\le C H^2/t$ también en los récords. Para verlo se aplica la isometría a la martingala de $\mathcal H_k$ de duración $T$, acotando la oscilación inicial corregida y el error de los incrementos centrados de todas las filas en segunda norma por $C H$ como en [vueltas.md](vueltas.md) §5.1. La función $\mathcal H_k$ es de Lipschitz uno en norma uniforme. Para $A\ge1$ sirve entonces $H\le C P/\log(2P)$ en este rango de $\delta$. Si $A<1$ se usa la integralidad de $p_i$, que implica $p_i\wedge a\le A p_i$. De esta manera $C_\delta=C/\delta^2$ es admisible también en ese caso.

**Alcance.** El error para una respuesta de amplitud acotada y un rival distante a déficit acotado es de orden $1/t$, frente a $1/P$ en (RivalTres). El denominador $t$ cambia con la escala de presión disponible. La prueba no reemplaza $t$ por $P^{3/2}$ salvo cuando ya se dispone de presión cúbica. Tampoco acota la probabilidad de coincidencia a distancia cero.
