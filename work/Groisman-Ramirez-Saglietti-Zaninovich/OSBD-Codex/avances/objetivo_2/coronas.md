# Control simultáneo en coronas temporales

Suponemos (CU), uniformemente para $\rho$ en un compacto interior $K$. Usamos la ley ordinaria de equilibrio y los relojes bilaterales. En torno a un punto determinista $o=(z,u_0)$, la coordenada transversal en $t$ es $x=i-z-c(t-u_0)$, $c=v'(\rho)$, $v=v(\rho)$. Se escribe $h(t,x)$ para la altura **centrada** $h_i(t)+\rho i-vt$ en esa posición, con una única ancla al comparar tiempos. Se usa $\mathcal H$ para el premio centrado $H+\rho(i_1-i_0)-v(t_1-t_0)$ de una pareja con acceso, o el análogo para un camino. Los radios y unidades de altura son $R_s=s^{2/3}$ y $B_s=s^{1/3}$.

## 1. Una losa, todos los subintervalos

Fijemos $\xi=1/20$. En una losa determinista de duración $T\ge1$ hay una variable $V\ge1$, de sólo esos relojes, con momentos uniformes de todos los órdenes. Simultáneamente en todo subintervalo de longitud $l$, con $\delta=(1+l)/T$, valen las siguientes estimaciones. Se pueden usar posiciones a ambos lados de una época de actualización, en orden temporal.

* Para cualquier camino con posiciones extremas $x,y$, y $D$ la oscilación de su coordenada transversal dividida por $R_T$,
$$
 \frac{\mathcal H}{B_T}\le
 V\delta^{1/4}(1+|y|/R_T)^\xi-k\delta^{-1/3}D .
 \tag{Trayecto}
$$
Se puede usar $x$ en lugar de $y$.
* Para cada $y$ en el extremo final existe un camino hacia él, con inicio libre y
$$
        -\mathcal H/B_T+\delta^{-1/3}D
             \le V\delta^{1/4}(1+|y|/R_T)^\xi .
 \tag{Enlace}
$$
También hay uno con $x$ prescrito en el extremo inicial, usando $x$ en la cota.

**Prueba.** Dividimos diádicamente hasta una longitud entre uno y dos. En cada pieza completa de longitud $s=2^{-a}T$ usamos celdas de ancho $R_s$ e índices $b,d\in\mathbb Z$ al comienzo y al final. Por (CeldaUna) de [anticoncentración](anticoncentracion.md), para los caminos de esa pieza,
$$
        \mathcal H/B_s\le W\,2^{a/100}(1+|d|)^\xi-k_0|b-d|.
 \tag{Pieza}
$$
En efecto reduciendo $k_0$ a la mitad se puede unir primero sobre $b$ por la cola exponencial con penalización. Se une sobre $d$, las $2^a$ piezas y los niveles a un orden de momento suficientemente grande. Así el mínimo $W\ge1$ necesario para todas tiene momentos uniformes de cada orden. También se usa la versión con $b$ por $d$. Para las duraciones acotadas a las que no se aplicó (CeldaUna) el número de cobros y el avance de cualquier camino a una fila fija se dominan en cola por la cuenta de palabras hacia atrás en tiempo acotado. Hay un número acotado de filas finales por celda. Desde una fila inicial fija se usa la cola de la cadena de primeras llegadas para el avance y la unión sobre filas finales para los cobros. Esta prueba da además (Pieza) para **cualquier parte** de una pieza del último nivel, extendiendo verticalmente al intervalo completo con costo acotado en el centrado.

En la misma pieza completa para cualquier fila de salida podemos conseguir un camino con
$$
        -\mathcal H/B_s+|b-d|\le W\,2^{a/100}(1+|d|)^\xi .
 \tag{PiezaInf}
$$
Se prueba la conexión con desplazamiento característico entero más próximo. El peor déficit en la celda tiene momentos normalizados uniformes en acceso por [G] §14.1 (Todos). En fallo se usa la vertical, de costo $O_K(1+s^{2/3})$ en esta desigualdad, con probabilidad de algún fallo por celda $\le C(1+R_s)e^{-ks}$ para $s$ grande. Para $s$ acotado o parte de una última pieza basta la vertical. La prueba con inicio prescrito es la misma. Agrandamos $W$ por la misma unión.

Descomponemos el intervalo pedido en a lo sumo dos piezas completas por nivel y dos fragmentos finales. Sea $D_*$ la suma de módulos de los desplazamientos transversales en dichas piezas dividida por $R_T$. Para acotar la oscilación de un camino arbitrario se puede partir además en los dos cortes de sus extremos transversales, o en aproximaciones a esos extremos, con un número todavía acotado de piezas por nivel. Así $D_*\ge D$ en la cota superior. Para el camino construido con (PiezaInf) la oscilación interna de cada pieza se trata abajo.

Las posiciones en los cortes son de módulo $\le|y|+D_*R_T$. En (Pieza), $|b-d|$ domina el desplazamiento dividido por $R_s$ menos uno. Al sumar los premios en unidades de $B_T$, el costo de los términos positivos es a lo sumo
$$
 C W(1+|y|/R_T+D_*)^\xi
       \sum_{2^{-a}\le\delta} 2^{-a(1/3-1/100-2\xi/3)}
 \le C' W\delta^{1/4}(1+|y|/R_T+D_*)^\xi .
$$
La penalización recupera $k_0\delta^{-1/3}D_*$, absorbiendo el redondeo en las constantes del primer término. Para los fragmentos se usa el tamaño del último nivel, que podría superar $\delta T$ por factor dos, sin alterar el resultado salvo constantes. Se absorbe $D_*^\xi$ con la mitad de la penalización, dejando un factor a lo sumo $C(1+W)^2$. Esto da (Trayecto). Al construir hacia atrás con (PiezaInf) se obtiene por la misma suma
$$
 -\mathcal H/B_T+k_1\delta^{-1/3}D_*
 \le C(1+W)^2\delta^{1/4}(1+|y|/R_T)^\xi .
$$
Esto da el minorante de premio requerido. Para la oscilación interna de ese mismo camino se combina ese minorante con (Trayecto), ya demostrado para todos los caminos. Agrandar $V$ absorbe constantes en (Enlace). Se puede proceder desde el extremo inicial en los dos cálculos. Las afirmaciones simultáneas son medibles por restricción a filas finitas y las posiciones entre épocas de marcas, o por los mayorantes numerables construidos.


## 2. Un centro y sus escalas

Para $a_1,a_2,A_0,M,\epsilon$ positivos, $a_1<a_2$, sea
$$
 \mathcal J_n=[a_1\log_2 n,a_2\log_2 n]\cap\mathbb Z,\quad
 S_j=2^j,\quad R_j=S_j^{2/3},\quad B_j=S_j^{1/3}.
$$
En esta página los subíndices $j$ en $R_j,B_j$ se refieren al índice diádico cuando $S_j$ está en uso. Consideramos una familia determinista de a lo sumo $n^{A_0}$ centros, permitiendo traslaciones reales. Con probabilidad $1-O(n^{-M})$, para cada uno de ellos, con a lo sumo $\epsilon\log_2 n$ excepciones entre los índices, se tienen a la vez, para $S=S_j$, $B=B_j$, $R=R_j$,

1. (Trayecto) y (Enlace) en **toda** la caja temporal $[u_0-4S,u_0+4S]$ con $T$ sustituido por $S$ y $V$ por una constante $C$.
2. Para cierta constante aditiva $b$ común a la caja y todos los sitios y tiempos de la misma,
$$
               |h(t,x)-b|\le C B(1+|x|/R)^{3/4}.
 \tag{Entorno}
$$

La constante $C$ puede depender de todos los parámetros fijos anteriores y de $K$. Los mismos hechos valen sumando una cantidad fija de otras pruebas de coronas según §3.

**Primera parte.** Para un centro, se usan las losas de duraciones $2^k$ a distancias temporales entre $2^k$ y $2^{k+1}$ del centro, a cada lado, $k\ge0$, más la parte interna de duración dos, que se incluye en $k=0$. Sus variables de §1 son independientes en $k$, tomando máximos $W_k$ para los dos lados y el centro cuando corresponda. Para el índice $j$ pedimos
$$
       W_k\le L\,2^{(j+2-k)/100}\qquad(0\le k\le j+1)
 \tag{Interior}
$$
con $L$ constante grande. Para conservar el exponente $1/4$ al combinar las losas se usa en §1 la cota con $1/4$ mejorado a $27/100$, válida por la misma suma, ya que $1/3-1/100-2\xi/3>27/100$.

En detalle, al cortar un subintervalo en esas losas y sumar como al final de §1, la parte positiva lleva, aparte de $C L (1+|y|/R+D_*)^\xi$, a lo sumo la suma sobre $k$ de
$$
      \sigma_k^{1/3-1/100-2\xi/3}
                \min(1,\delta/\sigma_k)^{27/100},
        \qquad \sigma_k=2^k/S,\qquad \delta=(1+l)/S .
$$
En efecto $\min(1,\delta/\sigma_k)$ acota salvo factor constante la duración relativa más el redondeo en cada trozo. La suma es $O(\delta^{1/4})$. La penalización de cada trozo controla su desplazamiento en unidades de $R$ multiplicado por $k_2\delta^{-1/3}$ porque
$\sigma_k^{-1/3}((1+l_k)/2^k)^{-1/3}\ge\delta^{-1/3}$ con $l_k$ la longitud del trozo. Por las mismas absorciones y construcciones de §1 resulta el punto 1. Esto evita usar independencia de eventos de losas encajadas.

Por (Interior) el número de fallos es a lo sumo una suma sobre $0\le k\le\max\mathcal J_n+1$ de variables independientes dominadas por
$$
       (3+100\log_2^+(W_k/L))\mathbf1_{\{W_k>L\}} .
$$
Para cualquier parámetro exponencial fijo las esperanzas de sus exponenciales tienden uniformemente a uno al aumentar $L$, por los momentos de cada orden. Chernoff da una probabilidad menor que $O(n^{-M-A_0-2})$ de exceder $\epsilon(\log_2 n)/3$, eligiendo primero el parámetro y después $L$.

**Alturas al principio de la caja.** En $u_0-4S$ fijamos una fila de coordenada transversal más cercana a cero y llamamos $b$ a su altura centrada. La excepción a (Entorno) allí con constante $L$ se cubre por sucesos en los relojes anteriores a ese tiempo por [celdas §3](celdas.md), apartado de oscilación. En la corona espacial de radio comparable a $2^m R$ para $m\ge0$, incluyendo el centro en la primera, se usa un intervalo de longitud comparable a $2^m R$ y parámetro $z=k_3 L 2^{m/4}$. Así los sucesos están en las últimas
$$
                  C 2^p L\, 2^{7m/4} S
$$
unidades antes de $u_0-4S$, con probabilidades $\le C_q(2^p L 2^{m/4})^{-q}$ para todo $q$, $p,m\ge0$. A cada uno corresponde un intervalo de índices $[j,j+l]$ de longitud entera en cantidad de sitios $l+1$, con $l=\lceil C_4+\log_2 L+p+7m/4\rceil$. Tomamos $C_4$ grande para que las pruebas correspondientes a intervalos disjuntos usen relojes disjuntos. Agrupadas por $j,l$ tienen probabilidad $\le C_q'2^{-q(l+1)}$ para todo $q$, con $l\ge\log_2 L$.

Si hay más de $\epsilon(\log_2 n)/3$ índices con fallo, se elige un testigo por índice fallido y después una subfamilia disjunta en orden decreciente de longitud, cuya suma de longitudes es al menos $\epsilon(\log_2 n)/9$. En efecto al triplicar los intervalos elegidos se cubren todos los originales, contando las celdas enteras. Para cada subfamilia fija se multiplican las probabilidades. Para la unión, con parámetro $a$ fijo grande se multiplica por $2^{a(l+1)}$ cada probabilidad y se paga el prefactor $n^{-a\epsilon/9}$. La suma restante es a lo sumo
$$
 \left(1+\sum_{l\ge\log_2 L} C_q' 2^{-(q-a)(l+1)}\right)^{|\mathcal J_n|}.
$$
Se toman $a$ grande, $q>a+1$ y después $L$ suficientemente grande. Esto da otra excepción $O(n^{-M-A_0-2})$.

**Propagación.** Para $t\ge u_0-4S$ en la caja, la cota superior de $h(t,y)$ resulta maximizando desde el corte inicial. Si $D$ es la distancia transversal de las puntas en unidades de $R$, por el punto 1 basta mayorizar
$$
 L(1+|y|/R+D)^{3/4}+ C'(1+|y|/R)^\xi-k'D,
$$
lo que da el resultado. Para la cota inferior (Enlace) y (Trayecto) dan un origen a distancia $\le C R(1+|y|/R)^\xi$ con pérdida $\le C B(1+|y|/R)^\xi$. Esto implica (Entorno). La unión sobre los centros completa la demostración.


## 3. Pruebas adicionales

En el mismo enunciado se puede gastar una fracción prefijada del presupuesto de excepciones en cualquier número fijo de grupos de pruebas. Para cada grupo e índice los relojes nuevos están entre $u_0+dS$ y $u_0+D S$ con $0<d<D$ fijos, o en la reflexión temporal de ese intervalo respecto de $u_0$. Se admite una probabilidad condicional de fallo $\le p$ dada toda la historia hasta el comienzo de la losa, o dados todos los relojes desde su fin, con la misma orientación en cada grupo. Basta tener $p$ tan pequeño como se necesite, a partir de $n$ suficientemente grande. Los extremos $d,D$ de la losa que contiene las pruebas deben mantenerse fijos al reducir $p$.

En efecto se divide en clases módulo un entero $k_0$ con $2^{k_0}>D/d$. Por la torre, en una clase la probabilidad de que fallen $m$ índices prescritos es a lo sumo $p^m$. Los eventos de la versión con pasado deben ser medibles hasta el fin de su losa, y análogamente para la otra orientación. Uniendo sobre subconjuntos y las clases, un fallo de más de $\epsilon' \log_2 n$ índices cuesta a lo sumo $k_0 2^{|\mathcal J_n|}p^{\epsilon'(\log_2 n)/k_0}$ por centro. Esto permite escoger $p$ según el costo de la unión. Se pueden fijar los parámetros sucesivamente para cada grupo sin condicionar en los éxitos anteriores. El número de ensayos dentro de un grupo puede depender de constantes ya fijadas, pagando la unión dentro de su $p$.

Estas son aplicaciones que usaremos.

1. En una ventana transversal compacta y en cualquiera de esas losas se puede pedir acceso y módulo espacial arbitrariamente pequeño en unidades de $B$ a distancia $rR$, escogiendo $r$ pequeño, para todos los puentes de duraciones comparables a $S$ con las puntas allí. Es [G] §14.1–14.2, incluyendo el encaje entre tiempos de malla. Se puede exigir una cota fija suficientemente grande del módulo del premio centrado en esa región. Si se necesita probar sólo un número fijo de cortes, bastan las estimaciones en esos cortes. Con (Entorno) y (Trayecto), para evaluar $h$ en una ventana compacta desde un corte anterior a distancia comparable basta restringir los orígenes a una ventana compacta mayor, pues la penalización lineal domina el crecimiento de potencia $3/4$. Así en la ventana se obtiene también un módulo espacial pequeño para $h$. Para la franja positiva completa se usa el corte a desplazamiento $d S/2$ y para la negativa a $-2D S$, ampliando la caja por un factor fijo si hace falta, lo que se obtiene desplazando $j$ un número fijo de índices. El ensayo de relojes frescos debe quedar de un solo lado del tiempo central.
2. En tiempo positivo relativo al centro se puede truncar la entrada $h$ al corte inferior de una de esas losas en una ventana compacta y aplicar (Estabilidad) y (SinParCercano) de [estabilidad](estabilidad.md) hacia adelante. Se resta en la entrada una altura de ese mismo corte, evitando que el ancla incluya información posterior. Hacia atrás pueden usarse dos premios futuros, con sus restricciones conjuntamente medibles en ese futuro, truncados en el corte superior, con valores $-\infty$ permitidos. Si una lista está vacía, se pone en su lugar un dato fijo no vacío para el ensayo, y sólo se usa la conclusión en presencia del candidato requerido. En ambos casos las pruebas condicionales son uniformes sobre los datos. El truncamiento conserva un camino elegido si su extremo de entrada está en la ventana, por el desempate y la conservación del valor.
3. En toda la caja, sea una trayectoria desde un sitio de un compacto transversal hasta un tiempo posterior, de déficit a lo sumo $A B$ respecto de las alturas $h$ en sus extremos, es decir,
$$
     h(t,y)-h(s,x)-\mathcal H(\text{trayectoria})\le A B.
$$
Entonces permanece en un compacto mayor y tiene módulo
$$
        |x(t')-x(s')|\le C_A R ((1+|t'-s'|)/S)^{1/3}
 \tag{ControlCamino}
$$
en todos sus subintervalos. En efecto los déficits son aditivos y no negativos. Para el tramo entero (Trayecto) con extremo inicial y (Entorno) acotan su oscilación $D$ por $C_A+C'(1+D)^{3/4}$ y por tanto por una constante. En cada subintervalo dentro del compacto el premio es ahora $\ge-C_A B$. (Trayecto) da el módulo. El argumento también funciona si es el extremo final el que está prefijado en el compacto.

Esto último resulta importante para un camino que continúa desde la rama de un destino hacia otro con costo de cambio pequeño. No se utiliza (Estabilidad) para seleccionar las puntas de una losa de la cual dependan sus precios de entrada.

