# Reunión y premios con precisión prescrita

**14 de diciembre de 2026. Objetivo B.** Usamos $S,B,R,U,D,x,y$ de [311]. La probabilidad de imponer uno o dos premios se acota inferiormente en los relojes ordinarios. La construcción permite comparar ganadores de dos ambientes que sólo coinciden en la región acondicionada.

Se adapta `../avances/auditoria_kpz/prueba/39_premios.md`, 9fd6dc7502382f2a, líneas 3–118, consultadas el 14 de diciembre. `lecturas/relleno.md`, f547c0d274156aeb, §§4–6, verifica la versión 174342d34adb23bb y precisa la ley de la muestra común. Se usan [286]–[287], [307] y [311] en las unidades del eje. Se fijan las tolerancias, radios y listas de niveles candidatos antes de los umbrales de $M,S$. Las elecciones en las listas y el prefijo pueden depender de la ley a $M,S$ dados, siempre antes de observar los relojes.

## 1. Control de tramos y reunión

De aquí en adelante en los tramos usamos $\xi=1/40$. Sigue valiendo [286, (1)] con este exponente. En el último apartado de aquella prueba basta tomar un orden de momento mayor que $100$ y $1/\xi$ para sumar los bloques, y se mantiene $\theta-1/100-2\Theta\xi>1/4$. En un tramo completo determinista de duración $aS\ge1$, $0<a\le1$, con cualquiera de las puntas como $x$,
$$
              U\le C V a^{\theta(1-2\xi)}(1+|x|)^\xi
                          -k a^{-\theta}D,                         \tag{1}
$$
simultáneamente para todos los caminos. El control $V$ tiene toda norma fija acotada independientemente de $a$. En efecto aplicando la cota en las unidades del tramo se multiplica el término positivo a lo sumo por $(B_{aS}/B)^{1-2\xi}$ y el descuento por $B/B_{aS}$. Se usa [307, (1)].

Fijemos un radio $D_0>0$ de extremos en ambos cortes de una losa de duración $S$, y $J_0>0$. Con probabilidad al menos $p_*>0$ uniforme a $M,S$ grandes se tiene simultáneamente

- para cada par de puntas en las dos ventanas, acceso y premio óptimo $U\ge J_0$,
- dos caminos cualesquiera dentro de una unidad de sus respectivos máximos en esas ventanas cobran una marca en común en el tercio medio,
- todos los óptimos exactos de todas esas parejas pasan por un mismo sitio en un mismo instante de ese tercio.

Tomemos en el centro temporal una losa de duración $\sigma S$, $\sigma<1/3$, y $r_0<1/10$ fijo en [311] con centro cero. Afuera, en las dos duraciones complementarias pedimos acceso y premios óptimos en $[-C,C]$ entre los extremos de radio $D_0$ y las puntas de $K_1$ contiguas a cada lado, además del techo $C-k_0|z|$ para cualquier punta interior $z$ libre y la exterior en la ventana dada. Esto cuesta probabilidad conjunta al menos $3/4$ a $C$ grande y $k_0>0$ chico uniformes en $\sigma$, por [287] y [307, (1)–(2)] con una punta en alguna de un número fijo de celdas.

En la losa breve exigimos $U\le1+k_0|x|$ para todos los caminos que eviten $K_0$. El ensayo es exterior a $K_0$ y su probabilidad tiende a uno al reducir $\sigma$ por (1). Exigimos también el éxito exterior de [311, §3] con constante $C+J_0$ y, al muestrear el núcleo, los cinco éxitos de allí. Por independencia temporal y la cota condicional queda probabilidad positiva uniforme a $\sigma$ pequeña fijada.

Todas las parejas alcanzan $\gamma J-2C\ge J_0$. Un camino que evite $K_0$ alcanza a lo sumo $2C+1$ y una visita con punta exterior a $K_1$ a lo sumo $2C$. Los caminos a distancia a lo sumo uno de su óptimo tienen en la losa breve ambas puntas en $K_1$ y premio al menos $\gamma J-4C-1\ge J$, dando el cobro común por [311, §3]. Para la reunión simultánea tomamos el óptimo inferior entre las puntas mínimas de ambas ventanas y el superior entre las máximas. Cada óptimo intermedio queda entre ellos en todo corte por mínimo, máximo y extremalidad como en [308, §2]. En la cara posterior física de una marca compartida por los extremos pasan todos por su fila.

## 2. Dos premios locales

Hay $H_0$ fijo con la propiedad siguiente. Dados
$$
  H_{\max}\ge H_0,\qquad L,A\ge1,\qquad 0<\varepsilon<1/10,\qquad
                    0<r_0,\pi<1,
$$
se ponen uno o dos centros en $[-A,A]$, separados al menos $10r_0$ entre sí, y se piden alturas $H_i\in[H_0,H_{\max}]$. Para toda $\sigma$ suficientemente pequeña, en duración $\sigma S$ hay un evento $E$ local a los radios $r_0$ de los centros y otro $G$ de la losa entera tales que
$$
                    \Pr(E)\ge p>0,\qquad \Pr(G^c\mid E)\le\pi.      \tag{2}
$$
El minorante puede depender de los parámetros y de $\sigma$, y es uniforme en los centros, las alturas, la traslación y $M,S$ suficientemente grandes. En $E\cap G$ cada camino de duración completa se clasifica como activo en un centro o inactivo.

- Un activo en $i$ permanece en su radio $r_0$ y tiene $U\le H_i+\varepsilon$. En cada centro existe uno con $U\ge H_i-\varepsilon$.
- Dos activos del mismo centro a nivel $\ge H_i-1$ cobran una marca común. Se permite un activo de cada uno de dos ambientes exitosos con las mismas decisiones de construcción y los mismos relojes locales en dicho centro.
- Un inactivo satisface con cualquiera de las puntas como $x$
$$
                    U\le\varepsilon(1+|x|)^\xi-LD .                \tag{3}
$$

## 3. Componentes y conectores

Se toman $m\ge2$ componentes de duración $\delta S$ con $\delta<\sigma/(2m)$ alternando con $m-1$ conectores de la misma duración entre sí. En cada componente se usan en cada centro una banda de control de radio $b$ y un núcleo de radio $b/10$.

En un componente que se quiera usar se aplica [311, (4)] con fracción $\delta$, esos radios y nivel inicial $\lambda_0$. Se pide en el núcleo el éxito a nivel $\gamma J$. Sea $V_*$ el máximo de $U$ entre caminos contenidos en la banda de control que visitan el núcleo. Se tiene $V_*\ge\gamma J$. Se excluyen $V_*>C_3\lambda_0$ y dos caminos contenidos en la banda con premios $\ge J$ y cobros disjuntos. Por BK y [311, (4)] el costo de excluirlos es $o_\delta(1)p_{\gamma J}$. Partiendo $[\gamma J,C_3\lambda_0]$ en intervalos de longitud a lo sumo $\lambda$ y tomando el primero con masa suficiente se puede imponer
$$
          v\le V_*\le v+\lambda,\qquad
                           \gamma J\le v\le C_3\lambda_0             \tag{4}
$$
con un $v$ determinista y conservando probabilidad $\ge c_{\lambda,\lambda_0}p_{\gamma J}$ para el conjunto de requisitos. Estos sólo usan la banda de control. La fracción es independiente de las escalas y los radios.

El primer componente tiene $\lambda_0=20$, de modo que $v\ge J+4$ y $v\le20 C_3$. Tomamos $H_0>20 C_3+2$. En los siguientes $\lambda_0=l_*=\varepsilon/(100 C_3)$ y $v\in[\gamma l_*,\varepsilon/100]$. Cada componente pequeño se puede omitir en cada centro. En ese caso allí no se designa núcleo y se pide sólo un camino con premio $\ge-\lambda$ entre las dos filas más cercanas al centro, una en cada corte, sin salir de la banda de control. A $\delta$ pequeña y $S$ grande cuesta probabilidad al menos $1/2$ por [287], $B_{\delta S}/B\le C\delta^\theta$ y [311, (2)] para quitar los escapes de oscilación $\ge b/2$.

Elegimos $(m-1)\gamma l_*>H_{\max}$ y $d=2m-1$. Fijamos $\lambda$ con $d\lambda\le\varepsilon/100$. Elegiremos $\sigma$ pequeña, luego $b$ pequeño con
$$
            mb\le r_0/10,\qquad b\le(\sigma/(2m))^{2\Theta},
$$
después $\delta$ suficientemente pequeña y por último los umbrales de escala. Cada conector tiene duración $aS$ con $a=(\sigma-m\delta)/(m-1)$ entre $\sigma/(2m)$ y $\sigma$. En cada centro pedimos conectar todas las parejas de la banda de control con premio $\ge-\lambda$ sin salir de su radio $r_0$. Su probabilidad es $\ge1/2$. En efecto $bR/R_{aS}$ está acotado y $B_{aS}/B\le C\sigma^\theta$. Por [287] se asegura el piso y el acceso, quitando por [311, (2)] los escapes con oscilación $\ge r_0/2$ a ese piso. Se logra uniformemente al reducir $\sigma$ antes de elegir $b,\delta$.

En cada centro se eligen los representantes de (4) para todos los componentes, y se conserva el primero y un prefijo de pequeños hasta que la suma llegue o supere $H_i$. Así la suma queda en $[H_i,H_i+\varepsilon/100]$. Los posteriores se omiten. Estas decisiones dependen sólo de las leyes y parámetros. El evento $E$ exige los éxitos indicados para los componentes elegidos, los omitidos y los conectores. Tiene el minorante de (2) por independencia en regiones disjuntas y [311, (1),(3)] a $\delta$ fija. Concatenando maximizadores de $V_*$ y puentes de los omitidos mediante los conectores se gana al menos $H_i-d\lambda$ en el radio $r_0$ de cada centro.

## 4. Condicionamiento y clasificación

Se eligen $e>0$ pequeño y $L'$ grande antes de $\sigma$. Llamamos localizado a un trozo del camino con visita a un núcleo designado y oscilación $< b/2$ en ese trozo. En un conector no hay núcleo designado. El evento $G$ exige en cada trozo para todo camino del trozo no localizado y ambas puntas de referencia
$$
                         U\le e(1+|x|)^\xi-L'D .                   \tag{5}
$$

Para los que no visitan núcleos designados, en cada componente completamos provisionalmente el fondo sustituyendo sólo esos núcleos por Poisson independiente. Dado $E$, la ley del componente así completado tiene densidad acotada respecto de la ordinaria con constante independiente de $\delta,b,\sigma,M,S$. En efecto para integrar una función no negativa del exterior de los núcleos y de las muestras frescas se conservan en el numerador sólo los éxitos en los núcleos originales, de probabilidad el producto de los $p_{\gamma J}$, independientes del fondo completado. El denominador del componente es al menos ese producto por las fracciones de (4) y un factor $1/2$ por cada omitido. Los demás trozos se cancelan por independencia. Para los conectores basta el factor cuatro. Los caminos considerados no cambian al completar. Por (1) la probabilidad condicional de algún fallo de (5) entre ellos es tan pequeña como se quiera al reducir $\sigma$ en los conectores y $\delta$ en los componentes.

Para visitas con oscilación $\ge b/2$, fallar (5) exige $U\ge-L'D$. Por [311, (2)] con $b$ fijado, el costo ordinario en cada componente es $o_\delta(1)e^{-H N_l}$ para todo $H$ fijo con $l=1$ allí. El costo de condicionar en los requisitos de ese componente es $\le C\exp(C' N_l)$ por [311, (1),(3)] para la lista fija, aun con dos centros. Se elige $H>C'$ y se reduce $\delta$. Por unión sobre los $d$ trozos queda (2).

Un trozo localizado se queda en su banda de control y tiene premio $\le v+\lambda$. Es activo en $i$ un camino contenido en el radio $r_0$ del centro $i$ con algún trozo localizado en él. Los demás son inactivos. Sea $M_0=2(H_{\max}+\varepsilon)+2$, cota del total de premios localizados incluso sumando ambos centros. Fijamos
$$
    L'\ge10L+100(M_0+1)/r_0,\qquad
             de(3+A)^\xi\le\min(\varepsilon/100,\gamma l_*/10).
$$
En $E\cap G$ los ganadores de $V_*$ son localizados pues de lo contrario (5) en la banda de control daría menos que $\gamma l_*$. El concatenado en cada centro es por tanto activo. Un activo sólo puede cobrar trozos localizados de su centro y tiene premio a lo sumo
$$
                H_i+\varepsilon/100+d\lambda+de(3+A)^\xi .
$$
Si alcanza $H_i-1$ debe cobrar en el primer componente al menos $J$ pues, de lo contrario, se perderían al menos cuatro frente al primer representante, salvo los errores ya sumados. La exclusión de dos certificados disjuntos en la banda de control del primer componente da el cobro común, también para dos ambientes que comparten los relojes y las decisiones locales.

Para el inactivo sin trozos localizados sumamos (5). La suma de oscilaciones domina a $D$ y en cada punta intermedia se usa
$$
                 (1+|x|+D)^\xi\le(1+|x|)^\xi+1+D ,
$$
dando (3). Para el inactivo con algún trozo localizado hubo una salida del radio $r_0$ de su centro. Así $D\ge r_0-b$ y la suma de las oscilaciones de los trozos no localizados es $\ge D-mb\ge3D/4$. Entonces
$$
 U\le M_0+de[(1+|x|)^\xi+1+D]-3L'D/4
                      \le\varepsilon(1+|x|)^\xi-LD .
$$

Finalmente, dado el exterior de una región determinista de la losa que contiene los radios de los centros, la probabilidad de $E$ se conserva. Por Markov, salvo un conjunto de exteriores de probabilidad $\le\sqrt\pi$, el costo de fallo de $G$ condicionado además en $E$ es $\le\sqrt\pi$. Para varias opciones prefijadas se suman las excepciones antes de elegir. Para dos exteriores buenos se usa una misma muestra interior con ley ordinaria **dada la pareja de exteriores**, con $E$ y las decisiones comunes. Dado $E$ los costos de ambos fallos suman a lo sumo $2\sqrt\pi$. $\square$
