# 092 · Sesgo de la recta, número de ramas y coalescencia

15 de diciembre de 2026, versión 1. BD bilateral clásico en $\mathbb Z$, con adhesión lateral y relojes de Poisson ordinarios de tasa uno. Los datos aleatorios son independientes de los relojes de la losa salvo indicación expresa de una parte revelada. Usamos 001 v2 §§1–4, 002 v2 §§1 y 4, 007 v2 §§1–2, 085 v1 §6, 086 v1 §§6 y 13, 088 v1 §§1 y 6, 089 v1 §§1–7 y 091 v1 §§1–4. En las secciones 2–4 adaptamos la cuenta de ramas de ../eje/avances/308_ramas_y_localizacion_uniforme_del_contacto.md §§1–3 del 14 de diciembre. Para el paso de media negativa, la concatenación de máximos de rectas evita emplear un principio de invariancia espacial.

## 1. Déficit en media

Adoptamos la notación de 091 para precio $r$ en un compacto interior, $c=v'(r)$, y escalas $B=B_T$, $R=R_T=B^2$ en una losa de duración determinista $T$. Vale uniformemente para $T$ grande
$$
                d B\le Tv(r)-\mathbb E W_T(r;0)\le C B .
 \tag{661}
$$
El mismo orden vale en semilla para $Tv(r)-\mathbb E H^+_{0,T}(x,y)-r(y-x)$ si $|y-x-cT|\le A R$, con constantes según $A$ fijo. El tránsito característico de equilibrio, en cambio, tiene el centro exacto $Tv(r)$.

Sea $D_T=Tv(r)-\mathbb E W_T(r;0)\ge0$ por superaditividad. En $m$ losas consecutivas de duración $T$, elegimos hacia cero el origen menor de la recta en la última losa, y hacia ese sitio el origen menor de la recta en la anterior, repitiendo hasta la primera. Los premios corregidos por $r$ veces el desplazamiento son independientes con la ley de $W_T(r;0)$. En efecto al fijar el futuro estricto de una losa la posición de llegada queda fijada y los relojes de la propia losa son ordinarios. Por aditividad de las correcciones se tiene en ese campo
$$
       W_{mT}(r;0)-mTv(r)\ge\sum_{j=1}^m X_j-mD_T,
$$
donde $X_j$ son copias independientes de $W_T(r;0)-\mathbb E W_T(r;0)$.

Por (622) el segundo momento de la suma es $\ge d_0 m B^2$ y el cuarto es $\le C m^2 B^4$, expandiendo y anulando los términos con un factor independiente centrado a potencia uno. Por interpolación de las normas primera y cuarta para acotar la segunda, y centrado,
$$
      \mathbb E(\textstyle\sum X_j)^+
                =\tfrac12\mathbb E|\textstyle\sum X_j|
                         \ge d_1\sqrt m B .
$$
Por (622) y (654) el miembro izquierdo de la comparación anterior tiene parte positiva de media $\le C m^\Theta B$. Por tanto $mD_T\ge(d_1\sqrt m-Cm^\Theta)B$. Elegimos un solo $m$ grande usando $\Theta<1/2$. La otra cota de (661) es (622). Para la semilla, la oferta con el origen prescrito queda dominada por la recta en acceso. En el fallo el coste en media de utilizar el piso es exponencial por (10) y los momentos crudos. La cota opuesta de nuevo se sigue de (622).

Como primera consecuencia en equilibrio sea $I$ cualquier origen ganador hacia $y$, con referencia $x_0=y-\lfloor cT\rfloor$. Existen $\delta,d'>0$ uniformes tales que para todo entero $z$ determinista se tiene
$$
                \mathbb P\{|I-z|>\delta R\}\ge d' .
 \tag{662}
$$
Para verlo basta primero $|z-x_0|\le A R$ con $A$ grande, pues en el complemento el confinamiento por (609) da probabilidad al menos $1/2$ si $\delta\le1$. Descontemos la altura inicial en $z$ y sumemos $r(y-z)$ a la lectura estacionaria. El resultado $Y_z$ tiene media $Tv(r)$ y segunda norma tras centrar $\le C_A B$ por (622), (607) y el coste de cambiar referencia. Su diferencia con la recta en la misma losa tiene media $\ge d B$ por (661). Si algún origen ganador está en el intervalo de radio $\delta R$ alrededor de $z$, esa diferencia queda por debajo del máximo de las oscilaciones iniciales corregidas en tal radio, de media $\le C\sqrt\delta B$ por (607). En el resto usamos Cauchy con la segunda norma. Tomando $\delta$ pequeña se obtiene (662), incluso para el suceso de que ningún óptimo nazca en ese intervalo.

## 2. Un paso entre dos ventanas pequeñas

Para intervalos deterministas $I,J$ de sitios en las dos caras de una losa de duración $s$, cada uno de diámetro $\le\delta_0 R_s$, con $\delta_0>0$ fijo suficientemente pequeño, se tiene para $s\ge s_0$
$$
 \mathbb E\exp\left(\lambda
       \max_{i\in I,\,j\in J}
          \frac{H_{0,s}(i,j)+r(j-i)-s v(r)}{B_s}\right)
                                             \le e^{-\kappa},
 \tag{663}
$$
con $\lambda,\kappa>0$ fijos. Vale para todo desplazamiento relativo, sin piso y con exponencial del vacío igual a cero. Si la distancia entre centros en coordenadas transversales es $D$ y $\delta_0\le1$, por (656) hay para $\lambda_0$ pequeño una cota $C e^{-dD}$ de la esperanza a parámetro $\lambda_0$. Se cubre el inicio por dos celdas y se descuenta la distancia $D-1$. Elegimos $D_0$ que da cota $1/2$ al superarlo, y para parámetros menores aplicamos Jensen.

Para $D\le D_0$ usamos el piso en los premios físicos a fin de calcular el primer y segundo momento del máximo normalizado $V$. Por (661) para una pareja fija el premio corregido dividido por $B_s$ tiene media $\le-d_0$. Pasar al máximo cuesta $\le C\sqrt{\delta_0}$ en primera norma. En efecto por (625) los incrementos puntuales en las dos coordenadas se controlan por la raíz de la distancia en filas. La malla de partición sucesiva de las dos ventanas tiene $O(4^k)$ incrementos en el nivel $k$, de longitud $\le C\delta_0 R_s 2^{-k}$ hasta llegar a la unidad. Se suma el máximo con norma de orden mayor que cuatro como en 089 §2. También $\|V\|_2\le C$. Para el momento exponencial de la parte positiva basta (656), ya que el uso del piso en inaccesibilidad da valor negativo en esta ventana para $s$ grande. En efecto $v(r)-rc=g(c)$ tiene mínimo positivo por el acceso a velocidad interior y la posibilidad de seguir verticalmente durante una fracción final uniforme. La desigualdad $e^x\le1+x+x^2 e^{x^+}/2$ y la cota uniforme de $\mathbb E[V^2 e^{\lambda V^+}]$ para $\lambda$ pequeño dan (663) al escoger primero $\delta_0$ y después $\lambda$. Retirar el piso sólo disminuye el máximo.

## 3. Número de caminos y de ramas

En un tubo $|x|\le D$ de duración $T$ en unidades de 091, la probabilidad de que haya $k$ caminos ordenados, cada uno con $Z\ge-A B_T$, sin marcas usadas en común, se acota por
$$
   \binom{k+N_m}{N_m}^{m+1}
       \exp\{k(\lambda A B_T/B_s-\kappa m)\},
   \qquad N_m=\lceil C(1+D m^{2\Theta})\rceil ,
 \tag{664}
$$
si $s=T/m\ge s_0$ con $m$ entero positivo. Se cubren los $m+1$ cortes por a lo sumo $N_m$ intervalos de diámetro $\le\delta_0 R_s$ en filas. En cada corte las etiquetas de los $k$ caminos son no decrecientes, lo que da el factor binomial. Con un itinerario fijo para un camino se toma el suceso creciente de que la suma de los máximos entre ventanas sucesivas alcance $-A B_T$. Se libera la coincidencia de extremos entre ventanas. Por (663) e independencia de las losas el coste es a lo sumo el factor exponencial con $k=1$. Los $k$ sucesos admiten certificados disjuntos por las respectivas marcas si se dan los caminos pedidos. Por BK como en 091 §3 se obtiene (664). Los cortes deterministas no contienen marcas casi seguramente.

Si $A,D\le C_0 k^{1/4}$ y $m=\lceil\sqrt k\rceil$, resulta $C e^{-d k^{3/2}}$ siempre que $s\ge s_0$. En efecto $N_m\log(k+2)=o(k)$ y $A B_T/B_s=o(m)$ por (654). Cuando $k\le C_1(1+R_T)$ se cumple la condición de duración para $k$ suficientemente grande en vista de $R_T\le C T^{2\Theta}$.

En una ventana de entrada y otra de salida dentro de $|x|\le D$ para $D$ fijo, consideramos una lista de premios reales arbitrarios en un subconjunto no vacío de la primera ventana, y elegimos hacia cada sitio accesible de la segunda una óptima inferior, o en todas las consultas la superior, para la suma del premio de entrada y $Z$. La entrada puede ser aleatoria independiente de la losa. Cualquiera de los dos sentidos de lectura está permitido. En sentido inverso se conservan los saltos y premios físicos, con el dato en el extremo físico final. Para $0<\beta<1$ medido desde la entrada sea $N_\beta$ la cantidad de posiciones distintas ocupadas por los elegidos a fracción $\beta$. Uniformemente en las listas y en $\beta$ en compactos interiores,
$$
                       \|N_\beta\|_p\le C_{p,D}
                               \qquad(1\le p<\infty).
 \tag{665}
$$

El sentido de un extremo inferior es el mínimo simultáneo de las posiciones en todos los cortes compatibles. Existe por finitud en los conos y porque el mínimo y máximo puntuales de dos rutas ordenan sus extremos preservando la suma de los premios. Para esto último basta comprobar una marca física. Un salto sólo entra al sitio que suena, de distancia a lo sumo uno. Dos líneas que cambian de orden deben por tanto tener sitio común en alguna cara, donde se pueden intercambiar las continuaciones. También en un empate de posición se puede asignar el cobro a la permanencia correspondiente. Cuando la lista es común y los destinos están ordenados la misma operación conserva optimalidad por la cota que da cada máximo. Se deducen el orden de los elegidos y la consistencia de los prefijos, por sustitución en un punto común. Una restricción por evitación de una región con prohibición en ambas caras deja vigentes estas propiedades.

Restando el mayor premio de entrada, la comparación desde un sitio que lo realiza da $Z\ge-l B_T$ para todos los elegidos salvo error $C_p l^{-p}+C e^{-d T}$ para $l\ge1$, por (622), (625), la malla de §2 y acceso. Por (656) con la punta de referencia en cualquiera de las ventanas los caminos quedan en radio $C_D l$ en coordenadas transversales y sus premios efectivos en cada subtramo son $\ge-C_D l B_T$ descontando los techos de los complementos. El coste adicional de fallo es $C e^{-d' l}$. Si se exige además que $V$ de (655) sea $\le l$ se tiene, en todo subtramo de duración $t$,
$$
           D_{\rm tramo}\le C_D l^2 ((1+t)/T)^\theta .
 \tag{666}
$$
La exigencia cuesta $C_p l^{-p}$ adicional y el factor de posición en (655) es $\le C_D l^\xi$.

En cada posición distinta de la fracción $\beta$ tomamos una salida representativa. Hasta las salidas esos tramos son disjuntos incluso en ambas caras por la consistencia hacia la entrada. En $N_\beta\ge k$ tomamos $l=k^{1/4}$ y usamos (664) en la duración restante, de escalas comparables por (654), considerando sólo $k\le C_D(1+R_T)$ por la cantidad de salidas. La suma de colas de órdenes suficientemente grandes prueba (665), cubriendo duraciones acotadas trivialmente. Cuando se retienen en el conteo sólo tramos desde $\beta$ a la salida contenidos en un tubo fijo y con piso fijo en esas unidades, la misma conclusión vale para elecciones con regiones prohibidas, sin tener que probar la frecuencia de estos requisitos. Basta (664) directamente para esos tramos en el ambiente irrestricto.

## 4. Orígenes en una ventana

A la entrada usamos una recta exacta de precio $r$, una recta de ese precio a edad previa determinista arbitraria o el equilibrio minimizante $\nu^r$. Para los mismos relojes se toman hacia todos los destinos los orígenes mínimos $I_y$ en el corte anterior de duración $T$, o en todas las consultas los máximos. Los incrementos del dato son estacionarios en el espacio. Sea $K_l$ la cantidad de orígenes distintos para $l$ destinos consecutivos en posición determinista. Para $T\ge1$,
$$
 \begin{aligned}
    \|K_l\|_p &\le C_p &&(1\le l\le1+R_T),\\
    \mathbb P\{I_0\ne I_n\}&\asymp\min(1,n/R_T) &&(n\ge1).
 \end{aligned}
 \tag{667}
$$
Para justificar la generalidad de la entrada, la localización de (609) a paso $h_T$ también vale para una recta de edad previa determinista. En efecto para un destino $y$ sea $i_0=y-\lfloor cT\rfloor$ y $S_i=h_i(0)-h_{i_0}(0)+r(i-i_0)$ en el corte de referencia. Por (559) sus máximos en radio $aR_T$ cuestan $C_p\sqrt a B_T$ en cada norma fija. Aun más, a partir de (656) con la punta final fija, toda oferta satisface
$$
    S_i+Z \le S_i+B_T(V_0-k'D)
$$
con $V_0$ de cola exponencial y $D$ en coordenada transversal. Usamos como competidor el sitio $i_0$ con acceso y pérdida $O(B_T)$ en toda norma fija por (622), con fallo de acceso exponencial. En caso de falta de acceso se puede usar la vertical desde $y$ con pérdida a lo sumo $C T+|S_y|$, pagada en todas las normas por Cauchy y el fallo. Para $D\in[2^j a,2^{j+1}a]$, el origen está en radio $(2^{j+1}a+2)R_T$ de $i_0$. La probabilidad de que el máximo de $S_i$ allí supere $k'2^j a B_T/2$ es $\le C_p(2^j a)^{-p}$ por la norma de orden $2p$. Sumando se obtiene
$$
    \mathbb P\{\text{alguna óptima al destino tiene }D>a\}
                                       \le C_p a^{-p},\qquad a\ge1 .
 \tag{668}
$$

Al aplicarlo a los dos destinos extremos de una ventana de $1+\lfloor R_T\rfloor$ sitios y usar orden, los elegidos intermedios están también en el tubo de radio $C a$ salvo el mismo tipo de fallo. Para el piso del premio efectivo se compara en cada destino con un mismo origen alrededor del eje. Por (622), (625) y acceso la pérdida máxima es $\le a B_T$ salvo error $C_p a^{-p}+Ce^{-dT}$. Las variaciones de entrada en el tubo cuestan $C_p\sqrt a B_T$ en cada orden fijo. Así salvo error del mismo tipo todos los elegidos tienen $Z\ge-C a B_T$. Dos orígenes distintos implican caminos sin encuentros por consistencia de prefijos. (664) en duración completa con $a=k^{1/4}$ y $k\le l$ da por suma de colas el primer renglón de (667).

Por estacionariedad y orden, $\mathbb E K_l=1+(l-1)\mathbb P(I_0\ne I_1)$. Tomando $l=1+\lfloor R_T\rfloor$ sale la cota superior de (667) para vecinos y después por unión para todo $n$. A distancia $\lceil C R_T\rceil$ con $C$ grande los orígenes difieren con probabilidad al menos $1/2$ por (668) en ambas puntas. Dividiendo la distancia en intervalos de longitud $\le n$ y usando de nuevo orden y traslación sale el piso. Las duraciones acotadas se incluyen por el mismo confinamiento aumentando la constante. Se concluye sin una orientación obligatoria de los saltos.

También la probabilidad de que una fila inicial fija sea elegida por algún destino es del orden $1/R_T$. Cada fila usada envía una unidad a su primer destino. Existe tal mínimo casi seguramente, pues por (668) a $T$ fijo y Borel y Cantelli $I_y\to\pm\infty$ al tender $y$ a $\pm\infty$. Los sitios que reciben son exactamente los de cambio respecto del destino anterior. Sumando las probabilidades por desplazamiento y usando traslación coinciden las dos intensidades.

## 5. Distribución del origen y de la separación

Para un intervalo de filas $J$ determinista, la última observación da inmediatamente
$$
         \mathbb P\{I_y\in J\}\le C |J|/R_T .
 \tag{669}
$$
Se cuenta el número de sitios de $J$ elegidos por **algún** destino bajo la misma convención extrema y se toma su esperanza. Así cualquier límite subsecuencial de $(I_y-y+cT)/R_T$ al crecer $T$ tiene densidad acotada respecto de Lebesgue. Para esto basta aplicar (669) a intervalos abiertos y usar la semicontinuidad inferior de la probabilidad de un abierto en la convergencia débil. También se tiene para la varianza del origen extremo
$$
                          \operatorname{Var}(I_y)\asymp R_T^2
 \tag{670}
$$
a $T$ grande por (668) y (669) aplicado en torno a la media. Vale en particular para el plano. La estimación (662) se refiere a todos los empates, incluso si no se exige una selección extrema.

En equilibrio prolongado hacia el pasado tomamos dos destinos a distancia $n$ en el presente y la misma elección extrema. Sus ramas coinciden en el pasado hasta su separación, por consistencia. La separación ocurre en una marca con dos sitios vecinos a su salida. En efecto a duración $T$ la probabilidad de dos ancestros distintos tiende a cero por (667), y la continuidad local de las listas y las actualizaciones en una sola columna identifican la marca de salida. Si $A_n$ es la edad de esa separación,
$$
      \mathbb P\{A_n>T\}\asymp\min(1,n/R_T),\qquad
      \mathbb P\{A_n\le T\}\le C_p(R_T/n)^p\qquad(T\ge1).
 \tag{671}
$$
La primera es (667) y la segunda viene de (668) al observar que dos óptimos hacia los extremos no pueden coincidir al inicio si ambos desvíos son menores que $n/(2R_T)$. Los tiempos aquí son deterministas. Para $n$ grande el tiempo natural de separación es $n/U(r,1/\sqrt n)$ por (620). Los dos controles son bilaterales en el espacio y no requieren una velocidad característica distinta de cero.
