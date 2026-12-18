# De las masas de barreras a las espigas a escala finita

Propuesta de prueba condicional, 15 de diciembre de 2026. Lectura independiente del agente interno «lector_integral». Las líneas de los originales y las versiones se precisan al final. Este informe se limita al paso terminal del [programa cuantitativo](../alternativas/programa_cuantitativo.md#L14). La estimación inicial de masas queda como hipótesis. La prueba nueva, en particular la reconstrucción simultánea del perfil, merece revisión adversarial.

## 1. Enunciados y alcance

Trabajo a precio determinista $r$ en un compacto interior, con constantes uniformes allí y en ampliaciones compactas interiores cuando se indiquen. Pongo
$$
 B=T^{1/3},\qquad N=B^2,\qquad L_T=(\log T)^{1/5},\qquad
 c=v'(r),\qquad
 \sigma^3=v''(r)\chi(r)^2/2,\qquad \tau=2\sigma^2/\chi(r).
$$
Entre los tiempos 0 y 1 los dos núcleos son
$$
 A(x;y)=\frac{H_{0,T}(i,j)+r(j-i)-Tv(r)}{\sigma B},
 \qquad i=\lfloor\tau N x\rfloor,\quad j=\lfloor cT+\tau N y\rfloor,
 \qquad R(x;y)=\mathcal L(x,0;y,1).
$$
$A$ usa los relojes ordinarios y vale $-\infty$ sin acceso. $A^+$ cambia $H$ por $H^+=\max(H,0)$ **antes** del centrado. $\widetilde A$ es la sección a tiempos 0 y 1 de la interpolación del original 61, líneas 52–65. Ambas fechas son vértices temporales de esa malla. No se presupone ningún acoplamiento de $A$ con $R$.

Para $P=A,R$ sea $Ph(y)=\sup_x(h(x)+P(x;y))$, con el mismo símbolo para su acción sobre espigas. Sea $\mu$ la medida de $h=z+\beta$ con $dz$ Lebesgue y $\beta$ browniano bilateral de varianza 2 anclado en cero, independiente del núcleo. Uso exactamente la hipótesis siguiente.

**Hipótesis K.** Para alguna $\zeta>0$ y todo $T$ grande,
$$
 \left|\int \mu(dh)\,\mathbf1_{\{h\ge F\}}
       [\mathbb P(Ah\le G)-\mathbb P(Rh\le G)]\right|
 \le C T^{-\zeta}.
 \tag{K}
$$
Aquí $F,-G$ son finitas en sendas listas finitas no vacías, valen $-\infty$ en el resto y sus coordenadas y alturas activas están en $[-T^\zeta,T^\zeta]$. La constante es independiente de la cardinalidad. Si la comparación termina con $K_1(R;-G,-F)$, la inversión de la referencia con el nivel completo da la forma escrita. Para OSBD el supremo sobre la entrada continua puede no alcanzarse en una celda semiabierta. Por el cono finito hacia cada destino basta tomar supremos sobre las clausuras de las celdas de entrada, conservando en cada una el premio de esa celda. Así hay medibilidad y finitud. Para acotar la longitud de niveles en (K) basta una restricción en la entrada y un competidor vertical hacia una de las salidas, a un $T$ dado. La referencia admite el mismo control por (Global).

Sea $f$ activa en $m\ge1$ puntos $x_i$ de alturas $f_i$, con $|x_i|,|f_i|\le D$ fijo. Las espigas y las consultas pueden variar determinísticamente. No pido separación mínima. El máximo de las alturas resuelve las repeticiones. Denoto por $Y_P=Pf$ la salida de la lista. Para $A^+,\widetilde A$ uso la misma operación sobre el respectivo núcleo.

**Consecuencias condicionales de (K).** Salvo donde se explicita un rango mayor, $m$ está acotado por una constante fija. Las cotas son uniformes en las listas indicadas, con constantes que pueden depender de las ventanas, el compacto de precios y los órdenes fijos. El supremo sobre listas, precios y fases es exterior.

**1. Leyes en dimensión finita.** Para $q$ fijo y destinos $|y_j|\le D'$,
$$
 \sup_{\mathbf b\in\mathbb R^q}
 \left|\mathbb P\{Y_{A^+}(y_j)\le b_j,\ 1\le j\le q\}
       -\mathbb P\{Y_R(y_j)\le b_j,\ 1\le j\le q\}\right|
 \le C e^{-d L_T}.
 \tag{E1}
$$
La misma cota vale para $A$ y $\widetilde A$. En valores reales también vale en distancia de Wasserstein de cada orden fijo $p\ge1$ para el vector, con otras constantes. En particular la semilla con su dirección efectiva tiene error de Kolmogórov $\le C e^{-d L_T}$ respecto de Tracy–Widom GUE.

**2. Perfil de una transición.** Para $p\ge1$ fijo,
$$
 W_p\big(\operatorname{Ley}Y_{\widetilde A},\operatorname{Ley}Y_R\big)
 \le C_p(\log T)^{-1/2}.
 \tag{E2}
$$
Vale en la norma uniforme sobre cualquier compacto fijo de la salida, y también en $C_{\rm loc}$ con distancia
$$
 d_*(a,b)=\sum_{k\ge1}2^{-k}\min(1,\|a-b\|_{[-k,k]}).
$$
La prueba construye un acoplamiento con el mismo costo para $A^+$ sin interpolar, entendido como estimación del supremo. También se admite interpolar sólo la salida sobre las filas físicas. En cada compacto fijo se puede condicionar el crudo al acceso simultáneo. Con valor $-\infty$ y sin condicionar, un fallo de acceso se incluye en la probabilidad de error, pues no tiene costo finito en norma uniforme.

**3. Cardinalidad creciente.** Para cada $p$ la cota (E2) es uniforme incluso si $m\le c_p\log T/(\log\log T)^2$. Para $m$ arbitrario finito con el mismo $D$ se obtiene $C_p(\log\log T)^{3/2}/\sqrt{\log T}$ por reducción de la lista. En particular no hace falta una hipótesis de uniformidad geométrica en la separación de las espigas.

La prueba usa una barrera con puntas de raíz cuadrada en la entrada. La medida de los condicionamientos se calcula con el nivel absoluto. Para (E2) hay una dificultad adicional. Comparar todos los rectángulos de una malla y multiplicar su número por el error de (E1) desperdiciaría la precisión de (K). Comparo primero los perfiles con entrada condicionada. En la sección 6 doy un argumento mediante interpolación diádica y las desigualdades de Bonferroni que conserva el orden $1/\sqrt{\log T}$.

Las conclusiones son sobre la ley de la transición para **cada dato inicial**. No identifican a esa velocidad la ley conjunta de los operadores para varios datos en los mismos relojes ni la del paisaje. No uso una tasa de convergencia de OSBD al paisaje, (Paisaje) cualitativo, JP8 ni una regularidad Hölder de $v''$ o $\chi$.

## 2. Geometría que se puede exigir antes del límite

Fijo $u_0$ grande y $0<\alpha$ pequeño, ambos constantes. En lo que sigue
$$
 u_0\le u\le\alpha L_T,\quad
 \Delta=2^{-\lceil u/\log 2\rceil}\in(e^{-u}/2,e^{-u}],
 \qquad b_u(s)=\sqrt{us}+us\quad(s\ge0).
$$
La constante $\alpha$ se elige sólo según el control del equilibrio. Para cada $u$ determinista del rango, salvo probabilidad $C e^{-d u}$ en cada ley, valen simultáneamente
$$
 \begin{aligned}
 P(x;y)&\le C u-k|x| &&(x\in\mathbb R,\ |y|\le 2u),\\
 |P(x;y)|&\le C u^2 &&(|x|,|y|\le 2u),\\
 |P(x;y)-P(x';y')|
   &\le C b_u(s\vee\Delta)
   &&(|x|,|x'|,|y|,|y'|\le 2u),\\
 s&=\max(|x-x'|,|y-y'|),\qquad P=A,R,\quad k>0 .
 \end{aligned}
 \tag{G}
$$
Para $A$ la segunda línea incluye el acceso. Sólo en las ventanas de acceso se podrá pasar a $A^+$. Aumentar el 2 por una constante fija sólo cambia constantes. Probaré (G) porque una cota de momentos en una caja fija, sin más cálculo, no justificaría los costos al elegir los niveles de entrada.

### 2.1. Exceso y ventanas de equilibrio de OSBD

Por (CU) y (Unidades) en 55 y 61, los $B_T(z),R_T(z)$ del manuscrito son comparables con $B,N$ uniformemente en los precios $z$ de una ampliación compacta interior. Con $c_z=v'(z)$ escribo
$$
 Z_z(i,j)=H_{0,T}(i,j)+z(j-i)-Tv(z),\qquad
 U^z(i,t)=h_i^z(t)+zi-tv(z)
$$
para un equilibrio ordinario iniciado independientemente de la losa. Cada uso de $U^z$ se hace en una sola evolución, también al comparar los dos cortes.

Por (Exceso-total) de 25, líneas 3–35, con la **salida** en una celda prescrita y origen libre, todo camino de duración completa satisface
$$
 Z_z(i,j)/B\le C l-k_0 |j-i-c_zT|/N
 \tag{G1}
$$
salvo probabilidad $C e^{-d l}$ para $l\ge1$, con $k_0>0$ uniforme. Para una trayectoria se usa su premio en el lugar de $H$. El descuento también cubre la oscilación transversal completa dividida por $N$. En efecto en 24, líneas 7–19 y 45–64, el descuento vale a cualquier corte y admite las dos caras de una marca. El primer corte al sobrepasar un umbral en 25 cobra la marca en la pieza ya explorada, también al leer desde la salida. Las listas de cobros de piezas distintas son disjuntas. La suma de las cotas del primer paso sobre la siguiente celda es $\le1/2$ tras fijar el umbral. Así se obtiene la exponencial por (BK). El cambio de precio $\pm b/B_T(z)$ aplicado al sufijo que paga el desvío deja sólo una constante por la identidad del reloj. Sumar sobre las $O(1+l')$ celdas intermedias de un desvío en $[l',l'+1)$ conserva una exponencial. La conversión a (G1) sólo cambia constantes. Los premios inaccesibles conservan el valor $-\infty$.

Para $z=r$ se cubren las salidas $|y|\le 2u$ por $O(1+u)$ celdas. Tomar $l=u$ y usar $|j-i-cT|\ge \tau N|x-y|-2$ da la primera línea de (G). La unión también sirve en toda ventana de radio $C u N$ con $C$ fijo, en la orientación y el precio requeridos. En las ventanas $|i|,|j-cT|\le C uN$ alguna falta de acceso cuesta $\le C e^{-dT}$ por 01, líneas 7–15. Los desplazamientos sobre $T$ aún están en un compacto de $(0,1)$ y la unión es polinómica. El argumento vale asimismo bajo reflexión. Para los momentos en radio fijo, el fallo con piso cuesta a lo sumo $C_D T$ antes de dividir en altura. Son las cotas de 23, líneas 51–72, y 61, líneas 37–48.

El insumo cuantitativo que permite ir más allá de momentos a orden fijo es (Perfil-normal), 53, líneas 4–19. Para toda fila ancla determinista $i$, $t=0,T$, $M\ge T^{1/2}$ entero y $\lambda\ge2$,
$$
 \mathbb P\left\{\max_{|l|\le M}
   |U^z(i+l,t)-U^z(i,t)|>\lambda\sqrt M\right\}
 \le C e^{-d\lambda^2}+C e^{-d_0 L_T}.
 \tag{G2}
$$
Se aplica la distancia acotada Lipschitz en $[-1,1]$ al supremo en módulo, pasando de cero a uno linealmente en $[\lambda-1,\lambda]$. Se usa la reflexión browniana, $\sup\chi<\infty$ y $L_M\ge c_0 L_T$. Por estacionariedad espacial y temporal vale en ambos cortes con idénticas constantes. No se condiciona en que un camino haya usado la fila ancla.

### 2.2. Un tránsito por abajo y todos los orígenes

Doy el refuerzo de (Origen-E) necesario aquí. Para una salida fija $j$ a precio $z$ y $i_0=j-\lfloor c_z T\rfloor$,
$$
 X_j=U^z(j,T)-U^z(i_0,0)
    =\max_i\{U^z(i,0)-U^z(i_0,0)+Z_z(i,j)\}.
$$
Con excepción de probabilidad $C e^{-du}$,
$$
 X_j\ge -C u B,\qquad
 |i-i_0|\le C_* u N\quad\text{para todo origen óptimo}.
 \tag{G3}
$$

Para la primera afirmación, (Puente-E) de 61 en un radio **fijo** y el acceso dan con probabilidad al menos $3/4$ un camino de $i_0$ a $j$ con $Z_z\ge-C_0 B$. Por (G1) con descuento por oscilación, eligiendo $C_1$ grande los caminos con ese premio que salen de la franja de radio $C_1N$ alrededor de la característica hacia $j$ cuestan a lo sumo $1/4$. Queda probabilidad al menos $1/2$ de una conexión comprobable dentro de la franja. Los destinos son enteros y la franja usa las filas de cobro, con margen de una fila para ambas caras.

Trasladar las dos filas, junto con su franja, por $a\lceil(4C_1+10)N\rceil$ para $a=0,\ldots,\lceil u\rceil-1$ da ensayos independientes en franjas disjuntas de los mismos relojes. Al menos uno sirve salvo costo $2^{-\lceil u\rceil}$. Al mismo tiempo pedimos (G2) en radio $C_2 uN$ redondeado hacia arriba, alrededor de $i_0$ al inicio y de $j$ al final, con $\lambda=C_3\sqrt u$. Salvo costo $C e^{-du}$ las dos variaciones máximas cuestan $C u B$ cada una. Para la pareja trasladada $i',j'$ que sirve,
$$
 X_j\ge U^z(j,T)-U^z(j',T)+Z_z(i',j')
                      +U^z(i',0)-U^z(i_0,0).
$$
Así se obtiene el piso. La independencia se requirió sólo entre las pruebas de conexión. Es la idea de réplicas de 19, líneas 47–55, usando aquí una cantidad variable y sin hacer crecer las constantes de momentos.

Para el radio, el cono desde $j$ limita a $3T$ la distancia a $i_0$ salvo costo exponencial en $T$. En cada corona de radios $aN,2aN$, $a=2^l C_*u$ hasta ese tope, (G2) desde $i_0$ da
$$
 |U^z(i,0)-U^z(i_0,0)|\le (k_0/2)a B
$$
salvo $C e^{-d a}+C e^{-d_0 L_T}$, tomando $\lambda=c_1\sqrt a$ con $c_1>0$ suficientemente pequeño y luego $C_*$ grande. Hay $O(1+\log T)$ coronas. La suma de los segundos costos es $\le C e^{-d_0 L_T/2}$ para $T$ grande. Por (G1) con $l=u$, todo candidato de allí da a lo sumo $[Cu-(k_0/2)a+O(1/N)]B$. Se elige $C_*$ después del piso para que esto sea estrictamente menor. Esto prueba (G3).

### 2.3. Comparación en las dos orientaciones

A las ventanas $|i|,|j-cT|\le C_4 uN$ se aplica la comparación de 60, líneas 104–117 y 121–143, con
$$
 z_\pm=r\pm A_0u/B .
$$
El radio $C_4$ cubre las conversiones por $\tau$ y los vecinos para reflejar. En los relojes reflejados las posiciones de entrada están en torno a $-cT$ y las de salida en torno a cero. Basta trasladar ambas por el mismo entero próximo a $cT$ y ampliar en dos filas. $A_0$ se fija según $C_4,C_*$ y el piso de (CU), antes de tomar $T$ grande, de modo que $|c_{z_\pm}-c|T\ge d A_0 uN$ y $d A_0>2C_4+C_*+10$. El signo es el del cambio de precio.

En cada orientación y a cada precio se elige el origen mínimo del equilibrio por salida. Estos orígenes son no decrecientes. Una inversión permitiría intercambiar colas por 01, línea 22, y dar un óptimo de origen menor en la primera salida. Basta por ello (G3) en los dos extremos. En la orientación directa todos los elegidos a $z_-$ quedan a la derecha de toda la ventana de entrada y los de $z_+$ a la izquierda, a distancia a lo sumo $C_5 uN$. En la reflejada vale la misma conclusión en sus propias ventanas. Podemos dar margen de varias filas en todos los órdenes estrictos.

Para el precio de esas familias, en cada orientación tomamos el tránsito de una salida extrema y retiramos las dos oscilaciones en radios $C_6 u N$ por (G2) en ambos cortes. Los centros de los radios son esa salida y su $i_0$. Resulta simultáneamente $Z_z\ge-C u B$ en los caminos elegidos. Al volver a $r$ usamos
$$
 Z_r=Z_z-(z-r)(j-i-cT)+T[v(z)-v(r)-(z-r)c].
$$
El último término es no negativo y el anterior cuesta a lo sumo $Cu^2 B$. Para cada $j$ hay pues una trayectoria $i'(j)\to j$ desde la derecha, y para cada $i$ se obtiene en sentido inverso una trayectoria desde $i$ a $j'(i)$ a la derecha de la ventana de salidas. Para esta última se usa $z_+$ reflejado hacia $-i$. Si el origen reflejado es $l$, la primera marca se cobra en $l$ o $l+1$ y la última en $-i$. La lista es no vacía porque el avance es de orden $T$. Al invertir y negar las filas termina en $-l$ o $-l-1$. Se completan permanencias y el costo en el centrado es a lo sumo $|r|$. Los dos caminos se cruzan. Por ello
$$
 Z_r(i,j)\ge -C u^2 B-Z_r(i'(j),j'(i)).
$$
(G1) en todas las celdas de salida del radio ampliado $C_7 uN$ paga el último término sin condicionar en los elegidos. Combinando con el exceso se obtiene la segunda línea de (G). No se ha usado (Puente-E) con constantes en una ventana creciente.

Para $j_1<j_2$ el cruce con los dos equilibrios da
$$
 h^{z_+}_{j_2}(T)-h^{z_+}_{j_1}(T)
 \le H_{0,T}(i,j_2)-H_{0,T}(i,j_1)
 \le h^{z_-}_{j_2}(T)-h^{z_-}_{j_1}(T).
$$
En el mayorante se cruza el óptimo de la semilla hacia $j_2$ con el de $z_-$ hacia $j_1$. En el minorante se usa el de $z_+$ hacia $j_2$. El cambio de centrado cuesta tras dividir por $B$ a lo sumo $C u |j_2-j_1|/N$.

Para cada paso diádico $s$ desde $\Delta$ hasta uno comparable con $C_8 u$, se cubre la ventana por $O(1+u/s)$ intervalos solapados de radio $C_9 sN$ redondeado, de modo que cada par de filas a distancia $\le C(1+sN)$ esté en un mismo intervalo. Se aplica (G2) con $\lambda=C_{10}\sqrt u$, pues $\Delta N\gg T^{1/2}$. Hay en total $\le C u^2 e^u$ peticiones. Se elige $C_{10}$ grande y $\alpha<d_0/4$ para que la unión cueste $\le C e^{-d u}$. En cada paso queda $C b_u(s)$ para la variación de salida. Esto cubre incluso una sola fila vecina usando $s=\Delta$.

Para cambiar la entrada se usa la igualdad de las dos listas de 60, líneas 158–166, o 23, líneas 89–100,
$$
 \max(H(i,j),H(i,j-1))=\max(H'(-j,-i),H'(-j,-i-1)).
$$
Las primeras opciones tienen idéntico avance. Reemplazar por el máximo y volver cuesta en cada lado a lo sumo la oscilación de salida a una fila más $|r|/(\sigma B)$. Por tanto el costo queda absorbido en $C b_u(\Delta)$. La variación de la entrada se controla por la de la salida reflejada. Al pasar a argumentos reales una diferencia de $s$ cambia la fila en $\le 1+\tau Ns$. Esto prueba (G) para $A$. Los equilibrios auxiliares sólo se usaron para acotar fallos de sucesos del campo.

### 2.4. Referencia

En la normalización de 73, línea 5, $K_R(x,y)=R(x;y)+(x-y)^2$ es estacionario bajo traslaciones en ambas coordenadas. Por [DOV, versión 7, proposición 10.6](https://arxiv.org/pdf/1812.00309v7#page=58) el supremo en módulo en un cuadrado unidad tiene cola $\le C e^{-d l^{3/2}}$ a nivel $l\ge1$. En los cuadrados de vértice entero $(i,j)$ que pueden tocar $|y|\le 2u$ se pide ese supremo $\le u+|i-j|$. La suma de fallos es $\le C e^{-d u}$ y la parábola da las dos primeras cotas de (G).

Para las aristas espaciales de longitud $s$ a tiempos fijos uso la [cota (104) de DOV](https://arxiv.org/pdf/1812.00309v7#page=57) para $K_R$, con cola $\le C e^{-d l^2}$ al nivel $l\sqrt{s}$. En un cuadrado de lado $C u$ cubriendo la ventana se piden en el nivel diádico $k$ las aristas a nivel $l=C'\sqrt{u+k}$. La suma sobre $O(4^k)$ aristas y todos los niveles cuesta $\le C e^{-d u}$. Enlazando dos puntos desde el primer paso comparable a su distancia, la suma de los controles desde el nivel $k$ es $\le C\sqrt{u+k}\sqrt{u2^{-k}}$. Para distancias menores que $\Delta$ se empieza en el paso comparable con $\Delta$. En ambos casos el primer índice es $O(u)$, y la contribución de la parábola es $\le C u s$ para distancia $s$. Se obtiene (G). Este cálculo usa sólo la geometría de la referencia independiente.

## 3. Una entrada de probabilidad calculable que reproduce las espigas

Fijo $u\ge u_0(D)$, con $u\le\alpha L_T$. Sean $a_i$ los puntos de $\Delta\mathbb Z$ más próximos a $x_i$, eligiendo el inferior en empate. La malla de entrada $\mathcal M$ contiene $0$, los extremos $-J,J$ con $J=\lceil u\rceil$, todos los $a_i$ y todos los $a_i\pm2^k\Delta$ con $k\ge0$ que caigan en $[-J,J]$. Se eliminan repeticiones y se ordena. Sus intervalos de longitudes $l$ satisfacen
$$
 |\mathcal M|\le C m u,\qquad l\ge\Delta,\qquad \sum l=2J.
$$
Uso una constante fija $M$ grande y la función
$$
 g_*(x)=\max_{1\le i\le m}\{f_i-M b_u(|x-a_i|)\}.
$$
El evento de entrada es
$$
 E=\bigcap_{w\in\mathcal M}
       \{g_*(w)\le h(w)<g_*(w)+\sqrt\Delta\},
 \qquad p_E=\mu(E).
 \tag{Caja}
$$
Todos los niveles de (Caja) están en $[-Cu^2,Cu^2]$. Basta que la función valga al menos $f_i$ en $a_i$.

### 3.1. Masa con nivel Lebesgue

En las variables $h(w)$, la densidad es un factor
$$
 (4\pi l)^{-1/2}\exp[-(h(w')-h(w))^2/(4l)]
$$
por cada intervalo $[w,w']$, sin factor adicional en cero. Las dos ramas independientes y la coordenada Lebesgue dan esta fórmula también en los intervalos negativos. Como $b_u$ es subaditiva, cada diferencia de $g_*$ cuesta a lo sumo $M b_u(l)$. En $E$ el cambio adicional es a lo sumo $\sqrt\Delta\le\sqrt l$. Luego cada exponente en valor absoluto es $\le C_M(u+u^2 l)$. Integrar en los intervalos verticales de ancho $\sqrt\Delta$ cuesta en logaritmo $O(u)$ por nodo, incluyendo los factores de normalización porque $l\le 2J$. Sumando obtengo
$$
 e^{-C(m u^2+u^3)}\le p_E\le\sqrt\Delta .
 \tag{M}
$$
La segunda desigualdad usa únicamente la condición en cero. La primera no tiene un costo por la inversa de la menor separación original.

### 3.2. Comparación en toda la ventana

En la ley $\mu(\cdot\cap E)/p_E$, sorteada independientemente de cada núcleo, escribo $V_P=Ph$. Se cumple
$$
 \mathbb P_E^P\left\{
   \sup_{|y|\le u}|V_P(y)-Y_P(y)|>C b_u(\Delta)
                 \ \text{o falla (G)}\right\}
 \le C(1+m u)e^{-d u},\qquad P=A,R .
 \tag{C}
$$
Se incluye el fallo de acceso en el suceso de error y se puede poner $Y_{A^+}$ en la estimación. También se puede poner $Y_{\widetilde A}$. El paso de la interpolación es $\le 2T^{-1/10}<\Delta$ a $T$ grande y a tiempos cero y uno sólo interpola espacialmente. Todos los vértices tocados están en la ventana ampliada de (G). El máximo sobre espigas conserva una cota simultánea del error. La misma razón sirve para la interpolación de la salida sobre las filas.

Para comprobar (C), **dados los valores en los nodos**, entre dos nodos consecutivos quedan puentes de un browniano de varianza 2 por unidad, y más allá de cada extremo un browniano nuevo desde el valor allí. Esto sigue de las densidades de incremento a ambos lados del cero. La condición en los nodos no afecta estas leyes. Por reflexión, salvo costo $C m u e^{-d u}$ todos los puentes están a distancia $\le\sqrt{u l}$ de sus cuerdas en el intervalo correspondiente. Dado $x$ en un intervalo de longitud $l$ y $d_i=|x-a_i|$, los dos extremos están a distancia al menos $d_i/2$ de $a_i$ si $d_i>\Delta$. En todos los casos $l\le d_i\vee\Delta$. En efecto las potencias de dos desde $a_i$ en ese lado lo garantizan incluso en el intervalo que corta la frontera. Agregar los demás nodos sólo subdivide.

En cada extremo $w$ se tiene por tanto
$$
 b_u(|w-a_i|)\ge \tfrac12 b_u(d_i)-b_u(\Delta),\qquad
 \sqrt{u l}\le b_u(d_i)+b_u(\Delta).
$$
Mayorando la cuerda por su extremo más alto,
$$
 h(x)\le
 \max_i\{f_i-(M/2-1)b_u(d_i)\}+C_M b_u(\Delta)
 \qquad (|x|\le J).
$$
Para cada opción del máximo, (G) da
$$
 P(x;y)\le P(x_i;y)+C[b_u(d_i)+b_u(\Delta)] .
$$
Eligiendo $M/2-1>C$ queda el mayorante por $Y_P(y)+C_M b_u(\Delta)$ simultáneamente en las salidas. La opción de cada $a_i$ da el minorante por (G) y $h(a_i)\ge f_i$, aunque se hayan reunido alturas de entrada diferentes en el mismo nodo.

En $\pm J$ la condición de la caja da $h\le D-(M/2)u^2+\sqrt\Delta$ porque $J-|a_i|\ge u/2$. En cada semieje exterior, con excepción de probabilidad $\le C e^{-d u^2}$, el aumento respecto del extremo en distancia $s$ es $\le u^2+(k/2)s$, con el $k$ de (G). Basta la martingala exponencial del browniano de varianza 2 con parámetro $k/2$. Por la primera línea de (G) el aporte del exterior queda estrictamente por debajo de $-D-C u^2\le Y_P(y)$ aumentando $M$ una vez más. Como el núcleo es independiente del condicionamiento, (G) cuesta su probabilidad ordinaria. Así se prueba (C) **sin dividir ninguna de estas excepciones por $p_E$**.

### 3.3. Rectángulos para la salida condicionada

Para una lista no vacía de puntos $y_j$ y de umbrales $b_j$ de tamaño en módulo a lo sumo $T^\zeta$, (K) da
$$
 \left|\mathbb P_E^A\{V_A(y_j)\le b_j\ \forall j\}
       -\mathbb P_E^R\{V_R(y_j)\le b_j\ \forall j\}\right|
 \le \delta_E:=C\,2^{|\mathcal M|}T^{-\zeta}/p_E
 \le C T^{-\zeta} e^{C(m u^2+u^3)} .
 \tag{O}
$$
En cada nodo de la entrada se escribe $\mathbf1_{[a,b)}(h(w))=\mathbf1_{\{h(w)\ge a\}}-\mathbf1_{\{h(w)\ge b\}}$. Cada producto es un test permitido en (K), con una restricción inferior por nodo. Se trata de alturas reales. No se introdujo un paso vertical de red. La masa del condicionamiento es exactamente la misma en ambas leyes.

Para una caja producto de intervalos $(a_j,b_j]$, con semirrectas admitidas, se pagan a lo sumo $2^q\delta_E$ en $q$ coordenadas por las diferencias de indicadores de semirrectas inferiores. Los extremos infinitos inactivos se omiten y el test vacío tiene discrepancia cero. Estas fórmulas no requieren densidad de la salida. Se puede emplear un umbral que esté sobre una discontinuidad de la distribución finita.

## 4. Listas fijas y error de Kolmogórov

### 4.1. Concentración en intervalos de la referencia

Uso la ley puntual ya identificada en 73 y 76. Para $R(x;y)$ es la ley de $W-(x-y)^2$, $W$ de distribución Tracy–Widom GUE. Justifico explícitamente la cota
$$
 \sup_a \mathbb P\{W\in[a,a+l]\}\le C l\qquad(l>0).
 \tag{D}
$$
La sola continuidad empleada en 76 no produciría esta tasa. En [Tracy y Widom, versión 2, página 7, (21), (22) y (24)](https://arxiv.org/pdf/solv-int/9901004v2#page=7) se representa
$$
 F_2(s)=\exp\!\left[-\int_s^\infty(x-s)q(x)^2\,dx\right],
 \quad q''=s q+2q^3,\quad q(s)\sim\operatorname{Ai}(s)
 \quad(s\to+\infty).
$$
En particular hay una solución real global con $\int_0^\infty q^2<\infty$. Para ver que $|q(s)|\le C\sqrt{1+|s|}$, si el valor absoluto $a$ fuese mayor en un punto, se cambia el signo de la solución y el sentido de lectura según sea necesario para salir con valor $a>0$ y derivada no negativa. En la primera unidad en ese sentido, mientras el valor $v$ sea $\ge a$, se tiene $v''\ge v^3$ por $a^2\ge |s|+1$. Se mantiene creciente y $(v')^2\ge(v^4-a^4)/2$. El tiempo hasta infinito sería a lo sumo $\sqrt{2}\int_a^\infty (x^4-a^4)^{-1/2}dx=C'/a<1$, contradicción. Diferenciando directamente (24),
$$
 0\le F'_2(s)=F_2(s)\int_s^\infty q(x)^2dx
         \le C(1+s_-^2)F_2(s),\qquad s_-=\max(0,-s).
$$
A la izquierda basta el segundo momento de $W$ para acotar el producto, y a la derecha ya es acotado. Esto prueba (D).

Para el máximo de las $m$ opciones a una salida, caer en un intervalo exige que una de ellas caiga allí. La masa es $\le C m l$. Para un rectángulo inferior en $q$ salidas la diferencia al mover simultáneamente las caras en a lo sumo $l$ cuesta $\le C m q l$ por unión. En ninguno de estos dos pasos se suponen independientes las evaluaciones del paisaje.

### 4.2. Retirar la entrada y cuantificar

Con $u=\alpha L_T$ y $m$ acotado, (M) da $p_E^{-1}\le e^{C(L_T^2+L_T^3)}=T^{o(1)}$. Así $\delta_E\le T^{-\zeta/2}$ para $T$ grande. Se puede recortar todo umbral a $[-C_0 u^2,C_0u^2]$ con $C_0$ grande pagando $C e^{-d u}$, puesto que por (G) los perfiles de espigas están en el interior estricto de ese intervalo salvo tal excepción. Los umbrales ajustados en $\pm 2C b_u(\Delta)$ siguen admitidos por (K). Por (C), (O) y (C) en el orden inverso, sumando los dos costos de excepción, la probabilidad en la ley de OSBD queda entre las de la referencia a umbrales desplazados en $\pm 2C b_u(\Delta)$, con error adicional
$$
 C(1+m u)e^{-d u}+\delta_E .
$$
Por (D) falta pagar $\le C m q\, b_u(\Delta)$. Como $b_u(\Delta)\le\sqrt u\,e^{-u/2}+u e^{-u}$, se obtiene (E1). De hecho el cálculo de rectángulos sigue válido con $q$ variable manteniendo explícito el último factor.

Para pasar a $W_p$ en dimensión fija, en un cubo de radio $C_0u^2$ se usan cajas de paso $e^{-bL_T}$ con la misma convención semiabierta. El costo de cada caja es $\le C2^q e^{-d L_T}$ y hay $\le(C u^2 e^{b L_T})^q$ cajas. Fijar $b<d/(2q)$ conserva una exponencial en $L_T$. Se emparejan las masas comunes por caja y se completa con los restos. Fuera del emparejamiento se paga por Hölder con momentos de orden $2p$ en cada ley. Para OSBD se dispone de (Puente-E) simultáneo de 61 en el compacto ampliado, que paga también el máximo de los vértices de la interpolación. Para la referencia basta (Par). Las raíces y el cambio de orden sólo reducen la constante del exponente. La misma construcción entrega la tasa para los momentos conjuntos de órdenes enteros fijos.

## 5. La semilla

Con $c=(k-1)/T$ y $r=(v')^{-1}(c)$, la fila final para $y=0$ es $\lfloor cT\rfloor=k-1$. En particular con una espiga de altura cero en cero, (E1) da
$$
 \sup_{a\in\mathbb R}\left|
 \mathbb P\left\{
   \frac{H^+_{0,T}(0,k-1)-TG((k-1)/T)}{\sigma(r)T^{1/3}}
                   \le a\right\}-F_2(a)\right|
 \le C e^{-d(\log T)^{1/5}} .
 \tag{GUE-tasa}
$$
Aquí $\sigma(r)$ usa la dirección efectiva, $Tv(r)-r(k-1)=TG(c)$ y $G$ es la forma, distinta de una barrera superior local. Los errores para la media y la varianza de la altura sin normalizar respecto de los desarrollos de 76, líneas 21–27, son respectivamente $O(B e^{-dL_T})$ y $O(B^2 e^{-dL_T})$. Se puede condicionar al acceso, cuyo fallo cuesta $C e^{-d T}$. Para momentos con este condicionamiento se usa además Hölder con el orden doble.

Para el perfil en una ventana fija de $y$, $j=\lfloor cT+\tau Ny\rfloor$, el centrado tangente de $A^+$ da la referencia $\mathcal A_2(y)-y^2$. La estimación determinista necesaria para pasar a la curva sin parábola es
$$
 \sup_{|y|\le D'}
 \left|\frac{TG(j/T)-Tv(r)+rj}{\sigma B}+y^2\right|
 \le C_{D'} e^{-d L_T}.
 \tag{Forma-tasa}
$$
En efecto $G'=-r$, $G''=-1/v''(r)$, $\tau^2=2\sigma v''(r)$ y $G''$ tiene el módulo de 55, líneas 74–83. El resto cuadrático para $|j/T-c|\le C_{D'}/B$ dividido por la escala de altura cuesta la exponencial indicada. El término cuadrático del redondeo cuesta $O_{D'}(1/N)$ al comparar los dos cuadrados. Así (E1) vale también al usar la forma exacta en cada fila y la referencia $\mathcal A_2$. La interpolación en filas de la curva con centrado exacto conserva (Forma-tasa) en cada compacto, con el error usual de interpolar la parábola. La tasa para la curva en norma uniforme sigue de la sección siguiente.

## 6. Recuperación simultánea de un perfil

### 6.1. Estimación breve y preparación

Hay una vía breve para una primera tasa en cualquier compacto fijo. Con $m$ fijo, $n=\lfloor a\log T/\log\log T\rfloor$, $u=H\log n$ se tiene $\delta_E\le T^{-\zeta/2}$ y, eligiendo $H$ suficientemente grande, el fallo de (C) cuesta cualquier potencia inversa prefijada de $n$. Se leen $O(n)$ puntos de paso $\le 1/n$ y se redondean las alturas a paso $1/\sqrt n$ dentro de $[-C u^2,Cu^2]$. Para comparar los códigos de **$V_A,V_R$** se suma (O) en $\exp[O(n\log n)]$ cajas con un costo adicional $2^{O(n)}$ por caja. La elección de $a$ pequeño lo permite. Se emparejan las masas y se usa (C) en las dos marginales, una sola vez. Interpolar en el compacto cuesta $C b_u(1/n)$ por (G) sobre los perfiles de espigas. Las excepciones se pagan por Hölder como en la sección 4. Se obtiene así $C_p\log\log T/\sqrt{\log T}$ sin el refinamiento que sigue.

Para probar (E2) uso en cambio
$$
 n=\lfloor a\log T\rfloor,\qquad u=H\log n,\qquad
 m\le n/(\log n)^2 .
$$
El símbolo $n$ en esta sección controla la cantidad de coordenadas en cada rectángulo. Es ajeno a la fila física. Fijo $p\ge1$, una pérdida excepcional deseada $n^{-b}$ con $b>2p+4$, y después $H$ suficientemente grande. El margen $u\le\alpha L_T$ se cumple para $T$ grande. Las siguientes desigualdades valen para alguna constante $C_H$ que no depende de $a$,
$$
 \begin{gathered}
 |\mathcal M|\le C_H n,\qquad
 p_E^{-1}\le e^{C_H n},\qquad
 \delta_E\le C e^{C_H n}T^{-\zeta},\\
 C(1+mu)e^{-d u}\le n^{-b},\qquad
 C b_u(\Delta)\le n^{-b},\qquad \Delta\le n^{-4}.
 \end{gathered}
 \tag{P}
$$
Se usan (M) y (O) con $m u^2+u^3\le C_H n$. La constante $a$ se fijará al final.

La referencia ofrece una ventaja para los eventos improbables que dependen sólo de **incrementos de $V_R$**. Para cualquier evento boreliano $D_0$ de ese tipo,
$$
 \mathbb P_E^R(D_0)\le
       \frac{\sqrt{\Delta}}{p_E}\mathbb P_{\rm Br}(D_0)
       \le e^{C_H n}\mathbb P_{\rm Br}(D_0).
 \tag{Br}
$$
En efecto $R(z+\beta)=z+R\beta$. En la integral del indicador se descartan todas las restricciones de (Caja) salvo la de $h(0)$, de longitud $\sqrt\Delta$. Los incrementos de $R\beta$ son los de un browniano de varianza 2 por 73, líneas 9–14. **La ley condicionada de esos incrementos puede ser distinta de la browniana.** La desigualdad (Br) paga exactamente el costo que utilizaremos. No se aplica ninguna invariancia browniana a la salida de OSBD.

### 6.2. Descripción finita a precisión variable

Pongo $K_n=\lceil(\log_2 n)/2\rceil$, de modo que $K_n<u$. En cada intervalo $[j,j+1]$, $-K_n\le j<K_n$, tomo $n_j=\lceil n 2^{-|j|}\rceil$ subintervalos regulares y escribo $r_j=n_j^{-1/2}$. En total hay $N_0=\sum n_j\le C n$ intervalos, cada uno de longitud $r_j^2$. Las razones de los $r_j$ adyacentes están acotadas en ambos sentidos. Esta será la malla de nivel cero. Biseco cada intervalo hasta el nivel $J_n=\lceil\log_2 n\rceil$. En el nivel $l\ge1$ hay $N_l=N_0 2^{l-1}$ puntos nuevos.

Para describir la salida $V$ sobre estas mallas uso un número $\Lambda\ge2$ que fijaré grande y un error permitido en cada nivel,
$$
 t_0=1,\qquad t_l=1+\Lambda\sum_{h=1}^l 2^{-h/4}.
$$
Los valores aproximados $Q_w$ se asignan de izquierda a derecha en el nivel cero y luego por orden de niveles, sin alterar los ya asignados.

- En un nodo $w$ del nivel cero se toma $s_w$ igual al menor de los $r_j/4$ incidentes y $Q_w=s_w\lceil V(w)/s_w\rceil$. La condición de obtener un valor dado es $Q_w-s_w<V(w)\le Q_w$.
- En un punto medio $w$ de nivel $l$, con padres $x,z$ en el mismo intervalo de unidad $j$, sea $q_w=(Q_x+Q_z)/2$. Si $-t_l r_j<V(w)-q_w\le t_l r_j$, se anota cero y se pone $Q_w=q_w$. En el resto se anota el entero no nulo $k_w=\lceil 4(V(w)-q_w)/r_j\rceil$ y se pone $Q_w=q_w+(r_j/4) k_w$. Al fijar una anotación no nula, la restricción es un intervalo semiabierto, intersectando la celda indicada con el lado correspondiente de la excepción.

El error en cada punto del nivel $l$ es $\le t_l r_j$. Una anotación no nula exige
$$
 |D_w|\ge \Lambda r_j 2^{-l/4},\qquad
 D_w=V(w)-(V(x)+V(z))/2 .
 \tag{Detalle}
$$
En efecto se resta la cota $t_{l-1}r_j$ de los errores de sus padres. Este razonamiento seguirá siendo válido al ensayar una descripción propuesta en el **primer** nivel en que falle alguna condición.

### 6.3. Cuántas descripciones se necesitan

Sean
$$
 k_l=2\lceil n 2^{-l/2}\rceil,\qquad
 X_{xz}=\frac{V(z)-V(x)}{\sqrt{2}r_j}
     \quad\text{en intervalos de nivel cero},\qquad
 Z_w=\frac{2^{l/2}D_w}{r_j}.
$$
En una trayectoria browniana de varianza 2 los $X_{xz}$ y los $Z_w$ de todos los niveles son normales estándar independientes. Se parte de incrementos independientes en intervalos de nivel cero. En cada bisección $D_w$ es la semidiferencia de los incrementos de las dos mitades. Es gaussiana independiente del incremento total, con varianza $r_j^2 2^{-l}$. Las bisecciones de un nivel usan intervalos de interiores disjuntos. Esto prueba la afirmación por inducción, incluyendo las dos mitades de la recta.

Denoto por $\mathcal B$ el suceso de que para alguna elección de conjuntos de puntos medios $S_l$ de tamaño $\le k_l$ en cada nivel se tenga
$$
 \sum_{xz}X_{xz}^2+\sum_l\sum_{w\in S_l} Z_w^2\ge\Lambda^2 n .
$$
Hay a lo sumo $\exp(C n)$ elecciones, con una constante independiente de $\Lambda$. En efecto $\sum_l k_l\le Cn$ y
$$
 \prod_{l=1}^{J_n}\ \sum_{h=0}^{\min(k_l,N_l)}\binom{N_l}{h}
 \le \exp\!\left[C\sum_l k_l\log\big(e+N_l/k_l\big)\right]\le e^{C n},
 \tag{Contar}
$$
pues $N_l/k_l\le C2^{3l/2}$ y $\sum_l(1+l)2^{-l/2}<\infty$. La primera cota se sigue de la expansión binomial con peso $\min(1,k_l/N_l)$ para cada subconjunto. Para cada elección hay $\le C n$ cuadrados. Tomando la exponencial con coeficiente $1/4$ y usando (Br),
$$
 \mathbb P_E^R(\mathcal B)\le
            \exp\big[(C_H+C-\Lambda^2/4)n\big].
 \tag{Raro}
$$

Fuera de $\mathcal B$, hay menos de $k_l$ anotaciones no nulas por nivel. En efecto, $k_l$ puntos que cumplieran (Detalle) en el mismo nivel aportarían $\ge k_l\Lambda^2 2^{l/2}\ge2\Lambda^2 n$. La suma de los módulos de las anotaciones no nulas es $\le C(1+\Lambda)n$. Cada una cuesta
$$
 |k_w|\le 1+4t_{l-1}+4\cdot2^{-l/2}|Z_w|.
$$
Se usa Cauchy–Schwarz y la cota de energía con los conjuntos de esos mismos puntos. En el nivel cero, tras guardar el primer valor $Q$ basta especificar por cada intervalo consecutivo $[x,z]$ el entero $Q_z/s_z-\lceil Q_x/s_z\rceil$. Su módulo es $\le C(1+|X_{xz}|)$ por comparabilidad de los pasos. También esta lista suma en módulo $\le C(1+\Lambda)n$.

Guardo las descripciones que cumplen los dos topes de suma anteriores, con las constantes allí obtenidas, el tope $k_l$ de anotaciones no nulas por nivel y $|Q_{-K_n}|\le n$. Descarto las que exijan un intervalo vacío en algún nodo. La cantidad guardada es
$$
 \le \exp[C n\log(2+\Lambda)].
 \tag{Cantidad}
$$
El primer valor tiene $O(n^{3/2}+1)$ opciones. Las posiciones no nulas se pagan con (Contar). Las dos listas de enteros tienen longitud $\le C n$ y suma de módulos $\le C(1+\Lambda)n$. Pagar signos y contar composiciones con suma acotada da (Cantidad), por $\binom{S+k}{k}\le[e(1+S/k)]^k$ con $S$ la suma máxima y $k$ la longitud, que también se puede completar con ceros hasta $\lceil C n\rceil$. Todos los valores propuestos y sus umbrales tienen módulo $\le C_\Lambda(1+n)^2$. Para el nivel cero se suma el costo de los enteros y de redondear una vez por paso. En los posteriores, promediar no aumenta el máximo absoluto y la suma de las correcciones se acota por el tope de las anotaciones. Por tanto todas las pruebas satisfarán las restricciones de (O).

En la referencia la masa de descripciones descartadas es a lo sumo la de (Raro) más $n^{-b}$ para $T$ grande. Para el primer valor se usa (C) y (G), que dan $|V_R(-K_n)|\le C u^2+D+1<n-1$ en el éxito. El nivel absoluto se controla aquí separadamente de los incrementos.

### 6.4. Comparación sin pagar por todos los ceros

En la última malla hay del orden de $n^2$ puntos. Desarrollar la indicatriz de una descripción mediante todas las esquinas de su caja de salida costaría demasiado. Uso aquí la ley de referencia para controlar el resto de una inclusión y exclusión truncada.

En lo que sigue $w$ designa una descripción completa guardada, con todas sus predicciones fijadas. Sea $I_w$ la indicatriz de que se obtiene esa descripción. Llamo $A_w$ a la indicatriz de las condiciones de nivel cero y de todos los intervalos propuestos para las anotaciones no nulas. Para los puntos con anotación cero propuesta, sea $s_l$ la cantidad en nivel $l$ en los que el valor **real** no satisface su condición de cero, calculada con la predicción propuesta. Por determinismo de la construcción,
$$
 I_w=A_w\prod_l\mathbf1_{\{s_l=0\}} .
$$
Para $k_l$ par defino
$$
 U_l(s)=\sum_{h=0}^{k_l}(-1)^h\binom{s}{h},\qquad
 C_l(s)=\binom{s}{k_l},
$$
tomando cero para $h>s$. En cero $U_l=1$, y para $s>0$ se tiene $U_l(s)=\binom{s-1}{k_l}\ge0$. Por tanto $0\le U_l(s)-\mathbf1_{\{s=0\}}\le C_l(s)$. Por telescopía de productos no negativos quedan las siguientes cotas puntuales, donde se evalúa en los conteos indicados,
$$
 \begin{aligned}
 U_w &= A_w\prod_l U_l(s_l),\\
 D_w^* &= A_w\sum_l C_l(s_l)\prod_{h\ne l}U_h(s_h),\\
 U_w-D_w^*&\le I_w\le U_w .
 \end{aligned}
 \tag{B}
$$

**Soporte del error.** Si $D_w^*>0$, se satisfacen las pruebas de $A_w$ y hay al menos un nivel con un cero propuesto fallido. Sea $l_0$ el primero. Si $0<s_{l_0}<k_{l_0}$, tanto $U_{l_0}$ como $C_{l_0}$ serían cero y se anularía cada término. Así $s_{l_0}\ge k_{l_0}$. Todos los padres en ese nivel cumplen sus condiciones reales porque todas las anteriores se satisfacen. Por la misma resta que dio (Detalle), los $k_{l_0}$ fallos requieren $k_{l_0}$ detalles grandes. Esto implica $\mathcal B$ aunque las predicciones posteriores sean incorrectas. Por (Contar), $D_w^*\le e^{C n}\mathbf1_{\mathcal B}$. El costo de la suma sobre $l$ se absorbe en la constante.

**Costo de los tests.** Cada $\binom{s_l}{h}$ es la suma de indicatrices de que fallen las condiciones de un subconjunto de $h$ puntos declarados cero. En los productos de (B) se eligen a lo sumo $k_l$ puntos por nivel. Cada término exige así $\le C n$ consultas, contando las de $A_w$. Los extremos de cada restricción dependían de la descripción propuesta y ahora son deterministas. Un fallo de cero es la unión de dos semirrectas. Por (Contar), al abrir los productos y luego los intervalos contra semirrectas inferiores se obtienen a lo sumo $e^{Cn}$ términos contando multiplicidades. Esto cubre $U_w$ y $U_w-D_w^*$. Por (O) sus dos diferencias de medias entre las leyes condicionadas cuestan a lo sumo $e^{C n}\delta_E$ cada una.

Para comparar $\mathbb E_E^A I_w$ y $\mathbb E_E^R I_w$ se usa en un sentido el mayorante en $A$ y el minorante en $R$ y en el otro sentido los opuestos. Se traslada a $R$ la media del correspondiente polinomio de $A$ usando el costo precedente. Se llega a
$$
 \left|\mathbb P_E^A(w)-\mathbb P_E^R(w)\right|
 \le e^{C n}\big(\delta_E+\mathbb P_E^R(\mathcal B)\big).
$$
Esta estimación no presupone una cota sobre la frecuencia de descripciones raras en $A$. La suma sobre las guardadas está acotada, por (P), (Cantidad) y (Raro), por
$$
 C\exp\!\left\{[C_H+C\log(2+\Lambda)]n\right\}
     \big(T^{-\zeta}+e^{-\Lambda^2 n/4}\big)
 \tag{Suma}
$$
aumentando constantes independientes de $\Lambda$. Elijo primero $\Lambda$ grande para que $C_H+C\log(2+\Lambda)<\Lambda^2/8$. Después fijo $a>0$ pequeño para que $a[C_H+C\log(2+\Lambda)]<\zeta/2$. La suma es $\le C e^{-d n}$.

### 6.5. Del código al perfil real

Se acopla en cada descripción guardada la menor de las dos masas y se completa por el producto de los restos dividido por su masa común, si ésta es positiva. La probabilidad de no compartir una descripción guardada es $\le C e^{-dn}+n^{-b}$ por (Suma) y la masa descartada en la referencia. Cada lado puede conservar la muestra conjunta del núcleo y la entrada sorteada en (Caja), tomando su ley restringida a la descripción respectiva y normalizándola cuando tenga masa positiva. Así la ley de cada núcleo, tras integrar, sigue siendo su ley ordinaria.

Unimos las dos excepciones de (C) **después** de restituir las marginales. En el resto, en una descripción común, las dos salidas de espigas difieren en cada nodo final del intervalo $[j,j+1]$ a lo sumo en
$$
 2n^{-b}+2\left(1+\Lambda\sum_{l\ge1}2^{-l/4}\right)r_j.
$$
Queda aproximar puntos intermedios. La última malla tiene paso $\le C n^{-3/2}$ porque $n_j\ge c\sqrt n$. Por (G) en cada lado el error adicional es $\le C b_u(C n^{-3/2}\vee\Delta)=o(n^{-1/2})$. Para la interpolación se usa además el costo $C b_u(\Delta)$ ya visto en (C). Esto da simultáneamente en $1\le k\le K_n$
$$
 \|Y_{\widetilde A}-Y_R\|_{[-k,k]}
       \le C_\Lambda\,2^{k/2} n^{-1/2},
 \qquad
 d_*(Y_{\widetilde A},Y_R)\le C_\Lambda n^{-1/2},
 \tag{Acoplar}
$$
pues $\sum_{k>K_n}2^{-k}\le n^{-1/2}$. Se obtiene el mismo control de valores usando $A^+$ sin interpolar. En el evento excepcional de probabilidad $\le C n^{-b}$ la métrica $d_*$ está acotada por uno. Para un compacto fijo se usa la norma de orden $2p$ de los dos supremos, acotada uniformemente por (Puente-E) y (Par), por lo que el costo en norma $p$ es $\le C n^{-b/(2p)}$. La elección de $b$ basta. Esto prueba (E2) incluso uniformemente hasta $m\le n/(\log n)^2$ y, ajustando la constante, el rango del enunciado.

En un compacto fijo, condicionar el perfil crudo a que haya acceso en todas las parejas de interés altera la ley con piso en variación total en a lo sumo $C e^{-dT}$. Si se pide un acoplamiento en norma $p$, se conserva en el éxito la muestra original con piso y, en el fallo, se sortea de nuevo en la ley condicionada. Por el momento doble el costo adicional es exponencialmente pequeño. No se condiciona al acceso de toda la recta.

### 6.6. Reducción de una lista arbitraria

Con los mismos parámetros tomo $m_0=\lfloor n/(\log n)^2\rfloor$ y divido $[-D,D]$ en $m_0$ intervalos iguales, fijando de modo único la pertenencia en extremos. En cada intervalo no vacío se retiene una espiga de altura máxima, conservando su posición y resolviendo empates de modo determinista. Si $D=0$ basta una espiga. A la lista reducida se aplica (Acoplar). En ambas muestras de núcleos se recupera luego la lista completa. En los dos éxitos de (G), para todo $|y|\le K_n$, la pérdida por reducción es $\le C b_u((2D/m_0)\vee\Delta)$, porque la posición se desplaza a lo sumo el ancho de su intervalo y la altura sólo aumenta. Para la interpolación se puede agregar $2C b_u(\Delta)$. El conjunto de excepciones se paga como antes gracias a que el control cubre todas las posiciones a la vez. Finalmente
$$
 b_u((2D/m_0)\vee\Delta)
 \le C_{D,H}\left(\frac{(\log n)^{3/2}}{\sqrt n}
                    +\frac{(\log n)^3}{n}\right).
$$
Al restituir $n=\lfloor a\log T\rfloor$ resulta la tercera afirmación de la sección 1.

## 7. Correspondencia con el blanco y puntos de control

La [proposición de N293, líneas 5–34](../alternativas/finito_barreras.md#L5) coincide con (K). Este informe toma esa proposición como hipótesis y no certifica las etapas que la preceden. Conserva asimismo su uniformidad en la fase determinista $\theta\in[0,1)$ si en la sección 1 se usan
$$
 i=\lfloor\theta+\tau Nx\rfloor,\qquad
 j=\lfloor\theta+cT+\tau Ny\rfloor .
$$
En efecto cada fila cambia en a lo sumo una unidad, todas las ventanas de (G) tienen margen de filas y la malla de (Caja) se aplica a coordenadas reales sin ajuste a los bordes de celda. En (GUE-tasa) las filas siguen siendo exactamente $0,k-1$. El costo de (Forma-tasa) conserva el mismo orden. Si la fase cambia se usa la interpolación correspondiente a ese núcleo.

Cuatro pruebas adversariales son especialmente útiles.

- Un límite superior para cada radio fijo no basta en (G). Se usó (G2) con $M\gg T^{1/2}$ en mallas móviles y se pagaron todos los centros. Para la cota inferior con radio creciente se construyó (G3) y después el cruce, usando las constantes $C_D$ de (Puente-E) sólo a radio fijo.
- En (C), restringir los puentes y los dos semiejes tras dividir su probabilidad ordinaria por la de (Caja) arruinaría el error. Sus leyes se toman condicionalmente en **todos** los nodos. Fuera del compacto se usa el descuento del crudo. Poner el piso allí podría crear premios grandes a distancias inalcanzables.
- En (Br) sí se paga la inversa de la masa. Transferir la ley completa de los incrementos brownianos después del condicionamiento sin ese factor carecería de justificación. El costo se absorbe eligiendo $\Lambda$ antes de $a$.
- Si se ensayaran los ceros de (B) con predicciones hechas sobre la muestra real en vez de las predicciones fijadas por la descripción, las expresiones desarrolladas dejarían de ser rectángulos. Para la implicación hacia $\mathcal B$ se vuelve al primer nivel con fallo. Los errores de interpolación anteriores todavía son válidos allí. La suma de errores se hace para $V_P$ y sólo al final se pagan las dos excepciones de (C).

Como control algebraico adicional evalué en memoria los dos productos de (B) y la condición de soporte cuando $A_w=1$, en las $31944$ combinaciones de tres niveles con $s_l\in\{0,\ldots,10\}$ y $k_1\in\{2,4,6\}$, $k_2\in\{2,4\}$, $k_3\in\{2,4,6,8\}$. No hubo contradicciones. La justificación general es la identidad binomial de la sección 6.4.

## 8. Fuentes y versiones

Las referencias numéricas son los prefijos de archivo de [prueba](../prueba/). Las líneas cuentan los blancos desde uno. Verifiqué los SHA-256 de las fuentes de la tabla contra [el inventario del 15 de diciembre](../edicion/corte.json), SHA-256 `33a75026b8bb8d9a2efb069a2571c41bacf4136244964a06ef5c44ddb3aa73fb`, originales agrupados en `36675b400402e076ba76f078882f5239abbc5da1c5620d76b507a22e7a3c4e56`. La excepción es el auxiliar 60, fuera de ese corte, de SHA-256 `8d40c343c8410f87998bf1d767a26bf0d77da4c72598c377b90a919dd47831b4`. En la tabla figuran la fecha local de la copia y el prefijo de cada hash. Las consultas de 11, 15, 16 y 19 sirvieron para evaluar vías de control de momentos y de réplicas. Para (G2) la entrada efectiva es 53. La cita de 60 señala la construcción que se adaptó en 2.3. Los insumos finitos proceden del corte común.

| Original | Líneas consultadas | Fecha | SHA-256 |
|---|---|---|---|
| [01_modelo.md](../prueba/01_modelo.md) | 1–22 | 2026-12-14 | `93ea5f5cd5d0db5a` |
| [11_momentos.md](../prueba/11_momentos.md) | 1–96 | 2026-12-14 | `0f729054bc455110` |
| [15_aristas.md](../prueba/15_aristas.md) | 1–30 | 2026-12-14 | `83f93389ec01586b` |
| [16_difusivo.md](../prueba/16_difusivo.md) | 1–68 | 2026-12-14 | `035086319a91b677` |
| [19_replicas.md](../prueba/19_replicas.md) | 1–110 | 2026-12-14 | `fc1d77cac1e6a640` |
| [22_escalas.md](../prueba/22_escalas.md) | 1–73 | 2026-12-14 | `c4a38a55157ccb45` |
| [23_puentes.md](../prueba/23_puentes.md) | 1–100 | 2026-12-14 | `adf0a143f3460292` |
| [24_tramos.md](../prueba/24_tramos.md) | 1–67 | 2026-12-14 | `8ea7d4b777fcd539` |
| [25_excesos.md](../prueba/25_excesos.md) | 1–63 | 2026-12-14 | `4ef92aba93c3821e` |
| [26_cuatro.md](../prueba/26_cuatro.md) | 1–88 | 2026-12-14 | `e0820c710d43634e` |
| [52_abrir.md](../prueba/52_abrir.md) | 1–36 | 2026-12-15 | `b3626567b95cd8b0` |
| [53_browniano.md](../prueba/53_browniano.md) | 1–47 | 2026-12-15 | `e844e540da3eb6b2` |
| [55_cocientes.md](../prueba/55_cocientes.md) | 41–83 | 2026-12-14 | `a8f92a16dba8caee` |
| [60_compacidad.md](../prueba/60_compacidad.md) | 1–217 | 2026-12-14 | `8d40c343c8410f87` |
| [61_conversion.md](../prueba/61_conversion.md) | 1–79 | 2026-12-14 | `82b19268d9721929` |
| [70_interfaces.md](../prueba/70_interfaces.md) | 1–62 | 2026-12-15 | `8ad3c73df092a908` |
| [72_transicion.md](../prueba/72_transicion.md) | 1–97 | 2026-12-15 | `d8bd38640c61e425` |
| [73_referencia.md](../prueba/73_referencia.md) | 1–21 | 2026-12-15 | `7310862c0d6d271d` |
| [74_osbd.md](../prueba/74_osbd.md) | 1–35 | 2026-12-14 | `a6be33d5442d2f38` |
| [76_conclusion.md](../prueba/76_conclusion.md) | 1–32 | 2026-12-15 | `bb6651588ec38893` |
| [77_bibliografia.md](../prueba/77_bibliografia.md) | 1–19 | 2026-12-15 | `9612f6f1d5980695` |

Leí el [programa cuantitativo](../alternativas/programa_cuantitativo.md), líneas 1–27, 15 de diciembre, SHA-256 `507100b83dac1af64538189f65fbcb96639a61f8f89becc1b1871721f79f5b33`, y la [formulación de N293](../alternativas/finito_barreras.md), líneas 1–60, 15 de diciembre, SHA-256 `2b3b6fbb61577c13a1c3a564fd97241d2906e63a718600f0487c0a271f89ed0f`. De la raíz usé como encuadre `ESTADO_ACTUAL.md`, líneas 1–43, actualizaciones del 15 de diciembre a las 03:23 y 03:30 de Santiago y problema actualizado en la línea 13 tras N293 (SHA-256 de las dos últimas lecturas `2aaa66bda9c0bfa260d6613a21d1f6753fe39ce34e69fc6ad27ccf1b57d7660b`, `ee64702bfbaaf340ffc16a8b72a363df687ca1b5a4cd8633aa859e2b02edcf10`), `AGENTS.md`, líneas 1–21, revisión del 14 de diciembre de SHA-256 `ddeb0087b4a6dd4bcfcc34ddceeb505aa9645020a70228a2d39e6b6703c00299`, y `GOAL_AUDITORIA_KPZ.md`, líneas 1–49, del 14 de diciembre, SHA-256 `d004425c7d49f93ec7645417d378ed6bc6b68b37b2944170ac8d65f26409d4a7`.

Contrasté directamente las cotas de la referencia en las páginas 57–58 de DOV v7 y las fórmulas de la página 7 de Tracy–Widom v2 enlazadas en las secciones 2.4 y 4.1. La ley de referencia, sus marginales y el orden de las unidades se tomaron como datos según la consigna. No se postuló una igualdad de equilibrio browniano para $A$.
