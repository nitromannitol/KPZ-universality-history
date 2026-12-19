# Controles simultáneos en muchas escalas

En el equilibrio ordinario fijemos $0<a_1<a_2$ y $A_0,M,\epsilon>0$. Sea $N=\log_2 n$ y consideremos hasta $n^{A_0}$ centros deterministas $(z,u_0)$ de fila y tiempo, y los índices enteros $a_1 N\le j_1\le a_2 N$. Para cada índice escribimos $S=2^{j_1}$, $B=B_S$, $R=R_S$. La caja es el intervalo $|t-u_0|\le4S$ con todas las filas. La posición transversal física de la fila $i$ es $x=i-z-c(t-u_0)$. En este capítulo indicamos explícitamente cuándo la dividimos por $R$. Las alturas $h(t,i)$ están centradas, sin dividir por $B$.

Con probabilidad $1-O(n^{-M})$, para **cada** centro, salvo a lo sumo $\epsilon N$ índices, valen en toda la caja los controles siguientes con constantes fijas. Se admite $r$ en cualquier compacto interior.

- Para toda trayectoria en cualquier subintervalo de duración $s$, con una de sus puntas en posición $x$ y oscilación transversal $D$ **dividida por $R$**, ponemos $\delta=(1+s)/S$. Entonces
$$
            Z_r/B+k_*\delta^{-\theta}D
                       \le C\delta^{\theta/2}(1+|x|/R)^\xi,
              \qquad 0<\xi<\theta/8 .
 \tag{Fondo-caja}
$$
Desde cada fila de entrada existe una trayectoria con $-Z_r$ en lugar de $Z_r$ y $x$ la posición de esa fila. Hay también tal trayectoria hacia cada fila de salida con $x$ su posición.
- Con una sola constante aditiva $b_*$ para toda la caja,
$$
                   |h(t,i)-b_*|\le C B(1+|x|/R)^{3/4}.
 \tag{Entorno}
$$
Todos estos controles admiten las dos caras de las marcas con la convención de aditividad.

## Sumar por coronas temporales

Por cada $k\ge0$ tomemos los dos intervalos situados a distancias temporales del centro entre $2^k$ y $2^{k+1}$. Incluimos a $k=0$ el intervalo interior de longitud dos. Denotemos por $W_k$ el máximo de las constantes aleatorias de (Todos-tramos) y (Conexión) en estos dos o tres intervalos, con el mismo eje y usando las unidades de cada duración. Las constantes se pueden tomar funciones sólo de los relojes del respectivo intervalo, pues todas las pruebas allí se hacen en él. Por ejemplo, se puede tomar el menor entero suficiente para las desigualdades simultáneas, por agotamiento de filas y tiempos racionales con sus límites laterales en los recintos finitos. Así las $W_k$ son independientes entre índices y tienen momentos uniformes de todo orden. Para la caja de índice $j_1$ exigimos
$$
            W_k\le L_0\,2^{(j_1+2-k)\theta/16}
                          \qquad (0\le k\le j_1+1).
 \tag{Interior}
$$
Para cada $k$ hasta $a_2N+1$ el número de índices en que puede fallar esta condición por su causa es a lo sumo
$$
              \left(3+(16/\theta)\log_2^+(W_k/L_0)\right)
                        \mathbf1_{\{W_k>L_0\}} .
$$
Los momentos exponenciales de estas variables a cualquier parámetro fijo tienden uniformemente a uno al aumentar $L_0$ por las normas de $W_k$. Por Chernoff aplicado a su suma, tomando primero el parámetro suficientemente grande según $M,A_0,a_2,\epsilon$ y luego $L_0$ grande, la probabilidad de más de $\epsilon N/3$ fallos por centro es $O(n^{-M-A_0-2})$.


Cortemos una trayectoria por los intervalos de las coronas. Para la afirmación de existencia unimos conexiones sucesivas desde el extremo prescrito, que puede ser el final. Todo extremo intermedio está a distancia transversal como máximo $D_* R$ del prescrito, donde $D_*$ es la suma de las oscilaciones de los trozos en unidades $R$, de modo que $D_*\ge D$. Para un trozo de longitud $s_k'$ en un intervalo de duración $T_k=2^k$ ponemos $\sigma_k=T_k/S$. La excepción de duración dos en el centro sólo cambia factores fijos. En las unidades $B,R$ de la caja y en (Interior), el término positivo lleva, aparte de $C L_0 (1+|x|/R+D_*)^\xi$, un factor a lo sumo
$$
   C\sigma_k^{-\theta/16}
       (B_{T_k}/B)^{1-2\xi}
       \min(1,\delta/\sigma_k)^{3\theta/4}.
$$
En efecto la duración relativa con redondeo en el trozo es $\le\min(2,\delta/\sigma_k)$ y la posición se cambia de escala usando $R/R_{T_k}$. Si $T_k>S$ las unidades son comparables. La suma de los factores es $O(\delta^{\theta/2})$ por (Reloj) y la suma geométrica a ambos lados de $\sigma_k=\delta$, ya que $\theta(1-2\xi-1/16)>3\theta/4$. El factor del descuento sobre la oscilación de cada trozo en unidades $R$ es al menos
$$
              d(B/B_{T_k})((1+s_k')/T_k)^{-\theta}
                        \ge d'\delta^{-\theta}.
$$
En el término positivo se absorbe $C L_0\delta^{\theta/2}D_*^\xi$ en la mitad del descuento total más $C_{L_0}\delta^{\theta/2}$ por $\xi<1$, $\delta\le9$. La suma de premios es exacta. Esto prueba (Fondo-caja) y los dos enlaces.

## Un fallo espacial y el pasado que necesita

En el corte $t_0=u_0-4S$ sea $b_*$ la altura centrada de una fila de posición más cercana a cero. Para controlar (Entorno) allí usamos intervalos centrados en esa fila de longitudes $L_m=4\cdot 2^m R$, $m\ge0$. En (Pasado-acotado) usamos $b=L_0 2^{m/4}$. La oscilación permitida es $2 L_0 B\,2^{3m/4}$, suficiente para (Entorno) en ese corte tomando para cada posición el menor intervalo que la contenga.

Para cada par $k,m\ge0$ el costo de suceso de cobertura de un fallo es
$$
       \le C_q(2^k L_0 2^{m/4})^{-q}
$$
y sólo se usan relojes en las últimas
$$
              C 2^k L_0^2 2^{m(1/2+1/(2\theta))} S
$$
unidades antes del corte $t_0$. La segunda cota usa $B_S=\sqrt R$ e (Reloj) para acotar $t_r(\sqrt{L_m})/S$. Asociamos al ensayo el intervalo de enteros $[j_1,j_1+l]$ con
$$
           l=\lceil C'+k+2\log_2 L_0+(1/2+1/(2\theta))m\rceil .
$$
Con $C'$ fijo grande, ensayos de intervalos disjuntos usan relojes disjuntos, pues el tiempo más remoto del primero respecto de $u_0$ queda a distancia menor que $4\cdot 2^{j_1+l+1}$. Agrupando por $j_1,l$ los costos quedan acotados por $C_q'2^{-q(l+1)}$ para todo $q$ fijo y $l\ge\log_2 L_0$, elevando el orden inicial. En efecto $l+1\le C''(1+k+\log_2 L_0+m/4)$ y el número de parejas por $l$ es a lo sumo polinómico en $l+1$.


Si fallan más de $\epsilon N/3$ índices, tomamos un intervalo testigo por índice y seleccionamos una subfamilia disjunta eligiendo cada vez uno de longitud máxima y descartando los que lo tocan. Los descartados junto con el elegido se cubren por su dilatación triple. La suma de cardinales $l+1$ de los elegidos es por tanto mayor que $\epsilon N/9$. Para cualquier familia disjunta prefijada se pueden multiplicar sus cotas de probabilidad. Sumando en las familias, con $a>0$ pagamos $2^{-a\epsilon N/9}$ y multiplicamos cada costo por $2^{a(l+1)}$. La suma de estos productos se mayora por
$$
          \left(1+\sum_{l\ge\log_2 L_0}
               C_q'2^{-(q-a)(l+1)}\right)^{1+a_2 N}
$$
al liberar la disjunción después de la estimación. Se toman $a$ grande, $q>a+1$ y finalmente $L_0$ grande. Resulta otra probabilidad $O(n^{-M-A_0-2})$.

Para propagar (Entorno) desde $t_0$ por (Caminos), consideremos una posición final $x$. En la cota superior aplicamos (Fondo-caja) desde la punta final, escribiendo el módulo de la posición inicial dividido por $R$ como máximo $|x|/R+D$. La penalización lineal en $D$ absorbe el crecimiento $D^{3/4}$ del dato. Para la cota inferior usamos el enlace hacia esa posición. Si $D$ es su oscilación, en la estimación de pérdida $-Z_r/B$ se conserva el mismo descuento lineal en $D$. Se absorbe de igual manera la pérdida del dato inicial y queda (Entorno). La unión en los centros conserva el costo buscado.

## Pruebas de un solo lado del centro

Se puede reservar la fracción restante del presupuesto de fallos para un número fijo de grupos de ensayos, cada uno con relojes nuevos a distancias temporales de $u_0$ en $[d S,D S]$ de un solo lado, $0<d<D$ fijos. En cada grupo se exige una sola de las siguientes dos condiciones.

- Los eventos son medibles hasta el fin físico del intervalo y su probabilidad de fallo dada la historia hasta su comienzo es $\le p$.
- Son medibles en los relojes desde su comienzo físico y la probabilidad de fallo dados los relojes desde su fin es $\le p$.

Se requiere que $p$ se pueda fijar suficientemente pequeño sin mover $d,D$. Dividimos los índices en clases módulo $l_0$ con $2^{l_0}>D/d$. En una clase las ventanas son disjuntas. Para $m$ índices prefijados de la clase la probabilidad de que fallen todos es $\le p^m$ por la torre en la dirección correspondiente. Uniendo en clases y subconjuntos, para más de $\epsilon' N$ fallos en un grupo y centro basta el mayorante
$$
                     l_0\,2^{1+a_2 N}p^{\epsilon' N/l_0}.
$$
Se eligen las tolerancias $\epsilon'$ por grupo en el presupuesto y se obtiene el costo buscado al disminuir $p$. Dentro de cada grupo se pueden unir varias pruebas sobre los mismos relojes pagando su cantidad en el costo condicional. El número puede depender de parámetros ya fijados. No se condiciona en los éxitos de grupos anteriores.


## Déficit y localización de los datos

El déficit de una trayectoria de $(s,i)$ a $(t,k)$ es
$$
              h(t,k)-h(s,i)-Z_r(\text{trayectoria}) .
$$
Es no negativo por (Caminos) y aditivo en cada corte. En una caja buena, todo camino con una de las puntas en un compacto en unidades $R$ y déficit a lo sumo $A B$ permanece en otro compacto y en todo subintervalo cumple
$$
               |x(t')-x(s')|\le C_A R ((1+|t'-s'|)/S)^\theta .
 \tag{Camino-caja}
$$
En efecto (Entorno) y (Fondo-caja) aplicados al camino completo dan $D\le C_A+C'(1+D)^{3/4}$ y por tanto $D$ acotado. El déficit de cada tramo es a lo sumo $A B$. Sus dos alturas controladas dan $Z_r\ge-C_A B$ en el tramo. Al reaplicar (Fondo-caja) se obtiene (Camino-caja).

Para controlar el módulo espacial de la altura en una ventana compacta a tiempos a un solo lado del centro se puede partir de un corte anterior separado a distancia comparable y situado de ese mismo lado. Por ejemplo se puede usar $d S/2$ del lado positivo o $-2D S$ del lado negativo para las ventanas anteriores. Todos los óptimos hacia la ventana quedan en un compacto mayor por (Camino-caja). En el máximo para cada altura se puede entonces restringir la entrada al mismo compacto. Bastan el acceso y el módulo (Cuatro) de los puentes simultáneos para concluir, pagando su fallo con un grupo de pruebas del mismo lado.

El mismo truncamiento permite ensayar (Estabilidad) y (Rival) con una verdadera entrada de equilibrio reanclada en su propio corte para no usar el futuro, o en sentido inverso con listas de premios posteriores dadas por los relojes desde el corte tardío, sin usar el pasado. Una lista vacía se puede sustituir por una fija para el ensayo, usando la conclusión sólo cuando hay un candidato real. El truncamiento no altera la elección inferior si retiene el sitio de entrada elegido.

Finalmente, en los controles de las cajas se admiten escalas $\lambda 2^{j_1}$ con $\lambda$ en un compacto fijo de $(0,\infty)$, y ampliaciones por un factor fijo. Se trabaja en las cajas de índice $j_1+k_0$ que las contengan, con $k_0$ fijo suficiente, cambiando las constantes por (Reloj) y ensanchando el rango de índices en una cantidad fija. Para los ensayos laterales basta mantener las ventanas dentro de un intervalo fijo de razones de distancias como antes.

