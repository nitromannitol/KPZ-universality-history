# Identificación por la transición de equilibrio

## Hipótesis de la comparación

Consideremos dos campos aleatorios reales y continuos $P(x,s;y,t)$ para $s<t$, de leyes $A$ y $R$. Cada ley es estacionaria bajo traslaciones de tiempo y de espacio, tiene independencia conjunta de las restricciones a intervalos temporales de interiores disjuntos y satisface simultáneamente la composición
$$
 P(x,s;y,t)=\max_z\{P(x,s;z,u)+P(z,u;y,t)\},\qquad s<u<t.
$$
Escribimos $P_t(x;y)=P(x,0;y,t)$. La acción de un núcleo $B$ y su traspuesta son
$$
 Bh(y)=\sup_x\{h(x)+B(x;y)\},\qquad B^\top h(y)=\sup_x\{h(x)+B(y;x)\}.
$$
En tiempo cero las dos acciones son la identidad. Sea $\beta$ un browniano bilateral anclado en cero, de varianza 2 por unidad, independiente del campo. Sobre los perfiles continuos usaremos la medida $\mu$, imagen de $dz\,d\mathbb P$ por $z+\beta$ con $dz$ Lebesgue. El nivel absoluto forma parte de esta medida.

Pedimos a ambos campos las siguientes propiedades, en las unidades de una losa de duración $t$. Ponemos $B(x;y)=t^{-1/3}P_t(t^{2/3}x;t^{2/3}y)$, $X_h(y)=Bh(y)-h(y)$, $X=X_\beta$.

* **Parábola.** Para $t>0$, todo $a,b\in\mathbb R$ y cada $p\ge1$,
$$
 \left\|\sup_{[a,a+1]\times[b,b+1]}|B(x;y)+(x-y)^2|\right\|_p\le C_p .
 \tag{Par}
$$
* **Equilibrio.** Para $0<t\le1$, los incrementos de $B\beta$ tienen la ley conjunta de los de $\beta$. Para $|u|\le1$,
$$
 \mathbb E X_{\beta+2u\,\mathrm{id}}(0)=u^2 .
 \tag{Est}
$$
* **Tubos.** Para $0<t\le1$, cualquier lista finita determinista $\mathcal Y$ y $D\ge1$, se acopla con $B$, independientemente de $\beta$, una familia $(\xi_y)_{y\in\mathcal Y}$. Sus restricciones a grupos de centros a distancias mutuas mayores que $2D$ son conjuntamente independientes. Hay variables $\widehat X(y)\in[-D,D]$ calculables con $\xi_y$ y los incrementos de $\beta$ en $[y-D,y+D]$ tales que, para cada $j>0$,
$$
 \mathbb P\{\widehat X(y)\ne X(y)\}\le C_jD^{-j}\qquad(y\in\mathcal Y).
 \tag{Tubos}
$$
Las constantes son uniformes, incluso en el tamaño de la lista. Se pide un solo acoplamiento por lista, sin compatibilidad entre listas distintas.

**Teorema de comparación.** Bajo estas condiciones, para $T>0$ y $f$ real en una lista finita no vacía de puntos y $-\infty$ fuera de ella, $A_T f$ y $R_T f$ tienen la misma ley en $C_{\rm loc}(\mathbb R)$. Probaremos también, para cada una de las dos leyes $P$ y todo test boreliano no negativo en dos perfiles,
$$
 \int\mu(dh)\,\mathbb E\Psi(h,P_T h)
 =\int\mu(dk)\,\mathbb E\Psi(-P_T(-k),k).
 \tag{Adj}
$$
En cada miembro el perfil y el núcleo son independientes. Esta inversión con el nivel absoluto será una consecuencia de comparar intervalos cortos en sentidos opuestos. Para pasar de la transición de un tiempo al campo se usará al final una caracterización del paisaje.

## Recortes y momentos

En esta prueba $Z$ denota un control no negativo con normas de todo orden uniformes, que puede aumentar de una línea a otra. Tomemos en la escala de $B$ el supremo de los errores de (Par) en cajas de vértice entero $(i,j)$, dividido en cada caja por $(1+|i|+|j|)^{1/4}$. Su momento de orden $p>8$ se acota sumando los momentos. Para cada duración individual $0<t\le T$ obtenemos, simultáneamente en $x,y$,
$$
 \left|P_t(x;y)+\frac{(x-y)^2}t\right|
 \le Zt^{1/3}\left(1+\frac{|x|+|y|}{t^{2/3}}\right)^{1/4}
 \le C_T Z(1+|x|+|y|)^{1/4}.
 \tag{Global}
$$
La uniformidad de momentos queda fuera del supremo temporal. Por reflexión y suma en intervalos diádicos, $|\beta(x)|\le Z(1+|x|)^{3/4}$. En particular, las acciones sobre entradas continuas de crecimiento a lo sumo lineal son finitas y continuas, pues para destinos en un compacto se puede maximizar sobre un compacto común.

Si $h=\beta+d_0$ con $d_0$ determinista de constante de Lipschitz a lo sumo 2, por estacionariedad podemos centrar la corriente en 0. El argumento del supremo, una vez restado $h(0)$, es a lo sumo $-x^2+2|x|+Z(1+|x|)^{3/4}$ y vale al menos $-Z$ en 0. Los radios de todos los ganadores y el valor absoluto de la corriente están dominados por un polinomio en $1+Z$. Restringir la entrada a $[y-D,y+D]$ y truncar la corriente a $[-D,D]$ conserva pues $X_h(y)$ salvo probabilidad $C_jD^{-j}$ para cada $j$, uniformemente en la deriva. Llamamos a esta operación **recorte**. Conserve o no la corriente, todavía usa el núcleo entero. Para la salida a escala original, por (Est) y el momento en cero,
$$
 |P_t\beta(y)|\le Z(1+|y|)^{3/4},\qquad 0<t\le1 ,
 \tag{Salida}
$$
con el mismo sentido de uniformidad temporal.

## La corriente al cambiar la pendiente

Sea $\Delta_{a,b}h=h(b)-h(a)$. Para $L\ge1$ escribimos
$$
 \begin{aligned}
 T_L(p,q)&=\exp\{p\Delta_{-L,0}\beta+q\Delta_{0,L}\beta-L(p^2+q^2)\},\\
 H_L(p,q;z)&=\mathbb E[T_L(p,q)e^{zX(0)}].
 \end{aligned}
$$
Las exponenciales que involucran corrientes se interpretan coeficiente a coeficiente. Usaremos a cada grado fijo errores $O_j(L^{-j})$ para todo $j$, llamados rápidos en $L$. Si $L\le L'\le2L$, sustituir $X(0)$ por su recorte a radio $L$ en ambas series cuesta un error rápido. En efecto los coeficientes tienen segunda norma polinómica en $L$ por los momentos gaussianos, las cotas anteriores y Hölder, y la excepción tiene probabilidad rápidamente decreciente. Tras el cambio, el factor exterior de la inclinación normalizada tiene media uno y es independiente. Las series recortadas coinciden. Sumando en escalas dobles, con un último paso comparable, se obtiene un límite $H$, con error rápido, y $H(p,q;0)=1$.

Para identificar la respuesta diagonal estudiemos ahora la función **real** $m_L(u)=\mathbb E[T_L(u,u)X(0)]$ en $[-1,1]$. A $L$ fijo podemos derivar por momentos gaussianos y Hölder. La densidad $T_L(u,u)$ agrega deriva $2u$ en $[-L,L]$ y cero fuera. Su derivada de cualquier orden, dividida por la densidad, es un polinomio en $L$ y en $\Delta_{-L,L}\beta-4Lu$, centrado este último bajo la ley inclinada. Para longitudes $L,L'$ comparables como arriba, las funciones con recorte común coinciden para todo $u$. En la diferencia entre una función y su versión recortada las derivadas de orden fijo tienen error rápido, por Cauchy–Schwarz bajo la ley correspondiente y el recorte uniforme para **las dos derivas truncadas**. Así hay convergencia con todas las derivadas. El límite en valores coincide con la media para deriva en toda la recta, pues ésta permite el mismo recorte con la misma ley local. Usando (Est) e identificando los coeficientes por derivación en cero obtenemos $\partial_z H(u,u;0)=u^2$ formalmente. Este argumento evita estimar la segunda norma de la densidad a $u$ fijo bajo la ley original.

Pongamos $F(p,q)=H(p,q;p-q)$. En $k$ intervalos consecutivos $[x_{i-1},x_i]$ de largo $L$ tomemos pendientes formales $p_1,\dots,p_k$, con $p_0=p_{k+1}=0$. Si $T$ es la inclinación de entrada normalizada en esos intervalos, la misma inclinación en la salida tiene media uno por (Est). Entonces
$$
 1=\mathbb E\left[T\prod_{i=0}^k e^{(p_i-p_{i+1})X(x_i)}\right].
$$
Con $D=L/8\ge1$ usamos (Tubos) en la lista entera. Reemplazar las corrientes cuesta un error rápido a cada grado fijo, con $k$ fijo. Particionamos $T$ en los entornos de radio $D$ y el complemento. Los factores de este último se integran a uno y los datos de distintos entornos son independientes. Restituyendo en cada factor la corriente verdadera aparece $H_D(p_i,p_{i+1};p_i-p_{i+1})$ por estacionariedad, con error rápido. En el límite, $\prod_{i=0}^k F(p_i,p_{i+1})=1$. Los casos $k=1,2$ dan $F(p,q)=J(p)/J(q)$, $J(p)=F(p,0)$. Derivando en $p$ y evaluando en $p=q=u$, la contribución de $\partial_pH(u,u;0)$ es cero. Resulta $J'/J=u^2$, $J(0)=1$, de donde
$$
 H(p,q;p-q)=\exp\{(p^3-q^3)/3\}.
 \tag{Salto}
$$
La identidad usa únicamente el equilibrio y la localización de las corrientes en el límite.

## Dos huecos y una observación boreliana

Fijemos $a\le b$ y una lista finita determinista $\mathcal Y\subset[a,b]$ que contiene $a,b$. Se permite $a=b$. Para $h'=B\beta$, $L\ge8$, definamos
$$
 \begin{aligned}
 W&=(h'(y)-h'(a):y\in\mathcal Y),\\
 U&=h'(a)-\beta(a-L),\qquad V=\beta(b+L)-h'(b).
 \end{aligned}
$$
Sea $W_0$ el vector análogo a $W$ para $\beta$. Para todo test boreliano $|\phi|\le1$, hasta cualquier grado total $m$,
$$
 \begin{aligned}
 \mathbb E[e^{uU+wV}\phi(W)]
 &= e^{L(u^2+w^2)+(u^3-w^3)/3}\,\mathbb E\phi(W_0)\\
 &\quad+O_{m,j}((1+|\mathcal Y|)L^{-j}),\qquad j>0 .
 \end{aligned}
 \tag{Huecos}
$$
El error se entiende en cada coeficiente, uniformemente en el largo $b-a$. Por (Est), $\mathbb E\phi(W_0)$ se obtiene promediando $\phi(W)$ con una inclinación normalizada de los incrementos de **salida** en los dos huecos $[a-L,a]$, $[b,b+L]$, de parámetros $u,w$. Si $T$ es su versión de entrada, el integrando se reescribe como
$$
 T e^{-uX(a-L)+wX(b+L)} e^{uX(a)-wX(b)}\phi(W).
$$
Aplicamos (Tubos) a radio $L/8$ a la lista aumentada por los dos extremos exteriores, incluido el reemplazo dentro de $W$. El error por Cauchy–Schwarz es a lo sumo un polinomio en $L$ por la raíz de $C_h(2+|\mathcal Y|)L^{-h}$, para $h$ arbitrario. El largo del segmento sólo entra en el test acotado, que coincide exactamente en el evento bueno.

Ahora los dos factores exteriores se separan del central. Este último usa incrementos internos a $[a-L/8,b+L/8]$ y auxiliares centrales. Cada extremo exterior usa el entorno de radio $L/8$ correspondiente. Los factores normalizados de inclinación lejos de estos grupos se integran a uno. En la esperanza del grupo central podemos volver a completar la inclinación de entrada de los dos huecos, por independencia y normalización. Restituyendo las corrientes en cada esperanza, los extremos dan en conjunto $F(0,u)F(w,0)=e^{(-u^3+w^3)/3}$, el centro da $e^{-L(u^2+w^2)}\mathbb E[e^{uU+wV}\phi(W)]$, con los errores rápidos indicados. Despejar a cada grado cuesta sólo potencias de $L$. Esto prueba (Huecos).

## De momentos a variación total

Sea $Q\ge64$, $L=\sqrt Q$, $D=L/8$. En un acoplamiento de (Tubos) para cualquier lista que incluya $\mathcal Y$ pongamos $\widehat h=\beta+\widehat X$. Para cada una de las dos leyes llamemos $D_{a,b}$ a la terna
$$
 \left(\widehat h(a)-\beta(a-Q),\
 (\widehat h(y)-\widehat h(a))_{y\in\mathcal Y},\
 \beta(b+Q)-\widehat h(b)\right).
 \tag{Trozo}
$$
Hay una probabilidad $\rho$ sobre la recta, común a las dos leyes para cada $t,Q$, tal que para $\check\rho$ su imagen por cambio de signo,
$$
 \big\|\operatorname{Ley}(D_{a,b})-
            \rho\otimes\operatorname{Ley}(W_0)\otimes\check\rho\big\|_{\rm TV}
             \le C_j(1+|\mathcal Y|)Q^{-j}\qquad(j>0).
 \tag{TV}
$$
Aquí usamos el supremo sobre tests de módulo a lo sumo uno. La estimación incluye cualquier proyección de la terna.

En efecto, fijemos una de las leyes y, en un experimento independiente a esa duración, tomemos $Z_1$ con la ley de $B\beta(0)-\beta(-L)$ y $Z_2$ una copia independiente. Por (Huecos) en la lista unitaria con $w=0$, los coeficientes de $\mathbb E e^{uZ_1}$ son los de $e^{Lu^2+u^3/3}$ con error rápido. Por tanto $(Z_1,-Z_2)$ junto a $W_0$ independiente dan los momentos del lado derecho de (Huecos) con ese mismo tipo de error, también al multiplicar coeficientes que crecen a lo sumo polinómicamente.

Para cada una de las dos leyes, sustituyamos en $U,W,V$ sólo la lista central por sus versiones con sombrero del acoplamiento dado. El cálculo de excepciones de (Huecos) conserva la estimación contra cualquier test del centro. No se necesitan extremos exteriores nuevos compatibles con el acoplamiento. Los incrementos en las extensiones de $L$ a $Q$ son independientes de las tres variables localizadas y entre sí. Sumarlos a los escalares convoluciona con la densidad gaussiana $g$ de covarianza $2(Q-L)I_2$. En el producto auxiliar hacemos la misma convolución. Se obtiene la ley producto en (TV) con $\rho=\operatorname{Ley}(Z_1)*N(0,2(Q-L))$.

Para $v=(\widehat U,\widehat V)$ o $(Z_1,-Z_2)$ expandimos $g(z-v)$ en $v$ a grado $m-1$. La norma $L^1(dz)$ del resto es a lo sumo $C_m Q^{-m/2}|v|^m$ por el resto integral y la escala de las derivadas. Los momentos de cada corriente localizada están acotados por los verdaderos más $D^m C_hD^{-h}$, tomando $h>m$. Así $\mathbb E|v|^m\le C_m L^{m/2}$ en ambos casos. En un término de grado $d<m$, integrar el test boreliano de la terna contra la derivada correspondiente de $g$ produce una función del vector central acotada por $C_m Q^{-d/2}$. Aplicando (Huecos) a los momentos que la multiplican, la diferencia total queda acotada por
$$
 C_mQ^{-m/4}+C_{m,k}(1+|\mathcal Y|)Q^{-k/2}.
$$
Bastan $m\ge4j$ y $k\ge2j$. La convolución de escala mayor que la del vector desarrollado permite usar sólo un número finito de momentos en cada estimación.
