# Premios prescritos y reunión de trayectorias

Seguimos sin (CU), con $S,B,R,U,D$ y coordenadas transversales $x,y$ como en el capítulo anterior. En una porción de largo $aS$, $0<a\le1$ fijo, (Todos-tramos) a su duración completa da, para toda trayectoria y con cualquiera de las dos puntas como $x$,
$$
       U\le C V a^{\theta(1-2\xi)}(1+|x|)^\xi
                               -k a^{-\theta}D,
               \qquad 0<\xi<\theta/8 .
 \tag{Trozo-breve}
$$
La variable $V$ tiene normas de todo orden acotadas con constantes independientes de $a$ a $aS\ge1$. En efecto el término positivo cambia de unidades por un factor a lo sumo $(B_{aS}/B)^{1-2\xi}$ y el descuento por el factor $B/B_{aS}$. Se aplica (Reloj).

## Una reunión en el tercio medio

Para un radio de extremos $D_0$ y $J_0>0$ fijos, con probabilidad al menos $p_*>0$ uniforme para $S$ grande, se tienen a la vez estas propiedades de la losa de duración $S$.

- Cada pareja de puntas de radio $D_0$ tiene acceso y premio centrado óptimo $\ge J_0$ en unidades de $B$.
- Dos caminos cualesquiera dentro de una unidad de sus respectivos máximos cobran una marca común en el tercio medio.
- Todos los óptimos exactos de todas esas parejas pasan por un mismo sitio en un mismo instante del tercio medio.

Para probarlo, usemos en el centro temporal una losa de largo $\sigma S$, $\sigma<1/3$, con $K_0$ de centro cero y radio $r_0<1/10$. En los intervalos complementarios, de largos comparables a $S$, exijamos que entre los extremos exteriores de radio $D_0$ y los interiores de radio $10r_0$ haya acceso y premios óptimos en $[-C,C]$. Para los extremos exteriores de esa ventana exijamos también el techo $C-k|x|$ con el extremo interior $x$ libre. La probabilidad conjunta es $\ge3/4$ para $C$ grande y $k>0$ pequeño fijos independientemente de $\sigma$, por (Reloj), (Puentes) y (Exceso-total) con una punta prescrita en alguna de un número fijo de celdas.

Dentro de la losa breve, para todo camino que evita $K_0$ pedimos $U\le1+k|x|$ con $x$ la punta inicial. Es exterior a $K_0$ y su probabilidad tiende a uno al reducir $\sigma$ por (Trozo-breve). Impongamos el éxito exterior del capítulo anterior usando como constante $C+J_0$ en lugar de $C$, luego los éxitos de relleno del núcleo. Por independencia temporal y la probabilidad condicional del relleno el conjunto cuesta una probabilidad positiva uniforme para $\sigma$ pequeña fijada.

Todas las parejas alcanzan $\gamma J-2C\ge J_0$. Un camino que evita el núcleo da a lo sumo $2C+1$ y uno que lo visita con alguna punta exterior a $K_1$ a lo sumo $2C$ por (Desvío). Todo camino de los considerados dentro de una unidad del óptimo debe tener en la losa breve ambas puntas en $K_1$ y premio $\ge\gamma J-4C-1\ge J$. Por el segundo éxito de relleno, dos de ellos cobran una marca común. Consideremos el óptimo inferior entre las puntas mínimas de las dos ventanas, y el superior entre las máximas. Todo óptimo intermedio, incluso con una o ambas puntas extremas, está entre ellos en cada corte por el argumento de mínimo y máximo y la extremalidad. En la cara física posterior de una marca que los dos extremos cobran en común, todos pasan por la misma fila. Esto prueba la reunión.

## El enunciado local

Vamos a controlar además el tamaño del premio y el costo de las trayectorias que no lo cobran. Hay $H_0>0$ fijo, uniforme en cada compacto interior de pendientes. Dados
$$
     H_{\max}\ge H_0,\quad L\ge1,\quad 0<\varepsilon<1/10,\quad
     A\ge1,\quad 0<r_0<1,\quad 0<\pi<1,
$$
tomemos uno o dos centros en $[-A,A]$ a distancia entre sí de al menos $10r_0$, con premios pedidos $H_i\in[H_0,H_{\max}]$. Para toda $\sigma$ suficientemente pequeña, en la losa de duración $\sigma S$, con $S$ suficientemente grande según $\sigma$, existen un evento $E$ local a los radios $r_0$ de los centros y otro $G$ de la losa entera tales que
$$
                  \mathbb P(E)\ge p>0,\qquad
                  \mathbb P(G^c\mid E)\le\pi .
 \tag{Premios}
$$
El número $p$ puede depender de los parámetros fijos y $\sigma$, uniformemente en $S$, los centros, las alturas pedidas, la traslación y la pendiente. En $E\cap G$ se clasifica **cada** camino que recorre la losa como activo en un centro o inactivo.

- Un activo en $i$ está en su radio $r_0$ y tiene $U\le H_i+\varepsilon$. Para cada centro hay alguno con $U\ge H_i-\varepsilon$.
- Dos activos del mismo centro a nivel $\ge H_i-1$ cobran una marca en común. Esto vale también para un camino de cada uno de dos ambientes que compartan los relojes locales y las elecciones de la construcción para ese centro.
- Todo inactivo satisface, con cualquiera de las puntas como $x$,
$$
                        U\le\varepsilon(1+|x|)^\xi-LD .
 \tag{Inactivo}
$$


## Componentes de dos tamaños

Reservamos $m\ge2$ componentes de duración $\delta S$ cada uno, alternando con $m-1$ conectores de la misma duración entre sí. Se trabajará con $\delta<\sigma/(2m)$. Para cada centro y componente fijamos un núcleo de radio $b/10$ y una banda de control de radio $b$, mucho menor que $r_0$.

En un componente que se va a utilizar, aplicamos (Niveles-breves) con fracción $\delta$ y esos dos radios, a nivel inicial $\lambda_0$. Pedimos el éxito del núcleo a nivel $\gamma J$. Tomamos $V_*$ igual al máximo de $U$ entre los caminos contenidos en la banda de control que visitan el núcleo. En el éxito se tiene $V_*\ge\gamma J$. Excluimos $V_*>C_3\lambda_0$ y dos caminos **contenidos** en la banda de control con premios $\ge J$ y cobros disjuntos. Por (BK) y (Niveles-breves) esto cuesta una fracción $o_\delta(1)$ de $p_{\gamma J}$. Para una precisión $\lambda>0$ que fijaremos, podemos exigir además
$$
              v\le V_*\le v+\lambda,\qquad
                  \gamma J\le v\le C_3\lambda_0 ,
$$
para un $v$ determinista, manteniendo probabilidad al menos $c_{\lambda,\lambda_0}p_{\gamma J}$. Se parte el rango en intervalos de longitud a lo sumo $\lambda$, eligiendo el primero con masa suficiente. Esta fracción es fija, independiente de las escalas y radios. Todas las condiciones impuestas son locales a la banda de control.

Para el primer componente se usa $\lambda_0=20$, de modo que $v\ge J+4$ y $v\le20 C_3$. Elegimos $H_0>20 C_3+2$. Para los posteriores se usa $\lambda_0=l_*=\varepsilon/(100C_3)$, dando representantes en $[\gamma l_*,\varepsilon/100]$. Un componente pequeño puede omitirse en un centro. En ese caso no se designa núcleo allí y se pide sólo una conexión de valor $\ge-\lambda$ entre las dos filas más cercanas al centro en los cortes de ese componente, sin salir de la banda de control. Su probabilidad es al menos $1/2$ tomando $\delta$ suficientemente pequeña y $S$ grande. En efecto, por (Puentes) y acceso basta pagar el escape con premio $\ge-\lambda$ por (Excursión-breve).

## Componer

Fijamos $m$ con $(m-1)\gamma l_*>H_{\max}$ y ponemos $d=2m-1$, el número de trozos. Sea $\lambda$ tan pequeña que $d\lambda\le\varepsilon/100$. Escogeremos $\sigma$ pequeña, después $b$ pequeño con
$$
            mb\le r_0/10,\qquad b\le(\sigma/(2m))^{2\Theta},
$$
luego $\delta$ suficientemente pequeña y por último $S$ grande. La duración de cada conector es $aS$ con $a=(\sigma-m\delta)/(m-1)$ entre $\sigma/(2m)$ y $\sigma$. En cada centro pedimos poder conectar todas las parejas de la banda de control con pérdida a lo sumo $\lambda$, sin salir de su radio $r_0$. Esto tiene probabilidad al menos $1/2$. En efecto $b R/R_{aS}$ está acotado y $B_{aS}/B\le C\sigma^\theta$ por (Reloj). Aplicamos (Puentes) y acceso, descontando la probabilidad de una excursión con premio $\ge-\lambda$ y oscilación $\ge r_0/2$ por (Excursión-breve). Esta última cota sólo usa $b\le r_0/2$. Los requisitos para los conectores se logran uniformemente al reducir $\sigma$ antes de elegir $b,\delta$.

En cada centro elegimos los representantes de los componentes antes de exigir la altura $H_i$. Conservamos el primero y el prefijo de pequeños hasta que la suma de los representantes llegue o supere $H_i$, omitiendo los demás. Así la suma pertenece a $[H_i,H_i+\varepsilon/100]$. Las elecciones dependen de las leyes y los parámetros, sin mirar los relojes. El evento $E$ es la conjunción de los requisitos de componentes elegidos, omitidos y conectores. Por disjunción de las regiones, independencia, (Costos-breves) y las cotas de $N_l$ a $\delta$ fija, su probabilidad está acotada inferiormente como se afirmó. En $E$ concatenamos en cada centro caminos que realizan $V_*$ con los puentes de los omitidos a través de los conectores. Se gana al menos $H_i-d\lambda$ en el radio $r_0$.


## Los relojes de fondo

Sean $e>0$ pequeño y $L'$ grande, ambos fijados antes de $\sigma$. Para cada trozo pedimos que se cumpla, con ambas puntas como referencia,
$$
                        U\le e(1+|x|)^\xi-L'D
 \tag{Fondo}
$$
para todos los caminos del trozo salvo los que visitan un núcleo designado y tienen oscilación $D<b/2$. No hay núcleos designados en los conectores. La reunión de todos estos requisitos define $G$.

Para los caminos que no visitan núcleos designados usamos (Trozo-breve). Justifiquemos su uso bajo el condicionamiento. En un componente reemplacemos provisionalmente todos sus núcleos designados por relojes ordinarios independientes. Dado $E$, la ley del fondo así completado tiene densidad acotada respecto de su ley ordinaria por una constante independiente de $\delta,b,\sigma,S$. En efecto para controlar una integral no negativa del exterior de esos núcleos y de las muestras frescas mantengamos en los centros no omitidos sólo el éxito del núcleo original y olvidemos toda condición restante. La probabilidad de la condición retenida es el producto de los $p_{\gamma J}$, independiente de todo el fondo completado. El denominador en ese componente es al menos el mismo producto por las fracciones $c_{\lambda,\lambda_0}$ de los centros designados y factores $1/2$ por los omitidos. En los conectores basta un factor de densidad cuatro. Los demás trozos se cancelan por independencia.

Por tanto, para cada conector hacemos el error condicional tan pequeño como sea necesario al disminuir $\sigma$, y en cada componente al disminuir $\delta$ después de $b$. Los caminos que evitan todos los núcleos del trozo no cambian factibilidad ni premio al completar. Esto basta sin guardar las muestras frescas.

Para los caminos que visitan núcleos y tienen oscilación $\ge b/2$ hay otro cálculo. Fallar (Fondo) implica $U\ge-L'D$. El costo ordinario de un fallo en un componente es por (Excursión-breve) $o_\delta(1)e^{-M N_l}$ para cualquier $M$ fijo, con $l>0$ fijo en la duración del componente. Al condicionar en los eventos de ese componente, incluso con dos centros, el costo en densidad es a lo sumo $C\exp(C' N_l)$ por (Costos-breves) y (Tasa-breve) para la lista fija. Escogemos $M>C'$ y reducimos $\delta$. Por unión en los $d$ trozos conseguimos $\mathbb P(G^c\mid E)\le\pi$.

## Verificación de los premios

Un cobro localizado es un trozo con visita a un núcleo designado y oscilación $<b/2$. Permanece en la banda de control de ese centro y su valor está acotado por $v+\lambda$. Llamamos activo en $i$ a un camino contenido en el radio $r_0$ de ese centro con al menos un cobro localizado en él. Los demás caminos son inactivos. En $E\cap G$ los trozos no localizados cumplen (Fondo).

Pongamos $M_0=2(H_{\max}+\varepsilon)+2$, mayorante del total de los premios localizados aun si se cobran en centros distintos. Tomamos
$$
 \begin{gathered}
       L'\ge 10L+100(M_0+1)/r_0,\qquad
       d e (3+A)^\xi\le\min(\varepsilon/100,\gamma l_*/10).
 \end{gathered}
$$
Los ganadores de $V_*$ son localizados, pues con oscilación $\ge b/2$ la cota (Fondo) daría un valor inferior a $\gamma l_*$. Por eso el camino concatenado en cada centro es activo. Un activo sólo puede tener cobros localizados en su propio centro y su premio es a lo sumo
$$
                   H_i+\varepsilon/100+d\lambda+d e(3+A)^\xi.
$$
Si alcanza $H_i-1$ tiene que cobrar en el primer componente a nivel al menos $J$, pues en otro caso se perderían al menos cuatro frente al primer representante, salvo los errores ya sumados. La exclusión de dos certificados disjuntos en ese componente da la marca común. La clasificación y la verificación de dicha exclusión para los activos se hacen con los relojes del radio $r_0$, lo que prueba la afirmación para dos ambientes.


Para un camino sin cobros localizados sumamos (Fondo) con $|x'|\le |x|+D$ en cada punta intermedia y
$$
              (1+|x|+D)^\xi\le (1+|x|)^\xi+1+D .
$$
La suma $D_b$ de las oscilaciones de los trozos no localizados es entonces al menos $D$, lo que da (Inactivo). Si hay un cobro localizado y el camino es inactivo, ha salido del radio $r_0$ de ese centro. Así $D\ge r_0-b$ y $D_b\ge D-mb\ge3D/4$. Ahora
$$
     U\le M_0+de[(1+|x|)^\xi+1+D]-3L'D/4
                         \le\varepsilon(1+|x|)^\xi-LD .
$$
Esto termina la prueba en ambos sentidos de referencia de la punta.

Finalmente, dado el exterior de una región determinista de la losa que contenga los radios de los centros, la probabilidad de $E$ no cambia. Salvo un conjunto de exteriores de probabilidad $\le\sqrt\pi$, la probabilidad condicional de fallo de $G$ dado el exterior y $E$ es $\le\sqrt\pi$ por Markov. Para varias opciones prefijadas se suman los errores. También se aplica a dos experimentos con exteriores distintos si la región común se sortea con la ley ordinaria dados los dos exteriores juntos. Para un mismo requisito local compartido se usa entonces la suma de ambos errores.

