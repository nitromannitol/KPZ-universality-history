# 151 · Una marca común a todas las óptimas y su coste de probabilidad

15 de diciembre de 2026, versión 1. Regla clásica bilateral de adhesión lateral en la recta, relojes ordinarios unitarios independientes, los mismos en cada retorno. Usamos 001 v2 §1, 002 v2 §1, 086 v1 §6 para el producto de certificados disjuntos, 088 v1 §6, 091 v1 §1, 140 v1 §6, 142 v1 §1, 148 v1 y las unidades de 150 v1 §1. Para el adjunto utilizamos la comparación de listas de prueba_kpz/fuentes/piso_invertido.md v1, adenda A, con prueba aquí. Sólo para convertir la escala usamos 109 v1 §2.

## 1. Dos ventanas o partida libre

Sea $q$ de un compacto interior, $c=v'(q)$, $T\ge1$, $n\ge0$ entero. Los destinos son $J=[0,n]\cap\mathbb Z$. Pongamos $a$ entero más próximo a $-cT$, $I=a+J$. El núcleo clásico $H=H_{0,T}$ conserva $-\infty$ sin acceso. Denotamos por $Z$ el premio de una lista desde $i$ hasta $y$, más $q(y-i)-Tv(q)$, y por $Z^*(i,y)$ su máximo. Distinguimos dos experimentos.

* En semilla pedimos los máximos de todas las parejas de $I\times J$ en los mismos relojes.
* Con partida libre y entrada $h$ a tiempo cero, para cada $y\in J$ se maximiza $Z+S_i$ desde todos los $i$, con $S_i=h_i-h_a+q(i-a)$. Se permiten la recta de precio $q$, esa recta a edad previa arbitraria determinista o el equilibrio minimizante, independientes de la losa.


Recordemos $B_t=\sigma_t(q)$, $L_t=B_t^2$, $W(m)=m B_{T/m}^2$, $M(m)=m B_{T/m}$ y $\Psi=\Psi_T(n)$ de 150 §1. Se puede disminuir $d_*$ en la definición de $\Psi$, lo que sólo cambia los valores a factores uniformes. Definimos
$$
      D_n=\begin{cases}
            M(\Psi),&T\ \text{grande y }n\le W(d_*T),\\
            T+n,&\text{en los demás casos}.
           \end{cases}
$$
Para $d>0$ consideremos el suceso $\mathcal E_d$ de las tres condiciones siguientes en el experimento elegido.

1. Hay acceso en todas las consultas.
2. Cada par de listas a pérdida $\le d D_n$ de sus propios máximos, aunque sean de consultas distintas, usa al menos una marca común.
3. Hay una misma marca usada por **todas** las óptimas de **todas** las consultas, incluidos los empates.

Sean $\mathcal C$ el suceso de que dos óptimas hacia $0,n$ tengan alguna posición común en un mismo corte, y en semilla usemos para esas dos consultas las partidas $a,a+n$ respectivamente. Requerimos acceso en ambas. Uniformemente en los datos, en cada uno de los dos experimentos por separado,
$$
           e^{-C\Psi}\le\mathbb P(\mathcal E_d)
               \le\mathbb P(\mathcal C)\le C e^{-c_0\Psi}
 \tag{1095}
$$
para cierto $d>0$. La segunda condición pide intersecciones de dos en dos. Sólo la tercera pide una marca universal. Por (795), $\Psi\asymp1+\Phi_T(n)$ de (1086). Para $n\le T$,
$$
                  D_n\asymp T^{1/3}+n^2/T.
$$
La separación puede ser mucho mayor que la escala transversal típica.


En semilla, en $\mathcal E_d$ existen familias $u_i,v_y$ de valores finitos tales que
$$
                        H(i,y)=u_i+v_y\qquad(i\in I,\ y\in J).
 \tag{1096}
$$
En efecto cortamos en la cara posterior de la marca universal. Desde cada partida se usa el mejor prefijo a esa posición y desde ella la mejor continuación a cada destino. En partida libre veremos además que el evento construido para el piso admite simultáneamente un conjunto de datos especificado por una envolvente determinista. No se afirma una misma realización de éxito para los dos experimentos.

## 2. Del producto de certificados a una marca universal

Consideremos primero cualquier familia de los problemas anteriores, incluso con entradas distintas. Los conos desde las llegadas son finitos. Supongamos que hay acceso y que cualesquiera dos óptimas usan una marca común. Tomemos una partida mínima entre todas las óptimas, y la trayectoria más a la izquierda desde esa partida hasta el destino cero. Se puede exigir este destino conservando la optimalidad para alguna consulta de la familia. En el caso libre, para el dato donde se alcanza ese mínimo, el menor origen hacia cero es menor o igual, por el orden de los orígenes. En semilla se permite cualquier pareja extrema. Se elige simétricamente una trayectoria derecha hacia $n$ desde una partida máxima. Los caminos extremos a puntas dadas existen porque el mínimo y el máximo en cada corte de dos óptimas dan óptimas. En efecto se intercambian en los encuentros, conservando la suma, y no pueden cruzarse sin encuentro.

Toda óptima de la familia está entre las dos elegidas. Si pasara a izquierda de la primera, antes y después de esa excursión se encontraría con ella, posiblemente en los extremos. El arco entre encuentros es óptimo a puntas fijas y sustituirlo contradice la elección más a izquierda. Lo mismo a derecha. Se incluyen ambas caras de cada salto. Las dos extremas usan una marca común, de modo que a su salida están en el mismo sitio. Allí están por tanto todas las óptimas. Ninguna pudo omitir esa marca, pues habría esperado en ese mismo sitio dejando de cobrar uno.


Usaremos el siguiente criterio. Sea $Y$ el máximo de $Z$ sobre todas las listas a $J$ con partidas en $I$ para semilla y partidas arbitrarias para la recta exacta. Para $D>0$ escribimos $p(t)=\mathbb P(Y>tD)$. Si se cumple
$$
              p(A)\le e^{-3l},\qquad
              p(A+1)\ge e^{-C_0l},\qquad l\ge1 ,
 \tag{1097}
$$
hay $N$ entero según $C_0$ tal que con $\sigma=1/N$, para algún $t=A+j/N$ con $1\le j\le N$,
$$
                         p(t-\sigma)^2\le p(t)/4 .
 \tag{1098}
$$
De otro modo $4p(A+1)\le(4p(A))^{2^N}$, contradicción para $N$ grande. Por el producto de certificados disjuntos de 086 §6, la probabilidad de que dos listas disjuntas superen $(t-\sigma)D$ es a lo sumo $p(t-\sigma)^2$. Cada lista se certifica por sus marcas usadas, incluidos los saltos de premio cero. Las demás se pueden omitir. Basta agotar cajas crecientes. Así con probabilidad $\ge3p(t)/4$ hay un éxito sobre $tD$ y no hay dos éxitos disjuntos sobre $(t-\sigma)D$.

## 3. El máximo y su oscilación a dos puntas

En esta sección $n\le W(d_*T)$ y $T$ es grande. Sean $m=\Psi$, $l=\lceil R m\rceil$, $R$ grande fijo, $b=B_{T/l}$, $D=M(l)$ y $w=W(l)$, de manera que $n\le W(m)\le w$. Elegimos $R$ después de fijar las constantes de (1097) y al final $d_*$ pequeño.


Para $A$ fijo suficientemente grande se tiene (1097) para los dos máximos. Para el techo basta (1075) a duración por pieza $T/l$, con $\le l+2$ celdas de llegada y nivel $A l$. Para el piso basta (1015) a nivel $A+2$ en la única pareja $(a,0)$. De nuevo usamos constantes comunes al elegir $C_0,N,\sigma$.

Afirmamos para cada experimento por separado que, salvo fallo de probabilidad $\le e^{-C_0l}/8$, los máximos **individuales** de las consultas que definen $Y$ son finitos y su oscilación conjunta es $\le\sigma D/4$. En la recta basta (1024) a edad $T$. Para $n\ge1$, el coste a tolerancia $\epsilon D$ es
$$
    C\exp\{-d_\epsilon l\min(w/n,b)\}
       \le C\exp\{-d'_\epsilon l\min(R^{1-2\Theta},b)\}.
 \tag{1099}
$$
Primero se toma $R$ grande, después $d_*$ pequeño. La estimación vale a cualquier precio de un compacto ampliado.

Para la semilla comenzamos con la variación respecto del destino $y$, uniforme en la partida $i$. Ampliamos $I,J$ en dos sitios a ambos lados. Para $l'=L l$ con $L$ fijo grande, $b'=B_{T/l'}$, $w'=W(l')$, $D'=M(l')$, usamos (1073) y (1074) centrados transversalmente en $-cT$ con radio $8w'$ y duración completa. Así, fuera de fallo de probabilidad $\le C e^{-c_1 l'}$, tenemos el techo $C_1D'$ en todas las ofertas sin entrada hacia los destinos ampliados y el piso $-C_1D'$ en todas las parejas de esa ventana mayor con acceso garantizado.


Usemos las pendientes $q_\pm=q\pm K/b'$ con $K>2C_1+2$. En cada $y$ ampliado todos los orígenes del máximo afín a $q_+$ quedan a izquierda de $I$ ampliado. En efecto en la oferta $Z^*(i,y)+(K/b')(y-i)$ basta comparar todo origen $i\ge a-2$ con la fila más próxima a $a-3w'$. Se gana al menos $K w'/b'=K D'$ a cambio de a lo sumo $2C_1D'$. Análogamente para $q_-$ se compara con la fila próxima a $a+4w'$. Tomamos $d_*$ pequeño para que los precios estén en el compacto ampliado y los redondeos sean admisibles.

Por el cruce de caminos la diferencia $H(i,y_2)-H(i,y_1)$ con $y_2>y_1$ está entre los incrementos de altura afín a $q_+$ y a $q_-$, para toda partida ampliada. Para el techo se toma una ganadora a $q_-$ hacia $y_1$ y se cruza con la conexión desde $i$ hacia $y_2$. Para el piso se cruza una ganadora de $q_+$ hacia $y_2$ con la conexión desde $i$ hacia $y_1$. Al compensar a $q$ se paga a lo sumo
$$
                  K(n+4)/b'\le C_{K,L} D(n+4)/w .
$$
Por (1087), $w/(n+4)\ge c R^{1-2\Theta}$, pues $L_T\ge1$. Así esta pérdida y la oscilación de las rectas compensadas por (1099) se hacen menores que $\epsilon D$ cada una. En (1099) se reemplaza $n$ por $n+4$, lo que también trata $n=0$. Elegimos $L$ grande según $C_0$ antes de $K,R$ y el umbral de $T$.


Para la variación en la otra punta, en el mismo orden temporal sea $H^\dagger$ el núcleo que permite saltar desde la columna que suena en vez de hacia ella, conservando el cobro propio. Es el traspuesto del núcleo clásico en el orden temporal inverso. En los mismos relojes sin inversión,
$$
 H^\dagger(i,y)\le\max_{|z-y|\le1}H(i,z),\qquad
 H(i,y)\le\max_{|k-i|\le1}H^\dagger(k,y).
 \tag{1100}
$$
Una lista adjunta no vacía tiene primera columna $i$ y última columna vecina o igual a $y$. La misma palabra ordinaria hasta esa última columna cobra las coincidencias sucesivas y cambia el cobro posible al final por uno al comienzo. En la otra dirección se empieza en la primera columna de la palabra ordinaria y se cobra una unidad al final. La lista vacía no cambia.

Aplicando el control de variación anterior a precio $-q$, con los papeles de $I,J$ intercambiados y las fechas invertidas, se controla la oscilación en $i$ del adjunto compensado, en las parejas ampliadas. El redondeo de $cT$ puede elegirse simétrico. Por (1100) ambos núcleos difieren en $I\times J$ a lo sumo en $2\epsilon D+|q|$, usando variación de destino en uno y de partida en el otro. Así la oscilación en ambas puntas de $Z^*$ queda bajo $8\epsilon D+2|q|$. Tomando $\epsilon$ pequeño según $\sigma$, y las constantes anteriores en su orden para que la suma de los fallos cueste $\le e^{-C_0l}/8$, queda probada la afirmación.


## 4. Encuentro en el suceso alto

En el éxito de §2 sin el fallo de §3 cada consulta individual del experimento correspondiente tiene máximo $>(t-\sigma/4)D$. Todas sus listas con pérdida $\le\sigma D/4$ superan el nivel de exclusión de (1098), por lo que cada par de ellas usa una marca común. Por §2 hay una marca universal para las óptimas. Esto da el piso de (1095) en semilla y recta a $n\le W(d_* T)$.

Para las demás entradas usaremos, en el experimento de la recta, una misma condición exterior adicional. Por (1075) con $l$ bloques, excepto con probabilidad $\le e^{-C_0l}/8$,
$$
        Z\le C_2 D-k |i-a|/b
        \qquad\text{para toda lista de }i\text{ hacia }J,
 \tag{1101}
$$
pues el diámetro cubre $|i-a|-n-1$ y $w/b=D$. Ajustamos $C_2$ según $C_0$ antes de $R$. Consideremos simultáneamente todos los datos que satisfacen
$$
                   |S_i|\le\gamma(D+|i-a|/b).
 \tag{1102}
$$
Para $\gamma\le k/2$, $\gamma\le1$, las ofertas no negativas, con cualquiera de las entradas incluida la recta, tienen $|i-a|\le C_3 w$ por (1101). Fijamos $\gamma$ de modo que $\gamma(1+C_3)\le\sigma/8$. En particular las ganadoras afines pierden a lo sumo $\sigma D/8$ al añadir cualquier entrada permitida. Las listas a pérdida $\le\sigma D/4$ siguen con oferta positiva y al retirar la entrada se les quita a lo sumo $\sigma D/8$ del premio. Todas, simultáneamente, superan $(t-\sigma)D$ de premio $Z$. Se aplican (1098) y §2 a la familia entera.


La probabilidad del evento de los relojes es $\ge p(t)/2$. Por (1024) aplicado en los radios $2^j w$ desde $j=0$ como en (1078), la probabilidad del fallo de (1102) es $\le C_\gamma e^{-c_\gamma l}$. Se puede hacer menor que $1/2$ eligiendo $R$ grande. Esto da el piso promediado y también el piso a entrada fija bajo (1102). Usamos aquí $D\ge D_n$ por (620), pues $M(m)=Th_{T/m}U(q,h_{T/m})$ es creciente.

## 5. Ventanas de tamaño lineal o mayor

Supongamos $n>W(d_* T)$ o $T$ acotado por el umbral anterior. Sea $r=\lceil K(T+n)\rceil$ con $K$ fijo grande. Daremos dos construcciones con coste, en logaritmo negativo de probabilidad, a lo sumo
$$
                       1.2\,r\log(r/T) .
 \tag{1103}
$$
Las constantes se aseguran subiendo $K$ independientemente de $n,T$. En semilla se trabaja con premios físicos. En partida libre, inicialmente con la recta, se trabaja con el premio $Z+Tv(q)$.

**Semilla.** En el primer cuarto de la duración pedimos poder ir desde cualquier $i\in I$ hasta el sitio $a+n$. Basta una cadena de $n$ saltos de izquierda a derecha, usando cada partida su sufijo correspondiente. En el segundo cuarto se cobran $r$ marcas en $a+n$. En el tercero se salta por el camino directo hasta cero y en el último se recorre $J$ en orden creciente. Cada destino usa el prefijo que corresponda y espera. Se logran simultáneamente todos los premios $\ge r$.


**Partida libre.** Sea $b_*=\max(1,|q|)$. En la primera mitad se exige hacia cero la lista de $r$ permanencias o $r$ saltos de 150 §3 con premio corregido $b_* r$. En la segunda mitad se recorre $J$ como en la construcción anterior. Se logra simultáneamente al menos $b_*(r-n)$.

En ambos casos para pedir en un cuarto $s$ marcas ordenadas en columnas prefijadas basta dividirlo en $s$ partes iguales y pedir una en cada una. El coste es $\le s(C+\log^+(s/T))$ y es cero para una lista vacía. La suma salvo las $r$ marcas principales cuesta $\le C(T+n)(1+\log(r/T))$, que da (1103). No hay que imponer silencio a los demás relojes.

En el cono de todas las llegadas excluimos listas de longitud $>10r$. Excluimos también la existencia de dos listas disjuntas con premios por encima de $0.8r$ en semilla o $0.8 b_* r$ en la recta, en las consultas consideradas. El primer fallo por el cono y el segundo por el producto de §2 aplicado al mero largo de lista tienen suma a lo sumo
$$
       (n+1)\left(\frac{3\mathrm e T}{10r}\right)^{10r}
          +(n+1)^2\left(\frac{3\mathrm e T}{0.8r}\right)^{1.6r}.
$$
Tomamos $K$ grande para que esto cueste en probabilidad menos de la mitad del piso de (1103), usando $r/T\ge K$. Se conservan ambas condiciones con los éxitos prescritos en cada experimento.


En partida libre se admiten simultáneamente las entradas con $|S_i|\le r/32$ para $|i-a|\le12r$. Toda partida viable está en ese intervalo en el éxito del cono. La condición tiene probabilidad $\ge1/2$ por (1024) si $K$ es grande. Aun al comparar dos entradas, el coste adicional de quitar un perfil en una oferta y ponerlo en otra no supera $r/16$. Por tanto las rutas a pérdida $\le d D_n$ superan el umbral de exclusión en cada experimento para $d$ fijo pequeño. Aplicamos §2 y usamos $r\log(r/T)\le C\Psi$ en los casos considerados. Estos son los pisos restantes de (1095).

## 6. El techo

Si dos óptimas como en $\mathcal C$ coinciden en una misma cara, una de ellas tiene diámetro transversal $\ge n/2$. Para $n\le W(d_*T)$ basta (1074) y 148 §5 a escala $\epsilon_0\Psi$ para cada una de las dos consultas, con $\epsilon_0>0$ fijo pequeño, igual que en (1091). Se amplía el radio por el redondeo en las dos consultas de semilla. Se aumenta el prefactor para los $\Psi$ acotados. Para distancias de orden $T$ con $T$ grande usamos la escala $\epsilon_0 d_* T$. Para $n>A_1 T$ con $A_1$ fijo grande, se necesita una lista de al menos $n/2-T$ saltos en alguno de los dos conos, de coste en probabilidad $\le C e^{-d' n(1+\log(n/T))}$. Los restantes casos acotados se cubren por la cota uno.

También la probabilidad de (1096) con todos los accesos está entre los dos extremos de (1095). En efecto, bajo (1096) las dos consultas cruzadas desde $a$ hacia $n$ y desde $a+n$ hacia cero tienen suma igual a la de las dos directas. Al intercambiar sus sufijos en un encuentro quedan dos óptimas de las directas que pasan por la misma posición. Esto implica $\mathcal C$.
