# Tres brazos por repulsión conjunta a un tiempo

**13 de diciembre de 2026.** Prueba para las ventanas de [02, §2], [06, §3] y [34, (TRm)]. Evita la convergencia a un paisaje de rango tres, la estimación de trapecios del límite, la amplificación por franjas y los determinantes de Airy a tiempos distintos. La única entrada de límite de líneas aquí es la de [R, §2, prueba de (MF1)], para las primeras tres a **un tiempo**. El argumento discreto de salidas de [revisión de 02, §8](revision_02.md) se usa y se verifica en §2.

## 1. Ventanas y enunciado

En $n\ge\ell^c$ filas deterministas de la ventana polinómica de [02] se usan relojes independientes de Poisson de tasa uno. $c>0$ es fijo y $\lambda\asymp\ell$. Sean
$$
 S=\sqrt\lambda\,n^{1/3},\quad W=S^2,\quad \mu=1+1/\sqrt\lambda,\qquad
 \Lambda=\log(2+\ell^{2P+4}).
$$
$K$ en una cota permite potencias fijas de $\Lambda$ y constantes. La entrada está en un intervalo determinista $I$ de longitud $\le\delta W$, y las salidas en $J$ de longitud $\le\Lambda^{C_0} W$. Los centros difieren de $n\lambda$ en $\le\Lambda^{C_0} W$. Fijamos $C_0$. Basta $\delta\in[\Lambda^{-B},1]$ para cualquier $B$ fijo positivo. Escribimos $a=\sqrt\delta$. Sea $\mathcal B_3$ el suceso de existencia de tres cadenas disjuntas en marcas entre entradas de $I$ y salidas de $J$, de déficit total $\le C_0+10$ respecto de sus **propios** libres. Entonces, para cada $A>0$,
$$
 \Pr(\mathcal B_3)\le K\delta^{9/8}+O_A(\ell^{-A}),                  \tag{B3}
$$
donde **el exponente de $K$ no depende de $B$**. Se fija $B$ antes de tomar $\ell$ suficientemente grande. Se admiten ambos límites laterales. La prueba permite reemplazar la tolerancia constante por $K_0 a S$ con una potencia de logaritmo $K_0$ fijada de antemano. Sólo se necesita la tolerancia constante en el uso principal.

La regularidad que se usa en el corredor de tiempos $n\lambda+[-\Lambda^{C_0+2},\Lambda^{C_0+2}]W$ es, para las primeras tres líneas RSK de un origen común, con escalera estricta $X_i$ o sin ella,
$$
 |X_i(y)-X_i(x)-\mu(y-x)|\le K(1+\sqrt{y-x}),\qquad
        0\le y-x\le 2W.                                         \tag{MC3}
$$
Vale simultáneamente salvo error de potencia arbitraria por [R, §2, (MF1)–(MF2)]: tomar el parámetro de cola $C_A\Lambda$, sumar en los intervalos de extremos enteros y redondear monótonamente. Se aplica a las sumas de las primeras $j\le3$ y se resta. El término de deriva en (MF2) es $\le K(y-x)/S$ en ese corredor. La prueba de (MF2) duplica intervalos hasta longitud $W$ hacia la izquierda o derecha y suma los errores en raíces de las secantes. En cada duplicación la cuenta total en la primera mitad domina el reparto binomial libre porque, fijada la palabra de etiquetas, adelantar saltos conserva el orden y favorece el piso. (MF1) resulta de la cola puntual de la primera línea y la logconcavidad de las dos brechas con los cuantiles de [R]. Esta versión no exige elegir la potencia de regularidad después de $B$.

## 2. Identidad discreta y reducción de las entradas

Denotamos aquí por $X_i$ las longitudes **sin** escalera de las filas del tableau hasta un tiempo dado, y por $G=X_1-X_2$, $H=X_2-X_3$ sus brechas. En una palabra de origen común y salidas $s\le t\le v$, el máximo $P_3$ de la suma de pesos de tres cadenas disjuntas en marcas es
$$
 P_3(s,t,v)=X_1(s)+X_1(t)+X_1(v)-
  \min_{\substack{s\le u\le t\le z\le v\\u\le w\le z}}
       \{G(u)+H(w)+G(z)\}.                                      \tag{R3}
$$
Se trabaja con tiempos entre letras, incluida la igualdad de salidas.

**Verificación de [revisión de 02, (R3)].** Tras un prefijo $s$ se insertan $N$ copias de una letra superior a todas las previas y posteriores, con $N$ mayor que la longitud original. Para $r\ge s$ sean $m_s(r)=\min_{[s,r]}G$, $b_s(r)=\min_{s\le w\le r}(H(w)+m_s(w))$. Las primeras tres longitudes después del bloque y hasta $r$ son
$$
 X_1(s)+N,\qquad X_1(r)-m_s(r),\qquad X_2(r)+m_s(r)-b_s(r).
$$
En efecto el subtableau original no cambia. La primera fila no agota las letras añadidas. En la segunda, cada aumento de $X_1$ trae una de ellas y cada aumento de $X_2$ retira una si queda. Su número es $G(r)-m_s(r)$ por reflexión. Las salidas acumuladas hacia la tercera son $X_2(r)-X_1(s)+m_s(r)$, donde cada aumento de $X_3$ atiende una si queda. La segunda reflexión da la tercera longitud.

Ahora insertar $2N$ copias de $B'$ después de $s$ y $N$ de $A'$ después de $t$, en ese orden si $s=t$, con $B'>A'$ mayores que todas las reales, $N$ mayor que el doble del largo original. La suma de las tres longitudes menos $3N$ es $P_3$ por Greene. En efecto a las dos cadenas que terminan antes se les pueden agregar los bloques. En un óptimo aumentado se usa cada bloque, ya que perder uno entero no se compensa con las letras reales. Ninguna cadena toma de ambos. Todas las copias se pueden asignar a una única cadena de cada bloque, manteniendo todas las letras reales. Éstas se detienen en o antes de la salida correspondiente. Esto da la otra desigualdad.
Sea $Y$ la forma con sólo el bloque $A'$. Aplicando dos veces el cálculo anterior, la pérdida a restar a la suma de los tres libres es $m_t(v)+b_s^Y(v)$. Antes de $A'$ el candidato a $b_s^Y(v)$ es $b_s(t)$. Dentro del bloque sólo aumenta la primera longitud. Pasado el bloque, el primer mínimo de $Y$ sigue siendo $m_s(t)$ y la brecha segunda es $G(r)-2m_t(r)+b_t(r)$. Para $t\le w\le v$ se tiene
$$
 m_t(v)+m_t(w)+\min_{w\le r\le v}(G(r)-2m_t(r))
             =\min_{w\le z\le v}G(z).
$$
Si el mínimo acumulado no baja, se cancela el término constante. Si baja, $G$ toca $m_t(w)$ antes de bajar porque sus pasos tienen tamaño a lo sumo uno. Entonces el mínimo interno es $-m_t(w)$ y ambos lados valen $m_t(v)$. Desarrollando $b_t(r)$ se obtiene el término de (R3) con $w\ge t$. El candidato $m_t(v)+b_s(t)$ cubre $w\le t$, y resulta (R3).

**Movimiento del origen.** Para $d=1,3$ y vectores ordenados de entradas $\mathbf x$ y salidas $\mathbf y$ llamamos $P_d(\mathbf x,\mathbf y)$ al máximo de peso total de $d$ cadenas disjuntas en marcas. Para $n$ grande $I$ precede a $J$. Se pueden ordenar las conexiones de cualquier familia preservando el peso total salvo $O_d(1)$ por las marcas de extremos. Retiradas esas marcas, se ordenan las etiquetas de fila activas $f_1\le\cdots\le f_l$ de caminos completados. Se reemplazan por
$$
 b_i=\min(n-l+i,\max_{j\le i}(f_j+i-j)).
$$
Las etiquetas resultantes son estrictamente crecientes y conservan la presencia de cada fila inicial. En efecto el máximo interior avanza de uno en uno o salta a $f_i$, y el tope rellena el sufijo afectado hasta $n$. Al agregar una nueva entrada por la izquierda el máximo de los caminos antiguos sólo puede subir y su tope no varía. Al retirar una salida por la derecha el máximo de los que quedan no varía y su tope sube. Las etiquetas son no decrecientes en el tiempo, el primero que entra ocupa el rango mayor y es el primero que sale. Las marcas se asignan cuando su fila está presente y los cambios se hacen en los huecos.

Sean $u_{i,k}$ los cortes al salir de la fila $k$ de la cadena $i$, con $i$ en orden de entrada. La separación se escribe $u_{i,k}\le u_{i+1,k-1}$ y el recorrido $u_{i,k-1}\le u_{i,k}$. Mínimos y máximos coordenados preservan estas desigualdades. Como el peso es suma de diferencias de cuentas, las dos tablas resultantes conservan el peso total en la convención de cortes semiabiertos. Recíprocamente las tablas separadas dan cadenas disjuntas. Así para $\mathbf x\le\mathbf x'$, $\mathbf y\le\mathbf y'$,
$$
 P_d(\mathbf x,\mathbf y')+P_d(\mathbf x',\mathbf y)
 \le P_d(\mathbf x,\mathbf y)+P_d(\mathbf x',\mathbf y')+O_d(1).
$$
Vale al centrar por $\mu\sum(y_i-x_i)$. Por esta desigualdad, al pasar de las entradas comunes en el borde izquierdo de $I$ a cualquier $\mathbf x$, la variación centrada queda encerrada entre las obtenidas tomando salidas todas en el extremo izquierdo o todas en el derecho de $J$, salvo $O_d(1)$. Invertir tiempo y filas en esas dos anclas convierte el cálculo en el de salidas dentro de una ventana de longitud $\delta W$ desde un origen común. Por (R3), para el mínimo triple sólo intervienen las oscilaciones de las brechas en esa ventana. Por (MC3) la variación centrada entera es $\le K a S$, también para $d=1$.

Se usan las variaciones escalares para las tres conexiones **originales**. El máximo triple con entradas y salidas ordenadas domina la suma de sus pesos salvo $O(1)$ por la construcción anterior. La suma de centros no cambia al ordenar. La variación para $d=3$ devuelve el máximo triple al origen común, sin comparar los tres libres individuales antes y después de ordenar. Por tanto (R3) en el origen común da como condición necesaria, con brechas estrictas ahora (se suma una unidad a cada una),
$$
 \exists\ u\le w\le z\text{ en }J:
             \qquad G(u),\, H(w),\, G(z)\le K a S .              \tag{T}
$$
No se utilizó la inclusión inválida de [T, §4] señalada en [revisión de 02, §7].
## 3. Dos brechas a un tiempo por positividad total

En el corredor sea $p(g,h)$ la ley de las dos primeras brechas estrictas a tiempo fijo. Para $1\le d\le e\le c_1 S$,
$$
 \Pr(G\le d,H\le e)\le C(d/S)^3(e/S)^5.                          \tag{P3}
$$
Primero, cada brecha por separado tiene cola inferior $\le C(d/S)^3$ en el umbral $d$. Para $G$ es [M, Prop. 5.8]. Para $H$ se retira el factor $(v_2-v_3)^2$ en [M, Lema 5.5], se conservan las desigualdades estrictas y se aplica el Lema 5.6. La media de $H$ es $\ge c S$ por la convergencia de las tres primeras líneas a un tiempo a tres valores estrictamente ordenados, como en [M, Lema 5.7] con la entrada de [R, §2]. La escala de ese teorema es comparable con $S$ en todo el corredor.

Ahora retiramos un factor **distinto**, $(v_1-v_3)^2$. En la función de [M, Lema 5.5], con $v_i=x_i+b$ y $b$ entero de traslación, fijamos $v_2=0$ y sumamos en $b,v_4,\ldots,v_n$. Los factores restantes son núcleos de diferencias logcóncavas (Poisson, orden estricto, cuadrados positivos con el orden). El producto es MTP$_2$ y la marginal sigue siendo MTP$_2$ por [M, (E3)], primero en cajas finitas y después por límite. El resultado, salvo normalización común, es $p(g,h)/(g+h)^2$ como función de $v_1=g$ y $v_3=-h$. Así, para $g\le g'$, $h\le h'$,
$$
 p(g,h)p(g',h')\le
 \left(\frac{(g+h)(g'+h')}{(g+h')(g'+h)}\right)^2 p(g,h')p(g',h).
$$
Tomamos $g\le d$, $h\le e$ y $g',h'\ge c_1 S$. La probabilidad de este último par de desigualdades supera $1/2$ eligiendo $c_1$ pequeño por las dos cotas marginales. El factor entre paréntesis es $\le C e/S$. Al sumar y usar una vez más las dos cúbicas se obtiene (P3). Este paso es lo que permite evitar las correlaciones de Airy en varios tiempos.

## 4. Precio condicional de la primera brecha

Usamos un centro determinista $x$ de la malla y dos semiventanas de longitud $U$ con $U\asymp \rho^2 W/\Lambda^{C_2}$, $a^{1/4}/4\le\rho\le1$. Se elige $C_2$ grande fijo. Sea $L=K_1 a S$ el umbral de (T) ampliado por (MC3) al redondear en tiempo a una malla de paso $a^2 W$. Aquí $K_1$ es un polilogaritmo de exponente ya fijado. En esta sección podemos suponer que $a\le\Lambda^{-C_3}$ con $C_3$ suficientemente grande después de $C_2$. Para $a$ mayor (B3) es trivial aumentando $K$ con potencia fija. Así $1\ll L\ll\sqrt U$ y $U$ crece como potencia de $\ell$.

Se revelan las puntas y el exterior de las dos primeras líneas y las demás líneas completas. En las realizaciones que satisfacen (MC3) con $G(x)\le L$ y $H(x)\ge\rho S/2$, los datos revelados cumplen estas condiciones:
* Las dos alturas extremas en cada lado tienen distancia $g_0,g_1\le K\sqrt U$ y cada desplazamiento cruzado es comparable con $U$.
* El piso de la tercera línea se mantiene a distancia $\ge\rho S/4$ bajo la cuerda de la segunda en todo el intervalo.

Se sigue comparando con las rectas de pendiente $\mu$ desde $x$, pues el error en cada una es $\le K(1+\sqrt{2U})$, con la potencia de (MC3) anterior a $C_2$. Las condiciones de puntas y piso son exteriores y se mantienen al descartar la regularidad y la brecha $H(x)$ del suceso interior.

Condicionalmente, los dos puentes son de Poisson independientes dados sus incrementos, sometidos a orden mutuo estricto y a ese piso. La propiedad de Gibbs se sigue de RSK, o del núcleo de Karlin–McGregor con transformada de Doob de [M, §4] como en [R, §2]. La probabilidad de orden sin piso bajo los puentes libres es
$$
 1-\prod_{j=1}^{g_0}\frac{b+j}{b+g_1+j}
 \asymp \min(1,g_0g_1/U),                                       \tag{O}
$$
con $b$ la altura final inferior menos la inicial superior. Es reflexión al primer encuentro o el determinante de tamaño dos. Se usa $b\asymp U$ para estimar el producto. La probabilidad libre de cruzar el piso es de potencia arbitrariamente pequeña por concentración de los saltos uniformes en la cuerda, ya que $(\rho S)^2/U\gtrsim\Lambda^{C_2}$. En particular la probabilidad conjunta de aceptación es $\gtrsim\min(1,g_0g_1/U)$ al ser las brechas estrictas enteras positivas.

En el centro, bajo los puentes libres, la probabilidad de diferencia en $[1,L]$ es $\le C L/\sqrt U$ por la masa puntual binomial máxima. Salvo error exponencial en $U$, los desplazamientos cruzados de ambas mitades son comparables con $U$ por concentración binomial y las condiciones de puntas. Condicionados los valores centrales con esa diferencia, el orden en las dos mitades cuesta $\le C g_0 g_1 L^2/U^2$ por (O). Se ha quitado el piso sólo en el numerador. Dividiendo por la aceptación y usando $g_0g_1\le K U$ se obtiene
$$
 \Pr(G(x)\le L\mid\text{exterior admisible})\le K(a/\rho)^3.      \tag{C}
$$
Aquí la notación significa una cota para cada dato exterior que cumple las dos condiciones, casi seguramente. Para dos ventanas disjuntas con sus exteriores comunes, las leyes interiores son producto. Ninguna estimación de este apartado condiciona un puente a (MC3).
## 5. Suma de los ensayos en la malla

Redondeamos los tres tiempos de (T) por el mismo mapa creciente de paso $a^2 W$, ampliando $J$ una celda a cada lado. Hay a lo sumo $K a^{-2}$ posiciones. Se conservan las tres desigualdades con umbral $L$ por (MC3). Escribimos $x\le y\le z$ para los tres puntos y
$$
 d_*=\min(H(x),H(z))/S.
$$

* Si $d_*\le a^{1/4}$, en uno de los puntos de malla hay $G\le L$ y $H\le a^{1/4}S$. Por (P3) esto cuesta en total $\le K a^{-2}a^3(a^{1/4})^5=K a^{9/4}$.
* Si $a^{1/4}<d_*\le a^{1/8}$, tomamos intervalos diádicos $\rho\le d_*\le2\rho$ con $\rho\ge a^{1/4}/2$. En el extremo donde se realiza el mínimo se tienen $G\le L$, $H\le2\rho S$. En el otro se tiene $H\ge\rho S$. Ese otro extremo está a distancia al menos $3U$ del punto medio $y$, pues $H(y)\le L$ y (MC3) prohíbe variar $\rho S-L$ en $3U$. Por tanto su ventana no contiene el extremo mínimo. Condicionamos sólo alrededor de ese otro extremo, usamos (C) y cobramos (P3) en el mínimo. Se ha conservado el ensayo exterior del mínimo, y se puede olvidar $y$ por completo. El costo por escala, sumando **pares** de puntos y las dos orientaciones, es
$$
 K a^{-4}a^3\rho^5(a/\rho)^3
       = K a^2\rho^2\le K a^{9/4}.
$$
* Si $d_*>a^{1/8}$, tomamos $\rho=a^{1/8}$. Ambos extremos están a distancia al menos $3U$ de $y$ por el mismo argumento. Las dos ventanas son disjuntas y $H(y)$ se observa fuera. Aplicando dos veces (C) y la cota cúbica marginal en $y$, y sumando **ternas**, el precio es
$$
 K a^{-6}(a/\rho)^6 a^3=K a^{9/4}.
$$

Las constantes de regularidad, los umbrales y los radios de los puentes se fijan antes de la condición $a\le\Lambda^{-C_3}$. Al crecer $B$ los pasos de malla y las longitudes físicas de los puentes siguen creciendo como potencias para $\ell$ suficientemente grande. La suma en las escalas diádicas cuesta a lo sumo otra potencia fija de $\Lambda$ independiente de $B$, pues $|\log a|\le B\log\Lambda$ para $B$ fijo. Se ha descartado la regularidad antes de cada desintegración, pagando su fallo una sola vez en la caja. Esto prueba (B3).

En [02, §2] se aplica con $n$ la altura del borde recortado, otra potencia de $\ell$ como mínimo, y $C_0$ prefijado por la localización. El ancho de entrada es $\delta W$, la de salida $K W$. El costo de recursión después de cubrir las entradas de **un** borde es $\le K'\delta^{1/8}+O_A(\ell^{-A})$, suficiente al tomar $B$ grande. En el borde opuesto se invierten filas y tiempo y se permiten las marcas perdidas en extremos. En (TRm) y (OC) de [34] se usa el mismo razonamiento. No se reivindica aquí el exponente $b<3/2$ general de [T].
## 6. Versión con sólo una entrada de límite escalar

Se puede prescindir incluso de la convergencia conjunta de tres líneas usada en §§1 y 3. Aquí verificamos la porción de [revisión de brazos, §§5–6](revision_brazos.md) que hace falta, a un único tiempo determinista $t\ge n$. Basta la tensión de la primera partícula en torno a $e=(\sqrt t+\sqrt n)^2$ a escala $s=\sqrt t\,n^{-1/6}$, uniforme para $t\ge n$, al crecer $n$. En el corredor del lema se tiene $s\asymp S$. La tensión se sigue de [M, (3.1)] y la identificación RSK con una unidad de escalera en el centro.

Sea $\pi_t$ la masa de Poisson de media $t$ y
$$
 e^{-t u}(1+u)^x=\sum_{j\ge0}P_j(x)u^j,\qquad
 \phi_j(x)=\sqrt{j!\,\pi_t(x)/t^j}\,P_j(x).
$$
Multiplicando dos generatrices y promediando se obtiene $e^{tuv}$, por lo que las $\phi_j$ son ortonormales. Las $n$ partículas estrictas tienen peso proporcional a $\Delta(x)^2\prod\pi_t(x_i)$. Por los grados y coeficientes líderes esto es el cuadrado del determinante de las $n$ primeras funciones. Por Cauchy–Binet las probabilidades de ocupación en uno y dos sitios distintos son $K_n(x,x)$ y $K_n(x,x)K_n(y,y)-K_n(x,y)^2$ con
$$
 K_n(x,y)=\sum_{j=0}^{n-1}\phi_j(x)\phi_j(y).
$$
Para verlo directamente se multiplican los pesos en cada sitio por $1+f(x)$ con $f$ de soporte finito y se extraen los coeficientes del determinante de la matriz de Gram resultante. En particular las cuentas en conjuntos tienen varianza a lo sumo su media y la media de ocupación de cada sitio es creciente en $n$ a $t$ fijo.

**Cuantiles de la tercera partícula.** Con $n_j=n-\lfloor C_4 j n^{1/3}\rfloor$, $0\le j<20$, se elige un radio común $C_5s$ para que cada primera partícula de la ley de $n_j$ esté con probabilidad $\ge3/4$ en el intervalo de ese radio centrado en $(\sqrt t+\sqrt{n_j})^2$. Se elige $C_5$ usando la tensión uniforme para $n_j\in[n/2,n]$, y después $C_4$ grande fijo. Para $n$ grande los veinte intervalos son disjuntos por la derivada del centro, $1+\sqrt{t/n_j}$, y están a distancia $\le C_6s$ de $e$. La media $\mu_0$ de la cuenta de partículas de la ley de $n$ en su unión es al menos 15 por monotonía de la diagonal. Por Chebyshev la probabilidad de que haya dos o menos es $\le\mu_0/(\mu_0-2)^2<1/8$. Junto con la cota superior de la primera línea, las primeras tres partículas están con probabilidad $\ge3/4$ en $[e-C_6s,e+C_6s]$ aumentando $C_6$.

**Cota de ocupación.** En este intervalo $K_n(x,x)\le C_{6}'/s$. En efecto sea $\theta=n^{-1/3}$, $p=e^{-\theta}$, $r=1-p$. Para $Y=\operatorname{Bin}(x,p)+\operatorname{Pois}(tr)$ de sumandos independientes, promediar la generatriz muestra que $P_j$ es autofunción de la transición $x\mapsto Y$ de autovalor $p^j$. Esta transición es reversible para $\pi_t$, por la representación de la pareja estacionaria mediante un Poisson común de media $tp$ y dos independientes de media $tr$. Tiene raíz estocástica del mismo tipo con parámetro $\sqrt p$, por composición del adelgazamiento. Conjugando por $\sqrt{\pi_t}$ y aplicando Bessel a esa raíz contra el vector del sitio $x$,
$$
 K_n(x,x)\le e^{n\theta}\sum_{j<n}p^j\phi_j(x)^2
       \le e^{n\theta}\Pr(Y=x).
$$
Así se evita una hipótesis de completitud. Para $q=\sqrt{x/t}$, en el intervalo indicado $q\ge1$ cuando $n$ es grande. Inclinando por $q^Y$ el sumando de Poisson tiene media $trq$, luego la masa puntual bajo la inclinación está acotada por $C/\sqrt{t\theta}=C/s$. El logaritmo del factor restante es
$$
 n\theta+x\log(1-r(q-1)/q)+tr(q-1)
 \le n\theta-t(q-1)^2(r+r^2/2)\le C_{6}''.
$$
Se usaron $\theta-r-r^2/2=O(\theta^3)$ y $|n-t(q-1)^2|=O_{C_6}(n^{1/3})$ por la elección del intervalo. Esto prueba la cota de ocupación.

Por la fórmula de dos sitios, la probabilidad de alguna pareja a distancia $\le d$ en ese intervalo es $\le C_{6}'''d/s$ para $1\le d\le s$. Al tomar $d=\lfloor c' s\rfloor$ con $c'$ pequeño, hay probabilidad $\ge1/2$ de que las dos brechas superiores sean ambas $\ge c's$ (ajustando el redondeo). Se sigue la cota de media inferior para ambas que se usó en §3. La cota de cuantiles también acota superiormente una mediana de cada brecha por $2C_6s$. Como las masas de ambas son logcóncavas por [M, Lema 5.5] aplicado a cada par, las colas son logcóncavas y decrecen exponencialmente en unidades $s$. Esto da la entrada de brechas para (MF1) y (MC3). Por tanto (B3) y la repulsión de [M, Prop. 5.8] en los rangos necesarios se obtienen con las identidades finitas y la entrada escalar, sin usar ninguna convergencia de líneas adicionales.
