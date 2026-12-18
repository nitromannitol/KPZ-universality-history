# 099 · Ajustar dos premios y asegurar encuentros

15 de diciembre de 2026, versión 1. BD clásico en $\mathbb Z$, adhesión lateral, relojes ordinarios independientes de Poisson de tasa uno y retorno al mismo reloj. Este argumento desarrolla revisiones/barreras_contacto.md, versión de las 02:32 del 15 de diciembre, desde «Un premio que obliga a cobrar la misma marca» hasta «Dos consecuencias». Adapta ../avances/auditoria_kpz/prueba/39_premios.md y ../eje/avances/312_reunion_y_premios_con_precision_prescrita.md del 14 de diciembre. Usamos 086 v1 §6, 089 v1 §§1–2, 091 v1 §§1–4, 092 v1 §§2–3 y 096 v1 §§1–4.

## 1. Dos premios dados con tolerancia

Trabajamos en las unidades de 091 §1 a precio $r$ en un compacto interior. Sea $S$ la duración de referencia, $B=B_S$, $R=R_S$, $c=v'(r)$ y $U=Z/B$. En una losa determinista de duración $\sigma S$ usamos coordenada transversal $x=(i-\bar c t-x_0)/R$ con $t$ la fecha física y $x_0$ real determinista. Se permite $\bar c=c$ o $|\bar c-c|S=o(R)$ uniforme. El premio conserva $r,v(r)$ exactos. Sea $D$ el diámetro en $x$ con las dos caras de cada marca.

Damos uno o dos centros $z_i$ en $[-A,A]$ separados por al menos $10r_0$ cuando hay dos, con $A\ge1$ y $0<r_0<1/10$. Sean $0<\varepsilon,\pi<1$, $L_1\ge1$ y niveles $H_i\in[H_0,H_{\max}]$, con $H_0$ una constante según el compacto de precios. Para $\sigma$ suficientemente pequeño y luego $S$ suficientemente grande existen sucesos $E$ en la unión de los radios $r_0$ de los centros y $G_0$ en la losa completa tales que
$$
               \mathbb P(E)\ge p_\sigma>0,\qquad
               \mathbb P(G_0^c\mid E)\le\pi .
 \tag{719}
$$
Los umbrales y la cota son uniformes en centros y niveles con los parámetros fijos, incluyendo traslaciones. En $E\cap G_0$ se clasifican todos los caminos de duración completa como activos en un centro o inactivos, con las propiedades siguientes.

* Los activos en $i$ permanecen en su radio $r_0$ y su premio satisface $U\le H_i+\varepsilon$. Alguno da $U\ge H_i-\varepsilon$.
* Dos activos en el mismo centro que alcanzan cada uno el nivel solicitado menos uno usan una marca física común, admitiendo llegadas por salto. La afirmación vale también entre dos muestras que comparten los relojes del radio $r_0$ y la primera prueba local en ese centro, con la misma geometría. Los niveles de las dos muestras pueden diferir.
* Los inactivos satisfacen en cualquiera de sus puntas $x$
$$
                     U\le \varepsilon(1+|x|)^\xi-L_1 D ,
 \tag{720}
$$
con $0<\xi<\theta/8$.

La clasificación se usa para forzar la elección de un centro en la propagación de máximos. La denominaremos puerta. No se fija una marca particular para toda la familia de rutas.


## 2. Una pieza breve

En una pieza de duración $\delta S$ y alrededor de un centro usamos los radios $b_0/10$ para el núcleo y $b_0$ para la banda de control, a fijar antes de reducir $\delta$. Se tienen (692)–(698) de 096 con $\sigma$ de allí igual a $\delta$ y $\rho=b_0/10$. Para el eje aproximado esto resulta también de la prueba de esas fórmulas. La variación del eje respecto de uno exacto trazado desde la cara inicial de la pieza en su centro es $o(R)$, por tanto $o(R_{\delta S})$ para cada $\delta$ ya fija. En (694) se enlazan las filas más cercanas al centro con esa tolerancia, en (696) se puede reducir a la mitad el diámetro pedido y ensanchar en una unidad la banda que se toca. La comparación de bandas de (697) sigue usando traslaciones enteras con el mismo eje aproximado.

Para $l_*>0$ fijo, $a=6/5$ y $J$ de (698), imponemos una prueba en la banda de control.
1. Se da el éxito de $p_{aJ}$ de 096 dentro del núcleo.
2. No hay en la banda de control dos trayectorias completas de la pieza con $U\ge J$ cada una y con listas de marcas usadas disjuntas.
3. El máximo $V$ de $U$ sobre caminos completos de la pieza contenidos en la banda de control que visitan el núcleo es $\le C_4 l_*$, con $C_4$ de (698).

La probabilidad de la conjunción es $\ge p_{aJ}/2$ por (698) para $\delta$ pequeño, pues el fallo de 2 cuesta $\le q_J^2$ por BK y el de 3 cuesta $\le q_{C_4 l_*}$. El máximo se calcula con ambas puntas libres en la banda de control. Para cualquier $\lambda>0$ fija se puede imponer además
$$
                        v\le V\le v+\lambda,\qquad
                        v\in[aJ,C_4 l_*],
 \tag{721}
$$
manteniendo una probabilidad $\ge d_{\lambda,l_*}p_{aJ}$. Basta elegir una parte de una partición en intervalos de longitud a lo sumo $\lambda$ con masa máxima. Todo se elige según la ley previa al sorteo. Se pueden fijar las opciones de modo covariante por traslaciones permitidas de los relojes, tomando en cada caso la primera válida en un orden prescrito.

## 3. Suma de piezas

Tomamos $H_0>20C_4+2$. Dividimos la losa en $m\ge2$ piezas de duración $\delta S$ alternadas con $m-1$ conectores, todos éstos de duración $(\sigma-m\delta)S/(m-1)$, con $\delta<\sigma/(2m)$. En cada centro la primera pieza tiene $l_*=20$, así que $v\ge J+4$. En las otras se usa $l_*=\varepsilon/(100 C_4)$. Elegimos $m$ fijo tan grande que $(m-1)a\varepsilon/(100 C_4)>H_{\max}$. Se elige $\lambda>0$ con $(2m-1)\lambda\le\varepsilon/100$. La primera prueba de cada centro es independiente del premio particular solicitado.

Para cada centro retenemos la primera pieza y a continuación las necesarias para que la suma de sus $v$ llegue por primera vez a $H_i$. El exceso es a lo sumo $\varepsilon/100$ por el límite superior de las piezas pequeñas. En cada una de las demás piezas se pide, en lugar de la prueba de §2, sólo el enlace en el radio $b_0$ entre los dos sitios más próximos al centro en las dos caras con $U\ge-\lambda$. Las piezas retenidas son deterministas a parámetros y premios dados.


En cada conector y centro exigimos poder enlazar todos los pares de posiciones en sus dos caras de radio $b_0$ sin salir del radio $r_0$ y con $U\ge-\lambda$. El coste de fallo por centro y conector es $\le1/2$ al fijar $\sigma$ suficientemente pequeño y después $b_0$ pequeño con
$$
             mb_0\le r_0/10,\qquad b_0\le(\sigma/(2m))^{2\Theta}.
$$
En efecto por (654) los extremos están en un compacto en las unidades propias del conector. Por (622), (625) y la malla de 092 §2, la pérdida simultánea cuesta en primera norma $O(\sigma^\theta)$ en unidades de $B$ con piso, y hay acceso con fallo exponencial en la duración. Para asegurar el radio, un óptimo que alcanza $-\lambda$ y se escapa debe tener diámetro $\ge r_0-b_0$ y por (655) a escala $S$ necesitaría una constante $V$ arbitrariamente grande al reducir $\sigma$. Basta la versión en la losa del conector tras cambio de unidades. Para las piezas sin prueba retenida la probabilidad de enlace es también $\ge1/2$, pues se piden dos sitios determinados y podemos reducir $\delta$ después de $b_0$.

Tomamos para $E$ la conjunción de las condiciones locales retenidas, los enlaces de las piezas omitidas y las conexiones entre piezas. Todo se comprueba en el radio $r_0$ de su centro, incluyendo en la restricción las dos caras de las marcas. Por (697), (693), (721) e independencia de regiones separadas, la primera cota de (719) vale después de fijar $\sigma,b_0,\delta$ en ese orden. La cota inferior puede ser muy pequeña, pero es uniforme para $S$ suficientemente grande.

## 4. Control de todos los otros tramos

En la duración completa de un trozo, pieza o conector, llamaremos localizado al segmento que visita el núcleo de una prueba retenida en esa pieza y tiene diámetro menor que $b_0/2$. Así queda dentro de su banda de control, y ningún segmento de conector es localizado. Como $G_0$ pedimos que todos los demás segmentos que atraviesan un trozo completo satisfagan en ambas puntas
$$
                 U\le e_0(1+|x|)^\xi-L'D ,
 \tag{722}
$$
con los parámetros pequeños o grandes que se indican al final, fijados antes de elegir $\sigma$.

Si se evitan todos los núcleos de pruebas retenidas en la pieza, podemos completar esos núcleos con copias ordinarias independientes. La ley de la pieza completada dado $E$ tiene densidad acotada respecto de la ordinaria por una constante independiente de $\delta,b_0,\sigma,S$. En efecto, por independencia de los trozos sólo cuentan las pruebas de esa pieza. En el numerador de una esperanza de función no negativa de la pieza completada mantenemos de cada prueba retenida sólo el éxito interior de $p_{aJ}$. Es independiente de los relojes que integran la pieza completada. Esos factores se cancelan con los del denominador salvo las constantes de (721) y de las piezas omitidas. En un conector basta una densidad cuatro por las probabilidades de enlace. Todo segmento que evita los núcleos subsiste con sus cobros en el completado, aunque la trayectoria se haya escogido tras ver las pruebas.

En la ley ordinaria para un trozo de duración $sS$ con $0<s\le1$, usando (655) en sus unidades, (654) y $|\bar c-c|s S/R_{sS}=o(1)$, para ambas puntas y todos los segmentos completos,
$$
               U\le C V s^{\theta(1-2\xi)}(1+|x|)^\xi
                                             - k s^{-\theta}D .
$$
La familia de $V$ tiene normas uniformes. Por tanto el fallo de (722) en los segmentos que se tratan por completación tiene probabilidad condicional arbitrariamente pequeña, primero en conectores al reducir $\sigma$ y luego en piezas al reducir $\delta$.


Para un visitante de un núcleo retenido con $D\ge b_0/2$ que viola (722), basta (696) con $\rho_*=b_0/2$ y $C_*\ge L'$ ampliado para los radios a tocar. El coste de condicionar en las pruebas de esa pieza es a lo sumo $C\exp(C'N_{20})$ por (697), (693) y (721), usando (692) a duración $\delta S$. Las pruebas en dos centros añaden sólo un factor fijo en el exponente. Esto se absorbe con (696) al reducir $\delta$ a $b_0$ fijo. Sumando sobre todos los trozos queda la segunda cota de (719).

## 5. Clasificación

En $E\cap G_0$ llamemos activo en $i$ a un camino que permanece en el radio $r_0$ de ese centro y tiene algún segmento localizado allí. Sean
$$
 \begin{aligned}
   M_0&=2(H_{\max}+\varepsilon)+2,\qquad
             L'\ge 10 L_1+100(M_0+1)/r_0,\\
   (2m-1)e_0(3+A)^\xi&\le
                    \min\{\varepsilon/100,\ a\varepsilon/(1000 C_4)\}.
 \end{aligned}
$$
La concatenación de los máximos $V$ de las piezas retenidas con los enlaces de las piezas omitidas y los conectores da un activo. En efecto cada máximo visita el núcleo, permanece en la banda de control y supera el techo de (722) por la cota en $e_0$, luego es localizado. Se consigue premio $\ge H_i-\varepsilon$. En cualquier activo los localizados sólo pueden corresponder a ese centro. Sumando las cotas $v+\lambda$ en ellos y (722) en los restantes se obtiene $U\le H_i+\varepsilon$. Si $U\ge H_i-1$ necesariamente en la primera pieza se tiene premio $\ge J$. De otro modo se pierde al menos $4$ respecto de su $v$, sin poder compensarlo con los errores y el pequeño exceso. Por §2 dos de tales caminos en el mismo centro comparten una marca, aun en dos muestras que comparten el radio y la primera prueba.

La suma de premios de los segmentos localizados en cualquier trayecto es a lo sumo $M_0$. Si es inactivo y tiene localizados, ha salido del radio de algún centro de localización y $D\ge r_0-b_0$. La suma de los diámetros de los no localizados es al menos $D-mb_0\ge3D/4$. Si no hay localizados esa suma es al menos $D$ y se prescinde de $M_0$. En (722) toda referencia intermedia tiene módulo $\le|x|+D$ con $x$ cualquiera de las dos puntas exteriores. Por tanto el total positivo de los términos en $e_0$ cuesta a lo sumo $(2m-1)e_0((1+|x|)^\xi+1+D)$. Se obtiene (720) con las elecciones indicadas.

## 6. Una reunión en el tercio medio

En una losa ordinaria de duración $S$ para cualquier radio $A_2$ fijo, con probabilidad $\ge p_c(A_2)>0$ se cumplen simultáneamente las dos propiedades siguientes.
* Todos los pares de filas en radio $A_2$ en las caras inicial y final se conectan con $U\ge0$.
* Cada par de óptimos entre esas puntas, con parejas de filas posiblemente distintas, comparte una marca en el tercio medio.

Insertamos una puerta de un centro en cero y duración $\sigma S$ en medio de la losa. En los dos intervalos complementarios exigimos (655) con $V$ fijo y en el compacto de extremos ampliado en dos unidades acceso y valores absolutos acotados por $C_0$ en unidades de $B$, con oscilación del núcleo $\le1/20$ al cambiar la punta interior en el radio $r_0$. Podemos fijar $V,C_0$ grandes y $r_0$ pequeño antes de $\sigma$ para tener probabilidad conjunta $\ge1/2$ por (657), pues ambos intervalos tienen duración comparable con $S$. En caso de eje aproximado se ajusta el marco por $o(1)$ entre caras, fijando el radio con holgura.


Los trayectos inactivos en la puerta tienen un techo fijo para el total por (720) con $\varepsilon\le1/20$, $L_1=1$ y (655) en los dos intervalos, usando las puntas exteriores y absorbiendo el crecimiento sublineal de la posición en los descuentos. Para $H$ suficientemente grande se obtiene para todas las parejas un premio positivo mayor que ese techo por un activo que cobra $\ge H-1/20$ en la puerta. Si otro activo ganara menos que $H-1$ en ella, no sería óptimo pues al cambiar los dos extremos interiores cada conector varía en a lo sumo $1/10$. Luego todo óptimo tiene en la puerta premio al menos $H-1$. Por §1 se da la coincidencia pedida, con probabilidad uniforme inferior por independencia temporal y (719) con $\pi\le1/2$.

En particular en ese suceso todos los óptimos pasan por un sitio común en alguna fecha en el tercio medio. En efecto el óptimo inferior de las filas mínimas y el superior de las máximas en ambos extremos acotan a todos los demás por mínimo y máximo y consistencia de los premios entre puntas, como en 092 §3. La cara física posterior de su marca común da la misma posición en los dos y por tanto en todos. Esta consecuencia usa la actualización de una sola columna. No se necesita que todos los caminos lleguen ahí desde la misma columna anterior.
