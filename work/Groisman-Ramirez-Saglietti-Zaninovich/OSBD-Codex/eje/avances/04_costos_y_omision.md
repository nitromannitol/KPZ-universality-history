# De la omisión al costo individual en cajas intermedias

**13 de diciembre de 2026.** Revisión y variante de [E15, §§2–5]. Sólo se usa un radio en filas. Todas las ventanas de tiempo se tratan por [03, (8)] con el tercer total libre. Se comprueba el alcance de los insumos en cajas más bajas que las de [E15, (ColaM)]. No se necesita la estimación (Ind) a altura global.

## 1. Enunciado

Sea una caja **determinista** de $M$ filas con relojes independientes de Poisson de tasa uno y duración $t=M\lambda$, $\lambda\asymp\ell$, $\ell^{1+c}\le M\le\ell^Y$ con $c>0$ fijo, $Y<8/3$. Sea $\mathcal J$ cualquier subconjunto determinista de filas a distancia $\ge\alpha M$ de los bordes para $\alpha>0$ fija. Los costos $c_r$ y la canónica $\pi$ son los de [02, §1]. Escribimos $O_r$ para la omisión por $\pi$, $N_{\mathcal J}$ para el número de omisiones, $D=\sqrt\lambda$, $q=M/\lambda$, $s_d=Dd^{1/3}$, $w_d=s_d^2$. $K$ permite potencias fijas de $\Lambda=\log(2+Mt)$, ajustables entre fórmulas. Para $\kappa_D$ de [03, (7)] se tiene
$$
 \mathbb E\left|\sum_{r\in\mathcal J}(c_r-\kappa_D{\bf1}_{O_r})\right|
       \le C_{\epsilon,c,\alpha,Y}\ell^\epsilon\sqrt q.          \tag{CI}
$$
Se usan [34, (Dur), (Sep), (SP), (AC1)], la regularidad y repulsión de las dos primeras líneas del libre de [M], [R], [T], la cota por fila de [01, §5] y el cálculo de [03]. Los pasos relativos a la marca privada se justifican a continuación. Para obtener (I) de [02] falta el conteo centrado, separado en otra nota.

## 2. Omisión, desintegración y regularidad

Borrada la fila $r$, sean $A$ el perfil libre de las $n=r-1$ filas anteriores desde cero y $C$ el perfil libre decreciente de las $M-r$ posteriores hasta $t$. Sea $s$ el extremo derecho de la última meseta de máximo $L^\circ$ de $A+C$. Se admiten valores laterales en los cortes. En el interior hay una caída de $C$ en $s$ y $A(s)+C(s-)=L^\circ$. El caso sin espacio para las ventanas se descarta con probabilidad de potencia arbitraria por (Dur) en la caja privada de $M-1$ filas. Desde $s$ se leen en el pasado $P=A(s)-A((s-u)-)$, $Q=C((s-u)-)-C(s-)$, y en el futuro $P=C(s)-C(s+u)$, $Q=A(s+u)-A(s)$. En cada sentido $N$ cuenta las marcas de $r$ desde $s$. No hay tal marca en $s$ casi seguramente.

En la notación $T,I,J$ de [03], $O_r$ equivale a $J\ge0$ hasta el extremo físico en las dos lecturas. En $O_r$, salvo fila vacía,
$$
 c_r=\min\{ m^-,1+m^+\},\qquad m^\pm=\min_{\text{saltos de }N}J.       \tag{V}
$$
En efecto, si el óptimo completo coincide con el privado, el privado que pasa por $s-$ se mantiene en filas $<r$ hasta allí. La canónica inferior no puede haber tomado antes una marca de $r$. Si algún óptimo usa $r$ después, la canónica no puede omitirla, pues en ese caso sería un óptimo privado con la primera marca de la derecha estrictamente posterior a $s$. Por tanto la omisión equivale a que toda trayectoria que visita $r$ cueste al menos cero y cueste al menos uno si toma una marca de $r$ posterior a $s$. Para primera y última marcas $u\le v$ en $r$ el mejor peso es $A(u-)+N_r[u,v]+C(v)$, con $N_r$ en tiempo físico. En cada mitad basta fijar la marca más distante del corte y optimizar el otro extremo, obteniendo $J$ o $1+J$. En el salto de $N$ que se evalúa, el máximo de $T$ se realiza usando al menos esa marca, ya que tomar un punto justo anterior da una unidad más que el intervalo vacío y $Q$ no salta allí. Entre marcas de $N$ la supervivencia se conserva si $P\ge Q$, lo que da el máximo privado. Una visita a ambos lados no gana frente a usar sólo la parte pasada, pues la parte futura pierde al menos la unidad de la caída de $C$. Así se obtiene (V) con la corrección a [P, Lema 6]. Recíprocamente las dos supervivencias aseguran $P\ge Q$ y seleccionan precisamente la última caída desde el máximo, porque se reserva una unidad en el futuro.

**Regularidad.** En las ventanas de radio $H\le w_M\ell^{-\eta}$ para $\eta>0$ fijo, salvo fallo de potencia arbitraria, los incrementos de las dos primeras líneas de cada cara en subintervalos de longitud $u$ se desvían de $\mu u$ en a lo sumo $K(1+\sqrt u)$, $\mu=1+1/D$, en su orientación creciente. Para $N$ se usa tasa uno. El corredor de $s$ es $|s-tn/(M-1)|\le K w_M$ por (Dur). A una punta las alturas centradas de las dos primeras líneas tienen cotas $K s_M$ por [M, Lema 14.13] y [R, (MF1)]. Para recordar por qué se admiten longitudes menores que $\ell$, se aplica la comparación de medias secantes de [R, §2] a la suma de las primeras $h=1,2$ líneas. Condicionalmente a las puntas del puente y la palabra de etiquetas de salto, el número de saltos en la primera mitad domina al binomial de parámetro $1/2$ del total. Desplazar saltos hacia la primera mitad conserva el orden interno dado por la palabra y sólo favorece el piso. La cola inferior, doblando el intervalo hacia la derecha para la cota inferior del incremento y hacia la izquierda para la superior, controla las diferencias de raíces de pendientes por $K/\sqrt u$ tras suma geométrica hasta longitud comparable con $w_M$. Allí las puntas y la curvatura controlan la secante con error $K/s_M$. Se resta para obtener la segunda línea. Basta unión polinómica con extremos enteros y redondeo monótono. La variación de la derivada en el corredor cuesta $K u/s_M$. En particular, en la lectura correspondiente,
$$
 |P(H)-\mu H|+|Q(H)-\mu H|\le K\sqrt H,\qquad
 I(H)\le K\min(\sqrt H,D)                                      \tag{T}
$$
para $H$ que crece como potencia, maximizando $-u/D+K(1+\sqrt u)$.
**Separación de pisos.** Sin condicionar a $O_r$, el fallo de que las cuatro cuerdas en las dos semiventanas estén a distancia $\sqrt H\,\Lambda^{C_1}$ del piso correspondiente cuesta
$$
 K(\sqrt H/s_M)^5+O_A(\ell^{-A}) .                               \tag{P}
$$
Se usa aquí la prueba de [D, (PF)], no el rango del enunciado de [R, (1)] para $\sqrt H<D$. Con la regularidad anterior, el fallo implica en algún centro determinista $z$ de malla $H$ del corredor una brecha $\le K\sqrt H$ y un techo $A(v)+C(v)\le A(z)+C(z)+K\sqrt H$ en $[z-c_2w_M,z+c_2w_M]$. El margen de una unidad por escalera es absorbible. Por [M, Prop. 5.8] la brecha en el centro cuesta $K(\sqrt H/s_M)^3$. En cada mitad de longitud $c_2w_M$ se condiciona en las puntas y los pisos de las dos primeras líneas de la cara en cuestión y de la primera de la opuesta. Se quitan los pisos por FKG pues el techo es decreciente en las alturas físicas. Se mantiene el orden previo del primer par. Tras invertir signo en la cara opuesta se tienen tres puentes crecientes que deben conservar el orden, con diámetros $\le K\sqrt H$ en el centro y $\le K s_M$ en los extremos alejados. Los desplazamientos cruzados son comparables con $w_M$. El cociente de determinantes de [R, (2)] cuesta $K H/s_M^2$ por mitad. Las condiciones de regularidad interior se descartan antes de desintegrar. Multiplicar las tres cotas y sumar $K w_M/H$ centros da (P). El único dato de regularidad en los extremos alejados es el de las puntas. Esto explica que el argumento funcione incluso si $H<\ell$.

## 3. Qué se puede leer fuera del puente

Usamos la inversión de [E15, §2]. Damos los detalles que afectan a la selección de la canónica. En la cara izquierda sea $A_l$ el libre hasta la fila $l$ y $Y_l$ su reloj. Con $A_0=0$,
$$
 K_l=\sup_{v\le\cdot}(A_{l-1}(v)-Y_l(v)),\qquad A_l=Y_l+K_l,\quad R_l=A_{l-1}-K_l.
$$
$R_l$ es la cuenta de letras $l$ expulsadas de la primera fila RSK. Dado $A_n$, todos los $R_l$ y los terminales $A_l(t)$, se recuperan los relojes mediante
$$
 K_l(z)=\min\{K_l(t),\inf_{u\ge z}(A_l(u)-R_l(u))\},\quad
 A_{l-1}=R_l+K_l,\qquad Y_l=A_l-K_l.
$$
La igualdad se alcanza justo antes del siguiente aumento de $K_l$ o se toma el terminal. Recíprocamente la fórmula produce saltos de $K_l$ sólo en los de $A_l$, cuando se alcanza el nivel anterior de $K_l$ en $A_l-R_l$. Se obtiene de nuevo el máximo corrido. Al variar $A_n$ con terminal fijo, el único piso es $A_n\ge L_{R_{2:n}}(0,\cdot)$, la segunda longitud de RSK. En efecto, si $A_l$ domina ese piso hasta $l$, el término con ínfimo garantiza $A_{l-1}(z)\ge L_{R_{2:l-1}}(0,z)$ por concatenación con la última fila. La opción terminal lo garantiza por la realización original. En $t$ los terminales se conservan por inducción. La necesidad sigue de insertar la palabra expulsada. La inversión es biyectiva y mantiene el conjunto de tiempos. La densidad de los tiempos ordenados con etiquetas era constante y por tanto queda constante en la nueva parametrización, con medida de conteo en los terminales.

En la ley restringida a $O_r$ se fijan $s$, los relojes expulsados y terminales de ambas caras, los perfiles $A,C$ fuera de $(s-H,s+H)$ y a ambos lados de $s$, las marcas de $r$ exteriores y los dos $I(H)$. Llamamos $\mathcal D_H$ a estos datos. Se desintegra marcando la caída de $C$ en la densidad de tiempos ordenados. La condición de última caída y omisión equivale a las dos supervivencias por §2. Su continuación exterior se determina por $I(H)$ y $J(H)=P(H)-Q(H)-I(H)$. Así las dos mitades son condicionalmente independientes, cada una con la ley de [03, §1] más sus pisos. En particular el número de marcas de $r$ en cada mitad **no está fijado**. Para ventanas anidadas de radio mayor los datos se recuperan propagando la recursión de $I$ hacia fuera. Así $\mathcal D_U\subset\mathcal D_H$ si $U\ge H$.

Sea $m=\lceil\ell\rceil$ y $l=n-m$. Para $\ell$ grande es positivo. Desarrollando la inversión,
$$
 A_l(z)=\min\{C_l(z),\inf_{u\ge z}[A_n(u)-L_{R_{l+1:n}}(z,u)]\},\quad
 G_l(u)= A_n(u)-\sup_{z\le u}\{A_l(z)+L_{R_{l+1:n}}(z,u)\}\ge0 .
$$
$C_l$ contiene todas las opciones terminales y no depende del interior de $A_n$. Las dos operaciones variacionales son no expansivas. Se interpola $A_n$ linealmente en ambas mitades y se calculan $A_l^0,G_l^0$ con esa entrada. Con $B_H=K\sqrt H$ dominando el desvío de cuerda en §2, el test exterior es
$$
 \inf_{|u-s|\le H}G_l^0(u)>4B_H.                               \tag{F}
$$
Si se cumple y la realización es regular, todos los $u$ en la ventana se pueden omitir del ínfimo sin cambiar $A_l$. Quedan determinados $A_l$ y los relojes anteriores hasta $l$.
Queda también determinado el prefijo canónico. En un par de filas $(A,Y)$ y su transformada $(R,B)$ por la recursión anterior, $L_{A,Y}(z,s)=L_{R,B}(z,s)$ en todo subintervalo. Si $K$ permanece constante allí se comprueba directamente. Si aumenta, el máximo de $A-Y$ en el intervalo es $K(s)$ y el de $R-B=A-Y-2K$ es $-K(z)$, alcanzado inmediatamente antes del primer aumento. Usando la identidad sucesivamente, hay un cruce óptimo desde $l$ a $l+1$ en algún instante de $[z,s]$ si y sólo si
$$
 A_l(z)+L_{R_{l+1:n}}(z,u)=A_n(u)
              \quad\text{para algún }u\in[z,s].
$$
En efecto, el óptimo con ese requisito es $A_l(z)+L_{A_l,Y_{l+1:n}}(z,s)$ y la última fila transformada es $A_n$. Bajo (F), en este test tampoco intervienen $u$ de la ventana. Se conoce el último cruce con ambos límites laterales, luego el prefijo por herencia. En $O_r$ el inicio de la canónica coincide con la canónica izquierda hasta $s$ por §2. Para un test acotado que sólo lee este prefijo y sus relojes se toma su esperanza condicional en las realizaciones regulares de la fibra, o cero si no las hay. En ellas el test es constante y el error en la ley original se acota por la masa irregular por dos veces la norma del test. Nunca se condiciona el cálculo de un puente a esa regularidad.

Si falla (F), hay $|u-s|\le H$ con $G_l(u)\le 6B_H+1$. Para justificar su interpretación, se anteponen a $Y_{l+1:n}$ dos copias de $A_l$, poniendo cada par simultáneo en orden decreciente de etiquetas. No pueden recogerse ambas por una cadena. La primera longitud RSK es $A_n(u)$ y la segunda $A_n(u)-G_l(u)$. En efecto la letra de la copia más alta se expulsa en el segundo instante de cada par, y las demás expulsiones son $R_{l+1:n}$ porque el primer perfil a la salida del par de filas es $A_l$. Cuando hay dos expulsiones en el mismo par, la primera tiene mayor etiqueta, de modo que la palabra expulsada equivale para el libre a anteponer $A_l$ a $R_{l+1:n}$. Por Greene hay dos cadenas disjuntas en ese sistema con peso total $2A_n(u)-G_l(u)$. En cada una se puede sustituir la parte de las copias por una cadena real de las primeras $l$ filas sin perder peso. Quedan disjuntas en marcas en las últimas $m$ filas de la cara. Se pegan al mismo sufijo óptimo desde $u$ en las filas $>r$. En $O_r$, $L-A_n(u)-C(u)\le K\sqrt H$ por cancelación de las pendientes en §2, incluida la unidad en $s$. Por tanto en la caja entera hay dos cadenas de déficit $\le b_H=K\sqrt H$ disjuntas en una banda fija de $\asymp m$ filas a distancia $\asymp m$ a la izquierda de $r$, por ejemplo el tercio central de las últimas $m$ filas anteriores. Llamemos $F_r(b_H)$ a esta existencia.

## 4. Retornos y marca de una ventana anterior

Sea $p_r=\Pr(O_r)$. Sea $\mathcal R(a,u)$ la existencia de una visita a $r$ a distancia temporal $\ge a$ de $s$ o de un corte privado sin tomar $r$ a esa distancia, con pérdida $\le u$ respecto del privado. Para $a$ creciente como potencia y $a\ll w_m$ con margen de potencia,
$$
 \Pr(O_r,\mathcal R(a,u))\le K\min(1,(u+1)/\sqrt a)\,p_r+O_A(\ell^{-A}).
                                                                    \tag{R1}
$$
Es [D, (PR)]. Para recordar la uniformidad, la celda de $s$ de longitud $a/4$ se sube mediante el reparto binomial en las dos vecinas, usando $C$ para una rival futura y $A$ para una pasada. El máximo privado sube exactamente en el desplazamiento y ninguna rival gana más. Se conserva el último cruce y la omisión, por el criterio de §2. El máximo privado en la región alejada exterior a las tres celdas queda fijo. También el máximo con última marca de $r$ en esa región futura, pues sólo consulta $C$ en esa última marca. Para la región pasada se usa la primera marca. En cada caso hay $O(1+u)$ repartos contribuyentes, por ser afín de pendiente uno el máximo privado en la celda. La regularidad de §2 da $\gtrsim\sqrt a/K$ incrementos de peso comparable, que respetan los pisos. Se suma en las celdas disjuntas en la imagen. La comparación de pesos se hace como en [34, (AR)] antes de exigir ninguna regularidad en las imágenes.

Cuando $b/s_m$ decrece como potencia,
$$
 \Pr(O_r,F_r(b))\le K(b+1)p_r/s_m+O_A(\ell^{-A}).                \tag{R2}
$$
En el tercio indicado se usa (Dur) y (Sep) en un bloque interior de altura comparable con $m$. Alguna de las dos cadenas está separada de la canónica en un corte de la malla. Se aplica (AC1) con portadora canónica y costo la omisión en $r$. Este razonamiento permite cualquier test canónico no negativo acotado por uno leído en un vecindario de radio $m/100$ de $r$, situado al mismo lado del corte, reemplazando $p_r$ por su media. Se puede cambiar la banda por otra de altura comparable y a distancia comparable a $m$ a uno u otro lado, ajustando el radio de lectura.
Cuando además $(u+1)/s_m$ decrece como potencia y $b\ge1$, se obtiene
$$
 \Pr(O_r,\mathcal R(a,u),F_r(b))
 \le K\frac{u+1}{s_m}\left(1+\frac b{\sqrt a}\right)p_r+O_A(\ell^{-A}).
                                                               \tag{R3}
$$
En la rival del retorno se toma el arco entre la última marca común en filas $<r$ y la primera común en filas $>r$, permitiendo extremos ficticios. En el retorno privado el tiempo de cruce está entre esas marcas. Si una queda a más de $m/100$ filas, hay cerca de $r$ un bloque de altura comparable a $m$ sin marcas comunes, y el argumento de (R2) con $u$ basta, olvidando $F_r(b)$. En otro caso se exige como test la omisión y la posibilidad de sustituir un tramo entre esas marcas con pérdida $\le u$ para realizar el retorno. Se permite cualquier pareja de marcas canónicas en el vecindario, con el cruce privado o la visita en el tramo modificado. Es local porque en la omisión $s$ es la primera marca de la canónica en filas $>r$, visible allí. Si al verificar una sustitución se omite parte del intervalo exterior, se completa el tramo con la canónica sin perjuicio del déficit. Todo éxito del test implica $O_r,\mathcal R(a,u)$. Así se usan (R2) con este test y después (R1) para su media. Esta prueba es la de [E15, (Ret2)] con sólo el radio $m$.

## 5. Selección multiescala y test hacia atrás

Sea $Y_r$ un test de módulo $\le1$ que se lee en los relojes y la canónica hasta la fila $r-1-m$. Sea $X_r=c_r-\kappa_D{\bf1}_{O_r}$. Fijemos $\rho>0$ arbitrariamente pequeño. Se toman radios $H$ en una lista geométrica en exponentes, desde $\sqrt H_{\rm min}=\ell^\rho$ hasta
$$
 \sqrt H_{\rm max}=\ell^{-\rho}\min\{s_m,\ell^{1/4}M^{5/18}\},
$$
con cociente de raíces consecutivas $\le\ell^{2\rho}$ y longitud acotada según $\rho$. Se elige el radio más grande en que vale (F). El evento de elección es medible en $\mathcal D_H$ por anidamiento. Multiplicando por él la extensión condicional del test de §3 se obtiene un test $V_r$ de módulo $\le1$ legible en los datos de la ventana. Si el radio no es máximo, se llama $U$ al inmediatamente mayor. Entonces salvo excepción regular $|V_r|\le{\bf1}_{F_r(b_U)}$ en $O_r$. Para esa afirmación sólo se usa que la elección implica el fallo exterior a escala $U$, no que el test tenga valor constante en la totalidad de la fibra.

Para el radio máximo afirmamos
$$
 |\mathbb E X_r V_r|\le K\left(p_r/\sqrt H+(\sqrt H/s_M)^5\right)
                  +O_A(\ell^{-A}).                              \tag{E1}
$$
Para los restantes afirmamos
$$
 |\mathbb E X_r V_r|\le K\left((1+\sqrt{U/H})p_r/s_m+(\sqrt H/s_M)^5\right)
                  +O_A(\ell^{-A}).                              \tag{E2}
$$
Los tests se toman cero fuera de $O_r$ cuando hace falta.

**Prueba de las dos estimaciones.** En cada lado se aplica [03, (8)] a los umbrales $R$ pasado y $R-1$ futuro de (V), hasta un corte polilogarítmico que domine $c_r$ fuera de una excepción de potencia arbitraria. Para cero el factor es uno. Se usa (T) y se paga (P) sin peso. Los pisos se retiran y reponen según [03, §3]. El error por la cola de $q_R^\mu$ es despreciable por [03, §2]. Los dos factores se multiplican condicionalmente a los datos de §3 y los errores se suman porque son probabilidades. Detallamos los tres errores que dependen de la ventana y el test.

* El término $K H^{-1/2}$ se multiplica por $\mathbb E[{\bf1}_{O_r}|V_r|]$, a lo sumo $p_r$ o $K b_U p_r/s_m$ más la excepción por (R2).
* Si $j=J(H)\le u$ en alguna de las mitades, se tiene $\mathcal R(H/2,u+1)$ fuera de una excepción de potencia arbitraria. Si $I(H)=0$, se usa el cruce sin tomar $r$. Si $I(H)>0$, el intervalo que logra $T(H)$ debe contener una marca. Contiene entonces la última marca de $N$ hasta $H$, que dista al menos $H/2$ del origen salvo la ausencia de marcas en la segunda mitad. Ese fallo tiene probabilidad $\le e^{-H/2}$ antes de condicionar pues $s$ es privado. Este argumento no requiere una separación de derivas. Aplicando (R1) o (R3) a niveles diádicos de $1+j$ hasta $\sqrt H$ se acota $\mathbb E[{\bf1}_{O_r}|V_r|/(1+j)]$ por el primer término de (E1) o de (E2) más la excepción. Para $j>\sqrt H$ se usa el cálculo del punto anterior. Obsérvese que $u+1\le 3\sqrt H\ll s_m$ con margen de potencia en todos los usos.
* Cuando $j\ge R$ y el prefijo de [03, (4)] tiene longitud $>L=\lfloor H/\Lambda^{C_2}\rfloor$, en su última subida están $I=0$, $P-Q=R$. Es un cruce privado de pérdida $\le R+1$ a distancia $\ge L/10$ salvo excepción de potencia arbitraria por la regularidad de §2. Para pasar del mínimo hasta $H$ al físico, una modificación de la cola requiere una visita de pérdida $\le R+1$ a distancia $\ge H$ por (V). En ambos casos se usan (R1) o (R3) en el ambiente original. En $j<R$ ya se pagó el error trivial. Estas cuentas se aplican al indicador que se quitó, volviendo a poner los pisos antes de acotarlo en la ley original.

Al sumar las colas y usar (7) de [03] se obtienen (E1) y (E2). Los costos excepcionales se controlan por momentos polinómicos del total de marcas, eligiendo las potencias antes de truncar.
Si no se elige ningún radio, (R2) a escala mínima cuesta $K\ell^\rho p_r/s_m$ más la excepción. Usando $\sum p_r\le Kq$ por [01, §5] y
$$
 M(\sqrt H_{\rm max}/s_M)^5 \le C q\,\ell^{-1/4}M^{-5/18},
$$
resulta para todo $\epsilon'>0$, escogiendo $\rho$ suficientemente pequeño,
$$
 \sum_{r\in\mathcal J}|\mathbb E X_r Y_r|
 \le C_{\epsilon'}\ell^{\epsilon'} q\left(s_m^{-1}+\ell^{-1/4}M^{-5/18}\right).
                                                                    \tag{E3}
$$
No hay dependencia en la elección de los tests aparte de sus restricciones de lectura y tamaño.

## 6. Taylor y conclusión local

Sea $\widehat c_r$ el costo localizado en radio $\lfloor m/100\rfloor$ de [02, §2], con truncamiento $K_*$ suficiente, y $\xi_r=\widehat c_r-\kappa_D{\bf1}_{O_r}$. La prueba con el arco largo de §4 da $\sum\mathbb E|X_r-\xi_r|\le K q/s_m$. Sea $Z_j=\sum_{r\in\mathcal J,r\le j}\xi_r$, igual a cero antes del inicio. Para $a=\sqrt q$ y $\Phi(x)=\sqrt{a^2+x^2}$ se tiene $|\Phi'|\le1$, $0\le\Phi''\le1/a$. Taylor, sumado por filas, da
$$
 \mathbb E|Z_M|\le a+\sum_{r\in\mathcal J}\mathbb E[\xi_r\Phi'(Z_{r-1})]
                  +\tfrac1{2a}\sum_{r\in\mathcal J}\mathbb E\xi_r^2.
$$
La suma de segundos momentos es $\le Kq$ por el truncamiento y $\sum p_r\le Kq$. Cambiar el test por $Y_r=\Phi'(Z_{r-2m})$ cuesta en total $\le K\ell^{\epsilon'}q/a$, por (SP) en $2m$ filas y $\sum\mathbb E|\xi_r|\le Kq$, pagando las excepciones por el truncamiento. El nuevo test sólo requiere las filas hasta $r-1-m$, incluso con el radio de lectura adicional. Se reemplaza $\xi_r$ por $X_r$ y se aplica (E3). Cambiando asimismo la suma final,
$$
 \mathbb E\Big|\sum_{\mathcal J} X_r\Big|
 \le C_\epsilon\ell^\epsilon\left[\sqrt q+ q/s_m+q\ell^{-1/4}M^{-5/18}\right].
$$
Ahora $\sqrt q/s_m\lesssim M^{1/2}\ell^{-4/3}=o(1)$ y $\sqrt q\,\ell^{-1/4}M^{-5/18}\lesssim M^{2/9}\ell^{-3/4}=o(1)$ por $Y<8/3$. Esto prueba (CI). El argumento es uniforme para los parámetros indicados al inicio. No se extrapola a una caja elegida por la canónica. Para ese uso se pasa por la localización y (TRm) de [02, §2].
