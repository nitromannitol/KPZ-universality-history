# Qué permite iterar la aproximación por celdas de [G]

**12 de diciembre de 2026.** Trabajamos bajo (CU) en un intervalo abierto. Se parte de la presión del perfil lineal, con ley ordinaria de los relojes. La conexión con la primera discrepancia estacionaria sin sesgo es [I] (Vacio), con la implicación difícil revisada en [auditoria_vacio.md](auditoria_vacio.md). Esta nota no afirma una mejora del exponente. Demuestra dos obstrucciones a repetir [G] y una condición suficiente nueva por observación parcial, que permanece abierta.

## 1. Un fallo de presión y el costo de remuestreo

Sea $2<p\le3$ fijo. Ponemos

$$
\xi=\frac{p+1}{2p},\qquad a=1-\frac2p,\qquad
\xi-2a=\frac{3(3-p)}{2p}.
$$

Si $\Delta_b(\rho)=O(b^p)$ falla en un compacto interior, usamos el intervalo ampliado y las pendientes móviles del récord de [auditoria_vacio.md](auditoria_vacio.md) §§2–3. Escribimos $m=\Delta_b(\rho)/b^p\to\infty$, $H=b^{-1}$, $t=H^p/m$, $R=\sqrt{tH}$, $T=\tau t$ con $\tau$ fijo de (3) de aquella nota, $c=v'(\rho)$. Sea

$$
F=\psi((W_T^0(\rho)-Tv(\rho))/H),\qquad
\psi(z)=\max(-1,\min(1,z)).
$$

Entonces $\liminf_b\operatorname{Var}F>0$. En efecto (3) implica una excedencia positiva a escala $H$ con probabilidad fija. La media de $W_T^0(\rho)-Tv(\rho)$ es no positiva, y la segunda norma de la parte negativa es $O(H)$ por [F] (PuL). Cauchy–Schwarz da probabilidad positiva uniforme de $F\le0$.

Dividimos el horizonte en $L$ losas de duración $s=T/L$. Las unidades que permiten aplicar los puentes son

$$
B=H(\tau/L)^{1/p},\qquad W=\sqrt{s B}=R(\tau/L)^\xi,\qquad N=\lceil W\rceil .
$$

Cada celda $e$ es la intersección de una losa con una banda de etiqueta constante $\lfloor(y+c(T-u))/N\rfloor$ en la posición $y$ al tiempo $u$. Los bordes se asignan de modo determinista. Son independientes los relojes de las distintas celdas. Se distinguen las etiquetas $|k|\le L^3$, en conjunto $\mathcal I$. Escribimos $F^{(e)}$ para el valor obtenido reemplazando sólo la celda $e$ por otra independiente. Todos los límites en el índice del récord se toman **primero** con $L$ fijo.

**Lema de energía.** Para $F_{\mathcal I}=\mathbb E[F\mid\text{celdas de }\mathcal I]$, para cada $q$ fijo y $L$ suficientemente grande,

$$
\limsup_b\|F-F_{\mathcal I}\|_2^2\le C_qL^{-q},
\qquad
\limsup_b\sum_{e\in\mathcal I}\mathbb E(F-F^{(e)})^2\le C L^a.
\tag{E}
$$

Las constantes pueden depender del compacto ampliado, $p$ y $\tau$.

**Verificación.** Para la primera cota, remuestreamos todo el exterior. Si antes y después hay un ganador que permanece en las celdas distinguidas se conserva el máximo. El radio en unidades de $R$ es de orden $L^{3-\xi}$ y se aplica [F] (TubPu) a tiempo $T$ con el corte de [F] (Esc). La identidad de dos copias condicionales y $|F|\le1$ concluyen.

Para la segunda cota hay que modificar las escalas de [G] §§2.3–3.2. Explicitamos los cambios porque conservar $B=H/\sqrt L$ sería el primer paso incorrecto al iterar. Tomemos $L\ge\tau$ y $\widehat b=\varepsilon/B$ con $\varepsilon>0$ pequeña fija. Para $L$ suficientemente grande se tiene $\widehat b\ge b$ y (SupPu) vale con $\widehat M=2m\widehat b^{p-3}$. Ahora

$$
s m B^{-p}=1,\quad \widehat M\widehat b^3s=2\varepsilon^p\le1,\quad
(\widehat M s)^{1/3}=(2\varepsilon^{p-3})^{1/3}B.
$$

El margen de velocidades de [F] para $u\gtrsim\sqrt s$ se conserva a $L$ fijo porque $s\gtrsim_L b^{-2}$, $W/s=O_L(\sqrt b)$ y el radio en pendientes es $\gtrsim b^{1/4000}$. Esto permite usar $C_q B(u/s)^{1/3}$ en (Pu). En particular se mantienen las siguientes tres estimaciones de [G].

* **Premios y trayectorias en una losa.** Para pares de bloques dentro de $[-2L^3,2L^3]$, el máximo del error absoluto respecto de la forma dividido por $B$ tiene momentos de todos los órdenes en límite superior, uniformes en $L$ y el par. Se usa $H^+$ para estos momentos. En (Todos), los árboles de duraciones proporcionales a $s2^{-j/2}$ siguen sobre $\sqrt s$ por $W\le s$. Los costos normalizados de nivel $j$ son $O_Q(2^{j/Q-j/6}+2^{-3j/2})$ en norma $Q>6$, por (Pu), redondeo y $W^2/s=B$. En (SupTodos) se toman las tangentes para cada par y [F] (VenReg) en un número acotado de ventanas. El radio de excursión respecto de la recta entre centros, en unidades de $W$ y truncado en $10L^4$, cumple el mismo control de momentos por (LocBl). Los comparadores de pendientes $r_*\pm DW/s$ se admiten a $D,L$ fijos, y sus tubos se obtienen de [F] (TubPu). Un óptimo que los sobrepasara produciría por intercambio de segmentos un óptimo del comparador que sobrepasa su propio tubo. La probabilidad de falta de algún acceso en la caja tiende a cero a $L$ fijo.
* **Variación de las etiquetas.** Si $k_j$ son las etiquetas de un ganador elegido sin usar la partición, se conserva $\limsup_b\|L^{-1}\sum_{j=1}^L|k_j-k_{j-1}|^2\|_q\le C_q$. En (ParMalla) se inclina por $\lambda (W/s)\min\{|u|,T_s\}\operatorname{sgn}(u)$ para el salto de etiqueta $u$, con $T_s$ igual al semimargen en pendientes multiplicado por $s/W$. La corrección es $\le CB-dB\min(u^2,T_s|u|)$ por (CU). El momento exponencial del máximo a parámetro $1/B$ se acota prolongando al ganador durante $s$ hasta un destino fijo, al costo $O(B)$ con probabilidad condicional al menos $1/2$. Aquí $s\Delta_{1/B}\le2$ para las pendientes usadas. Sumando listas hacia atrás, el supremo del premio centrado sobre $B$ más $(d/2)\sum_j\min(u_j^2,T_s|u_j|)$ tiene momento exponencial a lo sumo $e^{CL}$. La parte negativa del óptimo cuesta $O_q(H/B)=O_q(L^{1/p})$ en norma $q$. Así se acota en norma la suma truncada por $C_q L$, y se recupera la suma de cuadrados como en [G], pues $T_s\to\infty$ a $L$ fijo.
* **Selección posterior al ambiente.** El conteo de [G] (Sel) sólo requiere esta variación, independencia entre losas, etiqueta final fija y momentos arbitrarios uniformes por par de bloques dentro de la caja, tomando el campo igual a cero fuera de ella. Para ver por qué sirve, con variación total $\le A L$, la probabilidad de poder visitar $k$ pares con una mala etiqueta de probabilidad por par $\le z$ es $\le(C(A+2)^2z(L/k)^3)^k$. Se eligen tiempos y luego los $2k$ índices por sus diferencias absolutas y signos, en orden inverso. Sumando en $k$ y tomando $A=z^{-1/8}$ se obtiene una fracción esperada $O(z^{1/4})$, incluido el error de variación. La integración por niveles con un momento auxiliar mayor que $4q$ da el control de momento $q$ en promedio sobre los pasos elegidos.

En la losa $j$ el antiguo ganador toca a lo sumo $U_j=C(1+|k_j-k_{j-1}|+D_j)$ celdas, a distancia a lo sumo $U_j$ de la inicial, donde $D_j$ es el radio de excursión indicado. Trabajamos en el éxito del confinamiento global. Sea $Y_j$ el error máximo normalizado del par elegido y, para $\beta=1/16$, sea $Z_j$ el máximo de los errores normalizados de los ambientes remuestreados, divididos por $(1+|k_e-k_{j-1}|)^\beta$, donde $k_e$ es la etiqueta de la celda reemplazada. Antes de elegir el par, el momento de $Z_j$ a cualquier orden $Q>1/\beta$ es acotado por suma sobre etiquetas, ya que cada ambiente remuestreado tiene la ley original. Las parejas de ambientes se construyen independientemente de una losa a otra. Por la selección anterior, $Y_j,Z_j$ tienen momentos arbitrarios en promedio y $U_j$ tiene segundo momento en promedio.

Una disminución sólo puede ocurrir si el antiguo camino toca la celda. Su costo es a lo sumo $(B/H)(Y_j+U_j^\beta Z_j)$ por reconexión entre los mismos extremos en la losa nueva. Las faltas de acceso cuestan $o_b(1)$ a $L$ fijo, y la salida global del tubo cuesta $O_q(L^{4-q})$ por acotación de $F$. Al sumar cuadrados y aplicar Hölder con $1+2\beta<2$, el costo total de las disminuciones es a lo sumo

$$
C(B/H)^2\sum_{j=1}^L\mathbb E[U_j^{1+2\beta}(Y_j^2+Z_j^2)]
\le C'(B/H)^2L
$$

en límite superior, con los errores anteriores ya absorbidos. La simetría de la sustitución da (E).

## 2. Dónde falla el intento de iteración directa

A potencia fija $p>2$ aparecen tres cambios.

1. Con las antiguas unidades $H/\sqrt L$, la comparación del momento en (ParMalla) costaría $\exp(C L^{p/2-1})$. En [G] el exponente de presión tiende a dos **antes** del límite en $L$. Para $p>2$ fijo la corrección a $B$ restaura el control del momento.
2. Con las unidades corregidas, la energía de (E) queda mayorada por $C L^a$ y el costo acumulado del error de descripción en [G] §4.2 queda mayorado por un múltiplo de $L^a$ por el error medio por losa. Una precisión fija no garantiza (Aprox) por esa cota.
3. Incluso concediendo (Aprox) gratis y bits exactos, en la separación de grados de [G] §4.3 se necesitaría $k\gg L^a$ para anular por la cota de energía la parte de grados altos. Con una ganancia de potencia en las influencias de primera norma, el factor $3^k$ sólo admite $k=O(\log L)$ en esa estimación de los grados bajos. El siguiente ejemplo prueba una limitación de las propias hipótesis numéricas, más allá de la elección de $k$.

## 3. Un contraejemplo al argumento basado sólo en influencias

**Lema.** Para todo $2<p\le3$ fijo hay variables acotadas $G_L$ de ley uniforme en $[0,1]$ para las cuales se cumplen (Aprox) con un bit por celda y las siguientes cotas, donde $\Delta_e G_L=G_L-G_L^{(e)}$ denota la diferencia con un remuestreo.

$$
\max_e\|\Delta_e G_L\|_\infty\le C_p L^{-1/p},\qquad
\sum_e\|\Delta_e G_L\|_2^2\le C\log L,\qquad
\sum_e\|\Delta_e G_L\|_1^2\le C L^{-\xi}\log L.
\tag{Ej}
$$

En particular la segunda cota satisface $C\log L\le C_p L^a$. El ejemplo tiene un ganador que toca toda celda de bits cuya modificación disminuye el valor y que puede conectarse al destino con saltos unitarios. No es OSBD. Sirve para refutar una implicación que usara sólo estos controles, el recorte, la codificación y la existencia de un camino testigo de poca variación.

**Construcción.** Sean $n=\lfloor L/2\rfloor$ y $M=\lceil L^\xi\rceil$. Para cada una de $M$ columnas tomamos $n$ bits justos independientes $X_{ij}$, todos independientes entre columnas. Sea $S_j=\sum_{i=1}^nX_{ij}$, $Z=\max_{1\le j\le M}S_j$. Para un uniforme $U$ independiente, ponemos

$$
G_L=F_Z(Z-)+U\,p_Z(Z),
$$

donde $F_Z$ y $p_Z$ son la función de distribución y las masas de $Z$. Esta aleatorización dentro de cada átomo da ley exactamente uniforme. El uniforme se puede dejar como aleatoriedad auxiliar de [G] §4. La variable es no decreciente en los bits. Si cambia sólo un bit y disminuye el valor, se modificó una columna que era el único máximo anterior. Por simetría de las columnas y del remuestreo se sigue

$$
\mathbb P(\Delta_e G_L\ne0)\le 2/M .
$$

Además el cambio en $Z$ es de a lo sumo uno y por tanto $|\Delta_e G_L|\le 2\max_k p_Z(k)$.

Veamos que $\max_k p_Z(k)\le C b_L$ con $b_L=\sqrt{\log L/L}$. Para $k>n/2+3\sqrt{n\log L}$ basta la cota de Chernoff binomial y la unión sobre las $M$ columnas. Para los demás $k$, sean $p_k=\mathbb P(S_1=k)$, $q_k=\mathbb P(S_1>k)$. Para $0\le d\le \lfloor1/b_L\rfloor$, el cociente $p_{k+d+1}/p_{k+d}=(n-k-d)/(k+d+1)$ es al menos $1-Cb_L$ para $L$ grande. Por productos y suma, $q_k\ge c p_k/b_L$ y

$$
p_Z(k)\le M p_k(1-q_k)^{M-1}
\le C b_L M q_k e^{-(M-1)q_k}\le C'b_L.
$$

Esto prueba las tres estimaciones de (Ej) al sumar en $nM$ bits y usar $b_L\le C_p L^{-1/p}$. La varianza descartada al condicionar en todos los bits es $\mathbb E[p_Z(Z)^2]/12\le C b_L^2$, que tiende a cero. Incluso si se cuenta $U$ como una celda adicional, su costo cuadrático es $O(b_L^2)$ y entra en ambas sumas de (Ej).

Se puede tomar una trayectoria que conserva la columna ganadora durante los $n$ primeros pasos y va por interpolación lineal redondeada hasta el extremo prescrito en los $L-n$ restantes, con pesos nulos en esta parte. Para un destino en $[1,M]$, el desplazamiento necesario es menor que $L-n$ para $L$ grande. Se puede exigir covariancia por traslación usando columnas en el grupo cíclico de tamaño $M$ y la misma regla de desempate relativa al destino. La suma de los cuadrados de los saltos en una construcción levantada a la recta es a lo sumo $M$. La variable final es la misma para todos los destinos, por lo que el promediado de [G] tampoco reduce su varianza.

La construcción sólo modela los datos de la etapa de separación de grados para cada $L$. No tiene la regla de composición libre entre escalas de las notas. Una prueba que utilice esa regla más allá de obtener las cotas de influencia podría evitar el ejemplo.

## 4. Un criterio condicional por observación parcial

Hay un reemplazo de la estimación de grados bajos que no exige codificar. Imaginemos un algoritmo aleatorio que consulta secuencialmente celdas completas de $\mathcal I$. La elección de la próxima celda y la decisión de terminar dependen de los valores ya leídos y de aleatoriedad independiente. Se permite incluir en esa aleatoriedad el exterior de $\mathcal I$. Sea $\mathcal D$ toda la información observada, incluidos los índices y la aleatoriedad auxiliar, y sea $r=\max_e\mathbb P(e\text{ consultada})$. Las celdas ya leídas no se consultan de nuevo.

**Cota de proyección.** Para cualquier $f$ centrada de cuadrado integrable que dependa de las celdas distinguidas,

$$
\boxed{\displaystyle
\|\mathbb E[f\mid\mathcal D]\|_2^2
\le C\sqrt r\sum_e\mathbb E(f-f^{(e)})^2 .}
\tag{Consulta}
$$

**Prueba.** Descomponemos $f=\sum_{S\ne\varnothing}f_S$ ortogonalmente por subconjuntos de celdas, aplicando el operador de centrar en cada coordenada de $S$ y el de promediar en las demás. Sea $U_k=\sum_{|S|=k} f_S$ y $W_k=\|U_k\|_2^2$. La energía $\mathcal E=\sum k W_k$ es la mitad de la suma del enunciado por independencia y ortogonalidad. Dada la información al terminar, las coordenadas no leídas siguen siendo independientes con su ley original. Se comprueba por inducción al revelar los valores, usando que la elección del siguiente índice precede a su lectura.

Si $J$ es el conjunto leído, los sumandos de $U_k$ con $S\cap J=\varnothing$ siguen siendo de grado $k$ ortogonales en las coordenadas restantes. Los demás tienen grado a lo sumo $k-1$ en ellas. Así

$$
\mathbb E\operatorname{Var}(U_k\mid\mathcal D)
\ge\sum_{|S|=k}\mathbb P(S\cap J=\varnothing)\|f_S\|_2^2,
\qquad
\|\mathbb E[U_k\mid\mathcal D]\|_2^2\le kr W_k.
$$

La suma hasta grado $K$ tiene proyección de norma a lo sumo $\sqrt{K r\mathcal E}$ por Cauchy–Schwarz. El resto tiene norma a lo sumo $\sqrt{\mathcal E/K}$. Elegimos $K=\lceil r^{-1/2}\rceil$, con el caso $r=0$ inmediato. Esto prueba (Consulta).

**Implicación para OSBD.** En los récords de §1 aplicamos (Consulta) a $f=F_{\mathcal I}-\mathbb E F$. La energía está acotada por la de $F$ por Jensen. Por (E),

$$
\limsup_b\operatorname{Var}(\mathbb E[F\mid\mathcal D])
\le C L^a\sqrt{\limsup_b r}+C_q L^{-q}.
\tag{Obs}
$$

Por tanto, para excluir el fallo de potencia $p$, bastaría construir en tales escalas procedimientos con una predicción cuya varianza tenga límite inferior positivo y con $\limsup_b r=o_L(L^{-2a})$. Por Cauchy–Schwarz basta cualquier estadístico leído, de segunda norma acotada y covarianza con $F$ separada de cero. Para $p<3$ una tasa $O(L^{-\xi})$ bastaría pues $2a<\xi$. Para $p=3$ este argumento requiere $o(L^{-2/3})$ o una ganancia en (E). Todas estas estimaciones de procedimientos son **hipótesis abiertas**.

**Por qué no se puede leer sólo el óptimo.** Incluso para decidir exactamente el evento $F>0$, toda regla correcta casi seguramente debe consultar con probabilidad separada de cero una celda prefijada del interior. Para verlo, tomamos un tiempo determinista $u$ en la mitad de la primera losa y una fila $i$ con $i+c(T-u)$ a distancia a lo sumo uno de $N/2$. Para $b$ pequeño a $L$ fijo, el segmento de esa fila entre $u$ y $u+1$ queda dentro de la celda de etiqueta cero de la primera losa. Sea $A$ el acceso desde $(i,u+1)$ hasta $(0,T)$. Como $-i/(T-u-1)\to c$ en el sentido de que su diferencia con $c$ tiende a cero, $\mathbb P(A^c)\to0$ por el margen de velocidad y el cono de Poisson.

El evento de no consultar la celda y contestar $F\le0$ es medible en las demás celdas y la aleatoriedad auxiliar. Condicionando en todo menos las marcas del segmento, se conoce además $A$. Si éste ocurre, un número suficientemente grande de marcas en el segmento fuerza $F>0$, pues se puede partir de la fila $i$, quedarse hasta $u+1$ y seguir el camino de acceso. La probabilidad condicional es estrictamente positiva. Por corrección casi segura, el evento de no consultar y contestar $F\le0$ tiene intersección nula con $A$. En consecuencia

$$
\mathbb P(\text{consultar la celda})\ge\mathbb P(F\le0)-\mathbb P(A^c).
$$

El primer término tiene límite inferior positivo por §1. El argumento usa realizaciones posiblemente muy raras y deja abierta la observación **aproximada**. Una lista de celdas que certifica la excedencia una vez conocido el ambiente no es un procedimiento que las encuentre sin leer las demás.

## 5. Estado

Bajo (CU) se obtienen (E) en las escalas de fallo y (Obs) para cualquier procedimiento de lectura parcial. El ejemplo de §3 descarta la iteración directa de la etapa numérica de [G] aun con codificación prácticamente exacta y una energía mucho menor que la permitida. La última obstrucción de §4 descarta el procedimiento exacto basado sólo en celdas ganadoras. Queda abierta la existencia de una observación parcial correlacionada con el premio en el régimen de (Obs), así como la potencia tres.
