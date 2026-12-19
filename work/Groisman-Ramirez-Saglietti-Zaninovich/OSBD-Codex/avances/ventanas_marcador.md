# Ventanas centradas en la trayectoria de un marcador

**Resultado bajo (CU) y una potencia de presión disponible.** El movimiento de un marcador de nivel uniforme a escala $w$ se controla en todos los momentos a la escala $R_w=w^{(p+1)/(2p)}$. Al evaluar una ventana en su posición, las oscilaciones de los dos perfiles tienen también la escala ordinaria, con constantes independientes del cociente entre el período y el ancho de observación. No se usa Palm por sitio, por evento ni por unidad de gradiente. La prueba combina el conteo de [G] §3.1 (Sel) con secantes centradas en el propio marcador. De ese modo se puede evitar la pérdida $P^\epsilon$ en (MovimientoLocal) de [marcador_local.md](marcador_local.md). En la estimación de concentración de aquella nota obtenemos la versión de §5.

## 1. Formulación

Supongamos $2<p\le3$ con cota de presión $\Delta_a=O(a^p)$ localmente en el intervalo de (CU), y fijemos un compacto con margen para ampliar pendientes. Ponemos
$$
\nu=2/(p+1),\qquad q=(p+1)/(2p),\qquad
R_w=w^q,\quad B_w=w^{1/p},\quad e_w=R_w/w .
$$
Usamos el experimento de [marcador_local.md](marcador_local.md) §§1–2, ahora con cualquier entero $1\le m\le C_0 P^\nu$, masa directa $K$, pendiente $r=K/P$ en el compacto y masa de la máscara $K+\sigma m$ con $\sigma=\pm1$. Escribimos $r_b=r+\sigma m/P$, $c=v'(r)$. En un intervalo finito de tiempo cualquiera, se parte de entradas independientes del directo $h$ al comienzo y de la máscara $b$ al final, en sus leyes estacionarias ordinarias de gradientes, independientes de los relojes. Se toma un nivel entero uniforme módulo $m$, independiente, y se sigue su primer representante $Z(s)$ sobre la recta levantada en la suma $h(s)+b(s)$, con búsqueda desde la derecha para $\sigma=-1$ y desde la izquierda para $\sigma=1$. Las alturas no se reanclan durante el experimento.

Aclaramos la consistencia al prolongar el intervalo. En cada subintervalo determinista los dos perfiles de entrada en sus orientaciones son independientes en gradientes, con las leyes ordinarias e independientes de los relojes internos. Al reanclarlos con constantes enteras, el nivel se traslada y su residuo sigue uniforme condicional en todos los perfiles y relojes. En efecto el nivel inicial era independiente. Reemplazarlo entonces por otro representante del mismo residuo traslada todas las posiciones por un mismo múltiplo del período. Así los desplazamientos y los experimentos en la posición del marcador módulo el período conservan su ley. No hace falta una elección estacionaria de la posición absoluta.

**Teorema.** Para $1\le w\le P^{2-\nu}$, $I=Z(s)$ y todo $a\ge1$ fijo se tiene
$$
\begin{aligned}
\|Z(s+w)-Z(s)-cw\|_a&\le C_a R_w,\\
\left\|\max_{|d|\le R_w}
 \big(|h_{I+d}(s)-h_I(s)+rd|+
      |b_{I+d}(s)-b_I(s)-r_b d|\big)\right\|_a&\le C_a B_w.
\end{aligned}
\tag{EscalaMarcador}
$$
Las constantes admiten dependencia de $C_0$, la cota inicial de presión, los márgenes y $p$. Sólo se pide que los tiempos observados estén en el experimento. La segunda estimación se refiere a la misma máscara que selecciona el marcador.

## 2. Sucesos locales en una losa de relojes

Sea $T=\kappa P^{2-\nu}$ con $\kappa>0$ pequeña fija para los puentes. Trabajamos primero para $1\le w\le T$, dejando de lado los $P$ acotados, y ponemos
$$
L=1+\sup_{1\le w\le T}\frac{\mathbb E|Z(w)-Z(0)-cw|}{R_w}.
$$
Se fijan $P,K,m,\sigma$ y las leyes de entrada. Esta cantidad es finita de entrada por la cota del número de marcas en un intervalo de duración $T$ y la regla de avance (RamaNivel) de [marcadores.md](marcadores.md) §6.

En una losa de duración $w$ permitimos una prueba excepcional de sus relojes, indexada por un sitio $x$ en uno de sus dos bordes temporales. La prueba se traslada con ese sitio. Suponemos que la probabilidad de fallo en **algún** sitio de un intervalo determinista de largo a lo sumo $2R_w+2$ es $\le u$, uniformemente en el intervalo. Entonces la probabilidad de fallo en el sitio del marcador en el borde correspondiente satisface
$$
\mathbb P\{\text{fallo en el marcador}\}\le C L u^{1/4}.
\tag{SeleccionMarcador}
$$

En efecto replicamos la situación en $n$ losas sucesivas de duración $w$, con el mismo marcador seguido sin reiniciar su nivel. A cada borde $j$ asignamos el índice entero $k_j$ del bloque de longitud $R_w$ que contiene $Z(jw)-cjw$, usando la parte entera al dividir por $R_w$. Al principio se puede elegir $Z(0)\in[0,P)$ trasladando el nivel por un múltiplo de $m$, ya que todas las pruebas se aplican módulo $P$. Así hay a lo sumo $P+1$ opciones para $k_0$. Además
$$
\mathbb E\sum_{j=1}^n|k_j-k_{j-1}|\le 2n L.
$$
Si la suma no supera $A n$ con $A\ge1$ y ocurren por lo menos $l$ fallos, hay $l$ índices de losa en orden y $l$ índices de bloque con suma de desplazamientos absolutos desde $k_0$ a lo sumo $A n$, en los que falla la prueba. Cada lista fija tiene probabilidad a lo sumo $u^l$ por independencia entre losas. Por elección de las losas, de los signos y de los desplazamientos,
$$
\mathbb P\{\text{tal lista existe}\}\le
(P+1){n\choose l}2^l{\lfloor An\rfloor+l\choose l}u^l
\le (P+1)\left[C A u(n/l)^2\right]^l .
$$
Esto sirve con el borde inicial o final, sin condicionar la ley de los relojes en los índices seleccionados. Para $0<u\le1$ tomamos $A=u^{-1/4}$ y $l=\lceil C_1 n u^{3/8}\rceil$. Si $l>n$ basta la cota uno. Si no, elegimos $C_1$ grande y hacemos $n\to\infty$ a período fijo. El costo de exceder la variación total permitida es $\le2L/A$. Por consistencia, la probabilidad de fallo en una losa es la esperanza de la fracción de fallos. Así queda (SeleccionMarcador). El caso $u=0$ es inmediato por unión finita.

## 3. Secantes alrededor del sitio observado

A un tiempo determinista $s$ observamos los óptimos desde $I=Z(s)$ hacia la máscara posterior en un horizonte $w$ o hacia $I$ desde el directo anterior en ese horizonte. La orientación de observación empieza en $I$ y se dirige hacia la entrada correspondiente. Los desplazamientos $n$ se cuentan siempre positivos por avance en el tiempo directo. Escribimos $c_*=v'(r_*)$ para la velocidad, con $r_*=r_b$ para la máscara y $r_*=r$ para el directo.

Afirmamos que, con $C$ y luego $C_N$ fijos, independientemente de $L$, para $1\le w\le T$, $B\ge1$,
$$
\mathbb P\left\{\max_{\rm óptimos}|n-c_* w|>C B R_w\right\}
\le C_N L B^{-N}\qquad(N\ge1).
\tag{SecanteCentro}
$$
La comparación encajará el desplazamiento del propio marcador por los dos lados. En efecto desde $Z(s)$ hacia la máscara, el extremo final del óptimo alcanza el nivel en $s+w$, porque el directo puede tomar el mismo camino. Desde $Z(s+w)$ hacia atrás al directo, el extremo inicial alcanza el nivel en $s$ por la misma razón aplicada a la máscara. El primer representante desde el lado de búsqueda da las dos desigualdades contrarias, como en §2 de la nota citada. El costo de cambiar $v'(r_b)$ por $c$ es $O(wm/P)\le C R_w$ por (CU). Así
$$
\mathbb P\{|Z(s+w)-Z(s)-cw|>C' B R_w\}
\le \min(1,C_N L B^{-N}).
$$
Integrando esta desigualdad con $N=2$ se tiene $L\le1+C\sqrt L$, luego $L$ es uniformemente acotado. Después se toman los demás órdenes en la misma desigualdad. Este paso de absorción usa únicamente el primer momento en la definición de $L$.

### 3.1. Prueba de (SecanteCentro)

Utilizamos las cotas de losas de [rival_movil.md](rival_movil.md) §2 en su versión de potencia ordinaria, detallando la localización de las pruebas de relojes.

* En una losa de largo $u$ suficientemente grande, $P\ge K_0 R_u$, para un intervalo de ancho $O(R_u)$ de **uno** de los extremos, el máximo del exceso de premio inclinado con pendiente $y$ de todos los caminos sobre $uv(y)$ cuesta $C_a B_u$ en cada norma fija. Para el extremo final se usan (Clon) y (VenN) de [multilineas.md](multilineas.md) §§1 y 3. Para el inicial se trasponen las marcas. Partiendo de la máscara lineal $yj$, se puede poner como entrada del reflejado $yj-\max(0,y)$, pues tomar el máximo en dos sitios vecinos da $yj$. Por la identidad de actualización traspuesta basta aplicar el mismo control a los dos sitios vecinos del reflejado evolucionado, descontando las respectivas rectas.
* Si se pide una conexión con $|n-uv'(y)|\le C_1 R_u$ en una ventana de largo $O_{C_1}(R_u)$ en **cada** extremo, el déficit simultáneo de todos esos puentes cuesta $C_{a,C_1}B_u$ en cada norma fija, salvo fallo de acceso $O_{N,C_1}(u^{-N})$ de cualquier orden. Es la cota de puentes simultáneos justificada en [vueltas.md](vueltas.md) §5.1 y [rival_movil.md](rival_movil.md) §2. Usa la unión por un punto a mitad de losa y dos árboles de puentes. Elegimos $\kappa$ suficientemente pequeña para que alcance el ancho requerido también en la duración inicial.

En ambas afirmaciones los controles se piden sólo sobre premios de los propios relojes de la losa, sin los perfiles del experimento. Son uniformes en una ampliación compacta fija de las pendientes. Cualquier número fijo de ventanas contiguas se cubre con la suma de los costos. Al variar el sitio observado sobre un intervalo de largo $2R_u+2$, una petición de este tipo sigue teniendo el mismo costo salvo constantes de recubrimiento. Si el ancho adicional es $O(B R_u)$ con $B\ge1$ se paga un factor polinómico en $B$. Así, para tolerancia $B B_u$ se conservan fallos de cualquier orden en $B^{-1}$ usando momentos altos, siempre que en los puentes $B\le C u$ para absorber también el fallo de acceso. Se aplica (SeleccionMarcador) en la **losa completa** de duración $u$ aunque alguna prueba use sólo una mitad. Los controles en una mitad admiten las mismas ampliaciones porque $R_{u/2}$ es comparable.

Fijamos $0<\gamma<1-q$. Elegimos $w_0\in(T/2,T]$ de modo que $w_j=w_0 2^{-j}$ llegue a $w_J=w$. El marcador puede observarse en el mismo extremo temporal fijo $s$ con toda esta historia por consistencia. En particular se puede prolongar hacia la entrada cualquier óptimo de la duración final $w$, usando después un óptimo hacia el perfil de entrada más antiguo. Por composición su prolongación sigue siendo óptima. Abreviamos
$$
R_j=R_{w_j},\qquad e_j=e_{w_j},\qquad D_j=B\,2^{\gamma(J-j)} .
$$
Queremos controlar $|n(w_j)-c_* w_j|$ por $A D_j R_j$ en todos los niveles, con $A$ una constante de inducción. Aquí $n(w_j)$ indica el desplazamiento medido desde $I$ en ese tramo del óptimo prolongado.

Fijamos una constante pequeña $b_*>0$ después de elegir $A$. Si $B e_{w}\ge b_*$ basta el cono en la losa final, usando una constante de salida que puede depender de $b_*$. Desde cada extremo dado el máximo número de avances tiene cola acotada por la de una Poisson de media $w$ por la cadena de primeras marcas o la inversa, también en el anillo. Se usa el umbral $C B R_w$ con $C$ tan grande que sea al menos $3w$, se une sobre $O(R_w)$ extremos y se aplica (SeleccionMarcador). La exponencial en $B R_w$ absorbe todas las potencias solicitadas. Para $B e_w<b_*$ se tiene $D_j e_j\le B e_w$ por $\gamma<1-q$. Todos los $w_j$ son suficientemente grandes para las estimaciones anteriores al reducir $b_*$.

En cada nivel usamos una malla de pendientes de paso $e_j$ alrededor de $r_*$ hasta distancia $C_2 A D_j e_j$, ampliada un paso e incluyendo $r_*$. La cota inferior de curvatura determina $C_2$ y todas las perturbaciones usadas a continuación quedan en el compacto al reducir $b_*$. El número de puntos es $O_A(D_j)$. En duración $w_j$ pedimos los puentes desde el extremo observado hasta los extremos opuestos a distancia $\le C_1 R_j$ del desplazamiento característico de la pendiente de malla elegida, para todos los puntos de malla. Para el paso a dos mitades pedimos además los mayorantes para sus caminos, en esa pendiente y sus perturbaciones por $\pm e_j$. En la mitad observada se fija la ventana del extremo observado. En la otra mitad se fija la ventana del **extremo opuesto del tramo entero**, que queda en el intervalo indicado cuando se aplica la comparación. No se presupone localización alguna del punto medio. En la losa inicial también se piden los mayorantes en $r_*\pm e_0$.

A cada prueba del nivel $j$ le damos tolerancia $D_j B_{w_j}$. Por las cotas de losas al principio del apartado, $D_j\le w_j$ y (SeleccionMarcador), el fallo por nivel cuesta $C_{A,N} L D_j^{-N}$ para todo $N$ fijo, sumable a costo $C'_{A,N}L B^{-N}$. Además pedimos que la oscilación global de la entrada más antigua corregida sea a lo sumo $D_0 P^\nu$, a costo $C_N D_0^{-N}$ por (GlobalN) de [multilineas.md](multilineas.md) §16.1, y el mismo control para la máscara por el máximo de vecinos. Esto no requiere independizar la entrada respecto del sitio de observación.

Con los controles satisfechos comparamos el óptimo entero con el puente de desplazamiento $\lfloor c_* w_0\rfloor$ y usamos los mayorantes en $r_*\pm e_0$. El resultado es
$$
e_0 |n(w_0)-c_* w_0|\le C D_0 B_{w_0}
$$
porque $B_{w_0}\asymp P^\nu$. Supuesto el control de inducción en $j$, existe en la malla un $y$ con $|n(w_j)-w_j v'(y)|\le C_1 R_j$ al tomar $C_1$ mayor que dos más la constante de Lipschitz de $v'$. Por optimalidad entre los extremos, el premio inclinado en $y$ es al menos $w_jv(y)-D_j B_{w_j}$. Aplicando los mayorantes de las mitades, con $y\pm e_j$ en la observada e $y$ en la otra, se obtiene
$$
e_j|n(w_{j+1})-(w_j/2)v'(y)|\le C D_j B_{w_j}.
$$
El término de curvatura es $O(w_j e_j^2)=O(B_{w_j})$. En consecuencia $|n(w_{j+1})-n(w_j)/2|\le C D_j R_j$. Las constantes deterministas de estas dos comparaciones son independientes de $A$ y de $b_*$. Fijamos entonces $A$ grande para el inicio y para $A/2+C\le 2^{-(q+\gamma)} A$. Queda cerrado el paso, lo que prueba (SecanteCentro).

## 4. Oscilaciones en el centro seleccionado

De la misma prueba, para $B e_w<b_*$, se obtiene, salvo una probabilidad $C_N B^{-N}$, el control de la segunda línea de (EscalaMarcador) con umbral $C B B_w$. Para verificarlo se adicionan dos requisitos.

Primero, en (SecanteCentro) se consideran a la vez todos los extremos observados a distancia $\le R_w$ de $I$. En cada nivel el costo de la ampliación ya está cubierto por las pruebas en ventanas de longitud $O(R_j)$, sin unión individual sobre los sitios. Segundo, en el último nivel se amplía la malla por una constante fija, se piden los mayorantes de la losa entera en esas pendientes y se reduce $b_*$ si hace falta. Para un óptimo con extremo observado $i$ y desplazamiento $n$ consideramos un segundo extremo observado $i'$ de la misma ventana. Mantenemos el extremo opuesto en el levantamiento. El nuevo desplazamiento $n'$ difiere de $n$ en a lo sumo $2R_w$, por lo que tiene una pendiente $y$ de malla con $|n'-wv'(y)|\le C_1R_w$. Se compara en esa pendiente el mayorante del óptimo con el puente hacia el otro extremo. La pérdida de altura corregida por $r_*$ es a lo sumo
$$
2 B B_w+|y-r_*|\,|n'-n|\le C B B_w.
$$
Al invertir la comparación se obtiene el otro signo. Se aplica en ambas orientaciones.

Para que la restricción $Be_w<b_*$ no produzca una pérdida en los momentos, sea $M\ge1$ grande. Queremos estimar la probabilidad de una oscilación a radio $R_w$ superior a $C M B_w$. Elegimos $w'=Mw$ y $B'=M^{(1-q)/2}$. Si $w'\le T$, entonces $B'e_{w'}\le M^{-(1-q)/2}< b_*$ para $M$ grande y
$$
B' B_{w'}=M^{(1-q)/2+1/p} B_w\le M B_w .
$$
Se usa la ventana mayor en el mismo marcador para un fallo menor que cualquier potencia inversa de $M$. Si $w'>T$, el costo global en norma de cualquier orden es $C_a P^\nu\le C_a M^{1/p} B_w$ por (GlobalN), y se aplica Markov de orden alto. Integrar las colas prueba la cota para $w\le T$. Para $T<w\le P^{2-\nu}$ basta (GlobalN) para las oscilaciones y subdividir el tiempo en una cantidad acotada de intervalos de longitudes comparables a $T$ para el movimiento. En períodos acotados se usan los momentos de los rangos y de los conteos totales. Queda probado (EscalaMarcador).

## 5. Versión de (EnergiaLocal) sin pérdida en el período

Sea $1\le R\le P/10$, $W=R^{2-\nu}$. Tomamos los mismos vectores de prueba que en [marcador_local.md](marcador_local.md) §3 y los mismos $\mu(h)$ y $C_m(R)$ de su §1, ahora con el rango completo de $m$ de §1 de esta nota. Para todo $0<\tau<1$, el miembro izquierdo de (EnergiaLocal) está acotado por
$$
\boxed{\displaystyle C_\tau C_m(R)^{1-\tau}.}
\tag{EnergiaCentro}
$$
En particular, para el desplazamiento de los niveles al insertar una marca en $i$ y mantener la máscara, se cumple
$$
\mathbb E_h\sum_i
\left(\mathbb P_{b,z}\{d_P(Z_z,Z'_z)\ge R\mid h\}\right)^2
\le \frac{C_\tau}{W} C_m(R)^{1-\tau}.
\tag{CambiosCentro}
$$
La marca ensayada cambia la posición sólo al sitio $i$. De ahí la última desigualdad, usando la función que vale uno en $i$ y cero fuera de la bola de radio $R$ como en §4 de la nota citada, y estacionariedad.

Para probar (EnergiaCentro) repetimos los dos controles del §3.1 de esa nota. Sea $D\ge1$ y sea $w$ la longitud de la celda, $1\le w\le W$. Cuando el desplazamiento centrado en ella es de módulo $\le D w^q$, por el mismo argumento de soporte e (InflarLocal), el costo de la diferencia de $V$ proyectada al borde derecho es
$$
C D^2 (w/W)^q\sqrt{C_m(R)} .
$$
En el complemento, antes de proyectar, el módulo euclídeo de la diferencia está acotado por $C$ veces el desplazamiento centrado en módulo dividido por $R$, por Lipschitz y multiplicidad acotada en los dos extremos. Así el costo adicional en segunda norma es a lo sumo $C_N D^{-N}(w/W)^q$ para todo $N$, por (EscalaMarcador) y Jensen. En las celdas finales de duración entre uno y dos el mismo razonamiento da costo
$$
C D^2 R^{-1}\sqrt{C_m(R)}+C_N D^{-N}/R
$$
para el vector de variaciones totales proyectadas. Para el segundo término se usa antes de proyectar que el módulo euclídeo del vector de las variaciones por coordenada es a lo sumo la variación de la curva vectorial en norma euclídea. La variación de ésta se acota por $C/R$ por el recorrido total del argumento, por Lipschitz de la función vectorial con constante $C/R$. El recorrido cuesta $O_a(1)$ en cada norma porque $Z$ es no decreciente y vale (EscalaMarcador).

Tomamos $D=C_m(R)^{-\tau/4}$ y $N$ suficientemente grande según $\tau$. En el resto de la prueba de (EnergiaLocal) se tiene entonces el factor común $C_\tau C_m(R)^{(1-\tau)/2}$ en las segundas normas y las mismas potencias temporales sumables. Así se obtiene (EnergiaCentro).

**Límite.** (CambiosCentro) se refiere a la distancia entre posiciones en el ciclo, no al desplazamiento sin reducir. Para recuperar la ganancia armónica hay que controlar además cuándo un recorrido de casi todo el período tiene distancia residual $<R$. La segunda cota de (EscalaMarcador) se refiere a una máscara y un nivel ordinarios, antes de insertar la marca. No justifica esa misma cota bajo el sesgo por dos ganancias.

