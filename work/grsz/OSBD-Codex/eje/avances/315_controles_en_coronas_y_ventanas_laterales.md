# Controles en coronas y ventanas laterales

**14 de diciembre de 2026. Objetivo B.** Hacemos simultáneos los controles necesarios para elegir las ventanas de intervención con los relojes. Seguimos con el equilibrio ordinario, $h$ de [314] y las unidades de [307]. Aún no se condiciona en un punto marcado ni en una separación elegida.

## 1. Cajas buenas

Sean $0<a_1<a_2$, $A_0,H,\epsilon>0$ fijos y $N=\log_2 n$. Consideramos a lo sumo $n^{A_0}$ centros deterministas $(z,u_0)$ de fila y época reducida. Para cada índice entero $a_1N\le j_1\le a_2N$ escribimos
$$
         S=2^{j_1},\quad B=B_S,\quad R=R_S,\quad
         x=i-z-(t-u_0),\quad \xi=1/40 .
$$
La caja es el intervalo $|t-u_0|\le4S$ con todas las filas. Para $M,n$ suficientemente grandes, con probabilidad $1-O(n^{-H})$, para **cada centro** y salvo a lo sumo $\epsilon N$ índices valen en toda la caja los controles siguientes con constantes fijas.

1. Para cualquier subintervalo de duración $s$, con $\delta=(1+s)/S$ y $D$ la oscilación transversal dividida por $R$, todo camino satisface con $x$ la posición de cualquiera de sus puntas
$$
       Z/B+k_*\delta^{-\theta}D
                    \le C\delta^{\theta/2}(1+|x|/R)^\xi.            \tag{1}
$$
Desde cada fila inicial hay un camino que cumple (1) con $-Z$ en lugar de $Z$ y referencia en esa punta. También lo hay hacia cada fila final con referencia final.
2. Para una misma ancla aditiva $b_*$ en toda la caja,
$$
                      |h(t,i)-b_*|\le C B(1+|x|/R)^{3/4}.          \tag{2}
$$

Se incluyen los dos lados de las marcas. En §4 se permiten ensayos adicionales de un lado del centro. Adaptamos `../avances/auditoria_kpz/prueba/41_coronas.md`, 37a6de390ae7ee37, líneas 3–110, verificado en `lecturas/coronas.md`, 9590ef00c149b581, §§2–3, consultados el 14 de diciembre. La base son [288] y [310], [313]–[314], sin supuesto de uniformidad interior.

## 2. Sumar los tramos

Para cada $k\ge0$ usamos los dos intervalos a distancias temporales de $u_0$ entre $2^k$ y $2^{k+1}$ y agregamos a $k=0$ el intervalo central de longitud dos. Sea $W_k$ el máximo de los controles de [313] para estos dos o tres intervalos, con el mismo eje y las unidades de cada duración. Son independientes entre índices por medibilidad en las respectivas losas. Para la caja $j_1$ exigimos
$$
          W_k\le L_0\,2^{(j_1+2-k)\theta/16}
                                \qquad (0\le k\le j_1+1).          \tag{3}
$$
El número de índices fallidos por un $k$ está acotado por
$$
          (3+(16/\theta)\log_2^+(W_k/L_0))\,\mathbf1_{\{W_k>L_0\}} .
$$
A cualquier parámetro exponencial fijo, sus momentos exponenciales tienden uniformemente a uno al aumentar $L_0$, por [313] a un orden fijo suficientemente alto y $M$ sobre el umbral correspondiente. Para que fallen más de $\epsilon N/3$ cajas por ese centro, la probabilidad es $O(n^{-H-A_0-2})$ por Markov exponencial en la suma sobre $k\le a_2N+1$, tomando primero el parámetro grande y luego $L_0$ grande.

Partimos cada trayectoria en los intervalos indicados. Para el camino de existencia concatenamos las conexiones desde la punta prescrita, que puede ser la final. Si $D_*$ es la suma de las oscilaciones de los trozos en unidades de $R$, se tiene $D_*\ge D$ y cada punta intermedia está a distancia transversal a lo sumo $D_*R$ de la prescrita. Para un trozo de longitud $s'_k$ en un intervalo de duración $T_k=2^k$ ponemos $\sigma_k=T_k/S$. La duración excepcional de dos sólo cambia factores fijos. En las unidades de la caja y bajo (3), el término positivo de [313], aparte de $C L_0(1+|x|/R+D_*)^\xi$, tiene factor a lo sumo
$$
             \sigma_k^{-\theta/16}(B_{T_k}/B)^{1-2\xi}
                                 \min(1,\delta/\sigma_k)^{1/4}.
$$
Esto usa $(1+s'_k)/T_k\le\min(2,\delta/\sigma_k)$ y la comparación espacial por $R/R_{T_k}$. Si $T_k>S$ las unidades son comparables. Como $\theta(1-2\xi-1/16)>1/4>\theta/2$, por [307, (1)] la suma geométrica a ambos lados de $\sigma_k=\delta$ es $O(\delta^{\theta/2})$. Para el descuento de cada oscilación en unidades de $R$ el factor es al menos
$$
                    d(B/B_{T_k})((1+s'_k)/T_k)^{-\theta}
                                           \ge d'\delta^{-\theta}.
$$
En el término positivo se absorbe $C L_0\delta^{\theta/2}D_*^\xi$ en la mitad del descuento total más $C_{L_0}\delta^{\theta/2}$ por $\delta\le9$ y $\xi<1$. Los premios se suman exactamente. Esto da (1) y las dos conexiones.

## 3. Una excepción espacial con memoria acotada

En el corte $t_0=u_0-4S$ tomamos $b_*$ igual a la altura centrada de la fila más cercana al eje. En los intervalos de longitudes $\ell_m=4\cdot2^m R$, $m\ge0$, centrados en esa fila usamos [314] con $b=L_0 2^{m/4}$. La oscilación permitida es $2 L_0 B\,2^{3m/4}$, suficiente para (2) allí considerando para cada fila el menor intervalo que la contenga.

Para cada $k,m$ el evento de cobertura del fallo de [314] cuesta a lo sumo
$$
             C_q(2^k L_0 2^{m/4})^{-q}
$$
y sólo consulta las últimas $C2^k L_0^2 2^{m(1/2+1/(2\theta))}S$ unidades antes de $t_0$. En efecto $B_S=\sqrt R$ y se invierte [307, (1)] para acotar $t_p(\sqrt{\ell_m})/S$. Asociamos al ensayo el intervalo de enteros $[j_1,j_1+l]$ con
$$
       l=\lceil C'+k+2\log_2 L_0+(1/2+1/(2\theta))m\rceil.
$$
A $C'$ fijo grande, ensayos asociados a intervalos disjuntos usan relojes disjuntos, pues la época más remota del primero queda a distancia de $u_0$ menor que $4\cdot 2^{j_1+l+1}$. Uniendo para cada $j_1,l$ las parejas $k,m$ asociadas se consigue un costo
$$
              \le C_q'2^{-q(l+1)}\quad (l\ge\log_2 L_0)
$$
para cada orden fijo, elevando el orden inicial, ya que $l+1\le C''(1+k+\log_2 L_0+m/4)$ y el número de parejas por $l$ crece a lo sumo polinómicamente en $l+1$.

Si fallan más de $\epsilon N/3$ índices para este centro, escogemos un intervalo testigo por índice y extraemos una subfamilia disjunta eligiendo sucesivamente uno más largo y descartando los que lo intersecan. Los descartados junto con él se cubren por el intervalo triplicado, de modo que la suma de cardinales $l+1$ elegidos supera $\epsilon N/9$. En cada familia disjunta prefijada se multiplican costos por independencia. Por unión, insertando el peso $2^{a(l+1)}$ y luego olvidando la disjunción en la suma numérica, se gasta a lo sumo
$$
   2^{-a\epsilon N/9}
     \left(1+\sum_{l\ge\log_2 L_0} C_q'2^{-(q-a)(l+1)}\right)^{1+a_2N}.
$$
Elegimos $a$ grande, $q>a+1$ y al final $L_0$ grande para conseguir $O(n^{-H-A_0-2})$.

Para propagar (2) desde $t_0$ fijamos la posición final $x$. Por (1) la posición inicial en unidades $R$ tiene módulo $\le |x|/R+D$ y el descuento lineal absorbe la contribución inicial en $D^{3/4}$ para el mayorante. Para el minorante se toma la conexión hacia el sitio dado y se aplica la misma absorción a la pérdida $-Z/B$ más la del perfil de entrada. La propagación por máximos da (2) en toda la caja. La unión sobre centros conserva el costo requerido.

## 4. Ensayos de un lado

Se puede reservar el tercio restante de las excepciones para una cantidad fija de grupos de pruebas. En cada grupo se usan intervalos de un solo lado de $u_0$ a distancias entre $dS$ y $D_0S$ con $0<d<D_0$ fijos. Se pide, en el mismo sentido para todo el grupo, una de estas condiciones.

- El evento se conoce al final físico del intervalo y tiene probabilidad de fallo $\le p$ dada la historia hasta su comienzo.
- Se conoce por los relojes desde su comienzo físico y tiene probabilidad de fallo $\le p$ dados los relojes desde su fin.

Se requiere poder elegir $p$ suficientemente pequeño sin mover $d,D_0$. En cada clase de índices módulo $l_0$ con $2^{l_0}>D_0/d$ los intervalos son disjuntos. Para $m$ índices prefijados en la clase el costo de que fallen todos es $\le p^m$ por la torre en el sentido indicado. Para más de $\epsilon' N$ fallos en el grupo y centro basta el mayorante
$$
                   l_0 2^{1+a_2N}p^{\epsilon' N/l_0}.
$$
Se reparte el presupuesto en tolerancias $\epsilon'$ y se elige $p$ suficientemente chico. Dentro de un grupo se pueden unir pruebas sobre los mismos relojes, pagando su cantidad en el costo condicional. No se condiciona en los éxitos de otros grupos.

## 5. Déficit

Para una trayectoria de $(s,i)$ a $(t,k)$ ponemos
$$
                \operatorname{def}=h(t,k)-h(s,i)-Z .
$$
Es no negativo por maximización y aditivo en cada corte. En una caja buena un camino con una de las puntas en un compacto en unidades $R$ y déficit a lo sumo $A B$ permanece en otro compacto y, en todo subintervalo de su dominio,
$$
        |x(t')-x(s')|\le C_A R ((1+|t'-s'|)/S)^\theta .            \tag{4}
$$
En efecto (1) y (2) dan $D\le C_A+C'(1+D)^{3/4}$, luego $D$ acotado. Cada tramo tiene déficit $\le A B$, de modo que en él $Z\ge-C_A B$ por (2). Reaplicando (1) obtenemos (4), incluyendo los lados de las marcas.

Para la continuidad espacial de las alturas en un compacto en un lado del centro podemos propagar desde un corte anterior a distancia comparable del mismo lado, por ejemplo a $dS/2$ del lado positivo o $-2D_0S$ del negativo. Por (4) todos los óptimos hacia la ventana quedan en un compacto mayor y se puede recortar la entrada a ese conjunto común. Se paga el fallo del acceso y del módulo de los puentes en [288] con un ensayo del mismo lado sobre los puentes sin interpolar. La interpolación sólo sirve para estimar su ley. Se amplía la caja como al final de esta sección si el corte anterior quedara fuera. En concreto, para cualquier $\lambda,p>0$ se puede fijar $\rho>0$ y luego los umbrales para tener oscilación $\le\lambda B$ a distancias $\le\rho R$ en cada tiempo de la ventana, con fallo de la prueba de puentes $\le p$ y bajo los controles de caja.

Para [310] se puede usar de igual modo una entrada de equilibrio reanclada en su propio corte, o en la lectura inversa una lista de premios posteriores determinada por los relojes desde el corte tardío. Las pruebas se hacen con entradas acotadas en soporte, ambas listas conjuntamente medibles en la historia o en el futuro indicados. Una lista vacía puede sustituirse por una fija para el ensayo, usando la conclusión sólo cuando exista un candidato real. La elección inferior no se altera si se retiene el sitio de entrada elegido.

Por último se permiten escalas $\lambda 2^{j_1}$ con $\lambda$ en un compacto fijo positivo, y ampliaciones por un factor fijo, cambiando las constantes. En efecto se usan las cajas de índices $j_1+k_0$ que las contengan, con $k_0$ fijo, [307, (1)] y un ensanche fijo del rango de índices. Para los ensayos laterales basta conservar un intervalo fijo de razones de distancias al centro y tener los costos condicionales para las pruebas efectivamente pedidas. $\square$
