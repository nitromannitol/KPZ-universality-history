# 095 · Controles simultáneos en torno a un centro aleatorio

15 de diciembre de 2026, versión 1. BD bilateral clásico en $\mathbb Z$ con adhesión lateral, en la ley ordinaria de los relojes de Poisson unitarios y el equilibrio minimizante de pendiente $r$ en un compacto interior. Antecedentes de la prueba, ../avances/auditoria_kpz/prueba/40_pasado.md y 41_coronas.md y ../eje/avances/314_la_porcion_del_pasado_que_detecta_un_fallo.md y 315_controles_en_coronas_y_ventanas_laterales.md del 14 de diciembre. Usamos 001 v2 §§1–4, 007 v2 §§1–3, 085 v1 §6 con 086 v1 §13, 088 v1 §§1 y 6, 091 v1 §§1–4 y 092 v1 §3. Las aplicaciones de los ensayos laterales incluyen 094 v1 §1.

Para $c=v'(r)$ sea
$$
          H(t,i)=h_i(t)+ri-tv(r)
$$
con la misma ancla aditiva en todas las consultas. Usamos el equilibrio extendido a todos los tiempos reales. Basta la consistencia de la ley de los gradientes con relojes frescos en cada intervalo, que se obtiene por invariancia al restringir desde tiempos enteros cada vez más remotos. Los perfiles anclados en un sitio a una misma fecha se reconstruyen por los gradientes. Para comparar fechas se recuperan los cambios de altura por acumulación de las variaciones en ese sitio. En cada tiempo determinista los gradientes y la historia anterior son independientes de los relojes futuros. El valor del ancla común desaparece de todas las pruebas.

## 1. Detectar oscilación con un horizonte acotado

Fijemos una fecha $u$ y un intervalo $I$ de $L$ sitios consecutivos. Sea $t(L)=L/U(r,1/\sqrt L)$, de modo que $B_{t(L)}=\sqrt L$ por (620). Si $L$ y $b$ superan constantes fijas, hay sucesos $E_k$, $k\ge0$, que dependen sólo de los relojes indicados y satisfacen, para todo $p>0$,
$$
 \begin{aligned}
  \{\operatorname{osc}_{i\in I}H(u,i)> b\sqrt L\}
         &\subseteq \bigcup_{k\ge0} E_k\quad\text{casi seguramente},\\
    s_k&=2^k b\,t(L),\quad E_k\in\sigma(\text{relojes de }[u-2s_k,u]),\\
    \mathbb P(E_k)&\le C_p(b2^k)^{-p}.
 \end{aligned}
 \tag{687}
$$
Para la prueba escribimos $\theta,\Theta$ como en (654). A edad $s_k$ iniciamos dos rectas de precios
$$
                 z_k^\pm=r\pm v_k,\qquad
                 v_k=L^{-1/2}(b2^k)^{-\theta/2}.
$$
Sea $h=1/B_{s_k}$, $a=v_k/h$ y $m_k=U(r,v_k)$. Por (654) tenemos $a\ge d(b2^k)^{\theta/2}$. En cualquiera de los precios $z=r,z_k^\pm,z_{k+1}^\pm$,
$$
 \begin{aligned}
           U(z,h)&\le C a^{-\alpha}m_k,\\
       h^{-2}=s_k U(r,h)&\le C a^{-\alpha}s_k m_k .
 \end{aligned}
$$
Basta (619) y la inclusión del intervalo de centro $z$ y radio $v_k$ en el de centro $r$ y radio $2v_k$. Las diferencias de velocidades de dos precios sucesivos del mismo signo o del precio de nivel $k$ y el central tienen módulo $\ge d m_k$. Cada intervalo de precios así formado tiene longitud al menos $(1-2^{-\theta/2})v_k$ y un múltiplo fijo del intervalo con el mismo centro cubre $[r-v_k,r+v_k]$. Se aplica la otra desigualdad de (619) en ese centro.


Para las rectas de edades $s_k,2s_k$ y para el equilibrio de edad $s_k$ usamos (609) con **el mismo paso $h$** y horizonte $2s_k$. En el precio de cada trayectoria el radio de la estimación es
$$
          h^{-2}+2s_k U(z,h)\le C a^{-\alpha}s_k m_k .
$$
Se cumple $h\ge 4/(2s_k)$ por (654). Por consiguiente, con fallo $\le C_p (b2^k)^{-p}$ a orden arbitrario, en el corte de edad $s_k$ los elegidos hacia las puntas de $I$ están a distancia a lo sumo una fracción arbitrariamente pequeña prefijada de $s_k m_k$ de la posición dada por su propia característica. Se incluye el corte intermedio de la edad larga. También $L\le C h^{-2}$ por (654), y $a$ se hace grande desde el primer índice. Por ello en cada comparación los elegidos del mayor precio hacia todos los destinos de $I$ quedan a izquierda de los del menor. Basta usar los elegidos inferiores y su orden de 092 §3.

El incremento de altura de izquierda a derecha en cualquier par de $I$ resulta menor o igual para el mayor precio. En efecto, los elegidos del mayor precio al sitio derecho y del menor al izquierdo se encuentran en la última losa de edad $s_k$ por el orden opuesto en las dos caras. Se intercambian las continuaciones, conservando la suma de premios aun con edades distintas. Se permite sumar el mismo término $ri$ al centrar las dos salidas. Para cada par de sitios los intervalos de incrementos definidos por los signos en niveles consecutivos quedan así encajados.

Incluimos en $E_k$ el fallo de ese orden en las dos comparaciones de rectas de niveles $k,k+1$ del mismo signo. Los fallos de comparación entre rectas de nivel $k$ y el equilibrio verdadero tienen probabilidades sumables. Así, casi seguramente el equilibrio queda entre las rectas para todo $k$ suficientemente grande, y en ausencia de los $E_k$ también en el nivel cero. Agregamos a $E_0$ el fallo de oscilación $\le b\sqrt L$ en las dos salidas de ese nivel centradas por $r$. Gracias a (559) en edad afín determinista, la oscilación centrada por el propio precio tiene cola exponencial en unidades de $\sqrt L$ y el cambio de pendiente cuesta $v_0 L\le\sqrt L$. Esto completa (687) sin dar a conocer el perfil de entrada en los sucesos de cobertura.

## 2. Buena frecuencia en centros deterministas

Sean $0<a_1<a_2<\infty$, $A_0,H_0,\epsilon>0$ constantes. Para $n$ grande pongamos $N=\log_2 n$. Usamos hasta $n^{A_0}$ centros deterministas $(z,u_0)$ de sitio y fecha, y los índices enteros $a_1N\le j\le a_2N$. Por índice escribimos $S=2^j$, $B=B_S$, $R=R_S$ y $x=(i-z-c(t-u_0))/R$. Sea $0<\xi<\theta/8$.

Con probabilidad $1-O(n^{-H_0})$, para cada centro, salvo a lo sumo $\epsilon N$ índices, valen en toda la caja $|t-u_0|\le4S$ y todas las filas las propiedades siguientes, con $k>0$ y $C$ uniformes.
* Para cada trayectoria en cualquier subintervalo de longitud $s$, diámetro $D$ en coordenadas $x$ y $\Delta=(1+s)/S$, con $x$ la posición de cualquiera de sus extremos,
$$
           Z/B+k\Delta^{-\theta}D
                       \le C\Delta^{3\theta/4}(1+|x|)^\xi .
 \tag{688}
$$
En cada uno de esos subintervalos, desde cada punta inicial y también hacia cada punta final hay una trayectoria que cumple (688) con $-Z$ en lugar de $Z$ y referencia en la punta dada.
* Con una misma ancla $b_*$ para toda la caja en ese índice,
$$
                  |H(t,i)-b_*|\le C B (1+|x|)^{3/4}.
 \tag{689}
$$
Se incluyen las dos caras de las marcas. Los parámetros y presupuestos de fallo son previos a la elección de las constantes. Esto permite después centrar en un sitio y un tiempo elegidos por los relojes si se aproximan por los de la lista.

## 3. Prueba del control de tramos

Para cada centro usamos las losas a distancias temporales de $u_0$ entre $2^k$ y $2^{k+1}$ de cada lado para $k\ge0$. A $k=0$ añadimos la losa central de longitud dos. Sea $V_k$ el máximo de las constantes de (655) respectivas en las unidades de sus duraciones y con la misma recta de referencia. Las constantes se pueden tomar medibles en esas losas, por el procedimiento de 091 §2. Son independientes entre índices. Para el éxito de $j$ pedimos
$$
             V_k\le L_0\,2^{(j+2-k)\theta/16}
                         \qquad(0\le k\le j+1).
$$
El número de fallos generados por $k$ está acotado por
$$
    \mathbf1_{\{V_k>L_0\}}
       \big(3+(16/\theta)\log_2^+(V_k/L_0)\big).
$$
A cualquier parámetro fijo, el momento exponencial de esta variable tiende a uno uniformemente en $k$ cuando $L_0$ crece, por los momentos de (655). Por independencia y Markov exponencial en la suma de $k\le a_2 N+1$, la probabilidad de más de $\epsilon N/3$ fallos es $O(n^{-H_0-A_0-2})$. Basta primero elegir el parámetro grande y luego $L_0$ grande.


Para sumar, particionamos una trayectoria en las losas indicadas, concatenando en la dirección de la consulta para los enlaces de existencia. Sea $D_*$ la suma de los diámetros de los trozos en unidades de $R$. Entonces $D_*\ge D$ y la distancia a la punta dada es siempre $\le D_*$. En una losa de longitud $s_k'=2^k$, con $\sigma=s_k'/S$, el término positivo en (655) en unidades de $B$, aparte de $C L_0(1+|x|+D_*)^\xi$, está acotado por
$$
              \sigma^{-\theta/16}(B_{s_k'}/B)^{1-2\xi}
                                  \min(1,\Delta/\sigma)^{3\theta/4}.
$$
La única losa central de factor dos cambia constantes. Por (654) y $\theta(1-2\xi-1/16)>3\theta/4$, la suma geométrica a ambos lados de $\sigma=\Delta$ cuesta $C\Delta^{3\theta/4}$. El descuento multiplica cada diámetro en las unidades de $R$ al menos por
$$
       d(B/B_{s_k'})\min(1,\Delta/\sigma)^{-\theta}
                         \ge d'\Delta^{-\theta}.
$$
Se absorbe el término en $D_*^\xi$ por la mitad del descuento más $C_{L_0}\Delta^{3\theta/4}$, ya que $\Delta\le9$. Los premios se suman en ambas direcciones. Esto da (688).

## 4. Prueba del control espacial

Tomamos $b_*$ igual al valor de $H$ en la fila más próxima al eje a fecha $u_0-4S$. Para $m\ge0$ imponemos (687) en el sentido de excluir todos los $E_k$, en intervalos centrados en esa fila de longitudes enteras $L_m$ entre $4\cdot2^m R$ y $4\cdot2^m R+2$, con $b=L_0 2^{m/4}$. En éxito se tiene (689) en ese corte por la elección del menor intervalo que contiene a cada sitio. La verificación de frecuencia requiere controlar anidamientos en el tiempo.

El suceso testigo para los índices $j,k,m$ tiene probabilidad a lo sumo $C_p(2^k L_0 2^{m/4})^{-p}$. Por (654) invertido, $t(L_m)/S\le C2^{m/(2\theta)}$. Sólo se necesitan antes de ese corte las últimas
$$
                        C 2^k L_0\,2^{m(1/4+1/(2\theta))}S
$$
unidades de tiempo. Asociamos a la prueba el intervalo de enteros $[j,j+l]$, donde
$$
           l=\left\lceil C_0+k+\log_2 L_0+
                                (1/4+1/(2\theta))m\right\rceil.
$$
Con $C_0$ fijo grande, para cada centro los intervalos disjuntos requieren losas temporales disjuntas. Esto se comprueba con la fecha más remota, a distancia menor que $4\cdot2^{j+l+1}$ de $u_0$, y la más reciente, a distancia $4\cdot2^j$. Al unir las pruebas de igual $j,l$ obtenemos un coste $\le C_p' 2^{-p(l+1)}$ para cada $p$ fijo, pues $l\ge\log_2 L_0$ y $l+1\le C'(1+k+\log_2 L_0+m/4)$ y basta elevar el orden para absorber el número polinómico de pares.

Si hay más de $\epsilon N/3$ índices $j$ fallidos, elegimos un intervalo testigo por cada uno. Extraemos una subfamilia disjunta tomando cada vez uno más largo y eliminando los que lo tocan. Los eliminados caben en el intervalo triplicado, por lo que la suma de cardinales $l+1$ elegidos supera $\epsilon N/9$. Para cada subfamilia disjunta fijada se multiplican probabilidades por independencia. En la unión, introduciendo el peso $2^{w(l+1)}$ y olvidando después la disjunción en la suma numérica, resulta el mayorante
$$
     2^{-w\epsilon N/9}
       \left(1+\sum_{l\ge\log_2 L_0} C_p'2^{-(p-w)(l+1)}\right)^{1+a_2N}.
$$
Se toma $w$ grande, $p>w+1$ y por último $L_0$ grande para obtener $O(n^{-H_0-A_0-2})$.

La propagación de (689) desde la cara inferior a toda la caja es por máximos. Para cada punto final $x$ la posición inicial de una candidata está en módulo a lo sumo en $|x|+D$. En el techo (688) el descuento lineal absorbe el término en $D^{3/4}$ de la entrada. Para el piso se usa el enlace de (688) hacia el punto final con $-Z$ y la misma absorción. Esto prueba (689), y la unión sobre los centros conserva el orden de fallo pedido.


## 5. Pruebas de un lado del centro

El tercio de excepciones reservado en las dos cuentas admite un número fijo de grupos de pruebas en los que, para cada $j$, se consulte un intervalo a un mismo lado de $u_0$ entre distancias $dS$ y $D_0 S$, con $0<d<D_0$ fijos. En cada grupo se pide una de las condiciones siguientes, la misma para todos sus índices.

* Se conoce la prueba al final físico de su intervalo y la probabilidad de fallo dada la historia hasta el comienzo es $\le p$.
* Se conoce por los relojes desde su comienzo físico y la probabilidad de fallo dados los relojes desde su fin es $\le p$.

Hace falta poder fijar $p$ suficientemente pequeño con $d,D_0$ y el número de grupos fijos. En cada clase de índices módulo $l_0$ con $2^{l_0}>D_0/d$ los intervalos son disjuntos. Para $m$ índices prefijados en una clase basta la torre en la dirección indicada para acotar el coste de $m$ fallos por $p^m$. El coste de superar $\epsilon' N$ excepciones de ese grupo en cualquiera de las clases en conjunto es por tanto
$$
                    \le l_0 2^{1+a_2N} p^{\epsilon' N/l_0}.
 \tag{690}
$$
Se reparte el tercio de excepciones y se toma $p$ suficientemente pequeño. Esto permite, por ejemplo, aplicar (681) hacia adelante a dos entradas reancladas medibles en la historia, o hacia atrás a dos listas medibles en el futuro, recortadas a ventanas deterministas antes de la prueba. Si alguna es vacía se la reemplaza por una fija y se usa la conclusión sólo con las consultas reales para las que se retienen las elecciones originales. La conclusión se usa al intersectar los éxitos, sin condicionar la prueba en los otros.

## 6. Caminos de pérdida controlada

Escribimos para un trayecto de $(s,i)$ a $(t,j)$
$$
              \operatorname{def}(\pi)=H(t,j)-H(s,i)-Z(\pi).
$$
Es no negativo y aditivo en los cortes. Para cualquier trayectoria de déficit $\le A B$ con una de sus puntas en radio $A$ en la caja buena, (688)–(689) dan
$$
          D\le C_A+C'(1+D)^{3/4}.
$$
Por tanto hay un compacto de confinamiento, y en cada subtramo de duración $l$ el premio es $\ge-C_A B$ por (689) y la no negatividad de los otros déficits. Aplicando de nuevo (688),
$$
                  D_{\rm tramo}\le C_A ((1+l)/S)^\theta .
 \tag{691}
$$
En particular esto vale en todos los caminos óptimos del equilibrio en la caja, aun con puntas elegidas por los relojes.

Para una ventana de fechas a un solo lado del centro como en §5 y posiciones en radio fijo, se puede además exigir, para $\lambda>0$, oscilación espacial de $H$ de a lo sumo $\lambda B$ entre sitios a distancia $\le\rho R$ simultáneamente en todas esas fechas, eligiendo $\rho>0$ fijo pequeño. En efecto se propaga desde un corte anterior del mismo lado a distancia temporal comparable con $S$ de la ventana, por ejemplo $u_0+dS/2$ del lado positivo o $u_0-2D_0S$ del negativo. El confinamiento anterior permite restringir la entrada a un compacto común con los controles ya probados. En él se pide acceso y módulo en los puentes entre esa entrada y toda la ventana por (657), como prueba de §5 con el intervalo ampliado. La oscilación se conserva al maximizar con los valores de la misma entrada.

Se admiten cajas ampliadas por un factor fijo y escalas $\lambda_0 2^j$ con $\lambda_0$ en un compacto positivo fijo para (688)–(689) y (691). Basta incluir un número fijo de índices adicionales y evaluar en una caja diádica que las contenga, usando (654) y modificando constantes. Para las pruebas de §5 basta conservar un intervalo fijo de razones de distancias al centro para las pruebas efectivamente impuestas, con la cota de probabilidad condicional en cada una. Un desfase acotado del centro en tiempo y espacio no altera las consecuencias de (688) y (689) en cajas con margen fijo. La pérdida de exactitud por desplazamiento en una prueba de coincidencia como (681) requiere que siga dentro del radio de consultas de esa prueba.

