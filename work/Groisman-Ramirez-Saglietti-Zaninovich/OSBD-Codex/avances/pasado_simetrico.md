# La transición entre dos salidas y el pasado temporal

**Resultados parciales bajo (CU).** Seguimos [objetivo.md](objetivo.md) §§30–31 en la recta. Se trabaja en equilibrio a un instante ordinario, en un compacto interior de pendientes ampliado para los comparadores. Se obtiene decaimiento logarítmico para $P^m$ y se elimina la pérdida de una potencia pequeña en (PrediccionFuerte) para $K^m$. El criterio (DosSalidas) sigue abierto.

Sea $A$ la corriente en $-1$, con ley $\pi_r$ de sus incrementos hasta cero, y $N$ el reloj independiente de la fila cero. La salida $B$ es $U_N A$ reanclada en cero, de la misma ley. Con $f(x)=1+x^+$,
$$
 Kg(A)=\mathbb E_N g(B),\quad
 \phi(A)=\mathbb E_N f(\eta_0(0))-v(r),\quad
 b(A)=\mathbb E_N\eta_0(0)-r,\quad
 \eta_0=A-U_N A .
$$
La realización por [A] (Cola), su causalidad y su iteración con relojes independientes se explican en [prediccion_fila.md](prediccion_fila.md) §2. Escribimos
$$
 P=K^*K,\qquad
 \mathcal D(g)=\langle g,(I-P)g\rangle
            =\mathbb E\operatorname{Var}_N(g(B)\mid A).
$$
Usamos una potencia de presión $2<p\le3$ disponible localmente, con
$$
 \zeta=\frac{p-1}{2p},\qquad \xi=1-\zeta .
$$
[G] (Pol) da alguna elección con $\zeta>1/4$.

## 1. Predicción desde una configuración anterior sin pérdida en la potencia

Sean $\mathcal C_{-s}$ los gradientes de **todas** las filas al tiempo $-s$ y toda su historia anterior, incluyendo los relojes hasta ese instante. A futuro los relojes son independientes. Para $\psi(x)=x$ o $\psi=f$ y $1\le q<\infty$ se tiene
$$
 \boxed{\displaystyle
 \big\|\mathbb E[\psi(\eta_i(0))\mid\mathcal C_{-s}]
                      -\mathbb E\psi(\eta_i(0))\big\|_q
       \le C_q(1+s)^{-\zeta}.}
\tag{CorteTemporal}
$$
La constante es uniforme en $i$. La prueba usa comparaciones en una sucesión de losas que se acortan. Los errores en una losa se pagan con el ancho de dos comparadores **iniciados después de esa losa**.

Por traslación fijamos $i=0$. Iniciamos una segunda versión de pendiente $r$ en $-s$, independiente de $\mathcal C_{-s}$ y de todos los relojes. Compartimos los relojes posteriores con la primera. Basta acotar en norma $q$ la esperanza condicional del módulo de la diferencia de sus dos observaciones, porque la segunda es independiente de $\mathcal C_{-s}$. Para $s$ acotado usamos los momentos locales por [F] (EspP). Escribimos $c=v'(r)$ y elegimos $0<\epsilon<\xi$. Sea $L>1$ una razón de escalas grande y fija. Ponemos
$$
 s_j=sL^{-j},\quad t_j=-s_j,\quad k_j=L^{\epsilon j},
 \quad w_j=k_j s_j^\xi,\quad d_j=D k_j s_j^{-\zeta}.
$$
Tomamos $D$ grande según la constante inferior $\kappa$ de las secantes de $v'$ y luego $L$ grande según $D$ y la constante superior $\Gamma$. Sea $J$ el último entero $j\ge0$ para el que $d_j\le d_*$, con $d_*>0$ pequeño y fijo que permite los desplazamientos en el compacto ampliado. Se supone $s$ suficientemente grande para que exista. En particular $s_J\to\infty$ y $w_J\to\infty$, pues
$$
 L^J\asymp s^{\zeta/(\zeta+\epsilon)}.
$$
Para $0\le j\le J$ definimos $I_j$ como los sitios enteros a distancia a lo sumo $w_j$ de $-c s_j$. Cerramos con $t_{J+1}=0$ e $I_{J+1}=\{-1,0\}$.

En cada $t_j$ se inicia una nueva pareja **ordenada** de equilibrios de pendientes $r-d_j,r+d_j$, independiente de toda la construcción anterior y de los relojes. Se usa la ley conjunta de [A] y se comparten los relojes futuros de todas las versiones. Las comparaciones de cada pareja se mantienen entre sí, y sus márgenes esperados a tiempo cero son $2d_j$ para los gradientes y $v(r+d_j)-v(r-d_j)\le 2d_j$ para las tasas. Las alturas de cada versión pueden anclarse en cualquier sitio al iniciar.

En la losa $[t_j,t_{j+1}]$, de duración $u_j$, pedimos dos cosas.

1. Los gradientes de las dos versiones de pendiente $r$ sobre las aristas de $I_{j+1}$ quedan encerrados a tiempo $t_{j+1}$ por la nueva pareja $j$.
2. Para las dos versiones de pendiente $r$ y todas las parejas anteriores $a<j$, los orígenes de los caminos óptimos hacia los sitios de $I_{j+1}$ pertenecen a $I_j$. Sólo se mira el tramo de la losa.

Si $E_j$ es el fallo de alguna de las dos condiciones, se tiene para todo $M$ fijo
$$
 \mathbb P(E_j)\le C_M(1+j)\,k_j^{-M}.
\tag{FalloCorte}
$$
En efecto, en cada uno de los perfiles se aplica [G] (OriM), régimen de potencia, en los dos extremos de $I_{j+1}$. La desviación admitida en el origen es $w_j/8$ alrededor del sitio de llegada menos $u_j v'$ en su pendiente. El cociente entre ese umbral y $u_j^\xi$ es comparable a $k_j$, pues $s_j/2\le u_j\le s_j$. La cota se obtiene comparando los máximos de pendientes vecinas con tolerancia de orden $k_j^2s_j^{1/p}$ y absorbiendo las oscilaciones de la entrada en coronas de radios $2^l k_j s_j^\xi$ mediante [F] (EspP), como en [prediccion_fila.md](prediccion_fila.md) §3. Se usa la ley ordinaria de cada perfil al entrar en la losa e independencia de las marcas posteriores. Los orígenes extremos son monótonos por cruce de caminos.

Para la primera condición los centros en la nueva pareja se desplazan con respecto a los originales al menos $\kappa D w_j/2$, en sentidos opuestos. El diámetro de $I_{j+1}$ es a lo sumo $2w_j L^{-\xi+\epsilon}+2$. Tomando $\kappa D/2>4$, incluso usando extremos opuestos los orígenes de la pendiente mayor quedan a la izquierda de todos los originales y los de la menor a la derecha. El intercambio de colas al cruzarse los caminos da el orden pedido, como en §31.4 de [objetivo.md](objetivo.md). Para la segunda condición el cambio de centro en cualquier pareja anterior es a lo sumo
$$
 u_j\Gamma d_{j-1}\le\Gamma D L^{-\zeta-\epsilon}w_j \qquad(j\ge1).
$$
Elegimos $L$ de modo que $\Gamma D L^{-\zeta-\epsilon}+L^{-\xi+\epsilon}\le1/2$. El margen restante absorbe la tolerancia y los redondeos. Para $j=0$ sólo están las dos versiones originales en la segunda condición. Esto demuestra (FalloCorte) por unión, sin pedir independencia de los fallos.

Si no hay fallos desde $j$ hasta $J$, la pareja $j$ encierra a ambas versiones originales en el sitio cero final. En efecto, la primera condición inicia el orden y la segunda lo propaga en cada losa posterior. Para verificar la propagación basta considerar dos alturas $h^+,h^-$ tales que $h^+-h^-$ es no creciente en el intervalo de entrada. En dos sitios de salida consecutivos $x-1,x$, tomamos óptimos del signo $+$ hacia $x$ y del signo $-$ hacia $x-1$. Si se encuentran, se intercambian las colas. Si están separados, el origen de $+$ está a la derecha del de $-$, ambos en el intervalo de entrada. Utilizando en cada versión el camino completo de la otra, la suma de los valores con destinos intercambiados es al menos la suma anterior por la monotonía de $h^+-h^-$. En ambos casos el gradiente de $+$ es al menos el de $-$.

Denotemos por $W_j$ el ancho de las observaciones de la pareja $j$ al tiempo cero en el sitio cero, y por $X$ el módulo de la diferencia de las dos versiones de pendiente $r$ en ese observable. Por el último fallo,
$$
 X\le W_0+\sum_{j=1}^J\mathbf1_{E_{j-1}} W_j
                     +\mathbf1_{E_J} X .
$$
El indicador de $E_{j-1}$ está decidido en $t_j$ antes de iniciar la pareja $j$. Su ancho es independiente de esa historia y de $\mathcal C_{-s}$ en conjunto. Después de condicionar en $\mathcal C_{-s}$ y tomar la norma $q$, el término de índice $j\ge1$ cuesta a lo sumo
$$
 2d_j\,\mathbb P(E_{j-1})^{1/q}
 \le C_{M,q}s^{-\zeta} L^{j(\epsilon+\zeta)}
          (1+j)^{1/q}L^{-(j-1)\epsilon M/q}.
$$
La serie converge para $M$ grande. El resto cuesta a lo sumo $\|X\|_{2q}\mathbb P(E_J)^{1/(2q)}$, que es $O_q(s^{-\zeta})$ aumentando $M$ y usando la estimación de $L^J$. Se prueba (CorteTemporal).

## 2. Dos aplicaciones a la corriente ordinaria

Escribimos $\mathcal A_{-s}$ para los incrementos de $A$ hasta $-s$. Tanto para $\chi=\phi$ como para $\chi=b$,
$$
 \boxed{\displaystyle
 \|\mathbb E[\chi(A)\mid\mathcal A_{-s}]\|_q\le C_q(1+s)^{-\zeta},
 \qquad
 \|K^m\chi\|_q\le C_q(1+m)^{-\zeta}.}
\tag{DosPredicciones}
$$
La primera se sigue por torre de (CorteTemporal) con $i=0$, pues $\mathcal A_{-s}\subset\mathcal C_{-s}$ y la fila cero es una transición de reloj independiente dada $A$.

Para la segunda se usa $s=m/4$ y la observación en la fila $m$. En la losa $[-s,0]$ sustituimos los relojes de las filas negativas por relojes auxiliares independientes, conservando la configuración inicial y todos los relojes en las filas no negativas. El cambio afecta al gradiente consultado sólo si existe una cadena cronológica de al menos $m$ marcas en filas sucesivas $0,\ldots,m-1$. Su probabilidad es a lo sumo $\mathbb P(\operatorname{Pois}(s)\ge m)$ por independencia de las esperas. Los momentos de orden $2q$ controlan en norma $q$ el error exponencial. Dadas $\mathcal C_{-s}$ y la corriente $A$ original hasta cero, los relojes nuevos y los no negativos de la losa son independientes de estos datos por unilateralidad. La esperanza de la observación modificada dados esos datos coincide con la esperanza de la original dada $\mathcal C_{-s}$. Aplicamos (CorteTemporal), proyectamos en $A$ y sumamos el error de sustitución. Para la observación original esa última proyección centrada es $K^m\chi$ por (Cola).


## 3. Separación de características al predecir desde una sola fila

La primera estimación de (DosPredicciones) mejora si usamos la geometría de esa observación. Para $q<\infty$, $q\ge1$, se cumple
$$
 \boxed{\displaystyle
 \|\mathbb E[\chi(A)\mid\mathcal A_{-s}]\|_q
      \le C_q(1+s)^{-\zeta/\xi}
      = C_q(1+s)^{-(p-1)/(p+1)}\qquad (\chi=\phi,b).}
\tag{PasadoFila}
$$
La causa es la separación espacial $cs$ entre las características de las dos observaciones a un mismo tiempo anterior. Se usa una variante de [G] §12 que permite tests no acotados en la fila antigua. La dificultad para la segunda norma es retener una ganancia de orden $u^{-\zeta}$ al pagar un error raro de desacoplamiento en una losa de duración $u$.

Escribimos $Y=\psi(\eta_0(0))-\mathbb E\psi(\eta_0(0))$, con las opciones de §1. Sea $Z$ una función de los incrementos de la fila $-1$ hasta $-s$, de norma $q'$ a lo sumo uno, donde $1/q+1/q'=1$. Por torre y dualidad basta acotar $\mathbb E[YZ]$. Suponemos $s$ grande. Tomamos $T=2^J s\asymp s^{1/\xi}$ con $T\le s^{1/\xi}$. En $[-T,-s]$ separamos los relojes según la frontera determinista
$$
 \text{izquierda en el tiempo }z
       =\{i\in\mathbb Z:\ i\le cz+cs/2\},
$$
con el resto a la derecha. Fijamos dos colecciones independientes de relojes auxiliares, independientes del sistema.

Para $u=2^j s$, $0\le j\le J$, construimos dos versiones a partir de la misma historia verdadera hasta $-u$. En $(-u,-s]$, la primera sustituye sólo los relojes **a la derecha** por la primera colección auxiliar. Se continúa con los verdaderos desde $-s$ y se llama $Y_u$ a la observación centrada en $(0,0)$. La segunda sustituye sólo los relojes **a la izquierda** por la segunda colección y da $Z_u$, la función del pasado de la fila $-1$ hasta $-s$. Cada versión tiene la ley correcta. Los relojes utilizados en las dos desde $-u$ son independientes entre sí y de la historia común. En particular $Y_s=Y$, $Z_s=Z$ y
$$
 |\mathbb E[Y_T Z_T]|\le C_q T^{-\zeta}
$$
por (CorteTemporal), condicionando en la historia a $-T$ y en los relojes que dieron $Z_T$.

Para cada $u>s$ de la lista probaremos, con $M$ fijo tan grande como se desee,
$$
 |\mathbb E[Y_{u/2}Z_{u/2}-Y_u Z_u]|
   \le C_{M,q}\left\{u^{-\zeta}(u^\xi/s)^M+s^{-M}\right\}.
\tag{PasoFila}
$$
Entonces basta sumar en $u$ con $M\xi>\zeta$ y $M$ grande. La parte geométrica cuesta $O_q(T^{-\zeta})$, la otra $O_{M,q}(s^{-M}\log s)$.

**El cambio de la historia observada.** Se tiene para todo $l$ fijo
$$
 \mathbb P(Z_{u/2}\ne Z_u)\le C_l(u^\xi/s)^l .
$$
En cada ambiente para $Z$ tomamos un óptimo desde el perfil al tiempo $-u$ hasta la fila $-1$ al tiempo $-s$. Por [G] (TubM) permanece a distancia a lo sumo $cs/8$ de $-1+c(z+s)$ salvo el error indicado. Está por tanto estrictamente a la derecha de la frontera durante todo el viaje. Recordemos que (TubM) se deduce de (OriM) aplicándola en las celdas diádicas, con tolerancias proporcionales a $s 2^{-a/4}$ en el nivel $a$ y malla de llegada de esa separación en un radio $O(s)$. La razón de tolerancia a anchura natural es de orden al menos $(s/u^\xi)2^{a(\xi-1/4)}$, que paga por unión las $O(2^{5a/4})$ consultas por nivel. Entre los últimos nodos de distancia temporal menor que dos se usa la monotonía del camino. Si $s/u^\xi$ está acotado basta ampliar la constante.

Un óptimo a la derecha para ese destino da en el mismo ambiente uno a la derecha para la fila $-1$ a **cada tiempo anterior** de $[-u,-s]$. En efecto, al terminar el camino más temprano su sitio está débilmente a la derecha del camino largo, pues éste sólo avanza. Hasta el último encuentro puede sustituirse el prefijo del temprano por el del largo, que también es óptimo para el sitio y tiempo del encuentro. Desde allí se queda a la derecha por planaridad. Si no se encuentran ya vale el orden. Se puede aplicar a tiempos racionales y a los extremos, que bastan por continuidad a derecha. En cada uno de los dos ambientes esos óptimos son admisibles en el otro con el mismo valor, pues las alturas iniciales y los relojes a la derecha son comunes. Así coinciden las historias de incrementos enteras en el éxito. Para las alturas de la losa se usa la misma ancla a tiempo $-u$.

Los relojes de $Y_{u/2}$ después de $-u/2$ son independientes conjuntamente de las historias hasta $-u/2$ y de los relojes posteriores utilizados para $Z_{u/2},Z_u$. Por (CorteTemporal) el predictor de $Y_{u/2}$ dados todos esos datos tiene norma $2q$ a lo sumo $C_q u^{-\zeta}$. Usando Hölder con exponentes $2q,q',2q$ para el predictor, $|Z_{u/2}|+|Z_u|$ y el indicador de cambio, se obtiene
$$
 |\mathbb E[Y_{u/2}(Z_{u/2}-Z_u)]|
       \le C_{M,q}u^{-\zeta}(u^\xi/s)^M .
$$

**El cambio de la observación final.** Para tratar $\mathbb E[(Y_{u/2}-Y_u) Z_u]$ las dos versiones de $Y$ usan relojes distintos sólo en la derecha de la losa $(-u,-u/2]$. Esas marcas no llegan normalmente al destino final. Para poder aplicar (CorteTemporal) en el fallo se detecta la primera pérdida de igualdad de gradientes en intervalos sucesivos.

Sean $u_a=2^{-a}u$ para $0\le a\le j$, así que $u_j=s$. A tiempo $-u_a$ usamos los intervalos de sitios $I_a$ centrados en $-cu_a$ y de radios
$$
 b_a=cs/4-\sum_{l=1}^a \delta_l,\qquad
 \delta_l=\alpha s\,2^{-l/4},\qquad
 \sum_{l\ge1}\delta_l<cs/8 .
$$
Aquí $\alpha>0$ es uniforme en el compacto. Sea $F_a$ el primer desacuerdo de los gradientes de las dos versiones en las aristas internas de $I_a$, habiendo acuerdo en todos los intervalos previos. En $I_0$ hay acuerdo seguro. Para $1\le a\le j$,
$$
 \mathbb P(F_a)
       \le C_l (u^\xi/s)^l 2^{-a(\xi-1/4)l}.
\tag{DesacuerdoFila}
$$
Para $a=1$ usamos (TubM) en ambos extremos de $I_1$ en los dos ambientes, con tolerancia $\delta_1/2$. Los caminos permanecen a la izquierda de la frontera y arrancan en $I_0$. Para cualquier sitio intermedio puede elegirse un óptimo entre los extremos por planaridad, intercambiando prefijos en encuentros. En particular basta para el confinamiento por la derecha tomar el extremo derecho e intercambiar el prefijo hasta el último encuentro si hace falta. Las alturas iniciales son idénticas y los relojes utilizados son comunes, de modo que se obtienen los mismos valores. Para $a>1$ sólo se necesita (OriM) en los dos extremos con tolerancia $\delta_a/2$. Todos los óptimos arrancan en $I_{a-1}$ por monotonía, los relojes de las dos versiones son los mismos y las alturas iniciales difieren allí en una constante si no hubo fallos. Se conserva entonces la igualdad de gradientes. La razón $\delta_a/u_a^\xi=\alpha(s/u^\xi)2^{a(\xi-1/4)}$ da (DesacuerdoFila), ajustando las constantes para las primeras celdas.

El evento $F_a$ está decidido en $-u_a$. Los relojes comunes de ambas versiones de $Y$ desde allí son independientes conjuntamente de los datos anteriores y de los relojes que faltan para $Z_u$. Esta independencia se usa para cada $a$ determinista. Así las predicciones de ambas observaciones centradas dados esos datos tienen norma $2q$ a lo sumo $C_q u_a^{-\zeta}$ por (CorteTemporal). Hölder como antes da
$$
 \sum_{a=1}^j
 |\mathbb E[(Y_{u/2}-Y_u)Z_u\mathbf1_{F_a}]|
 \le C_q\sum_{a=1}^j u_a^{-\zeta}\mathbb P(F_a)^{1/(2q)}
 \le C_{M,q} u^{-\zeta}(u^\xi/s)^M .
$$
Se toma $l$ suficientemente grande para sumar la serie y para el exponente $M$, usando que $u^\xi/s\le1$. En el acuerdo final en $I_j$ a tiempo $-s$ sólo puede diferir la observación si algún óptimo hacia $-1,0$ de una de las dos versiones se origina fuera de $I_j$. Su radio es al menos $cs/8$ y (OriM) da probabilidad $O_l(s^{-\zeta l})$. Esta vez usamos directamente los momentos de orden $2q$ de las observaciones para pagar $O_{M,q}(s^{-M})$. Esto termina (PasoFila) y demuestra (PasadoFila).


## 4. Consecuencias para la cadena de dos salidas

Sea $\Pi_s$ la proyección en los incrementos hasta $-s$ de la corriente, sin el valor anclado en $-s$. Para toda $g\in L^2(\pi_r)$ se tiene
$$
 \|(I-\Pi_s)g\|_2^2\le e^s\mathcal D(g),\qquad
 \|P^m(I-\Pi_s)\|_{2\to2}\le
      \min\{1,e^{s/2}(2m+1)^{-1/2}\}.
\tag{SilencioExacto}
$$
Para verificar la primera, dados $A$ y $N$ hasta $-s$ junto con el resto de **la entrada** hasta cero, sea $X=g(B)$ y $x$ el valor de $g$ en la extensión constante del pasado de $B$ desde $-s$ hasta cero, reanclada. Se tiene $X=x$ con probabilidad condicional al menos $e^{-s}$ por ausencia de marcas. Se puede usar cualquier versión ordinaria de $g$ porque el argumento extendido tiene la ley condicionada a dicho silencio. Por Cauchy–Schwarz en el complementario, el cuadrado de la media condicional de $X-x$ es a lo sumo $1-e^{-s}$ veces su segundo momento condicional. La varianza condicional de $X$ domina entonces $e^{-s}$ veces ese segundo momento. Al promediar, el costo en varianza es a lo sumo $\mathcal D(g)$ y el predictor $x$ es medible en la información de $\Pi_s$. Esto prueba la primera desigualdad. Para la segunda se aplica a $P^m g$, se usa $\sup_{0\le z\le1}(1-z)z^{2m}\le1/(2m+1)$ y se toman adjuntos.

Por (PasadoFila) y (SilencioExacto) con $s=\frac12\log(1+m)$ se deduce
$$
 \boxed{\displaystyle
 \|P^m\phi\|_2+\|P^m b\|_2\le
      C(\log(2+m))^{-(p-1)/(p+1)} .}
\tag{DosSalidasMejorado}
$$
Para $p>2$ el exponente del logaritmo es estrictamente mayor que $1/3$. La conclusión para $K^m$ en (DosPredicciones) también mejora (PrediccionFuerte) de [objetivo.md](objetivo.md) §31.4, al alcanzar $\zeta$ en toda norma $q<\infty$.

Además $P^m g\to\pi_rg$ en segunda norma para toda $g$ de esa clase $L^2$. En efecto por (SilencioExacto) basta verificar $\Pi_s g\to\pi_rg$. Los incrementos tempranos son medibles en los relojes de todas las filas hasta $-s$ por la construcción de [A] como función del pasado. Las proyecciones sobre esos relojes convergen a la media, pues cualquier variable de segunda norma de los relojes hasta cero se aproxima en esa norma con variables de ventanas temporales acotadas, independientes de los relojes anteriores. Esta prueba cualitativa usa la construcción de [A] y la estructura de la transición.

## 5. Una cota puntual para dos observaciones

El argumento de las dos características también controla un producto centrado sin perder una potencia al tratar los fallos. Para $\psi,\widetilde\psi$ elegidas entre la identidad y $f$, y para $d,s\ge0$ con $d$ entero,
$$
 \boxed{\displaystyle
 |\operatorname{Cov}(\psi(\eta_0(0)),
                \widetilde\psi(\eta_d(-s)))|
      \le C(1+s+d)^{-2\zeta/\xi}.}
\tag{DosPuntos}
$$
Los dos casos $d=0$ y $s=0$ corresponden a correlaciones temporales en un sitio y espaciales a tiempo fijo. Para $d$ negativo no se afirma uniformidad en el régimen característico $d\approx-cs$.

**Prueba.** Sea $R=d+cs$, comparable a $d+s$ en el compacto, y supongámoslo grande. Las dos características son $x_1(z)=cz$ y $x_2(z)=cz+R$ para tiempos anteriores a $-s$. Partimos de $u_0=4(1+d+s)$ y duplicamos hasta el último $T\le R^{1/\xi}$, de modo que $T\asymp R^{1/\xi}$. Repetimos la construcción de §3 con frontera $cz+R/2$. La variable $Y_u$ usa la versión de la izquierda hasta $-s$ y de allí sigue con los relojes verdaderos. La variable $Z_u$ es ahora la observación centrada en $(d,-s)$ en la versión de la derecha. Para $u=T$ los futuros desde $-T$ son independientes dadas las historias previas, y ambas duraciones son comparables a $T$. Por (CorteTemporal) y Cauchy–Schwarz,
$$
 |\mathbb E[Y_T Z_T]|\le C T^{-2\zeta}.
$$
Para $u=u_0$ el cambio respecto del producto verdadero cuesta $O_M(R^{-M})$ por (TubM) y Hölder. En efecto basta que hacia ambos pares de sitios vecinos, en los ambientes originales y modificados, los óptimos se aparten a lo sumo $R/8$ de su característica en la duración correspondiente. La razón a la anchura natural es al menos una constante por $R^{1-\xi}$.

En cada comparación de $u$ con $u/2\ge u_0$ se usa la descomposición
$$
 Y_{u/2}Z_{u/2}-Y_u Z_u
    =(Y_{u/2}-Y_u)Z_u +Y_{u/2}(Z_{u/2}-Z_u).
$$
En los dos sumandos los relojes posteriores a $-u/2$ de la variable que cambia son comunes entre sus dos versiones y disjuntos de los usados por la otra variable. Para la que cambia se observa el primer desacuerdo entre sus versiones en los tiempos $-u_a$, $u_a=2^{-a}u$ hasta $u_a=u_0$, en intervalos centrados en su propia característica con radios
$$
 R/4-\sum_{l=1}^a\alpha R\,2^{-l/4}\ge R/8 .
$$
Como en (DesacuerdoFila), la probabilidad del primer desacuerdo en ese paso es a lo sumo $C_l (u^\xi/R)^l 2^{-a(\xi-1/4)l}$. En la primera losa el paso para la variable de la derecha usa el extremo izquierdo para quedarse a la derecha de la frontera. Las dos observaciones están todavía en el futuro de $-u_a$ a distancias entre $3u_a/4$ y $u_a$. Por independencia de sus relojes posteriores, dados todos los datos hasta el corte, el producto condicional se factoriza en los dos predictores, uno de ellos una diferencia. Por (CorteTemporal) cada predictor tiene cuarta norma $O(u_a^{-\zeta})$. Por tanto el costo del primer desacuerdo es a lo sumo $C u_a^{-2\zeta}$ veces la raíz de su probabilidad. Si aún hay acuerdo a $-u_0$, una diferencia final requiere un origen a distancia al menos $R/8-O(1)$ de la característica, de costo $O_M(R^{-M})$ por (OriM) y Hölder. El costo total del paso es así
$$
 C_M\left(u^{-2\zeta}(u^\xi/R)^M + R^{-M}\right)
$$
tomando $l$ suficientemente grande. Al sumar sobre $u$ con $M\xi>2\zeta$ y $M$ grande se obtiene (DosPuntos).

**Aplicación a la tasa proyectada.** Con $\chi,\widetilde\chi$ elegidas entre $b,\phi$ y $\theta_{-s}$ la traslación hacia el pasado con reanclaje,
$$
 |\mathbb E[\chi(A)\widetilde\chi(\theta_{-s}A)]|
        \le C(1+s)^{-2(p-1)/(p+1)} .
\tag{DosTasas}
$$
En efecto en (DosPuntos) con $d=0$ basta restar la covarianza condicional media dado $A$. Para verla exponencialmente pequeña se sustituye la observación a tiempo cero por la calculada desde gradiente cero en $-s$. El error tiene segunda norma exponencial por el argumento de §30.1 de [objetivo.md](objetivo.md), pues la actividad de la fila supera el conteo de marcas por una cantidad lineal salvo probabilidad exponencial por [G] (LinQ), $v>1$ y las colas locales. Ninguna rama vertical inicial es entonces maximizadora. La observación modificada es independiente de la de tiempo $-s$ dada la entrada y el resto se controla por Cauchy–Schwarz. Para las dos tasas esto es también [G] (SumQ).

Bajo una potencia previa $p<3$, el exponente en (DosTasas) aún es menor que uno. Para $p=3$ el mayorante puntual es del orden armónico. No queda demostrada una cota uniforme de las sumas de covarianzas, ni la tasa polinómica en $m$ para $P^m\phi$ de (DosSalidas).


## 6. Una obstrucción para la desigualdad de borrado aplicada a todas las funciones

La constante óptima de (SilencioExacto) tiene al menos crecimiento polinómico. Para $T$ grande definamos, sobre la ley ordinaria del pasado,
$$
 G_T(A)=\frac1T\int_0^T
       \{A(-u)-A(-2T-u)-2Tv\}\,du .
$$
Para cada $\delta\in(0,1/\xi-1)$ fijo se tiene, con $a=\zeta/\xi$,
$$
 \boxed{\displaystyle
 \mathcal D(G_T)\le C/T,\qquad
 \|(I-\Pi_{4T})G_T\|_2^2\ge c_\delta T^{a-\delta}.}
\tag{RuidoMinimo}
$$
En consecuencia en una desigualdad $\|(I-\Pi_s)g\|_2^2\le C (1+s)^\beta\mathcal D(g)$ válida para toda función del pasado sería necesario $\beta\ge1+a=1/\xi$. En particular $P$ carece de brecha espectral en las funciones centradas. El exponente inferior se obtiene por inserciones en un conjunto de relojes que sólo influye apreciablemente en una de las dos ventanas.

Para la primera estimación basta la misma prueba de (RuidoEscala) de [objetivo.md](objetivo.md) §31.1. Dados los incrementos de la entrada, al pasar a la salida cambia el integrando por $\eta_0(-2T-u)-\eta_0(-u)$. La covarianza condicional de dos evaluaciones de $\eta_0$ en módulo y en media se acota exponencialmente en la diferencia de tiempos. Se reinicia la evaluación posterior en el tiempo anterior con gradiente cero, como al final de §5. Cada promedio tiene así varianza condicional media $O(1/T)$.

Para la segunda realizamos la corriente de prueba en el sitio cero por traslación y tomamos $n=T^{1/\xi-\delta}$, de modo que $n^\xi/T=T^{-\delta\xi}$ y $n/T\to\infty$. Anclamos la altura en el sitio cero al tiempo $-n$. En la medida producto de conteo de filas y Lebesgue de tiempos, sea
$$
 \mathcal T=\{(i,z):-n<z\le-4T,\ |i-c(z+T/2)|\le 3cT/4\}.
$$
Denotemos por $S$ la cantidad de marcas en $\mathcal T$ menos su media. Entonces $\mathbb E S^2=|\mathcal T|\asymp nT$. Para cada $0\le u\le T$,
$$
 \mathbb E[S h_0(-u)]
   =\int_{\mathcal T}\mathbb E[h_0^{+e}(-u)-h_0(-u)]\,de
   \ \ge\ (n-4T)(1-O_M(T^{-M})) .
\tag{MarcaTubo}
$$
El símbolo $+e$ aquí indica únicamente la inserción de una marca en $e$. La fórmula se obtiene condicionando en el perfil al inicio, independiente de las marcas de la losa, y aplicando Mecke. Las alturas tienen momentos polinómicos en $n$, por los incrementos en intervalos unitarios, y la variación por inserción está acotada por la ganancia en el sitio de la marca. Para el minorante tomamos un óptimo hacia la observación a tiempo $-u$. En casi todo tiempo durante su recorrido se le puede agregar una marca en el sitio que ocupa y cobrar una unidad adicional sin alterar el resto del camino. El tiempo de permanencia en $\mathcal T$ da así un minorante de la integral de ganancias, que son no negativas también fuera del camino. Por [G] (TubM), salvo probabilidad $O_M(T^{-M})$ para cualquier $M$ fijo, el óptimo permanece a distancia menor que $cT/8$ de $c(z+u)$. En la losa de interés queda dentro del conjunto, ya que $|u-T/2|\le T/2$. Se usa $n^\xi/T=T^{-\delta\xi}$ y la constante puede depender de $\delta,M$.

En cambio, uniformemente en $0\le u\le T$,
$$
 |\mathbb E[S h_0(-2T-u)]|+
 |\mathbb E[S (\Pi_{4T}G_T)(A)]|=O_M(T^{-M}) .
\tag{LejosTubo}
$$
Sustituimos en el ambiente todas las marcas de $\mathcal T$ por otras independientes. Las variables sustituidas son independientes de $S$. Para la altura a $-2T-u$, la característica $c(z+2T+u)$ está a la derecha del borde del conjunto por al menos $3cT/4$. Los óptimos de los dos ambientes no usan $\mathcal T$ salvo el error de (TubM), de orden arbitrario, y en el éxito las alturas coinciden. El mismo argumento hacia el sitio cero a $-4T$ y el intercambio de prefijos de §3 dan igualdad de las dos historias de incrementos completas hasta $-4T$, salvo el mismo tipo de error. Por tanto también coinciden los dos valores de la función de la historia que representa $\Pi_{4T}G_T$. Para aplicar Hölder bastan las cuartas normas de las alturas, de orden $O(n)$, y del predictor, de orden $O(T)$ por contracción. Con la segunda norma de $S$ y la probabilidad de error de orden arbitrario se obtiene (LejosTubo).

Integrando (MarcaTubo) y usando (LejosTubo) queda
$$
 \mathbb E[S (I-\Pi_{4T})G_T]\ge n/2
$$
para $T$ grande. Cauchy–Schwarz da el minorante de orden $n/T=T^{a-\delta}$ y prueba (RuidoMinimo).

El mismo argumento da por separado, para $m$ entero grande,
$$
 \operatorname{Var}(h_0(0)-h_0(-m))\ge c_\delta m^{a-\delta},
 \qquad
 \operatorname{Var}(h_0(0)-h_m(0))\ge c_\delta m^{a-\delta}.
\tag{DosVarianciasMinimas}
$$
Se toma $n=m^{1/\xi-\delta}$, se conserva el intervalo $(-n,-4m]$ y se usa la franja $|i-cz|\le cm/4$. El primer extremo de cada diferencia es el de (MarcaTubo) con $u=0$. Las características del segundo extremo distan respectivamente $cm$ y $m$ de la central. En el segundo caso las alturas poseen también cuarta norma $O(n)$ en el mismo anclaje, sumando las normas locales en el intervalo de $m$ sitios a la norma del incremento temporal. No se requiere proyectar para estos dos minorantes. Ninguno alcanza una cota lineal en $m$.


## 7. Dos intervalos de una misma corriente en el fallo de presión

En esta sección $2<p\le3$ es la potencia **puesta a prueba**. No se la supone disponible. Para $T\ge1$, $0<\epsilon\le1/4$ y la corriente anclada $A$ en un sitio ordinario definimos
$$
 g_{T,\epsilon}(A)=\frac1{\epsilon T}\int_0^{\epsilon T}
 \{A(-u)-A(-T+u)-v(T-2u)\}\,du .
$$
La proyección $\Pi_T$ conserva todos los incrementos de esa fila hasta $-T$ inclusive. Se tiene $\mathcal D(g_{T,\epsilon})\le C/(\epsilon T)$ por la misma prueba que en §6.

**Proposición.** Si falla la potencia $p$ en un compacto interior, a lo largo de una selección de [I] (RecBi) existen $A_*>1$, $h_*>0$, $\pi_*,c_*>0$ fijos tales que, para toda constante $A_0\ge A_*$ y todo $0<\epsilon\le\min(1/4,h_*/A_0)$, con $T=A_0R$, para índices suficientemente grandes se cumple
$$
 \boxed{\displaystyle
 \inf_{V\ \mathrm{medible\ en\ el\ pasado\ hasta}\ -T}
     \mathbb P\{|g_{T,\epsilon}(A)-V|\ge c_* H\}\ge\pi_* .}
\tag{Impredecible}
$$
Por tanto
$$
 \|(I-\Pi_T)g_{T,\epsilon}\|_2\ge c_*\sqrt{\pi_*}\,H,
 \qquad \frac{H}{T^{2/(p+1)}}
             =A_0^{-2/(p+1)}m^{1/(p+1)}\longrightarrow\infty ,
\tag{DosIntervalos}
$$
donde $m=\Delta_b(\rho)/b^p$. Se fijan $A_0,\epsilon$ antes de avanzar en los índices. También se puede tomar $T$ diádico entre $A_0R$ y $2A_0R$ eligiendo $\epsilon\le h_*/(2A_0)$. La pendiente $\rho$ puede variar con el índice en un compacto interior ampliado.

### 7.1. Escalas y alturas que se separan

En [I] §7 se toma una potencia previa $p_0>2$ por [G] (Pol), reducida a $p_0<p$ si hay fallo. Se escoge $2<p_-<p_0$ y un máximo de la razón ponderada de presión en la ampliación interior. El máximo diverge porque cada par que supera una cota fija conserva el peso de escala uno al bajar suficientemente el corte inferior. Se obtienen $b\downarrow0$ a lo largo de una subsucesión, $m\to\infty$, $H=1/b$, $t=H^p/m$, $R=\sqrt{tH}=o(t)$, $c=v'(\rho)$. En particular $t\ge c_1 H^{p_0}$. El margen de pendientes de (RecBi) es al menos una constante por $b^{1/10^8}$. Contiene todos los desplazamientos de orden $O(R/t)$ que se usan a constantes fijas. La cota de presión a parámetro $a$ en ese margen es $2ma^p$ para $a\ge b$ y $2mb^{p-p_-}a^{p_-}$ para $a<b$.

Usamos la excursión de [auditoria_vacio.md](auditoria_vacio.md) §3 con esta selección. Para $\tau,z,\pi>0$ fijos, $S=\tau t$ y cierto $n=cS+O(R)$ entero determinista,
$$
 \mathbb P\!\left\{H_{-S,0}(-n,0)+\rho n-Sv\ge zH\right\}\ge\pi.
\tag{AltaIntervalos}
$$
Recordemos por qué se conserva la prueba al cambiar de selección. Sólo se requieren la cota $2ma^p$ por arriba de $b$, la cota lineal $2mb^{p-1}a$ por debajo y margen para pendientes a distancia $O(R/t)$ y para [F] (Pu). El nuevo margen supera también el exigido por (Pu) a duraciones proporcionales a $t$. A tiempo $Dt$ la suma en bloques de tamaño $\lceil R\rceil$ de las medias exponenciales a parámetro $b$ de los máximos inclinados es al menos $e^D$ por composición de losas independientes. Las cotas en $2b$ y a pendientes $\rho\pm H/R$ acotan los segundos momentos por $C e^{CD}$ y las colas de las medias por $Ce^{CD-|j|}$ en el índice $j$ del bloque, prolongando desde el destino elegido a uno fijo por un puente de duración $t$. Con $D$ grande fijo se obtiene una excedencia de $H$ con probabilidad positiva en un par de bloques a distancia $O_D(R)$ de la característica. Se subdividen ambos en intervalos de longitud $\lceil\eta^{2/3}R\rceil$ y se conectan las dos puntas del par seleccionado con puentes independientes de duración $\eta t$. Su coste es $O(\eta^{1/3}H)$ con probabilidad condicional al menos $1/2$ por (Pu) y recentrado de la parábola. Se toma $\eta$ pequeño fijo antes de avanzar en la selección. Sólo se usa $H^+$ para los momentos y se cuenta la falta de acceso como fallo del puente.

Fijamos la fila de observación en cero y usamos un ancla común en $(-n,-S)$. Para el equilibrio ordinario sea
$$
 Y=h_0(0)-h_{-n}(-S)+\rho n-Sv .
$$
Por (AltaIntervalos) el suceso $Y\ge zH$ tiene probabilidad al menos $\pi$ dada la historia hasta $-S$. Además $\mathbb P(Y\le zH/2)\ge d_*>0$. En efecto $\mathbb E Y=0$ y $\|Y^-\|_2\le C H$ por [I] (PuBi) en acceso, y en falta de acceso por el candidato vertical desde la fila cero, independencia del perfil de inicio, los momentos locales y la cola exponencial de falta de acceso. De ahí $0\ge(z/2)(1-d)-C\sqrt d$ con $d=\mathbb P(Y\le zH/2)$. En dos versiones que comparten la historia hasta $-S$ y tienen relojes posteriores independientes, se obtiene
$$
 \mathbb P(Y^{(1)}\ge zH,\ Y^{(2)}\le zH/2)\ \ge\ \pi d_* .
\tag{DosValores}
$$

### 7.2. Acoplamiento con historias de corriente iguales

Conservamos la versión 1. Formamos una versión 3 con el mismo pasado común y, para $-S<w\le0$, los relojes de la versión 2 en las filas
$$
                      i\le cw+cT/2,
$$
y los de la versión 1 en el resto. Cada versión tiene la ley ordinaria. La frontera se elige determinísticamente y $T/S\to0$.

Por [I] (TubBi) aplicado en los ambientes 2 y 3 al sitio cero a tiempo cero con duración $S$, salvo un error tan pequeño como se quiera tomando $A_*$ grande, se tiene
$$
                         Y^{(3)}=Y^{(2)} .
$$
En efecto en ambos ambientes los óptimos permanecen a distancia menor que $cT/4$ de $cw$, de modo que cada uno es admisible en el otro con el mismo valor. Para los ambientes 1 y 3 aplicamos (TubBi) al destino en la fila cero a tiempo $-T+\epsilon T$ y duración $S-T+\epsilon T$. Ahora la característica es $cw+c(1-\epsilon)T$, al menos $cT/4$ a la derecha de la frontera. Con tolerancia $cT/8$ los óptimos se quedan estrictamente a la derecha. Por el intercambio de prefijos de §3 en cada ambiente existe entonces para cada tiempo anterior en la misma fila un óptimo estrictamente a la derecha. Se compara en ambos sentidos usando las mismas alturas a $-S$. Se obtiene, salvo un error igualmente pequeño,
$$
 h^{(1)}_0(w)=h^{(3)}_0(w)\qquad (-S\le w\le -T+\epsilon T).
\tag{ViejaIntervalos}
$$
Con el pasado compartido, los incrementos hasta $-T$ coinciden exactamente, junto con toda la ventana temprana de alturas. La coincidencia de los incrementos se entiende sin conservar un valor anclado al futuro de $-T$.

Para precisar la uniformidad de (TubBi), ambas duraciones están entre $\tau t/2$ y $\tau t$ para el índice grande, con $R_u\le C_\tau R$ en [I] (EscBi). Allí se controlan los orígenes a radio $D R_u$ salvo probabilidad $C_qD^{-q}$, por [I] (EspBi), el déficit del puente y la penalización de dos pendientes a distancia $B_u/R_u$ en coronas. En cada subdivisión diádica de la duración en celdas de longitud $w=u2^{-j}\ge\sqrt u$ se usan tolerancias proporcionales a $D R_u 2^{-j/4}$, dominando una constante por $D R_w2^{(2/3-1/4)j}$. La suma sobre $2^j$ celdas y $O(2^{j/4})$ puntos por celda converge al aumentar el orden de la cota, y entre los últimos nodos el coste por monotonía es $O(\sqrt u)=o(R_u)$. En todo el argumento las duraciones superan el umbral $b^{-1/1000}$ de [I] §7, y la pendiente permanece en el margen de (RecBi). Así sólo se usa la estimación del récord en cuatro observaciones deterministas, sin condicionar en (DosValores). Fijamos $A_*$ de modo que el coste conjunto de las excepciones sea menor que $\pi d_*/4$.

### 7.3. Promedio reciente y conclusión

Para $0<h\le1$ fijo y $0\le u\le h R$ se tiene en cada versión
$$
 \mathbb E|h_0(-u)-h_0(0)+uv|\le C\sqrt h\,H .
\tag{CortaIntervalos}
$$
En efecto comparamos las dos observaciones con la misma altura posterior en tiempo $l=h^{3/2}t$ y sitio $\lfloor cl\rfloor$. Los dos incrementos centrados tienen media cero. Sus déficits se controlan por [I] (PuBi) desde los dos sitios de origen temporal a duraciones $l,l+u$ y desplazamientos a distancia $\le1+hR$ de los característicos. Se tiene $u/l\to0$ uniformemente a $h$ fijo, $B_l\le h^{1/2}H$ por (EscBi) y $R_l\ge h^{9/8}R$ por la cota cruda de esa fórmula. Para que la constante no crezca al bajar $h$, se ajusta la pendiente a cada velocidad exacta por (CU). Su variación es $O((1+hR)/l)$, en el margen del récord a $h$ fijo. Al volver al centrado original se paga a lo sumo $C(1+hR)^2/l=O(\sqrt h\,H)$ por la parábola superior. En la excepción de acceso se procede como para $Y$ y se usa la cola exponencial. El control de la primera norma es el doble del de la parte negativa por media cero, y restando los incrementos queda (CortaIntervalos).

Para $\epsilon T\le h_*R$ aplicamos (CortaIntervalos) a $h=h_*$ e integramos en $u$. Por Markov, al tomar $h_*$ pequeño fijo, con error a lo sumo $\pi d_*/4$ los dos promedios recientes centrados de las versiones 1 y 3 difieren de las alturas a tiempo cero en a lo sumo $zH/8$ cada uno. Con (DosValores) y (ViejaIntervalos), con probabilidad al menos $\pi d_*/2$ tenemos simultáneamente
$$
 \left.A^{(1)}\right|_{\le -T}=\left.A^{(3)}\right|_{\le -T}
 \quad\text{en incrementos},\qquad
 g_{T,\epsilon}(A^{(1)})-g_{T,\epsilon}(A^{(3)})\ge zH/4 .
$$
Cualquier predictor medible en el pasado indicado toma el mismo valor en ambas muestras sobre ese suceso. Al menos uno de sus errores tiene módulo $\ge zH/8$. Por igualdad de leyes marginales se obtiene (Impredecible) con $c_*=z/8$ y $\pi_*=\pi d_*/4$. La prueba no requiere independencia condicional de las dos salidas en el evento de acuerdo.

**Alcance.** En el fallo se sigue
$$
 \frac{\|(I-\Pi_T)g_{T,\epsilon}\|_2^2}
      {T^{1+4/(p+1)}\mathcal D(g_{T,\epsilon})}\longrightarrow\infty .
\tag{CostoDosIntervalos}
$$
Así bastaría para la potencia $p$ una desigualdad de borrado con exponente $1+4/(p+1)$ sólo en estas diferencias, para todo $\epsilon$ fijo suficientemente pequeño y $T$ diádico. La cota de dicho cociente en esas diferencias no se ha probado bajo (CU). En particular, una estimación para todas las funciones con exponente $1/\xi=2p/(p+1)$ sería más fuerte de lo requerido cuando $p\le3$.


## 8. Una cota de todo orden para las pérdidas de marcas en la recta

Damos una alternativa al uso de (Mascara) en [objetivo.md](objetivo.md) §32.1. La cota se aplica simultáneamente a todos los caminos en un rectángulo. Usa los testigos de [palm_unidades.md](palm_unidades.md) §2 bajo (CU), sin la potencia $p$ que se intenta demostrar.

Sea $n\ge1$. En un rectángulo determinista de $O(n)$ sitios y duración $O(n)$ en un equilibrio ordinario, miramos las marcas de los relojes. Para una marca $e=(i,t)$ llamamos $F_e=1+\eta_i(t-)^+$ a la ganancia local. Una cadena es una sucesión de marcas de avance de un camino dirigido, es decir, las filas de esas marcas son consecutivas en orden de tiempo estrictamente creciente. Se acepta empezar y terminar en cualquier punto del rectángulo. Para todo $l,q\ge1$ finitos se tiene
$$
 \boxed{\displaystyle
 \left\|\sup_{\text{cadenas}}\ \sum_{e\text{ de la cadena}}F_e^l
                                      \right\|_q\le C_{l,q} n.}
\tag{CostoCadena}
$$
Las marcas verticales están excluidas de esta suma. Para una altura $Y$ de un extremo fijo desde el perfil al inicio de la losa con ancla fija, sea $p_e$ su pérdida al suprimir una marca individual de la losa. Se sigue para cualquier región del rectángulo anterior a la observación, incluyendo todo el rectángulo si corresponde,
$$
 \boxed{\displaystyle
 \left\|\sum_{e\text{ en la región}}p_e^l\right\|_q\le C_{l,q} n .}
\tag{BorrarCadena}
$$

**Testigos en una celda temporal.** Para $z$ entero suficientemente grande, en un sitio $i$ y una celda de tiempos $(b,b+1]$ con $b$ entero, la existencia de una marca $e$ con $F_e>z$ implica, salvo nulidad, alguno de los eventos $E_{i,b,h}(z)$, $h\ge0$, con
$$
 \mathbb P(E_{i,b,h}(z))\le C e^{-c_1 z2^h},
 \qquad
 E_{i,b,h}(z)\ \text{medible en los relojes de }
              (b-CzL^{h+1},b+1] .
\tag{TestigoCelda}
$$
Aquí $L$ es fijo. Para precisar el paso, en un tiempo determinista se usa el testigo de gradiente en un sitio con umbral $z-1$, horizonte inicial $C_0(z-1)$ y los sucesivos horizontes de razón $L$ de (Orden) en la nota citada. El testigo inicial usa [C] (Gauss) en los dos extremos y pendientes auxiliares fijas. En los enlaces la desviación de pendiente se multiplica por $\vartheta$ en cada nivel con $L\vartheta^4\ge2$. El coste de fallo del enlace $h$ está acotado por $C(1+z L^h)^2\exp(-c_2 z 2^h)$, que admite el mayorante indicado, absorbiendo prefactores. Se incluye el fallo inicial junto con el primer enlace. La inclusión en la unión para el equilibrio en los relojes dados usa el paso al límite de (Local) de esa nota. Para el gradiente izquierdo de una marca se toman los mismos testigos estrictamente anteriores a ella. La fórmula de Mecke en el sitio y la celda transfiere tanto la inclusión casi segura como el mayorante, contando las marcas testigo en la celda de longitud uno. No se requiere independencia en el espacio.

**Conteo.** Fijados $z,h$ y $k\ge1$, para cada $(i,b)$ intersecamos $E_{i,b,h}(z)$ con la existencia en esa celda temporal de una cadena de $k$ avances cuya primera marca esté en el sitio $i$. Llamemos $p_{z,h,k}$ a un mayorante uniforme de esas probabilidades. La cadena requiere $k$ primeras esperas sucesivas con suma a lo sumo uno. Por tanto se puede tomar
$$
 p_{z,h,k}\le C\min(e^{-c_1z2^h},e^{-k})\le C'e^{-c_3(z2^h+k)} .
$$
Los eventos conjuntos siguen siendo medibles en la losa de (TestigoCelda). A cada marca grande asignamos el primer testigo disponible. Si una cadena tiene en una celda temporal al menos $k$ marcas con $F_e>z$ asignadas a $h$, en el sitio de la primera de éstas se cumple el evento conjunto, pues también hay $k$ avances consecutivos dentro de la celda a partir de esa marca.

Tomemos $D_h=\lceil CzL^{h+1}\rceil+3$ con la constante de (TestigoCelda). Para cada residuo de $b$ módulo $D_h$ los eventos de distintas celdas temporales son independientes por disjunción de los relojes. La probabilidad de que haya $j$ celdas distintas crecientes en ese residuo y sitios estrictamente crecientes con los correspondientes eventos conjuntos es a lo sumo
$$
 \binom{\lceil Cn\rceil}{j}^2 p_{z,h,k}^{\,j}
        \le (C' n^2p_{z,h,k}/j^2)^j.
$$
Se pueden ampliar el rectángulo y las constantes para cubrir las celdas de los extremos. Para $q\ge2$ la máxima cantidad de tales celdas tiene norma $q$ a lo sumo $C_q n p_{z,h,k}^{1/q}$, tomando además $p_{z,h,k}\le1$. En efecto si $x=C'n^2p_{z,h,k}\ge1/2$, se suma la cola desde $j\ge2\sqrt x$ usando $4^{-j}$ y se paga $O_q(\sqrt x)$ en norma. Si $x<1/2$ se suma desde uno con $x^j$ y se paga $O_q(x^{1/q})$.

En una cadena dirigida los sitios de las marcas que se usan en tiempos cada vez mayores son estrictamente crecientes. Sumando las normas anteriores en los residuos y en $k$ se mayoriza por $C_q n D_h\sum_{k\ge1}p_{z,h,k}^{1/q}$ la norma $q$ del máximo número de marcas de la cadena con amplitud mayor que $z$ y testigo $h$. La suma en $z,h$ con factor adicional $C_l z^{l-1}$ es $O_{q,l}(n)$ por el decaimiento conjunto. El aporte de las amplitudes acotadas cuesta $O(n)$ por la longitud espacial del rectángulo. Esto prueba (CostoCadena), usando la segunda norma para $q<2$.

**Supresiones.** Fijemos un óptimo hacia $Y$. Si no cobra una marca, su supresión no cambia el valor por monotonía y por el uso del mismo camino. En una marca que cobra sin avanzar la pérdida es a lo sumo uno, pues puede quedarse y seguir el resto de la trayectoria. En una marca que usa para avanzar es a lo sumo $F_e$, por contracción de la evolución en altura después de esa actualización. Los avances dentro del rectángulo forman una cadena por monotonía en espacio y tiempo. La cantidad de marcas totales cobradas en el rectángulo tiene norma $O_q(n)$ incluso para un camino elegido mirando los relojes. En efecto, desde cada sitio inicial hay a lo sumo $2^j$ palabras para $j$ decisiones de cobrar en el propio sitio o en el siguiente. Para cada palabra se puede tomar sucesivamente la primera marca de la fila indicada y las esperas son exponenciales independientes de tasa uno. La unión sobre $O(n)$ sitios y las palabras cuesta a lo sumo $Cn2^j\mathbb P(\operatorname{Pois}(Cn)\ge j)$, sumable exponencialmente desde $j\ge C_1 n$ con $C_1$ grande. Se permite entrar desde el sitio inmediatamente a la izquierda del rectángulo. Esto demuestra (BorrarCadena).

**Aplicación.** En (DosVarianciasMinimas) se puede poner $\delta=0$. En efecto, para la segunda altura $Y$ de cada diferencia, por Mecke y (BorrarCadena) con $q=2$,
$$
 0\le\mathbb E[S Y]=\mathbb E\sum_{e\in\mathcal T}p_e
 \le Cn\sqrt{\mathbb P(\text{algún óptimo hacia }Y
                         \text{ cobra una marca en }\mathcal T)} .
$$
Tomamos $n=\epsilon_0 m^{1/\xi}$ con $\epsilon_0>0$ fijo pequeño y usamos la franja $|i-cz|\le cm/4$ de §6. El rectángulo que la contiene tiene dimensiones $O(n)$ con constantes independientes de $\epsilon_0$ una vez que $n$ supera las duraciones locales. Para la primera altura, el razonamiento de (MarcaTubo) da un minorante de $3n/4$ al tomar $\epsilon_0$ pequeño y luego la escala grande, pues la tolerancia respecto de la anchura natural es una constante por $\epsilon_0^{-\xi}$. Para la segunda altura la probabilidad anterior se hace arbitrariamente pequeña por la misma elección usando (TubM). Tomamos $\epsilon_0$ tan pequeño que ese aporte sea a lo sumo $n/4$. Cauchy–Schwarz prueba el minorante de orden $m^{\zeta/\xi}$ para las varianzas espaciales y temporales. Esta prueba sin pérdida se refiere a las alturas ordinarias. No se ha aplicado (BorrarCadena) a una proyección que dependa de la historia completa.


## 9. Criterio exacto a partir de (DosIntervalos)

La energía de §7 también tiene un minorante. Sea $w=\epsilon T\ge1$ y $S_N=N(-w,0]-w$ para el reloj de la salida $B$. Como el segundo intervalo es anterior, insertar una marca a tiempo $z\in(-w,0]$ sólo modifica el primer promedio del funcional de incrementos. Se pueden usar las alturas sin reanclar. El cambio es no negativo y vale al menos uno en cada instante $y$ desde la inserción hasta la siguiente marca del sitio. Por Mecke
$$
 \mathbb E[S_N g_{T,\epsilon}(B)]
 \ge \frac1w\int_{-w}^0\int_z^0 e^{-(y-z)}\,dy\,dz
      =1-\frac{1-e^{-w}}w\ge e^{-1}.
$$
Dado que $S_N$ es independiente de la entrada y centrado de varianza $w$, resulta
$$
 \frac{e^{-2}}{\epsilon T}\le\mathcal D(g_{T,\epsilon})
                 \le\frac C{\epsilon T}.
\tag{EnergiaIntervalos}
$$

Por tanto, bajo (CU) y localmente en la pendiente, la potencia $2<p\le3$ de presión equivale a que para cada $\epsilon$ fijo suficientemente pequeño y todo $T$ diádico con $\epsilon T\ge1$ se tenga
$$
 \boxed{\displaystyle
 \|(I-\Pi_T)g_{T,\epsilon}\|_2^2
       \le C_{\epsilon} T^{1+4/(p+1)}\mathcal D(g_{T,\epsilon}).}
\tag{BorradoIntervalos}
$$
Para la necesidad la potencia da $\|g_{T,\epsilon}\|_2\le C T^{2/(p+1)}$. En cada incremento temporal de duración $s\in[T/2,T]$ se resta la altura al inicio en la fila a distancia $\lfloor cs\rfloor$ a izquierda, con los centrados correspondientes. La parte característica tiene segunda norma $O(T^{1/p})$ por el argumento de [objetivo.md](objetivo.md) §25.3, y el bloque espacial cuesta $O(T^{2/(p+1)})$ por [F] (EspP). Minkowski y la primera desigualdad de (EnergiaIntervalos) dan el resultado. La suficiencia es (CostoDosIntervalos). En lugar de exigir la cota para cada $\epsilon$ pequeño basta una sucesión fija tendiendo a cero, pues en §7 sólo se necesita un valor una vez fijado $A_*$. La equivalencia es local, de modo que se aplica la hipótesis en el compacto ampliado de la selección.


## 10. Basta cualquier proporción fija de promedio

La restricción $\epsilon\le h_*/A_0$ en §7 se puede eliminar. En particular en (BorradoIntervalos) basta **una sola** elección de $\epsilon\in(0,1/4]$, por ejemplo $\epsilon=1/8$. El argumento usa asociación para la parte del intervalo reciente donde no disponemos de estabilidad punto a punto.

Conservamos las versiones 1 y 3 de §7, con $A_0$ grande fijo por elegir, $T\in[A_0R,2A_0R]$. Sean
$$
 \Delta(w)=h_0^{(1)}(-w)-h_0^{(3)}(-w),\qquad
 U=\frac1{\epsilon T}\int_0^{\epsilon T}\Delta(w)\,dw,\qquad
 D=\mathbf1_{\{Y^{(1)}\ge zH\}}-\mathbf1_{\{Y^{(3)}\ge zH\}} .
$$
Se tiene, con constantes independientes de $A_0,\epsilon$ para índices suficientemente avanzados,
$$
 \|\Delta(w)\|_2\le C H\quad (0\le w\le T),
 \qquad
 \mathbb E[D\Delta(0)]\ge c_2 H.
\tag{InicioAsociado}
$$
Para la norma, se resta de ambas alturas la misma altura inicial a tiempo $-S$ en la fila $-\lfloor c(S-w)\rfloor$ y se centra. Por [I] (CarBi) los dos términos restantes tienen segunda norma $O(H)$ uniformemente en $w$, porque $S-w\in[S/2,S]$ y $B_{S-w}\le C_\tau H$. Recordemos que (CarBi) usa para el déficit el puente de esa duración y para el exceso las dos rectas con perturbación de pendiente $B_{S-w}/R_{S-w}$. En cada corona de radio $2^j R_{S-w}$ se resta al menos $2^j B_{S-w}$ a la oscilación inicial, de norma de orden $k$ a lo sumo $C_k 2^{2j/3} B_{S-w}$ por (EspBi) a la escala mayor. El exceso se suma en segunda norma tomando $k$ grande. Para el producto en cero se usa que $D\Delta(0)\ge0$ y en el suceso de (DosValores) con $Y^{(3)}=Y^{(2)}$ se tiene $D\Delta(0)\ge zH/2$. Esto da el minorante por §7.2.

Dadas la historia común a $-S$ y las marcas comunes a la derecha de la frontera, las dos versiones son independientes e idénticas en distribución. Los indicadores y las alturas son crecientes en las marcas del lado izquierdo. Por asociación de Poisson,
$$
                      \mathbb E[D\Delta(w)]\ge0
                     \qquad (0\le w\le\epsilon T).
$$
En efecto la media condicional es dos veces la covarianza condicional de las dos funciones crecientes en una de las versiones. Se puede truncar a conos finitos por la cadena de acceso y pasar a las alturas reales con los momentos locales, como en [objetivo.md](objetivo.md) §25.1. Para $0\le w\le h_*R$ el minorante se mejora a $c_2H/2$ por (CortaIntervalos), tomando $h_*$ pequeño. Por tanto
$$
 \mathbb E[DU]\ge
 (c_2H/2)\min\{1,h_* R/(\epsilon T)\}\ge c_3 H/A_0 .
$$

Sea $E$ el suceso (ViejaIntervalos). Para todo $l$ fijo su complementario tiene probabilidad a lo sumo $C_l A_0^{-l}$ al avanzar en la sucesión por (TubBi) con tolerancia $cT/8$. Por (InicioAsociado), $\|U\|_2\le C H$. Elegimos $l>2$ y después $A_0$ suficientemente grande para que
$$
 \mathbb E[DU\mathbf1_E]\ge c_3 H/(2A_0) .
$$
Esta elección se puede hacer uniforme en $\epsilon\le1/4$. En $E$ la diferencia de los dos funcionales $g_{T,\epsilon}$ es exactamente $U$ y coincide el pasado de los predictores. Si el error del mismo predictor $V$ es a lo sumo $b_* H$ en cada una de las dos muestras, en $E$ vale $|U|\le2b_*H$. Llamando $p_*=\mathbb P(|g_{T,\epsilon}-V|>b_* H)$ en la ley ordinaria, Cauchy–Schwarz da
$$
 c_3/(2A_0)\le 2b_*+C\sqrt{2p_*}.
$$
Se toma $b_*=c_3/(8A_0)$. Esto prueba (Impredecible) para toda proporción fija en el intervalo declarado, con un $A_0$ elegido suficientemente grande y constantes que pueden depender de él. En este argumento se puede incluso dejar variar la proporción con el índice, con $0<\epsilon\le1/4$. Para la aplicación a (CostoDosIntervalos) se conserva una proporción fija positiva por el factor en (EnergiaIntervalos).

