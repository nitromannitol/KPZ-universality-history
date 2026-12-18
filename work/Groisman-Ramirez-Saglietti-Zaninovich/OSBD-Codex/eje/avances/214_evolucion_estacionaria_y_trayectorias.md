# Evolución estacionaria y caminos desde el horizonte

**14 de diciembre de 2026.** Se acopla la evolución ordinaria a partir de un corte con la del horizonte estacionario. Se obtiene un error de potencia uniforme para las alturas. Para trayectorias se fija la lista de destinos antes de ver el ambiente.

## 1. Enunciado

Tomamos $n\to\infty$ entero, $n\le\ell^\nu$ con $\nu\ge1$, $\ell\to\infty$. Sean $K=(n/2)^{3/2}$, $T=K\ell$, $W=n$, $S=\sqrt\ell K^{1/3}$ y $r=r(1/\ell)$, $v=v(r)$. Usamos las pendientes $r_\xi=r-2S\xi/n$ y la ley conjunta ordinaria de [212]. Escribimos
$$
 \begin{split}
     j(t,y)&=\lfloor Kt+ny\rfloor,\\
     U_\xi(t,y)&=\frac{h_{j(t,y)}^{r_\xi}(Tt)-h_0^{r_\xi}(0)
                              -Ttv+rj(t,y)}{S},\\
     Y_\xi(t,y)&=\sup_{x\in\mathbb R}\{G_\xi(x)+L(x,0;y,t)\},
                    \qquad Y_\xi(0,y)=G_\xi(y),
 \end{split}
$$
con $G$ el horizonte de [212] y $L$ un paisaje independiente de $G$. Se usa $H=-\infty$ sin acceso en las composiciones. A tiempo físico $Tt$ se incluyen las marcas hasta entonces.

Hay $\rho>0$ según $\nu$ tal que con $Q=n^\rho$ vale lo siguiente. Para una lista determinista de a lo sumo $Q$ índices $|\xi|\le Q$ se puede realizar un acoplamiento en que, salvo probabilidad $\le C Q^{-2}$,
$$
          \max_{\xi}\ \sup_{\substack{|y|\le Q\\t=0\ \text{o}\
                            Q^{-20}\le t\le Q}}
                 |U_\xi(t,y)-Y_\xi(t,y)|\le Q^{-50}.             \tag{1}
$$
Se puede sustituir la ventana $|y|\le Q$ por $|y|\le Q^{10}$. Conjuntamente se conserva la comparación de [209, (2)] con el mismo $L$ en tiempos físicos efectivos no negativos.

Para una lista determinista de a lo sumo $Q$ ternas $(\xi,t,y)$ con esos índices, $|y|\le Q$ y $Q^{-1}\le t\le Q$, casi seguramente existe para cada una una única geodésica $\gamma_{\xi,t,y}$ desde la entrada $G_\xi$ hasta $(y,t)$, incluyendo la maximización en el origen. En la misma estimación de fallo, simultáneamente para la lista y para **todo** camino óptimo estacionario desde el corte cero en OSBD hacia $j(t,y)$,
$$
          \sup_{0\le u\le t}
            \left|\frac{\pi(Tu)-Ku}{n}-\gamma_{\xi,t,y}(u)\right|
                           \le C Q^{-1}.                          \tag{2}
$$
La posición $\pi$ permite las dos lecturas en las marcas. En (1)–(2) el horizonte y el paisaje son conjuntos para toda la lista. Se admite que los datos deterministas varíen con la escala.

## 2. Barreras de semilla

Elegimos $\rho$ suficientemente pequeño. Se puede exigir $n^e\ge Q^{200}$ para el $e$ de [212], $n\ge Q^{5000}$ y parámetros de comparación $R\ge Q^{1000}$ en [209] y [211] para todos los tamaños de avances entre $K Q^{-21}$ y $4QK$, con las pendientes de duración entre $\ell/2$ y $2\ell$. En efecto todos están en un mismo grado polinómico fijo, por ejemplo $4\nu+4$, y los tamaños crecen al menos como $n$ para $\rho$ chico. Exigimos además $\ell^{1/1000}\ge Q^{1000}$. Usamos (1) de [212] para la entrada, independientemente del acoplamiento de [209] para los relojes posteriores y el paisaje $L$. Se puede conservar sólo la parte futura de esta segunda pareja. Todas las cotas auxiliares para los relojes de subintervalos se usan marginalmente, sin exigir compatibilidad de sus acoplamientos con otros paisajes.

En la escala $(K,T,n)$ la posición transversal de un sitio $i$ a tiempo $Tu$ es $(i-Ku)/n$. Usaremos la siguiente observación para un intervalo determinista $[u,u+d]$ de longitud $Q^{-21}\le d\le 3Q$ y una posición transversal determinista $z$ en ambos extremos. Con fallo $O(Q^{-100})$ hay acceso y **todos** los óptimos entre las correspondientes columnas redondeadas permanecen en la banda
$$
        \left|\frac{\pi(Tw)-Kw}{n}-z\right|\le C Q d^{2/3},
                        \qquad u\le w\le u+d .                   \tag{3}
$$
De hecho se traslada por la columna inicial y por el tiempo $Tu$, y se aplica [209, §3] a tamaño $Kd$, entre posiciones nominales cero a duración uno. El redondeo final puede diferir en una unidad. En unidades de ese tamaño la banda tiene radio $C Q$. La comparación de curvas para déficit cero y [183, (4)] con constante aleatoria a lo sumo $Q$ dan (3), absorbiendo los errores de redondeo.

Cuando un óptimo entre otras columnas comienza y termina estrictamente debajo de los extremos de (3), no puede superar el borde superior de (3). De hacerlo, cruzaría a un óptimo de esa pareja y volvería a cruzarlo. Se intercambia el tramo entre contactos. Los premios se conservan en suma y, como los dos eran óptimos entre sus extremos, se obtiene otro óptimo de (3) que viola la banda. Lo mismo vale hacia abajo. Los contactos se leen en el orden de las marcas, con la posición antes y después de cada una, de modo que cada cobro se asigna una sola vez. Esta comparación también vale para cualquier porción de un óptimo desde una entrada, pues esa porción maximiza entre sus propias puntas.

## 3. Recorte de todos los orígenes

Tomemos alternativamente
$$
     (B,A)=(Q,Q^8),\qquad (B,A)=(Q^{10},Q^{14}).
$$
Para todos los índices de §1, $0\le t\le Q$, $|y|\le B$, podemos exigir que **todo** origen estacionario a tiempo cero hacia $j(t,y)$ tenga valor absoluto $\le A n$ y que los caminos tengan posiciones transversales en $[-2A,2A]$, con fallo $\le C Q^{-4}$.

En efecto para $c_\xi$ de [212] se tiene $|(c_\xi T-K)/n|\le C Q$ por [208, (7)] con el mismo argumento que en [212, (3)] (aquí $W=n$). Consideremos dos destinos en tiempo $2QT$, en posiciones transversales nominales $\pm A/2$. Usamos [211, (4)] para la dirección $c_\xi$ y $K_\xi=2QTc_\xi$ con el redondeo de [212, §4]. El origen central de cada uno de estos destinos difiere de $\pm n A/2$ en a lo sumo $C n Q^2+2$. Salvo probabilidad $\le C(Q^{2/3}/A)^{3/2}$ por destino e índice, todos los orígenes hacia esos dos destinos tienen posiciones en
$$
                 [-3A/4,-A/4]\qquad\text{y}\qquad[A/4,3A/4],
$$
respectivamente. Se ha aplicado la cota con radio en columnas de orden $n A/8$, dentro del margen de §2. El costo se puede sumar sobre los $Q$ índices.

Por (3) con $z=\pm A/8$ en $[0,2Q]$ ambas familias de caminos se mantienen respectivamente por debajo de $-A/16$ y por encima de $A/16$ en todo ese intervalo, por la comparación tras (3). Si un camino óptimo estacionario hacia la ventana de interés comenzara más allá de $A$ o de $-A$ en posición transversal, debería cruzar a un camino de la familia correspondiente antes de alcanzar su destino. Al intercambiar prefijos en el contacto ambas entradas son del mismo perfil, por lo que también se conserva la suma total con entradas. Se obtendría un origen prohibido para uno de los dos destinos en tiempo $2QT$. Además por (3) con $z=\pm A$ todos los óptimos estacionarios hacia esos dos destinos permanecen dentro de $[-2A,2A]$. Si un camino de la ventana saliera de esa banda, después de la salida tendría un contacto con uno de dichos óptimos para volver a la ventana. El intercambio de prefijos daría un óptimo hacia ese destino que también sale de la banda, contradicción. A tiempo cero las afirmaciones son inmediatas. Estas pruebas son deterministas en el acierto, inclusive para un corte intermedio que coincida con una marca, leyendo el destino después de ella.

Para el límite podemos imponer el recorte de los orígenes a $[-A,A]$ en las mismas dos ventanas. En efecto, salvo probabilidad menor que toda potencia de $Q^{-1}$, en la lista
$$
                  |G_\xi(x)|\le C Q(1+|x|)\quad (x\in\mathbb R).
$$
Esto sigue por reflexión del browniano en los intervalos $[-j,j]$ y unión. Imponemos a la vez [183, (2)] para $L$ con constante $\le Q$. Para $0<t\le Q$ el valor en $x=y$ está acotado inferiormente por $-C Q(1+B)-C Q^{4/3}\log^{2/3}(2+Q+B)$. El valor en $|x|\ge A$ está acotado superiormente por
$$
       C Q(1+|x|)+C Q^{4/3}\log^{2/3}(2+Q+|x|)-(|x|-B)^2/Q.
$$
En ambas cotas se usó que $t^{1/3}\log^{2/3}(2+1/t)$ queda acotado cerca de cero. Con los exponentes elegidos el valor exterior es estrictamente menor para $Q$ grande. Los máximos se alcanzan por continuidad.

## 4. Alturas y unicidad de las curvas del límite

A $t\ge Q^{-20}$ en las ventanas de §3, la fórmula discreta para $U_\xi$ es el máximo sobre $|i|\le nA$ de
$$
            F_\xi(i/n)+U^{\rm semilla}(i/n,0;y,t),
$$
con el segundo término de [209, (1)]. Los centros y los índices se suman exactamente. El campo de semilla difiere del paisaje $L$ en $\le 2R^{-4}$ y la entrada de $G_\xi$ en $\le C n^{-5e}$. Al aproximar un origen continuo por un punto de la malla dentro de $[-A,A]$, la pérdida es a lo sumo $Q^{-60}$ con el margen de fallo requerido. Para el paisaje se usa [87, (8)] con parámetro $Q^{30}$ a distancia $\le 2/n$. Para el browniano basta reflexión y unión sobre intervalos de paso $2/n$ en la ventana, incluyendo la deriva acotada por $2Q$ en módulo. El mismo control de entrada sirve en $t=0$. Esto prueba (1).

Para una consulta determinista $(\xi,t,y)$ existe una geodésica desde la entrada porque el máximo se alcanza y hay geodésicas para todas las puntas en [183]. En cualquier corte determinista $0\le u<t$, las posiciones de todas estas curvas maximizan
$$
                  Y_\xi(u,x)+L(x,u;y,t).                         \tag{4}
$$
Se usa composición y la optimalidad global. El primer sumando, anclado en cero, es un browniano bilateral de varianza dos y deriva $2\xi$ por [BSS, teorema 2.1](https://arxiv.org/pdf/2203.13242#page=7), y es independiente de la segunda sección por incrementos independientes del paisaje y la independencia inicial. Para $u=0$ es la entrada misma. La dependencia de un ancla aleatoria no importa al restarla en todo el máximo.

En un intervalo $[-D,D]$ con $D\ge1$ la probabilidad de dos puntos a distancia $\ge b$ y a pérdida $\le p$ respecto del máximo global de (4) es, para $0<b\le1$,
$$
                        \le C D p\, b^{-3/2}.                    \tag{5}
$$
En efecto se coloca entre ellos un hueco de malla de longitud $b/4$ de una lista de $O(D/b)$ posibilidades. Los máximos restringidos en las dos partes restantes del intervalo deben diferir en $\le p$. Tras restar del perfil su valor en el borde izquierdo del hueco, esa diferencia con signo es un incremento gaussiano sobre el hueco más una variable independiente. Se condiciona en la segunda sección y en los incrementos del browniano fuera del hueco. La densidad del incremento está acotada por $C b^{-1/2}$. Esto prueba (5). Tomando $p=0$ y agotando da unicidad del maximizador en cada corte determinista y por una lista densa, unicidad de la geodésica desde la entrada. No se usa unicidad del paisaje entre dos extremos que puedan depender de él.

## 5. Trayectorias

Para cada terna de (2) partimos $[0,t]$ en $\lceil tQ^{16}\rceil$ intervalos de igual duración $d$, con $Q^{-16}/2\le d\le Q^{-16}$. En cada nodo $u<t$ la posición transversal $x$ de todo óptimo discreto está en $[-2Q^8,2Q^8]$ por §3. Por composición tenemos igualdad en el máximo discreto con ese sitio en el corte $u$. La diferencia respecto del máximo global de (4) en $x$ es $\le 3Q^{-50}$ por (1) en $u,t$ y [209, (2)] en $[u,t]$. En el sitio de corte se evalúa exactamente en $(i-Ku)/n$. El mismo radio ampliado $D=Q^{10}$ de (1) contiene la curva límite en esos nodos por la cota que sigue.

En efecto las puntas de la curva límite tienen módulo $\le Q^8$. En el acierto de §3, cada posición $z$ a tiempo $u$ dista de la interpolación lineal $p(u)$ en una cantidad que cumple
$$
       \frac{|z-p(u)|^2}{t}
         \le C Q^{4/3}\log^{2/3}(2+Q+|z|).
$$
Se restan las tres parábolas en $0,u,t$ usando [183, (2)], como en §3. Esto da $|z|\le 2Q^8$. Además en todo intervalo diádico relativo de longitud $v_0$, la diferencia entre la posición en el punto medio y la interpolación en los bordes es
$$
                \le C Q^{1/2} v_0^{2/3}
                                      \log^{1/3}(C Q^{16}/v_0)
$$
por la identidad de las tres parábolas aplicada a esa geodésica restringida, con dos factores de orden $Q^8$ dentro del logaritmo. La pendiente del interpolante inicial es a lo sumo $2Q^9$. Sumando las contribuciones por escala como en [183, (6)] y usando $\log(CQ^{16}/d)\le 16\log(CQ/d)$ una vez que $d\le1$, la oscilación en cada intervalo de paso $d$ es a lo sumo
$$
             2Q^9d+C Q^{1/2}d^{2/3}\log^{1/3}(C Q/d)=o(Q^{-1}).
$$
Aplicamos (5) con $b=Q^{-1}$, $p=3Q^{-50}$ y $D=Q^{10}$. Hay a lo sumo $C Q^{18}$ consultas y el fallo total es $O(Q^{-10})$. En el acierto, en todos los nodos las dos posiciones difieren en a lo sumo $Q^{-1}$, también al final por el redondeo.

Para controlar lo que pasa entre nodos, imponemos (3) en cada uno de esos intervalos para la malla $Q^{-1}\mathbb Z\cap[-Q^{10},Q^{10}]$. La cantidad de consultas es $O(Q^{29})$, y $C Q d^{2/3}=o(Q^{-1})$. Elegimos dos de esas posiciones, una a cada lado de las posiciones discretas de los dos nodos, con margen por lo menos $2 Q^{-1}$ y a distancia $\le 10 Q^{-1}$ de la posición de la geodésica límite al inicio del intervalo. Esto es posible por el control en ambos nodos y la oscilación ya obtenida. El argumento de intercambio tras (3) encierra todo óptimo discreto entre las dos bandas exteriores, incluyendo las posiciones antes y después de una marca. Se prueba así (2) con el fallo total afirmado.

## 6. Dependencias

La formulación procede de los caps. 32 §2 y 33 §§1–2 del tomo II de densidad fija, `../avances/objetivo_2/manuscrito_paisaje.md`, `08402d919997f285`, en la consulta del 14 de diciembre, con revisión `../avances/objetivo_2/paisaje/revision.md`, `fd6cfdfdbc8191df`, §§4, 5 y 14. Se retiene la prueba de unicidad mediante incrementos en un hueco y se cuantifica en (5). Se respeta la corrección del cap. 32 sobre la independencia respecto del **futuro** del corte. No se afirma independencia del paisaje bilateral si el perfil se construye a partir del pasado. El recorte estacionario se dedujo aquí de [211] y de semillas trasladadas de [209]. La tasa de [212] reemplaza el uso de un principio de invariancia interior. El orden lógico de esas pruebas no requiere la evolución conjunta que se acaba de demostrar.
