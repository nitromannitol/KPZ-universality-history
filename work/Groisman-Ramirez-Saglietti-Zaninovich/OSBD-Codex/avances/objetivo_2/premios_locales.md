# Imponer premios localizados en una losa breve

**Propósito.** Se construye un evento de probabilidad positiva uniforme en los relojes de OSBD en que se pueden cobrar premios de tamaño prescrito en una o dos regiones separadas. Se consigue un cobro común para cada pareja de caminos que obtienen casi todo el premio en la misma región. No hace falta conocer la densidad de una ley límite.

Suponemos (CU) uniformemente en un compacto interior $K$. Usamos la coordenada transversal respecto de una característica, en unidades de $R=S^{2/3}$, y los premios centrados físicos en unidades de $B=S^{1/3}$. En esta página $x,y$ son coordenadas **ya divididas por $R$**, $U$ el premio de un camino **dividido por $B$** y $D$ la oscilación de su coordenada transversal en las mismas unidades de espacio. Las traslaciones y las fases fraccionarias son arbitrarias deterministas. En una losa de duración $\sigma S$ se trata de todas las trayectorias que atraviesan la losa. Usamos $\xi=1/20$.

## 1. Enunciado

Existe $H_0$ fijo según $K$ con la siguiente propiedad. Dados
$$
  H_{\max}\ge H_0,\quad L\ge1,\quad 0<\varepsilon<1/10,\quad
             A\ge1,\quad 0<r<1,\quad 0<\pi<1,
$$
consideramos uno o dos centros en $[-A,A]$ separados por al menos $10r$ y una asignación de valores $H_i\in[H_0,H_{\max}]$ a los centros. Para **todo** $\sigma$ suficientemente pequeño y $S$ suficientemente grande según $\sigma$ existen un evento $E$ de sólo los relojes en los radios $r$ de los centros y un evento $G$ de la losa completa tales que
$$
                \mathbb P(E)\ge p>0,\qquad
                \mathbb P(G^c\mid E)\le\pi .
 \tag{Premios}
$$
El número $p$ puede depender de los parámetros fijos y de $\sigma$, sin depender de $S$, centros, alturas ni $\rho$. En $E\cap G$ se cumplen estas condiciones.

* Cada camino pertenece a una de dos clases. Si es activo en $i$, permanece en el radio $r$ de ese centro y tiene $U\le H_i+\varepsilon$. Si es inactivo, tiene
$$
             U\le\varepsilon(1+|x|)^\xi-L D
 \tag{Inactivo}
$$
para su extremo inicial $x$. La cota con el extremo final también vale.
* Para cada centro hay un camino activo con $U\ge H_i-\varepsilon$.
* Dos caminos activos en el mismo centro $i$, ambos con $U\ge H_i-1$, cobran al menos una marca común. Tanto la clasificación activa como la intersección para esos caminos se pueden verificar con los relojes en el radio $r$ de $i$.

La distinción local del último punto se usa como sigue. En dos ambientes con los mismos relojes en esos radios y el mismo evento $E$, las conclusiones sobre cobros comunes incluyen las parejas formadas por un camino de cada ambiente si se dan los éxitos $G$ en ambos. La asignación $H_i$ y los parámetros de la construcción se mantienen iguales en ese uso.

## 2. Un componente de altura grande o pequeña

Dividiremos la losa en una cantidad fija de componentes muy breves separados por conectores. Un componente dura $\alpha S$, con $\alpha$ positivo muy pequeño. En este apartado trabajamos con un solo centro y un radio auxiliar $b>0$ mucho menor que $r$. Sea el núcleo la banda de radio $b/10$ y la banda de control la de radio $b$.

Sea $p_l$ la probabilidad de un camino de premio $U\ge l$ contenido en el núcleo y $q_l$ la de uno de ese umbral con las dos puntas en la banda de control. Para cualquier lista finita de $l>0$ fijos, para $\alpha$ suficientemente chico y $S$ suficientemente grande según $\alpha$, por [relleno §1](relleno.md), (Costos), se tiene
$$
 e^{-C_0 l^{3/2}/\sqrt\alpha}\le p_l\le q_l
                 \le e^{-d_0 l^{3/2}/\sqrt\alpha},\qquad
                         q_l\le C_1 p_l .
$$
El argumento allí con $l\ge1$ sirve para todo $l>0$ fijo, pues el umbral en unidades propias $l/\alpha^{1/3}$ se hace grande. Para el máximo con las puntas en la banda de control, la ocurrencia disjunta tiene probabilidad $\le q_l^2$ por [coalescencia §2](coalescencia.md). Así, para cada $l_0>0$ fijo, se puede tomar un $J\in[l_0,C_2 l_0]$ tal que
$$
                  q_J^2+q_{C_3 l_0}=o_\alpha(1)\,p_{1.2J}.
 \tag{Eleccion}
$$
Las constantes $C_2,C_3$ son uniformes, incluso en $l_0$ y $b$, aunque los umbrales para $\alpha,S$ sí dependen de ellos. En efecto se usa la lista geométrica de razón $1.2$ de la prueba de (Costos) con $d_1$ proporcional a $l_0^{3/2}$. Se toma luego $C_3$ suficientemente grande según $C_2,C_0,d_0$. La notación $o_\alpha(1)$ indica que primero se toma $S$ grande y la cota se puede hacer arbitrariamente pequeña con $\alpha$.

Imponemos inicialmente sólo el suceso creciente del núcleo a nivel $1.2J$. Dentro de la banda de control definimos $V$ como el máximo de $U$ sobre caminos contenidos en ella que **visitan el núcleo**. En ese suceso $V\ge1.2J$. Salvo una fracción $o_\alpha(1)$ de su probabilidad, $V\le C_3 l_0$ y no hay dos caminos contenidos en la banda con cobros disjuntos que alcancen $J$ cada uno. Por (Eleccion) y una partición del rango de $V$, para cada precisión $\lambda>0$ se puede pedir todo esto y
$$
                       v_*\le V\le v_*+\lambda
$$
para algún $v_*\in[1.2J,C_3 l_0]$ determinista, conservando al menos una fracción $c_{\lambda,l_0}>0$ de $p_{1.2J}$. El evento es local a la banda de control. Se puede elegir la primera de las opciones de una lista finita que tenga la masa pedida. Todas las estimaciones se pueden hacer para centros deterministas, sin requerir que la elección de $J$ sea la misma en distintas fases de la malla.

Para el primer componente tomamos $l_0=20$. Su premio representativo $v_*$ supera su nivel $J$ en al menos cuatro. Tomamos $H_0>20C_3+2$. Para los componentes pequeños tomamos $l_0=\varepsilon/(100C_3)$, de manera que cada premio representativo sea positivo, al menos $1.2 l_0$ y a lo sumo $\varepsilon/100$. También admitimos omitir un componente pequeño en alguno de los centros. En ese caso pedimos solamente un puente de premio $U\ge-\lambda$ entre los dos sitios de sus puntas más próximos al centro, confinado a la banda de control. Su probabilidad es al menos $1/2$ por (Pu), acceso y (Tubo) de [anticoncentración](anticoncentracion.md), a $\alpha$ pequeño con los demás parámetros fijos. No se designa núcleo para el componente omitido en ese centro.


## 3. Composición de los componentes

Usamos $m$ componentes, el primero grande y $m-1$ pequeños, con $m\ge2$ suficientemente grande para que $(m-1)1.2l_0>H_{\max}$ con el $l_0$ pequeño. El número de trozos contando los conectores intermedios es $d=2m-1$. Elegimos $\lambda>0$ tan pequeña que $d\lambda\le\varepsilon/100$. Los conectores tienen duración $(\sigma-m\alpha)S/(m-1)$, con $\alpha\le\sigma/(2m)$. Tomaremos $\sigma$ chico, después $b$ chico, después $\alpha$ chico y por último $S$ grande. En los conectores exigimos en $E$ que se puedan unir todas las parejas de la banda de control de cada centro con pérdida a lo sumo $\lambda$, permaneciendo dentro de su radio $r$. La probabilidad de cada exigencia es al menos $1/2$. Basta tomar $b$ mucho menor que $(\sigma/(2m))^{2/3}$. Por [G] §14.1 y acceso el déficit simultáneo en unidades de altura de cada conector es ajustado. Su unidad de altura dividida por $B$ es $O(\sigma^{1/3})$. El confinamiento se obtiene por (Tubo) en las dos parejas extremas como en [anticoncentración §1](anticoncentracion.md), tomando $\sigma$ suficientemente chico según $r$.

Para cada centro elegimos los representantes de §2 en todos los componentes. Después del primero, tomamos los componentes pequeños sucesivos hasta que la suma de representantes iguale o supere $H_i$, omitiendo los demás. La suma queda entre $H_i$ y $H_i+\varepsilon/100$. Se hace por separado para los dos centros, si los hay. Las reglas de tiempos y los valores representativos pueden fijarse antes de pedir las alturas $H_i$. La intersección de los sucesos elegidos en los componentes y de las conexiones es $E$. Los dominios son disjuntos salvo extremos deterministas y la probabilidad es al menos una constante positiva por §2. En $E$ concatenamos los ganadores de $V$ de los componentes elegidos y los puentes designados de los omitidos a través de las conexiones pedidas. El premio es $\ge H_i-d\lambda$. El camino permanece en el radio $r$ y visita al menos el núcleo del primer componente.

## 4. Control del complemento de los núcleos

Precisamos $G$ y sus costos. Elegimos una pérdida de error $e>0$ suficientemente pequeña y una penalización $L'$ suficientemente grande según $m,L,H_{\max},A,\varepsilon,r$, con las condiciones explícitas del §5. Queremos en cada trozo el siguiente control para cada camino que no visite los núcleos que se han designado en ese trozo,
$$
                     U\le e(1+|x|)^\xi-L'D ,
 \tag{Fondo}
$$
con ambos convenios para la punta de referencia. En un conector no hay núcleos. Por (Trayecto) de [coronas §1](coronas.md) en un trozo de duración $sS$ con $s$ fijo chico, en unidades de la losa total de referencia $S$ la cota disponible es
$$
       C V_0\,s^{1/3-2\xi/3}(1+|x|)^\xi-k s^{-1/3}D
$$
con $V_0$ de momentos uniformes. En los conectores se hace el fallo tan chico como se necesite tomando $\sigma$ chico. El condicionamiento en sus éxitos locales cuesta un factor a lo sumo cuatro por conector.

Dentro de cada componente reemplazamos provisionalmente los relojes de los núcleos designados por otros ordinarios independientes. Condicionalmente en el evento $E$, la ley del fondo así completado tiene densidad acotada por una constante independiente de $\alpha,\sigma,b,S$. En efecto, en cada componente y centro no omitido, al olvidar la restricción adicional del máximo y la de cobros disjuntos queda sólo el suceso de probabilidad $p_{1.2J}$ del núcleo, independiente de todos los relojes restantes. Se pierde a lo sumo $c_{\lambda,l_0}^{-1}$ en el condicionamiento. Para los omitidos basta un factor dos. Estos argumentos se pueden aplicar por separado en cada trozo. En el fondo ordinario completo vale (Fondo) salvo un fallo tan chico como se necesite al tomar $\alpha$ chico. Por lo tanto vale para todos los caminos que evitan los núcleos designados en el componente original, salvo un fallo condicional igualmente pequeño. Se puede definir la prueba de éxito directamente por la desigualdad en esos caminos, sin retener el fondo auxiliar.

Falta controlar en cada componente los caminos que visitan algún núcleo designado y tienen oscilación $D\ge b/2$. Les exigimos (Fondo) también. El costo ordinario de un fallo es $\le C_b e^{-d_b\alpha^{-2/3}}$ a $\alpha$ chico. En efecto una oscilación entre $a$ y $2a$, $a=2^k b/2$, $k\ge0$, que visita uno de los núcleos limita el inicio a $O(1+a\alpha^{-2/3})$ celdas de ancho $R_{\alpha S}$ alrededor de ese centro. La cota que se quiere es inmediata si $U\le-2L'a$. En caso contrario el premio en unidades del componente es $\ge-2L'a\alpha^{-1/3}$ y la oscilación en unidades propias es por lo menos $a\alpha^{-2/3}$. Se aplica (ModuloCamino) con parámetro $k' a\alpha^{-2/3}$ y se suma en las celdas y en $k$, tomando $\alpha$ suficientemente chico según $L'$ y $b$. Al condicionar en los sucesos locales del componente se pierde a lo sumo $C\exp(C'/\sqrt\alpha)$ por (Costos), incluso si hay dos núcleos. El fallo sigue siendo arbitrariamente chico.

Por unión estas exigencias simultáneas dan $G$ con $\mathbb P(G^c\mid E)\le\pi$ para las elecciones en el orden indicado. Todo trozo que no está cubierto por la cota (Fondo) en esta clasificación visita un núcleo, tiene oscilación menor que $b/2$, está en la banda de control de ese centro y tiene premio a lo sumo $v_*+\lambda$ del componente correspondiente. Diremos que es un cobro localizado. La clasificación de trozos por visita y oscilación no depende de ningún reloj añadido.


## 5. Suma y marca común

Se declara activo en $i$ cualquier camino enteramente en su radio $r$ que tenga algún cobro localizado en ese centro. Los demás son inactivos. Sea $D_b$ la suma de las oscilaciones de los trozos sometidos a (Fondo). La oscilación de la trayectoria completa satisface $D\le D_b+mb$. Escribimos
$$
             M_0=2(H_{\max}+\varepsilon)+2 .
$$
El total de los mayorantes en los cobros localizados es a lo sumo $M_0$, por la elección de los representantes. Fijamos
$$
 L'\ge 10L+100(M_0+1)/r,\qquad
 d e (3+A)^\xi\le\min(\varepsilon/100,1.2l_0/10),\qquad
                 de\le\min(1,\varepsilon/100)
$$
usando el $l_0$ pequeño y $mb\le r/10$. En $E\cap G$ los ganadores de $V$ usados en §3 tienen oscilación $< b/2$ por (Fondo) y la cota inferior $1.2l_0$. Luego la concatenación del §3 es activa.

Para un camino activo en $i$ sólo hay cobros localizados en $i$. Aun omitiendo todos los términos negativos, su premio es a lo sumo $H_i+\varepsilon/100+d\lambda+de(3+A)^\xi\le H_i+\varepsilon$. Si alcanza $H_i-1$, tiene que cobrar en el componente grande de ese centro y hacerlo a nivel al menos $J$. En efecto de faltar ese aporte, o de ser menor que $J$, se perderían al menos cuatro frente a la suma de representantes, salvo el error ya acotado. Por la condición de §2 en este componente se obtiene el cobro común de cualquier pareja, incluso entre dos ambientes que comparten los relojes locales.

Para un camino sin cobros localizados, $D_b\ge D$, y se suma (Fondo) usando $|x'|\le |x|+D$ en cada punta intermedia. Basta $(1+|x|+D)^\xi\le (1+|x|)^\xi+1+D$ para obtener (Inactivo). Si tiene un cobro localizado y es inactivo tuvo que abandonar el radio $r$ de ese centro, luego $D\ge r-b$ y $D_b\ge D-mb\ge 3D/4$. Ahora
$$
 U\le M_0+de[(1+|x|)^\xi+1+D]-3L'D/4
          \le \varepsilon(1+|x|)^\xi-LD .
$$
Las mismas cotas valen con el otro extremo. Esto concluye (Premios).

**Uso condicional.** Dada una región de relojes que contenga los radios $r$ de los centros, se puede condicionar en su exterior dentro de la losa. El costo de $E$ no cambia, y salvo probabilidad exterior $\le\sqrt\pi$ el fallo condicional de $G$ dado también $E$ es a lo sumo $\sqrt\pi$, por Markov. Para opciones finitas de centros y alturas basta una unión. Se admiten además dos exteriores en los que se imponga el mismo evento local compartiendo el interior y acoplando por identidad en la región común, con cada marginal ordinaria condicional. Para los dos fallos se usa la suma. No se afirma el control para cada valor arbitrario del exterior.

