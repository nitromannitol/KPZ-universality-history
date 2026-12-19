# Tres antepasados en los relojes de OSBD

Suponemos (CU) en un compacto interior. Sea $c=v'(\rho)$, $R=\tau T^{2/3}$, fijemos una traslación de la coordenada $i-ct$ y consideremos entradas sobre sitios del intervalo $[-r^{-a} R,r^{-a}R]$ a tiempo cero. Los precios iniciales son reales en cualquier parte no vacía de esa ventana y $-\infty$ fuera de la parte elegida. Pueden especificarse varias entradas deterministas, en cantidad fija. Los pesos se centran sumando $\rho\Delta i-v(\rho)\Delta t$ y se toma para cada entrada y destino el óptimo **inferior**, incluyendo los dos lados en las marcas. Sólo se cuentan los destinos con acceso. Los relojes en $[0,T]$ son frescos.

## 1. Dos estimaciones

Fijado $0<\epsilon<1$ existe $0<a<1/10$ tal que para $0<r<1/2$ y $T\ge r^{-100}$ vale lo siguiente. Sea $s=r^3T$.

* Para un destino prefijado de coordenada en $[-R,R]$ la probabilidad de que entre los elegidos hacia él aparezcan tres posiciones distintas a tiempo $T-s$ es
$$
                     \le C_\epsilon r^{3-\epsilon}.
 \tag{TresRamas}
$$
* Para los destinos en toda esa ventana y cada entrada, sea $N$ la suma, sobre las entradas, de los números de posiciones distintas que toman sus elegidos a tiempo $T-s$. Existe una variable $N_*$ tal que
$$
 \mathbb E N_*\le C r^{-2-a},\qquad
 \mathbb P\{N>N_*\}\le C_p r^p\quad(p>0).
 \tag{Cambios}
$$
Por orden de cada árbol el conteo controla sus cambios de posición en la lista ordenada de destinos con acceso.

Los dos resultados son uniformes en datos, traslaciones y pendiente. Se puede usar cualquier múltiplo fijo de $R$ para la ventana de destinos y disminuir $a$ a voluntad, absorbiendo también múltiplos constantes en el radio de partida para $r$ suficientemente pequeño.

## 2. Prueba a razón fija

En la notación de [anillo §1](../saltos/anillo.md), usamos sólo la franja de tiempos relativos $[-1,-\lambda^3]$ alrededor de un centro determinista $(x_*,t_*)$ a escala $S$, y $D=\lambda^{-\zeta}$. Damos tres entradas deterministas sobre $[-D,D]$ en unidades de $\tau S^{2/3}$ en la frontera exterior. Pedimos que existan, para las tres entradas, destinos dentro de $[-D\lambda^2,D\lambda^2]$ en la frontera interior, para los que los tres óptimos inferiores estén disjuntos en posiciones en la franja. La separación pedida es dos a dos y cuenta ambas lecturas laterales. Los tres destinos aquí pueden seleccionarse tras observar los relojes.

Dado $\epsilon_0>0$, tomando $\zeta>0$ suficientemente chico, luego $\lambda$ suficientemente chico y $S\ge S_0(\lambda)$ la probabilidad es
$$
                              \le\lambda^{3-\epsilon_0}.
 \tag{UnaFranja}
$$
Para verlo fijamos $\lambda$ y pasamos al límite en cualquier sucesión con $S\to\infty$. Adjuntamos el indicador y, cuando vale uno, una elección medible de testigos y sus destinos. Cuando vale cero podemos poner curvas constantes ficticias. Los controles de [estabilidad §2](../estabilidad.md) de módulo, confinamiento y piso del premio en cada subintervalo racional interior se aplican simultáneamente a **todos** los elegidos, con constantes ajustadas a $\lambda$ fijo. En la rama con indicador uno el argumento de [anillo §2](../saltos/anillo.md) da ajuste conjunto con las hojas y todo límite de los caminos es geodésico entre sus puntas. Basta la optimalidad entre las propias puntas y la composición en particiones racionales, por (Paisaje) sobre compactos crecientes. No se requiere unicidad a los destinos aleatorios.

En esa rama no pueden coincidir dos límites en un intervalo interior de longitud positiva. En efecto para cualquier intervalo racional interior, dado un piso $-H$ del premio centrado en unidades de $\sigma S^{1/3}$ para el rival, el costo en OSBD de separación estricta en todo él con distancia uniforme menor que $u\tau S^{2/3}$ se hace arbitrariamente pequeño al bajar $u$ después de hacer crecer $S$, por (SinParCercano) de [estabilidad §3](../estabilidad.md) desde la primera entrada del par. El fallo del piso se paga aparte, con probabilidad arbitrariamente pequeña aumentando $H$, y el orden izquierda o derecha es constante por disjunción y saltos de una fila. Usamos el abierto de distancia uniforme menor que $u$ en las interpolaciones, con margen para el error de malla, y una unión numerable de intervalos. Por [Dauvergne, lemas 3.3(2) y 5.1](https://arxiv.org/pdf/2302.07802), todo encuentro interior entre dos geodésicas del paisaje incluye un tramo común de longitud positiva. Por tanto las tres geodésicas límite son disjuntas en el abierto. Aplicamos [Triple](triple.md) a duración $1-\lambda^3$ con exponente de pérdida $\epsilon_0/2$. La cota límite es menor que $\lambda^{3-\epsilon_0}/2$ para $\lambda$ suficientemente pequeño. La extracción desde cualquier sucesión da la uniformidad indicada.

## 3. Los radios a un solo lado y la iteración

Basta tratar tres entradas. Si los tres elegidos hacia el mismo destino tienen posiciones distintas en $T-s$, son disjuntos en todo $[0,T-s]$. En efecto, desde un punto común hacia un destino común deben seguir el mismo sufijo inferior entre puntos. Vale también en una marca fijando el lado correspondiente del corte, por sustitución del sufijo.

Tomamos primero $\lambda=2^{-J}$, $r=\lambda^m$, con $J$ grande fijo y $m$ grande. Usamos como centro $(x_*,t_*)$ la fila misma del destino y $t_*=T$. Escribimos
$$
 S_l=2^{-l}T,\qquad W_l=\tau S_l^{2/3},\qquad
 N_0=3Jm,\qquad S_{N_0}=s .
$$
Con fallo $\le C_p r^p$, en al menos $(1-\beta)m$ índices $k\in\{0,\dots,m-1\}$, poniendo $l=3Jk$, $h=l+3J$, las posiciones de todos esos óptimos a tiempos $T-S_l,T-S_h$ distan de la característica por el destino a lo sumo $D W_l,D W_h$, respectivamente. Aquí $\beta>0$ se fija antes de elegir $a$ chico y $J$ grande.

Precisamos la versión a un lado. Por (ModuloPreliminar) de [radios §1](../saltos/radios.md), las distancias divididas por $W_l$ son $\le C r^{-a}$ en todos los índices, incluidos $0,N_0$. Para cada $0\le l<N_0$ se toma el $U_l$ de (SustraerForma) en el único tramo $[T-S_l,T-S_{l+1}]$. Para $l=N_0$ se puede poner $U_l=1$. El argumento por celdas de [radios §2](../saltos/radios.md) vale sin el segundo tramo y da independencia y los momentos de todo orden. La comparación de una posición interior con la cuerda entre sus vecinas sólo usa los dos tramos contiguos. Por ello (ContraccionRadios) de su §3 vale con índices extremos $0,N_0$. Se aplica (EscalasCentro) de [centro §2](../saltos/centro.md) con $l_0=0$ y $N=N_0$. Su prueba pierde a lo sumo $C a m+C$ índices por los bordes y usa los momentos de esos $U_i$ independientes en la lista espaciada. De allí sale la afirmación tomando $J$ grande. No hace falta estimar ningún premio entre $T-s$ y el destino.

Para cada $k$ revelamos los relojes hasta $T-S_l$ y calculamos los tres perfiles prolongados desde sus entradas, restringiéndolos al radio $D W_l$ y conservando sólo los precios finitos. En la franja siguiente ensayamos (UnaFranja), dando fracaso para alguna entrada vacía. El costo condicional es a lo sumo $\lambda^{3-\epsilon_0}$ ya que $S_l\ge s\ge r^{-97}$ supera el umbral para $m$ grande. En los índices buenos los segmentos de los tres elegidos siguen siendo los inferiores desde los precios prolongados y restringidos hacia sus propias posiciones en $T-S_h$, por optimalidad, consistencia y admisibilidad del origen en el recorte. La disjunción exige el éxito en esos índices. Esta necesidad se prueba sin condicionar en que los radios sean buenos.

Elegimos $\epsilon_0,\beta$ para que $(3-\epsilon_0)(1-\beta)>3-\epsilon/2$, usamos $p=6$ y tomamos $J$ con $2\le\lambda^{-\epsilon/2}$. La torre sobre cualquier sublista determinista y la unión sobre sublistas dan
$$
 C r^6+2^m\lambda^{m(3-\epsilon_0)(1-\beta)}\le C' r^{3-\epsilon}.
$$
Para $r$ intermedio se redondea hacia arriba a $r'\in[r,r/\lambda)$ de la sucesión. La disjunción se conserva en el intervalo más corto hasta $T-(r')^3 T$. Disminuyendo a la mitad el exponente de margen los radios pedidos caben en los admitidos para $r$ pequeño. Esto da (TresRamas).

## 4. Cuenta de cambios

Partimos la lista de destinos en $O(r^{-2})$ intervalos de longitud $\le s^{2/3}$. Por (ModuloPreliminar), con fallo $\le C_p r^p$ todos los elegidos de un mismo intervalo pasan a tiempo $T-2s$ en el radio $C r^{-a}s^{2/3}$ en torno al centro trasladado por $-2cs$. Para $r$ no diádico se usa la potencia de dos superior en el módulo y un exponente de margen que dé el mismo radio hasta una constante. En detalle, su prueba en [radios §1](../saltos/radios.md) se aplica literalmente con último intervalo diádico de duración entre $s/2$ y $s$ y tubo de radio proporcional a $r^{-a}$ en cada escala.

Para cada intervalo y entrada prolongamos los precios hasta $T-2s$ y los restringimos a ese radio. Sumamos en $N_*$ los números de posiciones en $T-s$ de los elegidos desde esos datos, dando cero para las listas vacías. En el éxito del módulo, cada elección original está incluida. Condicionalmente a lo revelado hasta $T-2s$, por (RamasD) de [bloque §2](../bloque.md) la esperanza de cada término es a lo sumo $C r^{-a}$. Su prueba sólo requiere partir el dato en $O(r^{-a})$ celdas y que el cambio de dirección de cada una sea interior, pues (Ramas) se aplica luego con radios fijos. El cambio es $O(r^{-a}s^{-1/3})=o(1)$. Esto prueba (Cambios), absorbiendo los $r$ separados de cero por (Ramas) a fracciones en compactos interiores.

