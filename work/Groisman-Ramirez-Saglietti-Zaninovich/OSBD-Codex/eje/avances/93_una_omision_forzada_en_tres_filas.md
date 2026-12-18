# Una omisión forzada en tres filas

**13 de diciembre de 2026.** Damos dos estimaciones inferiores en tiempos deterministas. Una fuerza la omisión de la última fila por todo óptimo libre de la caja. La otra prepara en tres filas consecutivas una pérdida estricta si se exige la visita de la fila intermedia. El precio de preparar la segunda configuración se acota para las tres filas fijas. El tratamiento de la selección de esas filas en la caja grande se separa de este cálculo.

## 1. Extremo de la caja

En las condiciones de [92, (1)], si $m\ge2$, sea $H_F$ la altura del plano en esas filas y tiempos, con la convención de [59, §§1–2]. Entonces
$$
                 \Pr(L-H_F\ge1)\ge c\ell^{-1/2}.                \tag{1}
$$
De hecho con al menos esa probabilidad ningún óptimo libre alcanza la última fila.

Fijemos primero la duración $u=T-1$. En las primeras $i$ filas denotemos por $F_i(x)$ el libre hasta $x$, $0\le x\le u$. Es no decreciente en $i$. Las diferencias $W_i=F_i-F_{i-1}$ para $i\ge2$ suben en las marcas de $i$ y bajan, con reflexión en cero, en los aumentos de $F_{i-1}$. A su vez $F_i$ aumenta en las marcas de $i$ y en los aumentos de $F_{i-1}$ que encuentran $W_i=0$. Es la recurrencia de [91, §1] con ninguna entrada externa y valores iniciales nulos.

En particular la ley de $W_i(u)$ decrece estocásticamente con $i\ge2$. Comparando en las mismas filas un sistema desde la primera y uno desde la segunda, los aumentos de la salida en la segunda del que empieza antes incluyen todos los del otro. Si se tiene esta inclusión para la entrada de una fila, en ella la diferencia del sistema que empieza antes es menor o igual en todo instante por la recurrencia con reflexión. Se obtiene entonces la inclusión de los aumentos para la salida. Por inducción se compara $W_i$ del primero con la diferencia en la misma fila del segundo de ley $W_{i-1}$ para $i\ge3$. Usando [91, (1)] con $\lambda=1+\sqrt{m/u}$, se sigue
$$
       \mathbb E W_m(u)\le\frac{\mathbb E F_m(u)-u}{m-1}
                  \le\frac{2\sqrt{mu}}{m-1}\le4\sqrt\ell.
$$
Usemos [69, §2] en el orden original, sin reflejar tiempos ni etiquetas. En el tableau de inserción condicionemos en todas las longitudes salvo la primera del penúltimo nivel. Por [69, (4)] las posibilidades son equiprobables, y las desigualdades de entrelazamiento dan todo un intervalo de enteros cuyo extremo superior es $F_m(u)$. Así $W_m(u)$ es condicionalmente uniforme en $\{0,\ldots,D\}$ para cierto $D$. Por Jensen,
$$
              \Pr(W_m(u)=0)=\mathbb E\frac1{1+D}
                       \ge\frac1{1+2\mathbb EW_m(u)}.
$$
Independientemente, con probabilidad constante hay en el último intervalo unitario una marca de $m-1$ y ninguna de $m$. Una cadena que ya alcanza el libre en las primeras $m-1$ filas hasta $u$ puede sumar una marca. Toda cadena que alcanza la última fila tiene peso a lo sumo $F_m(u)$, ya que no puede recoger ninguna marca en el tramo final. El plano se representa por las visitas en un sufijo o la cadena vacía, por [59, §2]. Esto prueba (1).

## 2. Suceso de tres filas

Sean tres relojes independientes y de tasa uno en $[0,b]$, $b$ grande, con etiquetas $1,2,3$. Sean $I_1=[0,b/4]$, $I_3=[3b/4,b]$ e $I_2=\varnothing$. Permitimos fijar cualquier constante $J\ge1$. Hay una constante numérica $C_*$ independiente de $J$ y un evento de probabilidad al menos $c_J/b$ en el cual valen las siguientes propiedades.

* Para cada $r=1,2,3$ y todo subintervalo $U$ con cualquier convención de puntas, el conteo $N_r$ cumple
$$
     \left|N_r(U)-|U|-\frac{4J}{\sqrt b}|U\cap I_r|\right|
                                                      \le C_*\sqrt b . \tag{2}
$$
* En cualquier cadena que recoja una marca en la primera fila en $I_1$ y otra en la tercera fila en $I_3$, y visite la fila intermedia, se puede ganar al menos una unidad si se permite omitir la intermedia. Se conservan las dos marcas especificadas y todo lo exterior al tramo entre ellas. La cadena nueva usa la primera fila y luego la tercera en ese tramo.

## 3. Construcción de la preferencia estricta

Tomemos todas las unidades $[n,n+1]$ con $n$ entero contenidas en $[b/3,2b/3]$. Para cada una imponemos estos tres sucesos independientes en los relojes originales.

* En la unidad hay exactamente dos marcas en total, una de la primera fila en la primera mitad y una de la tercera en la segunda.
* Sobre $[0,n]$, en toda cola $[x,n]$ el libre coincide con la cuenta de la primera fila.
* Sobre $[n+1,b]$, en todo prefijo $[n+1,y]$ el libre coincide con la cuenta de la tercera fila.

Las puntas interiores variables de las colas y prefijos admiten ambos lados. En efecto la condición de cada lado equivale a la del intervalo completo, prolongando con las marcas de la fila extrema o anteponiéndolas. Por [70, (4)] con $h=2$, invirtiendo tiempo y letras a izquierda, la probabilidad conjunta está entre $c/b^2$ y $C/b^2$. Para cualquier subintervalo que abarque la unidad, el libre se obtiene recogiendo todas las marcas de la primera fila antes, las dos especiales y todas las de la tercera después. Todo óptimo ha de recoger las dos especiales, ya que cada lado está bloqueado por separado. Esto hace incompatibles los sucesos de unidades distintas al considerar la caja entera. Además ninguna cadena que recoja ambas marcas especiales puede visitar la fila intermedia dentro de la caja. El reemplazo sobre el subintervalo entre las dos marcas de §2, con ellas incluidas, da la segunda propiedad. El suceso para una unidad se conserva si se añaden marcas de la primera fila en $I_1$ y de la tercera en $I_3$. En cada lado la cota superior para cualquier cadena aumenta a lo sumo en la cantidad añadida, y la cuenta de la fila elegida aumenta en toda esa cantidad.
## 4. Control de las oscilaciones y de las intensidades

Dado el ensayo favorable de una unidad, con probabilidad condicional al menos $1/2$ todas las cuentas en cualquier subintervalo se apartan de sus duraciones en a lo sumo $C_0\sqrt b$ para una constante numérica. Para justificarlo basta tratar un lado de longitud $v\asymp b$, orientado desde la unidad, y el condicionamiento $E_2(v)$ de [70, §2]. Partimos ese lado en intervalos $[w,2w]$ con $w=v/2^j$, $j=1,\ldots,\lfloor\log_2 v\rfloor$, y un resto inicial de longitud en $[1,2)$. En un intervalo diádico, el condicionamiento exige $E_2(w)$, que es independiente de los incrementos del intervalo. Al mayorar la probabilidad de un suceso de estos incrementos bajo el condicionamiento, se paga por tanto a lo sumo $C v/w$ por [70, (4)]. Para cada fila, por la desigualdad de Doob en cuarto momento aplicada al conteo centrado, la probabilidad condicional de que la oscilación centrada exceda $K\sqrt v(w/v)^{1/8}$ está acotada por
$$
               C\frac vw\,\frac{w+w^2}{K^4 v^2(w/v)^{1/2}}
                              \le C'K^{-4}(w/v)^{1/2}.
$$
El resto se trata con $w=1$ en la estimación y costo $Cv$ por condicionar. Sumamos las probabilidades en todos los intervalos, filas y lados, tomando $K$ grande. La suma de los umbrales es a lo sumo $C K\sqrt v$ por lado. Dentro de la unidad especial la oscilación es acotada. Se obtienen las cotas para ambos límites en cada marca tomando límites laterales. Por incompatibilidad, la unión de los ensayos favorables con estas cotas tiene probabilidad al menos $c/b$.

Añadamos, independientemente, Poisson de tasa $4J/\sqrt b$ en la primera fila en $I_1$ y en la tercera en $I_3$. Sus oscilaciones centradas sobre cualquier subintervalo son $\le\sqrt b$ con probabilidad tendiente a uno para $b\to\infty$ a $J$ fijo, por Doob en segundo momento. Así bajo las intensidades aumentadas se obtiene la unión de los sucesos de §3 con (2) con probabilidad al menos $c'/b$ para $C_*=C_0+2$. Si $N=N_1(I_1)+N_3(I_3)$, la densidad de esta ley respecto de la original es
$$
                   e^{-2J\sqrt b}(1+4J/\sqrt b)^N .
$$
En (2) se tiene $N\le b/2+2(J+C_*)\sqrt b$, por lo cual la densidad es a lo sumo $\exp(8J(J+C_*))$. Volviendo a la ley inicial se concluye §2.
