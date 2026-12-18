# Reinserción de una banda y ley del entorno del cruce óptimo

**13 de diciembre de 2026.** Una estimación de decorrelación para un puntaje canónico local en una caja determinista. Se prueba en un rango más amplio que el de [09, §§3–4]. Se usa el radio exterior más grande que permita determinar un prefijo, y se telescopa el cálculo de los dos cruces interiores. El costo del retorno al máximo se cobra también en la intersección con el fallo de determinar el prefijo. Toda la información sobre visitas impuestas entra mediante una sola media a extremos móviles en una banda.

## 1. Enunciado

Usamos $s_u=\sqrt\ell\,u^{1/3}$, $w_u=s_u^2$, $q_u=u/\ell$, $\Lambda=\log(2+\ell^{2P+4})$, y $K$ para potencias fijas de $\Lambda$ que pueden cambiar. Todas las alturas, escalas y ventanas son de orden a lo sumo polinómico en $\ell$, de grado prefijado. La pendiente temporal $\lambda$ satisface $\lambda/\ell\in[c,C]\subset(0,\infty)$. Se amplía ese compacto por factores fijos para las estimaciones locales. Las leyes físicas son las de filas independientes de Poisson de tasa uno, extendidas a toda la recta cuando convenga.

Una banda $B$ de $H=9r$ filas con $r\ge\ell^\gamma$, $\gamma>0$ fijo, tiene un puntaje $Z$ que sólo lee sus relojes y la restricción de la canónica a ella. Se aplica la misma regla en la caja de $B$ entre los propios cortes de entrada y salida. La regla está definida para todo par de cortes con duración positiva, incluidos los límites laterales, es conjuntamente boreliana en los relojes, las posiciones y los lados de los cortes, invariante por traslación de tiempo y no depende de $\lambda$. El supremo de sus módulos sobre celdas se supone medible (basta medibilidad para la completación). La regla puede depender de $\ell,r$. Su módulo se acota por una potencia fija de $\ell$. Se supone que hay un $g>0$ entre potencias fijas de $\ell$ y de $\ell^{-1}$ con
$$
 \mathbb E\sup_{x\in I,\,z\in J}|Z(B;x,z)|\le C_\epsilon\ell^\epsilon g
                                                                  \tag{G}
$$
para todo $\epsilon>0$. Aquí $I,J$ son celdas deterministas de ancho $\le w_r$ y distancia de centros $H\lambda+O_{\log}(w_r)$, en la ley de las solas filas de $B$. En particular [10, (7), (11)] da (G) con $Z=F_i$, $r=\lceil\ell^{3/2}\rceil$, $g=q_r\ell^{-5/6}$.

En una caja raíz determinista de $M$ filas y duración $T=M\lambda$, la banda empieza tras $f$ filas y quedan $M-H-f$ filas a la derecha. Supónganse ambos márgenes $\ge c_0 M$, con $c_0>0$ fijo. Para la canónica inferior de la raíz, $Z$ sin argumentos denota el puntaje en sus cruces de $B$. Se usa cero en duración nula. Hay un número $z_r(\lambda)$ construido en §3 con la regla y la ley de dos pares ordenados de relojes que satisface
$$
 |z_r(\lambda)|+\mathbb E|Z|\le C_\epsilon\ell^\epsilon g.       \tag{1}
$$
Si $m\le f/2$, $m\ge r\ell^{\gamma'}$ con $\gamma'>0$ fijo, e $Y$ es un test de módulo $\le1$ leído en la canónica y los relojes hasta la fila $f-m$, incluyendo su último corte, vale
$$
 \left|\mathbb E\big[(Z-z_r(\lambda))Y\big]\right|
 \le C_\epsilon\ell^\epsilon g\,s_r/s_m.                        \tag{2}
$$
Para cada $A>0$ fijado **antes** del horizonte de §3,
$$
 |z_r(\lambda)-z_r(\lambda')|
 \le C_{\epsilon,A}\ell^\epsilon g
       \min(1,r^{1/3}|\lambda-\lambda'|/\ell)+C_A\ell^{-A}.       \tag{3}
$$
Se fija en §3 una longitud universal finita, de grado arbitrariamente grande. Para (3) con error $O_A(\ell^{-A})$ se escoge ese grado en función de $A$ y de la cota polinómica del puntaje. Las constantes se permiten uniformemente para el rango polinómico fijado. En (1) no se necesita la separación $m/r$. Los tests no han de ser independientes del resto de la canónica.

## 2. El problema sin la banda y los cruces candidatos

Fijemos $\lambda_0$ con $|\lambda_0-\lambda|\le C_1\ell r^{-1/3}$. Normalmente será $\lambda$. Se suprime $B$ y se adelanta el sufijo en $V_0=H\lambda_0$. En la caja reducida de $M-H$ filas con tiempo $T'=T-V_0$ sean $A(x)$ el libre del prefijo hasta $x$ y $C(x)$ el libre del sufijo desde $x+V_0$ hasta $T$. Es una caja determinista de pendiente
$$
 \theta=T'/(M-H),\qquad |\theta-\lambda|/\ell\le C r^{2/3}/M.
$$
Sea $s$ el último cruce óptimo de $A+C$, entendido en el borde derecho de una meseta con su lado elegido. Por [08, (2)] está a distancia $O_{\log}(w_M)$ del centro $f\theta$ y lejos de ambos extremos físicos salvo fallo de potencia arbitraria. En el caso interior, casi seguramente allí cae $C$ una unidad y el valor máximo es $A(s)+C(s-)$. La marca que cae no es una marca de $A$. Las dos orientaciones crecientes se leen como en [04, §2].

Al reinsertar las filas se maximiza
$$
 A(x)+L_B(x,y+V_0)+C(y).                                         \tag{4}
$$
La canónica escoge el máximo con la entrada más tardía y luego la salida más tardía. En efecto, por el orden de las canónicas o por mínimo y máximo coordenados de los cortes, existe un óptimo con todos los últimos cruces. Después se toma la canónica de la banda. Los límites laterales en $x$ y $y+V_0$ se eligen en ese mismo orden. Con procesos de saltos finitos en compactos se usan los extremos de las mesetas. Las potenciales restricciones de $A,C$ al dominio reducido son inocuas en los cruces verdaderos. Por [08, (2)] en la raíz, salvo fallo de potencia arbitraria,
$$
 |x-y|\le R=\Lambda^2 w_r,\qquad
 |x-f\theta|+|y-f\theta|\le K w_M.                                \tag{5}
$$
En particular $0<x,y<T'$ y $R=o(V_0)$.

Para $w_r\ell^\rho\le U\le w_M\ell^{-\rho}$ con $\rho>0$ pequeño, denotamos por $Z^U$ el cálculo de (4) usando sólo
$$
 |x-s|,\ |y-s|\le U,\qquad |x-y|\le R.
$$
Se usa el mismo desempate. Si el cálculo físico carece de ventana, se define $Z^U=0$. En el cálculo recortado, los dos perfiles sólo intervienen por sus incrementos en esa ventana. Las reglas pueden implementarse determinísticamente con una subdivisión por saltos, dos lados en cada salto y el polígono de restricciones. Si hace falta un desempate en la frontera oblicua se toma el extremo alcanzable con los lados de aproximación admisibles. Casi seguramente no hay pares de saltos distintos a diferencia fija $R$ o $R\pm V_0$ en las respectivas coordenadas. El desempate es consistente en ventanas anidadas si el óptimo mayor está en el interior de la menor.

Para cualquiera de los óptimos, verdadero o recortado, se tiene
$$
 A(x)+C(x)\ge \max(A+C)-K s_r,                                   \tag{6}
$$
fuera de una excepción de potencia arbitraria. En efecto [08, §1] da simultáneamente para $|y-x|\le R$
$$
 L_B(x,y+V_0)=V_0+2\sqrt{H V_0}+\mu_0(y-x)+O_{\log}(s_r),
 \qquad \mu_0=1+\lambda_0^{-1/2}.
$$
Se aplica la cola por malla entera, con el resto cuadrático $O(R^2/(\ell^{3/2}r))=O_{\log}(s_r)$. En el corredor, [07, (MC3)] da
$C(y)-C(x)=-\mu_0(y-x)+O_{\log}(s_r)$, pues la diferencia de tasas es $O(1/s_r)$. Se compara (4) con $x=y=s$ en los lados del máximo, disponibles también en cada ventana. Los cambios de una unidad no afectan la cota.

### Lista de celdas y retorno

Sea $\mathcal L$ la lista de celdas deterministas de ancho $w_r$ del corredor en que se cumple (6) en algún punto. Se puede agrandar el corredor por $K w_M$ con cualquier potencia fija. Entonces
$$
 \mathbb E|\mathcal L|^p\le K_p\qquad (p\text{ entero fijo}).        \tag{7}
$$
Si $M/r$ es polilogarítmico con potencia fija suficiente, basta el largo del corredor. En otro caso agrupamos las celdas consecutivas en piezas de largo $l=w_r\lceil\Lambda^b\rceil$, con $b$ grande fijo, $l\le w_M$. Una pieza candidata tiene máximo a distancia a lo sumo $K s_r$ del global. En sus dos vecinas, la diferencia de los totales de saltos de $A$ es $\le K_1\sqrt l$ y la suma comparable con $l$ por (MC3). La potencia de $K_1$ puede fijarse independientemente de $b$ para $l\le w_M$, pues se usan subintervalos del mismo corredor. Las vecinas caben en la caja reducida. Como en [01, §2] se transfieren al primer vecino $\lceil 2K s_r\rceil+2$ saltos del segundo en las listas uniformes de [08, §4]. Se eleva el perfil en la pieza central conservando el piso. El cociente de masas binomiales se acota por abajo uniformemente si $b$ es suficientemente grande. Para cualquier número fijo de índices en una misma clase módulo ocho se hacen estas operaciones a la vez. En la imagen se localiza una de las piezas a distancia a lo sumo uno del máximo, se retiran las de distancia hasta tres de ese máximo y se repite. Se localizan así todas salvo multiplicidad acotada en función del número de índices. Para índices fijos el cambio es inyectivo en las listas ampliadas. Sumando los pesos se acotan los momentos factoriales por clase. Se subdivide de nuevo al tamaño $w_r$. Los fallos se pagan con la longitud polinómica del corredor. Esto prueba (7).

Sea $\mathcal R(a)$ la existencia de un cruce del corte $f$ en la caja reducida a distancia $\ge a$ de $s$, de déficit $\le u=K s_r$ con el polilogaritmo de (6). Para $w_r\ell^\delta\le a\le w_m$ y $\delta>0$ fijo,
$$
 \Pr(\mathcal R(a))\le K s_r/\sqrt a+O_A(\ell^{-A}).               \tag{8}
$$
Basta [08, (4)] en el corte $f$ con escala $h\asymp (a/\ell)^{3/2}$, ajustada por constantes, y peso uno. Los márgenes son $\gtrsim M$, $w_h\asymp a$ y $s_h\asymp \sqrt a$. La misma cota vale hasta $a\le w_M$ por este argumento.

Sea $\mathcal E$ la sigma álgebra de las caras completas, sin $B$. En cada celda de (7) hay $O_{\log}(1)$ vecinas posibles para $y$, y para cada par el módulo del puntaje se domina por el supremo de (G) sobre celdas deterministas. La banda es independiente de $\mathcal E$. Así, para todo evento $W\in\mathcal E$,
$$
 \mathbb E\!\left[{\bf1}_W(|Z|+|Z^U|)\right]
 \le C_\epsilon\ell^\epsilon g\,\Pr(W)+O_A(\ell^{-A}).             \tag{9}
$$
En efecto antes de tomar esperanza se descartan los fallos de (5)–(7) y las listas de cardinal mayor que $\ell^{\epsilon/3}$ usando los momentos de todos los órdenes. Se domina en el suceso restante y se retiran todas las condiciones que lean $B$ antes de usar (G). La misma prueba da (9) para un número logarítmico de radios deterministas con supremo. Si $Z\ne Z^U$, fuera de las excepciones se tiene $\mathcal R(U/2)$ porque ambos cruces verdaderos habrían quedado estrictamente dentro de la ventana si $|x-s|<U/2$. En particular se puede insertar este evento en el lado derecho de (9) para $|Z-Z^U|$.
## 3. La ley de referencia

En dos semiejes independientes se toman pares $(P,Q)$ de procesos de Poisson de tasa $\mu=1+\lambda^{-1/2}$ desde cero, transformados con la función armónica
$$
 h(P,Q)=P-Q+1
$$
en el orden débil $P\ge Q$, matando al primer cruce. La densidad en una ventana $[0,U]$ respecto de los dos relojes libres es $h(P(U),Q(U)){\bf1}_{P\ge Q\ {\rm en}\ [0,U]}$. En efecto el proceso detenido de la brecha más uno es una martingala de media uno, por la igualdad de tasas, y es cero al ser matado. Se definen dos caras en torno a cero, tomando $A(0)=C(0-)=0$, $C(0)=-1$. Las relaciones en tiempo creciente desde cero son
$$
 \begin{array}{ll}
 P^-(u)=A(0)-A((-u)-), & Q^-(u)=C((-u)-)-C(0-),\\
 P^+(u)=C(0)-C(u),     & Q^+(u)=A(u)-A(0).
 \end{array}                                                      \tag{10}
$$
En $u=0$ se parte de los valores cero, respetando el lado correspondiente. El máximo de $A+C$ es cero, su último cruce está en $0-$. Se añade una banda $B$ independiente. Se calcula (4) en $[-U,U]^2$, conservando $|x-y|\le R$, con $s=0$. Escribimos $\mathbb E_\infty$ para esta ley y $Z^U$ para el resultado.

Fijemos $U_\infty=\ell^N$ con $N$ suficientemente grande para todas las cajas consideradas. Definimos
$$
 z_{r,\lambda_0}(\lambda)=\mathbb E_\infty Z^{U_\infty},
 \qquad z_r(\lambda)=z_{r,\lambda}(\lambda).
$$
Probaremos (2) también con $z_{r,\lambda_0}(\lambda)$ para todo traslado admitido en §2.

### Momentos y retorno en la ley de referencia

Se tienen, para $w_r\le U\le U'\le U_\infty$,
$$
 \mathbb E_\infty |Z^U|\le C_\epsilon\ell^\epsilon g,\qquad
 \mathbb E_\infty |Z^{U'}-Z^U|\le
 C_\epsilon\ell^\epsilon g\,s_r/\sqrt U .                        \tag{11}
$$
La segunda desigualdad para $U\le4R$ usa la primera y absorbe un logaritmo. Para probarlas, los incrementos de cada reloj hasta $U_\infty$ se apartan de $\mu$ veces la longitud $u$ en $\le K(1+\sqrt u)$, salvo fallo de potencia arbitraria, por Chernoff en malla, monotonía y el segundo momento polinómico de la densidad armónica. La concentración en $B$ se usa en toda la ventana por unión polinómica. Se deduce (6) como en §2, pues $|\mu-\mu_0|\le C/s_r$. En la malla de paso $w_r$ el valor de la brecha $h$ en la punta inicial de toda celda candidata es por tanto $\le K s_r$.

Para la brecha estricta, que es un paseo simétrico continuo en tiempo transformado por $h$, la probabilidad de ir de $d\ge1$ a $e\ge1$ en duración $u>0$ es
$$
 \frac ed\frac2\pi\int_0^\pi e^{-2\mu u(1-\cos t)}
                         \sin(dt)\sin(et)\,dt
 \ \le\ C e^2(1+u)^{-3/2}.
$$
Se obtiene por reflexión en cero del paseo libre e inversión de su función característica. La cota usa $1-\cos t\ge 2t^2/\pi^2$ y $|\sin(kt)|\le k t$. Tras $j$ pasos de malla la probabilidad de brecha $\le K s_r$, desde cualquier estado, es a lo sumo $\min(1,K' j^{-3/2})$ para $j\ge1$. La suma desde $j\ge U/(3w_r)$ es $\le K''s_r/\sqrt U$ para $U\ge4R$. Iterando la propiedad de Markov en tiempos ordenados y sumando los incrementos de índices se obtienen momentos polilogarítmicos de todo orden para la cuenta de las celdas. Se repite la prueba de (9) en la banda independiente. El cambio del óptimo exige una celda candidata con $|x|\ge U-R$ en la ventana mayor. Esto da (11).

### Densidad de un prefijo de dos puentes

Un par de puentes de Poisson desde $(0,0)$ hasta $(a,b)$ en tiempo $V$ con $a\ge b$, condicionado a orden débil, se compara en $[0,U]$ con la ley armónica de (10). Suponemos $U,V$ crecientes como potencia, $U\le V\ell^{-\rho}$ y
$$
 |a-\mu V|+|b-\mu V|\le K\sqrt V.
$$
En prefijos con extremo $(i,j)$ a distancia $\le K'\sqrt U$ de $(\mu U,\mu U)$ la densidad es
$$
 1+O_{\log}(\sqrt{U/V}).                                         \tag{12}
$$
Las colas excluidas cuestan cualquier potencia eligiendo $K'$ suficiente en ambas leyes. Para la armónica se usa la densidad anterior y para los puentes la concentración binomial y la probabilidad de orden $\ge1/(a+1)$ por reflexión. En efecto la media binomial de la primera coordenada es $a U/V=\mu U+O_{\log}(U/\sqrt V)$ y análogamente para la segunda.

Escribamos $p_t(n)$ para la masa de Poisson de media $\mu t$, $d=i-j+1$, $e=a-b+1$, $z=b-i-1$. El cociente buscado es
$$
 \frac{p_{V-U}(a-i)p_{V-U}(b-j)}{p_V(a)p_V(b)}
 \frac{1-\prod_{l=1}^d(z+l)/(z+e+l)}{d e/(a+1)}.
$$
El producto se obtiene por reflexión de los dos procesos desplazando la coordenada superior una unidad para usar orden estricto. En la ventana total la probabilidad de orden es $e/(a+1)$. Para $U/V$ pequeño todos los argumentos son no negativos. Cada cociente de masas en el primer factor es $1+O_{\log}(\sqrt{U/V})$ por Stirling, pues los desplazamientos centrados cambian en $O_{\log}(\sqrt U)$, con términos de resto $O_{\log}(V^{-1/2})$. Para el numerador de la segunda fracción, la suma de $e/(z+e+l)$ es $de/(\mu(V-U))$ con error relativo $O_{\log}(V^{-1/2})$. El error cuadrático en esa suma aporta error relativo $O_{\log}(\sqrt{U/V})$, incluso si alguna de las dos brechas es uno. Queda (12).

Sean ahora dos pares independientes de estos puentes con datos admisibles, las caras construidas por (10) y la banda independiente. Se denota su esperanza por $\mathbb E_{\rm p}$. Para $V\ge w_r\ell^{3\rho}$, $U_*=V\ell^{-\rho}$,
$$
 \left|\mathbb E_{\rm p} Z^{U_*}- z_{r,\lambda_0}(\lambda)\right|
 \le C_{\epsilon,\rho}\ell^{\epsilon+\rho/2}g\,s_r/\sqrt V.        \tag{13}
$$
En efecto se empieza en $U_0=w_r\ell^\rho$ y se duplica el radio hasta $U_*$ truncando el último paso. Para el término inicial se usa (12) a radio $U_0$ y la primera de (11). Para cada diferencia se usa (12) en el radio mayor y la segunda de (11) en el menor. El precio es $O_{\log}(\ell^{\epsilon/2} g\,s_r/\sqrt V)$ por diferencia. El radio final se compara con $U_\infty$ por (11). Se paga cualquier excepción por el tope polinómico de la regla. Esta suma usa independencia de la banda bajo ambas leyes e invariancia por traslación. En particular no se reemplaza una probabilidad de fallo por una cota para un producto de variables dependientes.
## 4. Lo que se revela en la caja reducida

Tomamos $w_r\ell^{3\rho}\le V\le w_m\ell^{-\rho}$, con $\rho$ suficientemente pequeño frente a $\gamma'$. Se usa la inversión de [04, §3] en las dos caras de la caja reducida. Sea $\mathcal D_V$ el dato de los relojes expulsados, los terminales intermedios, los perfiles $A,C$ en el exterior de $(s-V,s+V)$, su altura en ambos lados de $s$, el tiempo $s$ y los relojes de las caras fuera del intervalo físico usado por la caja reducida en cada una. Es el exterior de $[0,T']$ en la cara izquierda y el exterior de $[V_0,T]$ en la derecha, en tiempos originales. Se incluyen las banderas de falta de espacio, en cuyo caso se revelan las caras completas sólo si no hay espacio para **ninguno** de los radios. Para evitar cualquier ambigüedad se descarta desde el inicio el evento de falta de espacio para el mayor radio, de probabilidad de potencia arbitraria, medible en $s$. En las restantes realizaciones $\mathcal D_W\subset\mathcal D_V$ si $W\ge V$. La banda es independiente de todos estos datos.

Se marca la caída de $C$ en $s$ en la densidad de tiempos de salto, como en [04, §3]. Aparte del orden respecto de los pisos en cada cara, la condición de último máximo sólo exige los dos órdenes débiles de (10) en el interior, pues la unidad en $C$ reserva la desigualdad estricta a la derecha. La parte exterior de esa condición está decidida. Los dos semiejes hasta $V$ son por tanto dos pares de puentes independientes condicionados a sus órdenes y pisos. La operación de fijar $s$ con la caída marcada no pondera los puentes por la longitud de una meseta. En efecto para cada realización con el máximo interior hay una única caída elegible y se integra su tiempo con medida de Lebesgue. La inversión es biyectiva y preserva la densidad de tiempos y la medida de conteo de los terminales, como se demuestra en [04, §3].

Decimos que $V$ es bueno si se cumplen los siguientes tests de $\mathcal D_V$.

1. Las cuatro puntas de los incrementos a distancia $V$ satisfacen las hipótesis de (12). Se fijan polilogaritmos suficientemente grandes. Esto falla con probabilidad de potencia arbitraria por (MC3), pues
$$
 \sqrt V\,|\theta^{-1/2}-\lambda^{-1/2}|
 \le C m^{1/3}r^{2/3}/M\le C .
$$
2. Las cuerdas en ambos lados de cada primera línea están al menos $\Lambda^{C_2}\sqrt V$ encima de los pisos respectivos, con $C_2$ grande fijo. Se usan las alturas en los lados correctos de la caída. Al retirar los pisos en estos datos se cambia la ley condicional en variación total de orden menor que cualquier potencia. En efecto por Chernoff y malla, los cuatro puentes ordinarios se apartan de sus cuerdas en menos de esa cantidad con ese error. Los dos condicionamientos de orden cuestan como mucho un factor polinómico por la fórmula de §3.
3. Se cumple (F) de [04, §3] para el prefijo de $f$ filas hasta $l=f-m$ con el radio temporal $V$. Se toma $B_V=K\sqrt V$ dominando la desviación de cuerda en (MC3). Cuando $Y$ sólo usa relojes se puede conservar el mismo test.

Por [04, §3] si se cumple el último test y la realización es regular, todos los relojes hasta $l$ y el prefijo canónico hasta el corte $l$ son los mismos para **cualquier** salida de $A$ en $[s-V,s+V]$. En detalle, se puede retirar del ínfimo de inversión de $A_l$ toda esa ventana. En el test de cruce óptimo desde $l$ mediante
$$
 A_l(z)+L_{R_{l+1:f}}(z,u)=A(u),\qquad z\le u\le x
$$
también se retira la ventana por la desigualdad estricta de (F) y no expansividad, para cualquier salida $x$ en ella. El conjunto de posibilidades de $z$ así determinado fija el último cruce de $l$ y sus lados. Se invierten las filas anteriores y se aplica herencia. Por tanto hay un $Y_V$ legible en $\mathcal D_V$, $|Y_V|\le1$, que coincide con $Y$ si la entrada en $B$ está en esa ventana y se cumple la regularidad en el test. Se puede construir evaluando el test en el prefijo recuperado con salida $s-$, y tomando cero ante cualquier dato inválido. Las marcas de las primeras $l$ filas en $[T',T]$ también fueron reveladas. No se condicionan los puentes a la regularidad interior.

### Fallo de los tests y retorno conjunto

Sea $\mathcal B_V$ el evento de que el radio no sea bueno. Salvo sucesos de potencia arbitraria está contenido en la unión de:
* una brecha de primera a segunda línea de alguna cara $\le K\sqrt V$ en $s$, por (MC3) si falla la separación de pisos,
* dos cadenas en la caja reducida de déficit $\le b_V=K\sqrt V$ disjuntas en marcas en el tercio medio de las $m$ filas antes del corte $f$.

La segunda implicación es la construcción de la fila duplicada de [04, §3] en el fallo de (F). En esa construcción se pegan ambas cadenas con un sufijo desde algún $u$ de la ventana. La pérdida $L^\circ-A(u)-C(u)$ relativa al libre reducido es $\le K\sqrt V$ por (MC3) y cancelación de tasas. El testigo no usa $B$.

Para todo radio admitido se tiene
$$
 \Pr(\mathcal B_V)\le K\sqrt V/s_m+O_A(\ell^{-A}).                 \tag{14}
$$
Para la brecha basta redondear $s$ en el corredor de largo $K w_M$ a la malla de paso $V$, usar (MC3) y la repulsión cúbica de [07, §3] en cada punta. El costo es $K(w_M/V)(\sqrt V/s_M)^3=K\sqrt V/s_M$. En el segundo caso por [08, §§2–4] hay una rival de la canónica separada en un corte de una malla de $O_{\log}(1)$ cortes en el tercio, a escala comparable con $m$. Los déficits cumplen $b_V/s_m\le K\ell^{-\rho/2}$. El costo por (4) de esa nota prueba (14).

Más precisamente para $w_r\ell^\delta\le a\le w_m$, con $\delta>0$ fijo,
$$
 \Pr(\mathcal B_V,\mathcal R(a))
 \le K\frac{s_r}{s_m}\left(1+\frac{\sqrt V}{\sqrt a}\right)
         +O_A(\ell^{-A}).                                         \tag{15}
$$
Si es pequeña la brecha en una de las caras, se aplica [08, (4)] en el propio corte $f$ a escala $h\asymp(a/\ell)^{3/2}$. El costo canónico es el indicador de esa brecha pequeña, que se lee en los relojes de esa cara y en el cruce conservado $s$. Su esperanza es $\le K\sqrt V/s_M$ por la prueba de (14). Se obtiene el segundo sumando.

Para el testigo de disjunción se usa la prueba de [04, (R3)], aquí sin la fila privada. En la rival de retorno, de déficit $\le u=K s_r$, se toman la última marca común con la canónica en las filas $\le f$ y la primera en las filas $>f$, con extremos ficticios admitidos. Si alguna queda a más de $m/100$ filas del corte, existe un bloque de altura comparable con $m$ y a distancia comparable de $f$ sin marcas comunes. Se usa [08, §§2–4] con déficit $u$ en una malla en ese bloque, olvidando el otro testigo. Hay espacio por los dos márgenes, reduciendo la constante $1/100$ según $c_0$ si es necesario. Se obtiene costo $K s_r/s_m$. Si ambas están cerca, en la vecindad de ese radio se lee la posibilidad de sustituir el arco entre dos marcas canónicas con pérdida $\le u$ y cruce a distancia al menos $a$ de $s$. El propio $s$ es la primera marca canónica tras $f$ con el lado de corte y se ve en la vecindad por la segunda ancla. Se aceptan cualesquiera anclas allí. Este test es necesario porque el déficit de la sustitución es a lo sumo el total, y es suficiente para $\mathcal R(a)$ por prolongación canónica. En la malla del tercio de las $m$ filas se cobra este indicador en la cara que contiene la vecindad. Se usa [08, (4)] con déficit $b_V$ y media del indicador a lo sumo la de (8). Esto da $K(\sqrt V/s_m)(s_r/\sqrt a)$ y termina (15). En particular no se ha multiplicado por independencia una cota de retorno y otra de disjunción.
## 5. Selección del radio y conclusión

Entre $V_{\rm min}=w_r\ell^{3\rho}$ y $V_{\rm max}=w_m\ell^{-\rho}$ tomamos una malla por factores $\le\ell^\rho$, de longitud acotada según $\rho$ y el grado polinómico de las alturas. Puede hacerse con $\rho<\gamma'/10$. Se elige el mayor radio bueno. El indicador $I_V$ de su elección es medible en $\mathcal D_V$ por anidamiento. Si ninguno es bueno, (9), la primera cota de (11) y (14) en el radio mínimo pagan una contribución a (2) de a lo sumo
$$
 C_{\epsilon',\rho}\ell^{\epsilon'+3\rho/2}g\,s_r/s_m
$$
más el error arbitrario. Esto vale con $z=z_{r,\lambda_0}(\lambda)$.

Para cada radio elegido sustituimos
$$
 I_V (Z-z)Y\quad\text{por}\quad I_V (Z^{U_*}-z)Y_V,
 \qquad U_*=V\ell^{-\rho}.
$$
En regularidad el cambio sólo es necesario si el cruce verdadero sale de $|x-s|<U_*/2$, lo cual implica $\mathcal R(U_*/2)$. En el radio mayor el costo por (8), (9), (11) es $\le C\ell^{\epsilon'}g\,s_r/\sqrt{U_*}$. En los otros radios se exige además $\mathcal B_W$ para el siguiente $W\le V\ell^\rho$. Por (15), (9), (11) cuesta $\le C\ell^{\epsilon'}g(s_r/s_m)(1+\sqrt{W/U_*})$. Se puede usar $\delta=\rho$ en las exigencias de (8) y (15). Ambas expresiones son $\le C\ell^{\epsilon'+\rho}g\,s_r/s_m$ con pérdidas logarítmicas absorbibles.

En el término restante se condiciona a $\mathcal D_V$ fijando $I_V Y_V$. Los pisos de los dos pares se pueden retirar en los datos buenos y se aplica (13). La cota es
$$
 C_{\epsilon',\rho}\ell^{\epsilon'+\rho/2}g\,
             (s_r/\sqrt V)\,\mathbb E I_V +O_A(\ell^{-A}).
$$
En la escala máxima se usa $\mathbb E I_V\le1$. En las demás se usa $\mathbb E I_V\le K\sqrt W/s_m+O_A(\ell^{-A})$ por (14). Sumando con $\rho,\epsilon'$ suficientemente pequeños en función de $\epsilon$, resulta (2). La cota (1) viene de (9) y (11). La elección del radio no utilizó la banda, ni el suceso de que los cruces del óptimo verdadero queden cerca del cruce reducido.

## 6. Variación de la media con la pendiente

Primero, para una misma $\lambda$ se pueden cambiar entre sí los traslados admitidos de §2 con error $O_A(\ell^{-A})$. En efecto se aplica (2), con $Y=1$, al mismo puntaje en el centro de una caja auxiliar determinista de altura $\lceil\ell^B\rceil$ con $m$ una fracción pequeña de esa altura. Se elige $B$ de modo que $g s_r/s_m$ sea menor que $\ell^{-A-2}$ y se usa $U_\infty$ mayor que $w_{\lceil\ell^B\rceil}$, sin variar la regla del puntaje ni su ancho $R$ entre las comparaciones. Las constantes en los logaritmos geométricos se adaptan a $B$. La potencia dos de $\Lambda$ en $R$ cubre (5) porque [08, (2)] allí sólo exige $O_A(\sqrt\Lambda)$ más una constante. La banda y la ley de referencia no cambian con la caja auxiliar. Si se usa otro horizonte todavía mayor, (11) controla el cambio.

Sea $\Delta=|\lambda-\lambda'|/\ell$. Para $r^{1/3}\Delta\ge 1$ basta (1). Si $r^{1/3}\Delta<1$ se toma un único traslado, por ejemplo $\lambda_0=\lambda$. En la ley de §3 sólo se cambia la tasa $\mu$ de los cuatro relojes en (10), pues la banda sigue teniendo tasa uno. En una ventana de radio $U$ el cociente de densidades es el usual de Poisson
$$
 \exp(-4(\mu'-\mu)U)\,(\mu'/\mu)^{N_U},
$$
donde $N_U$ es la suma de sus cuatro cuentas. Se cancelan los factores armónicos. En ambas leyes, fuera de una excepción de potencia arbitraria, $N_U$ está a distancia polilogarítmica en unidades $\sqrt U$ de su centro de Poisson. Como $|\mu'-\mu|\le C\Delta/\sqrt\ell$, si $\sqrt{U/\ell}\,\Delta\le\ell^{-\delta}$ el cociente difiere de uno en $\le K\sqrt{U/\ell}\,\Delta$ en ese rango, por desarrollo del logaritmo. En otro caso se usa la cota por suma de módulos con pérdida $\ell^\delta\sqrt{U/\ell}\,\Delta\ge1$.

Se telescopa desde $w_r$ hasta $U_\infty$ por duplicación. Al primer término se aplica la primera desigualdad de (11). A cada diferencia se aplica la segunda, en ambas leyes si se usó la cota trivial. Cada precio es así
$$
 \le C_{\epsilon',\delta}\ell^{\epsilon'+\delta}
                  g(s_r/\sqrt\ell)\,\Delta+O_A(\ell^{-A}).
$$
El número de precios es logarítmico. Cambiando el traslado de vuelta y ajustando potencias se obtiene (3).

**Aplicación a [10].** Con $Z=F_i$, $r=\lceil\ell^{3/2}\rceil$ y $g=q_r\ell^{-5/6}$, escribimos $\mu_r(\lambda)=z_r(\lambda)$. El centro
$$
 v_1(\lambda)=v(\lambda)+\mu_r(\lambda)/r                           \tag{16}
$$
es positivo para $\ell$ grande, pues $\kappa>0$ por [03, (13)] y $\ell|\mu_r|/r\le C_\epsilon\ell^{-5/6+\epsilon}$. Cumple [10, (V)] con $\xi=1$ por (3) y el módulo de $v$. En (2) basta tomar $m=\lceil\ell^2\rceil$ para obtener error $C_\epsilon\ell^\epsilon q_r/\ell$ por bloque. En esta elección $s_r/s_m\asymp\ell^{-1/6}$. El uso directo de una única ventana de puentes y un único radio de prefijo en [09] habría pagado por separado varias raíces de cocientes de escalas. Las dos sumas de diferencias y la selección del prefijo evitan esa pérdida.
