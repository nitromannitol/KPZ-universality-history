# Horizonte estacionario de BD, cociclos y geodésicas semiinfinitas

15 de diciembre de 2026, Santiago. **Versión 1 con adenda §21.** BD bilateral clásico con adhesión lateral en toda la recta, relojes de Poisson de tasa uno por sitio en tiempos reales, incluidos todos los retornos. Se trata de una consecuencia de (873) con los insumos de esta carpeta y los resultados de Busani, Seppäläinen y Sorensen sobre el paisaje dirigido. No se emplea la caracterización de Dauvergne y Zhang. Los perfiles discretos son los equilibrios minimizantes de **un mismo pasado**. No se mezclan realizaciones independientes de distintas pendientes.

La parte I identifica toda lista finita por invariancia y unicidad. La parte II controla los saltos en el parámetro mediante el transporte de discrepancias de [045] y las dos losas de [052], con la escala mejorada de coalescencia de [092]. Da convergencia en la topología $J_1$ de Skorokhod, además de las leyes en listas. La parte III identifica los cociclos en los dos sentidos del tiempo en el mismo paisaje. La parte IV trata las geodésicas semiinfinitas. En particular se explica por qué una geodésica discreta en una dirección determinista interior necesariamente está calibrada por el perfil correspondiente, incluso si no se la definió con ese perfil. La parte V excluye las facetas terminales y deduce la existencia de dirección para toda geodésica semiinfinita. La parte VI obtiene también la convergencia angular conjunta sin usar la curvatura clásica.

**Fuentes internas.** En *avances/* se usan [001] *insercion* v2 §§1–2, [007] *equilibrio* v2 §§1–3, [013] *penalizacion* v2 §1, [045] *pares* v1 §§1–3, [046] *vecinas* v1 §1, [052] *pendientes* v1 §§1–4, [088] *duplicacion* v1 §§1 y 6, [091] *tramos* v1 §§1–6, [092] *ramas* v1 §§3–5, [093] *franja* v1 §6, [095] *coronas* v1 introducción y [097] *cambio* v1 §1.

También [106] *compresibilidad* v1 §3, [107] *browniano* v1 §§1 y 4, [108] *curvatura* v1 §§1 y 5, [109] *exponentes* v1 §§2 y 5–6, [112] *tangente* v1 §§1–2 y 5, [113] *referencia* v1 §§1–4, [117] *horizonte* v1 §2, [118] *identificacion* v1 §6 (261d03a1dce1) y [119] *acoplamiento* v1 §§1–5 (9400b9a1ea7f). En [119] utilizamos los registros y la compactación de caminos, cambiando la ley de las entradas a una estacionaria en todo el tiempo. En particular no imponemos independencia del equilibrio en una fecha respecto de las marcas anteriores a esa fecha. Para las unidades adaptadas y las afirmaciones sobre listas finitas bastan (817)–(818) y la duplicación, sin la curvatura clásica. Para los saltos en $J_1$ uso primero (782) y (795), y en §21 explico cómo prescindir de ambos.

**Fuente externa.** BSS denota [Busani, Seppäläinen y Sorensen, *The stationary horizon and semi-infinite geodesics in the directed landscape*, v8](https://arxiv.org/html/2203.13242v8). Consulté el texto del [teorema 2.1](https://arxiv.org/pdf/2203.13242v8#page=7) y las definiciones y teoremas de [§§5.1–5.2](https://arxiv.org/html/2203.13242v8#S5) que se precisan abajo. BSS trabaja con varianza dos por unidad y deriva $2\xi$ para parámetro $\xi$. Para las propiedades de los caminos al final también doy una verificación interna de la unicidad con un extremo fijado. No se presupone un horizonte de BD ya identificado.

## I. Los perfiles en un corte

### 1. Unidades y signos

Fijemos una sucesión determinista $T\to\infty$, $q=q_T$ en un compacto interior con margen, $c=v'(q)$. Todas las constantes en BD pueden ser uniformes en ese compacto. Usamos (832) con $B=\sigma_T(q)$, $R=B^2$, $b=(\chi(q)/2)^{1/3}$, $a=b^2$, $D=D_T=aB$, $L=L_T=bR$. Por (775) ambas razones de cambio están en un compacto positivo y $\chi(q)L/D^2=2$. Se pueden usar también (874) por la equivalencia de unidades de [119] §1. Para un parámetro $\xi$ en un intervalo compacto determinista $I$ de longitud positiva, las pendientes y la fila son
$$
 \begin{split}
  r_-(\xi)&=q-2\xi D/L,\qquad r_+(\xi)=q+2\xi D/L,\\
  i_t(x)&=\lfloor cTt+Lx\rfloor,\qquad z_t(i)=(i-cTt)/L .
 \end{split}                                                        \tag{HM1}
$$
El subíndice $-$ indicará una construcción con el pasado y $+$ una con el futuro. El sentido de continuidad respecto de $\xi$ será el derecho en ambas. Los precios quedan en el compacto ampliado para $T$ grande. Por (818),
$$
 \frac{T[c(r_\pm(\xi))-c]}L=\pm \xi+o(1),\qquad
 \frac T D[v(r_\pm(\xi))-v(q)-c(r_\pm(\xi)-q)]
                           =\xi^2+o(1),                             \tag{HM2}
$$
uniformemente en $I$. En efecto los argumentos de $Q_T$ son $\pm2b\xi$, y los factores ante $Q_T',Q_T$ son $1/b,1/a$ respectivamente. Para $q_T$ oscilante se razona por subsucesiones de precios convergentes. Las mismas fórmulas rigen al usar las unidades (874).

Para cada pendiente $r$ consideramos los perfiles físicos estacionarios $h^r$ de [007] y [095], con gradientes $\eta_i^r=h_{i-1}^r-h_i^r$ de media $r$. En cada muestra fijamos $h^r_0(0)=0$ y mantenemos la misma constante aditiva a todas las fechas. Usamos una sola familia de relojes en espacio y tiempo para todas las pendientes.

Hacemos primero la construcción en un denso numerable, como en [052] §1. La ley conjunta de gradientes es estacionaria en tiempo y espacio por la construcción como funciones del mismo pasado. La versión ordenada se obtiene en las fechas racionales simultáneamente y se prolonga a todos los cortes, incluidas las dos caras, por las actualizaciones locales. Al tomar límites derechos en $\xi$ para $r_-(\xi)$ se toman límites **izquierdos** en $r$. Los gradientes enteros son monótonos y tienen finitos cambios en cualquier compacto de precios en cada sitio a fecha fija. La misma afirmación vale en todo conjunto acotado de sitios y tiempos, pues hay finitas actualizaciones que alcanzan esos gradientes. Las identidades de evolución se conservan por los conos finitos de cada ventana. En toda pendiente determinista los límites de ambos lados coinciden con la versión original casi seguramente por orden y medias, ya que el coste medio de una diferencia de gradientes es exactamente la diferencia absoluta de pendientes. Se pueden fijar las convenciones laterales sin cambiar la ley en ninguna lista determinista.

Sea $s$ determinista. Anclamos en $i_s(0)$ y definimos por interpolación lineal en $x$
$$
 E_{T,s}^\xi(z_s(i))=
 \frac{h_i^{r_-(\xi)}(Ts)-h_{i_s(0)}^{r_-(\xi)}(Ts)+q(i-i_s(0))}{D}.
                                                                    \tag{HM3}
$$
El ancla está a distancia $\le1/L$ de cero. La familia de entradas es independiente de los relojes estrictamente posteriores a $Ts$. Para una sola $\xi$ converge en $C_{\rm loc}(\mathbb R)$ a un browniano bilateral de varianza dos y deriva $2\xi$. En efecto a la pendiente propia se usa (779) con $n=\lfloor L\rfloor$, (776) y $\chi(q)L/D^2=2$, y el cambio de precio añade exactamente $2\xi(x-z_s(i_s(0)))$. El desplazamiento del ancla es inocuo por ajuste.

### 2. Recortes para todas las derivas de un compacto

Para cada extremo $\xi$ de $I$ el control
$$
       \sup_x \frac{|E_{T,s}^\xi(x)-2\xi x|}{(1+|x|)^{3/4}}           \tag{HM4}
$$
tiene todas las normas uniformes. Por (607), en radio $2^{j+1}$ la norma de orden $p$ del máximo del numerador es $\le C_p2^{j/2}$ para $j\ge0$. La contribución desde las coronas de índice $\ge j$ es $\le C_p'2^{-j/4}$. A izquierda de la referencia se resta un prefijo de una ventana trasladada. Por orden de gradientes la envolvente
$$
      \sup_{\xi\in I}|E_{T,s}^\xi(x)|
       \le C_I |x|+V_{T,s}(1+|x|)^{3/4}                             \tag{HM5}
$$
rige con $C_I=2\max_{\xi\in I}|\xi|$ y $V_{T,s}$ la suma de (HM4) en los extremos. Aquí se usó el orden en sentidos opuestos a los dos lados de la referencia. La interpolación lineal conserva el encierro.

Usamos el campo crudo $A_T$ de (832), con valor $-\infty$ en falta de acceso. En los dominios de (875) hay para cada $m$ y cada $J>0$ fijo un control $V_{T,m,J}$ de normas uniformes de todo orden tal que
$$
 \begin{array}{ll}
      A_T(x,u;y,t)\le V_{T,m,J}-J|x| & (|y|<m),\\
      A_T(x,u;y,t)\le V_{T,m,J}-J|y| & (|x|<m).
 \end{array}                                                       \tag{HM6}
$$
Se necesita el $J$ arbitrario porque la entrada puede tener deriva no pequeña. Un descuento fijo muy chico no bastaría en (HM5).

En efecto pongamos $p=q\pm JD/L$ y leamos una lista de premio $Q$ de $i=i_u(x)$ a $j=i_t(y)$. La diferencia de su valor en unidades $D$ con el corregido por $p$ es
$$
 \frac{(t-u)T}D[v(p)-v(q)-c(p-q)]
       -\frac{p-q}D[j-i-cT(t-u)] .
$$
El primer sumando es acotado por (HM2). El segundo es $\mp J(y-x)+O(J/L)$, de modo que elegimos el signo que da $-J|y-x|$. Para el premio a $p$ usamos (655) con la punta acotada como referencia, en las dos elecciones deterministas. En efecto $|c(p)-c|T\le C_J L$ y $\sigma_T(p)\asymp B$ por (818). Por (654) sirve la losa ampliada a $[-mT,mT]$ y por [091] §1 se puede usar el eje móvil de velocidad $c$. Esta prueba de (HM6) da también el mismo techo para los dos intervalos de extremos temporales fijos de cualquier largo positivo, variando $m$.

El registro (875) puede llevar entonces en lugar de $k_m$ **todo entero positivo**. Para justificar convergencia conjunta con el campo basta (HM6) con descuento mayor en una unidad, recorte espacial de la punta libre y [119] §1. La envolvente parabólica del límite controla su cola. Asimismo (HM4) se puede registrar conjuntamente cuando se ha demostrado la convergencia local de los perfiles en una lista de pendientes, por la cota de coronas. Se conserva la posibilidad de usar la ley discreta entera al hacer una realización de [119] §2.

### 3. Identificación de cada lista finita

Tomemos $\xi_1<\cdots<\xi_k$ prefijados. A lo largo de cualquier subsucesión se puede extraer un límite de los perfiles (HM3), con las marginales indicadas en §1. Denotémoslo $(E^1,\ldots,E^k)$. El campo sobre las losas posteriores a $s$ converge conjuntamente por (873), de modo independiente de la lista en el corte, a la restricción correspondiente de un paisaje dirigido $\mathcal L$.

Para $t>s$ el máximo
$$
       V_{T,s,t}^\xi(y)=
           \max_{i\in\mathbb Z}\{E_{T,s}^\xi(z_s(i))
                               +A_T(z_s(i),s;y,t)\}                 \tag{HM7}
$$
es la altura corregida en la fila $i_t(y)$ con ancla en $i_s(0)$ a $Ts$. Al restarle el valor en $y=0$ da exactamente la entrada de (HM3) en el corte $t$ en los puntos de la malla. En compactos de $(y,t)$ con $t>s$ el máximo se confina en un compacto de orígenes con probabilidad arbitrariamente alta, uniformemente en $\xi\in I$. En efecto (HM5) y (HM6) con $J>C_I+1$ controlan el exterior y el sitio ancla da un piso uniforme ajustado por acceso y (657), (873). En un compacto ya recortado basta convergencia uniforme local y densidad de la malla de orígenes. En el límite se retira el recorte por la parábola (834) y el crecimiento a lo sumo lineal de cada perfil. En particular, a cada $t>s$ fijo, la lista de los máximos reanclados converge a
$$
  \big((\mathcal L_{s,t}E^j)^\circ\big)_{j=1}^k,\quad
  (\mathcal L_{s,t}E)(y)=\sup_x\{E(x)+\mathcal L(x,s;y,t)\},
       \qquad f^\circ=f-f(0).
$$
La salida macroscópica es continua por el mismo recorte, de modo que interpolar en las filas finales o usar el crudo da el mismo límite.

Por estacionariedad conjunta del equilibrio discreto en espacio y tiempo, la lista a $t$ tiene la misma ley que al inicio salvo un corrimiento determinista de malla de módulo $\le1/L$. Este corrimiento cuesta $o_{\mathbb P}(1)$ localmente por el ajuste de las marginales. Se sigue que la ley extraída es invariante para **toda** duración positiva. Fijar cualquier $t>s$ en el argumento no exigió pasar a otra subsucesión ni un suceso simultáneo en todas las duraciones.

Cada marginal continua de deriva $2\xi_j$ está en la clase de entradas de BSS (2.2) y satisface sus condiciones asintóticas (2.4) por sublinealidad del browniano, también si $\xi_j=0$. Por la unicidad de [BSS, teorema 2.1](https://arxiv.org/pdf/2203.13242v8#page=7), la ley invariante es la del horizonte estacionario $(G_{\xi_1},\ldots,G_{\xi_k})$ de (856) con $a_j=2\xi_j$. También basta su propiedad de atracción en intervalos compactos aplicada a esta entrada invariante. Concluimos en la sucesión completa
$$
             (E_{T,s}^{\xi_j})_{j=1}^k
                   \Longrightarrow (G_{\xi_j})_{j=1}^k
                       \quad\text{en }C_{\rm loc}(\mathbb R)^k.     \tag{HM8}
$$
Para parámetros deterministas $\xi_{j,T}\to\xi_j$ se obtiene lo mismo, con copias iguales para límites coincidentes. En efecto en un intervalo espacial compacto, la norma uniforme de la diferencia entre dos entradas se acota por la suma de las discrepancias de gradientes en las aristas que abarcan el compacto y la referencia, dividida por $D$. Por orden y medias su primera norma es $\le C|\xi_{j,T}-\xi_j|$ para $T$ grande.

## II. Los saltos en el parámetro

### 4. Estimación para dos subintervalos adyacentes

Usamos ahora (782) y (795) en el compacto ampliado, de modo que $B\asymp T^{1/3}$, $L\asymp B^2$ y $D\asymp B$. Este paso cuantitativo puede omitirse si sólo se desean (HM8), sus consecuencias en listas y las geodésicas de parámetros prefijados.

Sea $n\le C_0 B^2$ y $J_0$ cualquier bloque de $n$ aristas deterministas. Definimos en $I$, en una época determinista común $Ts$, la medida positiva

$$
 \Lambda_T((u,v])=
       D^{-1}\sum_{i\in J_0}
          (\eta_i^{r_-(u)}(Ts)-\eta_i^{r_-(v)}(Ts))\qquad(u<v).       \tag{HM9}
$$
Por la convención lateral es una medida de Stieltjes, finita y puramente atómica, sin masa en puntos deterministas casi seguramente. Se da masa cero al extremo izquierdo de $I$. Los límites laterales usados en (309) y los de (HM9) concuerdan en los extremos deterministas necesarios para comparar estas medidas.

Sean $I_1,I_2$ los dos hijos de una división por mitad de un intervalo determinista de longitud $\delta\le1$ en $I$, con la convención de abierto a izquierda. Para todo $\varepsilon>0$,
$$
 \mathbb P\{\min(\Lambda_T(I_1),\Lambda_T(I_2))>\varepsilon\}
                  \le C_{C_0,I}\delta^{6/5}\varepsilon^{-4/5}.       \tag{HM10}
$$
La cota se extiende a intervalos adyacentes de longitud total $\delta$ divididos en cualquier posición determinista. En particular es uniforme cuando $\delta$ es arbitrariamente pequeño a $T$ fijo suficientemente grande.

**Prueba.** Los dos intervalos de pendientes físicas son adyacentes en orden contrario, de largos $\le C\delta/B$. Sean $A,B'$ las clases de discrepancias en ese orden de pendientes físicas y $\bar r$ el separador. La intensidad de cruces (311) satisface
$$
    W(A\times B')=\iint_{A\times B'}(c(v)-c(u))\,du\,dv
                                      \le C\delta^3/B^3              \tag{HM11}
$$
por el techo de $v''$ de (782). Aquí la $v$ de integración es una coordenada de precio. No se hace el conteo en una pendiente extraída de la muestra.

Para una duración determinista $\tau\ge1$ usamos las dos losas de [052] §3 a ambos lados de $Ts$. Tras una traslación supongamos que el bloque es $(0,n]$ en coordenadas de gradientes. En la primera losa exigimos que los antepasados mínimos de $0,n$ para $\bar r$ coincidan en un sitio $z$. En la segunda, que ningún sitio de $(0,n]$ sea antepasado mínimo para $\bar r$ de ningún destino. Sea $G$ la conjunción. La primera exigencia falla con probabilidad $\le C n \tau^{-2/3}$ por (667), (795). La segunda tiene la misma cota por la intensidad de sitios elegidos de [092] §4. En efecto los orígenes mínimos son no decrecientes en el destino, van a los dos infinitos y cada origen utilizado se corresponde con el primer destino que lo usa. Por traslación su intensidad es la probabilidad de cambio de origen entre destinos vecinos. No se pide independencia entre las dos losas de trayectorias.

Para aclarar el uso de (313), mantenemos anclas durante las dos losas. Sean $K^a=h^{r_1}-h^{\bar r}$ y $K^b=h^{\bar r}-h^{r_3}$ las dos fronteras de [045] §1, donde $r_1<\bar r<r_3$ son los extremos de las clases. Las unidades de clase $a$ en el sitio $i$ llevan las etiquetas enteras de $(K^a_{i-1},K^a_i]$, y lo mismo para $b$. En una losa y para un destino $y$ con antepasado $i$ del perfil intermedio se tiene $K_y^a(\text{fin})\ge K_i^a(\text{inicio})$ y $K_y^b(\text{fin})\le K_i^b(\text{inicio})$ por la oferta del mismo camino en los otros dos perfiles.

En $G$, las $a$ del bloque a $Ts$ estaban inicialmente a derecha estricta de $z$ y las $b$ a izquierda o en $z$. Toda pareja del bloque con la $b$ en o a derecha de la $a$ se cruzó por tanto en la primera losa. En la segunda existen destinos consecutivos $y,y+1$ con antepasados $\le0$ y $>n$. Las mismas desigualdades muestran que todas las $a$ del bloque terminan en o a izquierda de $y+1$, y todas las $b$ en o a derecha de $y+1$. Por ello las parejas aún en orden contrario se cruzan en la segunda losa. Se cuenta a la $b$ a la derecha de la $a$ en caso de coincidencia de sitio, conforme a (264)–(265).

Asignamos los cruces de la primera losa al sitio final de su $a$ y los de la segunda al inicial. Para cada losa, por traslación, Tonelli, compensación de la marca en la columna física y (266), el número medio asignado al bloque es $n\tau W(A\times B')$. Esto vale antes de restringir a $G$. Se obtiene así
$$
 \begin{split}
  \mathbb P(G^c)&\le C n \tau^{-2/3},\\
  \mathbb E[\mathbf1_G\Lambda_T(I_1)\Lambda_T(I_2)]
                      &\le 2n \tau W(A\times B')/D^2 .
 \end{split}                                                        \tag{HM12}
$$
Por Markov y (HM11) la probabilidad buscada es a lo sumo
$$
         C\big[(\tau/T)^{-2/3}
                       +(\tau/T)\delta^3/\varepsilon^2\big].
$$
Si $\varepsilon\le\delta^{3/2}$ basta la cota trivial en (HM10). En otro caso elegimos $\tau=T\varepsilon^{6/5}\delta^{-9/5}\ge1$ y resulta (HM10). El factor $D^{-2}$ del producto normalizado y la disponibilidad de ambas losas son esenciales.

### 5. Excluir que un salto de tamaño visible se disperse

Partimos $I$ en celdas iguales de largo $\delta\le1$ con $\delta=|I|/m$. Sea
$$
     E_T(\delta)=\max_{\text{celdas }J}
        \left(\Lambda_T(J)-\max_{\xi\in J}\Lambda_T(\{\xi\})\right),
$$
dando valor cero al segundo máximo si no hay átomo. Se cumple
$$
          \mathbb P(E_T(\delta)>\varepsilon)
               \le C_{I,C_0}\varepsilon^{-4/5}\delta^{1/5}.          \tag{HM13}
$$
Para verlo consideramos todas las subdivisiones diádicas de las celdas y fijamos $0<\gamma<1/4$. En el nivel $j\ge0$, con $m2^j$ intervalos de largo $\delta 2^{-j}$, prohibimos que ambos hijos de alguno de ellos tengan masa mayor que
$$
       \varepsilon_j=\varepsilon(1-2^{-\gamma})2^{-\gamma j}.
$$
Por (HM10) la suma de probabilidades es a lo sumo
$$
    C_{I,C_0,\gamma}\varepsilon^{-4/5}\delta^{1/5}
                          \sum_{j\ge0} 2^{-(1-4\gamma)j/5}.
$$
En éxito, en cada celda se sigue el hijo con más masa en cada división. Se pierde en total a lo sumo $\sum_j\varepsilon_j=\varepsilon$. La intersección decreciente es vacía o un solo punto, así que la continuidad desde arriba de la medida finita prueba (HM13). Esta estimación controla también una acumulación de muchos saltos pequeños que en conjunto tengan tamaño visible.

### 6. Convergencia en $J_1$ en un corte

Escribimos $D(I;C_{\rm loc})$ para las funciones continuas por la derecha con límites por la izquierda en el parámetro, con la topología $J_1$. En un compacto de espacio se admite un mismo homeomorfismo creciente del intervalo $I$ para todas las posiciones, uniformemente próximo a la identidad. Se obtiene

$$
       \xi\longmapsto E_{T,s}^\xi
                  \quad\Longrightarrow\quad
       \xi\longmapsto G_\xi
        \quad\text{en }D(I;C_{\rm loc}(\mathbb R)).                  \tag{HM14}
$$
Para cada radio fijo $M$ elegimos en (HM9) todas las aristas que abarcan $[-M,M]$ en coordenadas $z_s$, la referencia y las filas de interpolación vecinas. Su número es $\le C_M B^2$. Por orden y telescopía, para $\xi<\zeta$,
$$
       \sup_{|x|\le M}|E_{T,s}^\zeta(x)-E_{T,s}^\xi(x)|
                          \le\Lambda_T((\xi,\zeta]).
$$
Aproximamos el proceso por la escalera que en cada celda de §5 toma el valor en el extremo izquierdo hasta el centro y desde el centro el valor en el extremo derecho. A malla fija converge en ley a la misma operación sobre $G$ por (HM8).

En el evento $E_T(\delta)\le\varepsilon$ movemos linealmente por tramos los centros de las celdas a sus átomos de mayor masa, fijando las fronteras y dejando intactos los centros sin masa en su celda. Ningún punto determinista de la partición es átomo casi seguramente. El cambio de parámetro es creciente, de distancia uniforme a la identidad $\le\delta$. Antes y después del átomo principal la discrepancia en norma uniforme entre la escalera y el perfil original con ese cambio es $\le\varepsilon$ en $[-M,M]$. En el instante mismo se usan los valores derechos. Por tanto (HM13) acota la probabilidad de un error superior a $\max(\varepsilon,\delta)$ en la distancia $J_1$ definida por cambios crecientes y norma uniforme. La acotación local en $C_{\rm loc}$ usa, por ejemplo, la suma de las normas uniformes truncadas en uno en radios enteros $m$, con pesos $2^{-m}$. Al trabajar hasta radio $M$ se agrega sólo $2^{-M}$ a la distancia.

Para $G$ la escalera converge casi seguramente en esa distancia al afinar la malla. En cada radio $M$ hay sólo finitos cambios del perfil en $I$ por [BSS, teoremas 5.1(v) y 5.3(iii)](https://arxiv.org/html/2203.13242v8#S5). En efecto la constancia a derecha y a izquierda en entornos posiblemente distintos de cada parámetro excluye todo punto de acumulación de cambios en el compacto. Los extremos deterministas no son saltos por el teorema 5.5(iii) de la misma fuente. Basta mover los centros a esos cambios. Ahora probamos contra funciones acotadas de Lipschitz uno para la distancia anterior, usando primero la comparación a malla fija, luego $\delta\downarrow0$ a $M,\varepsilon$ fijos y finalmente $M\uparrow\infty,\varepsilon\downarrow0$. Esto demuestra (HM14), por ejemplo aproximando también los indicadores de cerrados por funciones de la distancia al cerrado. La prueba evita inferir $J_1$ sólo de la monotonía y de (HM8).

## III. Dos cociclos en el mismo paisaje

### 7. Invertir el tiempo discreto sin suponer reversibilidad de BD

Sean $\omega$ los relojes dados y $\check\omega$ los mismos puntos con el signo del tiempo invertido. Construimos los equilibrios $\check h^r$ de [007] en los relojes invertidos. En cada tiempo $s$ físico definimos
$$
      (\mathcal D f)_i=\max(f_i,f_{i-1}-1,f_{i+1}-1),\qquad
      g_i^r(s)=\big[\mathcal D\check h^{-r}((-s)-)\big]_i.            \tag{HM15}
$$
El símbolo $(-s)-$ es la cara anterior de la fecha invertida. La pendiente espacial media de $g^r$ en signo de altura es $+r$. En efecto la corrección local tiene media finita y estacionaria por (607). En $g^{r_+(\xi)}$ se usa el límite derecho en $\xi$ de la entrada invertida, es decir el límite izquierdo en su precio $-r_+(\xi)$.

Por (273), $\mathcal D$ es el producto $RL$ de las transformaciones locales de [046] y $\mathcal D U_i=U_i^*\mathcal D$. Componiendo en orden inverso se obtiene para $s<t$ físicos
$$
 \begin{split}
    h^r_j(t)&=\max_i\{h^r_i(s)+H_{s,t}(i,j)\},\\
    g^r_i(s)&=\max_j\{H_{s,t}(i,j)+g^r_j(t)\}.
 \end{split}                                                       \tag{HM16}
$$
La segunda identidad usa las marcas invertidas de $[-t,-s)$, exactamente las de $(s,t]$ en el orden físico contrario. Las composiciones se justifican por conos. Los incrementos de $g^r$ a $s$ usan sólo las marcas de tiempo físico estrictamente mayor que $s$. Las diferencias de alturas en fechas distintas son independientes de la elección de ancla común.

La transformación $\mathcal D$ conserva el orden de diferencias espaciales. Si $f-\tilde f$ es no decreciente y $i<j$, sean $k,l$ ganadores para $\mathcal D f$ en $i$ y $\mathcal D\tilde f$ en $j$. Si $k\le l$, se compara con las ofertas en las mismas filas y se usa $(f-\tilde f)(k)\le(f-\tilde f)(l)$. Si $k>l$, por la distancia admisible uno necesariamente $j=i+1$, $k=j$, $l=i$. Intercambiar los oferentes para estimar las otras dos lecturas conserva los accesos y ahorra dos unidades. En ambos casos $\mathcal D f-\mathcal D\tilde f$ es no decreciente.

Sea $\check H$ el núcleo de BD en los relojes invertidos. La identidad de operadores aplicada a una semilla en $j$ da
$$
 \max_{|k-i|\le1}\{\check H_{[-t,-s)}(j,k)-|k-i|\}
      =\max_{|l-j|\le1}\{H_{s,t}(i,l)-|l-j|\}.                       \tag{HM17}
$$
Por simetría de $v,\chi$ se usan los mismos $D,L$ en la lectura invertida al precio $-q$, con velocidad $-c$. Los centros por duración y desplazamiento de las dos lecturas coinciden salvo $O_K(1)$ por los vecinos. En cada par de fechas racionales normalizadas las caras de borde coinciden casi seguramente para toda la sucesión. Por (657) y (873) hay ajuste conjunto de los dos campos y los cambios de una fila cuestan $o_{\mathbb P}(1)$ en compactos de duración positiva después de normalizar. Así en toda subsucesión límite conjunta los dos campos están relacionados casi seguramente por
$$
       \mathcal L^\leftarrow(x,s;y,t)=\mathcal L(y,-t;x,-s)           \tag{HM18}
$$
primero en cuádruplas racionales y después por continuidad. Esto identifica la ley conjunta a partir de (873). En particular la inversión temporal pura aquí es un paisaje dirigido. No se reemplazan los núcleos discretos por sus traspuestos término por término. La identidad (HM17) permite prescindir incluso de un enunciado externo de simetría adicional.

### 8. Alturas en todas las fechas

Para cada $\xi\in I$ tomamos las variables en coordenadas móviles, ancladas en $(0,0)$,
$$
 \begin{split}
  Z_T^\xi(x,t)&=
    D^{-1}[h^{r_-(\xi)}_{i_t(x)}(Tt)-h^{r_-(\xi)}_0(0)
                   +q i_t(x)-Tt\,v(q)],\\
  U_T^\xi(x,t)&=
    D^{-1}[g^{r_+(\xi)}_{i_t(x)}(Tt)-g^{r_+(\xi)}_0(0)
                   -q i_t(x)+Tt\,v(q)] .
 \end{split}                                                       \tag{HM19}
$$

Para enunciar convergencia en espacios de funciones continuas de $(x,t)$ se interpola bilinealmente en una malla determinista, por ejemplo de paso $1/T$ en ambas coordenadas. Se conserva el parámetro $\xi$ sin interpolarlo. Los errores de estas interpolaciones frente al crudo son $o_{\mathbb P}(1)$ en cada compacto, simultáneamente en todo $I$, como se comprueba enseguida.

Denotemos por $W^{\leftarrow}$ y $W$ los cociclos de BSS de $\mathcal L^\leftarrow$ y $\mathcal L$, respectivamente. Entonces conjuntamente
$$
 \begin{split}
   A_T &\Longrightarrow\mathcal L,\\
    (Z_T^\xi,U_T^\xi)_{\xi\in I}
      &\Longrightarrow (Z^\xi,U^\xi)_{\xi\in I},\\
   Z^\xi(x,t)&=W^{\leftarrow}_{\xi+}(x,-t;0,0),\qquad
   U^\xi(x,t)=W_{\xi+}(x,t;0,0).
 \end{split}                                                       \tag{HM20}
$$
En la primera línea usamos (873), en la segunda $D(I; C_{\rm loc}(\mathbb R^2)^2)$ con un **mismo** cambio de parámetro para las dos coordenadas. En particular se obtiene la convergencia de los cociclos anclados en cualquier otro punto por diferencias. Para la altura procedente del pasado, el incremento corregido de un tramo calibrado es $Z^\xi(y,t)-Z^\xi(x,s)$. Para el cociclo del futuro es $U^\xi(x,s)-U^\xi(y,t)$. Ésta es la razón de los signos de (HM19).

**El pasado.** Fijado un compacto en cada componente del par campo y alturas, elegimos $s$ fijo estrictamente debajo de cero y de todas las fechas en juego. Por (HM7) y (HM16) se tiene exactamente en las filas crudas
$$
    Z_T^\xi(x,t)=V_{T,s,t}^\xi(x)-V_{T,s,0}^\xi(0).                  \tag{HM21}
$$

La entrada en $s$ y el campo de tiempos iniciales $\ge s$ convergen conjuntamente, con límites independientes. Para evitar efectos de borde de la interpolación se puede comprobar la independencia con consultas crudas en una familia numerable densa, usando los errores de (657) y el ajuste dado por (873) y (HM14).

En el máximo de (HM21), tras el recorte de §3, basta la continuidad del máximo en las normas uniformes de la caja. Más precisamente, si las entradas convergen tras los cambios crecientes $\lambda_T$ de (HM14), sus valores en $\lambda_T(\xi)$ convergen uniformemente en el compacto espacial y en $\xi$ a los de $G_\xi$. La familia límite es equicontinua en ese compacto pues sólo toma un número finito de valores. Lo mismo vale para los valores límites del campo sobre la caja por continuidad. La malla de orígenes puede sustituirse por el intervalo cerrado con error uniforme tendiente a cero, y el mismo razonamiento da un módulo común asintótico en $(x,t)$ para las salidas crudas, justificando la interpolación. Se retira el recorte por (HM5)–(HM6) y para el límite por la parábola y el crecimiento de las entradas extremas, que encierran las demás por BSS 5.1(iii), 5.3(iii). El argumento se puede realizar en una representación casi segura de las entradas y del campo, o aplicar primero la continuidad con recorte y quitar luego el recorte en probabilidad. Se obtiene la convergencia conjunta en las cajas y luego en la topología local por agotamiento.

En el paisaje invertido, $W^\leftarrow_{\xi+}(\cdot,-s;0,-s)$ tiene ley $G$ independiente del campo original posterior a $s$, por [BSS, teorema 5.3(i),(iii)](https://arxiv.org/html/2203.13242v8#S5). Por las partes (ii),(iv) de su teorema 5.1, la evolución en (HM21) es exactamente $Z^\xi$ en esa caja. La resta en la fecha cero conserva los incrementos espaciales y temporales, aunque $s$ se eligió en función de la caja.

**El futuro.** En los relojes invertidos al precio $-q$ la versión de $Z_T^\xi(x,-t)$ usa $-r_+(\xi)$ y la misma fila $i_t(x)$. Frente a $U_T^\xi(x,t)$ sólo hay que pasar de la cara posterior a la anterior y aplicar $\mathcal D$, incluido el cambio de ancla. En cualquier caja el coste físico máximo de estos cambios tiene cada norma finita $O(\log(2+T))$, uniformemente en $\xi$. En efecto intervienen $O(T+1)$ columnas, añadidos sus vecinos, y una duración $O(T+1)$. En la fecha inicial rige (72) para los gradientes de los dos precios extremos. El coste de pasar por una marca lo acotan uno más la suma de los dos gradientes incidentes en valor absoluto justo antes de ella. El número esperado de marcas en la caja con esa suma superior a $u$ es $\le C(T+1)^2 e^{-d u}$ por compensación y estacionariedad a fecha determinista. Un gradiente tras una modificación se acota por el anterior más el coste de la marca, y entre modificaciones se conserva. Basta considerar las marcas que cambian alguno de los dos extremos de una arista del conjunto, ampliando las columnas una vez más para el cálculo con valores previos. Por orden, los dos precios extremos acotan todos los gradientes intermedios en ambas caras. La transformación $\mathcal D$ también cuesta a lo sumo la suma local de sus módulos. Al dividir por $D$ se obtiene el error despreciable anunciado.

El resultado del pasado aplicado al campo invertido, junto con (HM18), da la convergencia del par campo original y $U_T$ al par $\mathcal L,U$ en (HM20). Aquí también se usan los errores frente al crudo.

**La ley conjunta.** Ambos cociclos límite son funciones medibles del mismo paisaje. Por BSS 5.1(vi) y 5.5(iii), para cada dirección racional se recupera el cociclo mediante diferencias de lecturas hacia $(n\xi,n)$ con $n$ entero que tiende a infinito, usando el paisaje correspondiente de (HM18). Esto basta en puntos racionales. La continuidad en las posiciones y fechas, y la continuidad por la derecha en el parámetro, determinan todo el proceso. Por tanto cualquier límite conjunto de los tres registros tiene la ley de (HM20). En este paso basta primero la topología producto de las dos copias de $D$. El ajuste en producto se sigue del ajuste marginal en los espacios polacos usuales de Skorokhod. También se puede deducir directamente la convergencia conjunta aproximando ambas funciones medibles del campo por constantes en una misma partición finita del espacio del campo con fronteras nulas. Para ello se aproximan en probabilidad sus valores en los espacios separables por valores finitos y luego las preimágenes por uniones finitas de bolas de fronteras nulas. Para esas aproximaciones, cada probabilidad de error en una coordenada con el campo se controla por la convergencia de ese par, usando un umbral de continuidad. El coste de reunir los errores es a lo sumo su suma.

A fecha cero las dos familias de incrementos espaciales son independientes, pues las diferencias límite en direcciones racionales son medibles respecto de las mitades de tiempos opuestos por la representación anterior. Por BSS 5.5(ii),(iii), en particular su (5.7), el conjunto de direcciones con algún salto del cociclo en todo el plano se detecta ya en esa fecha tomando la unión sobre $n=1,2,\ldots$ de los saltos en el par de sitios $0,n$. Es numerable y no contiene ningún punto determinista con probabilidad positiva. Por independencia los dos conjuntos son casi seguramente disjuntos. Se los puede enumerar de modo medible, por ejemplo por los saltos en intervalos compactos en cada uno de los pares, finitos por BSS 5.1(v).

En una realización con convergencia en producto, en cada caja fija hay casi seguramente sólo un número finito de saltos límite en $I$ de cada componente, con conjuntos disjuntos y sin los extremos de $I$. Para cada salto de la primera componente tomamos su imagen por el cambio creciente que da la convergencia de esa componente, y análogamente para la segunda. Para $T$ grande la unión ordenada conserva su orden. Interpolamos linealmente fijando los extremos de $I$. El nuevo cambio común tiende uniformemente a la identidad y conserva el control de ambos errores, pues comparado con el anterior de cada componente sólo puede mover el argumento dentro de un intervalo de constancia de esa componente límite, con la convención derecha. Con cajas crecientes suficientemente despacio se consigue un solo cambio $\lambda_T$ para todos los compactos. Esto demuestra la topología conjunta de (HM20).

Si se quieren las dos direcciones del tiempo para **el mismo** precio físico $q+2\xi D/L$, se usa $U$ en $\xi$ y $Z$ en $-\xi$. Para una versión derecha simultánea como función de $\xi$ se usa en este último su límite por la izquierda en $-\xi$, haciendo el mismo cambio en BD. Se trabaja en un intervalo ligeramente mayor para incluir los extremos. La prueba de un único cambio creciente se aplica de nuevo con los saltos reflejados, disjuntos por la misma independencia. En parámetros deterministas estas convenciones no alteran las leyes.

### 9. Realización común para usar los registros sin pérdidas de probabilidad

Al campo y los dos cociclos se agregan los errores crudos de interpolación en las cajas, los supremos de (875) con los enteros de §2 y los controles de crecimiento (HM4) en ambos extremos de $I$ en cualquier lista numerable determinista de fechas. En el último registro se incluye su análogo para $g^{r_+(\xi)}$, con altura centrada por $-q$ en lugar de $+q$, anclada en su propia fila de referencia y dividida por $D$. Se resta también $2\xi x$.

Para esta variante basta en cada corona la cota de (607) aplicada a la entrada invertida en un intervalo ampliado en una fila a cada lado. Tras centrar, el coste adicional del desplazamiento de una fila dentro de $\mathcal D$ es a lo sumo $(1+|r_+|)/D$. A tiempos deterministas no hay marcas en los bordes casi seguramente. La convergencia local de estos perfiles recortados se lee de (HM20) por diferencias en los precios extremos, sin saltos en ellos, y la cola por la suma de §2. En particular convergen los registros de las envolventes de crecimiento, lo que dará constantes de la realización para **toda la cola** de la sucesión. Los demás registros convergen por §2 y (HM20). La medibilidad de los supremos con las caras temporales se obtiene como en [119] §1. Para las alturas en compactos basta incluir las filas vecinas de cada celda de redondeo y ambas caras en las marcas. En cada caja hay finitas piezas en precio y tiempo por §1. Se pueden usar cajas abiertas con holgura. La convergencia del producto numerable se comprueba en listas finitas, pues su distancia acotada se trunca con error uniformemente pequeño en la cola.

Se puede realizar casi seguramente esta convergencia para la sucesión completa, preservando cada experimento original de BD. Una variante del sorteo de [119] §2 evita toda necesidad de completitud de la distancia concreta usada en §6. Se sortean primero los registros límite auténticos. Se usan las particiones anidadas allí descritas en el espacio separable de registros y las subdivisiones anidadas del intervalo unidad con longitudes dadas por sus probabilidades límite. Dentro del intervalo de la celda límite de nivel $m$ en que cayó el sorteo se toma una posición uniforme relativa, **la misma** variable uniforme independiente en todos los niveles. La posición absoluta es uniforme por mezcla para cada $m$ y converge por anidamiento de los extremos de esos intervalos. Su límite es por tanto uniforme y elige las celdas de la muestra original salvo extremos nulos.

Para la ley discreta de índice $l$ se emplea esa última uniforme con sus subdivisiones según la ley discreta, y se sortea todo el experimento de BD condicionado a la celda de nivel $l$ elegida, como en [119]. Para cada nivel fijo, eventualmente coinciden las celdas de ambos registros por convergencia de las masas y de las sumas finitas sobre hermanos precedentes. Los diámetros tienden a cero. En particular se puede trabajar con la convergencia cruda del campo en todo compacto de duración positiva y la de los cociclos en todo compacto tras el cambio común $\lambda_T$ de $I$.

De ser necesaria una elección medible de tales cambios, basta aproximar el ínfimo de la distancia con los puntos de salto en cada caja. A $T$ fijo y en una caja fija hay finitos para las interpolaciones discretas y para los límites. Se enumeran las correspondencias de orden entre ambas listas de saltos, admitiendo saltos sin corresponder, y las imágenes o preimágenes auxiliares en posiciones racionales de los intervalos libres. Con interpolación lineal el error en valores depende sólo del orden y de las coincidencias y el del parámetro se aproxima arbitrariamente. Los tiempos de salto de funciones escalonadas de un espacio métrico separable se leen de sus valores en un denso numerable y en los extremos. Para todas las cajas se toma la primera opción con error $\le 2^{-m}$ en la mayor de las cajas de índices $m\le l$ que admitan tal opción. Este índice tiende a infinito. Los límites izquierdos satisfacen también el control resultante por paso al límite lateral.

## IV. Geodésicas semiinfinitas

### 10. Calibración de caminos y orden

En tiempo físico fijemos un punto $(i_0,t_0)$. Un rayo hacia el pasado o el futuro es una trayectoria de BD en $(-\infty,t_0]$ o $[t_0,\infty)$ con esa punta, leída siempre con saltos y premios **en el sentido físico** de [001]. El tramo entre dos fechas $u<v$ va de $i$ a $j$. Para el pasado decimos que está calibrado por $h^p$ si su premio es $h^p_j(v)-h^p_i(u)$, y para el futuro por $g^p$ si su premio es $g^p_i(u)-g^p_j(v)$. Un rayo calibrado satisface esa igualdad en todo tramo finito. En ambos casos el premio es entonces $H_{u,v}(i,j)$ por (HM16). Llamaremos geodésica semiinfinita a una trayectoria que realiza $H$ en todo tramo, sin presuponer calibración.

A cada horizonte finito hay óptimos del problema con la punta remota libre y premio en esa punta $h^p$ o $g^p$, según corresponda. Hay finitas opciones en los conos. Por (HM16) el óptimo es calibrado en todo subtramo, pues las desigualdades del mismo sentido se suman a una igualdad. También se puede prolongar cada óptimo a cualquier horizonte mayor eligiendo desde su punta remota un óptimo para la prolongación.

Por [092] §3 el mínimo y el máximo puntuales de dos posiciones óptimas son realizables por caminos óptimos. En BD el intercambio de orden requiere compartir sitio en una de las dos caras de una marca, lo que permite intercambiar las continuaciones sin cambiar la suma de premios. Esto vale para las dos orientaciones con el mismo criterio de marcas. Por finitud hay por tanto caminos inferior y superior simultáneamente en todos los cortes. La restricción del inferior a un horizonte menor da el inferior allí, por la posibilidad de prolongar el segundo. Análogamente para el superior. Hay así rayos calibrados extremos, que encierran a todos los calibrados desde ese punto.

Para el pasado con $r_-(\xi)$ y para el futuro con $r_+(\xi)$, **cada** una de las dos selecciones extremas es no decreciente en $\xi$. En efecto el premio remoto a mayor $\xi$ menos el de menor $\xi$ es no decreciente en la fila, por orden de gradientes y por §7. Al tomar el mínimo para el parámetro menor y el máximo para el mayor no disminuye la suma total con los premios remotos. Como ambos valores ya eran óptimos, los dos caminos ordenados siguen siendo óptimos para los respectivos parámetros. La extremalidad da la monotonía. No se afirma que todas las elecciones arbitrarias en empates estén ordenadas entre sí. A horizonte físico finito las dos selecciones son funciones escalonadas derechas de $\xi$ en compactos, pues bastan finitas diferencias de premios remotos que tienen esa propiedad. En las versiones izquierdas se toma la selección del límite izquierdo. Esta última coincide con el límite izquierdo de las selecciones por la constancia lateral.

### 11. Dirección física de todos los rayos calibrados

Para precio determinista $p$ y edad física $\tau\ge1$ escribamos $B_\tau=\sigma_\tau(p)$, $R_\tau=B_\tau^2$, $c(p)=v'(p)$. Sean $\epsilon=-1$ para el pasado y $\epsilon=+1$ para el futuro. Para un lanzamiento determinista $(i_0,t_0)$, si $X(u)$ es la fila a fecha física $u$, se tiene en toda norma finita $k\ge1$
$$
 \left\|\sup_{X\ {\rm calibrado}}\ \sup_{0\le w\le\tau}
  |X(t_0+\epsilon w)-i_0-\epsilon c(p)w|\right\|_k
                                 \le C_k R_\tau .                    \tag{HM22}
$$
Las constantes son uniformes en el compacto de precios, en el punto y en la edad. Se incluyen ambas caras de los saltos interiores.

En efecto sea $d$ el diámetro transversal en unidades $R_\tau$ y eje de velocidad $c(p)$ por el lanzamiento. Por (655) el premio corregido $[Q+p(j-i)-\tau v(p)]/B_\tau$ de cualquier oferta con esa punta se acota por $V-k_0d$ con $k_0>0$ fijo y $V\ge1$ de todas las normas uniformes. Hay una oferta con premio corregido $\ge -V+k_0d$ para su propio diámetro. En particular el diámetro de esta última es $\le V/k_0$.

En el sitio remoto se añade el premio corregido, anclado en $i_*=\lfloor i_0+\epsilon c(p)\tau\rfloor$. Para el pasado es
$$
       [h^p_i(t_0-\tau)-h^p_{i_*}(t_0-\tau)+p(i-i_*)]/B_\tau
$$
y para el futuro
$$
       [g^p_j(t_0+\tau)-g^p_{i_*}(t_0+\tau)-p(j-i_*)]/B_\tau .
$$
En las dos sumas la dependencia lineal en el sitio libre se cancela. El módulo de este premio remoto es $\le V'(1+d)^{3/4}$ con $V'$ de todas las normas por la prueba de (HM4), incluyendo la ampliación de una fila para $g$. La oferta garantizada por (655) da entonces piso $-V-V'(1+V/k_0)^{3/4}$. Comparando con el techo para cada ganador resulta $d\le C(1+V+V')^4$ por absorción. No hace falta independencia. Esto prueba (HM22) incluso para todos los óptimos libres a esa edad.

Por (654), $R_\tau\le C\tau^{2\Theta}$ con $2\Theta<1$. Aplicando (HM22) a edades $2^l$ y sumando las probabilidades de exceder cualquier múltiplo positivo de $2^l$ se obtiene casi seguramente
$$
    \lim_{w\to\infty}\frac{X(t_0+\epsilon w)-i_0}{w}
                         =\epsilon c(p)                              \tag{HM23}
$$
para todos los calibrados a precio prefijado. Se usa el supremo hasta $2^l$ para $2^{l-1}\le w\le2^l$. Vale a la vez en precios racionales, lanzamientos a fechas enteras y todas las columnas. Por el orden de las dos selecciones de §10 y continuidad de $c$, encerrando entre precios racionales, vale para **todos** los precios interiores, en ambas versiones laterales. Como cualquier rayo desde una fecha arbitraria tiene un subrayo desde una fecha entera, rige también para todos los lanzamientos. Se puede agotar el intervalo interior por compactos con margen.

### 12. Diferencias desde una punta remota en BD

La calibración no deja fuera geodésicas en direcciones físicas prefijadas. Más precisamente, para todo $p$ interior determinista, casi seguramente hay estabilización **exacta** de las diferencias de premio a partir de una punta remota en dirección $c(p)$, uniformemente sobre cada ventana física acotada de puntos $P=(i,t),P'=(j,t')$. Si $z_u$ es entero con $z_u/u\to-c(p)$ y $\tilde z_u/u\to c(p)$, entonces para todo $u$ suficientemente grande
$$
 \begin{split}
 H_{-u,t}(z_u,i)-H_{-u,t'}(z_u,j)
                        &=h^p_i(t)-h^p_j(t'),\\
 H_{t,u}(i,\tilde z_u)-H_{t',u}(j,\tilde z_u)
                        &=g^p_i(t)-g^p_j(t').
 \end{split}                                                        \tag{HM24}
$$
Se permiten puntas remotas elegidas con conocimiento de todo el ambiente.

**Prueba a una misma fecha entera $t$.** Para $i<j$ en un bloque finito elegimos racionales $p_1<p<p_2$ tan próximos que en todas las aristas del bloque coincidan los gradientes de $h$ para los tres precios y también los de $g$ para los tres precios. Esto es posible por §1, la integralidad y la finitud de la ampliación local de $\mathcal D$. Se trabaja en el evento de (HM23), así que estos racionales pueden depender de la muestra.

Para la primera diferencia, a tiempo $-u$ las puntas de rayos al pasado de precio $p_2$ desde cada destino del bloque están estrictamente a izquierda de $z_u$ y las de precio $p_1$ estrictamente a derecha para $u$ grande, por $c(p_1)<c(p)<c(p_2)$. Hay acceso de $z_u$ a ambos destinos por ser intervalos los conjuntos de antepasados de cada destino. Esto último también se ve esperando en $z_u$ hasta el primer paso por ese sitio de una de las rutas que van de ambos lados al mismo destino. Ponemos $H=H_{-u,t}$. Si $a<z_u$ es la punta a precio $p_2$ desde $j$, se obtiene
$$
 \begin{split}
 H(z_u,j)-H(z_u,i)
    &\ge H(a,j)-H(a,i) \\
    &\ge h^{p_2}_j(t)-h^{p_2}_i(t).
 \end{split}
$$
La primera desigualdad resulta de intercambiar continuaciones en un cruce de las rutas desde $a$ hacia $j$ y desde $z_u$ hacia $i$, lo que también da el acceso a $H(a,i)$. La segunda usa calibración a $j$ y oferta a $i$. La punta de precio $p_1$ desde $i$ da del mismo modo el techo $h^{p_1}_j(t)-h^{p_1}_i(t)$. Las dos cotas coinciden con la diferencia deseada.

Para la segunda diferencia usamos $H=H_{t,u}$. Se tiene acceso a $\tilde z_u$ desde ambos puntos porque los destinos posibles desde cada punto forman un intervalo, por saltos de una fila y espera. La punta $a<\tilde z_u$ del rayo a precio $p_1$ desde $j$ da
$$
 H(j,\tilde z_u)-H(i,\tilde z_u)
       \ge H(j,a)-H(i,a)
       \ge g^{p_1}_j(t)-g^{p_1}_i(t),
$$
y la de $p_2$ desde $i$ da el techo $g^{p_2}_j(t)-g^{p_2}_i(t)$. De nuevo hay igualdad. En ambos sentidos sólo se han usado desigualdades estrictas de posición entre las puntas remotas. El resultado rige en realidad en un cono abierto de direcciones alrededor de la indicada, con apertura aleatoria que puede depender del bloque y la fecha.

**Extensión.** Para una ventana acotada elegimos una fecha entera anterior a ella y otra posterior. Los posibles orígenes en la primera fecha de todos los puntos de la ventana están en un bloque finito casi seguramente por conos, prolongando por espera hacia el borde final. Lo mismo para los destinos en la fecha posterior. Las igualdades a cada fecha entera valen a la vez en todos los bloques finitos y por tanto en los dos elegidos. El perfil de premios desde la punta remota en la primera fecha coincide en el bloque con $h^p$ más una sola constante. Componiendo hasta cada punto de la ventana y aplicando (HM16) se obtiene la primera igualdad de (HM24). Se procede desde la fecha posterior y $g^p$ para la segunda. Esto prueba (HM24) sin suponer una única ruta minimizante del equilibrio.

En particular toda geodésica semiinfinita con la dirección de (HM23) en ese precio determinista está calibrada. Basta tomar su propio sitio lejano como punta remota y restar los premios a dos puntos del rayo, que son máximos por definición. El mismo argumento vale simultáneamente fuera del conjunto aleatorio numerable de precios con algún salto de los gradientes a fechas enteras, usando el orden y las versiones laterales a partir del denso numerable. Para la orientación considerada sólo hace falta excluir los saltos de su propio perfil.

**Encierro incluso en precios excepcionales.** En el parámetro creciente $\xi$ y con (HM1), un rayo arbitrario de la dirección física $\epsilon c(r_\epsilon(\xi))$ desde la misma punta queda entre el inferior calibrado en la versión izquierda de $\xi$ y el superior calibrado en la versión derecha. Para el piso se compara primero con el inferior de un parámetro menor. Por (HM23) y la estricta monotonía, su punta lejana está estrictamente a izquierda de la del rayo dado a toda edad suficientemente grande. El mínimo y máximo de las dos trayectorias truncadas son óptimos entre sus puntas respectivas, que ya venían ordenadas, pues conservan la suma de los premios. El mínimo sigue siendo por ello calibrado para el parámetro menor y debe coincidir con el inferior correspondiente. Se obtiene la desigualdad en todo horizonte fijo y después se pasa al límite izquierdo en el parámetro. Se razona simétricamente para el techo. Esta prueba no presupone que en un precio excepcional cada geodésica discreta esté calibrada por una de las dos versiones.

### 13. Rayos límite desde un punto determinista

Fijemos ahora un lanzamiento determinista $(x,s)$ en coordenadas límite. Para cada orientación $\epsilon\in\{-1,+1\}$ usemos
$$
 (\mathcal L^\epsilon,W^\epsilon,s_\epsilon)
     =\begin{cases}
         (\mathcal L^\leftarrow,W^\leftarrow,-s)&\epsilon=-1,\\
         (\mathcal L,W,s)&\epsilon=+1.
       \end{cases}
$$
La edad $w$ siempre crece desde cero. En el paisaje indicado consideramos la geodésica de Busemann desde $(x,s_\epsilon)$ para $\xi$ y signo lateral $\diamond\in\{-,+\}$. Para cada entero $m\ge1$ su punta de edad $m$ maximiza
$$
    \mathcal L^\epsilon(x,s_\epsilon;y,s_\epsilon+m)
          +W^\epsilon_{\xi\diamond}(y,s_\epsilon+m;0,s_\epsilon+m)
                      \qquad (y\in\mathbb R).                         \tag{HM25}
$$
Por [BSS, definición 5.7 y teorema 5.9(ii),(iii)](https://arxiv.org/html/2203.13242v8#S5.SS2), existen tales rayos para todos los precios y signos y su dirección en edad creciente es $\xi$. En particular estas convenciones dan la misma deriva angular para el pasado y el futuro, como predice (HM2).

Desde el lanzamiento determinista, casi seguramente y a la vez para **todo** $\xi\in I$, cada signo por separado tiene un único camino óptimo a edad $m$ en (HM25). Para una dirección racional, el perfil de la derecha en la fecha remota es independiente de la losa por BSS 5.3(i). Aplicamos (680) a $\{x\}\times[-N,N]$ y ese perfil como premio independiente, para todos los $N$ enteros. Se usa (680) en las unidades del paisaje como en [119] §3. Resulta unicidad tanto de la punta como del camino. Podemos incluir ambos paisajes, todos los $m$ y un denso numerable ampliado con los extremos de $I$.

Por BSS 5.1(iii), 5.3(iii) y el crecimiento de los brownianos extremos, todos los premios remotos del intervalo ampliado se acotan en módulo por $C(1+|y|)$ con $C$ finito de la realización. Por la parábola y (834) las puntas ganadoras se confinan en un intervalo compacto común para cada $m$. Sobre ese intervalo, BSS 5.1(v) hace que el perfil de cualquier $\xi$ con su signo coincida con el de algún racional del lado correspondiente. Esto vale para **todos** los parámetros en la misma muestra y transfiere la unicidad del problema completo a cada uno, sin aplicar (680) a un premio elegido con la losa.

Denotamos el rayo por $\pi^\epsilon_{\xi\diamond}(w)$. En cada $[0,m]$ la función del parámetro es localmente constante por cada lado y tiene sólo finitos saltos en $I$. La selección de signo $+$ es continua por la derecha y la de signo $-$ es su límite por la izquierda en el interior. Si no hay salto del cociclo en esa dirección hay un único rayo incluso entre los no definidos mediante Busemann. En efecto BSS 5.1(vi) aplicado a los puntos sucesivos de cualquier rayo de esa dirección y a su propia punta lejana lo calibra como en (HM24). Para estas afirmaciones el lanzamiento puede recorrer una lista numerable determinista.

### 14. Convergencia de las trayectorias simultáneas

En la realización de §9 incluimos las fechas $s+\epsilon m$ de las puntas remotas de todos los lanzamientos indicados. Desde $i_s(x)$ en $Ts$ sea $X$ un rayo físico. En cada edad $w\ge0$ se observa
$$
     P_T^\epsilon[X](w)=
      \frac{X(T(s+\epsilon w))-cT(s+\epsilon w)}{L}.
                                                                    \tag{HM26}
$$
Las posiciones de las dos caras del salto difieren sólo en $1/L$. En el caso del pasado el crudo leído en edad creciente puede ser continuo por la izquierda.

Sea $\mathcal R_T^{\epsilon,\diamond}(\zeta)$ la familia de todos los rayos calibrados desde esa punta a precio $r_\epsilon(\zeta)$ empleando el signo $\diamond$ en el **parámetro**. Para el mismo cambio $\lambda_T$ de (HM20), casi seguramente en la realización conjunta,
$$
 \max_{\epsilon,\diamond}\ \sup_{\xi\in I}\
 \sup_{X\in\mathcal R_T^{\epsilon,\diamond}(\lambda_T(\xi))}
        \ \sup_{0\le w\le m}
     |P_T^\epsilon[X](w)-\pi^\epsilon_{\xi\diamond}(w)|
                       \longrightarrow0
      \qquad (m=1,2,\ldots).                                        \tag{HM27}
$$
Se usan los valores laterales en los extremos también, pues no son saltos de ninguno de los procesos en la sucesión numerable casi seguramente. El supremo sobre $X$ se reduce a los dos extremos de §10.

**Prueba.** La posición remota normalizada $y$ de cualquier rayo en (HM27) gana el máximo en que a la lectura de campo entre el lanzamiento y la fecha remota se suma el perfil de esa fecha, en su propia referencia. Para el pasado la lectura es $A_T(y,s-m;x,s)$ y se añade la diferencia de $Z_T$ entre $y$ y $0$ a $s-m$. Para el futuro es $A_T(x,s;y,s+m)$ y se añade la diferencia de $U_T$ entre $y$ y $0$ a $s+m$. Esto se deduce de (HM16) y (HM19) en las filas de la malla $z_{s+\epsilon m}$. En cada caso el cambio de referencia es independiente de la punta libre y los términos en $q$ se cancelan al sumar.

Por los registros en §9 de (HM4)–(HM6), el módulo del perfil remoto se acota por $C_I |y|+C(1+|y|)^{3/4}$ y el campo por arriba por $C-J|y|$ para $J>C_I+1$. La oferta en la fila de referencia da un piso uniforme para $T$ grande.

Por tanto todas las puntas ganadoras están en una misma caja de la realización. En cada rayo la ruta hasta allí es una geodésica entre sus dos puntos, así que [119] §3 da precompacidad uniforme y cada límite es una geodésica. Para el pasado se invierte el tiempo de la ruta límite usando (HM18). Los cobros en cortes interiores siguen siendo los físicos hasta dar ese paso límite.

Si (HM27) fallase, tomaríamos una subsucesión, una orientación y signo fijos y $\xi_T$ tendiendo a un valor $\xi_*$ por un solo lado o igual a él, con una ruta que conserva error separado de cero. Podemos suponer que su tramo de edad $m$ y su punta convergen. Por (HM20), las diferencias de premios remotos en el parámetro $\lambda_T(\xi_T)$ convergen en cada caja al perfil de (HM25) en $\xi_*$ con el signo del lado elegido, o el del enunciado en caso de igualdad. En efecto la convergencia tras el cambio es uniforme y rige para los dos límites laterales. Los campos crudos convergen en las cajas de duración positiva. Comparando con cada competidor fijo redondeado se obtiene que la punta límite gana (HM25). Por §13 la trayectoria límite es entonces el rayo único de ese signo hasta edad $m$, y en esa misma ventana $\pi^\epsilon_{\xi_T\diamond}$ coincide eventualmente con él por constancia lateral. Esto contradice la separación.

La interpolación de cada rayo en una malla determinista de edades de paso $1/T$ cuesta $o(1)$ uniformemente en (HM27) por la misma precompacidad, o por la finitud de las trayectorias límite distintas en cada ventana. Para las dos selecciones extremas derechas esto demuestra convergencia en $D(I;C_{\rm loc}([0,\infty)))$ conjunta con (HM20), con un solo cambio $\lambda_T$ para ambas orientaciones, los dos extremos y todos los lanzamientos de la lista prefijada. La forma (HM27) incluye incluso selecciones sin regularidad angular.

Hay también convergencia en cada norma finita del error en (HM27) a lanzamiento y duración prefijados. Por orden, todos los rayos se encierran entre los extremos en los dos bordes de $I$. En estos precios deterministas (HM22) con $\tau=mT$ da todas las normas uniformes para las posiciones de (HM26), pues $R_{mT}(r_\epsilon)/L$ y $T|c(r_\epsilon)-c|/L$ están acotados por (654), (818) y (HM2). Las mismas cotas pasan a los rayos límite por Fatou en (HM27). Se aplica integrabilidad uniforme en un orden superior.

La conclusión casi segura sigue valiendo si los puntos de lanzamiento discretos en coordenadas normalizadas tienden a alguno de los puntos prefijados, incluso eligiéndolos con el ambiente. Para verlo, al estudiar $[0,m]$ se usa la fecha remota fija $s+\epsilon(m+1)$ y la punta de lanzamiento variable. El recorte anterior se conserva, pues la punta acotada sigue en un compacto y las duraciones están separadas de cero. El resultado móvil de [119] §3 y la prueba de identificación para $m+1$ dan la misma conclusión sobre $[0,m]$ al deshacer el cambio afín de edades que tiende uniformemente a la identidad. Se puede imponer una cara de corte si se respeta la convención de (HM16), en particular la fila posterior en una marca elegida. La cota de normas anterior se extiende directamente a lanzamientos móviles deterministas con coordenadas normalizadas acotadas.

### 15. Sin prescribir la calibración

Fijemos $\epsilon$ y $\xi$ determinista en el interior de $I$. Para **cualquier** sucesión $\zeta_T\to\xi$ dentro de $I$ y cualquier geodésica semiinfinita discreta de dirección física $\epsilon c(r_\epsilon(\zeta_T))$, desde la punta de §14, en la misma realización
$$
             P_T^\epsilon[X_T]\longrightarrow
                   \pi^\epsilon_{\xi+}=\pi^\epsilon_{\xi-}
            \quad\text{uniformemente en edades compactas}.          \tag{HM28}
$$

En efecto, el encierro de §12 y (HM27) se aplican en $\lambda_T^{-1}(\zeta_T)\to\xi$. Los dos signos límite coinciden en $\xi$ casi seguramente y hay constancia local en cada ventana de edades por §13. El argumento es simultáneo incluso para $\xi$ aleatorio fuera del conjunto de saltos del correspondiente cociclo. En particular para parámetros deterministas convergentes entran todos los empates posibles entre geodésicas, sin elección previa de una línea de antepasados.

En dirección límite excepcional, el mismo encierro da compacidad y una conclusión bilateral. Si $\zeta_T\to\xi$, todo límite de geodésicas de esa dirección está entre $\pi^\epsilon_{\xi-}$ y $\pi^\epsilon_{\xi+}$. En efecto, se extrae por un solo lado de $\xi$ para los parámetros corregidos, o en igualdad, y se usa (HM27) en las dos cotas. Las puntas a toda edad entera están así acotadas y [119] §3 da compacidad por diagonal y geodesicidad de cada límite. Como ambos extremos tienen dirección $\xi$ también la tiene el camino intermedio. Cada extremo es alcanzable usando la dirección discreta $\lambda_T(\xi)$ y la versión lateral apropiada por (HM23) y (HM27).

### 16. Adenda opcional sobre todas las direcciones de una caja

Este párrafo utiliza un insumo externo adicional que no se necesita en (HM8), (HM14), (HM20), (HM24), (HM27) ni (HM28). Según [O. Busani, *Non-existence of three non-coalescing infinite geodesics with the same direction in the directed landscape*, teorema 1.7, versión publicada](https://link.springer.com/article/10.1007/s00440-025-01451-z), en un paisaje dirigido casi seguramente todas las geodésicas infinitas son de Busemann. Se usa el enunciado de 1.7, no el 1.8(iii), que en la versión consultada escribe $\xi\in\Xi$ en la frase sobre unicidad donde correspondería $\xi\notin\Xi$. Otra forma de deducir lo necesario a partir de su 1.5 es tomar una dirección excepcional y los dos rayos distintos de BSS 2.5(iii). Un tercero debe coalescer con alguno de ellos. En toda fecha suficientemente lejana acaba en la misma punta que ese rayo, por lo que también gana (HM25) y por §13 coincide con él desde la salida determinista.

Fijados el lanzamiento y el sentido del tiempo, consideremos el conjunto de pares $(\zeta,P_T^\epsilon[X])$ sobre $\zeta\in I$ y **todas** las geodésicas con la dirección física correspondiente, interpoladas en edad. En la topología producto de parámetro y convergencia uniforme en edades compactas, su clausura converge casi seguramente en distancia de Hausdorff a
$$
       \{(\xi,\pi^\epsilon_{\xi\diamond}):
                  \xi\in I,\;\diamond\in\{-,+\}\}.                   \tag{HM29}
$$
En efecto a $T$ fijo se tiene compacidad de la clausura por los conos y las finitas opciones en cada horizonte. El conjunto límite es compacto por la constancia lateral en ventanas. La inclusión de todo límite subsecuencial en él se sigue de §15 y el insumo externo, aplicando la prueba a una aproximación de cada elemento de la clausura.

La inclusión inversa uniforme está dada por (HM27), pues cada rayo calibrado tiene la dirección requerida. La afirmación es determinista en el suceso común de las pruebas anteriores. Puede trabajarse con leyes completas si se desea medir la clausura discreta como conjunto aleatorio. En un abierto la existencia de un par se expresa como proyección de una condición boreliana sobre el parámetro y las elecciones de listas en los conos de edades enteras, con consistencia de restricciones y optimalidad en todos esos horizontes. La dirección se comprueba en edades enteras, pues las oscilaciones en cada intervalo unitario desde los $O(k)$ sitios relevantes a edad $k$ son $o(k)$ simultáneamente por el cono factorial y suma de probabilidades. Las proyecciones analíticas son universalmente medibles.

## V. Adenda independiente sobre el intervalo de direcciones físicas

Para formular el resultado de rayos basta la región de [109] §2. Hay, sin embargo, una forma de probar que **esa región de direcciones es todo $(-1,1)$**. Se puede excluir cualquier faceta terminal de pendiente finita combinando [079] con [009]. El punto adicional es obtener la martingala de lista a la pendiente de la faceta, posiblemente $\pm r_*$, sin utilizar cotas altas sobre el equilibrio a esa pendiente ni recobrarlas por continuidad desde el interior.

Para esta parte se usa sólo [001] v2 §1, [002] *afin* v2 §§1–4, [003b] para los apoyos interiores, [006] *constante* v2 §§2–3, [007] v2 §1, [009] *frente* v2 §§4–5, [010] *semilla* v2 introducción, [016] *antepasados* v1 §2 y [079] *faceta* v1 §§1–6. Para la segunda parte de (HM38) se añade [109] §2 o la variante de §21. Las conclusiones sobre caminos emplean a continuación el resto del informe. Las expresiones de [079] se modifican en los puntos detallados abajo.

### 17. La martingala cuando se inclina una faceta

Supongamos que para algún $p$ finito el contacto $\{c:g(c)+pc=v(p)\}$ es un intervalo $[d-a,d+a]$ de largo $2a>0$. No se requiere simetría respecto de cero. Fijemos $0<b<a$, $j=v(p)$ y escribamos
$$
 \begin{split}
 Z(\pi)&=Q(\pi)+p\,\Delta X(\pi)-j|\pi|_{\rm tiempo},\\
 D(s,n)&=(js-pn-H^+_{0,s}(0,n))^+,\qquad
 F(t)=1+\sup_{\substack{0<s\le t\\ |n-ds|\le bs+2}}
                                   \mathbb E D(s,n).
 \end{split}                                                       \tag{HM30}
$$
Aquí $Q$ es el premio físico y $\Delta X$ el desplazamiento con signo. Se tiene $D(s,n)\le C(1+s)$ en la ventana. Basta la primera media, lo que simplifica la reserva de [079] §5.

Como $|d|<1$, [007] §1 da el equilibrio minimizante para $d$, de pendiente media $p$ por [003b] y flujo $j$. Es integrable aunque no se conozca ningún momento de orden mayor. Para una lista determinista $A$ de soporte finito no vacío, con $-\infty$ fuera, tomamos
$$
       V(A)=\mathbb E_h\max_i\{A_i+h_i\},
$$
con $h$ muestra independiente de ese equilibrio, anclada en cero. Si $A_s$ es la lista propagada retrospectivamente por los adjuntos de BD durante $s$, entonces $M_s=V(A_s)-V(A)-js$ es martingala con saltos en $[0,j]$. En efecto el máximo después de una evolución directa fresca tiene esperanza $V(A)+js$ por estacionariedad y flujo, y se integra en $h$ para obtener la ley de incremento medio de $V$ desde cualquier lista. El carácter de martingala se deduce de la independencia de los relojes siguientes.

Los saltos se controlan como en [016] §2, pues $\sum_i(V(U_i^*A)-V(A))=j$ con términos no negativos. Para justificarlo en primera media, en el perfil directo con marcas frescas el máximo sólo se modifica en el soporte finito de $A$. Su aumento en una marca en $i$ se acota por el incremento $a_i$ del propio perfil, de media $j$ a cada fecha determinista. Por compensación se integra la tasa desde cero. La ley de los gradientes es estacionaria por lo que la tasa media es constante, y la esperanza del aumento total a edad $s$ es $js$. Esto da la identidad. En particular la intensidad cuadrática predecible de la martingala está acotada por $j^2$, con localización y retiro por isometría como en [079].

**Trasladar la lista sin perder el control del fallo de acceso.** Sea $n=\lfloor ds\rceil$, entero más próximo, y definamos a entrada fija
$$
        B_n(h)=\max_i(A_i+h_{i-n}),\qquad B_0(h)=\max_i(A_i+h_i).
$$
Por traslación espacial de los gradientes,
$$
                  \mathbb E_h B_n(h)=V(A)+pn.                       \tag{HM31}
$$
No se puede sustituir el desplazamiento a un ganador arbitrario por su media. Elegimos en cambio $i=i(h)$ que gana en $B_n(h)$ antes de sortear la losa y ponemos $Y=\max_i(A_i+h_i(s))$ en el perfil directo. Siempre $Y\ge B_0(h)$ por espera. En el acceso desde $i(h)-n$ hasta $i(h)$ se tiene además $Y\ge B_n(h)$. Dado $h$, ese acceso tiene la misma probabilidad $\alpha_s$ en todos los sitios. Como $\mathbb E(Y-B_0(h))=js$ resulta
$$
              \alpha_s\,\mathbb E_h(B_n(h)-B_0(h))^+\le js.           \tag{HM32}
$$
Esta comparación controla justamente la parte positiva que puede ser costosa al fallar una conexión dependiente del ganador.

Dado el ambiente fresco, $M_s=\mathbb E_h[Y-B_n(h)]-(js-pn)$ en la representación de la lista retrospectiva. Aplicamos Jensen a la parte negativa. En acceso se paga sólo $D(s,n)$ trasladado al sitio elegido. En fallo se paga $(js-pn)^++(B_n(h)-B_0(h))^+$. Por independencia de la elección inicial y los relojes para la conexión se obtiene
$$
    \mathbb E M_s^-\le
      \mathbb E D(s,n)+(1-\alpha_s)\left[(js-pn)^++js/\alpha_s\right].
                                                                    \tag{HM33}
$$
Para $s$ grande el segundo término es $O((1+s)e^{-c s})$ por el alcance Poisson y $|d|<1$. A duraciones acotadas basta $M_s\ge-js$. Así $\mathbb E|M_s|\le C F(t)$ para $0\le s\le t$, con $C$ independiente de toda la lista.

La prueba de (495) vale ahora literalmente para la recta de precio $p$ ajustando constantes. Después de cada parada en la exploración, la lista ya está fijada y los relojes restantes son frescos. Por (HM33) y la desigualdad maximal para el módulo del incremento, la probabilidad condicional de un nuevo desplazamiento de tamaño $2C F(t)$ es a lo sumo $1/2$. El exceso en el cruce del umbral es $\le j$. Iterando se tienen colas exponenciales uniformes para $\sup_{s\le t}|M_s|/F(t)$. Para una lista con un solo destino fijo, Jensen da $W_s(p;y)-js\le M_s$ con la notación de [002], pues el perfil en esperanza es la recta. Taylor, centrado y la cola dan
$$
       \mathbb E\exp\{\lambda (W_s(p;y)-js)/F(t)\}
                  \le 1+C'\lambda^2,\qquad
        0\le\lambda\le\lambda_0,\quad 0<s\le t .                    \tag{HM34}
$$

### 18. Adaptar las franjas y los conectores a $d\ne0$

Probaremos, con las mismas hipótesis de §17,
$$
              F(t)\le C_\gamma(1+t)^\gamma
                           \qquad\text{para todo }\gamma>0 .         \tag{HM35}
$$
Se detallan los cambios a [079] §§3–6 para evitar cualquier uso implícito de la simetría en el precio inclinado.

**Seguimiento.** Para $\sigma=\pm1$ sea $e_\sigma=d+\sigma a$. Con $h>0$ pequeño se tiene
$$
    \alpha_\sigma(h)=
         [v(p+\sigma h)-v(p)]/h-\sigma e_\sigma\downarrow0
                      \qquad (h\downarrow0).
$$
En efecto los extremos del intervalo de contacto son las derivadas laterales de $v$ en $p$. Para $\mu>0$ suficientemente pequeño se elige $h$ con $\alpha_\sigma(h)\le\mu/20$. A $L$ fijo grande y $N\to\infty$ hay una ruta desde cero hasta el entero más próximo a $c_\sigma NL$ con $\sum_k Z_k\ge-o(NL)$, con probabilidad tendiente a uno. Se toma $c_\sigma=e_\sigma$ si el extremo es interior y $c_\sigma=e_\sigma-\sigma\mu/10$ si es de módulo uno, por (10) y el contacto. Aquí $Z_k$ es el premio corregido de (HM30) en la losa $k$ de duración $L$.

En cada losa usemos $G_x$ de [079] §3 sustituyendo los precios $0,h$ por $p,p+\sigma h$ y sus respectivos centros. Vale (497) para todo umbral lineal fijo pues sólo cambian constantes fijas en (9) y la dominación por la longitud de lista desde $x$. Para cada código determinista de posiciones $x_k$ de entrada a las losas, los $G_{x_k}$ son independientes. La cuenta $[C(1+L)]^N$ para variación total $\le C'NL$ y el cono factorial dan como allí $\sum_k G_{x_k}\le (h\mu/20)NL$ a la vez para las trayectorias consideradas.

Para $y(u)=\sigma(X(kL+u)-x_k-e_\sigma u)$ se compara el precio $p+\sigma h$ en el prefijo y $p$ en el sufijo y luego al revés. Se obtiene
$$
   \max\{y(u),y(L)-y(u)\}
             \le (2G_{x_k}-Z_k)/h+\alpha_\sigma(h)L=:A_k .
$$
Como $A_k\ge\max(0,y(L))$, $\sup|y|\le2A_k-y(L)$. Al sumar resulta el análogo de (496) con velocidad $e_\sigma$ y error $\le\mu NL$. Para esta afirmación no se requiere ninguna tasa para $\alpha_\sigma$.

**Franjas.** Sean $\delta<(1-b/a)/10$ positiva, $m\ge2$ entero,
$$
        l=\delta t,\qquad w=b l/(100m),\qquad
                   \eta=(1-b/a)/8 .
$$
En duración $\eta t\le L\le t-l$ midamos el máximo $Z_*$ del premio corregido en una franja de radio $4w$ con eje $z+e_\sigma u$ y ambas puntas libres. En vacío vale $-\infty$. Para $Y=\exp(\lambda Z_*/F(t))$ y $0<\lambda\le\lambda_0$ fijo,
$$
       \mathbb E Y\ge1-o(1),\qquad
       \mathbb P\{Z_*<-\tau F(t)\}
         \le C\tau^{-1}\{\lambda+F(l)/F(t)\}+o(1)=:p_t
                            \quad(0<\tau\le1).                      \tag{HM36}
$$
El error es uniforme en el centro, el signo y el rango de $L$, con $\tau,\lambda,m,\delta$ fijos. La constante $C$ es independiente de estos últimos cuatro parámetros. Se trunca $p_t$ en uno.

En efecto el máximo con sólo el extremo final restringido a la ventana de la franja tiene momento exponencial al mismo parámetro $\le C$. Tras elegirlo se conecta a la fila más próxima a $z+e_\sigma L+d l$ en una losa fresca de duración $l$. El desplazamiento $n'$ cumple $|n'-d l|\le b l+2$, con acceso salvo error exponencial y déficit medio con piso a lo sumo $F(l)$. Así, condicionalmente a la elección, la exponencial del premio corregido del conector tiene media al menos $1-\lambda F(l)/F(t)-C e^{-c l}$, usando cero en fallo de acceso. Basta reducir $\lambda_0\le1/4$ y aplicar (HM34) a duración $L+l$, pues el premio corregido es aditivo.

Se codifica la ruta seguida más arriba como en [006] §3 y [079] §4, con centros en múltiplos de $w$ en el marco de velocidad $e_\sigma$. El coste logarítmico por losa es $\le C\rho\log(1/\rho)+o_N(1)$ con $\rho=\mu L/w\le1/10$. En efecto sólo se cambia centro al exceder distancia $w$ y se redondea al más próximo, gastando al menos $w/2$ de variación entre cambios. La suma de módulos de cambios en unidades de $w$ es $\le3\rho N$ y se permiten $\le\rho N$ losas excepcionales con sólo la condición de extremo. Para un código fijo, los máximos de las losas son independientes. Las losas ordinarias caben en franjas de radio $2w$ que se incluyen, por traslación entera, en la de prueba. La exponencial de una losa ordinaria tiene media $\le\mathbb E Y$ y la excepcional $\le C$. Si $\mathbb E Y<1$, Markov y la ruta de premio corregido $\ge-o(NL)$ dan
$$
       1-o_N(1)\le
       \exp\{C'\rho\log(1/\rho)N+o_N(N)\}
                     (\mathbb E Y)^{(1-\rho)N}.
$$

Se envía $N$ a infinito con $t,L,\mu$ fijos y después se usa que para cada $\mu$ pequeño la cota rige a partir de un $t$ suficientemente grande y $\rho\le C_{m,\delta,b}\mu$. Esto prueba la primera parte de (HM36).

Con las $m$ copias trasladadas por $k\lceil10w\rceil$, $0\le k<m$, los máximos son independientes y de igual ley. La salida de cualquiera todavía admite el conector anterior en la ventana $|n'-d l|\le b l+2$. Eligiendo la mejor de dos se obtiene
$$
     \mathbb E\max(Y_1,Y_2)
           \le (1+C\lambda^2)/(1-\lambda F(l)/F(t)-C e^{-c l}).
$$
Por independencia, $\mathbb E|Y-\mathbb E Y|\le\mathbb E|Y_1-Y_2|=2(\mathbb E\max(Y_1,Y_2)-\mathbb E Y)$. Junto con el piso ya probado y el mismo techo para $\mathbb E Y$ se deduce $\mathbb E|Y-1|\le C[\lambda^2+\lambda F(l)/F(t)]+o(1)$. Si $Z_*<-\tau F(t)$, entonces $|Y-1|\ge\lambda\tau/2$. Esto prueba (HM36).

**Conectores y reserva.** Para $|n-dt|\le bt+2$ alternamos tres conectores de duración $l$ con franjas de duraciones
$$
              L_\pm=(t-3l\pm(n-dt)/a)/2 .
$$
Éstas caen en el rango de (HM36) para $t$ grande. La línea de referencia parte de cero y lleva velocidad $d$ en los conectores y $e_+,e_-$ respectivamente en las franjas. Acaba exactamente en $n$. Las $m$ traslaciones en cada grupo mueven sus extremos respecto de la referencia en no más de $4w+(m-1)\lceil10w\rceil$, conservando $|n'-dl|\le bl+2$ en cada conector.

Si en cada grupo hay al menos una franja exitosa, la contribución al déficit medio es $\le 2\tau F(t)+3F(l)+o(1)$ por (HM36), frescura de los tres conectores y coste lineal en el fallo de acceso. Para el fallo total de un grupo dado se usa la reserva de [079] §5. Se fijan $K=\lceil1000t/w\rceil\le C_b m/\delta$ tramos de duración $u=t/K$ y filas redondeadas de $kn/K$. El desplazamiento de cada tramo difiere de $d u$ en a lo sumo $bu+2$. En radio $100u$ alrededor de la partida de cada tramo, el déficit restringido con piso tiene media $\le F(u)+C u e^{-cu}$ y hay acceso salvo error exponencial. Esto vale por el cono y porque $[d-b,d+b]\subset(-1,1)$. Cada recinto corta a lo sumo una franja de ese grupo, pues $2w-|e_\sigma|u>200u$. El déficit restringido es por tanto independiente conjuntamente de al menos $m-1$ pruebas de ese grupo que se pueden fijar de antemano. Sumando sobre los dos posibles fallos totales se llega a
$$
       \mathbb E D(t,n)\le
         2\tau F(t)+3F(l)+2 K F(u)\,p_t^{m-1}+o(1).
$$
Si (HM35) fallara, tomando cocientes próximos a los máximos acumulados como en [079] §6 habría $t\to\infty,n$ con $\mathbb E D(t,n)\ge F(t)/3$ y $F(s)\le 3(s/t)^\gamma F(t)$ para $2\le s\le t$. Fijamos $\tau=1/100$, $m$ con $\gamma(m-1)>2$ y $\lambda=\delta^\gamma$. Por (HM36) se obtiene
$$
       1/3\le 2\tau+9\delta^\gamma+
                2(C_bm/\delta)(C_\tau\delta^\gamma)^{m-1},
$$
imposible para $\delta$ pequeña. Queda (HM35).

### 19. Contradicción en el frente y alcance

De (HM34) y (HM35), para todo $\gamma>0$ y todo $k>0$ a duración $t$ suficientemente grande,
$$
           \mathbb P\{W_t(p;y)>jt+t^\gamma\}\le t^{-k}.             \tag{HM37}
$$
Se usa (HM35) con exponente $\gamma/2$ y $\lambda$ fijo. Supongamos ahora $d+a=1$. Por reflexión quedará cubierto también $d-a=-1$. Aplicamos la selección de [009] §4 con centros y premios inclinados. Sean $t$ entero grande, $N=t^3$, $T=Nt$, $\mu=t^{-1/4}$ y $n$ el entero más próximo a $(1-\mu/10)T$. En (11) con parámetro de cola $\log T$ se usa $T'=T-C_0\sqrt{T(\log(\mathrm e+T)+\log T)}$. Para $t$ grande $n/T'\in[d-a,1]$, pues $(T-T')/T=o(\mu)$. Se obtiene con probabilidad tendiente a uno una ruta de cero a $n$ de premio corregido
$$
           Z\ge G(T',n)+pn-jT=-j(T-T')\ge-N .
$$
En la misma ruta se cumple (50) con probabilidad tendiente a uno. En efecto la prueba de [006] §2 y [009] §4 con alcances Poisson no usa precios, sólo que $\mu^2 t$ domina $\log(1+t)$ y $T-n\le\mu T/10+1$. Tampoco se está aplicando (10) en un compacto que se acerca al borde.

Por el cono todas las filas usadas están en $[-C T,CT]$ con probabilidad tendiente a uno. A la vez en todas las losas de duración $t$ con esos destinos el premio corregido es $\le t^{1/40}$ por (HM37) y unión. Con $w_0=t^{4/5}$ hay a lo sumo $Nt^{-1/20}$ losas donde el desvío de (50) supere $w_0$.

Si en todas las restantes el premio corregido fuese $<-2$, la suma sería $<-N$ a $t$ grande. Por tanto en una de las losas y con algún centro entero $|z|\le CT$ hay una trayectoria en la tira $|X(u)-z-u|\le w_0$ con $Z\ge-2$. Por unión sobre las $O(NT)=O(t^7)$ opciones y traslación, en una tira determinista tal probabilidad es $\ge c t^{-7}$.

En la tira se agrega una intensidad $(t w_0)^{-1/2}$. Como en (52), el coste en segundo momento de la densidad es acotado y se gana un conteo Poisson de media $t^{1/10}$ sólo en permanencias, sin cambiar el desplazamiento ni el término $p\,\Delta X$. Por Cauchy en la ley original hay probabilidad $\ge c't^{-14}$ de que exista una ruta en la tira con $Z>t^{1/40}$. Pero la unión de (HM37) con $k=20$ sobre los $\le3 w_0$ destinos da probabilidad $\le3 w_0 t^{-20}$. Esto es una contradicción.

Hemos probado la ausencia de faceta terminal. Si $r_*=\lim_{c\uparrow1} R(c)$ fuese finito y se alcanzara en algún $c<1$, la monotonía de $R$ y la continuidad de $g$ hasta el extremo darían justamente tal faceta. Por paridad y la definición de [010],
$$
              \mathcal I=(-1,1),\qquad
           c\colon(-r_*,r_*)\longrightarrow(-1,1)
                    \text{ es biyectiva creciente}.                 \tag{HM38}
$$
Para la segunda afirmación se usan además la estricta monotonía en el interior y la inversión de [109] §2. No se demuestra aquí $r_*=\infty$, ni se aplican las estimaciones de KPZ a $c=\pm1$. El resultado permite usar el resto del informe para **todo compacto de velocidades estrictamente entre ambos frentes**, pues su preimagen es entonces un compacto de precios interiores.

### 20. Toda geodésica semiinfinita discreta tiene dirección

Con (HM38) se puede retirar la imposición previa de existencia de una dirección, también simultáneamente en el lanzamiento. Por los alcances Poisson y suma de probabilidades en edades enteras, los valores límite de $(X(t_0+\epsilon w)-i_0)/w$ están en $[-1,1]$. Para pasar a todo $w$ se usan los alcances crecientes en la edad, y para todo lanzamiento basta pasar a un subrayo desde una fecha entera.

Si el límite inferior fuera estrictamente menor que el superior, por (HM38) habría un precio racional $p$ interior con $\epsilon c(p)$ estrictamente entre ambos. Por (HM23) se tienen edades arbitrariamente grandes en que la trayectoria dada está a izquierda estricta del rayo calibrado superior en $p$ y otras en que está a derecha estricta del inferior. El argumento de mínimos y máximos de §12 en cada una de las dos subsucesiones fuerza que en **todo** intervalo finito la trayectoria esté entre esos dos rayos. Ambos tienen la misma dirección por (HM23), contradicción. Por tanto toda geodésica tiene dirección. Las afirmaciones de identificación y convergencia se limitan a los compactos interiores indicados. No se presupone ausencia de empates en el modelo discreto ni se concluye convergencia de los tiempos de coalescencia.

## VI. Variante sin curvatura clásica para los saltos

### 21. Sumar sobre las celdas antes de optimizar

En realidad se puede suprimir (782) y (795) también de la convergencia en $J_1$ si se usan (832), (817)–(818) y las conclusiones anteriores a [108] a escala adaptada. Se pierde algo en el exponente de (HM13). La clave es que **no hacen falta estimaciones de (HM11) celda a celda**.

Por (818) con $t=2$ y $z=0$ se tiene uniformemente en un compacto de precios $\sigma_{2S}(p)/\sigma_S(p)\to2^{1/3}$ cuando $S\to\infty$. De lo contrario habría una subsucesión contradictoria de precios con límite en ese compacto, a la que se aplica (817) por [107]. Para $\tau\ge T$ suficientemente grande en el sentido $T\ge T_0$, iteramos desde $T$ mientras se pueda duplicar y usamos (654) para el resto. Tomando exponente $3/10<1/3$,
$$
       \sigma_\tau(p)\ge c(\tau/T)^{3/10}\sigma_T(p).
$$
Para todos los separadores físicos $p$ de una partición de $I$, (818) da $\sigma_T(p)\asymp B$ uniformemente. Por (667) el coste individual de fallo de (HM12) es entonces $\le C(T/\tau)^{3/5}$.

Sea $\mathscr J$ una partición de $I$ en celdas de largo común $\delta\le1$. Para cada una de ellas escribimos $A_J,B'_J$ por las clases en precio físico de sus dos mitades. La suma de las intensidades de (311) satisface
$$
 \begin{split}
   \sum_{J\in\mathscr J} W(A_J\times B'_J)
       &\le (C\delta/B)^2
             \sum_{J\in\mathscr J}{\rm osc}_{r_-(J)} c \\
       &\le C_I\delta^2/T .
 \end{split}                                                        \tag{HM39}
$$

En efecto por monotonía la suma de oscilaciones se telescopa al intervalo entero de precios, y por (HM2) su valor es $\le C_I B^2/T$. No se usa una cota superior localmente lineal para $c$.

Con $x=\tau/T\ge1$ común a todos los separadores y $n/D^2\le C_{C_0}$, la unión de los fallos y la suma de (HM12) en éxito dan
$$
  \mathbb P\{\exists J\in\mathscr J:
    \min(\Lambda_T(J_1),\Lambda_T(J_2))>\varepsilon\}
     \le C\big(\delta^{-1} x^{-3/5}
                    + x\delta^2/\varepsilon^2\big).
$$
Si $\varepsilon>\delta^{3/2}$ se toma $x=(\varepsilon^2/\delta^3)^{5/8}$. Si no, se usa la cota trivial. En ambos casos el coste es $\le C\varepsilon^{-3/4}\delta^{1/8}$. La prueba diádica de §5 funciona ahora con $0<\gamma<1/6$ y da
$$
             \mathbb P(E_T(\delta)>\varepsilon)
                    \le C_{I,C_0}\varepsilon^{-3/4}\delta^{1/8}.     \tag{HM40}
$$
Las partes II–IV continúan sin otro cambio. La monotonía estricta que se usa en (HM23)–(HM24) se cita ya en [088] §1 por (184) con (540), anterior a [108]. En §19 la inversión de [109] §2 se obtiene también como en [088] §6, sin ninguna segunda derivada. Por tanto la caracterización conjunta del horizonte y de las geodésicas admite una vía por escalas adaptadas antes de calcular $v''$. Para reemplazar (832) por las constantes clásicas (874) sí se usa el resultado correspondiente de [109].

