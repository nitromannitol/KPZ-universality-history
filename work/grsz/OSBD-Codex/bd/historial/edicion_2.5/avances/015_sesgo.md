# 015 · Sesgo puntual y aproximación simultánea de perfiles

14 de diciembre de 2026, versión 2. BD lateral de tasa uno, tiempo determinista y ley ordinaria de 001 v2. Las tres primeras secciones desarrollan la adenda de la revisión de 013 v1. Los insumos son 001 v2 §1, 002 v2 §§1 y 4, 010 v2 §1 para la notación y las estimaciones (67), (73) y (76) de 012 y 013 v2.

Para $0\le p<r_*$ fijo se definen
$$
 P^p_{x,y}=\max_i\{H_{0,t}(i,y)-p|i-x|\},\qquad
 \mu_t^p(n)=\mathbb E P^p_{0,n},\qquad
 g_p(c)=\min_{|r|\le p}(v(r)-rc)\quad(c\in\mathbb R).
$$
Se tiene
$$
          0\le t g_p(n/t)-\mu_t^p(n)\le C_p\sqrt t
              \qquad(t\ge2,\ n\in\mathbb Z).
 \tag{83}
$$
No se recorta la dirección en (83). La forma $g_p$ incorpora el efecto del costo inicial para desplazamientos cuyo apoyo quedaría fuera de $[-p,p]$.

## 1. Concavidad y dualidad

El núcleo penalizado es finito y para $x_1<x_2$, $y_1<y_2$ satisface en los mismos relojes
$$
 P^p_{x_1,y_1}+P^p_{x_2,y_2}\ \ge\
 P^p_{x_1,y_2}+P^p_{x_2,y_1}.
$$
Tomemos óptimos del lado derecho con orígenes físicos $i_1,i_2$ respectivamente. Si $i_1\le i_2$ los caminos se encuentran y se intercambian continuaciones preservando la suma. Si $i_1>i_2$ se conserva cada trayectoria con su destino y se reasigna el centro $x_1$ a la que parte de $i_2$ y el centro $x_2$ a la que parte de $i_1$. La suma de distancias a los centros no aumenta. Así no hay que intercambiar lecturas con piso en cero ni descartar fallos de acceso.

Tomando esperanza en posiciones adyacentes se obtiene $2\mu_t^p(n)\ge\mu_t^p(n-1)+\mu_t^p(n+1)$. La función es $p$-Lipschitz al mover $x$ a destino fijo y trasladar. Para cada $n$ existe por tanto $r_n\in[-p,p]$ determinista con
$$
     \mu_t^p(k)+r_n k\le \mu_t^p(n)+r_n n\quad(k\in\mathbb Z).
$$
Para todo $|r|\le p$ se tiene además la identidad
$$
 W_t(r;0)=\max_{k\in\mathbb Z}\{P^p_{-k,0}+r k\}.
$$
Cada término es menor o igual al máximo afín por la penalización. Hay igualdad tomando $-k$ igual a un origen óptimo físico de la recta, con $|k|\le L_t$. Se obtiene de inmediato $\mu_t^p(n)\le t g_p(n/t)$.

## 2. Cota opuesta y vuelta a la semilla

En $L_t\le Dt$ se compara la identidad anterior a pendiente $r_n$ con su soporte determinista. El exceso sobre $\mu_t^p(n)+r_n n$ está acotado por
$$
 \max_{|k|\le Dt}(P^p_{-k,0}-\mu_t^p(k))^+ .
$$
Este máximo tiene esperanza $O_p(\sqrt t)$ por (67), usando $\theta=(\log t)/\sqrt t$ a $t$ grande y sumando los momentos de $O(t)$ lecturas más uno antes de tomar logaritmo. El soporte determinista es al menos $\mu_t^p(0)\ge0$, de modo que en $L_t>Dt$ sólo se paga en media $(1+p)L_t$ con ese indicador. Por (76),
$$
  t v(r_n)-C_p\sqrt t\le m_{r_n}(t)
       \le\mu_t^p(n)+r_n n+C_p\sqrt t .
$$
Así se prueba (83), también para tiempos acotados ajustando la constante por la misma cota del cono para todos los orígenes y el soporte determinista. En concreto $m_{r_n}(t)\le\mu_t^p(n)+r_n n+C_p(1+t)$ aun a tiempo acotado, pues el primer miembro tiene esa cota sin el soporte y éste es no negativo.

Para $K\Subset\mathcal I$ se elige $\sup_{c\in K}|R(c)|<p<r_*$. En $K$ vale $g_p=g$. Por (73) y (83), escribiendo $n=y-x$,
$$
  tg(n/t)-C_K\sqrt t\ \le\
  \mathbb E H^+_{0,t}(x,y)\ \le\
  tg(n/t)+C_K e^{-b_Kt}.
 \tag{84}
$$
Para la última cota, salvo inaccesibilidad $H^+\le P^p_{x,y}$. En inaccesibilidad el costo de recuperar el piso cero es a lo sumo $p|n|$ pues $P^p_{x,y}\ge-p|n|$, y el fallo es exponencial por (10).

## 3. Extensión a datos Lipschitz y precios

Para cualquier entrada determinista real $p$-Lipschitz $f$ se tiene
$$
 h_y^f(t)=\max_{n\in\mathbb Z}(f_{y-n}+P^p_{y-n,y}),
 \qquad
 \Psi_t f(y)=\sup_{n\in\mathbb Z}(f_{y-n}+t g_p(n/t)).
$$
La identidad usa $f_i=\sup_x(f_x-p|i-x|)$. Un origen ganador físico siempre alcanza el máximo de la primera fórmula. En la segunda basta $|n|\le\lceil t\rceil$ porque $g_p(c)=v(p)-p|c|$ para $|c|\ge1$ por simetría y la cota Lipschitz de $v$. Sean $A_y$ precios deterministas en un conjunto finito $J$ de cardinal $\le 1+t^k$. Entonces
$$
 \left|\mathbb E\max_{y\in J}(A_y+h_y^f(t))
        -\max_{y\in J}(A_y+\Psi_t f(y))\right|
       \le C_{p,k}\sqrt t.
 \tag{85}
$$
La cota inferior se sigue de (83) escogiendo un par determinista en el máximo de forma. Para la superior se hace la unión de §2 sobre los $|J|$ destinos y $|n|\le Dt$. Si el mayor cono $Q$ de esos destinos excede $Dt$, el exceso está acotado por $(1+p)Q$ dado que $\Psi_t f(y)\ge f_y$ y $h_y^f(t)\le f_y+(1+p)Q$. La cola factorial multiplicada por $|J|$ da costo exponencial.

Para la interpolación lineal $\widetilde f$ de $f$, la cantidad $\Psi_t f(y)$ difiere de $\sup_{|s|\le1}(\widetilde f(y-ts)+tg(s))$ a lo sumo en $p$. En efecto,
$$
                  g_p(c)=\max_{|s|\le1}\{g(s)-p|c-s|\}.
$$
Una desigualdad resulta de $g(s)\le v(r)-rs$ para todo $|r|\le p$. Para la otra, si $p>0$ y el minimizador de $v(r)-rc$ es interior, se toma $s=c\in\partial v(r)$. Si el minimizador es $p$, hay $s\in\partial v(p)$ con $s\le c$, y en $-p$ se toma $s\ge c$. En cada caso se obtiene igualdad por dualidad. Para $p=0$ es inmediato. Así el supremo continuo con $g_p$ coincide con el de $g$ por Lipschitz de $\widetilde f$. Redondear el desplazamiento real al entero más cercano cuesta a lo sumo $p$ por las dos constantes Lipschitz.

## 4. Una sola ventana para todas las entradas

Para $p,k,A$ fijos como antes, $A>0$ ahora el orden de la probabilidad de fallo y $|J|\le1+t^k$, se tiene simultáneamente para todo $y\in J$ y todo dato real $p$-Lipschitz
$$
             |h_y^f(t)-\Psi_t f(y)|\le C_{p,k,A}\sqrt t
 \tag{86}
$$
salvo probabilidad $\le C_{p,k,A}t^{-A}$. Sólo $J$ debe fijarse de antemano. En efecto, en $Q\le Dt$ el máximo para la lectura real se puede tomar sobre $|n|\le Dt$ uniformemente en el perfil, por el origen físico de algún óptimo. La misma restricción rige para el perfil determinista de comparación. La diferencia se acota entonces por
$$
       \max_{y\in J,\ |n|\le Dt}
             |P^p_{y-n,y}-t g_p(n/t)|.
$$
Por (83), (71) y unión sobre sitios este último máximo es a lo sumo $C_{p,k,A}\sqrt t$ salvo el fallo indicado. El evento sólo usa un número finito de pares y el control de los conos. Fuera del recinto puede pagarse el error uniforme por $C_p(t+Q)$, ya que tanto la lectura como su comparación quedan por encima de $f_y$ y sus excesos se controlan respectivamente por $(1+p)Q$ y $t v(0)+p\lceil t\rceil$. Por tanto la norma de cada orden fijo del error simultáneo es $O_{p,k,q}(\sqrt t)$, eligiendo el orden de fallo suficientemente grande y aplicando Cauchy. Se puede tomar la comparación con el supremo continuo de §3 al costo determinista allí indicado.

La variable de error simultáneo es medible. De hecho, como observó la revisión de este capítulo, si $B=\max(Q,\lceil t\rceil)$,
$$
 \sup_{\operatorname{Lip}(f)\le p}\max_{y\in J}|h_y^f(t)-\Psi_t f(y)|
 =\max_{y\in J,\ |n|\le B}|P^p_{y-n,y}-t g_p(n/t)|.
$$
La desigualdad superior es la comparación de máximos sobre el conjunto común de desplazamientos. Para la inferior se elige para cada par $y,n$ el perfil $f_i=-p|i-(y-n)|$. Su lectura es el núcleo penalizado y su comparación es $t g_p(n/t)$ por la constante Lipschitz $p$ en el desplazamiento de la función de comparación. El máximo de la derecha es sobre sitios enteros y admite una representación numerable.

El máximo sobre cualquier conjunto no vacío de estos terminales con los mismos precios en ambas lecturas hereda la cota, aun si se escogen los precios y la entrada observando la ventana. El evento de comparación es común y la parte determinista se evalúa en la entrada así elegida. La concentración más fina (67) respecto de una media condicional sí requería independencia.

Para la semilla, (74) y (84) dan a su vez en todo compacto $K\subset\mathcal I$
$$
 \mathbb P\{|H_{0,t}(x,y)-t g((y-x)/t)|>C_{K,A}\sqrt t\}
                                         \le C_{K,A}t^{-A}
 \tag{87}
$$
para cada $A>0$, contando como fallo la falta de conexión por (10). Esta cota no requiere estimar el error en el frente aleatorio.
