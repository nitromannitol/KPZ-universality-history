# Las celdas y sus datos exteriores

**14 de diciembre de 2026. Objetivo B.** Comparamos dos distancias $n\le n'\le2n$ al mismo precio físico. Trabajamos a las unidades de [307]. Caracterizamos, a muchas escalas alrededor de la separación y del punto marcado, los datos que se conservan al renovar una región determinista. Sólo los ensayos formulados con esa información se trasladan entre las dos leyes.

## 1. Geometría

Ponemos
$$
 \begin{gathered}
     N=\log_2 n,\qquad \mathcal J_n=[N/4,N/2]\cap\mathbb Z,\qquad
                 S=2^j,\quad B=B_S,\quad R=B^2,\\
                d_j=2^{\lfloor\log_2 R\rfloor},\qquad w=d_j/R .
 \end{gathered}
$$
En el plano de época reducida $t$ y posición transversal $i-t$ se usan intervalos de largos $S,d_j$ con extremos múltiplos de esos largos, cerrados a izquierda y abiertos a derecha. Para una celda $C$ de centro $(t_C,x_C)$ en esas dos coordenadas escribimos
$$
       s=(t-t_C)/S,\quad x=(i-t-x_C)/R,\qquad
       U_C=\{|s|\le2,\ |x|\le W\}.
$$
La celda tiene anchos $1,w$ con $1/2<w\le1$. El recinto $U_C$ usa un radio fijo grande $W$. La información $\mathcal O_C$ es la sigma-álgebra generada por los relojes fuera de $U_C$. La familia numerable de fronteras deterministas no lleva marcas casi seguramente. Las pruebas de evitación consideran ambas caras de un salto. El premio normalizado de un tramo en estas coordenadas es $U=Z/B$.

A un mismo índice y precio la malla se identifica exactamente entre celdas por traslación temporal y de filas. Se desplaza el tiempo reducido en un múltiplo de $S$ y la posición transversal en un múltiplo de $d_j$, dando una traslación entera de filas. Existen los sitios $x=0$ en $s=0,\pm2$ pues $S,d_j$ son pares para $n$ grande. Las subdivisiones a índices menores se conservan por divisibilidad, incluso si el ancho espacial se repite.

Por [285, (6)] con $u=0$ y razón dos se tiene $R_{2t}/R_t\ge1+d_0$ para algún $d_0>0$ y todo $M,t$ suficientemente grandes. Basta uniformidad al divergir ambas variables, que en este rango se aplica al mismo precio reducido de [307]. Entre una celda y su hija inmediata el desplazamiento transversal del centro es $\le R/2$. Así basta $1/2+W/(1+d_0)\le W$ para la inclusión espacial de recintos. En tiempo $1/2+2/2<2$. A $k$ generaciones dentro del rango, con $q=2^{-k}$, se obtiene para cada descendiente $C'$
$$
          U_{C'}\subset U_C,\qquad
         \#\{C'\subset C\text{ de índice }j-k\}
                       =2^k d_j/d_{j-k}\le C_* q^{-(1+2\Theta)}     \tag{1}
$$
usando [307, (1)]. Se admiten índices comunes si varía la distancia.

Adaptamos `../avances/auditoria_kpz/prueba/44_datos.md`, c91e178c0ed9616e, líneas 3–121, leídas el 14 de diciembre y revisadas en `lecturas/exterior.md`, 25a62504664f21dc, §§1–4. Usamos [285], [288], [306]–[308], [312], [315] y [317]. La intensidad por fila es $M^2$ en tiempo reducido, tanto en una celda como en sus traslaciones. La lectura de [306] en §5 incluye todo el cono de la contracción.

## 2. Frecuencia y requisitos

Cuando el corte $s=2$ es anterior al presente, definimos tres listas en unidades de $B$, restando a cada una su valor en el sitio $x=0$ del corte correspondiente.

- $f$ es la altura centrada de [314] a $s=-2$ dividida por $B$.
- $P,Q$ son los premios futuros centrados divididos por $B$ a partir de $s=2$ hacia $0,n$ a época cero respectivamente.

Exigimos acceso desde el ancla para ambos destinos y dejamos $-\infty$ en los demás sitios sin acceso. Las listas son exteriores por causalidad y sustracción del ancla de $f$. Se usa el mismo centrado afín en todos los premios y alturas antes de restar las tres constantes.

Para una tolerancia $\eta>0$ fija diremos que una condición exterior se cumple con la frecuencia requerida cuando, salvo a lo sumo $\eta N$ índices, vale en las celdas correspondientes a los puntos indicados con los siguientes costos.

- En la ley ordinaria, simultáneamente en la fila $i$ de la separación de [316] y todas las épocas entre la de separación y una unidad reducida después. Se permite fallo $O(n^{-\kappa})$ para algún $\kappa>0$.
- En $\nu_n$ de [306], en el punto marcado. Se permite fallo
$$
                       C\exp(-d\log n/\log\log n).                  \tag{2}
$$

En (6) y (8) siempre se integra Poisson ordinario en $U_C$, también al evaluar estas funciones sobre un exterior marcado. Se puede repartir el presupuesto entre una cantidad fija de condiciones. Las pruebas son uniformes para $M,n$ grandes y valen igualmente para $n'\in[n,2n]$ sobre los índices comunes usando los respectivos destinos y las mismas unidades. Se trata de cotas para cada $n'$ y cada $W$ fijo, sin un evento común sobre esos parámetros. Los cambios de $\log_2 n$ en una cantidad acotada se cubren reduciendo las tolerancias o ampliando ligeramente los intervalos de exponentes en [315] y [317].

## 3. Dos posiciones de salida

Existen $D\ge2$ y $d>0$ tales que, para cada $\lambda>0$ pequeña, hay una malla finita en $[-D,D]$ y un radio $\zeta>0$ para los que se verifican con la frecuencia requerida los siguientes requisitos, con parámetros independientes de $W$.

1. Las listas están definidas y en todos los sitios
$$
                  |f(x)|,\ P(x),\ Q(x)\le D(1+|x|)^{3/4}.           \tag{3}
$$
En cada camino entre los cortes que evita $U_C$ la suma de entrada, premio $U$ y precio de salida para cualquiera de los destinos es $\le D$.
2. Hay dos puntos $\alpha<\beta$ de la malla separados por al menos $d$ tales que en los radios $\zeta$ de ambos las dos listas de salida son finitas con módulo $\le D$ y oscilación $\le\lambda$. Leyendo en los sitios más próximos con desempate hacia la izquierda se cumple
$$
                     (P-Q)(\alpha)-(P-Q)(\beta)\ge d .             \tag{4}
$$

En la ley ordinaria usamos [316, (2)] y [317, (1)] con $a=1/4,b=1/2$. En cada centro entero candidato $(i,\lfloor u\rfloor)$ probamos todas las celdas de la fila $i$ para tiempos en $[\lfloor u\rfloor,\lfloor u\rfloor+2]$. Son $O(1)$ por índice, con centros a distancias $\le S/2+2$ en tiempo y $\le R/2+2$ en transversal del centro entero. El corte $s=2$ cae al menos $3S/2-1\ge S$ después de la separación y más de $2S$ antes del presente para $n$ grande. Por monotonía y [317] con un presupuesto parcial de excepciones,
$$
                          D(t_C+2S)\ge\delta B .                   \tag{5}
$$
Aquí $D(t)$ es la pérdida de [316, (1)].

Por [315] las alturas de los cortes $s=-2,2,3$ en unidades de $B$ desde una única ancla de caja, denotadas por $h_s$, están acotadas en módulo por $C(1+|x|)^{3/4}$. Las posiciones de las dos ramas en $2,3$ quedan en un compacto $[-D_1,D_1]$ con margen de al menos dos. Se usa la caja de índice $J=j+k_0$ del centro entero con $k_0$ fijo suficiente y cambio de unidades por factores acotados. En $[2,3]$ se pide acceso y acotación de los premios entre las dos ventanas de ese compacto por [288]. Es una prueba lateral a distancias comparables con $S$ del centro entero. Los errores de estas pruebas se pagan para todas las candidatas por [315, §4].

Para el primer destino escribimos $P^0$ antes de restar el valor en cero y $F^0$ para la altura del destino con la misma ancla que $h_s$. Siempre $h_2(x)+P^0(x)\le F^0$. En el compacto la pérdida es acotada, pues se puede llegar a la rama correspondiente en $3$ y continuar por ella, con $h_2,h_3$ acotadas. En particular hay acceso y
$$
              |F^0-P^0(0)|\le C',\qquad
                        P^0(x)-P^0(0)\le C'-h_2(x).
$$
Se obtiene la cota de módulo en el compacto y el techo global. Para todo camino de la caja el valor con las listas normalizadas es a lo sumo $F^0-P^0(0)-h_{-2}(0)$, acotado por arriba. Sólo conservamos la consecuencia para caminos que evitan el recinto. Lo mismo vale para $Q$ y la cota de $f$ es directa.

Si $X,Y$ son los sitios de las dos ramas en el corte $2$, se tiene $X<Y$ y $(P-Q)(X)-(P-Q)(Y)$ es la suma de los déficits de ir desde $Y$ a cero y desde $X$ a $n$, dividida por $B$. Es al menos $\delta$ por (5). Desde todo sitio del compacto, para ambos destinos, los óptimos llegan al corte $3$ en un compacto mayor por el déficit acotado y [315, (4)]. Los premios se calculan maximizando sobre esa lista común de filas en $3$ y heredan el módulo espacial de los puentes entre ambos cortes. Por [288] en otra prueba lateral se puede pedir oscilación $\le\delta/8$ de cada precio en todo intervalo de una longitud fija pequeña. Esto separa $X,Y$ por una distancia positiva fija. Fijamos $d$ menor que la mitad de esa distancia y que $\delta/2$, y $D$ suficientemente grande. Dada $\lambda$ pedimos oscilación $\le\min(\lambda,\delta/8)$ a una longitud menor. Una malla y un radio $\zeta$ suficientemente pequeños respecto de esa longitud, de la separación y del margen del compacto dan (4). El redondeo cuesta a lo sumo $1/(2R)$ en posición.

## 4. Dos requisitos sobre probabilidades condicionales

**Fondo.** Para cada $p_0>0$ se puede fijar $L$ independiente de $W$ tal que con la frecuencia requerida
$$
              \Pr\{\text{fondo con constante }L\mid\mathcal O_C\}
                                                  \ge1-p_0 .       \tag{6}
$$
La integración usa la ley ordinaria dentro de $U_C$ para cada recinto determinista. El fondo exige en cualquier subintervalo de $[-2,2]$ de duración $\Delta$, con $\Delta'=\Delta+1/S$, oscilación transversal $D'$ en coordenadas de caja, $\xi=1/40$ y cualquiera de las puntas $x$,
$$
                 U\le L(\Delta')^{\theta/2}(1+|x|)^\xi
                                 -k_1(\Delta')^{-\theta}D'.         \tag{7}
$$
Se incluyen todos los caminos, aunque salgan del recinto, y se exige desde o hacia cada punta prescrita un enlace con $-U$ en lugar de $U$ y referencia en esa punta.

Para cada centro entero y $J$ como antes, en cada $0\le k\le J+1$, $l=J+2-k$, pedimos en las celdas candidatas
$$
              \Pr\{W_k>L_0 2^{l\theta/16}\mid\mathcal O_C\}
                                                        \le p_0 2^{-l}
$$
con $W_k$ de [315, §2] común a todos los índices y candidatos del centro. Por suma y el argumento determinista de [315, §2] basta para (6) tras ajustar las constantes por el cambio de unidades y centro. La probabilidad ordinaria de fallo de cada exigencia es a lo sumo $C_m p_0^{-1} L_0^{-m}2^{-l(m\theta/16-1)}$ por Markov. La probabilidad condicional sólo usa relojes de la corona $k$ fuera del recinto, también para $k=0$ con el intervalo central. Para cada $k$ tomamos el mayor $l$ fallido en algún índice y candidato del centro, o cero. Estas variables son independientes entre $k$, y su suma domina la cantidad de índices fallidos, pues para $k,l$ hay sólo un $j$ y $O(1)$ candidatos. A cada parámetro exponencial fijo sus momentos exponenciales tienden uniformemente a uno al aumentar $L_0$ por suma de la cota anterior en $l$, tomando antes $m$ suficientemente grande. Como en [315, §2], Markov exponencial para $O(N)$ variables da la frecuencia ordinaria, con una potencia de fallo tan grande como se quiera para la prueba sobre los centros enteros prefijados.

**Premios locales.** Se reservan tres opciones de fechas, cada una de una cantidad fija de losas breves en $[-2,2]$. Los intervalos de opciones diferentes distan al menos $\sigma_0>0$ en tiempo normalizado. Se dan por losa una cantidad acotada de ensayos deterministas de [312, (2)] con la región local de $E$ contenida en $U_C$. Al mismo índice y precio se trasladan desde una celda común. La cantidad de ensayos y $\sigma_0$ se fijan antes de reducir $\pi$ y las duraciones. Con la frecuencia requerida al menos dos de las tres opciones cumplen en todos sus ensayos
$$
                           \Pr(G^c\mid E,\mathcal O_C)\le\sqrt\pi . \tag{8}
$$
En efecto la media ordinaria de la izquierda es $\Pr(G^c\mid E)\le\pi$ por independencia de $E$ y $\mathcal O_C$. El fallo cuesta $\le\sqrt\pi$ y se lee en el exterior de la misma losa. En cada candidato a lo sumo una opción tiene algún intervalo a distancia $<\sigma_0 S/3$ de la época del centro entero. Para las demás se ensayan las losas alejadas por grupos de cada lado según [315, §4]. Se consigue la frecuencia ordinaria tomando $\pi$ suficientemente pequeño. Dos exteriores exitosos admiten una opción común.

## 5. Transferencia a la ley con punto

Se transfieren sólo los requisitos exteriores de §§3–4. En la ley $\nu_n$ sea $(i,v)$ el punto y tomemos $l=\lfloor c_0\log n/\log\log n\rfloor$ con $c_0>0$ pequeño. En el corte $m_i+k_i\le l$ de [306] se efectúa la contracción de allí y la palabra de [306, (4)]. **Toda** marca movida o añadida se mantiene dentro de cada $U_C$ asociado al punto marcado. En efecto se usan filas a distancia $\le l+2$ de $i$ por [254, §4], en el intervalo reducido $[v-M^{-2},v]$. La posición transversal varía respecto de la del punto a lo sumo $l+2+M^{-2}$, que es $o(R)$ uniformemente en los índices por [307, (1)]. El tiempo de la modificación es $o(S)$. La celda deja los márgenes necesarios dentro del recinto.

Los exteriores, los datos anclados y los máximos que evitan el recinto se conservan. También las probabilidades por integración ordinaria del interior, que se toman como funciones de cada exterior en la familia numerable. La separación resultante está en fila $i$ a época entre $v-M^{-2}$ y $v$. Por tanto un fallo de la frecuencia en la marca daría el correspondiente fallo ordinario ya acotado para la fila de separación y alguna época en la unidad reducida siguiente. En [306, (5)] aplicamos este único evento ordinario que contempla todas las posibilidades. Con $c_0$ suficientemente pequeño el factor de densidad sólo agota la mitad de la potencia de la cota ordinaria. Esto da (2). En ningún momento se usó independencia de las coronas bajo la ley marcada. $\square$
