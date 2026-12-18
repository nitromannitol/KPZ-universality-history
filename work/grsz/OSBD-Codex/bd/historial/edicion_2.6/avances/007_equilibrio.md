# 007 · Equilibrios minimizantes y límite del flujo

14 de diciembre de 2026, versión 2. BD lateral clásico en toda la recta. Usamos 001 v2 §§1,4,5, 002 v2 §1 y 003b v2 §2. Esta vía no usa (31) ni (36). Se adapta el principio variacional de `../notas/A/OSBD_integrabilidad_bulk.md` §3 de la copia del 14 de diciembre. Para la unicidad se utiliza una comparación entre mínimos y máximos de dos campos de pendientes. No se presupone invariancia inicial en el problema plano.

## 1. Costo y existencia

Para $\eta_i=h_{i-1}-h_i$ sea $a_i=\max(1,\eta_i,-\eta_{i+1})$. Una ley admisible es invariante por traslaciones espaciales y por evolución temporal con relojes frescos de tasa uno, y tiene $\mathbb E|\eta_0|<\infty$. Usamos las pendientes enteras o, separadamente, reales con la misma actualización. Se reconstruyen las alturas anclando $h_0(0)=0$ y después se mantienen esas coordenadas, sin reanclar al medir la corriente. Para un dato invariante en espacio e integrable, la media $r=\mathbb E\eta_0$ se conserva. En efecto si $J_i(t)=h_i(t)-h_i(0)$, entonces $\eta_i(t)=\eta_i(0)+J_{i-1}(t)-J_i(t)$ y las corrientes tienen la misma media. Los primeros momentos en tiempo acotado son finitos por el cono independiente de la entrada y la cota del máximo de diferencias iniciales por la suma de los módulos en el cono, más la longitud máxima de listas.

En una ley admisible el flujo medio es $j=\mathbb E a_0$ y $\mathbb E J_i(t)=jt$ por compensación. Por Jensen condicionando en los relojes futuros, $jt\ge m_r(t)$ en la notación de 002, luego $j\ge v(r)$. Para $|c|<1$ usaremos el costo local
$$
 C_c(\eta)=\frac{1+c}2\,a_0+\frac{1-c}2\,a_{-1}-c\eta_0
       \ge \frac{1-|c|}2|\eta_0|.
$$
La desigualdad usa $a_0\ge\eta_0^+$ y $a_{-1}\ge(-\eta_0)^+$. En ley admisible,
$$
              \mathbb E C_c=j-cr\ge v(r)-cr\ge g(c).
 \tag{37}
$$
La igualdad requiere $r=R(c)=-g'(c)$ por 003b y $j=v(r)$.

Para obtener igualdad iniciamos en $h_i(0)=\lfloor -ri+U\rfloor$, donde $r=R(c)$ y $U$ es uniforme en $[0,1)$ independiente. Los gradientes son invariantes por traslaciones con la media deseada. El perfil dista a lo sumo uno de la recta, luego por composición del máximo, $\mathbb E J_0(t)/t\to v(r)$. Lo mismo vale con la recta exacta real. Para las leyes de gradientes promediadas en tiempo en $[0,T]$, la media del costo converge a $g(c)$ por compensación y conservación.

Por coercividad hay ajuste en toda coordenada y en el producto numerable, tomando cotas por coordenada con probabilidades de fallo sumables. Todo límite subsecuencial es invariante en espacio y tiempo. La propiedad de Feller utilizada aquí se sigue porque cada lista finita de coordenadas finales sólo consulta un conjunto finito aleatorio de coordenadas iniciales y la actualización es continua. Se aplica convergencia dominada a funciones continuas acotadas y se traslada el intervalo de promedio una duración fija. Por truncación del costo continuo y no negativo, todo límite satisface $\mathbb E C_c\le g(c)$. Es por tanto admisible y minimizante por (37). Además los costos son uniformemente integrables a lo largo de la subsucesión, por convergencia en ley y de sus medias al valor límite. Esto vale también para el módulo de cada gradiente.

## 2. Mínimo y máximo en acoplamiento estacionario

Sean $\eta,\xi$ dos campos admisibles acoplados de forma conjuntamente invariante por traslaciones y por relojes comunes. Tal acoplamiento existe promediando en tiempo desde el producto, por ajuste de las marginales fijas y Feller. Arranquemos otros dos procesos desde $l=\eta\wedge\xi$ y $u=\eta\vee\xi$, coordenada por coordenada en los **gradientes**. Por el orden de 001,
$$
             l(t)\le\eta(t)\wedge\xi(t),\qquad
             u(t)\ge\eta(t)\vee\xi(t).
$$
En cada coordenada las esperanzas de ambos lados coinciden por conservación y estacionariedad conjunta. Así ambas desigualdades son igualdades casi seguramente en todo tiempo, usando primero tiempos racionales y luego continuidad por la derecha. Las marginales de $l,u$ son admisibles.

Antes y después de cada marca, en cada coordenada la suma de $l,u$ coincide con la suma de $\eta,\xi$. Aplicándolo en la coordenada que envía la masa a su vecina se obtiene $a_i(l)+a_i(u)=a_i(\eta)+a_i(\xi)$ justo antes del anillo. Compensación y estacionariedad dan
$$
                  j_l+j_u=j_\eta+j_\xi .
 \tag{38}
$$
La igualdad no sería una identidad algebraica válida para dos pares arbitrarios de gradientes.

Si las primeras leyes minimizan para $c_1\le c_2$ respectivamente, denotando por $r$ con subíndice la media correspondiente, la suma de los costos de $l,u$ a esas direcciones es
$$
 g(c_1)+g(c_2)-(c_2-c_1)(r_\eta-r_l).
$$
En efecto $r_u-r_\xi=r_\eta-r_l\ge0$. Por (37) los dos costos tienen que ser mínimos y $r_l=R(c_1)=r_\eta$, también a direcciones iguales. De $l\le\eta$ se concluye $l=\eta$ casi seguramente y $\eta\le\xi$. En la misma dirección ambas leyes son iguales y todo acoplamiento estacionario común es diagonal. Esto prueba unicidad entre minimizantes y orden cuando se comparan direcciones. Se puede trabajar en pendientes reales incluyendo las enteras, de modo que el minimizante es siempre entero. Denotamos su ley por $\nu_c$. Si $R$ es constante en algún intervalo, las leyes coinciden allí por orden y por igualdad de sus medias. No se afirma unicidad para leyes que sólo tienen igual media.

## 3. Convergencia sin promedio temporal

Acoplemos la entrada de §1 y una muestra independiente de $\nu_c$ con relojes comunes. Todo límite de los promedios en tiempo del par es un acoplamiento estacionario con ambas marginales minimizantes, por §1, luego diagonal por §2. Por la integrabilidad uniforme probada en §1 y la segunda marginal fija, la distancia media de una coordenada, promediada en tiempo, tiende a cero. Esa distancia es no creciente por (4), por lo que
$$
            \mathbb E|\eta_0(t)-\xi_0(t)|\longrightarrow0 .
 \tag{39}
$$
Lo mismo vale para dos copias inicialmente independientes de la ley minimizante. En este caso, en la construcción estacionaria en tiempo bilateral, dos realizaciones a tiempo cero dadas las marcas de $(-t,0]$ se pueden generar partiendo de entradas independientes en $-t$. Por (39) la esperanza de la varianza condicional de cada indicador de un valor entero de una coordenada tiende a cero. La convergencia de martingalas de esas esperanzas condicionales prueba que el campo es función de los relojes pasados. Las versiones se pueden trasladar conjuntamente en el espacio por unicidad de la esperanza condicional y numerabilidad. Se deduce mezcla bajo traslaciones espaciales, aproximando dos eventos por funciones de conjuntos finitos de relojes. No se necesita una tasa.

También hay uniformidad en (39) sobre compactos de direcciones para la entrada de recta exacta, o para la redondeada con fase uniforme. En efecto el acoplamiento ordenado de §2 da distancia media $|R(c)-R(c')|$ entre las leyes estacionarias en tal acoplamiento. Para las rectas iniciales exactas se tiene esa misma distancia, y para las redondeadas con fase común en general basta una cota continua en el origen en cada coordenada fija. Más directamente, a tiempo $t$ fijo el costo en (39) depende continuamente de $c$. Se comparan las dos parejas con las entradas estacionarias en acoplamiento ordenado independiente de la fase común y de los relojes. En cualquier caja finita los perfiles iniciales anclados convergen coordenada a coordenada en primera media, también para la fase por ausencia de átomos en los cortes. Las cotas de primer momento son uniformes en las coordenadas para los gradientes. Truncar el cono con su cola factorial uniforme a $t$ fijo justifica la continuidad del costo. La monotonía en $t$, la compacidad y la continuidad del límite cero concluyen la uniformidad.

## 4. Aplicación vertical

Por simetría $R(0)=0$ y el dato inicial es precisamente el plano. Si $j_T=b'(T)$, por Lipschitz del máximo y (39),
$$
               j_T\longrightarrow v(0),\qquad
   \liminf_{T\to\infty}\frac{\operatorname{Var}B_T}{\log T}
                         \ge \frac{v(0)^2}{2}.
 \tag{40}
$$
Aquí se usó (7) de 001. El muestreo es ordinario en sitio y tiempo deterministas. El resultado no identifica el orden de la varianza.

Si la forma no es constante, por (13b) y simetría la imagen de $R$ contiene un intervalo abierto alrededor de cero, y se obtienen infinitas leyes admisibles distintas. Esto último está condicionado a no constancia. No se emplea como hipótesis en la prueba por casos de la cota superior.
