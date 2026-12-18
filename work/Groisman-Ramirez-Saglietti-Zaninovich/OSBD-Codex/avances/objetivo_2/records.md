# Récords en el semieje de un equilibrio con deriva

Bajo (CU), consideramos una pendiente $\rho=-\delta<0$ en $K\Subset I$ y el equilibrio ordinario. No exigimos $0\in I$ salvo para estudiar $\delta\downarrow0$ dentro de un compacto. En la coordenada reflejada $i$ escribimos $a_i(t)=h_{-i}^\rho(t)$, de modo que el movimiento de un camino físico en esta coordenada es hacia la izquierda. Una traslación espacial fija del origen de filas es libre. El incremento medio por fila de $a$ es $-\delta$. A un mismo tiempo, que omitimos, pongamos
$$
   M_j=\sup_{i\ge j}a_i,\qquad b_i=\max(a_i,a_{i+1}),\qquad
   Z=M_0-b_0,\qquad Z'=M_0-a_0.
$$
Estos máximos se alcanzan casi seguramente por la ley de grandes números, y $M_j-a_j$ tiene todos los momentos para $\delta>0$ por (EspP) y suma diádica con la deriva. En efecto en $[2^l,2^{l+1}]$ la oscilación centrada desde cero tiene norma de orden $p>2$ a lo sumo $C_p 2^{l/2}$ por la desigualdad de máximo de [celdas §1](celdas.md), mientras que la deriva resta al menos $\delta 2^l$. Por estacionariedad de incrementos,
$$
                    \mathbb E(M_0-M_n)=\delta n .
 \tag{Caida}
$$

## 1. Resultado y reducción

Localmente uniformes en la pendiente, para todo $h\ge0$,
$$
  \boxed{\quad
    \mathbb P(Z\le h)\ \asymp_K\ \mathbb P(Z'\le h)
                         \ \asymp_K\ \min(1,\delta(1+h)).
  \quad}
 \tag{Record}
$$
En particular se incluye la masa en cero. Se probará además, para cada $p>0$ y $n\ge1$,
$$
        \mathbb E\left[\left(\frac{M_0-M_n}{\sqrt n}\right)^p\right]
             \asymp_{K,p} z(1+z)^{p-1},\qquad z=\delta\sqrt n .
 \tag{MomentosRecord}
$$
La comparación para la masa en cero también se relaciona con (PremioPonderado) de [coincidencia espacial](../coincidencia_espacial.md). Aquí se trabaja directamente en el ancho $(1+h)^2$ para aprovechar la escala completa de la deriva.

Sea $P_n$ el suceso
$$
             \max_{0\le i<n}a_i\ge M_n-\sqrt n,\qquad p_n=\mathbb P(P_n).
$$
Aumentar $n$ preserva el suceso. Para un umbral entero $n_0$ grande a fijar escribimos, para esta pendiente,
$$
                   A=\max\left(1,\sup_{n\ge n_0}
                                      \frac{p_n}{\delta\sqrt n}\right).
$$
Es finito por $\delta>0$. El paso central será acotar $A$ uniformemente en el compacto. Para ello usamos dos realizaciones de la dinámica compartiendo todos los relojes salvo en un tubo a modificar. A diferencia de [bloque](bloque.md), no hay una segunda pendiente que suministre directamente un suceso necesario en todo corte del pasado. El sustituto es un competidor desde el mejor sitio de una cola anterior.

## 2. Pasar una casi victoria al pasado

Para $n\ge n_0$ ponemos $T=n^{3/2}$. Sea $D$ grande con $D/\sqrt n$ suficientemente pequeño según $K$. Consideremos los tiempos y radios
$$
 t_l=2^l T,\quad R_l=t_l^{2/3},\quad B_l=t_l^{1/3},\quad
 D_l=D\,2^{l/12},\quad r_l=D_l R_l= Dn\,2^{3l/4}.
$$
Se permite agregar un número acotado de consultas de localización de óptimos a otros destinos fijos, incluso en una segunda realización obtenida cambiando una región determinista en $[-T,0]$ por Poisson independiente. Las dos realizaciones se prolongan con los mismos relojes hacia el pasado anterior a $-T$, con idéntica entrada allí. Se usan los dos ambientes **sin condicionar**. Escribimos $\mathcal F_{-t_l}$ para el pasado común hasta $-t_l$.

Un índice bueno $l$ satisface tres requisitos.

* En $-t_l$ todos los orígenes de los óptimos hacia los destinos $0,n$ a tiempo cero y los adicionales indicados están a distancia $\le r_l$ de sus centros $i+c t_l$ en la coordenada reflejada. Por orden en los destinos intermedios originales todos los orígenes están en $[ct_l-r_l,ct_l+n+r_l]$.
* Los premios de puente a cualquiera de las filas $0,\ldots,n$ desde orígenes a distancia $\le 2r_l$ de $c t_l$, con centrado $\rho(j-i)-t_l v$ para origen $j$ y destino $i$, son $\le D_l^2 B_l$ en la primera realización.
* Ponemos $k_l=\lfloor ct_l\rfloor$ y tomamos una fila $j_l$ de máximo del perfil de la primera realización en el corte de antigüedad $t_l$ sobre $j\ge k_l+\lceil 3r_l\rceil$. Elegimos la menor en empate. Hay acceso desde ella a la fila $j_l-k_l$ en tiempo cero y su premio centrado es $\ge-D_l^2 B_l$.

Los fallos de los dos últimos puntos tienen probabilidad condicional en $\mathcal F_{-t_l}$ de orden $O_q(D_l^{-q})$ para todo $q$. Para la cota superior se usan $O(D_l)$ parejas de celdas en (CeldaUna) de [anticoncentración](anticoncentracion.md). La inferior usa (Pu) con dirección característica redondeada y el cono de Poisson, pues el origen está fijado por los datos del pasado. La primera exigencia tiene el mismo control incondicional por (OriM). Hay un primer índice bueno casi seguramente.


Si ocurre $P_n$ y $l$ es bueno, elegimos un destino $i$ ganador en $[0,n)$ y un origen $j$ de su óptimo. Por comparación con el competidor anterior, pues $j_l-k_l\ge n$,
$$
 a_j(-t_l)\ge a_{j_l}(-t_l)
               -\sqrt n-2D_l^2 B_l - C\delta r_l .
$$
Se usó $|j-i-k_l|\le r_l+n+1\le2r_l+1$. Tomamos un bloque de longitud $m_l=\lceil C_0 D_l^6 R_l\rceil$ que empieza en $k_l-\lceil 3 r_l\rceil$, con $C_0$ suficientemente grande. Contiene a $j$ y su cola empieza a la derecha del umbral usado para $j_l$. Si $\delta\sqrt{m_l}\le1$, el costo de altura de la desigualdad es $\le\sqrt{m_l}$ por la elección de $C_0$. En consecuencia se necesita $P_{m_l}$ trasladado en ese corte. Si $\delta\sqrt{m_l}>1$ usamos el espacio completo. En ambos casos queda un suceso del pasado de probabilidad
$$
                   \le A\delta\sqrt{m_l}\le C A\delta D_l^3 B_l .
 \tag{TestRecord}
$$
La última expresión puede ser mayor que uno.

Si el primer índice bueno es $l\ge1$, el fallo a $l-1$ cuesta $C_q D_{l-1}^{-q}$ condicionalmente en $\mathcal F_{-t_l}$, en el sentido de que el suceso de transición está contenido en uno de ese costo. Para las pruebas de premios se usa la torre. Para un fallo de localización se aplica el paso de (HaciaAtras) de [celdas §3](celdas.md). El óptimo infractor se prolonga hasta $-t_l$ y su posición en ese corte está dentro del radio bueno. Se controlan los puentes desde los dos extremos de ese radio al destino. A mitad de tiempo la recta tiene desviación $\le 2^{-1/4}r_{l-1}+1$ y (Tubo) a direcciones corregidas deja el margen requerido en todos los óptimos. Es un test de la losa fresca, en cualquiera de las dos realizaciones, y $r_l/t_l$ decrece. Se suma sobre la lista fija de destinos sin dependencia en su ubicación.


Sumando (TestRecord) por los costos anteriores, con $q$ suficientemente grande, resulta para cualquier $p$ que
$$
   \mathbb P(P_n,\ 0\text{ no es bueno})\le C_p D^{-p} A\delta\sqrt n.
 \tag{FueraRecord}
$$
Si $E$ tiene probabilidad condicional $\le b$ dada $\mathcal F_{-T}$, entonces
$$
                    \mathbb P(P_n,E)\le C\sqrt b\, A\delta\sqrt n .
 \tag{RaroRecord}
$$
Se usa un $D$ grande **fijo** para (RaroRecord), se toma el término $l=0$ con factor $b$ y en las transiciones el mínimo entre $b$ y $C_q D_{l-1}^{-q}$, mayorándolo por su media geométrica. No se condiciona en el índice elegido. En (FueraRecord) se permite el $D$ variable en el rango indicado. En estas dos estimaciones $n_0$ debe ser suficientemente grande según los radios fijos que se elijan, pero las constantes del lado derecho no dependen de $n_0$.

## 3. Aumentar el premio de un bloque sin cambiar la cola lejana

Suponemos $n\ge n_0$ y $\delta\sqrt n\le1$. Primero fijamos $D$ grande de modo que el costo en (FueraRecord) sea $\le A\delta\sqrt n/8$ en la primera realización. Conservamos $P_n$ con el índice cero bueno. Para la fila $i$ ganadora en $[0,n)$ y el origen $j$ del §2 el premio centrado del puente de $j$ a $i$ es $\le D^2\sqrt n$ y $|j-cT|\le 2 D n$.

Remuestreamos independientemente los relojes en el tubo $|j-cu|\le H n$ a antigüedad $0\le u\le T$, con $H$ fijo grande según $D$, y sin alterar los otros. Con probabilidad $\ge p_*>0$ independiente del ambiente antiguo las nuevas marcas en ese tubo permiten **todos** los puentes entre las dos ventanas anteriores con premio centrado $\ge(D^2+3)\sqrt n$. En efecto usamos el primer punto de [coalescencia §5](coalescencia.md) con las ventanas y la altura indicadas. Por (Tubo) en los dos pares extremos y el encaje de los demás, eligiendo $H$ grande se conserva al menos la mitad de la probabilidad positiva, uniforme para $n$ grande según las constantes. La exigencia de puentes confinados se lee en el tubo. Al reanclar ambas realizaciones en el corte $-T$, se ha ganado entonces en el máximo del bloque al menos $3\sqrt n$ sobre su valor original.

Tomamos un entero $L>8H$ grande según $p_*$ y las demás constantes. En la nueva realización pedimos que un óptimo elegido hacia $Ln$ esté todo el tiempo en
$$
                       |j-Ln-cu|\le Ln/2,\qquad 0\le u\le T .
$$
La probabilidad de fallo junto a $P_n$ de la primera realización es $\le C_q L^{-q} A\delta\sqrt n$ para cada $q$. En efecto la localización del origen se pide a radio $Ln/8$ por (FueraRecord) con la consulta adicional en la segunda realización, ahora con parámetro $L/8$. Para el resto exigimos los puentes desde los extremos de ese radio en la segunda realización a $Ln$, que por (Tubo) a sus propias direcciones admiten ese margen excepto con probabilidad $\le C_q L^{-2q}$. Esta última prueba usa sólo la losa reciente en el ambiente nuevo y se aplica (RaroRecord) antes de condicionar en ningún éxito. Aumentamos $L$ para pagar a lo sumo $p_* A\delta\sqrt n/8$ y después $n_0$ para todos los usos anteriores.

En el éxito, por orden al desempatar consistentemente, para cada destino a la derecha de $Ln$ en la coordenada reflejada hay un óptimo de la nueva realización que evita también el tubo. Por lo tanto $M_{Ln}^{\rm nuevo}\le M_{Ln}^{\rm viejo}$ con ancla común en $-T$. Así sobre los éxitos de la modificación y del confinamiento partiendo del evento conservado se tiene
$$
                     M_0^{\rm nuevo}\ge M_{Ln}^{\rm nuevo}+2\sqrt n .
$$
El ambiente nuevo tiene marginal ordinaria. Usando (Caida) para él y la independencia del ensayo confinado respecto del ambiente original obtenemos
$$
                   p_* (p_n-A\delta\sqrt n/8)
                        -p_* A\delta\sqrt n/8
                          \le L\delta\sqrt n/2 .
$$
Al dividir y tomar supremo se concluye $A\le C_K$, pues para $\delta\sqrt n>1$ basta uno. Para $n<n_0$ se usa $p_n\le p_{n_0}$ aumentando la constante por $\sqrt{n_0}$. Queda
$$
                         p_n\le C_K\min(1,\delta\sqrt n).
 \tag{BloqueRecord}
$$
El orden de elección de los radios evita comparar el costo del fallo a radio $D$ con una probabilidad de inserción que depende de ese mismo radio.


## 4. El tamaño del descenso y la distancia al máximo

Para $n\ge n_0$ sea $W_n$ la oscilación de $a_i+\delta i$ en $[0,n]$, dividida por $\sqrt n$. Para $u$ grande,
$$
                 \mathbb P(P_n,\ W_n>u)
                             \le C_{K,p}u^{-p}\delta\sqrt n
                                      \qquad(p>0).
 \tag{OscRecord}
$$
Usamos [celdas §3, Oscilación](celdas.md), con la coordenada reflejada. El fallo se cubre por sucesos recientes de duración $t_l=2^{l+1}u n^{3/2}$ y costo $\le C_q(2^l u)^{-q}$. Por monotonía de $P_n$ podemos aplicar (RaroRecord) con $m_l=\lceil t_l^{2/3}\rceil$ en vez de $n$, pues $m_l^{3/2}\ge t_l$. La suma queda acotada por
$$
        C_q\delta\sqrt n\sum_{l\ge0}(2^l u)^{1/3-q/2}.
$$
Se elige $q$ según $p$. Para $1\le n<n_0$, usamos $P_{n_0}$ y $W_n\le\sqrt{n_0} W_{n_0}$, ampliando constantes fijas.

En $z=\delta\sqrt n\le1$, la variable $U_n=(M_0-M_n)/\sqrt n$ se anula fuera de $P_n$, y en ese suceso $0\le U_n\le W_n+1$ por el candidato $a_n$. Así todos sus momentos positivos cuestan $\le C_{K,p} z$. Como $\mathbb E U_n=z$, por (BloqueRecord) podemos descartar $U_n\le\varepsilon$ perdiendo a lo sumo $z/4$ de la primera media con $\varepsilon$ fija chica. Por (OscRecord) se descarta también $W_n\ge C_*$ con pérdida $\le z/4$ eligiendo $C_*$ grande fijo. En el resto $U_n\le1+C_*$, de modo que
$$
               \mathbb P(U_n>\varepsilon,\ W_n<C_*)\ge c_K z .
 \tag{CaidaVisible}
$$
Esto da el minorante de cada momento. Para $z\ge1$ basta $U_n\le W_n+z$ y los momentos ordinarios de $W_n$ por (EspP). La primera media $z$ y la segunda de orden a lo sumo $z^2$ dan probabilidad uniformemente positiva de $U_n\ge z/2$. Se ha probado (MomentosRecord).

En (Record), para la cota superior $Z\le h$ implica $P_n$ con $n=\max(2,\lceil h^2\rceil)$. Para el minorante notamos primero
$$
                       \mathbb P(Z'=0)\ge c_K\min(1,\delta)
$$
por las estimaciones anteriores para $n=1$, pues $M_0>M_1$ implica $Z'=0$. En el suceso de (CaidaVisible), como el máximo se realiza antes de $n$, se tiene $Z'\le (1+C_*)\sqrt n$. Para $h\ge 2(1+C_*)$ y $\delta\le 1/2$ elegimos $n$ como la parte entera de $\min((h/(1+C_*))^2,\delta^{-2})$. Entonces $\delta\sqrt n$ es comparable a $\min(1,\delta h)$. Los demás rangos se cubren con la masa en cero y se usa $Z\le Z'$. Esto completa (Record).

En particular, si $J$ es la última posición donde se alcanza $M_0$, entonces $\{J<n\}=\{M_0>M_n\}$. Su probabilidad es comparable a $\min(1,\delta\sqrt n)$, incluida la escala microscópica. Las constantes se refieren al equilibrio ordinario en la recta, con un origen fijo.

