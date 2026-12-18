# Conectores en el interior de una hipotética cara plana

**Sin (CU).** Fijemos $r$ y supongamos
$$
                 \partial v(r)=[a,b],\qquad 0<a<b\le1 .
 \tag{Cara}
$$
Entonces $g(c)=v(r)-rc$ para $a<c<b$. Vamos a mostrar que las fluctuaciones de la semilla en el interior serían menores que la raíz del tiempo. El primer paso es controlar los excesos de cualquier camino que siga de cerca una recta. La idea es traducir muchos tubos disjuntos y reunir todos sus destinos a costo pequeño. A diferencia de [cruces](cruces.md), aquí el costo de unir se mide en una escala definida por el propio error de la semilla, y una cota unilateral de martingala en un destino fijo basta para comparar con la repetición de los tubos.

Para una trayectoria $\pi$ en una losa de duración $L$ escribimos
$$
 Z(\pi)=W(\pi)+r\Delta i-v(r)L,\qquad j=v(r).
$$
Conservamos las convenciones de [cruces §1](cruces.md) sobre alturas, filas y acceso. La cantidad $H^+$ vale cero sin acceso y se usa sólo para momentos. En las búsquedas de caminos un máximo vacío vale $-\infty$. Todas las probabilidades de esta nota se toman sobre los relojes ordinarios.

## 1. Cota de un solo destino

Para el máximo afín $W_L(r)$ con destino fijo y origen libre vale
$$
 \mathbb E\exp\{\lambda(W_L(r)-jL)\}
          \le\exp\{L(e^{\lambda j}-1-\lambda j)\},\qquad\lambda\ge0 .
 \tag{UnDestino}
$$
Incluimos la demostración de [B, §2](../../../notas/B/OSBD_presion_cubica.md) y [E, §4.1](../../../notas/E/OSBD_limite_singular.md) en lo que se usa. Tenemos la ley de equilibrio $\mu_r$ de [límite de colas §1](limite_colas.md) por cualquier dirección interior de (Cara). Para una lista $A$ de soporte viable finito no vacío, completada con $-\infty$, ponemos $V(A)=\mathbb E_{\mu_r}\max_i(A_i+h_i)$, con $h_0=0$. Es finito por los primeros momentos. Una marca inversa en $i$ sustituye $A_i$ por $1+A_i$ y $A_{i-1}$ por $\max(A_{i-1},1+A_i)$, con los valores previos en el lado derecho. El incremento $p_i$ de $V$ es no negativo e igual al incremento medio del máximo si se actualiza la altura $h_i$ en la entrada. Por estacionariedad de las diferencias de alturas, la esperanza del máximo evolucionado aumenta en $jt$ en tiempo $t$. Sólo las marcas en el soporte pueden modificar el máximo en la evolución directa, con costos acotados por $f_i$ de media $j$. Por compensación y estacionariedad de esos incrementos se tiene $\sum_i p_i=j$ para toda lista.

Desde la masa unitaria en el sentido de máximo (valor cero sólo en el destino cero) revelamos los relojes hacia atrás. Para $V(A_u)-ju$ la deriva de la exponencial de parámetro $\lambda$ dividida por su valor anterior es
$$
 \sum_i(e^{\lambda p_i}-1-\lambda p_i)\le e^{\lambda j}-1-\lambda j .
$$
Se compensa esa cota y se localiza en el número de marcas efectivas. Fatou permite quitar el corte por no explosión, consecuencia del cono de Poisson. Al final $V(A_L)\ge W_L(r)$ por Jensen para el máximo y la entrada media, lo que prueba (UnDestino). La traslación permite cualquier destino. En particular para $L\ge1$ y $x>0$,
$$
                 \mathbb P\{W_L(r)-jL\ge x\sqrt L\}
                   \le e^{-d\min(x^2,x)} .
 \tag{Techo}
$$
Aquí $d>0$ depende sólo de $j$. Es esencial que la cota sea menor que uno para todo $x>0$.

## 2. La escala y las dos clases de conectores

Fijamos un intervalo compacto $K=[c_0-\gamma,c_0+\gamma]\subset(a,b)$ con $\gamma>0$ y ponemos
$$
 D(T)=1\vee\sup_{\substack{1\le t\le T,\ m\in\mathbb Z\\m/t\in K}}
   \frac{\|(jt-rm-H^+(t,m))^+\|_4}{\sqrt t},
 \qquad B(T)=D(T)\sqrt T .
 \tag{EscalaCara}
$$
El supremo vacío se considera cero. Se tiene $D(T)\le C\sqrt T$ porque $H^+\ge0$. En lo que sigue $1\ll L\le T$ y no se compara $D(T)$ con profundidades mayores.

Para una fila y tiempo fijos se pueden unir esa punta y **todas** las filas del otro extremo de la losa de longitud $L$ con desplazamientos $m$ tales que $|m-c_0 L|\le\gamma L/8$. El extremo fijo puede ser cualquiera de los dos. Hay una variable $U\ge0$ con $\|U\|_4\le C_K$ y un suceso de probabilidad $\ge1-C_K e^{-d_K L^{1/4}}$, en el cual todas esas conexiones admiten un camino con
$$
                           Z\ \ge -D(T)\sqrt L\, U .
 \tag{Abanico}
$$
El suceso y la variable sólo necesitan los relojes de la losa.

**Prueba.** Para salida fija en el tiempo inicial, trasladado a cero, consideramos cada llegada $y$ en el tiempo $L$. Con $l_k=2^{-k}L$, $1\le k\le k_*$, escogemos como fila a tiempo $L-l_k$ la más próxima a $y-c_0 l_k$ en una malla de paso $\lfloor\gamma l_k/16\rfloor$. Tomamos $k_*$ el último índice con $l_k\ge L^{1/4}$ y $L$ grande. La distancia de redondeo es a lo sumo $\gamma l_k/16$. El primer tramo y todos los siguientes entre nodos tienen duración $l_k$ al llegar al nivel $k$, y la velocidad impuesta está en $K$, pues el error es a lo sumo $\gamma L/8+\gamma l_1/16$ en el primero y $\gamma(l_{k-1}+l_k)/16$ después. A nivel $k$ se usan a lo sumo $C_K 2^k$ parejas de nodos, ya que hay ese número de hijos y cada uno se asocia a sólo un número acotado de padres.

La norma cuarta del máximo de las pérdidas positivas con $H^+$ de esas parejas es $\le C_K 2^{k/4}D(T)\sqrt{l_k}$. Se suman las normas, con serie geométrica de razón $2^{-1/4}$. El tramo final de duración $l_{k_*}$ hasta $y$ tiene velocidad impuesta en $K$ y pérdida a lo sumo $C_K L^{1/4}$ con acceso. Todos los tramos, incluidos esos últimos, tienen acceso simultáneo salvo probabilidad $\le C_K e^{-d_K L^{1/4}}$ por unión sobre $O_K(L)$ parejas y el cono de Poisson con velocidad separada de uno. Sumando los máximos y la cota final y normalizando se obtiene $U$. Para llegada fija se toman los nodos a tiempo $l_k$ cerca de $x+c_0 l_k$ para cada salida $x$. Los premios se leen siempre hacia adelante, y se usaron sólo las leyes marginales de cada pareja. Esto demuestra (Abanico).

## 3. Excesos con uno o dos extremos libres

Si el destino puede variar en una ventana $I$ de longitud $\le R L$ y los orígenes son libres en la recta, sea $P_L(I)$ la parte positiva del supremo de $Z$ durante esa losa. Para $L$ grande,
$$
     \mathbb P\{P_L(I)>xD(T)\sqrt L\}\le C_R e^{-d_R x}
                         \qquad (x\ge0).
 \tag{ExcesoCaja}
$$
En efecto cubrimos $I$ por un número acotado de ventanas que pueden unirse cada una a un destino fijo usando (Abanico) en una losa siguiente de longitud $L$. Se escoge como fila de ese destino el entero más próximo al centro de la ventana más $c_0 L$. En cada una el suceso de acceso y pérdida a lo sumo $C D(T)\sqrt L$ tiene probabilidad al menos $1/2$ en relojes independientes. Si en la primera losa se supera el nivel de prueba y la unión tiene éxito, se obtiene en duración $2L$ un exceso mayor que $(x-C)D(T)\sqrt L$ en un único destino. (Techo) da el resultado, ajustando la constante para $x$ acotado. Sólo los conectores requieren duraciones $\le T$.

Para $e\in[0,1]$ fijo consideramos la tira $|i(u)-eu-z|\le\eta L$ a lo largo de toda la losa, con $u$ medido desde su comienzo. Sea $P_L(e,z,\eta)$ la parte positiva del supremo de $Z$ entre caminos contenidos, con los dos extremos libres. Para cada $\epsilon>0$,
$$
 \lim_{\eta\downarrow0}\ \limsup_{L\to\infty}
 \ \sup_{T\ge L,\,z\in\mathbb R}
  \mathbb P\{P_L(e,z,\eta)>\epsilon D(T)\sqrt L\}=0 .
 \tag{ExcesoFino}
$$
Para probarlo, tomamos primero una pequeña fracción $\alpha>0$. Prolongaremos durante $\alpha L$ con pérdida $\le(\epsilon/2) D(T)\sqrt L$. Por (Abanico), para $\alpha$ pequeño y $L$ grande la probabilidad simultánea de las prolongaciones es mayor que $(1+q)/2$, donde
$$
             q=\exp\{-d\min((\epsilon/3)^2,\epsilon/3)\}<1
$$
es la cota de (Techo) para la duración $(1+\alpha)L$, usando $\alpha<1$ y $D(T)\ge1$. Las últimas filas de la primera losa pueden variar en una ventana de longitud $\gamma\alpha L/8$ alrededor de $eL+z$, aun con el redondeo del nuevo destino. Dentro de esa ventana caben por traslación entera al menos $M=\lfloor c_K\alpha/\eta\rfloor$ copias de la tira original con distancias entre centros mayores que $2\eta L$ si $\eta$ es suficientemente pequeño y $L$ grande para cada $\eta$. Las pruebas de caminos contenidos en ellas usan conjuntos disjuntos de filas y tiempos, pues cada marca necesaria está en la posición del camino inmediatamente posterior. Son independientes e idénticamente distribuidas. Si $p$ es la probabilidad en (ExcesoFino), se deduce
$$
                   (1-(1-p)^M)(1+q)/2\le q .
$$
Luego $p\le C_\epsilon/M$ como se requería. La mensurabilidad se obtiene enumerando sublistas de las marcas en la caja y las filas iniciales, y comprobando los segmentos entre marcas.

Por (ExcesoCaja), para $\eta\le1$ los excesos normalizados de (ExcesoFino) tienen momentos exponenciales acotados a parámetro suficientemente pequeño. Por tanto para algún $\lambda_0>0$,
$$
 \lim_{\eta\downarrow0}\limsup_{L\to\infty}
 \ \sup_{T\ge L,\,z\in\mathbb R}
   \mathbb E\exp\{\lambda_0 P_L(e,z,\eta)/(D(T)\sqrt L)\}=1 .
 \tag{ExponencialFina}
$$
Esto sólo usa integrabilidad uniforme de esas exponenciales, tomando $2\lambda_0$ dentro del rango de (ExcesoCaja). No se ha supuesto ahorro subgaussiano para el máximo libre.

