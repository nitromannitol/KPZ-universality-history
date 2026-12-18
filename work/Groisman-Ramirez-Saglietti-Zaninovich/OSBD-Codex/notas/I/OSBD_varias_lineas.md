# OSBD a densidad fija

Varias líneas y el costo de separar óptimos

**Nota de trabajo · 12 de diciembre de 2026**

**Pregunta.** En OSBD con desplazamiento $\lfloor cT\rfloor$, $0<c<1$, ¿cómo se puede estudiar la pérdida $G_T$ por exigir que dos puentes vecinos sean disjuntos? ¿Qué papel juega esa pérdida en la estimación cúbica de la presión dinámica?

**Una reducción a dos equilibrios ordinarios.** Acoplemos los gradientes estacionarios de pendientes $\rho$ y $\rho+\delta$ con los mismos relojes de Poisson del pasado. Desde un sitio fijo, midamos la distancia hasta la primera discrepancia,

$$
J_\delta=\inf\{j\ge1:\eta_j^{\rho+\delta}>\eta_j^\rho\}.
$$

Suponiendo curvatura bilateral uniforme (CU), localmente en el intervalo de pendientes se tiene

$$
\boxed{\begin{aligned}
P(b,\rho)-bv(\rho)=O(b^3)
&\iff \{\delta^2 J_\delta\}_{\delta\downarrow0}
\text{ es ajustada}\\
&\iff \mathbb{P}(J_\delta>n)\le C e^{-c_1 n\delta^2}.
\end{aligned}}
$$

Basta un cuantil alto fijo. También sirve el tiempo hasta la primera marca en una fila prefijada en la que los dos aumentos de altura difieran. Estos criterios se prueban en (Vacio) y (TiempoV). En (PrimV) se compara ese tiempo con la distancia hacia la izquierda dividida por $v'(\rho)$, con error relativo que tiende a cero en cada $L^q$ finito.

**La segunda línea.** El costo $G_T$ se calcula con una variable por arista y tiempo constante por marca. Su versión de equilibrio para pendientes distintas es una espera $Q^\delta$. Si la presión excede la escala cúbica, esa espera llega a ser grande con probabilidad positiva incluso después de multiplicar por $\delta$. Al comparar con una pendiente algo más alejada se fuerza una ventana larga sin discrepancias. Ésta es la dirección difícil de la equivalencia.

**Otras consecuencias.** La dinámica se extiende a cualquier número finito de líneas y admite intercambios de pendientes que satisfacen la relación de trenza. El número de líneas accesibles tiene una ley de percolación de último paso exponencial. Para los premios se obtiene una fórmula de presión para el evento de pérdida exactamente cero y una cota inferior de tiempo finito.

**Estado de la prueba.** Las reducciones usan los lemas indicados de las notas [A] a [H]. La estimación crítica de $J_\delta$ y la verificación de (CU) en OSBD siguen abiertas. La ley de Tracy–Widom que se identifica concierne al número de líneas accesibles. La ley límite de la altura en dirección macroscópica sigue abierta.

**Guía de lectura.** Las secciones 2 y 3 contienen las identidades de tiempo finito. La sección 4 construye la pérdida estacionaria y la sección 5 da la extensión a varios niveles. Para leer la prueba de (Vacio) para dos líneas basta seguir (Dos), (EsperaDos), (PerRec), (EsperaRec), (QB) y (TransQ). El argumento de (TransQ) para una base común sólo necesita el orden del segundo gradiente y la fórmula de la espera. Las dos secciones sobre pérdida cero son independientes del criterio estacionario. Al final se compara la potencia disponible con la potencia que buscamos.

## 1. Modelo y resultados de partida

Cada fila $i\in\mathbb{Z}$ tiene un reloj de Poisson independiente de tasa uno. En una marca de $i$ se actualiza la altura $h_i$ a $1+\max(h_i,h_{i-1})$. Sean $\eta_i=h_{i-1}-h_i$, $f(a)=1+a^+$ y $S_n^{\mathrm{ord}}=\sum_{i=1}^n\eta_i$. En el proceso de gradientes la fila $i$ envía $f(\eta_i)$ a $i+1$ al sonar su reloj. Un equilibrio $\mu_r$ significa aquí una ley estacionaria en espacio y tiempo, de densidad espacial determinista $r$ y primer momento finito. Para la semilla el perfil inicial vale cero en una fila y $-\infty$ fuera. El premio $H_{u,w}(i,x)$ es la altura en $x$ desde la semilla en $i$ entre los tiempos $u$ y $w$. Se escribe $H(t,n)=H_{0,t}(0,n)$ y el superíndice $+$ sustituye $-\infty$ por cero en caso de falta de acceso. En exponenciales de parámetro positivo la contribución sin acceso es cero, antes de esa sustitución.

Un camino leído hacia atrás cobra uno en cada marca de la fila activa y allí puede quedarse o retroceder una fila. Las trayectorias tienen saltos unitarios y se pueden concatenar. El desplazamiento máximo hacia el pasado tiene ley de Poisson de media igual a la duración. Escribimos

$$
\begin{aligned}
W_t^x(r)&=\max_i\{H_{0,t}(i,x)+r(x-i)\},\qquad W_t(r)=W_t^0(r),\\
v(r)&=\lim_{t\to\infty}t^{-1}\mathbb{E} W_t(r),\qquad
g(c)=\min_r\{v(r)-cr\},\\
P(b,r)&=\lim_{t\to\infty} t^{-1}\log \mathbb{E} e^{b W_t(r)},\qquad
\Delta_b(r)=P(b,r)-b v(r).
\end{aligned}
$$

El $W_t^x$ es la altura con entrada lineal $-ri$ corregida sumando $rx$. La función $v$ es convexa y $1$-Lipschitz. La función $g$ es la forma de la semilla para $0<c<1$.

**Hipótesis de forma.** Se trabaja en un intervalo abierto donde $v$ es diferenciable, $0<v'<1$ y en cada compacto interior

$$
0<k\le\frac{v'(r')-v'(r)}{r'-r}\le K<\infty
\quad(r\ne r').                \tag{CU}
$$

Por dualidad $g'(v'(r))=-r$ y la pérdida respecto de su tangente es comparable al cuadrado de la desviación de velocidad en intervalos interiores. La versión puntual, cuando se mencione, es

$$
\kappa h^2\le v(\rho+h)-v(\rho)-ch\le K h^2
\quad (|h|\le h_0),\qquad \kappa>0,\quad 0<c<1.           \tag{Q}
$$

En particular $\rho$ es el único minimizador de $v(x)-cx$, por lo que existe $\mu_\rho$.

**Dependencias de las notas del proyecto.** Las letras conservan la convención de la nota anterior. Los resultados que se usan como lemas de partida son los siguientes.

[A] *OSBD a densidad fija*. Dualidad de caminos, existencia y unicidad de los equilibrios en las pendientes indicadas, representación como función de los relojes del pasado y flujo $v(r)=\mathbb{E}_{\mu_r} f(\eta_0)$.

[B] *OSBD y la expansión cúbica de la presión a densidad fija*. La martingala inversa y la cota $0\le\Delta_b(r)\le C b^2$ en compactos. Por concatenación $\mathbb{E} e^{bW_t(r)}\le e^{tP(b,r)}$ y $\mathbb{E} W_t(r)\le t v(r)$.

[C] *De los cumulantes a las covarianzas de intervalos*. Se usan la concentración elemental de la semilla en compactos interiores y la reversión de caminos mediante nacimiento obligatorio. [D] *Por qué falla la cota uniforme de covarianzas* y [E] *El límite singular de la presión dinámica* contienen antecedentes de las comparaciones de mezcla, presión y martingalas. No se suponen (C1) ni (CPo).

[F] *Bernstein en equilibrio y apertura de la interfaz*. Usamos principalmente el teorema de puentes de su sección 2, y para las consecuencias sus secciones 3 a 8 y los lemas citados más adelante.

[G] *Dos réplicas y una mejora polinómica de la concentración*. En particular usamos el argumento de los récords de presión y del borrado de losas de su sección 8, las comparaciones de sus secciones 9 a 12 y, para los paisajes de récords, la sección 14. Bajo un desarrollo de segundo orden con coeficiente positivo y velocidad interior, [G] obtiene una potencia $p>2$ sin identificarla con tres. La hipótesis (QF) de esta nota es la misma que (Q) y por sí sola no incluye la existencia de ese desarrollo.

[H] *Dos futuros, la semilla y el costo de separar caminos*. De esa nota usamos en particular la estimación de puente (PuFut), los controles de corriente sobre la característica (CarF), la desigualdad de ocurrencia disjunta en la sección 4.2 y la construcción geométrica de la sección 4.3. Los rótulos entre paréntesis precedidos por una letra entre corchetes remiten a la nota indicada. Los demás son internos, salvo las convenciones siguientes.

**La condición sobre la presión.** En las versiones puntuales escribimos (QF) por (Q). Para $2<p\le3$ decimos que vale (PF) en $\rho$ si para cada $\epsilon>0$ existen $C_\epsilon$ y un entorno de $(0,\rho)$ tales que para $b>0$ en dicho entorno se cumple

$$
\Delta_b(s)\le C_\epsilon b^p+\epsilon b(s-\rho)^2 .
\tag{PF}
$$

En las versiones uniformes pedimos $\Delta_b(s)\le C b^p$ en cada compacto interior. Las constantes y los umbrales pueden depender del compacto. En los argumentos por contradicción ampliamos primero el compacto dentro del intervalo abierto. Bajo (CU) disponemos en particular de [G, (Pol)] con algún $p_0>2$ localmente uniforme, sin conocer su valor. En el resto de la nota el símbolo $S$ se reserva para el gradiente de la segunda línea, salvo un superíndice o una indicación en contrario.

**La pérdida que queremos controlar.** Sean $c=v'(\rho)$, $m=\lfloor cT\rfloor$, $L_0=H_{0,T}(0,m)$, $L_1=H_{0,T}(1,m+1)$. Sea $U$ el premio total máximo de dos caminos entre esos pares de extremos que se mantienen en filas distintas, también a ambos lados de cada marca. Ponemos $G_T=L_0+L_1-U$ si hay acceso disjunto y $G_T=+\infty$ en caso contrario. Según [H, (DosDis)], bajo (QF) la condición (PF) equivale a que para algún $C<\infty$ y cada diádico $N$ suficientemente grande exista $T\in[N,2N]$ con

$$
\mathbb{P}(G_T>C T^{1/p})\le\epsilon_{\mathrm{dis}}           \tag{DosDis}
$$

para una tolerancia positiva suficientemente pequeña que se fija antes de $C$. Esto motiva estudiar directamente la pérdida. Más adelante $k$ denota el número de líneas y $m$ el desplazamiento de cada una. Para el modelo original de una sola línea, $m$ es la magnitud de orden $T$.

## 2. Del arreglo de parejas a una variable por arista

### 2.1. La matriz de caminos

Trabajamos primero en las filas $0,\ldots,d$ con una palabra finita de marcas. En cada marca de $j$ se sustituye la columna $j$ de la matriz de caminos por $z$ veces la suma de las columnas $j$ y $j-1$. Para $j=0$ se omite la segunda. Partiendo de la identidad, la entrada $(i,j)$ es la suma de $z^h$ sobre los caminos de $i$ a $j$ que cobran $h$ marcas. El exponente máximo recupera el premio de la semilla. Un menor de orden dos entre filas y columnas crecientes cuenta las parejas disjuntas con peso $z$ elevado a su premio total. En efecto, al expandir el determinante se cancelan las dos formas de continuar después del primer encuentro. También se ve por multilinealidad en cada actualización, pues si la columna anterior ya estaba en el menor, la contribución que la repetiría es cero.

Para evitar divisiones por cero iniciamos la matriz en

$$
M_{a,j}(0)=\binom ja z^{-K(j-a)},\qquad j\ge a
$$

y cero si $j<a$. Si hay $N$ marcas, tomamos $K>N$. Para columnas $j_1<\cdots<j_k$ el menor de las primeras $k$ filas tiene coeficiente positivo por el determinante de los polinomios binomiales, de grados sucesivos con coeficientes principales positivos. Su exponente es $-K\sum_{\ell=1}^k(j_\ell-\ell+1)$. En la evolución cada marca puede cobrarse a lo sumo una vez en una familia disjunta. Por tanto en todo menor de las primeras $k$ filas recuperamos exactamente el premio de orígenes $0,\ldots,k-1$ cuando éstos permiten acceso. Si el premio regularizado es negativo, no hay tal acceso. Las entradas individuales de las dos primeras filas recuperan del mismo modo las semillas de $0,1$ en las columnas accesibles. Usamos $\deg$ para el exponente principal cuando $z\to\infty$, también para cocientes positivos. Los máximos de exponentes en sumas sólo se usan con términos positivos.

**Cocientes.** Sean $a_i,b_i$ las dos primeras filas, $A_i=\deg a_i$, $B_i=\deg b_i$ y $U_{i,j}=\deg(a_i b_j-a_j b_i)$ para $i<j$. Ponemos

$$
w_i=\frac{b_{i+1}}{a_{i+1}}-\frac{b_i}{a_i}>0,\qquad
r_i=\deg w_i=U_{i,i+1}-A_i-A_{i+1}.
$$

La suma telescópica de los $w_i$ implica las dos identidades

$$
\boxed{\begin{aligned}
U_{i,j}&=A_i+A_j+\max_{i\le l<j} r_l,\\
B_j-A_j&=\max_{0\le l<j}r_l\qquad(j\ge1).
\end{aligned}}                                                   \tag{Tel}
$$

En la segunda se usó $b_0=0$, que persiste. Inicialmente $A_i=-Ki$, $r_i=K$. En particular, para las semillas fijas y en acceso disjunto,

$$
\boxed{\displaystyle
G_T=\max_{0\le l\le m} r_l(T)-r_m(T)
=\max_{0\le l\le m}\sum_{j=l+1}^m S_j(T),\qquad
S_j=r_{j-1}-r_j .}                              \tag{MaxDos}
$$

La regularización no afecta el resultado en acceso. No se ha dividido un determinante tropical por una expresión que pueda anularse.

### 2.2. Regla local y representación por costos

En una marca de $j\ge1$ se cambia $b_j/a_j$ por el promedio ponderado de los dos cocientes en $j-1,j$ con pesos $a_{j-1},a_j$ anteriores a la marca. Si $\lambda=a_{j-1}/(a_{j-1}+a_j)$, se sigue

$$
w'_{j-1}=(1-\lambda)w_{j-1},\qquad
w'_j=w_j+\lambda w_{j-1}.
$$

Se omite la arista exterior a la derecha si $j=d$. Sea

$$
\eta_j=A_{j-1}-A_j,\qquad p_j=\eta_j^+,\quad q_j=\eta_j^- .
$$

Al tomar exponentes principales se obtiene, con todo el lado derecho evaluado antes de la marca,

$$
\boxed{\begin{aligned}
A'_j&=A_j+1+p_j,\\
r'_{j-1}&=r_{j-1}-p_j,\\
r'_j&=\max(r_j,r_{j-1}-q_j).
\end{aligned}}                                             \tag{Dos}
$$

En cero sólo se suma uno a $A_0$. La actualización del máximo en (MaxDos) se puede llevar también mediante $B_{m+1}-A_{m+1}$. Así, con $d=m+1$ basta tiempo constante por marca y memoria lineal en $m+1$. La recurrencia de parejas [H, (RecDis)] necesitaba actualizar todas las parejas que contenían la fila de la marca.

La regla (Dos) funciona para cualquier perfil finito $r$ prescrito inicialmente. Basta tomar $a_i=z^{A_i}$, $b_i/a_i=\sum_{l<i}z^{r_l}$ con la suma desde la arista inicial de la caja. La primera igualdad de (Tel) caracteriza el premio inicial de una pareja. La evolución de $U$ es la de [H, (RecDis)] y por paso a cajas crecientes se obtiene la versión en $\mathbb{Z}$. El cono de dependencia es finito en tiempos acotados. En particular, para $r_i=0$ inicialmente se paga $A_i+A_j$ por la pareja inicial $i<j$. En ese caso $-r_x(T)$ es la pérdida por exigir dos óptimos disjuntos hacia $x,x+1$ desde el mismo perfil libre.

**Una trayectoria sobre aristas.** Leída hacia adelante, una partícula que está en la arista $j-1$ cuando suena $j$ puede quedarse pagando $p_j$ o pasar a $j$ pagando $q_j$. En las otras marcas no paga ni se mueve. Entonces $r_x(T)$ es el máximo del valor inicial menos el costo, entre las trayectorias de aristas que llegan a $x$. En cada bifurcación hay una decisión gratuita. Puede haber una pérdida positiva al prescribir el destino. La versión antes de tomar los exponentes transporta masa, conservando exactamente la suma de las dos masas afectadas en una marca interior.

**Una identidad a temperatura positiva.** Sin regularizar, sea $M(T,z)$ la matriz que empezó en la identidad. Para cualesquiera listas crecientes $I,J$ de igual longitud,

$$
\mathbb{E}\det M_{I,J}(T,z)=\det(\mathbb{E} M(T,z))_{I,J}.
\tag{Men}
$$

En efecto una sola marca cambia una única columna. Por multilinealidad el generador sobre los menores es la suma de reemplazos de una columna por su deriva $(z-1)M_j+z M_{j-1}$. Es un sistema lineal cerrado sobre los menores, con signo cero para una columna repetida. La matriz media satisface la ecuación diferencial con esa misma deriva y sus menores satisfacen el mismo sistema con igual condición inicial. Los momentos son finitos por la cota exponencial en el número de marcas de la caja. Explícitamente

$$
\mathbb{E} M_{i,j}(T,z)=e^{(z-1)T}
\frac{(zT)^{j-i}}{(j-i)!}\quad(j\ge i),
$$

con cero al otro lado. Para $I=(0,1)$ y $J=(m,m+1)$, el cociente entre el menor medio y el producto de las dos entradas medias correspondientes a los puentes rectos es $1/(m+1)$. Es importante conservar aquí el orden de las operaciones. Esta identidad suma pesos de todas las trayectorias antes de tomar esperanza. No da la probabilidad ordinaria de que los óptimos sean disjuntos.

## 3. Una evolución local para cualquier número de líneas

### 3.1. Menores de las primeras filas

En una caja de filas $0,\ldots,d$ escribimos $H_{k,i}$ para el mejor premio total de $k$ caminos disjuntos desde las filas $0,\ldots,k-1$ hasta $i,\ldots,i+k-1$. Aquí $k\ge1$, $0\le i\le d-k+1$ y $H_{0,i}=0$. En particular $H_{1,i}=A_i$ y $H_{2,i}=U_{i,i+1}$. Usaremos también los $H_{k,i}$ con orígenes libres e importe inicial aditivo, especificando ese caso. Para evitar cocientes indefinidos se trabaja inicialmente con la regularización positiva de las semillas.

En el cálculo polinómico con variable $z$, denotemos por $D_{k,i}$ el menor de las primeras $k$ filas de la matriz de caminos con columnas $i,\ldots,i+k-1$. Sea $B_{k,i}$ el menor en las mismas filas con columnas $i-1,i+1,\ldots,i+k-1$, para $i\ge1$. Ponemos $D_{0,i}=1$ y $B_{0,i}=0$. El símbolo $B_{k,i}$ en este cálculo lleva dos índices y designa un menor auxiliar.

En una marca de $j$, la columna $j$ se reemplaza por $z$ veces la suma de esa columna y la anterior. En $j=0$ se omite la anterior. La multilinealidad muestra que $D_{k,i}$ queda intacto si $j$ está fuera de sus columnas y se multiplica por $z$ si $i<j<i+k$. En efecto, la contribución de la columna anterior se anula por repetición. En $j=i\ge1$ se obtiene $z(D_{k,i}+B_{k,i})$. Para computar este último término se tiene la identidad de menores

$$
B_{k,i}D_{k-1,i}
=D_{k,i}B_{k-1,i}+D_{k,i-1}D_{k-1,i+1}.                    \tag{Band}
$$

Para $k=1$ la igualdad es inmediata. Para $k\ge2$, considérese la matriz de las primeras $k$ filas y columnas $i-1,\ldots,i+k-1$. Su vector de menores máximos con signos alternados al omitir una columna pertenece al núcleo. Al restringir a las primeras $k-1$ filas y tomar el determinante junto a las columnas $i+1,\ldots,i+k-2$, sólo sobreviven las omisiones de $i-1,i,i+k-1$. Ordenando las columnas se obtiene (Band).

Todos estos menores son positivos en la regularización. La evolución de cada uno sólo suma el peso de una familia que se queda y, si la columna anterior está libre, el peso de la familia que salta. En particular, en el grado en $z$ se recupera la regla de máximos para familias disjuntas. Recordemos que se puede iniciar con entradas $\binom ja z^{-K(j-a)}$ en fila $a$ y columna $j\ge a$, y cero a la izquierda. Para las primeras $k$ filas y columnas $0\le j_0<\cdots<j_{k-1}$ el menor inicial es

$$
\frac{\prod_{a<b}(j_b-j_a)}{\prod_{a=0}^{k-1}a!}
z^{-K\sum_{a=0}^{k-1}(j_a-a)} .
$$

Esto se obtiene extrayendo las potencias y usando los grados y coeficientes principales de los polinomios binomiales. Si hay $N$ marcas, basta $K>N$ para que todo estado accesible dé el grado exacto y todo estado inaccesible dé grado negativo. Una familia disjunta cobra cada marca a lo sumo una vez. Para un perfil libre común $u_j$ se inicia con entradas $\binom ja z^{u_j}$, con lo que el grado inicial de cada menor es la suma de los $u_{j_a}$. Se admiten exponentes reales tomando el límite del logaritmo en base $z$ cuando $z\to\infty$.

### 3.2. Las dos coordenadas que cambian en cada nivel

Definamos

$$
X_{k,i}=H_{k,i}-H_{k-1,i+1},\qquad
C_{k,j}=\max_{1\le l\le k}(X_{l,j-1}-X_{l,j})^+,\qquad
C_{0,j}=C_{k,0}=0 .
$$

La definición de $C_{k,j}$ para $j\ge1$ se usa cuando $j+k-1\le d$. En una marca de $j$, en cada nivel $k$ los únicos cambios posibles son

$$
\boxed{\begin{aligned}
X'_{k,j}&=X_{k,j}+1+C_{k,j},\\
X'_{k,j-1}&=X_{k,j-1}-C_{k-1,j}.
\end{aligned}}                                                   \tag{LinK}
$$

Se conservan sólo las ecuaciones con índice válido. Todos los valores de la derecha se leen antes de la marca. En particular $X_{2,i}=A_i+r_i$ cuando están definidas las dos variables originales.

Para probarlo, dividiendo (Band) obtenemos

$$
\frac{B_{k,j}}{D_{k,j}}=
\frac{B_{k-1,j}}{D_{k-1,j}}
+\frac{D_{k,j-1}D_{k-1,j+1}}{D_{k,j}D_{k-1,j}} .
$$

El grado del segundo sumando es $X_{k,j-1}-X_{k,j}$. Iterando y sumando uno, el grado de $1+B_{k,j}/D_{k,j}$ es $C_{k,j}$. Así $H_{k,j}$ sube $1+C_{k,j}$ y toda ventana con $j$ estrictamente después del inicio y dentro de ella sube uno. Al restar las dos ventanas de $X$ se obtiene (LinK). En una caja, si sólo interesan los primeros $l$ niveles se procesan todos sus cambios con $O(l)$ operaciones por marca mediante un máximo acumulado. Las sumas $H_{k,i}=\sum_{a=0}^{k-1}X_{k-a,i+a}$ se recuperan al final.

Como control finito se comparó (LinK) con la recurrencia sobre todos los subconjuntos de destinos, usando $K=9$ para la regularización. En las $97656$ palabras de longitud a lo sumo siete sobre cinco filas, para todos los rangos y destinos consecutivos, coincidieron la accesibilidad y los premios de los estados accesibles. El programa adjunto verifica además (MaxDos) para dos líneas en acceso y la fórmula (ColorK) de la próxima subsección. En total se comprobaron $1\,464\,840$ ventanas.

**Orden y transferencia.** Para $k\ge2$ sea $Z_{k,i}=X_{k-1,i}-X_{k,i}$ y para $k\ge1$ sea $\lambda_{k,j}=C_{k,j}-C_{k-1,j}\ge0$. En una marca $j\ge1$,

$$
\begin{aligned}
Z'_{k,j-1}&=Z_{k,j-1}+\lambda_{k-1,j},\\
Z'_{k,j}&=Z_{k,j}-\lambda_{k,j}
=\min\{Z_{k,j},\, Z_{k,j-1}+C_{k-1,j}
-(X_{k-1,j-1}-X_{k-1,j})\}.
\end{aligned}                                                    \tag{BreK}
$$

La penalización que acompaña a $Z_{k,j-1}$ es no negativa. En $j=0$ las brechas quedan intactas. Para orígenes libres con pago $u$ se tiene $X_{k,i}(0)=u_i$ en todos los niveles y por tanto $Z_{k,i}\ge0$ en toda la evolución. En el nivel dos esta brecha es exactamente la pérdida al exigir disjunción a dos óptimos libres vecinos, con orígenes distintos impuestos en la familia. Las semillas fijas requieren el centrado adicional de la primera parte de la nota, pues en la regularización $X_{k,i}(0)=-Ki+K(k-1)$.

### 3.3. Cuántas líneas son accesibles

Aquí volvemos a las semillas prescritas y empleamos todas las filas no negativas. Para $m\ge1$ y $T>0$ sea

$$
K_m^{\mathrm{acc}}(T)=\max\{k\ge0:H_{k,m}(T)>-\infty\}
$$

en la convención sin regularizar. El conjunto es inicial porque se puede quitar la última trayectoria. Si $L_{\mathrm{exp}}(k,m)$ es el tiempo de último paso de $(1,1)$ a $(k,m)$ con pesos exponenciales independientes de media uno, incluyendo ambos extremos, entonces

$$
\boxed{\mathbb{P}\{K_m^{\mathrm{acc}}(T)\ge k\}
=\mathbb{P}\{L_{\mathrm{exp}}(k,m)\le T\},\qquad k\ge1.}      \tag{AccK}
$$

**Demostración.** En los mismos relojes hacemos saltar a cada una de las $k$ partículas en $0,\ldots,k-1$ a la primera oportunidad de avanzar a un sitio vacío. Si el destino propuesto es $j$, la oportunidad ocurre al sonar el reloj de $j$. Sea $\tau_{a,b}$ el tiempo del salto $b$ de la partícula de origen $a$. Son tiempos mínimos entre todas las familias disjuntas. En efecto, para saltar de $a+b-1$ a $a+b$ tiene que haber hecho el salto anterior y la partícula de origen $a+1$ debe haber hecho ya su salto $b$. Con $\tau_{a,0}=\tau_{k,b}=0$, el primer tiempo utilizable es la primera marca de $a+b$ posterior a $\max(\tau_{a,b-1},\tau_{a+1,b})$. La inducción en ese orden parcial prueba la minimalidad. Si $\tau_{0,m}\le T$ se puede detener a cada partícula tras su salto $m$ y esperar en su meta. Los saltos hasta $m$ siguen siendo posibles por la misma recurrencia.

El proceso de partículas es el de exclusión totalmente asimétrica a tasa uno. Cada salto disponible tiene un reloj de destino diferente y, una vez habilitado, continúa disponible hasta que se ejecuta. Por olvido de los exponenciales se obtiene la misma ley asignando un servicio exponencial independiente a cada salto cuando se habilita. En esta construcción

$$
\tau_{a,b}=\max(\tau_{a,b-1},\tau_{a+1,b})+e_{a,b}.
$$

Los $e_{a,b}$ son independientes de media uno. Al invertir el orden del índice $a$ resulta (AccK). En particular el máximo es finito casi seguramente por la comparación con una suma de $k$ exponenciales. Esta afirmación sobre servicios independientes se hace a $k$ fijo.

Hay además un acoplamiento de todos los $k,m,T$ en las marcas originales. En la fila $x$ ponemos la etiqueta inicial $x$. Al sonar $j\ge1$ intercambiamos las etiquetas en $j-1,j$ si la de la izquierda es menor que la de la derecha. La proyección a etiquetas estrictamente menores que $k$ reproduce el sistema de $k$ partículas. Si $b_x(T)$ es la etiqueta actual,

$$
K_m^{\mathrm{acc}}(T)=\min_{0\le x<m} b_x(T).
$$

Basta observar que todas las partículas de la proyección han pasado al sitio $m$ o más a la derecha si y sólo si el mínimo de las etiquetas en los primeros $m$ sitios es al menos $k$. La construcción por relojes en la semirrecta está bien definida en cada ventana finita, pues una influencia desde distancia $d$ requiere una cadena cronológica de al menos $d$ marcas vecinas, cuya probabilidad tiende a cero por el conteo factorial.

**Los colores también dan la penalización de todos los menores.** En una caja finita $0,\ldots,d$, usemos sólo los intercambios de la caja y llamemos $s_1<\cdots<s_k$ a las $k$ menores etiquetas actuales del sufijo $i,\ldots,d$. El vector $s$ es el menor, coordenada a coordenada, entre los vectores de orígenes que permiten llegar en disjunción a $i,\ldots,i+k-1$. Si $H_{k,i}^{K}$ es el grado regularizado y $H_{k,i}[s]$ el premio óptimo de la familia con esos orígenes, para $K>N$ tenemos por tanto

$$
H_{k,i}^{K}
=-K\left(\sum_{a=1}^k s_a-\binom k2\right)
+H_{k,i}[s].                \tag{ColorK}
$$

En efecto, desde los destinos podemos recorrer el tiempo hacia atrás y saltar siempre que la fila precedente esté libre y dentro de la caja. Esto da el vector mínimo de orígenes, pues la actualización voraz hacia la izquierda preserva el orden coordenada a coordenada y da posiciones menores o iguales que cualquier decisión admisible desde las mismas filas. La monotonía se comprueba en la única posibilidad de pérdida de orden. Si dos partículas correspondientes están en la misma fila y la de la configuración más a la izquierda está bloqueada, la otra también lo está por el orden de los vecinos precedentes. La regla análoga hacia la derecha da el vector máximo de destinos.

Para identificar ese vector mínimo fijemos un umbral entero $0\le h\le d+1$. Sea $l$ el mínimo entre $k$ y el número de etiquetas menores que $h$ en el sufijo. Ningún sistema admisible usa más de $l$ orígenes menores que $h$. En efecto, si usara $b$ de ellos, las $b$ partículas más a la derecha de la proyección inicial $0,\ldots,h-1$ partirían en posiciones al menos tan grandes como esos orígenes y, avanzando vorazmente, llegarían todas al sufijo. Para realizar $l$ orígenes, si $h-l\ge i$ basta mantener los $k$ caminos en sus destinos. Si $h-l<i$, tomamos las $l$ partículas más a la derecha de la proyección. Cada una parte a la izquierda del respectivo destino entre $i,\ldots,i+l-1$ y alcanza al menos ese destino. Las detenemos al llegar por primera vez a su meta y mantenemos los restantes caminos en $i+l,\ldots,i+k-1$. Detenerlas no bloquea los recorridos truncados porque las metas están estrictamente ordenadas. Así se logra el máximo $l$ para cada umbral. El vector mínimo obtenido hacia atrás realiza todos esos máximos simultáneamente y queda identificado por sus conteos. Esto demuestra (ColorK).

### 3.4. Ley conjunta del perfil de acceso

Para un tiempo $T$ fijo se puede usar una única matriz de exponenciales para representar toda la frontera en distribución. Con la convención $L_{\mathrm{exp}}(m,0)=0$ se tiene

$$
\boxed{\big(K_m^{\mathrm{acc}}(T)\big)_{m\ge1}\ \stackrel{\mathrm{ley}}=
\big(\max\{k\ge0:L_{\mathrm{exp}}(m,k)\le T\}\big)_{m\ge1}.}       \tag{PerfK}
$$

La prueba de (AccK) a $k$ fijo no identifica por sí sola este acoplamiento. Usamos la invariancia por desplazamientos del TASEP de colores en la formulación de L. Zhang, *Shift-Invariance of the Colored TASEP and Finishing Times of the Oriented Swap Process*, Adv. Math. 415 (2023), 108884, [arXiv:2107.06350](https://arxiv.org/abs/2107.06350), teorema 1.7* de la sección 2.

Para ello extendamos los relojes a toda la recta y usemos allí el mismo intercambio de etiquetas. Escribimos $I_T[A,B,C]$ si en tiempo $T$ hay al menos $C$ etiquetas menores o iguales que $A$ en los sitios mayores o iguales que $A+B+1-C$. En la proyección a etiquetas $\le k-1$ las $k$ partículas de delante son exactamente las que empezaron en $0,\ldots,k-1$. Su evolución no depende de las de atrás. Por consiguiente, simultáneamente para todos los parámetros,

$$
\{K_m^{\mathrm{acc}}(T)\ge k\}=I_T[k-1,m,k].
$$

El teorema 1.7* dice que, en una intersección finita de sucesos $I_T[A_i,B_i,C_i]$ con el mismo tiempo, se puede sumar uno a los $A_i$ de un grupo sin cambiar la probabilidad si para cada $i$ de ese grupo y cada $j$ del complemento se cumplen

$$
A_i<A_j,\qquad A_i+B_i-C_i\ge A_j+B_j-C_j.
$$

Consideremos una intersección finita de sucesos de acceso. Por monotonía en $m$ y en $k$ podemos descartar umbrales redundantes y ordenar los restantes con $k_i$ crecientes y $m_i$ decrecientes. El mismo descarte es válido en el lado exponencial. Empezamos con $A_i=k_i-1$, $B_i=m_i$, $C_i=k_i$. Por el teorema 1.7* se puede sumar uno a todos los $A_i$ mínimos sin cambiar la probabilidad de la intersección, siempre que en ese grupo los $A_i+B_i-C_i$ sean mayores o iguales que en el complemento. Al principio estos valores son $m_i-1$ y en pasos sucesivos sólo aumentan en un segmento inicial de índices. Se mantiene, por tanto, la condición hasta que todos los $A_i$ son iguales. En la proyección a ese único umbral de color el suceso $I_T[A,B,C]$ pide que la partícula de rango $C$ desde la derecha haya completado al menos $B$ saltos. La construcción con servicios independientes de (AccK), en esta única proyección y para todos los rangos requeridos, identifica la intersección con la de $\{L_{\mathrm{exp}}(m_i,k_i)\le T\}$. Esto prueba (PerfK).

**Fluctuaciones del número de líneas.** Fijemos $0<c<1$, $m=\lfloor cT\rfloor$ y $\kappa_c=(1-\sqrt c)^2$. Sin hipótesis de curvatura de OSBD,

$$
\boxed{\displaystyle
\frac{\kappa_c T-K_m^{\mathrm{acc}}(T)}
{\kappa_c^{1/3} c^{-1/6} T^{1/3}}
\ \Longrightarrow\ \mathrm{TW}_{\mathrm{GUE}}.} \tag{TWAcc}
$$

Usamos el teorema 1.6, ecuación (1.22), de K. Johansson, *Shape Fluctuations and Random Matrices*, Comm. Math. Phys. 209 (2000), 437–476, [arXiv:math/9903134](https://arxiv.org/abs/math/9903134). Para $k=\kappa_c T+xT^{1/3}+O(1)$ la forma exponencial es

$$
(\sqrt k+\sqrt m)^2
=T+x T^{1/3}/\sqrt{\kappa_c}+O(1).
$$

La escala del teorema es $(\kappa_c c)^{-1/6}T^{1/3}(1+o(1))$, usando simetría de los lados si hace falta. Si $F_2$ es la función de distribución de Tracy–Widom GUE, (AccK) da el límite $F_2(-x c^{1/6}\kappa_c^{-1/3})$ para la probabilidad de tener al menos $k$ líneas. Tomando el entero superior del umbral correspondiente se obtiene (TWAcc).

El número de líneas mide la factibilidad de la familia. Cada trayectoria puede cobrar marcas sin avanzar y (AccK) ignora esos premios. En particular (TWAcc) deja abierta la estimación crítica de la pérdida de dos líneas.

## 4. Equilibrios de la segunda línea y fórmula de flujo

Fijemos una ley de equilibrio entera $\mu_\rho$ de la primera línea, invariante en espacio y tiempo, de densidad espacial determinista $\rho$ y primer momento finito. Su existencia para las pendientes de interés y su unicidad son resultados de [A]. Tomamos $A$ con gradientes $\eta_j=A_{j-1}-A_j$, $p_j=\eta_j^+$, $q_j=\eta_j^-$. En esta sección el campo $r$ se define en todas las aristas y toma valores finitos. Su gradiente es $S_j=r_{j-1}-r_j$. En una marca de la fila $j$ se hacen, con los valores anteriores,

$$
r_{j-1}'=r_{j-1}-p_j,\qquad r_j'=\max(r_j,r_{j-1}-q_j).
$$

Equivalentemente, con $d_j=(S_j-q_j)^+$,

$$
S'_{j-1}=S_{j-1}+p_j,\qquad
S'_j=S_j-p_j-d_j,\qquad S'_{j+1}=S_{j+1}+d_j.             \tag{GradDos}
$$

Esta evolución conserva el orden de los $S$ para una misma primera línea. En efecto, tanto $d_j$ como $S_j-d_j=\min(S_j,q_j)$ crecen con $S_j$.

**Teorema.** Sea $\sigma$ tal que $\rho+\sigma$ sea el único minimizador de $v(x)-cx$ para algún $0<c<1$. La hipótesis se cumple en particular en las pendientes con contacto cuadrático bilateral y velocidad interior. Existe una única ley estacionaria y espacialmente invariante de $(\eta,S)$ con primera marginal $\mu_\rho$, primer momento finito y densidad espacial determinista $\sigma$ en la segunda coordenada. La pareja es función de los relojes del pasado. Con la misma primera línea y los mismos relojes, para $\sigma_1<\sigma_2$ se cumple $S^{\sigma_1}\le S^{\sigma_2}$ en toda la recta. Además,

$$
\boxed{
\mathbb{E}_{\sigma}\big[(S_j-q_j)^+-p_{j+1}\big]
=v(\rho+\sigma)-v(\rho),\qquad
\mathbb{E}_{\sigma}(S_j-q_j)^+=v(\rho+\sigma)-1 .}                  \tag{FlujoDos}
$$

En particular, cuando se dispone de un intervalo de tales pendientes, el campo $S^\sigma$ es continuo en primera media por coordenada, con distancia exactamente $|\sigma_2-\sigma_1|$. El teorema no supone la cota de presión a orden tres.

### 4.1. Ley de grandes números para el incremento vertical

Primero consideremos perfiles iniciales con densidades deterministas $\rho,\sigma$, independientes de los relojes futuros, no necesariamente en equilibrio conjunto. Suponemos que los dos gradientes son estacionarios en espacio y de primer momento finito. Se tiene

$$
\frac{r_0(t)-r_0(0)}{t}\longrightarrow v(\rho+\sigma)-v(\rho)
\qquad\text{en primera media}.             \tag{LLNDos}
$$

Para verlo, escribimos para $a<b$

$$
U_{a,b}=A_a+A_b+\max_{a\le k<b}r_k .
$$

A partir de su valor inicial este campo evoluciona por la recurrencia de dos caminos disjuntos. En efecto, para una marca interior la pareja de valores $r_{j-1},r_j$ conserva su máximo, y para $j=a$ o $j=b$ basta sustituir las dos actualizaciones de $r$. En particular $U_{0,1}(t)$ es el máximo de los premios de dos caminos disjuntos hacia $0,1$ más el valor inicial conjunto en sus orígenes.

Con datos lineales $A_i=-\rho i$, $r_i=-\sigma i$, el premio inicial en los orígenes $a<b$ es

$$
-\rho_L a-\rho_R b+\min(\sigma,0),\qquad
\rho_L=\max(\rho,\rho+\sigma),\quad
\rho_R=\min(\rho,\rho+\sigma).
$$

Olvidar la disjunción da límite superior $v(\rho_L)+v(\rho_R)$ en primera media para $U_{0,1}(t)/t$, usando los premios lineales de [A]. Para el sentido opuesto reservamos junto a los destinos una duración $u=t^{2/3}$. Hacia atrás, el camino de la derecha se queda y el de la izquierda retrocede a cada oportunidad. La separación es al menos $u/2$ con probabilidad tendiente a uno. En el tiempo restante se concatenan hacia atrás los óptimos lineales individuales a las pendientes respectivas, en losas de duración fija $b_0>0$, quedándose en la fracción final. Para esta construcción se permiten de momento intersecciones.

Condicionados en los extremos de entrada a una losa, los dos desplazamientos tienen las marginales usuales. El de la izquierda tiene media mayor o igual que el de la derecha, pues para un destino fijo el desplazamiento de un óptimo lineal es no decreciente en la pendiente, tomando la misma regla de desempate. Las segundas medias están acotadas según $b_0$ por el cono de Poisson. La parte centrada condicionalmente de la diferencia acumulada es una martingala cuyo máximo tiene segunda norma $O_{b_0}(\sqrt t)$. Ningún desplazamiento individual en una losa supera $u/8$ salvo probabilidad tendiente a cero, por unión y la cola de Poisson. Luego ambos caminos son disjuntos durante todo el tiempo con probabilidad tendiente a uno. Sus premios lineales acumulados, divididos por $t$, convergen en primera media a $v_{b_0}(\rho_L)+v_{b_0}(\rho_R)$, con $v_{b_0}(x)=\mathbb{E} W_{b_0}(x)/b_0$. Se usa la misma descomposición en martingala para los premios y [A, (Cam)]. En el fallo se pueden tomar los dos caminos verticales. Haciendo $b_0\to\infty$ se obtiene la suma de las velocidades.

Finalmente se puede anclar $A_0(0)=r_0(0)=0$. En una caja de radio $n$, el error máximo de cada perfil frente al lineal es $o(n)$ en primera media, por Birkhoff y la integrabilidad uniforme de los promedios de los valores absolutos de los gradientes. Los orígenes posibles se restringen al cono de los dos destinos, independiente del perfil inicial, de radio medio $O(t+1)$. Condicionando en ese radio el error sigue siendo $o(t)$. Esto demuestra el mismo límite para $U_{0,1}(t)/t$ y, restando las dos alturas de la primera línea, se obtiene (LLNDos).

### 4.2. Existencia por minimización

El sistema de gradientes es Feller en la topología producto. Las dependencias de cada sitio en tiempo finito se restringen casi seguramente a una caja finita, por la representación con dos caminos o por las sucesiones ordenadas de marcas vecinas. La misma representación y [A, (Cam)] aseguran primeros momentos acotados en intervalos de tiempo compactos. Por traslación y compensación,

$$
\mathbb{E} S_0(t)=\mathbb{E} S_0(0),\qquad
\mathbb{E}[r_0(T)-r_0(0)]
=\int_0^T\mathbb{E}[d_0(t)-p_1(t)]\,dt .
$$

Comenzamos con $S_i(0)=\lfloor\sigma+V_i\rfloor$ para uniformes independientes en $[0,1)$, independientes de $\eta(0)\sim\mu_\rho$. En la ley promediada en $[0,T]$, por (LLNDos) la esperanza del costo

$$
F_c=(S_0-q_0)^+-c S_0+q_0
\ \ge\ (1-c) S_0^+ + c S_0^-
$$

tiende a $v(\rho+\sigma)-1-c\sigma+\mathbb{E} q_0$. Hay ajuste en cada coordenada y en el producto. Todo límite es estacionario y de primer momento finito por Fatou.

Para cualquier ley estacionaria de este tipo la densidad espacial $\bar\sigma$ es invariante a tiempos fijos. En efecto, los incrementos verticales en los dos extremos de una suma, divididos por su longitud, tienden a cero casi seguramente por integrabilidad, traslación y Borel–Cantelli. Como en [A], la desintegración respecto de $\bar\sigma$ da leyes estacionarias para casi todo valor, y la primera marginal sigue siendo $\mu_\rho$ por unicidad. Aplicando (LLNDos) condicionalmente y compensando, la esperanza del costo es

$$
\mathbb{E}[v(\rho+\bar\sigma)-c\bar\sigma]-1+\mathbb{E} q_0 .
$$

No puede ser menor que el límite de los costos iniciales promediados. La igualdad forzada por Fatou y el minimizador único dan $\bar\sigma=\sigma$ casi seguramente. El mismo cálculo demuestra (FlujoDos).

### 4.3. Recuperar otra primera línea mediante máximos

Supongamos que el sistema está en un equilibrio de densidades $\rho,\sigma$ con $\sigma\ne0$. Definimos

$$
R_i=
\begin{cases}
\sup_{k\ge i}r_k,&\sigma>0,\\
\sup_{k<i}r_k,&\sigma<0,
\end{cases}
\qquad B_i=A_i+R_i .                            \tag{EnvDos}
$$

Las envolventes son finitas por las pendientes espaciales. Sólo una marca en $i$ puede modificar $R_i$. Con $\sigma>0$ da $R_i'=\max(R_i,r_{i-1}-q_i)$, y con $\sigma<0$ da $R_i'=\max(R_{i-1},r_{i-1}-p_i)$. En ambos casos

$$
B_i'=1+\max(B_i,B_{i-1}).
$$

Para pasar de máximos finitos a la recta se puede restringir primero a un intervalo. En cualquier horizonte acotado hay sitios arbitrariamente lejanos sin marcas en ese horizonte, de modo que el máximo en una semirrecta cortada en ellos no tiene términos de entrada o salida por el corte. Se pasa al supremo y se obtiene la fórmula en todo horizonte finito.

Los gradientes de $B$ son estacionarios, de primer momento finito porque $|R_i-R_{i+1}|\le |S_{i+1}|$ para $\sigma>0$ y $|R_i-R_{i+1}|\le |S_i|$ para $\sigma<0$. Su densidad es $\rho+\sigma$, pues la envolvente de un perfil lineal con error sublineal tiene la misma pendiente. Por [A] se ha recuperado el acoplamiento ordinario de las dos pendientes. En particular en cualquier acoplamiento estacionario de dos versiones, con la misma primera línea y los mismos relojes, los gradientes de las dos $B$ coinciden si la densidad $\sigma$ coincide.

### 4.4. Unicidad y orden

Acoplemos estacionariamente dos versiones de la misma densidad determinista $\sigma$, con $\eta$ común y relojes comunes. Este acoplamiento existe iniciando las dos versiones condicionalmente independientes dada $\eta$, y promediando en tiempo. Escribamos $e_i=S_i-\widetilde S_i$ y $D_i=d_i-\widetilde d_i$. Las dos partes $D_i,e_i-D_i$ tienen el mismo signo débil que $e_i$, y la primera se envía a $i+1$. La contribución $p_i$ a $i-1$ es idéntica. La identidad de compensación para el valor absoluto de una discrepancia, igual que [A, (Can)], da

$$
\mathbb{E}\big[|D_i|+|e_{i+1}|-|D_i+e_{i+1}|\big]=0.
$$

No puede haber cancelación en ninguna marca. Para contradecir esta propiedad basta encontrar una lista finita de marcas que fuerce la cancelación con probabilidad positiva. En las construcciones siguientes los índices y las cantidades enteras de marcas se pueden fijar en un suceso inicial de probabilidad positiva por unión numerable. Se congelan los sitios vecinos necesarios para que no influyan otras marcas. La lista se realiza con probabilidad positiva en tiempo uno.

**Caso $\sigma\ge0$.** En cada configuración el supremo de $r$ a la izquierda de cualquier sitio es el supremo global. Es inmediato para $\sigma>0$. Para $\sigma=0$, si los supremos $M_i=\sup_{k<i}r_k$ son finitos, entonces $M_n/n\to0$ al tender $n$ a infinito, puesto que $r_n/n\to0$. Poniendo los incrementos iguales a cero en el evento invariante de supremos infinitos, los $M_{i+1}-M_i$ así extendidos son no negativos, estacionarios y acotados por $|S_i|$. Su promedio espacial tiende a cero por el límite anterior. Birkhoff da que son nulos casi seguramente. En este punto se utiliza el crecimiento sublineal aun cuando $\sigma=0$, sin suponer oscilación de las sumas en ninguno de los dos sentidos. Si los supremos son infinitos no hay nada que probar.

Si hubiera discrepancias de signos opuestos en $i<j$, para cada configuración se elige, a la izquierda estricta de $i$, un valor de $r$ al menos igual al máximo en $[i,j-1]$. Es posible por la integralidad. Sean $a_1,a_2$ los dos sitios y $a=\min(a_1,a_2)$. Congelando $j$, para $l=a+1,\ldots,j-1$ hacemos sonar $l-1$ suficientes veces para que $q_l=0$ y después hacemos sonar $l$. Las marcas de $l-1$ sólo pueden aumentar $r_{l-1}$, y cuando suena $l$ se copia en $r_l$ el máximo de $r_{l-1}$ y $r_l$. Así los dos valores altos se propagan y, desde el paso $i$, antes de la marca de $l$ se tiene $S_l,\widetilde S_l\ge0$. Esa marca envía entera la discrepancia presente. En ausencia de cancelación, la discrepancia inicial de $i$ llegaría a $j$ donde se conservaba la de signo opuesto, lo cual es imposible.

**Caso $\sigma<0$.** Normalizamos las dos $r$ por constantes para igualar sus envolventes izquierdas $R_i$ en todo $i$, posible por (EnvDos). Los sitios de récord estricto $k$, definidos por $R_{k+1}>R_k$, son comunes y en ellos $r_k=\widetilde r_k=R_{k+1}$. Hay récords arbitrariamente lejanos en ambos sentidos por el signo de la pendiente. Si existe una discrepancia no nula, se encierra entre dos récords $a<b$, de modo que en $(a,b]$ las discrepancias suman cero pero hay ambos signos. Congelando $b+1$, el valor común de $r_b$ se mantiene y domina en ambas versiones todos los valores a su izquierda. Esto se sigue de la regla del máximo, usando el máximo inicial a la izquierda de $b$. Ninguna discrepancia puede salir hacia $b+1$, pues $d_b=\widetilde d_b=0$.

Se puede vaciar de discrepancias cada sitio $j=a+1,\ldots,b-1$ hacia la derecha, permitiendo también marcas en $a$ cuando sea necesario. En efecto hagamos sonar $j$ un número $n$ grande de veces y luego $j+1$ una vez. Si $P$ es la suma de los $p_j$ en las $n$ marcas, el valor de $r_{j-1}$ baja en $P$, el de $r_j$ queda a lo sumo en $\max(r_j,r_{j-1})$ de antes de la lista y $\eta_{j+1}$ sube en $n+P$. Por tanto después de la marca en $j+1$,

$$
S_j^{\mathrm{nuevo}}
\ge r_{j-1}-\max(r_j,r_{j-1})+\eta_{j+1}+n
$$

con valores a la derecha tomados antes de la lista. Elegimos $n$ para que ambas versiones queden positivas. Hacemos sonar $j-1$ suficientes veces para tener $q_j=0$, sin disminuir $S_j$, y después suena $j$. Esta última marca envía toda discrepancia presente. Cualquier porción inicial que ya hubiera avanzado sigue a la derecha en ausencia de cancelación. Al finalizar el barrido, ambas masas de signos opuestos iniciales tendrían que estar en $b$ sin haber podido salir, una contradicción.

Así las dos versiones coinciden en el caso negativo, y en el caso no negativo están globalmente ordenadas. En este último caso la igualdad de densidades y Birkhoff aplicado a $|e_i|$ implican también igualdad casi segura. Esto prueba unicidad.

**Dependencia del pasado y comparación de pendientes.** La esperanza de $|e_i|$ para dos copias de la misma ley, inicialmente independientes dada $\eta$, con relojes futuros comunes, es no creciente. Sus promedios de tiempo tienden a cero por la unicidad diagonal anterior y la integrabilidad uniforme que dan las dos marginales fijas. Así tiende a cero también sin promediar. En la realización bilateral, sea $\mathcal{H}_T=\sigma(\eta(-T),N|_{(-T,0]})$, donde $N$ reúne todos los relojes. Esta información crece con $T$ entero porque la primera línea evoluciona autónomamente, y genera el pasado de los relojes porque $\eta(-T)$ ya es función del pasado hasta $-T$ por [A]. Condicionadas en $\mathcal{H}_T$, las dos copias obtenidas iniciando en $-T$ desde dos muestras independientes dada $\eta(-T)$ son independientes a tiempo cero y tienen la ley condicional correcta. Esto usa que los relojes de $(-T,0]$ son independientes de la pareja de gradientes al inicio. Para $k\in\mathbb{Z}$ y $\pi_T=\mathbb{P}(S_i(0)=k\mid\mathcal{H}_T)$ tenemos

$$
2\mathbb{E}[\pi_T(1-\pi_T)]
\le\mathbb{E}|S_i(0)-\widetilde S_i(0)|\longrightarrow0
$$

en ese acoplamiento. Por convergencia de martingalas, la probabilidad condicional dado todo el pasado vale cero o uno. Así la ley condicional de las coordenadas es puntual.

Para dos densidades distintas, en la construcción por promedio de tiempo usamos los mismos $V_i$ para ambas. El orden inicial se preserva por (GradDos) y se mantiene en cualquier límite estacionario. Por la representación como función del pasado, éste es el acoplamiento común de las dos leyes. La afirmación de continuidad se sigue restando las medias en este acoplamiento ordenado.

### 4.5. Construcción desde las dos alturas ordinarias

Para $\delta>0$ tomemos $\sigma=\delta$, y los dos equilibrios ordinarios $A,B$ con los mismos relojes. Escribimos $R_i=B_i-A_i$ y

$$
Q_i^\delta=R_i-r_i
=\sup_{n\ge0}\left(-\sum_{j=i+1}^{i+n}S_j^\delta\right).
\tag{EsperaDos}
$$

Esta igualdad se entiende con la normalización (EnvDos), que fija la constante aditiva de $r$ dada la de $A,B$. En particular $Q_i^\delta$ es finita casi seguramente por la ley de grandes números espacial. En el caso $\sigma=-\delta<0$ usamos el prefijo y resulta

$$
Q_i^{-\delta}=R_{i+1}-r_i
=\sup_{n\ge0}\sum_{j=i-n+1}^{i}S_j^{-\delta}.
\tag{PrefDos}
$$

En ambos casos la espera es no creciente al aumentar $\delta>0$ por el orden de los gradientes, dentro del conjunto de parámetros del teorema.

Se puede recuperar exactamente esta versión de $r$ empezando sólo con $R$. Escribamos $C_i=R_i$ en el caso positivo y $C_i=R_{i+1}$ en el negativo. Arrancamos en tiempo $-T$ con $r_i^{[T]}(-T)=C_i(-T)$ y usamos los relojes comunes hasta cero. Para ambas orientaciones

$$
r_i(0)\le r_i^{[T]}(0)\le C_i(0),\qquad
r_i^{[T]}(0)\downarrow r_i(0)
\quad\text{casi seguramente}.              \tag{PasDos}
$$

En efecto $C$ es una supersolución. Su envolvente es la misma $R$ ya que ésta es monótona, y la envolvente evoluciona de modo cerrado por (EnvDos). Entonces la evolución iniciada en $C$ queda dominada por $C$ en cualquier instante posterior. El orden de las alturas $r$ es preservado, con lo que se obtienen el encaje y la monotonía en $T$.

El límite $r^\infty$ se construye en cada tiempo de la misma forma. Visto respecto de $C$ es estacionario en espacio y tiempo y obedece la recurrencia por la dependencia en una caja finita. Por el encaje tiene la misma envolvente y la misma densidad espacial de gradientes $\sigma$. Verifiquemos la integrabilidad de estos últimos sin suponer un momento de $Q$. La ley de los gradientes a tiempo cero iniciados en $C(-T)$ es la de la evolución a tiempo $T$ desde los gradientes estacionarios en espacio de $C(0)$. Los gradientes de $C$ son integrables por construcción, de densidad $\sigma$, e independientes de los relojes futuros. Por (LLNDos) y la misma estimación de $F_c$ que en la prueba de existencia, las primeras medias absolutas de los gradientes de $r^{[T]}(0)$ están acotadas en promedio de tiempo. Por Fatou para esos promedios, las del límite son finitas. La unicidad diagonal ya demostrada iguala los gradientes de $r^\infty$ y $r$. La envolvente común fija la constante, probando (PasDos).

La identificación no requiere separar las velocidades por una cota cuantitativa. Se basa sólo en la existencia y unicidad de los equilibrios indicados y en el flujo (FlujoDos).

## 5. Equilibrios con cualquier número finito de líneas

En la recta entera tomemos la dinámica (LinK) para los niveles $1,\ldots,k$. Escribimos

$$
Y_{l,i}=X_{l,i-1}-X_{l,i},\qquad
\lambda_{l,i}=C_{l,i}-C_{l-1,i}=(Y_{l,i}-C_{l-1,i})^+ .
$$

Cada perfil $X_l$ se puede anclar por una constante arbitraria. El estado conservativo es el conjunto de sus gradientes enteros $Y_l$.

**Resultado.** Para cada $l$, supongamos que $\rho_l$ es el único minimizador de $v(x)-c_l x$ para algún $0<c_l<1$. Existe una ley estacionaria e invariante en espacio de primeros momentos finitos y densidades deterministas $\rho_1,\ldots,\rho_k$. En cualquier ley con estas propiedades

$$
\boxed{\mathbb{E}\lambda_{l,i}=v(\rho_l)-1,\qquad
\mathbb{E} C_{l,i}=\sum_{h=1}^l(v(\rho_h)-1).}                  \tag{FlujoK}
$$

Si $\rho_1\le\cdots\le\rho_k$, la ley es única y es función de los relojes del pasado. En particular se admite cualquier número de pendientes repetidas en una misma pendiente expuesta. Los equilibrios de igual pendiente son compatibles al olvidar los últimos niveles.

### 5.1. Importe inicial para extremos arbitrarios

Sea $I=(i_1<\cdots<i_l)$ una lista de $l$ filas. Escribimos $J\prec I$ si $J$ tiene $l-1$ filas y $i_a\le j_a<i_{a+1}$. Con $X_{0,i}=0$ definimos el importe inicial

$$
\mathcal{U}_l(I)=
\max_{I=I^1\succ I^2\succ\cdots\succ I^l}
\sum_{h=1}^l\sum_{i\in I^h}(X_{h,i}-X_{h-1,i}).          \tag{InterK}
$$

En destinos consecutivos $i,\ldots,i+l-1$ es exactamente $\sum_{a=0}^{l-1}X_{l-a,i+a}$. Estos importes iniciales, al evolucionar por familias disjuntas con orígenes libres, dan en los destinos consecutivos los $H$ de (LinK).

En efecto trabajemos en un conjunto finito de columnas. Es posible construir una matriz $M$ con primera fila $z^{X_{1,i}}$ y menores de las primeras $l$ filas de grado (InterK). Inductivamente, si la matriz reducida $N$ se construye con perfiles $X_{h+1,i}-X_{1,i}$ en las columnas salvo la última, definimos las filas restantes de $M$ por

$$
\frac{M_{h+1,i+1}}{M_{1,i+1}}-
\frac{M_{h+1,i}}{M_{1,i}}=N_{h,i},
$$

fijando en cero el cociente inicial. Al normalizar las columnas de $I$ por su primera entrada y restar pares de columnas consecutivas de derecha a izquierda se obtiene

$$
\det M_{[l],I}=\left(\prod_{i\in I}M_{1,i}\right)
\sum_{J\prec I}\det N_{[l-1],J}.
$$

Aquí $[l]$ denota las primeras $l$ filas. Todos los menores indicados son sumas de monomios de coeficientes positivos. Tomando grados obtenemos la fórmula y (Band) permite seguir la evolución simultánea en todos los niveles. Se pasa a la recta entera por propagación finita de los relojes.

Con $X_{h,i}=-\rho_h i$ el importe es, salvo una constante que sólo depende de las pendientes y $l$,

$$
-\sum_{a=1}^l \rho_{(a)}i_a ,
\qquad \rho_{(1)}\ge\cdots\ge\rho_{(l)}
$$

para las primeras $l$ pendientes reordenadas. Para comprobarlo se resta $a-1$ a la coordenada de índice $a$ en cada nivel de (InterK). La intercalación pasa a ser débil en ambos extremos y los términos constantes se pueden omitir. Tras una traslación común todas las coordenadas son no negativas. Descompongamos cada valor entero en indicadores de que alcanza cada umbral positivo. Si $n_h$ cuenta las coordenadas que alcanzan un umbral en el nivel $h$, se tiene $n_h-n_{h+1}\in\{0,1\}$ con $n_{l+1}=0$. La contribución al objetivo es $-\sum_h\rho_h(n_h-n_{h+1})$, acotada superiormente por el negativo de la suma de las $n_1$ menores pendientes. Se alcanza simultáneamente para todos los umbrales etiquetando las coordenadas iniciales con las pendientes en orden decreciente y eliminando a cada paso $h$ la coordenada de etiqueta $\rho_h$, resolviendo empates en un orden fijo.

### 5.2. Leyes de grandes números y existencia

Si inicialmente los gradientes son estacionarios en espacio con densidades deterministas y primeros momentos finitos, independientes de los relojes futuros, para cada nivel

$$
\frac{X_{l,0}(t)-X_{l,0}(0)}t\longrightarrow v(\rho_l)
\qquad\text{en primera media}.              \tag{LLNK}
$$

En efecto en el cono de los $l$ destinos el costo de sustituir los datos iniciales por lineales en (InterK) es $o(t)$ en primera media, por el mismo argumento que en (LLNDos) y el número fijo de sumandos. Con los datos lineales, el máximo conjunto tiene velocidad $\sum_{a=1}^l v(\rho_a)$. El mayorante se obtiene quitando la disjunción. Para el minorante, en la primera duración $u=t^{2/3}$ hacia atrás procedemos en $l$ intervalos sucesivos de longitud $u/l$. En el intervalo $a$ se mueve sólo el camino $a$, hacia atrás a cada oportunidad durante una fracción $(l-a)/l$ del intervalo, mientras los otros se quedan. Los desplazamientos marginales son de Poisson con medias $(l-a)u/l^2$ y conservan el orden estricto requerido con probabilidad tendiente a uno, pues cada camino se mueve después de su vecino izquierdo. En el resto se concatenan óptimos en losas fijas en el orden de pendientes decrecientes. El argumento de martingala de (LLNDos) para cada par consecutivo muestra disjunción con probabilidad tendiente a uno. Restando los límites en $H_{l,0}$ y $H_{l-1,1}$ se obtiene (LLNK).

Para la existencia iniciamos los gradientes por redondeo estacionario de cada $\rho_l$, como en el caso de dos líneas. La conservación de las medias y la compensación dan para el promedio temporal la convergencia de las esperanzas de

$$
F_l=1+\lambda_{l,0}-c_l Y_{l,0}
\quad\text{a}\quad v(\rho_l)-c_l\rho_l .
$$

Aquí el término $C_{l-1,1}$ restado en la actualización de $X_{l,0}$ cancela en esperanza el término $C_{l-1,0}$ del incremento positivo. Al ser

$$
F_l\ge 1+\min(c_l,1-c_l)|Y_{l,0}|-
\sum_{h<l}|Y_{h,0}|,
$$

se pueden elegir pesos positivos $w_l$ decrecientes geométricamente con razón suficientemente pequeña de modo que $F=\sum_l w_l F_l$ domine una constante positiva por $\sum_l |Y_{l,0}|$. Hay ajuste de las medias de tiempo de las leyes y todo límite es estacionario por la propiedad de Feller. Por Fatou tiene primeros momentos finitos. Como en la prueba de (FlujoDos), las densidades aleatorias $\bar\rho_l$ son invariantes a tiempos fijos y al desintegrar se puede aplicar (LLNK). Así la esperanza límite de $F$ bajo esa ley es $\sum_l w_l\mathbb{E}[v(\bar\rho_l)-c_l\bar\rho_l]$, que domina el límite de los costos promediados. La igualdad y los minimizadores únicos dan simultáneamente todas las densidades requeridas. Por (LLNK) y compensación resulta también (FlujoK).

### 5.3. Unicidad por propagación a través de los niveles

Supongamos ahora $\rho_1\le\cdots\le\rho_k$. Escribamos $W_{l,i}=X_{l,i}-X_{l-1,i}$ para $l\ge2$. La pendiente de cada $W_l$ es $\rho_l-\rho_{l-1}\ge0$. Por el argumento de los supremos izquierdos en la prueba de unicidad para dos líneas, en cada prefijo se pueden encontrar valores al menos iguales a cualquier valor prescrito del mismo perfil. Esta propiedad se conserva en la preparación formal de cualquier lista finita de marcas. En efecto, la regla siguiente no aumenta el supremo global de $W_l$ y la lista deja intactos todos sus valores suficientemente a la izquierda. La lista formal, una vez fijada junto con los sitios requeridos, se realiza con probabilidad positiva congelando durante una unidad de tiempo las demás filas de un intervalo que los contiene y una fila de protección a cada lado. Se elige el intervalo con suficiente margen para que las diferencias de alturas empleadas no reciban influencia del exterior.

En una marca de $j$ tenemos

$$
W'_{l,j-1}=W_{l,j-1}-\lambda_{l-1,j},\qquad
W'_{l,j}=\max(W_{l,j},W_{l,j-1}-(C_{l-1,j}-Y_{l-1,j})).
$$

El siguiente procedimiento, usando sólo marcas de filas estrictamente menores que $j$, fuerza

$$
Y_{h,j}\ge C_{h-1,j}.                    \tag{ActK}
$$

Para $h=1$ basta hacer sonar $j-1$ suficientes veces. Para $h\ge2$ tomemos $n<j$ con $W_{h,n}\ge W_{h,j}$. Para $i=n+1,\ldots,j-1$ forzamos por inducción (ActK) a nivel $h-1$ en $i$ y luego hacemos sonar $i$. Durante la preparación $W_{h,i-1}$ no disminuye, pues sólo la fila $i$ podría disminuirlo. Al sonar $i$ se copia el máximo sin penalización. Así llegamos a $W_{h,j-1}\ge W_{h,j}$. Forzamos ahora (ActK) a nivel $h-1$ en $j$, preservando la última desigualdad. Entonces $Y_{h,j}\ge Y_{h-1,j}=C_{h-1,j}$. En todo el procedimiento se congelan las filas a la derecha hasta el extremo del intervalo que se desea proteger y la primera fila siguiente. Si los números de marcas o las elecciones de índices son aleatorios, se puede restringir a elecciones determinadas con probabilidad positiva en cada etapa.

La unicidad y la dependencia del pasado siguen por inducción en $l$. El primer nivel está dado por [A]. En un acoplamiento estacionario con los niveles inferiores comunes, las discrepancias de los gradientes de $W_l$ sólo se envían hacia la derecha. En la fila $i$ se transfiere la diferencia de los valores de

$$
(W_{l,i-1}-W_{l,i}-(C_{l-1,i}-Y_{l-1,i}))^+,
$$

y la contribución a la izquierda es común. La misma identidad de valor absoluto prohíbe cancelaciones. Si hubiese signos opuestos en $i<j$, tomaríamos dos valores altos en los prefijos a la izquierda de $i$ como en el caso de dos líneas con pendiente no negativa. Hacemos el mismo barrido reemplazando en cada paso la preparación de la marca en la fila $a$ por (ActK) de nivel $l-1$ en $a$. Esta operación es común a las dos copias, no disminuye ninguno de los dos $W_{l,a-1}$ y permite enviar toda la discrepancia al llegar al tramo $[i,j-1]$. Volveríamos a forzar una cancelación. Queda el orden global y por igualdad de densidades se obtiene igualdad de los gradientes. Para la dependencia del pasado se repite la prueba condicional de dos líneas, sustituyendo la primera línea común por todos los niveles inferiores, autónomos y ya determinados por los relojes del pasado. Esto termina la inducción.

### 5.4. Intercambio de líneas y unicidad en cualquier orden

La restricción de orden en el teorema anterior se puede quitar. Damos una transformación que intercambia dos pendientes adyacentes, preserva los premios conjuntos de órdenes superiores y conmuta con la evolución para los mismos relojes. En los gradientes satisface determinísticamente las relaciones del grupo simétrico, incluida la relación de trenza.

**Definición.** Trabajamos con perfiles bilaterales tales que $X_{l,i}=-\rho_l i+o(|i|)$ en ambos extremos de la recta. Si $\rho_h=\rho_{h+1}$ definimos $\mathcal{T}_h$ como la identidad. Para pendientes distintas ponemos

$$
\begin{aligned}
r_i&=X_{h+1,i}-X_{h,i},\\
R_i&=\begin{cases}
\sup_{j\ge i} r_j,&\rho_{h+1}>\rho_h,\\
\sup_{j<i} r_j,&\rho_{h+1}<\rho_h .
\end{cases}
\end{aligned}
$$

Los supremos son máximos finitos y $R$ tiene la misma pendiente asintótica que $r$. Definimos $\widehat X=\mathcal{T}_h X$ mediante

$$
\boxed{\widehat X_{h,i}=X_{h,i}+R_i,\qquad
\widehat X_{h+1,i}=X_{h+1,i}-R_{i+1}.}               \tag{PermK}
$$

Los demás perfiles quedan intactos. Se intercambian las pendientes y la aplicación está bien definida en gradientes, pues al cambiar las constantes aditivas sólo se permutan esas constantes. Los gradientes transformados siguen siendo integrables bajo una ley espacialmente estacionaria con primeros momentos finitos, por las cotas para los incrementos de las envolventes en (EnvDos).

La aplicación es involutiva. En efecto $\widehat r_i=r_i-R_i-R_{i+1}$. En el caso de la envolvente derecha, $\widehat r_j\le-R_{j+1}\le -R_i$ para $j<i$, con igualdad en la última caída estricta $R_j>R_{j+1}$ antes de $i$. En el caso de la envolvente izquierda, $\widehat r_j\le-R_j\le -R_i$ para $j\ge i$, con igualdad en la primera subida estricta $R_{j+1}>R_j$ con $j\ge i$. Existen esos índices por las pendientes. Así la nueva envolvente es $-R$. También se conserva la espera al invertir la orientación. Por ejemplo, si $\rho_{h+1}>\rho_h$,

$$
\widehat R_{i+1}-\widehat r_i=R_i-r_i .
$$

**Conmutación con los relojes.** En un sitio $j$ denotemos $Y=Y_{h,j}$, $Z=Y_{h+1,j}$, $D_i=R_{i-1}-R_i$. Los gradientes nuevos son $Y+D_j,Z-D_{j+1}$ y

$$
\max(Y+D_j,Z-D_{j+1})=\max(Y,Z).
$$

Para la envolvente derecha se tiene $0\le D_j\le(Z-Y)^+$, con igualdad en el mayorante si $D_{j+1}>0$, porque entonces $r_j=R_j$. Para la izquierda se tiene $0\le-D_{j+1}\le(Y-Z)^+$, con igualdad en el mayorante si $D_j<0$. Esto prueba la identidad. Por tanto todos los $C_{l,j}$ quedan iguales salvo posiblemente $C_{h,j}$.

En una marca de $j$ el par $r_{j-1},r_j$ sigue (Dos) con $p=(Y-C_{h-1,j})^+$ y $q=(C_{h-1,j}-Y)^+$. El único incremento posible de $R$ está en $j$. Vale $(D_j-q)^+$ para la envolvente derecha y $\max(D_j,-p)$ para la izquierda. Ambos valores coinciden, en el caso correspondiente, con

$$
\widehat C_{h,j}-C_{h,j}
=\max(C_{h-1,j},Y+D_j)-\max(C_{h-1,j},Y).
$$

Al sustituir en (LinK) queda probada la conmutación. Para los procesos estacionarios en la recta se justifican los supremos a lo largo de un horizonte acotado por los cortes sin marcas de (EnvDos). La aplicación es medible y conmuta con traslaciones espaciales en gradientes.

**Invariancia de los importes.** La transformación preserva $\mathcal{U}_l(I)$ de (InterK) para todo $l\ge h+1$ y toda lista $I$ de ese tamaño. Para cualesquiera enteros $a<b$,

$$
\max_{a\le j<b}\widehat r_j
=\max_{a\le j<b} r_j - R_a-R_b .                    \tag{IntPerm}
$$

Si $R_a=R_b$ esto es inmediato. Para la envolvente derecha con $R_a>R_b$ el máximo de $r$ en el intervalo es $R_a$, y el de $\widehat r$ es $-R_b$ por la última caída. Para la izquierda con $R_a<R_b$ se obtienen $R_b$ y $-R_a$ por la primera subida.

En (InterK) fijemos todas las listas salvo $I^{h+1}$. Escribamos $I^h=(i_1,\ldots,i_m)$ e $I^{h+2}=(k_1,\ldots,k_{m-2})$, con lista vacía si $m=2$. Las coordenadas $j_s$ de $I^{h+1}$ se eligen independientemente en los intervalos enteros

$$
[\,\max(i_s,k_{s-1}+1),\ \min(i_{s+1},k_s+1)\,),
\qquad 1\le s<m ,
$$

omitiendo condiciones con índices inexistentes. Sólo interesan listas fijas que admiten una intercalación. Los extremos de los intervalos, contados con multiplicidad, son todos los $i_s$ y todos los $k_s+1$. Por (IntPerm), el cambio en el máximo de $\sum_s r_{j_s}$ cancela exactamente los incrementos $\sum_s R_{i_s}+\sum_s R_{k_s+1}$ de los niveles vecinos. Esto demuestra la invariancia.

**Relación de trenza.** En gradientes, para cualesquiera pendientes asintóticas,

$$
\boxed{\mathcal{T}_h^2={\mathrm{Id}},\qquad
\mathcal{T}_h\mathcal{T}_{h+1}\mathcal{T}_h
=\mathcal{T}_{h+1}\mathcal{T}_h\mathcal{T}_{h+1}.}          \tag{Trenza}
$$

Los intercambios en pares disjuntos conmutan por definición. Basta trabajar con los tres perfiles implicados, renumerados desde uno. Si hay dos pendientes iguales, en cada palabra de la trenza se omite el intercambio de pendientes iguales y se usa la involución si quedan dos intercambios idénticos consecutivos. Supongamos ahora tres pendientes distintas. Ordenamos el resultado de ambas palabras con la misma sucesión adicional de intercambios hasta pendientes estrictamente crecientes. Ambas salidas tienen el mismo importe $\mathcal{U}_3$ en todas las ternas por la invariancia recién probada.

Para comprobar que esto las identifica en gradientes, sean $x=X_1$, $u=X_2-X_1$, $v_*=X_3-X_2$ en una salida ya ordenada. Tanto $u$ como $v_*$ tienden a $+\infty$ hacia la izquierda. Para $a<b<c$, (InterK) dice

$$
\begin{aligned}
\mathcal{U}_3(a,b,c)=x_a+x_b+x_c+
\max_{\substack{a\le i<b\\ b\le j<c}}
\left(u_i+u_j+\max_{i\le l<j}v_{*,l}\right).
\end{aligned}
$$

Fijemos un conjunto finito de parejas $(b,c)$ y tomemos $a\to-\infty$. Eventualmente la expresión se separa en una constante común y $\mathcal{U}_2(b,c)=x_b+x_c+\max_{b\le j<c}u_j$. En efecto, fijemos $d$ estrictamente menor que todos los $b$. Podemos exigir $l<d$ en la maximización. Si $l\ge d$, los valores de $v_{*,l}$ están acotados. Para $i$ suficientemente negativo conviene reemplazar $l$ por $i$, y para los demás $i$ el valor queda acotado frente al competidor $i=l=a$. Así la constante común es $x_a+\max_{a\le i\le l<d}(u_i+v_{*,l})$. Restando parejas se recuperan todas las diferencias de $\mathcal{U}_2$. Ahora, al enviar $b\to-\infty$, la diferencia $\mathcal{U}_2(b,c)-\mathcal{U}_2(b,c')$ vale eventualmente $x_c-x_{c'}$ por el mismo argumento. Quedan determinados los gradientes de $X_1$, y las listas consecutivas de dos y tres filas determinan los de $X_2,X_3$. Invirtiendo la sucesión adicional de intercambios se concluye (Trenza).

**Consecuencias.** Para cualquier orden de las pendientes expuestas del teorema de (FlujoK), una palabra fija de intercambios transforma todo equilibrio en uno con pendientes no decrecientes. Este último es único y función de los relojes del pasado. Invirtiendo la palabra se obtienen unicidad y la misma propiedad para el orden original. Por tanto se pueden realizar todos los equilibrios permutados en los mismos relojes con las identidades anteriores casi seguramente. En particular para $\delta>0$, al acoplar de esta manera e indicando entre paréntesis la pendiente base,

$$
Q_i^\delta(\rho)=Q_i^{-\delta}(\rho+\delta).
$$

Las esperas de los dos lados se identifican trayectoria a trayectoria. Además el valor conjunto $\mathcal{U}_k$ en cualquier lista de $k$ sitios es invariante bajo toda permutación si se transportan las constantes aditivas por (PermK). Con otras normalizaciones la afirmación exacta corresponde a diferencias de importes.

## 6. La presión y una espera estacionaria de la segunda línea

Trabajamos en un intervalo abierto con (CU). Todas las cotas son locales uniformes en la pendiente $\rho$, y los pequeños desplazamientos de pendiente se toman dentro de un compacto un poco mayor. Usamos

$$
2<p\le3,\qquad \xi=\frac{p+1}{2p},\qquad
\alpha=\frac{2}{p+1},\qquad \beta=\frac{2}{p-1}.
$$

Escribimos $S^\sigma$ para el gradiente estacionario de la segunda línea respecto de la primera de densidad $\rho$, con $\mathbb{E} S^\sigma_j=\sigma$. El caso $\sigma=0$ significa que las velocidades verticales de las dos líneas coinciden.

**Teorema.** Las siguientes estimaciones son equivalentes.

1. Se cumple $\Delta_b(\rho)\le C b^p$ para $b$ positivo pequeño, localmente uniforme.

2. La familia de variables $\delta^\beta Q_0^\delta$ es ajustada al tender $\delta\downarrow0$, donde

$$
\boxed{\displaystyle
Q_0^\delta=\sup_{n\ge0}\left(-\sum_{j=1}^n S_j^\delta\right).
}                                                          \tag{QGap}
$$

3. Para algún $q>1/(1-\alpha)$ se tiene

$$
\boxed{\displaystyle
\left\|\sum_{j=1}^n S_j^0\right\|_q
\le C_q n^\alpha,\qquad n\ge1 .}           \tag{CritS}
$$

Se puede sustituir la segunda condición por la de $Q_0^{-\delta}$ de (PrefDos). En el sentido directo, para todo orden finito $q\ge1$ se obtienen

$$
\|Q_0^\delta\|_q+\|Q_0^{-\delta}\|_q\le C_q\delta^{-\beta}
\qquad\text{y también (CritS).}                         \tag{MomQ}
$$

Para $p=3$ este enunciado admite un momento de orden estrictamente mayor que dos en (CritS). En la sección siguiente se llega hasta un cuantil. En (QGap) se puede pedir una sola tolerancia suficientemente pequeña en lugar de ajuste, como se precisa más adelante.

La espera admite una descripción que no requiere muestrear el nuevo equilibrio. Alimentamos dos primeras líneas ordinarias con los mismos relojes, la de mayor pendiente a la izquierda. Si sus pendientes son $\rho+\delta$ y $\rho$, sean $B,A$ sus alturas y $R=B-A$. Partiendo a tiempo $-T$ con $r_i=R_i$, la fórmula inicial de (Tel) es $B_i+A_j$ para $i<j$, por monotonía de $R$. Por (PasDos),

$$
Q_x^\delta=\lim_{T\to\infty}
\big[B_x(0)+A_{x+1}(0)-U^{B,A}_{x,x+1}(-T,0)\big] .    \tag{PerDos}
$$

El límite es creciente en $T$. En el caso de pendiente menor se intercambian los roles de las dos entradas. El premio inicial de la pareja siempre suma las dos alturas de sus orígenes en el orden indicado.

**Dinámica de la espera.** Con $p_j^A=(A_{j-1}-A_j)^+$ y $q_j^B=(B_j-B_{j-1})^+$, en una marca de $j$,

$$
(Q_{j-1}^\delta)'=Q_{j-1}^\delta+p_j^A,\qquad
(Q_j^\delta)'=\min(Q_j^\delta,Q_{j-1}^\delta+q_j^B).
\tag{ColDos}
$$

En efecto $D_j=R_{j-1}-R_j\ge0$ y $D_j>0$ fuerza $Q_{j-1}^\delta=0$ por (EnvDos). En la marca, $R_j$ sube $(D_j-q_j)^+$ y $r_j$ se actualiza por (Dos). Al restar se obtiene el mínimo de $Q_j^\delta+(D_j-q_j)^+$ y $Q_{j-1}^\delta+(q_j-D_j)^+$. Si el sumando extra del primer término es positivo el segundo es cero. Esto da la fórmula. Vale también para la construcción finita desde espera inicial cero, pues la envolvente se conserva. En particular, la espera con pendientes distintas se calcula con dos primeras líneas y una recursión de mínimos.

### 6.1. Cotas de todos los momentos a partir de la presión

Suponemos el primer punto del teorema. Ponemos $B_u=u^{1/p}$, $R_u=u^\xi$ en esta prueba. Por [H, (CarF)] y [G, (TubM)], para cada pendiente $s$ de nuestro compacto y $x$ fijo se dispone de los dos controles siguientes. Con $c_s=v'(s)$, $l=\lfloor c_s u\rfloor$ y $u\ge1$,

$$
\begin{aligned}
&\|h_x(0)-h_{x-l}(-u)+s l-uv(s)\|_q\le C_q B_u,\\
&\mathbb{P}\{\text{algún óptimo hacia }(x,0)
\text{ sale del tubo de radio }D R_u\}\le C_q D^{-q}.
\end{aligned}                                                     \tag{TubDos}
$$

El tubo de la segunda desigualdad sigue la característica hacia atrás durante $u$ unidades. Los órdenes pueden tomarse arbitrariamente grandes, con constantes dependientes del orden. El tiempo inicial de la optimización en la segunda desigualdad es $-u$.

**Refuerzo de los puentes disjuntos.** Para $m=\lfloor c_s u\rfloor$, dos semillas vecinas a desplazamiento $m$ y $D\ge2$ con $D\le u^{1/100}$, se pueden realizar dos puentes disjuntos con premios individuales de al menos

$$
uv(s)-s m-C D^5 B_u                            \tag{Pares}
$$

salvo probabilidad $C_q D^{-q}$, para cualquier $q$ fijo. La probabilidad de que alguno de los dos óptimos individuales supere $uv(s)-s m+D B_u$ es $\le C e^{-D}$ por Chernoff, cambiando la constante.

Precisamos la dependencia en $D$ de la construcción de [H, sección 4.3]. En las dos mitades se toman los nodos a distancia $u_j=u2^{-j-1}$ del extremo temporal más próximo hasta $u_J\in[u^{1/(2p)},2u^{1/(2p)})$. Sobre la recta central se usan desvíos opuestos $D(j+1)u_j^\xi$, con una fila adicional para el camino derecho. Cada intervalo se divide en $M_j=\lceil(C_0D(j+1))^{1/(1-\xi)}\rceil$ partes, de largo $l_j=u_j/(2M_j)$. Se redondean los extremos. Como $1/(1-\xi)\le4$, la menor duración crece al menos como una potencia de $u$, uniformemente en el rango de $D$. Los desplazamientos difieren de $c_s l_j$ en a lo sumo $2l_j^\xi$, tomando $C_0$ grande. Los tubos de radio una fracción pequeña de $D(j+1)u_j^\xi$ son disjuntos entre los dos caminos. El encaje entre óptimos estacionarios de [H, sección 4.3] y (TubDos) dan probabilidad total de fallo a lo sumo

$$
C_a\sum_{j<J} M_j(D(j+1))^{-a}
+ C\sum_{j<J}M_j e^{-d l_j}.
$$

Tomando $a$ grande se obtiene la cota deseada. La suma de déficits de los puentes sin restringir, sustituyendo por cero la altura en falta de acceso, tiene norma de orden $a$ acotada por

$$
C_a\sum_{j<J} M_j^{1-1/p} u_j^{1/p}
\le C'_a D^4 B_u .
$$

Se usa [F, (Pu)] con la elección de [G, (DosQ)] o [H, (PuFut)] con el orden aumentado, más la parábola dual y Minkowski. Al aplicar Markov a nivel $C D^5 B_u$ se obtiene el error requerido. En las dos piezas exteriores se usan saltos en la primera oportunidad, desde el lado en que las guías están separadas. El desplazamiento necesario es $c_s u_J+o(u_J)$ uniformemente, ya que $D(J+1)u_J^{\xi-1}=o(1)$. La separación domina $u_J^\xi$. Las desviaciones máximas de los conteos de Poisson hacen que el error sea menor que toda potencia inversa de $u$, y el costo determinista $O(u_J)$ queda absorbido. Esto prueba (Pares).

**Extender los orígenes.** Si se mueve el origen del camino izquierdo más a la izquierda, conservando los destinos y el otro origen, la pérdida respecto de los dos óptimos individuales no aumenta, siempre que haya acceso desde el nuevo origen. En efecto se toma un óptimo individual desde el nuevo origen y el camino izquierdo de la pareja previa. Su mínimo y su máximo espaciales son dos caminos válidos y su premio total se conserva. El mínimo sigue separado del camino derecho, y el máximo cobra a lo sumo el óptimo anterior de la izquierda. Esto prueba la afirmación. Vale la operación simétrica a la derecha. En los instantes de marca se utilizan las posiciones justo antes y justo después. La propiedad resulta de que no hay salto que cruce otro camino sin encontrarlo.

**Elección del corte.** Sean $s_1>s_2$ las dos pendientes con diferencia $\delta$, y $c_i=v'(s_i)$. Tomemos

$$
u=D^4\delta^{-1/(1-\xi)},\qquad
y_1=-\lfloor c_1 u\rfloor,\qquad y_2=1-\lfloor c_2 u\rfloor ,
\qquad D\ge2.
$$

Se puede aumentar $D$ por una constante fija. Por (CU), $(c_1-c_2)u\ge c_*D^{4(1-\xi)}R_u\ge c_*D R_u$. A partir de $(y_i,-u)$ hacia el pasado, las dos características se separan linealmente. Los óptimos de equilibrio hasta cualquier tiempo anterior $-T$ con $T\ge u$ pueden tomarse disjuntos salvo probabilidad $C_qD^{-q}$ uniforme en $T$. En efecto, en las primeras $u$ unidades hacia atrás se admiten tubos de radio una fracción de $\delta u$. En el anillo de antigüedad $[2^j u,2^{j+1}u]$ se permiten radios proporcionales a $2^j\delta u$. Por (TubDos) la suma de probabilidades está dominada por

$$
C_a\sum_{j\ge0}\big(D 2^{j(1-\xi)}\big)^{-a}.
$$

Se usan las restricciones de los óptimos a sus tramos finales, que siguen siendo óptimos con el perfil de equilibrio del corte anterior. En el último anillo incompleto se usa la duración disponible desde el empalme. Si $T-u<1$, se prolongan los dos óptimos hacia el pasado en equilibrio para aplicar la cota sobre un intervalo de longitud $u$. Cada tramo original se conserva porque se puede anteponer un óptimo desde cualquier corte anterior.

En $[-u,0]$ partimos de los dos puentes vecinos de (Pares) para $s_2$. Usamos allí $D_0=\max(2,D^{1/100})$, que entra en su rango para $\delta$ pequeña y $D$ grande. Movemos el origen izquierdo hasta $y_1$ por la operación anterior. El nuevo puente óptimo individual tiene el desplazamiento característico de $s_1$ y su déficit tiene momentos a escala $B_u$. Su falta de acceso tiene probabilidad exponencialmente pequeña. La pérdida conjunta respecto de los nuevos óptimos individuales es a lo sumo $C D_0^5 B_u$ salvo probabilidad $C_qD^{-q}$, elevando antes los órdenes necesarios. Al empalmar con los dos óptimos antiguos, (TubDos) controla las diferencias entre los valores estacionarios y los anclados en $y_i$. Concluimos que, para todo $T\ge u$, la pérdida de (PerDos) con pasado finito no supera $C D^5\delta^{-\beta}$ salvo probabilidad $C_qD^{-q}$. Aquí $B_u=D^{4/p}\delta^{-\beta}$. Por monotonía al mandar $T$ a infinito e integración en $D$ se obtiene (MomQ) para ambas orientaciones.

**El gradiente de densidad cero.** Por orden $S^{-\delta}\le S^0\le S^\delta$. Para $\sigma=\delta$ tenemos $r_i=R_i-Q_i^\delta$ y para $\sigma=-\delta$ tenemos $r_i=R_{i+1}-Q_i^{-\delta}$. En ambos casos la suma de $S^\sigma$ en $n$ sitios, menos $n\sigma$, tiene norma de orden $q$ acotada por $C_q(n^\alpha+\delta^{-\beta})$. En efecto el incremento centrado de $R$ es la diferencia de dos sumas centradas ordinarias, controladas por [F, (EspP)]. Elegimos $\delta=n^{\alpha-1}$ para $n$ grande, de modo que $n\delta=\delta^{-\beta}=n^\alpha$. Para los $n$ acotados se usa una $\delta$ fija pequeña. El encaje prueba (CritS) en todos los órdenes.

### 6.2. Qué obliga a ver un récord de presión

Para probar las dos implicaciones recíprocas usaremos el mismo hecho. Si falla la primera condición del teorema, hay pendientes $\rho$ en un compacto interior y escalas $T,H,R$ con

$$
T\to\infty,\qquad T^{1/p}=o(H),\qquad
R=\sqrt{TH},\qquad d=H/R=R/T\to0,\qquad R^\alpha=o(H).
\tag{EscDos}
$$

Las cantidades dependen del índice de la sucesión. Se parte de la selección [F, (Esc)] con $H=1/b$ y $t=1/\Delta_b(\rho)$, y se toma $T=\tau t$ con el múltiplo fijo de [G, (PunQ)]. Esto sólo cambia $R$ y $d$ por factores constantes. En particular $T\ge c_1 b^{-2}$. Si $d_0$ es la distancia de la pendiente seleccionada al borde del intervalo de selección, se tiene $d_0\ge c_2 b^{1/4000}$ y

$$
T\Delta_b(\rho+w)\le C\quad (|w|\le d_0/10^4),\qquad
\Delta_b(\rho+w)\le C b^2 \quad (|w|\le w_0),                  \tag{VentDos}
$$

con $w_0>0$ fijo suficientemente pequeño. La segunda cota es [B].

Desde un perfil inicial $A(0)$ de equilibrio en $\rho$, con independencia de los relojes posteriores, sean $A_x(T)$ sus alturas finales. Escribimos

$$
F_T=A_0(T)+A_1(T)-U^{A,A}_{0,1}(0,T)\ge0.
$$

Sea $c=v'(\rho)$, $y=-\lfloor cT\rfloor$. Para un origen $i$ y un destino $x$ definimos el déficit individual

$$
D_x(i)=A_x(T)-A_i(0)-H_{0,T}(i,x)
$$

con valor $+\infty$ sin acceso. Existen constantes $a_*,\pi_*>0$ tales que a lo largo de estos récords

$$
\mathbb{P}(F_T>a_* H)\ge\pi_* .                \tag{PerRec}
$$

**Prueba de la pérdida positiva.** Por [G, (PunQ)] existen $n=cT+O(R)$ determinista y $z,\pi>0$ fijos tales que

$$
\mathbb{P}\{H_{0,T}(-n,0)+\rho n-Tv(\rho)\ge zH\}\ge\pi.
$$

Sea $Y=A_0(T)-A_{-n}(0)+\rho n-Tv(\rho)$. Su media es cero y $\|Y^-\|_2\le C H$ por el puente directo de [F, (Pu), (ParPu)] y el argumento de falta de acceso de [G, (NecQ)]. Luego $\mathbb{P}(Y<zH/2)\ge d_*>0$ por Cauchy–Schwarz. Condicionalmente en el perfil inicial, la cola $q(v)=\mathbb{P}(Y>vH\mid A(0))$ es al menos $\pi$ para $v<z$. La altura de la punta 1 con el mismo centrado difiere de $Y$ en $-\eta_1(T)$, de primera media absoluta uniforme.

Para $0<e<z/8$ y $z/2\le v\le 3z/4$, en $\{Y>(v+2e)H\}$, salvo el suceso $\{F_T>eH\}\cup\{|\eta_1(T)|>eH\}$, hay dos certificados disjuntos de excedencias a nivel $vH$, uno para cada punta con el mismo centrado. Condicionado el perfil inicial, la demostración de [H, sección 4.2] se aplica primero con los posibles orígenes restringidos a una caja finita. Los dos eventos crecientes pueden tener umbrales distintos, pues cada uno tiene su propio certificado de marcas. Si basta una trayectoria sin marcas, se permite el certificado vacío. Aumentamos la caja hasta agotar todos los orígenes y usamos convergencia monótona. Por la desigualdad de ocurrencia disjunta así obtenida, al promediar resulta

$$
\mathbb{E} q(v+2e)\le \mathbb{E}[q(v)q_1(v)]
+\mathbb{P}(F_T>eH)+O((eH)^{-1}),
$$

donde $q_1$ es la cola condicional análoga de la segunda punta. La integral de $\mathbb{E}|q_1(v)-q(v)|$ en la recta es a lo sumo $\mathbb{E}|\eta_1(T)|/H$. Además $\mathbb{E}[q(v)(1-q(v))]\ge\pi d_*$ en el intervalo considerado. Al integrar, la diferencia entre las integrales de $\mathbb{E} q(v)$ y $\mathbb{E} q(v+2e)$ es a lo sumo $2e$. Por tanto

$$
(z/4)\pi d_*\le 2e+(z/4)\mathbb{P}(F_T>eH)+o(1).
$$

Basta elegir $e$ pequeño fijo. Esto da (PerRec) con una sola muestra de la dinámica.

**Exclusión de orígenes lejanos.** Fijemos $C_0$ grande. Para $x=0,1$, $L$ mayor que una constante y $LR\le C_0T$ se tiene

$$
\mathbb{P}\left\{\inf_{LR\le |i-y|\le 2LR}D_x(i)<c_3 L^2 H\right\}
\le C/L .                   \tag{LejDos}
$$

Además, salvo probabilidad exponencialmente pequeña en $T$, los dos conos de acceso quedan en $|i-y|\le C_0 T$.

Para probarlo ponemos $X_i=A_i(0)-A_y(0)+\rho(i-y)$. Como en [G, (UnPuR)], se tiene

$$
\mathbb{E}\max_{|i-y|\le R+2} X_i\le C H .
$$

En efecto, llamemos $i_*$ al primer maximizador del perfil inicial en esa ventana, con la corrección lineal de $X_i$. Se conecta sólo $i_*$ con $x=y+\lfloor cT\rfloor$ en tiempo $T$. Condicionalmente en el perfil inicial, la falta de acceso tiene probabilidad a lo sumo $C e^{-c_6 T}$ y el costo positivo del puente respecto de $Tv(\rho)-\rho(x-i_*)$ en acceso tiene primera media $O(H)$ por [F, (Pu), (ParPu)]. La variable $A_x(T)-A_y(0)+\rho(x-y)-Tv(\rho)$ tiene media cero y su parte negativa tiene primera media $O(H)$ por el mismo argumento desde $y$, con el camino vertical en caso de fallo. En acceso desde $i_*$, $X_{i_*}$ está acotada por la suma de la parte positiva de esta variable y el costo positivo del puente elegido. Al tomar esperanza queda a la izquierda al menos $(1-Ce^{-c_6 T})\mathbb{E} X_{i_*}$, pues el sitio se elige antes de revelar los relojes. La prueba vale también con ancla trasladada. Al concatenar intervalos desde el ancla en cada dirección resulta

$$
\mathbb{E}\max_{|i-y|\le 2LR}X_i\le C L H.              \tag{IniDos}
$$

Por otro lado el déficit de $A_x(T)$ respecto de $A_y(0)+Tv(\rho)-\rho(x-y)$ tiene parte positiva de primera media $O(H)$. Para los extremos en la corona, el premio lineal desde $i$ se acota por

$$
H_{0,T}(i,x)+\rho(x-i)-Tv(\rho)
\le W_T^x(\rho+w)-T v(\rho+w)
+K T w^2-w(x-i-cT).
$$

Usamos los dos signos de $w$ con $|w|=\lambda Ld$ y $\lambda>0$ pequeña fija. En el signo adecuado, los dos últimos términos suman a lo más $-c_4 L^2 H$. Elegimos $\lambda$ según $C_0$ para permanecer dentro de $w_0$. En la ventana pequeña de (VentDos), Chernoff a parámetro $b$ da error $C\exp(-c_5L^2)$ al reservar la mitad de la penalización. Fuera de ella, $w^2\gtrsim d_0^2\gg b$, de modo que el costo $CTb^2$ queda igualmente absorbido por una fracción de $L^2$. La desigualdad de Markov en (IniDos) y en el déficit de la punta prueba (LejDos). El cono de Poisson da la última afirmación.

### 6.3. Por qué basta una espera pequeña

Sea $B$ la altura del equilibrio vecino en $\rho+\delta$ con los mismos relojes. Su diferencia $R_i(s)=B_i(s)-A_i(s)$ es no creciente en $i$, con caída media por sitio $\delta$. Denotamos por $Q_T^{\delta,\rm fin}$ la pérdida al exigir disjunción para entradas $B,A$ en tiempo cero y puntas $0,1$ en $T$, de modo que $Q_T^{\delta,\rm fin}\le Q_0^\delta(T)$ por (PerDos).

Sea $a$ un origen óptimo de la primera punta en el perfil $A$, e $i<j$ los dos orígenes de una pareja óptima en el problema con $B,A$. Sea $L(i,j)$ la pérdida total de esa pareja al valorar ambos orígenes con $A$ en lugar de $B,A$, respecto de $A_0(T)+A_1(T)$. Entonces

$$
\begin{aligned}
\max\{F_T,D_0(i)+D_1(j)\}
&\le L(i,j)=Q_T^{\delta,\rm fin}+R_i(0)-R_0(T)\\
&\le Q_T^{\delta,\rm fin}+R_i(0)-R_a(0).
\end{aligned}                                                     \tag{CompDos}
$$

La última desigualdad sólo usa el óptimo ordinario desde $a$ como competidor para $B$.

Tomemos $L$ grande, fijo, y simultáneamente (LejDos) para las coronas de radios $2^lLR$, $l\ge0$, hasta el borde del cono. El error total es $O(1/L)+o(1)$. En el éxito $|a-y|\le LR$. Pedimos además que la oscilación de $R_i(0)$ en el intervalo de radio $2^{l+1}LR$ alrededor de $y$ sea a lo sumo $\epsilon (2^l L)^2 H$, incluyendo $l=0$. Por monotonía, su media es a lo sumo $C 2^l LR\delta$. El error total de esta nueva condición es

$$
C\delta/(\epsilon Ld).
$$

Primero fijamos $L$ para que el error inicial sea menor que $\pi_*/4$. Después tomamos $\epsilon<c_3/2$ con $\epsilon L^2<a_*/4$, y al final $\delta=\lambda d$ con $\lambda>0$ fijo suficientemente pequeño. Si $Q_T^{\delta,\rm fin}\le a_*H/4$, las cotas de (CompDos) excluyen $i$ en cualquiera de las coronas, aumentando $L$ si hiciera falta antes de fijar $\epsilon$. En la ventana central fuerzan $F_T\le a_*H/2$. Por (PerRec) obtenemos

$$
\mathbb{P}\{Q_0^\delta>a_* H/4\}\ge \pi_*/3
\qquad\text{para }\delta=\lambda d.         \tag{EsperaRec}
$$

El mismo argumento para $\rho-\delta$ pone el perfil vecino en la segunda punta, usa $j$ y un óptimo de $A$ hacia $1$, y la oscilación de la diferencia ahora creciente. En ambos casos

$$
\delta^\beta H=\lambda^\beta
\left(H^p/T\right)^{1/(p-1)}\longrightarrow\infty.
$$

Esto contradice (QGap). De hecho basta un cuantil uniforme de error menor que la constante de (EsperaRec) para las clases con los mismos márgenes de curvatura y velocidad. Para un criterio sin especificar constantes, basta ajuste. Por monotonía en $\delta$ basta comprobarlo en una sucesión de razones acotadas.

### 6.4. El criterio en la segunda línea de densidad cero

Supongamos (CritS). Iniciamos ahora $(A,r)$ en el equilibrio de segunda densidad cero con $r_y(0)=0$. Entonces $\mathbb{E} r_0(T)=0$ por (FlujoDos) y estacionariedad espacial. Para $l\ge1$,

$$
\left\|\max_{|i-y|\le l}|r_i(0)|\right\|_q\le C'_q l^\alpha. \tag{MaxS}
$$

En efecto en un intervalo diádico de tamaño comparable con $l$ se suman los máximos de incrementos de las particiones sucesivas. El nivel $j$ cuesta a lo sumo $C_q l^\alpha 2^{j(1/q-\alpha)}$, sumable porque $1/q<1-\alpha\le\alpha$.

Sea $(i,j)$ la pareja ganadora para la función inicial $A_i(0)+A_j(0)+\max_{i\le k<j}r_k(0)$ en la evolución de (Tel), y elijamos un $k$ que da el máximo. Por (Tel) se tiene

$$
r_0(T)=r_k(0)-L(i,j),\qquad
L(i,j)\ge\max(F_T,D_0(i)+D_1(j)),                          \tag{AnclaS}
$$

donde $L(i,j)$ se evalúa sobre los caminos elegidos. Usamos (MaxS) y (LejDos) para probar

$$
\mathbb{E} r_0(T)^+=o(H).
$$

En la región $|i-y|,|j-y|\le L R$ con $L$ grande fijo la contribución es $O_L(R^\alpha)=o(H)$. En las demás regiones clasificamos por la mayor de las dos distancias en coronas $M R$ a $2M R$, $M=2^lL$. En la excepción de (LejDos), Hölder y (MaxS) cuestan a lo sumo $C R^\alpha M^{\alpha-1+1/q}$ por corona. La serie es sumable por la hipótesis estricta sobre $q$. En el evento bueno se descuentan $c_3 M^2H$ en (AnclaS), con costo en primera media de la parte positiva a lo sumo

$$
C_q (M R)^{q\alpha}(M^2H)^{1-q}.
$$

La suma es $o(H)$ porque $q\alpha+2-2q<0$ y $R^\alpha=o(H)$. Fuera del cono elegido se usa la cola de Poisson, (MaxS) e independencia del perfil inicial y del radio de acceso. Esto demuestra la afirmación.

Por media cero $\mathbb{E}|r_0(T)|=o(H)$. En la ventana central (AnclaS) y (MaxS) obligan a $F_T/H\to0$ en probabilidad sobre ese evento. La probabilidad de que la pareja se halle en otra corona es a lo sumo $C/L+o(1)$. En efecto, salvo la excepción de (LejDos), habría que tener $|r_0(T)|\ge c_3 L^2H/2$ o bien $\max_{|k-y|\le2M R}|r_k(0)|\ge c_3 M^2H/2$ en alguna corona, lo que se descarta por las cotas anteriores. Al hacer $L\to\infty$ esto contradice (PerRec) y completa el teorema.

## 7. Un récord que controla también los tiempos largos

Fijamos $2<p\le3$. Suponemos (CU) y que falla la cota $\Delta_a(s)=O(a^p)$ en un compacto interior. Tomamos un intervalo compacto $I$ que contenga ese compacto en su interior y en el que siga valiendo la hipótesis. Por [G, (Pol)] hay $2<p_0<p$ con $\Delta_a(s)\le C a^{p_0}$ para $s\in I$, $0<a\le a_0$. Fijemos $2<p_-<p_0$. Para $\zeta\downarrow0$ maximizamos sobre ese mismo dominio

$$
\operatorname{dist}(s,\partial I)^{10^8}
\frac{\Delta_a(s)}{a^p}
\min\{1,(a/\zeta)^{p-p_-}\}.
$$

A $\zeta$ fijo se extiende continuamente por cero en $a=0$, gracias a $p_0>p_-$. El máximo diverge. En efecto, para cada cota propuesta se fija primero un par $(s,a)$ del compacto original cuyo cociente ponderado la supere y luego se toma $\zeta<a$. Si $(\rho,b)$ es un maximizador, escribimos

$$
d_0=\operatorname{dist}(\rho,\partial I),\qquad
m=\Delta_b(\rho)/b^p,\qquad t=1/(mb^p),\quad H=1/b,\quad R=\sqrt{tH}.
$$

Entonces $b\to0$, $m\to\infty$, $m b^{p-2}\to0$ y $d_0\ge c_1 b^{1/10^8}$, pues $m\le C b^{p_0-p}\le C/b$. Para $I_*=[\rho-d_0/10^9,\rho+d_0/10^9]$ se obtiene

$$
\Delta_a(s)\le 2m a^p\max\{1,(b/a)^{p-p_-}\},
\qquad s\in I_*,\quad 0<a\le a_0.                \tag{RecBi}
$$

En efecto, el cociente de pesos espaciales es a lo sumo $(1-10^{-9})^{-10^8}<2$ y el de los otros dos pesos se controla tanto si $b\le\zeta$ como si $b>\zeta$. En particular se conserva la selección necesaria para [G, (PunQ)] y (PerRec) con el exponente elegido. Para $a\ge b$ se tiene la misma mayoración que en [F, (Esc)], el radio de $I_*$ sigue siendo un múltiplo fijo de $d_0$ y $R^\alpha/H=m^{-1/(p+1)}$. En los usos de (VentDos) se toma el radio $d_0/10^9$.

### 7.1. Escalas y enunciados uniformes

Para $u\ge1$ definimos

$$
B_u=\begin{cases}
\min\{\sqrt u,(mu)^{1/p}\}, & u\le t,\\
H(u/t)^{1/p_-}, & u\ge t,
\end{cases}
\qquad R_u=\sqrt{uB_u},\quad a_u=R_u/u=B_u/R_u.                 \tag{EscBi}
$$

Las ramas se empalman porque $m b^{p-2}<1$. Para $w\ge u$,

$$
(w/u)^{1/3}\le B_w/B_u\le(w/u)^{1/2},\qquad
(w/u)^{2/3}\le R_w/R_u\le(w/u)^{3/4}.
$$

En particular $(R_w/R_u)^{1/2}\le B_w/B_u\le (R_w/R_u)^{2/3}$ y $a_w/a_u\le(w/u)^{-1/4}$.

Las siguientes estimaciones valen, desde un índice suficiente de la sucesión, para

$$
u\ge b^{-1/1000},\qquad |s-\rho|\le d_0/10^{10},\qquad
c_s=v'(s),\qquad 1\le q<\infty .
$$

En particular se admiten $u\ge t^{1/10}$ y $|s-\rho|\le C u^{-1/1000}$ para cada $C$ fijo. Las constantes no dependen de la escala ni de la pendiente en estos rangos. Para $|n-c_s u|\le C_0 R_u$, y para un intervalo $F$ de a lo sumo $1+R_u$ sitios,

$$
\begin{aligned}
&\|(uv(s)-sn-H^+(u,n))^+\|_q+
\|(W_u^x(s)-uv(s))^-\|_q\le C_{q,C_0} B_u,\\
&\mathbb{P}\{\max_{x\in F} W_u^x(s)>uv(s)+z B_u\}\le C e^{-z},
\qquad z\ge0 .
\end{aligned}\tag{PuBi}
$$

Para las alturas $h$ de equilibrio ordinario de pendiente $s$ y $l=\lfloor c_s u\rfloor$,

$$
\left\|\max_{|i|\le R_u}|h_i(0)-h_0(0)+si|\right\|_q
\le C_q B_u,             \tag{EspBi}
$$



$$
\|h_x(0)-h_{x-l}(-u)+s l-uv(s)\|_q\le C_q B_u.                 \tag{CarBi}
$$

Finalmente, para $D\ge1$, salvo probabilidad $C_qD^{-q}$, todo camino óptimo de equilibrio con destino $(x,0)$ tiene sus posiciones $y$ a tiempo $-w$ en

$$
|y-x+c_s w|\le D R_u,\qquad 0\le w\le u .       \tag{TubBi}
$$

### 7.2. Puentes y comparación de horizontes

Demostramos (PuBi) incluso para $u\ge u_0=b^{-1/30000}$ y $|s-\rho|\le d_0/(2\cdot10^9)$. Tenemos $d_0\gg u^{-1/1000}$ y $a_u\le u^{-1/4}$, con lo que el margen de velocidades de [F, (Pu)] se cumple por (CU). Tomamos $b_*=\gamma/B_u$ con $\gamma>0$ pequeño fijo. Para $B_u<\sqrt u$, (RecBi) permite en [F, (SupPu)]

$$
M_*=2m b_*^{p-3}\max\{1,(b B_u/\gamma)^{p-p_-}\},\qquad
M_*u/B_u^3\le 2\gamma^{p_--3}.
$$

En efecto, hasta $t$ se usa $mu/B_u^p=1$, $b B_u\le1$, y luego $mu/B_u^p=(bB_u)^{p_--p}$. Para $B_u=\sqrt u$ basta [B] con $M_*=C/b_*$. En ambos casos $u M_* b_*^3\le1$ y $(M_*u)^{1/3}\le C B_u$. Aplicamos [F, (Pu), (PuL), (ParPu)] usando $R_u^2/u=B_u$. La probabilidad de falta de acceso es $O(e^{-c_2u})$.

También $u\Delta_{1/B_u}(s)\le C$ por las mismas cotas. La supermultiplicatividad del momento exponencial de $W$ da la segunda línea de (PuBi) en un sitio por Chernoff. Para la ventana se prolonga desde su ganador durante otras $u$ unidades hasta el entero más cercano al centro de $F$ más $c_su$. Por la primera línea de (PuBi), el puente independiente con la inclinación $s$ cobra al menos $uv(s)-C B_u$ con probabilidad condicional $\ge1/2$. Se aplica Chernoff en ese destino fijo a tiempo $2u$ con parámetro $1/B_u$.

Para el paso al equilibrio explicitamos la modificación de [F, (OrdP)]. Sea $Y_x^r$ la altura en cero menos la altura en $n$ al evolucionar desde $-ri$ en el instante $-x$, con relojes comunes y $n\ge1$. Por (CU) fijemos $\kappa,K>0$ tales que

$$
\kappa h^2\le v(s+h)-v(s)-c_s h\le K h^2
$$

para $h$ pequeño. Elegimos $\theta>0$ pequeño y luego $L$ fijo con $\theta L^{1/4}\ge2$. Si $x\ge u_0$, $a_x\le a\le d_0/10^{10}$, $0\le a'\le\theta a$, $n\le\kappa a x/4$ y $|s-\rho|\le d_0/10^{10}$, salvo probabilidad $C_q(a/a_x)^{-q}$,

$$
Y_x^{s-a}\le Y_{Lx}^{s-a'},\qquad
Y_x^{s+a}\ge Y_{Lx}^{s+a'}.                           \tag{OrdBi}
$$

En el horizonte corto todo óptimo de pendiente $s+\sigma a$, $\sigma=\pm1$, tiene desplazamiento $k$ con $\sigma(k-c_s x)\ge3\kappa ax/4$. En efecto se comparan $W_x(s+\sigma a)$ y $W_x(s)$ en el mismo destino, admitiendo errores $\epsilon x a^2$ por (PuBi), donde $x a^2/B_x=(a/a_x)^2$.

En el horizonte largo con pendiente $r=s+\sigma a'$, si la última losa de duración $x$ tiene premio $A(k)$ y desplazamiento $k$, entonces

$$
A(k)+rk\le x v(r)+(4K\theta^2+\epsilon)x a^2-\theta a|k-c_s x|
$$

simultáneamente en $k$, comparando con $W_x(r\pm\theta a)$ en el destino. El premio total anclado es al menos $Lx v(r)-\epsilon x a^2$. Estas cotas tienen el error admitido por (PuBi), pues $L$ es fijo. Elegimos $\theta$ y después $\epsilon$ de modo que $4K\theta^2+2\epsilon\le\kappa\theta/8$ y $2\epsilon\le\kappa/4$. Para

$$
j\kappa ax/4\le |k-c_s x|<(j+1)\kappa ax/4,\qquad j\ge1,
$$

la losa anterior debería aportar una excedencia de al menos $j\kappa\theta x a^2/8$ en su perfil lineal de pendiente $r$. Cada corona se cubre con $C(1+a/a_x)$ ventanas de radio comparable a $R_{(L-1)x}$. Por (PuBi) el costo total es a lo sumo

$$
C(1+a/a_x)\sum_{j\ge1} e^{-c_3 j(a/a_x)^2}.
$$

Así, el desplazamiento largo en la losa final dista a lo sumo $\kappa ax/4$ de $c_s x$. Para el signo positivo el óptimo corto desde $n$ queda a la izquierda del largo desde cero en el corte. Para el negativo el corto desde cero queda a la derecha del largo desde $n$. Al cruzarse se pueden intercambiar sus colas y resulta (OrdBi).

### 7.3. Máximos espaciales y trayectorias

Fijemos $u\ge u_0$, $1\le n\le R_u$ y $1\le D\le u^{1/10}$. Tomamos $a=C_4 D a_u$ con $C_4\ge\max(1,4/\kappa)$. Es $o(d_0)$ uniformemente. Para $T\ge Lu$ escribimos $T=L^J x_0$ con $u\le x_0<Lu$. Iteramos (OrdBi) con $x_j=L^j x_0$, $a_j=\theta^j a$ hasta el penúltimo nivel y $a_J=0$. Como $a_j/a_{x_j}\ge 2^j C_4 D$ para $j<J$ y $a_j x_j$ crece hasta ese nivel, los errores suman $O_q(D^{-q})$. Obtenemos

$$
Y_{x_0}^{s-a}\le Y_T^s\le Y_{x_0}^{s+a}.
$$

En los extremos de los perfiles cortos aplicamos (PuBi) y usamos $na\le C_4 D B_u$. Redondear la entrada con fase uniforme altera las diferencias a lo sumo en dos unidades. Al promediar en $T$ y pasar al equilibrio por [A], como en [F, (EspP)], queda para $X_i=h_i(0)-h_0(0)+si$

$$
\mathbb{P}\{|X_n|> C_5 D B_u\}\le C_qD^{-q}.
$$

La convergencia usada aquí vale porque el contacto bilateral en $s$ fuerza la unicidad del minimizador para $c_s$. Integrando hasta $D=u^{1/10}$ y usando Cauchy–Schwarz en la última excepción con un orden de cola suficientemente alto se obtiene $\|X_n\|_q\le C_qB_u$. Basta la cota cruda $\|X_n\|_{2q}\le C_q n$ por los momentos locales uniformes de [G, (Pol)]. Vale también para incrementos trasladados.

Para $u\ge u_1=b^{-1/3000}$ pasamos al máximo por subdivisiones diádicas de $[0,\lfloor R_u\rfloor]$. En el nivel $j$ con longitud $r=2^{-j}R_u\ge R_{u_0}$ aplicamos la cota anterior a la escala $R_w=2r$ para absorber redondeos. El máximo de los $O(2^j)$ incrementos tiene norma a lo sumo $C_q 2^{j/q-j/2} B_u$ por (EscBi). Bajo la última subdivisión basta multiplicar el máximo de los incrementos unitarios por $C R_{u_0}$. Su costo en norma es a lo sumo $C_q R_{u_0}R_u^{1/q}\le C_q B_u$ para $q\ge8$, pues $u_0\le u^{1/10}$ y $B_u\ge u^{1/3}$. Sumando y tratando de igual modo las posiciones negativas se prueba (EspBi), elevando antes $q$ si hace falta.

Sea $y=x-l$ y escribamos $X_i=h_{y+i}(-u)-h_y(-u)+si$. La parte negativa de (CarBi) para $u\ge u_1$ se domina con (PuBi) desde $y$. En falta de acceso se usa la trayectoria vertical desde $x$, los momentos locales y la probabilidad exponencial de la excepción. Para la parte positiva, cada contribución desde $y+i$, con el centrado de (CarBi), se acota por

$$
X_i-a_u|i|+C B_u+
\max_{\sigma=\pm1}\{W_u^x(s+\sigma a_u)-uv(s+\sigma a_u)\}.
$$

Se tomó el signo opuesto al de $i$ y se usó $u a_u^2=B_u$. En la corona $2^jR_u\le |i|<2^{j+1}R_u$ el máximo de $|X_i|$ tiene norma de cualquier orden $k$ a lo sumo $C_k 2^{2j/3}B_u$ por (EspBi) a mayor escala. La penalización es al menos $2^jB_u$. Así la norma de orden $q$ del exceso positivo en la corona es a lo sumo $C_{k,q}2^{j(1-k/(3q))} B_u$, usando $(x-a)_+^q\le x^k a^{q-k}$ para $x\ge0$, $k>3q$. La suma, la ventana central y (PuBi) prueban (CarBi). Si algún origen óptimo dista al menos $D R_u$ de $y$, en una corona con $2^{j+1}\ge D$ debe compensarse la misma penalización con el máximo espacial, las fluctuaciones lineales o la parte negativa de (CarBi). Markov de orden arbitrario da probabilidad $\le C_q D^{-q}$.

Finalmente para $u\ge b^{-1/1000}$ repetimos [G, (TubM)] hasta celdas de duración entre $\sqrt u$ y $2\sqrt u$, aún por encima de $u_1$. En el nivel $j$ de celdas de duración $w=u2^{-j}$ admitimos un error $d_j=\gamma D R_u 2^{-j/4}$ con $\sum d_j\le D R_u/8$. Por celda verificamos en una malla de paso a lo sumo $d_j/4$ que los orígenes de los destinos a distancia hasta $2 D R_u$ de la característica tengan error a lo sumo $d_j/2$. Se incluye un punto de malla a cada lado de la ventana. Por monotonía de los orígenes extremos esto basta para el error $d_j$ en toda la ventana. Por estacionariedad, independencia de los relojes futuros y la cota de orígenes, el costo de unión es a lo sumo

$$
C_k\sum_{j\ge0} 2^{5j/4}\big(D\,2^{(2/3-1/4)j}\big)^{-k}
\le C_q D^{-q}
$$

para $k$ grande. Cualquier nodo se alcanza desde el final con a lo sumo una celda de cada nivel. Los tramos de los óptimos siguen maximizando con el perfil en cada corte. Entre los últimos nodos basta la monotonía de las trayectorias y $2\sqrt u=o(R_u)$. Esto prueba (TubBi).

### 7.4. Un solo cuantil del gradiente de la segunda línea

El siguiente criterio incluye el caso de primer momento y también admite cuantiles sin hipótesis de momentos a la escala buscada. Suponemos (CU) en el intervalo abierto. Las condiciones se entienden localmente uniformes.

**Teorema.** Con $2<p\le3$ y $\alpha=2/(p+1)$, para $\Delta_b(\rho)=O(b^p)$ es necesario y suficiente que, para algún $C<\infty$ en cada compacto interior,

$$
\boxed{\displaystyle
\mathbb{E}\left|\sum_{j=1}^n S_j^0\right|\le C n^\alpha
\qquad (n\ge1).}                            \tag{UnoS}
$$

Basta incluso, para cada diádico $N$ grande, una sola longitud $n\in[N,2N]$ tal que

$$
\mathbb{P}\left\{\left|\sum_{j=1}^n S_j^0\right|>
C n^\alpha\right\}\le\epsilon_* .
\tag{CuantS}
$$

La constante de tolerancia se elige suficientemente pequeña antes de $C$, según los márgenes de la selección. Se puede pedir ajuste a lo largo de una sucesión de razón acotada y prescindir así de la constante de tolerancia. El sentido directo se deduce de (MomQ).

**Regularidad del campo estacionario en las escalas seleccionadas.** Supongamos un fallo de la potencia $p$ y usemos la selección bilateral precedente. Para toda ventana de tamaño $l$ escribimos $W(l)=B_u$ donde $R_u=l$. En particular $W(R)=H$. De las potencias que definen $B_u$ se sigue

$$
\frac{W(l)}H\le
\begin{cases}
(l/R)^{1/2},&1\le l\le R,\\
(l/R)^{2/3},&l\ge R .
\end{cases}                                                  \tag{EscS}
$$

El posible cambio a la escala global $B_u=\sqrt u$ para $u$ pequeño sólo disminuye $W(l)$ en la primera cota. Para cada $q\ge8$ y cada $h>0$ fijo, desde un índice que puede depender de $h$, afirmamos que para $l\ge hR$

$$
\left\|\max_{|i-y|\le l}|r_i(0)-r_y(0)|\right\|_q
\le C_q W(l)                 \tag{OscS}
$$

con $r$ de densidad cero y $C_q$ independiente de $h$.

Damos los detalles de la transferencia de (MomQ). Si $R_u=l$ y $u\ge t^{1/10}$, tomamos $\delta=B_u/R_u$. Esta cantidad es a lo sumo $u^{-1/4}$ y las dos pendientes vecinas quedan en el margen de los controles bilaterales. Se obtiene

$$
\|Q_0^\delta\|_q+\|Q_0^{-\delta}\|_q\le C_q B_u.
\tag{QB}
$$

En efecto en la prueba de empalme de (MomQ) se usa ahora el tiempo $v_0=D^4u$. La separación relativa inicial satisface $\delta v_0/R_{v_0}\ge D$, pues $R_v/R_u\le(v/u)^{3/4}$ para $v\ge u$. La misma estimación da un crecimiento al menos $2^{j/4}$ en los anillos sucesivos. Por (TubBi) se suman los errores. En la primera ventana, si la antigüedad disponible es inferior al umbral de (TubBi), se prolonga el óptimo hacia atrás en el equilibrio hasta completar $v_0$. En cada anillo posterior se usa la duración entera desde el empalme hasta el extremo más antiguo que se observa. Para los puentes disjuntos de duración $v_0$ se repite la prueba de (Pares) con $R_{u_j}$ en las guías, $M_j=\lceil(C_0D_0(j+1))^4\rceil$, $D_0=\max(2,D^{1/100})$, y se detiene en $u_J\asymp v_0^{1/6}$. Los subintervalos tienen longitud al menos una constante por $v_0^{1/6-4/100}/\log^4(e+v_0)$, superior a $b^{-1/1000}$ en los récords avanzados. Aquí usamos $D_0\le v_0^{1/100}$ para $D$ grande y $t\gtrsim b^{-2}$. Los desvíos por subintervalo están en (PuBi) porque $R_{u_j}/R_{l_j}\le(u_j/l_j)^{3/4}$. Los costos suman en norma a lo sumo $C_q D_0^4 B_{v_0}$ por $B_l/B_v\le(l/v)^{1/3}$ para $l\le v$. En el cierre de los tubos, $D_0(J+1)u_J^{-1/4}=o(1)$. Se usan además (CarBi) para los dos anclajes y la operación de extender el origen más a la izquierda. Así la pérdida no supera $C D^5B_u$ salvo probabilidad $C_aD^{-a}$ de cualquier orden, ya que $B_{v_0}\le D^2B_u$. Se pasa al pasado infinito como antes.

Con (EspBi), las dos sumas ordinarias de longitud $l$ tienen incrementos centrados de norma a lo sumo $C_q B_u$. Usando (QB) y $l\delta=B_u$, el orden entre $S^0$ y $S^{\pm\delta}$ da la misma cota para la suma de $S^0$. Para esas longitudes se detiene el encadenamiento en cajas de longitud $l_0=\lceil R_{t^{1/10}}\rceil\le C t^{3/40}$. En cada caja pequeña se usa la cota lineal por suma de $|S^0|$, con momentos locales de todo orden uniformes por el régimen global de exponente dos. Su máximo entre $O(1+l/l_0)$ cajas cuesta $C_q l_0(1+l/l_0)^{1/q}$, que es $o(H)$ para $l$ comparable con $R$ tomando $q$ grande. Para $l\ge R$ queda absorbido en $C_q W(l)$, pues $W(l)/H\ge(l/R)^{1/2}$ y $H\gtrsim t^{1/3}$, $R\le C t^{3/4}$. En los niveles restantes la suma de las cotas de los máximos converge con razón $2^{1/q-1/2}$. Esto demuestra (OscS) para todas las longitudes utilizadas, aumentando $q$ si hace falta. Más precisamente, para todo $l\ge l_0$ el mayorante obtenido es

$$
C_q\{W(l)+l_0(1+l/l_0)^{1/q}\}.                    \tag{CorteS}
$$

No se necesita (OscS) sin el segundo término a longitudes que se hagan pequeñas respecto de $R$ durante la selección.

**Paso del cuantil al máximo local.** Para cada $L$ fijo, si se cumple (UnoS), el máximo en $|i-y|\le LR$ dividido por $H$ tiende a cero en primera media. En una malla con separación $hR$, $h>0$ fijo, basta la estimación puntual, pues $R^\alpha/H\to0$. Los restos se acotan en primera media por $C_L h^{1/2-1/q}+o(1)$ mediante (CorteS) y unión de $O_L(1/h)$ cajas. Se hace $h\downarrow0$.

Para (CuantS) se toma el primer diádico $N\ge hR$ y la longitud $n$ que da el cuantil. La malla se traza con ese paso $n\in[hR,4hR]$. Por estacionariedad y Hölder con (CorteS), la primera media de cada incremento completo, dividida por $H$, es a lo sumo

$$
C(4hR)^\alpha/H+C_q h^{1/2}\epsilon_*^{1-1/q}
+o(1).
$$

Por lo tanto el límite superior para la norma uno del máximo normalizado es

$$
C_L\big(h^{1/2-1/q}
+h^{-1/2}\epsilon_*^{1-1/q}\big).         \tag{MallaS}
$$

Primero se puede elegir $h$ y luego $\epsilon_*$ para que esta cantidad sea tan pequeña como haga falta. El mismo argumento vale con cualquier razón fija de coronas, con las constantes correspondientes. También basta un cuantil unilateral, de cualquiera de los dos signos. En efecto el incremento completo $Z$ tiene media cero y $\mathbb{E}|Z|=2\mathbb{E} Z^+=2\mathbb{E} Z^-$. Otra posibilidad es un cuantil bilateral alrededor de un centro determinista arbitrario. Se pasa entonces a la diferencia con una copia independiente $Z'$, duplicando el umbral y el error. Se aplica (CorteS) a las dos copias y se utiliza $\mathbb{E}|Z|\le\mathbb{E}|Z-Z'|$.

**Cierre.** Recordemos que en (AnclaS) el tiempo es $T=\tau t$ y el radio de (EscDos) es $\sqrt\tau R$. Se absorbe este factor fijo en las constantes de (LejDos). En la prueba de (AnclaS), por (CorteS) la norma de orden $q$ del máximo en una corona de radio $MR$ cuesta a lo sumo $C_q M^{2/3} H$. Luego el costo en primera media de la parte positiva de $r_0(T)$, dividido por $H$, debido a las coronas de radios mayores o iguales que $LR$, es a lo sumo

$$
C_q\sum_{M=2^jL,\ j\ge0}
\big(M^{-1/3+1/q}+M^{2-4q/3}\big)+o(1).
$$

Usamos (LejDos), que sigue siendo válida con el margen de la selección bilateral, y el cono exterior de Poisson. Elegimos $q$ grande y después $L$ grande para hacer pequeña esta cantidad. La ventana central se trata con (MallaS). Por media cero se controla así $\mathbb{E}|r_0(T)|/H$. La probabilidad de que gane una pareja de una corona exterior se acota a su vez por

$$
C/L+\frac{2\mathbb{E}|r_0(T)|}{c_3 L^2H}
+C_q\sum_{M=2^j L,\ j\ge0} M^{-4q/3}+o(1)
$$

por la misma comparación. En la ventana central se tiene $F_T\le\max_{|i-y|\le LR}|r_i(0)|+|r_0(T)|$. Se eligen las constantes en el orden indicado para que la probabilidad de $F_T>a_*H$ sea estrictamente menor que $\pi_*$. Esto contradice (PerRec) y prueba el teorema.

## 8. Una sola longitud espacial para la espera

Bajo las hipótesis de (QGap), fijamos un compacto de pendientes, $\delta>0$ pequeño y un tiempo de observación. En esta sección $S_j=S_j^\delta$ es el gradiente de la segunda línea, de media $\delta$, y $Q_i=Q_i^\delta$ es la espera de (EsperaDos). Todos los criterios suficientes se entienden uniformemente en ese compacto. Las estimaciones de esta sección sólo usan estacionariedad espacial y primer momento de $S$, salvo cuando se explicita una hipótesis adicional. En particular no supondremos $\mathbb{E} Q_i<\infty$.

### 8.1. Un bloque y una condición de persistencia

Para un entero $L\ge1$ definimos

$$
X_j=\delta-S_j,\qquad
H_{i,L}=\max_{0\le n\le L}\sum_{j=i+1}^{i+n}X_j.
$$

Se tiene

$$
\boxed{\mathbb{E}\min(Q_i,\delta L)\le\mathbb{E} H_{i,L}
=\sum_{l=1}^L\mathbb{E}\left[\left(\min_{1\le n\le l}
\sum_{j=1}^n(S_j-\delta)\right)^+\right].}             \tag{BloEs}
$$

En efecto, la recursión espacial de Lindley corre de derecha a izquierda,

$$
Q_i=(Q_{i+1}-S_{i+1})^+,\qquad
Q_i=\max\left\{\max_{0\le n\le L}
\left(-\sum_{j=i+1}^{i+n}S_j\right),
Q_{i+L}-\sum_{j=i+1}^{i+L}S_j\right\}.
$$

En la segunda fórmula todas las opciones están dominadas por $H_{i,L}+(Q_{i+L}-\delta L)^+$. Como $|Q_i-Q_{i+L}|\le\sum_{j=i+1}^{i+L}|S_j|$, la diferencia tiene media cero, truncando ambas variables al mismo nivel y pasando al límite. Se obtiene la desigualdad. Para la identidad, escribimos $H_{i,l}=(X_{i+1}+H_{i+1,l-1})^+$. Como $\mathbb{E} X_{i+1}=0$, la diferencia de las esperanzas de los máximos de longitudes $l$ y $l-1$ es

$$
\mathbb{E}(-X_{i+1}-H_{i+1,l-1})^+
=\mathbb{E}\left[\left(\min_{1\le n\le l}
\sum_{j=1}^n(S_j-\delta)\right)^+\right].
$$

Se suma en $l$, con $H_{i,0}=0$. El cambio de signo es esencial y no se ha usado reversibilidad espacial.

**Consecuencia para la presión.** Tomemos $K\ge1$ y $L=\lfloor K/\delta^2\rfloor$. Por (BloEs),

$$
\mathbb{P}\{\delta Q_i>K\}\le \frac{\mathbb{E} H_{i,L}}{\delta L}.
$$

Así, para el ajuste en (QGap) basta que

$$
\lim_{K\to\infty}\limsup_{\delta\downarrow0}
\sup_\rho\frac{\mathbb{E} H_{i,\lfloor K/\delta^2\rfloor}}
{\delta\lfloor K/\delta^2\rfloor}=0 . \tag{MaxEs}
$$

Una sola sucesión $K\to\infty$ basta por monotonía de la cola. Se pide sólo el máximo en una dirección y a una longitud final, con control en primera media. Por ejemplo, una cota $C\sqrt L$ da error $O(K^{-1/2})$. Para esa cota bastaría que el término de índice $l$ en (BloEs) fuera a lo sumo $C/\sqrt l$ hasta $L$, es decir, que el exceso inicial que sobrevive a todos los cortes hasta $l$ tuviera ese orden de primera media.

**Separación del campo crítico y la respuesta en pendiente.** Con el acoplamiento ordenado definimos $D_j^\delta=S_j^\delta-S_j^0\ge0$, de media $\delta$. Para (MaxEs) bastan las dos hipótesis siguientes en $L=\lfloor K/\delta^2\rfloor$, con $o(1)$ en el orden de límites de (MaxEs),

$$
\begin{aligned}
\mathbb{E}\max_{0\le n\le L}\left(-\sum_{j=1}^n S_j^0\right)
&=o(\delta L),\\
\mathbb{P}\left\{\sum_{j=1}^L D_j^\delta<(1-\epsilon)\delta L\right\}
&=o(1)\qquad (\epsilon>0).
\end{aligned}                                                     \tag{RespEs}
$$

Para la segunda condición se exige el límite en todo $K\to\infty$. En efecto,

$$
H_{0,L}\le\max_{0\le n\le L}\left(-\sum_{j=1}^n S_j^0\right)
+\max_{0\le n\le L}\left(n\delta-\sum_{j=1}^n D_j^\delta\right).
$$

Para un entero $b\ge2$ fijo usamos la segunda hipótesis en las $b$ longitudes $\lfloor jK/(b\delta^2)\rfloor$, $1\le j\le b$. Con probabilidad tendiente a uno el segundo máximo queda acotado por $\epsilon\delta L+\delta(L/b+2)$, tomando para cada $n$ el punto de la malla inmediatamente anterior y usando $D_j^\delta\ge0$. En el fallo cuesta a lo sumo $\delta L$. Hacemos $b\to\infty$ y $\epsilon\downarrow0$. Este argumento permite trabajar con un único campo de media cero y con un cuantil inferior de la masa añadida al cambiar la pendiente.

### 8.2. Una covarianza con la espera vecina

Hay también un criterio de predicción que evita los máximos de bloques. Para $M>0$ definimos $\phi_M(x)=\min(1,(x-M)^+/M)$. Entonces

$$
\boxed{\begin{aligned}
\delta\,\mathbb{P}\{Q_i\ge 2M\}
&\le -\operatorname{Cov}(S_{i+1},\phi_M(Q_{i+1}))\\
&\hspace{6mm}+\mathbb{E}\min\left(|S_{i+1}|,\frac{S_{i+1}^2}{2M}\right).
\end{aligned}}                                                    \tag{CovEs}
$$

En efecto $F(x)=\int_0^x\phi_M(u)\,du$ se anula en números negativos, es de Lipschitz uno y su derivada tiene constante $1/M$. Por Lindley, $F(Q_i)=F(Q_{i+1}-S_{i+1})$. La diferencia con $F(Q_{i+1})$ es integrable y tiene media cero, de nuevo por truncación. El resto tras restar el término lineal está entre cero y el mínimo de (CovEs), integrando la diferencia de derivadas y usando que ambas pertenecen a $[0,1]$. Por tanto $\mathbb{E}[S_{i+1}\phi_M(Q_{i+1})]$ es a lo sumo la esperanza de ese mínimo. Esto prueba (CovEs) porque $\mathbb{E} S_{i+1}=\delta$.

Con $M=K/\delta$ bastaría que ambos términos del mayorante fueran por arriba $o(\delta)$ en los límites de (MaxEs). En el primero se puede sustituir $S_{i+1}$ por su esperanza condicionada a $\sigma(S_j:j\ge i+2)$, ya que $Q_{i+1}$ usa sólo esas coordenadas. Si hay segundo momento uniforme, el segundo término ya es $O(\delta/K)$.

Para un control de primera media de la espera puede usarse el mismo cálculo con derivada $\min(x^+,M)$, si hay segundo momento de $S$. Da

$$
\delta\,\mathbb{E}(Q_i\wedge M)\le
-\operatorname{Cov}(S_{i+1}, Q_{i+1}\wedge M)
+\tfrac12\mathbb{E} S_{i+1}^2 .                  \tag{MedEs}
$$

Por tanto basta acotar inferiormente la covarianza en (MedEs) uniformemente en el truncamiento y los parámetros, junto con un segundo momento uniforme. Estas son condiciones suficientes. La conservación y la fórmula de flujo por sí solas no justifican las cotas de persistencia o de predicción propuestas.

### 8.3. Una equivalencia crítica de persistencia

En el régimen cúbico se puede eliminar incluso el máximo espacial del enunciado. Sea

$$
b_\delta(l)=\mathbb{E}\left[\left(\min_{1\le n\le l}
\sum_{j=1}^n(S_j^\delta-\delta)\right)^+\right].
$$

Es una función no creciente de $l$. Bajo (CU), con la misma uniformidad en compactos que antes,

$$
\boxed{\Delta_a(\rho)=O(a^3)
\quad\Longleftrightarrow\quad
b_\delta(l)\le C l^{-1/2}\quad
(l\ge1,\ 0<\delta\le\delta_0).}                    \tag{PersDos}
$$

En otros términos, el miembro derecho se refiere a la integral en $u\ge0$ de la probabilidad de que las $l$ primeras sumas de $S^\delta$ estén todas por encima de $n\delta+u$ en el corte $n$.

La suficiencia sigue de (BloEs) y (MaxEs). Para la necesidad basta probar $\mathbb{E} H_{0,L}\le C\sqrt L$, por la monotonía y (BloEs). Si $L\le\delta^{-2}$ usamos $S^\delta\ge S^0$, (CritS) con $q=4$ y el encadenamiento de (MaxS). El máximo cuesta a lo sumo $C\sqrt L+\delta L$. Si $L\ge\delta^{-2}$, por (EnvDos) y (EsperaDos),

$$
\delta n-\sum_{j=1}^n S_j^\delta
=\delta n-(R_0-R_n)+Q_0^\delta-Q_n^\delta.
$$

El máximo de los dos primeros términos tiene primera media $O(\sqrt L)$ por [F, (EspP)] en ambas pendientes y el mismo encadenamiento, mientras que $\mathbb{E} Q_0^\delta\le C/\delta\le C\sqrt L$ por (MomQ). Esto prueba (PersDos). En particular, en el caso cúbico (MaxEs) es también necesaria.

**Una identidad sin centrar.** Hay otra cantidad de persistencia con una resta exacta del término de pendiente. Si

$$
a_\delta(l)=\mathbb{E}\left[\left(\min_{1\le n\le l}
\sum_{j=1}^n S_j^\delta\right)^+\right],
$$

entonces, sin suponer (CU) ni un segundo momento, en los equilibrios de (EsperaDos),

$$
a_\delta(l)\downarrow\delta,\qquad
\boxed{\displaystyle
\mathbb{E} Q_0^\delta=\sum_{l=1}^\infty(a_\delta(l)-\delta)}        \tag{AreaDos}
$$

con igualdad en $[0,\infty]$. Para el límite, el mínimo positivo al pasar a la semirrecta es $R_0-R_1$, por (EnvDos). Se domina por $(S_1^\delta)^+$. Para la serie se aplica la demostración de (BloEs) a los máximos de sumas de $-S^\delta$, con media de los incrementos $-\delta$ en lugar de cero, y se pasa al límite monótono. Por (MomQ) y Markov, en (CU) el objetivo cúbico equivale también a que el área de (AreaDos) sea a lo sumo $C/\delta$.

**Un dato puramente local para la media.** Siempre que los términos tengan segundos momentos finitos, por (EsperaDos) y $R_i=\sup_{k\ge i}r_k$ se tiene

$$
Q_i^\delta=(Q_{i+1}^\delta-S_{i+1}^\delta)^+,\qquad
D_{i+1}:=R_i-R_{i+1}=(S_{i+1}^\delta-Q_{i+1}^\delta)^+ .
$$

Al elevar al cuadrado, restar y usar estacionariedad obtenemos

$$
\boxed{\displaystyle
2\delta\mathbb{E} Q_i^\delta=\mathbb{E} (S_{i+1}^\delta)^2-\mathbb{E} D_{i+1}^2
-2\operatorname{Cov}(S_{i+1}^\delta,Q_{i+1}^\delta).} \tag{IdCovDos}
$$

Bajo (CU) la existencia de esos momentos para cada $\delta>0$ y la acotación uniforme de los segundos momentos de $S^\delta$ y $D$ se siguen ya del régimen $p=2$. Explicitamos este uso porque el teorema principal se enunció para $p>2$. Para $p=2$ la cota de presión básica es [B]. La prueba directa de (MomQ) usa sólo los controles de puente, perfil y tubo, disponibles para $p=2$ por [F], [G] y (CU). Allí $1/(1-\xi)=4$ y las mismas desigualdades son válidas. Da momentos de todo orden de $Q^{\pm\delta}$ a escala $\delta^{-2}$. Los incrementos $S^\delta$ están entre los de pendientes auxiliares fijas a ambos lados de cero para la misma primera línea. Éstos tienen momentos uniformes por (EnvDos), (EsperaDos), (PrefDos) y la estimación recién indicada en esas pendientes auxiliares. Para $D$ basta la diferencia de los gradientes ordinarios.

En particular, bajo (CU), la siguiente estimación de una sola covarianza es necesaria y suficiente para la cota cúbica,

$$
\boxed{\displaystyle
\operatorname{Cov}(S_{i+1}^\delta,Q_{i+1}^\delta)\ge-C
\qquad(0<\delta\le\delta_0).}            \tag{UnCov}
$$

En efecto la cota inferior implica $\delta \mathbb{E} Q_i^\delta=O(1)$ y por ello (QGap). En el otro sentido usamos (MomQ) y (IdCovDos). Esta formulación todavía involucra el futuro espacial entero a través de la espera. La ventaja es que sólo pide una cota inferior uniforme para su covarianza con un incremento.

## 9. Una distancia de transporte entre pendientes próximas

Suponemos (CU), con la uniformidad en compactos de (QGap). Escribimos $Q_i(b,c)=Q_i^{c-b}(b)$ si $b<c$, indicando las pendientes de las dos líneas ordinarias. Se consideran conjuntamente todas las pendientes que intervienen en cada fórmula, construidas con los mismos relojes del pasado. Por (EsperaDos), (PrefDos) y (PermK),

$$
Q_i(a,c)\le\min(Q_i(a,b),Q_i(b,c))
\qquad(a<b<c).                             \tag{IncQ}
$$

En efecto la primera comparación usa la misma pendiente base $a$, y la segunda usa la base $c$ después de invertir las dos orientaciones.

**Un transporte espacial exacto.** Tomamos $b=a+\delta$, $c=a+2\delta$. Denotemos por $\eta^a,\eta^b,\eta^c$ los gradientes ordinarios y por $S^\sigma(a)$ el gradiente de la segunda línea con base $a$. Sean

$$
\begin{aligned}
L_i&=\eta_i^b-\eta_i^a,& D_i&=\eta_i^c-\eta_i^b,\\
V_i&=S_i^{2\delta}(a)-S_i^\delta(a),&
\Phi_i&=Q_i(a,b)-Q_i(a,c).
\end{aligned}
$$

Son variables no negativas y enteras, y $L_i,D_i,V_i$ tienen media $\delta$. Se tiene

$$
\Phi_i-\Phi_{i-1}=D_i-V_i,\qquad
L_{i+1}>0\ \Longrightarrow\ \Phi_i=0 .          \tag{TransQ}
$$

La primera identidad se obtiene restando los gradientes en $Q=R-r$. Para la segunda, $L_{i+1}>0$ significa una caída estricta de $R$ entre $i$ e $i+1$, por lo que $R_i=r_i$ para la pareja $(a,b)$. Usamos después (IncQ).

En cada sitio hacemos llegar $D_i$ unidades y retiramos $V_i$, empezando por las más antiguas. Se permiten retiros en el propio sitio. El emparejamiento se inicia con lista vacía justo antes de cada sitio donde $L_i>0$. Hay tales sitios arbitrariamente lejos a ambos lados por la densidad espacial $\delta$. La igualdad (TransQ) garantiza que siempre hay unidades suficientes y que cada lista se vacía antes del siguiente sitio con $L$ positivo. Al terminar el sitio $i$ quedan exactamente $\Phi_i$ unidades. Es un emparejamiento covariante por traslaciones.

Sea $\ell_{i,h}$ la distancia hasta el retiro de la unidad de índice $h$ llegada en $i$, $1\le h\le D_i$. Bajo la ley de Palm de las llegadas, la esperanza de cualquier función no negativa de la distancia es por definición

$$
\mathbb{E}_D^* f(\ell)=\frac1\delta
\mathbb{E}\sum_{h=1}^{D_0} f(\ell_{0,h}).
$$

Cada unidad cruza exactamente $\ell_{i,h}$ cortes espaciales. Contando las que cruzan el corte de cero, por traslación y Tonelli,

$$
\boxed{\displaystyle
\mathbb{E}\Phi_0=\delta\,\mathbb{E}_D^*\ell,\qquad
0\le\ell\le J-1,\quad J=\inf\{j\ge1:L_j>0\}.}             \tag{PalmQ}
$$

La igualdad es válida incluso con esperanzas infinitas. Para $J$ se usa el mismo sesgo por $D_0$ en la configuración.

**Criterio.** Para $2<p\le3$, con $\beta=2/(p-1)$, se obtiene

$$
\boxed{\displaystyle
\Delta_u(a)=O(u^p)
\quad\Longleftrightarrow\quad
\mathbb{E}_D^*\ell=O(\delta^{-1-\beta}).}                        \tag{DistQ}
$$

Como en (QGap), ambos lados son locales uniformes en la pendiente, y $u,\delta$ tienden a cero por separado. En el sentido directo basta (MomQ) y (PalmQ). Para el inverso, iteramos la diferencia de las esperas desde $\delta$ hasta $2^n\delta\in[d_0,2d_0)$ con $d_0$ fijo pequeño. El costo total en primera media de las diferencias está acotado por

$$
C\sum_{j=0}^{n-1}(2^j\delta)^{-\beta}
\le C'\delta^{-\beta}.
$$

La espera restante es uniformemente ajustada, pues por (IncQ) es a lo sumo $Q_0(a,a+d_0)$. Para justificar la uniformidad sin usar la cota buscada, se cubre el compacto con una malla fija de modo que en cada intervalo $[a,a+d_0]$ haya uno de una familia finita de subintervalos de longitud positiva. Por (IncQ) basta la finitud casi segura de las esperas de esas parejas fijas, dada por (EsperaDos). Markov para las diferencias y (QGap) dan el resultado. En particular, para la cota cúbica basta demostrar $\mathbb{E}_D^*J\le C\delta^{-2}$. Sólo se probó necesidad para la distancia efectiva de retiro $\ell$.

**Qué aporta la tasa de adelantamientos.** En el tiempo físico, los dos tipos de discrepancias $L,D$ evolucionan como en [A, (Ad)]. Sea $B_0=f(\eta^c_0)-f(\eta^b_0)$ la cantidad de clase $D$ que una marca en cero enviaría a uno. La identidad exacta de [A] da

$$
\frac1\delta\mathbb{E}[B_0 L_1]=
v(a+2\delta)-2v(a+\delta)+v(a)\asymp\delta^2,      \tag{AdQ}
$$

donde la última comparación usa (CU). En particular bajo la misma ley de Palm,

$$
\mathbb{E}_D^*\!\left[\frac{B_0}{D_0}\mathbf{1}_{\{J=1\}}\right]
\le C\delta^2 .
$$

Aquí $D_0>0$ casi seguramente por el sesgo. La tasa ponderada de encuentros inmediatos tiene así un control exacto. Para (DistQ) importa la distribución de las distancias de transporte, que requiere información adicional sobre los intervalos entre encuentros.

## 10. Cuándo se distinguen dos pendientes en una ventana

Este criterio usa solamente dos equilibrios ordinarios con los mismos relojes, observados en un instante fijo. No se pondera la configuración por el número de discrepancias. Sea

$$
J_\delta(\rho)=\inf\{j\ge1:\eta_j^{\rho+\delta}>\eta_j^\rho\}.
$$

Por orden y densidad espacial es finito casi seguramente. En particular

$$
\{J_\delta(\rho)>n\}=
\left\{\sum_{i=1}^n\eta_i^{\rho+\delta}
=\sum_{i=1}^n\eta_i^\rho\right\}.
$$

La notación $J_\delta$ en esta sección indica una distancia, no una corriente.

**Teorema.** Supongamos (CU) en un intervalo abierto y entendamos todas las condiciones localmente uniformes en él. Sean $2<p\le3$, $\beta=2/(p-1)$ y $\gamma=1+\beta=(p+1)/(p-1)$. Entonces

$$
\boxed{\begin{aligned}
\Delta_b(\rho)=O(b^p)
&\iff \{\delta^\gamma J_\delta(\rho)\}_{\delta\downarrow0}
\ \text{es ajustada}\\
&\iff \mathbb{P}(J_\delta(\rho)>n)\le C e^{-c n\delta^\gamma}
\quad(n\ge1,\ 0<\delta\le\delta_0).
\end{aligned}}                                                  \tag{Vacio}
$$

En el sentido difícil basta que, para cada compacto y cierta $A<\infty$,

$$
\mathbb{P}\{J_\delta(\rho)>\lfloor A\delta^{-\gamma}\rfloor\}
\le\epsilon_0                  \tag{UnVacio}
$$

para $\delta$ pequeño, con $\epsilon_0>0$ suficientemente pequeño fijado antes de $A$. También basta en una sucesión de $\delta$ decrecientes de razón acotada, pues $J_\delta$ decrece al aumentar $\delta$. Para $p=3$ se pide así una sola discrepancia en un intervalo de largo $A/\delta^2$ con probabilidad alta fija.

**La presión da una cola exponencial.** Si la ventana está vacía, al menos una de las dos sumas se aleja de su media en $n\delta/2$ o más. Usamos [F, (EspP)] en ambas pendientes. Para $\alpha=2/(p+1)$ se tiene $\gamma(1-\alpha)=1$, de modo que el exponente de esa cota es comparable a

$$
\min\{(n\delta/n^\alpha)^\gamma,n\delta\}
=n\delta^\gamma
$$

para $\delta\le1$. Esto da la última condición sin requerir independencia.

**Un fallo de presión fuerza intervalos de coincidencia.** Supongamos que se pierde la potencia $p$. Usemos (RecBi), $d=H/R$ y (EsperaRec), absorbiendo en la constante $\lambda$ el factor de $\tau$ de (EscDos). Para $\delta=\lambda d$ hay $a,\pi>0$ fijos tales que

$$
\mathbb{P}(Q_0^\delta\ge a H)\ge\pi.
$$

Comparemos con $\delta'=K d$ donde $K>\max(\lambda,1)$ será una constante grande. En la escala

$$
u=t/K^{2p/(p-1)},\qquad
B_u=H/K^\beta,\qquad R_u=R/K^\gamma
$$

se cumple $B_u/R_u=\delta'$. En efecto, para $K$ fijo y desde un índice suficiente, se usa la rama $(mu)^{1/p}$ de (EscBi) pues $H/\sqrt t\to0$. La cota (QB), con constante independiente de $K$, da

$$
\mathbb{E} Q_0^{\delta'}\le C H/K^\beta .
$$

Fijamos $K$ de modo que la probabilidad de que $Q_0^{\delta'}$ supere $aH/2$ sea a lo sumo $\pi/4$.

Sea $\Phi_i=Q_i^\delta-Q_i^{\delta'}$. La prueba de (TransQ) no requiere que las dos separaciones entre las tres pendientes sean iguales. Así

$$
\begin{aligned}
\Phi_i-\Phi_{i-1}
&=\eta_i^{\rho+\delta'}-\eta_i^{\rho+\delta}
-(S_i^{\delta'}-S_i^\delta)
\le\eta_i^{\rho+\delta'}-\eta_i^{\rho+\delta},\\
\eta_j^{\rho+\delta}>\eta_j^\rho
&\ \Longrightarrow\ \Phi_{j-1}=0 .
\end{aligned}
$$

Si hubiera una discrepancia en $[-\lfloor hR\rfloor,0]$, al sumar desde ella se obtendría

$$
\Phi_0\le\sum_{i=-\lfloor hR\rfloor}^0
(\eta_i^{\rho+\delta'}-\eta_i^{\rho+\delta}).
$$

La suma de la derecha es no negativa y su esperanza no supera $(hR+1)K d$. Elegimos $h>0$ fijo suficientemente pequeño después de $K$. Por Markov esta suma es menor que $aH/2$ salvo probabilidad $\le\pi/4$ para toda la cola de la sucesión. Sin embargo $\Phi_0\ge aH/2$ con probabilidad al menos $3\pi/4$. Por traslación,

$$
\mathbb{P}(J_\delta(\rho)>\lfloor hR\rfloor+1)\ge\pi/2,
\qquad \delta^\gamma R=\lambda^\gamma m^{1/(p-1)}
\longrightarrow\infty .
\tag{Hueco}
$$

Esto contradice (UnVacio) en el compacto ampliado empleado para la selección, si $\epsilon_0<\pi/2$. Las constantes de la contradicción no dependen de $A$. Es importante pedir uniformidad local, pues la pendiente de (Hueco) puede variar con el índice. La prueba sólo usa (QB) de la sección sobre el cuantil y no requiere (CuantS).

### 10.1. Una observación temporal en una sola fila

En el mismo acoplamiento, escribamos $I^s(t)$ para el aumento de altura en la fila cero entre $0$ y $t$ con pendiente $s$. Sea

$$
\mathcal{T}_\delta=\inf\{t>0:I^{\rho+\delta}(t)>I^\rho(t)\}.
$$

Los incrementos en una marca están ordenados. Por ello la igualdad de las corrientes acumuladas equivale a no haber visto ninguna diferencia. Con las hipótesis y la uniformidad de (Vacio),

$$
\boxed{\Delta_b(\rho)=O(b^p)
\iff \{\delta^\gamma\mathcal{T}_\delta\}_{\delta\downarrow0}
\ \text{es ajustada}.}                   \tag{TiempoV}
$$

En efecto, bajo la cota de presión,

$$
\|I^s(t)-tv(s)\|_q\le C_q(t^\alpha+t^{1/p})
\qquad(t\ge1)
$$

por (TubDos) y [F, (EspP)], al restar el incremento espacial inicial hasta $-\lfloor v'(s)t\rfloor$. Las medias distan al menos $c_0\delta t$, con $c_0>0$ en el compacto. Resulta $\mathbb{P}(\mathcal{T}_\delta>t)\le C_q(t\delta^\gamma)^{-q/\gamma}$, para todo $q$ fijo. Para la recíproca, si los gradientes coinciden en $[-n+1,0]$, ninguna diferencia de transferencia puede aparecer en cero antes de que llegue la influencia desde $-n$. Esto exige marcas sucesivas en las filas de izquierda a derecha. Por los relojes futuros de tasa uno y la traslación,

$$
\mathbb{P}(J_\delta>n)\le\mathbb{P}(\mathcal{T}_\delta>n/2)+C e^{-c n}.
$$

Aplicamos (Vacio). Aquí también basta un único cuantil con error fijo pequeño.

### 10.2. Comparación trayectoria a trayectoria de tiempo y distancia

La potencia disponible de [G] permite ir más allá de (TiempoV) sin suponer el objetivo cúbico. Sea $L_i=\eta_i^{\rho+\delta}(0)-\eta_i^\rho(0)$ y, mirando desde cero hacia la izquierda, pongamos

$$
\begin{aligned}
N(n)&=\sum_{i=-n+1}^0 L_i,\qquad N(0)=0,\\
J^-_{[k]}&=\inf\{n\ge1:N(n)\ge k\},\\
\mathcal{T}_{[k]}&=\inf\{t>0:I^{\rho+\delta}(t)-I^\rho(t)\ge k\}.
\end{aligned}
$$

Aquí $k$ cuenta unidades de discrepancia, incluidas sus multiplicidades. Escribamos $J^-=J^-_{[1]}$. Por traslación $J^-$ tiene la misma ley que $J_\delta$, sin usar invariancia por reflexión. En este acoplamiento $\mathcal{T}_{[1]}=\mathcal{T}_\delta$.

**Resultado.** Tomemos $2<p_0<3$ de [G, (Pol)] en un compacto ligeramente ampliado. Fijemos $\nu$ con

$$
\xi_0=\frac{p_0+1}{2p_0}<\nu<1 .
$$

En particular se puede tomar $\nu<3/4$. Con $c=v'(\rho)$, existe una variable $Z_*$ con momentos de todos los órdenes acotados uniformemente en los parámetros, tal que simultáneamente para todo $k\ge1$,

$$
|c\mathcal{T}_{[k]}-J^-_{[k]}|
\le C\delta J^-_{[k]}+Z_*(J^-_{[k]})^\nu .           \tag{InvV}
$$

Para $k=1$ se obtiene, para todo $q<\infty$, $q\ge1$,

$$
\boxed{\left\|\frac{c\mathcal{T}_\delta-J^-}{(J^-)^\nu}\right\|_q
\le C_q,\qquad
\frac{c\mathcal{T}_\delta}{J^-}\longrightarrow1
\ \text{en }L^q.}                             \tag{PrimV}
$$

Es una aproximación en los relojes originales.

**Demostración.** Para $s=\rho,\rho+\delta$ tomamos en tiempo entero $t\ge1$ un origen óptimo $-m_s(t)$ hacia $(0,t)$ desde la altura de equilibrio $h^s(0)$. Sea $C(t)=I^{\rho+\delta}(t)-I^\rho(t)$. Al evaluar el ganador de cada perfil como candidato en el otro se tiene exactamente

$$
N(m_\rho(t))\le C(t)\le N(m_{\rho+\delta}(t)).
\tag{CompV}
$$

En efecto, ancladas las dos alturas en cero, su diferencia en $-n$ es $N(n)$. Como $C(t)$ es no decreciente, (CompV) se puede invertir sin suponer monotonía en $t$ de los orígenes elegidos.

Por (TubDos) con $p_0$, hay una variable $Z\ge1$ con momentos uniformes de todo orden tal que para los dos perfiles y todos los enteros $t\ge1$,

$$
|m_s(t)-v'(s)t|\le Z t^\nu .
$$

Basta tomar el supremo de los errores normalizados. Para un umbral $u\ge1$ la probabilidad de excedencia es a lo sumo $C_l u^{-l}\sum_{t\ge1} t^{-l(\nu-\xi_0)}$ y el orden $l$ puede tomarse arbitrariamente grande. No se condiciona en la posición de la discrepancia.

Como $m_\rho(t)\to\infty$ casi seguramente, todos los tiempos son finitos. Fijemos $k$, escribamos $n=J^-_{[k]}$ y tomemos $r=\lceil\mathcal{T}_{[k]}\rceil$. En $r-1$ se tiene $C(r-1)<k$ y en $r$, $C(r)\ge k$. Por (CompV), válido también en cero con desplazamiento cero,

$$
c(r-1)-Z(r-1)^\nu<n\le(c+K\delta)r+Zr^\nu .
$$

La primera desigualdad implica $r\le C_1(n+Z^{1/(1-\nu)})$ porque $c$ está separado de cero. Sustituir esta cota en los dos errores prueba (InvV), por ejemplo con $Z_*=C_2(1+Z^{1/(1-\nu)})$. La misma variable funciona para todas las unidades.

Para $k=1$, por el sentido directo de (Vacio) a potencia $p_0$, $\delta^{\gamma_0}J^-$ tiene momentos uniformes de todos los órdenes, con $\gamma_0=(p_0+1)/(p_0-1)$. Como $\nu>\xi_0>1-1/\gamma_0$, la norma de $\delta(J^-)^{1-\nu}$ es $O_q(\delta^{1-\gamma_0(1-\nu)})$. Esto da la primera cota de (PrimV). Finalmente $\mathbb{P}(J^-\le n)\le n\delta$ por la media de $N(n)$. Así $J^-\to\infty$ en probabilidad y Hölder aplicado a la primera cota prueba la convergencia en todos los órdenes. El argumento de (InvV) da incluso convergencia a cero en $L^q$ del supremo sobre $k$ de los errores relativos, ya que $J^-_{[k]}\ge J^-$.

### 10.3. Un criterio que sólo usa las leyes marginales

Sea $\mu_s^{[n]}$ la ley de $n$ gradientes consecutivos en el equilibrio ordinario. Escribimos $\|\mu-\nu\|_{\mathrm{TV}}=\sup_E|\mu(E)-\nu(E)|$. Bajo las mismas hipótesis,

$$
\boxed{\Delta_b(\rho)=O(b^p)
\iff
\lim_{A\to\infty}\liminf_{\delta\downarrow0}\inf_\rho
\|\mu_{\rho+\delta}^{[n]}-\mu_\rho^{[n]}\|_{\mathrm{TV}}=1,
\quad n=\lfloor A\delta^{-\gamma}\rfloor .}               \tag{TestV}
$$

El ínfimo se toma sobre cada compacto interior. La implicación directa se prueba usando el evento de que la suma sea mayor que $n(\rho+\delta/2)$ y las dos estimaciones de [F, (EspP)]. En sentido inverso, la probabilidad de igualdad en cualquier acoplamiento es a lo sumo uno menos la distancia en variación total. Se aplica esto al acoplamiento por los mismos relojes. La misma prueba admite un único nivel de separación suficientemente próximo a uno.

Por ejemplo, para $p=3$ bastaría encontrar un estadístico $\widehat\rho_n$ de los $n$ gradientes, independiente de la pendiente desconocida, con $\sqrt n(\widehat\rho_n-\rho)$ ajustado localmente uniforme. Para comprobarlo se realiza el test anterior con $\widehat\rho_n$ en lugar de la media empírica. Si vale la cota cúbica, la media empírica ya satisface el requerimiento. El criterio permite buscar un estadístico distinto sin estimar la varianza del total de gradientes.

## 11. Presión de varias líneas y probabilidad de pérdida cero

En esta sección $k\ge2$ indica el número de caminos y $m$ el desplazamiento de cada uno. Sean $H_i=H_{0,T}(i,m+i)$, $0\le i<k$, y $U_k$ el premio total máximo de $k$ puentes con esos extremos, estrictamente ordenados en todo tiempo. Escribimos

$$
S_k^*=\sum_{i=0}^{k-1} H_i,\qquad G_k=S_k^*-U_k .
$$

Definimos $G_k=+\infty$ sin acceso disjunto y usamos $e^{b(-\infty)}=0$ para $b>0$. Así $G_2$ es $G_T$ a desplazamiento $m$. El suceso $G_k=0$ exige que cada puente sea individualmente óptimo y que se puedan elegir esos óptimos simultáneamente sin contacto.

**Presiones exactas.** Para $b>0$, $m/T\to c\in(0,1)$, se tienen

$$
\boxed{\begin{aligned}
\lim T^{-1}\log \mathbb{E} e^{b S_k^*}&=L_c(kb),\\
\lim T^{-1}\log \mathbb{E}[e^{b S_k^*}\mathbf{1}_{\{G_k=0\}}]
&=\lim T^{-1}\log \mathbb{E} e^{b U_k}=k L_c(b).
\end{aligned}}                                                    \tag{CeroLin}
$$

Aquí $L_c(b)$ es la presión puntual de [A, (LPt)]. En particular para $\nu_{T,m}^{k,b}$ de densidad $e^{b S_k^*}/\mathbb{E} e^{b S_k^*}$ y para todo $\lambda\ge b$,

$$
\begin{aligned}
-\lim T^{-1}\log \nu_{T,m}^{k,b}(G_k=0)
&=-\lim T^{-1}\log \mathbb{E}_{\nu_{T,m}^{k,b}}e^{-\lambda G_k}\\
&=L_c(kb)-kL_c(b).
\end{aligned}                                                     \tag{CostoLin}
$$

La segunda igualdad de límites usa el encaje entre $\mathbf{1}_{\{G_k=0\}}$ y $e^{-bG_k}$. Para conseguir el mismo exponente imponiendo pérdida exactamente cero hay que impedir que un óptimo individual gane al cambiar de corredor.

**Insumos.** Por [A, (LPt), (Dual)] y [F, parametrización global por las dos densidades], $L_c(b)$ es analítica en $b>0$, $0<c<1$, con $L_c''(b)>0$, $L_c'(0+)=g(c)$ y $L_c'(\infty)=+\infty$. Se tiene $L_c(b)=P(b,r)-bcr$ en un minimizador $r=r(b,c)$ continuo en estos parámetros. También se usa $\mathbb{E}\exp(bW^x_u(r))\le\exp(uP(b,r))$ de [B]. No hace falta una expansión de la forma en esta demostración.

### 11.1. Las cotas inmediatas y el evento que falta construir

Por Hölder, $\mathbb{E} e^{bS_k^*}\le \mathbb{E} e^{kbH_0}$. Para el minorante usamos el mismo puente entre $(k-1,1)$ y $(m,T-1)$ para todos los premios individuales, con conexiones en las dos unidades exteriores. El acceso de todos esos conectores tiene probabilidad acotada inferiormente por una constante positiva para $k$ fijo, y es independiente de la losa central. Por (LPt) resulta la primera línea de (CeroLin).

La desigualdad de ocurrencia disjunta empleada en [H, (DosDis)] implica incluso a tiempo finito

$$
\mathbb{E} e^{b U_k}\le (\mathbb{E} e^{b H_0})^k.        \tag{BKLin}
$$

En efecto, para umbrales enteros $n_i\ge0$ la probabilidad de realizar simultáneamente premios $\ge n_i$ en puentes disjuntos es a lo sumo $\prod_i\mathbb{P}(H_i\ge n_i)$, iterando la desigualdad binaria para sucesos crecientes. Una lista de marcas certifica el acceso también para $n_i=0$. Se desarrolla $e^{bh}$ para $h\ge0$ entero como suma de los incrementos de la exponencial hasta $h$, con peso inicial uno en cero. Al usar una pareja o familia ganadora en la expansión del producto y mayorar por la existencia de testigos disjuntos para cada vector de umbrales se obtiene (BKLin).

Fijemos $b>0$ y pongamos $q=L_c'(b)$. Para la otra desigualdad probaremos, para todo $\epsilon>0$,

$$
\liminf T^{-1}\log\mathbb{P}\left\{G_k=0,\
\max_{i<k}|H_i/T-q|<\epsilon\right\}
\ge -k(bq-L_c(b)).                        \tag{OptLin}
$$

Multiplicando por la exponencial en ese suceso y haciendo $\epsilon\downarrow0$ se deduce la segunda línea de (CeroLin).

### 11.2. Bloques independientes con valores iguales en los corredores

Fijemos $\delta>0$ pequeño, con $c_*=(1+\delta)c<1$. Sean

$$
r=r(b,c_*),\quad q_*=L_{c_*}'(b),\quad
I_*=bq_*-L_{c_*}(b),\qquad P_*=P(b,r)=L_{c_*}(b)+brc_*.
$$

Estas cantidades están acotadas uniformemente para $\delta$ pequeño a $b,c$ fijos y $I_*\ge0$. Tomamos una duración entera $h$ grande a $\delta$ fijo. Cada paso dura $H=(1+\delta)h$ y consta de una parte principal de duración $h$ y un intervalo final de duración $\delta h$. Llamaremos puerta a una fila designada en ese intervalo. Los límites se toman primero en $T$, luego en $h$ y finalmente en $\delta$.

**Geometría.** Con $W=40h$, $x_i=(i+1)W$ y $D=m-(k+1)W$, consideramos $N=\lfloor(T-h-\delta h-h)/H\rfloor$ pasos consecutivos. Se reserva antes de ellos un intervalo inicial de longitud $h$ y una primera puerta de duración $\delta h$. Al final queda una duración entre $h$ y $h+H$. Escribimos

$$
D_j=\lfloor jD/N\rfloor,\qquad d_j=D_j-D_{j-1},
\qquad x_{ij}=x_i+D_j\quad(0\le j\le N).
$$

Para $T$ suficientemente grande, $|d_j-c_*h|\le2$, $1\le d_j\le2h$. En la parte principal del paso $j$ el corredor $i$ ocupa las filas desde $x_{i,j-1}$ hasta $x_{ij}$ inclusive. Estos rectángulos son disjuntos entre índices y entre pasos.

**Selección del premio.** En un rectángulo sean $F$ y $F^-$ los premios desde su esquina inicial hasta la fila terminal o la inmediatamente anterior a tiempo $h$. Sea $V=\max(F,F^-)$, con $-\infty$ en ausencia de ambos accesos. Para $d=d_j$ podemos elegir un entero $v_d$ tal que

$$
|v_d/h-q_*|\le\delta,\qquad
\mathbb{P}(V=v_d)\ge\exp\{-h(I_*+2b\delta)\}.                      \tag{IgualLin}
$$

En efecto, bajo la densidad proporcional a $e^{bF}$ se tiene $F/h\to q_*$ en probabilidad por Chernoff a $b\pm a$, (LPt) y derivabilidad. Volviendo a la ley original obtenemos para $|F/h-q_*|\le\delta/4$ una probabilidad al menos $\exp[-h(I_*+b\delta/2)]$ para $h$ grande. La de $F^->h(q_*+\delta)$ es a lo sumo $\exp[-h(I_*+3b\delta/4)]$ usando (LPt) a $b$. Se resta y se elige uno de los $O_\delta(h)$ enteros posibles para $V$. Los argumentos son uniformes para $|d-c_*h|\le2$ por el límite secuencial. Imponemos este mismo valor de $V$ en los $k$ corredores de cada paso. El costo se multiplica por independencia.

**Controles de los caminos no prescritos.** De momento mantenemos los relojes ordinarios en los intervalos de puerta. Condicionamos sólo en los valores de $V$ elegidos, de modo que los rectángulos siguen siendo independientes y fuera de ellos quedan relojes ordinarios. Usamos el premio corregido, igual al número de marcas más $r$ por el desplazamiento. Para una constante $C$ suficientemente grande, independiente de $h,\delta,T$, pongamos

$$
B_j=h q_*+r d_j+C\delta h.
$$

Con costo condicional en probabilidad al menos $\exp(-N e_h)$, donde $e_h\to0$ a $\delta$ fijo, podemos exigir lo siguiente.

1. Todo camino en un paso que toque un corredor en su parte principal queda en ese paso dentro de la caja formada ampliando el corredor $5h$ filas por cada lado. Su premio corregido es a lo sumo $B_j$.

2. En todo intervalo de pasos consecutivos $j=a+1,\ldots,l$, cualquier camino que no toque ningún corredor en las partes principales y acabe en una de las filas

$$
\mathcal{B}_l=[D_l-6h,D_l+(k+1)W+6h]\cap\mathbb{Z}
$$

tiene premio corregido a lo sumo $\sum_{j=a+1}^l B_j$.

Para la primera condición se impide en cada paso el cruce de las bandas a izquierda y derecha de cada corredor. Basta impedir el acceso desde $x_{i,j-1}-5h$ a $x_{i,j-1}-1$ y desde $x_{ij}$ a $x_{ij}+5h$ durante $H$. Para comprobar estos accesos se usan sólo los relojes de las filas estrictamente posteriores a la fila de salida en cada banda, todos ordinarios. El costo de fallo es exponencialmente pequeño en $h$. Esto implica el confinamiento por monotonía espacial. Para el premio se exige la cota a todos los caminos contenidos en la caja ampliada. Bajo la ley ordinaria, la probabilidad de fallo es a lo sumo $C' h\exp(HP_*-b B_j)$ por la cota de $W$ para las posibles filas finales. Como se toca la información de un solo rectángulo, condicionar cuesta a lo sumo $\exp[h(I_*+2b\delta)]$ por (IgualLin). El exponente conjunto se acota por

$$
O(1)+\delta h(P_*-bC+2b).
$$

Tomando $C$ grande queda una probabilidad de fallo por paso $\le C_k h e^{-d\delta h}$, para algún $d>0$.

Para la segunda condición sólo importan los relojes ordinarios fuera de los rectángulos. Por la misma cota de $W$ sin condicionar, la probabilidad de fallo en un intervalo de $u$ pasos es a lo sumo $C_k h e^{-d\delta hu}$, aumentando $C$ si hace falta. En efecto podemos completar los rectángulos evitados por relojes ordinarios y usar $I_*\ge0$.

Para combinar estas estimaciones fijamos todas las configuraciones interiores de los rectángulos. Los controles son sucesos decrecientes en los relojes exteriores, pues se pueden cobrar marcas nuevas sin cambiar de fila y las restricciones geométricas son deterministas. La asociación en estos relojes da un minorante por el producto de probabilidades, tomando por separado el primer control de cada paso y el segundo de cada intervalo. Los factores del segundo tipo no dependen de los interiores. Los del primero se promedian por independencia de los interiores de distintos pasos. Hay a lo sumo $N$ intervalos de cada longitud. La suma $\sum_{u\ge1} C_k h e^{-d\delta hu}=o_h(1)$ da el costo anunciado.

### 11.3. Puertas obligatorias y ausencia de cambios de corredor

En el intervalo final del paso $j$ pedimos en la fila $x_{ij}$ exactamente $M_{ij}$ marcas y en las dos filas vecinas ninguna. Los cortes se toman al término de cada intervalo de puertas. Para $1\le j<N$ ponemos $M_{ij}=M=\lceil K\delta h\rceil$, con $K$ grande fijo. Para el primer corte y el último tomamos

$$
M_{i0}=M_*+J i,\qquad M_{iN}=M_*+J(k-1-i).
$$

Los enteros $J,M_*$ se elegirán como múltiplos grandes de $h$ en ese orden. A $h$ fijo todo lo impuesto en los extremos costará sólo una constante positiva independiente de $T$.

Es preciso justificar cómo se conservan los controles precedentes al exigir estas marcas. En la muestra con relojes ordinarios en los intervalos de puertas se proyecta el suceso bueno sobre los relojes fuera de las ternas que se van a sustituir. Basta conservar realizaciones para las que existe una configuración de las ternas que cumple los controles. Equivalentemente, se puede remuestrear con independencia esas ternas y exigir que los controles valgan antes de remuestrear. Tras la sustitución, todo camino que no esté en una puerta al corte atravesó el intervalo correspondiente sin usar ninguna marca nueva. Si la usara quedaría en la fila de esa puerta, pues no hay marcas en la fila siguiente. Por tanto se puede copiar el camino en los relojes anteriores, cobrando al menos el mismo premio, hasta el último intervalo en que sí visita una puerta. Si acaba en $x_{ij}$ en ese intervalo, al comienzo estuvo en $x_{ij}$ o en $x_{ij}-1$, pues no hay marcas en $x_{ij}-1$. Sustituimos el último tramo por la espera en esa fila de comienzo. En la comparación del premio corregido se pierden a lo sumo $M_{ij}+|r|$. Esto también muestra que en un solo paso desde $x_{i,j-1}$ hasta $x_{ij}$ el mejor premio después de la sustitución es exactamente

$$
v_{d_j}+M_{ij}.                       \tag{PuertaLin}
$$

En efecto los dos posibles premios antes del intervalo de puertas son los de (IgualLin), y desde la fila vecina basta saltar en la primera de las $M_{ij}\ge1$ marcas. El mejor camino queda dentro de las filas del corredor.

Advirtamos que en la muestra anterior es imposible pasar en un paso desde $x_{i,j-1}$ hasta $x_{i'j}$ o $x_{i'j}-1$ con $i'\ne i$, por el primer control, pues la posición inicial ya toca el corredor $i$. Por la comparación anterior sigue siendo imposible cambiar de corredor entre dos visitas consecutivas separadas por un único paso. Consideremos ahora un tramo de $u$ pasos sin visitas en cortes intermedios, con extremos en puertas. Permitimos además que el primer extremo sea un sitio de $[0,x_{k-1}]$ en el corte cero o que el último sea un sitio de $[x_{0N},m+k-1]$ en el corte $N$, sin visita. Su premio corregido es a lo sumo

$$
\sum_{j\text{ del tramo}} B_j
+\mathbf{1}_{\{\text{visita final}\}}(M_{il}+|r|),     \tag{TramoLin}
$$

donde, si hay visita final, $l$ es el índice del último paso e $i$ su corredor de llegada. Para verlo se usa la comparación con la muestra anterior. Se toman por separado los pasos que tocan algún corredor en la parte principal y los intervalos máximos formados por los pasos restantes. Estos últimos terminan en $\mathcal{B}_j$ por la condición del extremo final o porque el paso siguiente empieza dentro de una caja ampliada. Así se aplican los dos controles. No se requiere confinar las excursiones entre visitas.

**Extremos adyacentes.** En la duración inicial $h$ imponemos las sucesiones de marcas que conducen desde cada $i$ hasta $x_i$, avanzando una fila a la vez, en orden de corredores $k-1,k-2,\ldots,0$. Es decir, para el índice $i$ se requieren sucesivamente las filas $i+1,\ldots,x_i$. En las filas $0,\ldots,x_{k-1}+1$ no se admiten otras marcas durante ese tramo. En el intervalo de puertas inicial se admiten allí sólo las marcas prescritas en las puertas. En la duración final se hace lo mismo desde $x_{iN}$ hasta $m+i$, de nuevo en orden decreciente de índices, suprimiendo las demás marcas en $[x_{0N},m+k-1]$. En particular no hay marca en $x_{0N}$ en ese tramo. Estas prescripciones son sobre un número de filas, marcas y unidades de tiempo acotado a $h$ fijo. La duración final variable queda en un compacto positivo. El costo en probabilidad es uniformemente positivo a $h$ fijo, por ejemplo imponiendo las listas en ventanas ordenadas dentro de las primeras $h$ unidades.

Un camino desde $a$ sólo puede visitar una puerta inicial de índice $i\le a$, pues los corredores de índice mayor ya avanzaron sin darle oportunidad de salir de $a$. Su fila en el corte cero está en $[0,x_{k-1}]$. Análogamente para acabar en $m+a$ sólo puede proceder de una puerta final de índice $i\ge a$, y su fila en el último corte debe estar en $[x_{0N},m+k-1]$. Para el corredor asignado $a$, en el tramo inicial la ruta prescrita maximiza el premio hasta su puerta. Los desplazamientos anteriores de índices mayores no se pueden cobrar. Para llegar a $x_a$ o $x_a-1$ antes de las marcas de puerta debe seguir la lista de su índice hasta esa fila, porque las listas posteriores no llegan a $x_a-1$. En el tramo final desde $x_{aN}$ debe seguir la lista de $a$ hasta el destino. Las listas de índices mayores le son inaccesibles y las posteriores no alcanzan el destino. Estas rutas de los extremos son disjuntas para los distintos $a$.

**Comparación global.** Para cada $a$ tomamos la ruta prescrita por su corredor con los óptimos de (PuertaLin). Fijemos un competidor para ese $a$ y llamemos $s$ al número de cortes sin visita, contando los dos extremos. Separamos como pasos regulares los que tienen visitas a ambos lados. Cada paso regular da como máximo $v_{d_j}+M_{ij}$ para su índice, con el mismo desplazamiento $d_j$ que la ruta prescrita. Quedan a lo sumo $2s$ pasos, por incidencia con los cortes omitidos. Los agrupamos entre visitas sucesivas o hasta los extremos y les aplicamos (TramoLin). En cada uno,

$$
B_j-(v_{d_j}+r d_j)\le(C+1)\delta h .
$$

Así, comparando los premios corregidos entre los cortes cero y $N$ y separando todos los bonos de puerta, la posible ganancia sobre la ruta asignada se acota por $C_1\delta h\,s$, para $h$ grande a $\delta$ fijo. La constante $C_1$ absorbe el término $|r|$ por tramo. Formulado con precisión, si $R$ es el premio sin corrección entre los cortes, $z_0,z_N$ las filas en ellos y $\mathcal{M}$ la suma de los bonos visitados en los cortes $1,\ldots,N$, se tiene

$$
R+r(z_N-z_0)
\le \sum_{j=1}^N(v_{d_j}+rd_j)
+\mathcal{M}+C_1\delta h\,s .            \tag{CompLin}
$$

La corrección del desplazamiento total respecto de $D$ cuesta a lo sumo $C h$, pues ambos extremos están en las ventanas indicadas. Si se visitan las dos puertas asignadas esa corrección se anula. Al incluir el tramo inicial hasta el primer corte y el tramo posterior al último corte, las posibles ganancias fuera de los bonos están acotadas por $C_2 h$ conjuntamente con dicha corrección, por el número de marcas de las listas. Si ambos índices extremos son los asignados, no hay tal ganancia, por la optimalidad ya comprobada.

Tomamos $K>2C_1+2$. Cada omisión interior pierde $M$. Si ambos extremos se visitaron con índices $i\le a\le i'$, los bonos extremos pierden $J(i'-i)$ respecto de la ruta asignada. Si se omite alguno de los dos, la pérdida de bonos extremos es al menos $M_*$ por la elección de sus valores. Elegimos $J,M_*>(C_2+2C_1+2)h$. En (CompLin) queda compensado todo posible exceso, aun si el competidor permanece arbitrariamente muchos pasos en otro corredor. La igualdad de los $v_{d_j}$ entre corredores es lo que evita un costo proporcional al tiempo que pase en él. Tenemos óptimos individuales disjuntos y por tanto $G_k=0$.

**Costo de la construcción.** Imponer los $M$ relojes en una puerta interior y el silencio de las dos filas vecinas cuesta en probabilidad al menos $\exp(-C_K\delta h)$, por la fórmula de Poisson y $M!\le M^M$. Los extremos sólo aportan un factor positivo a $h$ fijo. Por (IgualLin) y los controles, el logaritmo de la probabilidad total es al menos

$$
-kNh(I_*+2b\delta)-N e_h-C_K kN\delta h-O_{h,\delta}(1).
$$

En el suceso construido, el premio de cada óptimo es $\sum_{j=1}^N v_{d_j}+(N-1)M+O_{h,\delta}(1)$. Así $H_i/T$ difiere de $q_*$ en $O(\delta)+o_T(1)$ para $h$ suficientemente grande a $\delta$ fijo. Como $Nh/T\to1/(1+\delta)$ y $q_*\to q$ al decrecer $\delta$, los límites en el orden indicado prueban (OptLin).

**Cola derecha.** Con $I_c(y)=\sup_{b\ge0}(by-L_c(b))$, para cada $y\ge g(c)$,

$$
\boxed{\displaystyle
\lim T^{-1}\log\mathbb{P}\{G_k=0,\ \min_{i<k} H_i\ge Ty\}
=-k I_c(y).}                          \tag{ColaLin}
$$

La cota superior se sigue de (BKLin) o de ocurrencia disjunta a umbral $Ty$. Para la inferior se usa (OptLin) con $q>y$ y después $q\downarrow y$, por la parametrización de $q$ y continuidad. En particular, sin inclinar, el suceso de pérdida cero tiene costo exponencial nulo. Esta conclusión admite probabilidades que tienden a cero subexponencialmente.

### 11.4. De los puentes a la presión libre

Para $a>0$ y pendiente $r$ definamos una ley conjunta del desplazamiento $m\ge0$ y de los relojes, con masa respecto del conteo por la ley original proporcional a

$$
\exp\{(a/k)S_k^*+a r m\}.
$$

Denotemos esta ley por $\nu_{T}^{k,a,r}$. Supongamos que las velocidades $\partial_\lambda\Phi(a,ar)$ y $\partial_\lambda\Phi(a/k,ar/k)$ son interiores, donde $\Phi(b,\lambda)=P(b,\lambda/b)$. Entonces

$$
\boxed{\displaystyle
\mathcal{D}_k(a,r):=-\lim T^{-1}\log\nu_T^{k,a,r}(G_k=0)
=P(a,r)-kP(a/k,r)=\Delta_a(r)-k\Delta_{a/k}(r).}       \tag{LibreLin}
$$

En efecto, por Hölder la constante de normalización es a lo sumo $\sum_m e^{arm}\mathbb{E} e^{a H_0}$, de exponente $P(a,r)$ por [A]. Para el numerador (BKLin) da el mayorante

$$
\sum_m\big(e^{arm/k}\mathbb{E} e^{(a/k)H_0}\big)^k
\le \left(\sum_m e^{arm/k}\mathbb{E} e^{(a/k)H_0}\right)^k .
$$

Los minorantes se obtienen reteniendo por separado el desplazamiento correspondiente a cada velocidad y aplicando (CeroLin) y la dualidad.

Bajo (QF) las velocidades son interiores para $a$ pequeño y $r$ suficientemente próximo a $\rho$, uniformemente en $k\ge2$. En efecto, $P(a,r)/a\to v(r)$ uniformemente en compactos por [B], y las derivadas se encierran por secantes a ambos lados de $\rho$ usando (QF). Por ello las siguientes pruebas son locales.

**Una pendiente o un intervalo.** Para $2<p\le3$ y $k$ fijo, $\Delta_a(r)=O(a^p)$ equivale a $\mathcal{D}_k(a,r)=O(a^p)$, tanto en una pendiente fija como con uniformidad en un compacto interior de (CU). Basta iterar (LibreLin),

$$
\Delta_a(r)=\sum_{j\ge0} k^j\mathcal{D}_k(a/k^j,r),
$$

ya que $k^j\Delta_{a/k^j}(r)\le C a^2 k^{-j}$. En particular, si $\Delta_a(r)\sim C_*a^p$ con $C_*>0$, entonces $\mathcal{D}_k(a,r)\sim C_*(1-k^{1-p})a^p$ y recíprocamente por convergencia dominada. Lo mismo vale a velocidad fija sustituyendo $\Delta_a(r)$ por $L_c(a)-ag(c)$ y $\mathcal{D}_k(a,r)$ por la tasa de (CostoLin) con $b=a/k$. La cota cuadrática en la semilla resulta de la dualidad y [B] en un minimizador de $v(r)-cr$.

**La penalización de (PF).** Para evitar acumular el resto $\epsilon a(r-\rho)^2$ en la suma infinita, tomamos

$$
k(a)=\max\{2,\lceil a^{2-p}\rceil\}.
$$

Se mantiene $a$ fijo en el límite temporal. Por (LibreLin) y [B],

$$
0\le \Delta_a(r)-\mathcal{D}_{k(a)}(a,r)
\le C a^2/k(a)\le C a^p .
$$

Por consiguiente (PF) equivale a que para todo $\epsilon>0$ se tenga en un entorno de $(0,\rho)$

$$
\mathcal{D}_{k(a)}(a,r)\le
C_\epsilon a^p+\epsilon a(r-\rho)^2 .      \tag{PFLin}
$$

Al exponente tres se trata de $k$ del orden de $1/a$ con inclinación individual del orden de $a^2$. En este criterio se ha cambiado el orden de los límites respecto de (DosDis). Primero se obtiene una tasa temporal para el evento de pérdida exactamente cero bajo una medida inclinada. La construcción de los corredores determina la tasa a $a$ fijo, pero aún falta acotarla a orden cúbico al hacer $a\downarrow0$.

## 12. Una cota de tiempo finito para la pérdida exactamente nula

La tasa nula para $G_k=0$ sin inclinación admite una versión cuantitativa. Para $m=\lfloor cT\rfloor$ y $k$ fijo, supongamos (QF) y tomemos

$$
B(t)=\sqrt{t/\log(e+t)},\qquad R(t)=\sqrt{tB(t)}.
$$

Si se dispone además de (PF) con $2<p\le3$, podemos usar $B(t)=t^{1/p}$ y la correspondiente $R(t)$. Para $T$ grande se tiene en ambos regímenes

$$
\boxed{\displaystyle
\mathbb{P}\{G_k=0,\ \max_{0\le i<k}|H_i+\rho m-Tv(\rho)|
\le C_k B(T)\}\ \ge\ e^{-C_k B(T)}.}     \tag{FinLin}
$$

Así se puede construir una familia de óptimos individuales disjuntos con un costo logarítmico del orden de la escala de fluctuaciones disponible. Es un minorante de probabilidad pequeña. Para (DosDis) a potencia tres se necesitaría probabilidad alta admitiendo un costo de separación de orden $T^{1/3}$.

### 12.1. Una malla de puentes con separación creciente

Usamos el premio centrado de un tramo, igual al número de marcas más $\rho$ por el desplazamiento menos $v(\rho)$ por la duración. Denotamos por $F(t,d)$ su máximo para un par fijo con duración $t$ y desplazamiento $d$, en cualquier posición. Las dos cotas necesarias, para $a_t=B(t)/R(t)$, $Y\ge1$ y $t$ grande, son

$$
\begin{aligned}
\mathbb{P}\{F(t,d)<-Y B(t)\}&\le C Y^{-100}+C e^{-d_0t}
&&(|d-ct|\le 2R(t)),\\
\mathbb{P}\{F(t,d)>Y B(t)-a_t|d-ct|\}&\le C Y^{-100}
&&(d\text{ cualquiera}).
\end{aligned}                                                    \tag{PasoLin}
$$

En la primera se cuenta el fallo de acceso. En el régimen de potencia se usan [H, (PuFut)] y las entradas lineales de pendientes $\rho\pm a_t$ con Chernoff a parámetro $1/B(t)$, pues $t\Delta_{1/B(t)}(\rho\pm a_t)=O(1)$ y $t a_t^2=B(t)$. Bajo (QF) sola la primera cota sigue de [F, (ConSes) y prueba de (PuAmp)]: allí se obtiene cola $C e^{-d_1 M^2}$ a umbral $CM^2 B(t)$ hasta $M$ del orden de $\log t$. Para el resto se usa el límite determinista $O(t)$ del déficit en acceso y la cola exponencial de falta de acceso. La segunda se obtiene con las mismas dos entradas por [F, (Doo)], como en [G, prueba de (TrQ)], y (QF). Por aumento de la constante, en esta segunda cota basta el umbral indicado para $Y$ por encima de una constante fija.

Tomemos $u_j=T2^{-j-1}$, $0\le j\le J$, con $T^{1/10}\le u_J<2T^{1/10}$, y escribamos $u_*=u_J$. En ambas mitades ubicamos nodos a distancia $u_j$ del extremo temporal más próximo. Para $A$ grande fijo ponemos

$$
Y_j=A(j+1),\qquad Z_j=Y_j^2,\qquad M_j=\lceil Z_j^8\rceil .
$$

En un nodo de nivel $j$, a tiempo $s$, las $k$ filas prescritas son los enteros más próximos a

$$
cs+i Z_jR(u_j),\qquad 0\le i<k .
$$

Entre dos niveles adyacentes $j,j+1$ interpolamos las guías linealmente y usamos $M_j$ pasos de longitud $l_j=u_j/(2M_j)$, redondeando las posiciones intermedias. Numeramos las fechas de corte resultantes $t_0=u_*,\ldots,t_N=T-u_*$. Llamamos $x_{in}$ a las filas y $j(n)$ al nivel del paso que acaba en $t_n$, $1\le n\le N$.

Para cada paso de nivel $j$ reservamos las últimas $\tau_j=B(l_j)$ unidades como intervalo de puertas. En la parte principal, de duración $l_j-\tau_j$, el desplazamiento entre dos filas consecutivas de la misma guía difiere del característico en menos de $2R(l_j-\tau_j)$, aun moviendo independientemente los dos extremos una fila a izquierda. En efecto se pierde a lo sumo

$$
C_k Z_j R(u_j)/M_j+C(1+\tau_j),
$$

y $R(u_j)/R(l_j)\le(2M_j)^{3/4}$. El cociente del primer término respecto de $R(l_j)$ es $O_k(1/Z_j)$. La menor duración supera una potencia positiva de $T$, de modo que el segundo término es despreciable en esa escala. Entre índices distintos la desviación absoluta es al menos $c_1 Z_jR(u_j)$, porque las separaciones en los dos niveles son comparables a $Z_jR(u_j)$ y la variación propia por paso es de orden menor. Todas las filas en el primer corte están en $[0,2u_*]$ y las del último en $[m-2u_*,m]$ para $T$ grande.

Por (PasoLin), salvo un error de probabilidad que se hace pequeño eligiendo $A$ grande, en todas las partes principales se cumplen simultáneamente las siguientes cotas para los máximos centrados.

1. En la misma guía pertenecen a $[-Y_j B(l_j),Y_j B(l_j)]$.

2. Con índices distintos son inferiores a $-5Y_j B(l_j)$.

Ambas incluyen los corrimientos de una fila a izquierda. Para la segunda se usa que $a_{l_j-\tau_j} Z_j R(u_j)$ domina $Y_j B(l_j)$ al crecer $A$. La suma de los errores es a lo sumo $C_k\sum_j M_jY_j^{-100}+o(1)$. En particular, para cualquier elección de corrimientos, los mejores puentes de la misma guía con índices distintos son disjuntos entre sí. Un encuentro permitiría intercambiar las colas y contradir las dos cotas al sumar los premios. Esta observación reemplaza al confinamiento en cajas de ancho macroscópico.

### 12.2. Costo de un tramo que omite cortes

Todavía no se ha impuesto ninguna marca en los intervalos de puertas. Probaremos que con probabilidad simultánea al menos $1/2$ se tienen las cotas anteriores y el control siguiente en el ambiente ordinario. Para $0\le a<b\le N$, consideramos como extremos las filas de guía o sus vecinas inmediatas a izquierda en ambos cortes. En $t_0$ y $t_N$ admitimos además todas las filas de $[0,2u_*]$ y $[m-2u_*,m+k]$, respectivamente, redondeando hacia afuera. Sea $j$ el mínimo de los niveles de los pasos entre $t_a$ y $t_b$. El máximo centrado entre cualquiera de estos extremos se acota por

$$
C_0\big(u_*+Y_j^{17}B(u_j)\big).              \tag{SaltoLin}
$$

El sumando $u_*$ se podrá cargar una sola vez por tramo a una omisión. La uniformidad de la otra parte requiere evitar la unión sobre todas las posibles parejas de niveles.

Añadimos dos puntos auxiliares a tiempos $-D_0u_*$ y $T+D_0u_*$ sobre la recta de velocidad $c$ que parte de cero, redondeando a filas enteras. Con $D_0$ grande fijo, por el cono de Poisson, con probabilidad tendiente a uno se accede desde el primer punto a todas las filas indicadas del corte inicial y desde todas las del corte final al segundo punto. En efecto las velocidades quedan en un compacto de $(0,1)$ para $D_0$ grande y sólo hay $O_k(u_*)$ posibilidades. El premio centrado de estas conexiones es al menos $-C u_*$ por no negatividad.

Desde el punto auxiliar inicial podemos prolongar hasta cualquier fila prescrita de un corte de la primera mitad, con un déficit centrado total a lo sumo

$$
C u_*+C\sum_{l\ge j} M_l Y_l B(u_l)
\le C'\big(u_*+Y_j^{17}B(u_j)\big)             \tag{ExtLin}
$$

si todos los pasos empleados son de nivel $\ge j$. Se sigue una guía con las cotas de las partes principales y se espera durante los intervalos de puerta con déficit a lo sumo $v(\rho)\tau_l$. Vale también con los corrimientos por la elección de los puentes. El mismo argumento prolonga desde la segunda mitad al punto auxiliar final. En la suma se usa que $M_lY_l\le C Y_l^{17}$ y $B(u_l)/B(u_j)\le C2^{-(l-j)/3}$ para $j\le l\le J$, por el corte inferior $u_*\ge T^{1/10}$ en el caso logarítmico.

Si ambos cortes están en la primera mitad, anteponemos la conexión hasta $t_a$ y acotamos por arriba el premio desde el punto auxiliar inicial hasta el extremo de $t_b$. Para cada posible extremo de llegada basta una aplicación de la cota superior de (PasoLin) con umbral $C Y_j B(u_j)$, ya que la duración es comparable a $u_j$. Sólo hay $O_k(M_j)$ pruebas de nivel $j$, sin importar de qué corte $t_a$ se haya partido. En la segunda mitad agregamos la conexión desde $t_b$ y hacemos lo mismo desde la salida de $t_a$ al punto final auxiliar. Si el intervalo cruza el centro, prolongamos por ambos lados y usamos el premio entre los dos puntos auxiliares una única vez. La unión de los errores se controla de nuevo por $C_k\sum_jM_j Y_j^{-100}+o(1)$. Por aditividad y (ExtLin) resulta (SaltoLin). Por proyección, la condición sobre los puentes junto con (SaltoLin) tiene probabilidad al menos $1/2$ en la ventana $[t_0,t_N]$. Al renovar después las listas exteriores ya no se necesita conservar los puntos auxiliares.

### 12.3. Ajustar cada bono al premio que ya se conoce

Definamos para el paso $n$ de nivel $j=j(n)$

$$
A_n=u_*+Y_j^{20}B(u_j),\qquad
P_n=K A_n
$$

con $K$ grande fijo. Hay comparabilidad uniforme entre $A_n$ de pasos vecinos. Sea $V_{in}$ el máximo de los premios ordinarios de la parte principal desde $x_{i,n-1}$ hasta $x_{in}$ o $x_{in}-1$, y

$$
C_{in}=V_{in}+\rho(x_{in}-x_{i,n-1})-v(\rho)l_j.
$$

En el suceso anterior $|C_{in}|\le C Y_j B(l_j)$, porque la corrección adicional por la espera y el redondeo cuesta a lo sumo $v(\rho)\tau_j+|\rho|$.

Como antes, en cada intervalo de puertas se sustituyen las marcas en las filas $x_{in}$ y sus dos vecinas. Las vecinas quedan silenciosas. El número de marcas exigido en $x_{in}$ es

$$
M_{in}=\lceil P_n-C_{in}\rceil
+\mathbf{1}_{\{n=N\}}\big(M_*+J_0(k-1-i)\big)
\tag{AjusteLin}
$$

con $M_*=J_0=\lceil u_*^2\rceil$. Los bonos son positivos para $K$ grande. En el primer corte usamos, en el intervalo inmediatamente anterior de duración $B(u_*)$, $M_{i0}=M_*+J_0 i$. Antes de ese intervalo y después del último corte imponemos las listas ordenadas de los extremos de la prueba de (CeroLin), ahora entre $i$ y $x_{i0}$ y entre $x_{iN}$ y $m+i$. Durante el intervalo de puertas inicial suprimimos asimismo las demás marcas en la caja inicial, como en aquella prueba. La posibilidad de prescribir estos conteos después de observar los premios se debe a que dichos premios sólo usan las partes principales.

Para comparar rutas asignamos por separado los bonos extraordinarios de los dos cortes extremos, es decir, $M_{i0}$ y $M_*+J_0(k-1-i)$ en el corte final. Una transición ordinaria entre cortes visitados de la misma guía tiene, una vez restado el bono extraordinario si corresponde, premio centrado óptimo entre $P_n$ y $P_n+1$, por la fórmula de (PuertaLin). Estos óptimos se pueden realizar de forma disjunta por la comparación de puentes cruzados. Una transición entre dos puertas consecutivas de diferente índice tiene premio centrado a lo sumo $P_n$ después de la misma resta. En efecto, en la parte principal, logra como máximo el premio centrado cruzado y en el intervalo de puertas gana a lo sumo el bono de destino, con el mismo costo de la espera y un error de desplazamiento de a lo sumo $|\rho|$.

Sea ahora un tramo de pasos $a+1,\ldots,b$ entre visitas sucesivas con alguna omisión, permitiendo como antes extremos no visitados en los cortes cero y $N$. Se copia en la muestra ordinaria salvo la última visita, reemplazada por una espera en la fila de llegada o su vecina. Por (SaltoLin) y (AjusteLin), tras descontar los bonos extraordinarios, el premio centrado es a lo sumo

$$
\mathbf{1}_{\{\text{visita en }b\}}P_b
+C_3\max_{a<n\le b} A_n .              \tag{OmiteLin}
$$

En efecto el segundo término absorbe (SaltoLin) y el costo $|C_{ib}|+1+|\rho|$ si hay visita final. Esta comparación sigue siendo válida cuando se sustituyen las listas inicial y final, porque sólo usa los relojes entre $t_0$ y $t_N$.

Si hay algún corte omitido entre $a+1$ y $b$, el máximo de $A_n$ en (OmiteLin) es a lo sumo una constante por el máximo de los $A_n$ de los cortes omitidos en ese rango. La única posibilidad de que el índice del máximo no esté omitido es $n=b$ con $b-1$ omitido, y los pesos vecinos son comparables. Tomando $K$ grande, el costo queda absorbido por la mitad de los $P_n$ que faltan. Para un tramo con omisión sólo en el corte cero se tiene $a=0$, $b=1$ y el término adicional es $O(A_1)=O(u_*)$, ya que $Y_{J-1}^{20}B(u_{J-1})=o(u_*)$.

La suma de los errores de redondeo de las transiciones regulares es a lo sumo $N$, polilogarítmico en $T$ y por tanto $o(u_*)$. Los extremos no asignados tienen costo de comparación a lo sumo $C_k u_*$ fuera de los bonos extraordinarios, incluyendo las correcciones de desplazamiento, por la longitud de las listas. Si los dos índices extremos visitados son distintos, la pérdida de bonos extraordinarios es al menos $J_0$ por el orden de las listas. Si falta alguno de esos dos cortes es al menos $M_*$. Ambos dominan los gastos de extremos y de redondeo. Si ambos cortes son los asignados, los tramos exteriores son óptimos y el desplazamiento centrado entre cortes es el mismo. Toda omisión interior pierde al menos $K u_*/2$, que domina el redondeo. Finalmente, si no hubo omisiones y se visitan los extremos asignados, cualquier cambio de índice en un paso pierde al menos $2Y_{j(n)} B(l_{j(n)})$ respecto de $P_n$ para $T$ grande, por la penalización cruzada. Este ahorro domina $N$ pues la menor duración supera una potencia positiva de $T$. Sin cambios de índice, la optimalidad es la de cada transición. Esto prueba $G_k=0$.

**Probabilidad y centrado.** Realizamos las sustituciones mediante remuestreo independiente en las regiones prescritas, conservando para la estimación el suceso bueno en la muestra anterior, de probabilidad al menos $1/2$. La nueva muestra sin condiciones tiene la ley original. En los extremos el costo logarítmico es a lo sumo $C_k u_*^2\log T$. En efecto hay $O_k(u_*)$ marcas de las listas, que se pueden imponer en ventanas ordenadas, y cajas de área $O_k(u_*^2)$ donde se exige silencio salvo esas listas y los bonos. Los bonos extraordinarios tienen orden $u_*^2$.

Para los demás intervalos, si $m_0$ marcas se imponen en una puerta de duración $\tau$, la cota $m_0!\le m_0^{m_0}$ da costo a lo sumo $3\tau+m_0\log^+(m_0/\tau)$ incluido el silencio de ambas vecinas. La parte $O(u_*)$ de (AjusteLin) cuesta a lo sumo $O(u_*\log T)$ por puerta. Para el resto se tiene $B(u_j)/B(l_j)\le (2M_j)^{1/2}$, así que el costo logarítmico total de todas las imposiciones está acotado por

$$
C_k\left[
(u_*^2+N u_*)\log T+
\sum_{j<J} M_j Y_j^{20}(1+\log Y_j) B(u_j)\right]
\le C_k' B(T).
$$

Se usó $M_j\le 2Y_j^{16}$ y $B(u_j)/B(T)\le C2^{-j/3}$. La misma cota sin el factor logarítmico controla la suma de los $P_n$, de los bonos extraordinarios y de los costos de los extremos. Por aditividad, las rutas asignadas tienen entonces premio centrado total de módulo a lo sumo $C_k B(T)$. Esto prueba (FinLin).

## 13. La distancia que queda por controlar

Bajo (CU) ya se obtiene una estimación para $J_\delta$. Tomemos el exponente local $2<p_0<3$ disponible por [G, (Pol)]. Con $\gamma_0=(p_0+1)/(p_0-1)$, por (Vacio),

$$
2<\gamma_0<3,\qquad
\mathbb{P}(J_\delta>n)\le C\exp(-c_1 n\delta^{\gamma_0}),
\qquad \mathbb{E} J_\delta\le C'\delta^{-\gamma_0}.
$$

La desigualdad directa por la densidad media de discrepancias es $\mathbb{P}(J_\delta\le n)\le n\delta$. Entre ambas cotas queda abierta la estimación

$$
\lim_{A\to\infty}\limsup_{\delta\downarrow0}
\sup_{\rho\in I}
\mathbb{P}\{\eta_i^{\rho+\delta}=\eta_i^\rho
\text{ para }1\le i\le\lfloor A/\delta^2\rfloor\}=0
\tag{Objetivo}
$$

para cada compacto interior $I$. Ni siquiera hace falta el límite cero si se obtiene la tolerancia de (UnVacio). No se afirma que $\delta^{-2}$ sea el orden exacto de la distancia.

**Una identidad de segundo momento para intervalos vacíos.** Pongamos $Z_i=\mathbf{1}_{\{\eta_i^{\rho+\delta}>\eta_i^\rho\}}$, $\lambda_\delta=\mathbb{E} Z_0$ y sea $g_+$ la distancia desde cero al siguiente sitio ocupado estrictamente a la derecha, condicionalmente en $Z_0=1$. Escribamos $\mathbb{E}_+$ para esa esperanza condicional, sin ponderar por la multiplicidad de las discrepancias. Entonces

$$
\boxed{\begin{aligned}
\mathbb{P}(J_\delta>n)&=\lambda_\delta\,\mathbb{E}_+(g_+-n)^+,\quad n\ge0,\\
\mathbb{E} J_\delta&=\frac{\lambda_\delta}{2}\mathbb{E}_+[g_+(g_++1)] .
\end{aligned}}                                                  \tag{Retorno}
$$

En efecto, cada sitio ocupado seguido de un intervalo hasta el próximo ocupado a distancia $g$ tiene exactamente $(g-n)^+$ sitios de partida en ese intervalo semiabierto desde los que el próximo ocupado estricto dista más de $n$. Se cuenta por traslación el intervalo que contiene el origen y luego se suma en $n$. Los intervalos son finitos por la densidad positiva de discrepancias. En particular $\lambda_\delta\mathbb{E}_+g_+=1$. Por (Vacio) y Markov, el objetivo cúbico es equivalente a

$$
\frac{\mathbb{E}_+g_+^2}{\mathbb{E}_+g_+}\le C\delta^{-2}.              \tag{Cociente}
$$

En (PalmQ) se observaba el entorno de una llegada de otra clase. Aquí se usa sólo el conjunto de sitios donde difieren las dos pendientes y se toman los intervalos entre sitios sucesivos.

**Por dónde continuar.** La identidad (AdQ) informa sobre encuentros de clases en posiciones vecinas. Para pasar a (Retorno) hace falta controlar la fracción de espacio que ocupan los intervalos largos. Una formulación concreta para intentar esa estimación consiste en seguir el primer desacuerdo de transferencias a través de una fila, usando que las entradas llegan desde la izquierda y que los relojes posteriores de la fila son independientes. Por (TiempoV) allí bastaría una cota en probabilidad hasta tiempo $A/\delta^2$ en un único sitio.

Las identidades algebraicas, las fórmulas de presión y los criterios de escala tienen alcances distintos. La estimación (FinLin) construye óptimos disjuntos en un evento cuya cota inferior tiende a cero. (DosDis) exige controlar una probabilidad alta. La cota cúbica daría estimaciones a escala $T^{1/3}$ para la semilla en la dirección $c$, utilizando los resultados de [F] a [H]. Aun en ese caso quedaría por identificar su ley límite y la del campo reescalado.
