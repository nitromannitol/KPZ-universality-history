# El ambiente visto desde un reinicio ancestral

**Resultado parcial bajo (CU).** Se mantiene el experimento ordinario de [objetivo.md](objetivo.md) §§25–26. Probamos que en (DuracionFila) se pueden contar únicamente las inserciones en las que se elige el predecesor en la propia marca. Sus duraciones proyectadas son las densidades de las iteraciones de una aplicación determinista en el espacio de los relojes. En particular tienen media **exactamente uno** para toda fila. El control del segundo momento de las iteraciones queda abierto.

## 1. Definiciones y enunciado

Trabajamos en la recta con la ley de equilibrio ordinaria a pendiente $r$, en un compacto interior ampliable dentro de (CU). Sean $c=v'(r)$, $v=v(r)$, $\eta_i=h_{i-1}-h_i$. La marca de la fila $i$ en $w$ es un reinicio si $\eta_i(w-)\ge0$, incluidos los empates. Ese es precisamente el caso en el que el antepasado inmediato del sitio actualizado es $i-1$ con la regla de desempate de [objetivo.md](objetivo.md) §20. Fijamos
$$
 \mathcal B_i(w)=\sigma(N_j:j<i)\vee\sigma(N_i|_{(-\infty,w)}),
 \qquad \mathcal B=\mathcal B_0(0),\qquad
 \chi=\mathbf1_{\{\eta_0(0-)\ge0\}} .
$$
Se usa que las alturas relativas de cada fila son funciones de los relojes anteriores y de los de la propia fila hasta la observación, por [prediccion_fila.md](prediccion_fila.md) §2 y [A] (Cola). Así $\chi$ es medible en $\mathcal B$.

Como en §26 de la primera nota, insertamos una marca en $(0,0)$ y llamamos $I_m(s)$ a la indicadora de que el antepasado de $(m,s)$ en $0+$ es el sitio cero. Ponemos
$$
 P_m=\mathbb E\left[\int_0^\infty I_m(s)\,ds\ \middle|\ \mathcal B\right],
 \qquad \rho_m=\chi P_m,\qquad m\ge0,
 \qquad \|F\|_{[n]}^2=\sum_{m=0}^{n-1}\mathbb E F_m^2.
$$
Con $\mathcal E_n$ la norma de las áreas de (AreaFila) sobre esas filas, probamos
$$
 \boxed{\quad \mathbb E\rho_m=1,\qquad
 C_K^{-1}\mathcal E_n\le \|\rho\|_{[n]}\le C_K\mathcal E_n .\quad}
\tag{ReinicioArea}
$$
El estimador del centro incluye la inserción en cero pero su medida de integración es la ordinaria, sin condicionar en $\chi=1$. En particular la potencia $2<p\le3$ es equivalente localmente a
$$
 \sum_{m<n,\ m\ge0}\mathbb E\rho_m^2\le C_K n^{(p+5)/(2p)}
\tag{EnergiaReinicio}
$$
por (AreaTandem). Usaremos (DuracionFila), incluyendo (AfinFila). El nuevo paso es acotar el aporte de $\chi=0$ exclusivamente por el de $\chi=1$.

## 2. La aplicación y su densidad

Sea $\mu$ la ley producto de los relojes de $\mathcal B$. Para un ambiente completo sea $\Theta_{i,w}$ el registro trasladado a $(i,w)$ y restringido a los datos de $\mathcal B_i(w)$, que se leen desde ese nuevo origen. Si sólo conocemos el registro de $\mathcal B$, aún podemos tomar $\Theta_{-1,w}$ para cualquier $w$. Denotemos por $\alpha_i(u)$ el último reinicio de la fila $i$ a tiempo $\le u$ en el proceso ordinario. Existe casi seguramente para todo $u$ en todas las filas. En efecto en [A] (Cola) el último maximizador en el pasado existe por la tasa $v>1$ y coincide con el último reinicio, porque en cada marca se compara la nueva opción con el valor anterior más uno, dando preferencia a la nueva en un empate.

En el espacio con ley $\mu$ definimos
$$
 Q\omega=\Theta_{-1,\alpha_{-1}(0)}\omega.
$$
Para $m\ge0$ se tiene
$$
 \boxed{\displaystyle (Q^{m+1})_*\mu=\rho_m\,\mu .}
\tag{DensidadReinicio}
$$

**Prueba.** Partimos de un destino determinista $(m,0)$ en el ambiente ordinario y de su registro $\Theta_{m+1,0}$, de ley $\mu$. Cada aplicación de $Q$ elige el reinicio en que la trayectoria de antepasados ingresa en la fila previa al índice del registro. En particular al cabo de $m+1$ iteraciones se llega a una marca de la fila cero, en una época $w\le0$. El registro en esa marca omite la marca misma. Las iteraciones pueden leerse en el ambiente original, casi seguramente por ausencia de simultaneidad y la representación causal en todas las filas. Alternativamente se prueba primero la fórmula para $m=0$ y se usa la continuidad absoluta obtenida para iterar sin ambigüedad sobre conjuntos nulos.

Para una función de prueba no negativa $F$ del registro, escribimos $F$ en la marca elegida como una suma sobre las marcas de cero en el pasado, multiplicando por la indicadora de ser el reinicio elegido. Una marca se elige precisamente si es reinicio y la trayectoria está en cero inmediatamente después de ella. Por inserción de Poisson en esa suma y traslación de $w$ a cero queda
$$
 \int F\circ Q^{m+1}\,d\mu
 =\int_0^\infty\mathbb E[F\,\chi\, I_m(s)]\,ds
 =\int F\rho_m\,d\mu .
$$
Se ha conservado el pasado estricto del reloj de la marca. Esto prueba (DensidadReinicio) y la primera igualdad de (ReinicioArea).

## 3. Esperar en la fila cero tiene costo relativo pequeño

El paso central será acotar destinos seleccionados en los que la trayectoria **sigue en cero durante todo un intervalo largo**. Para $s\ge T$ sea $J_m(s,T)$ la indicadora de que $I_m(s)=1$ y la trayectoria elegida permanece en la fila cero desde $0+$ hasta $T$, en el ambiente con inserción. Para $T\ge1$ suficientemente grande,
$$
 \left\|\left(
 (1-\chi)\mathbb E\left[\int_T^\infty J_m(s,T)\,ds\ \middle|\ \mathcal B\right]
 \right)_m\right\|_{[n]}
 \le C_{K,T}+C_K e^{-aT}\mathcal E_n
\tag{EsperaReinicio}
$$
con $a>0$ localmente uniforme y $C_{K,T}$ independiente de $n$.

### 3.1. Un suceso raro de los relojes futuros

Usamos el peso de (AfinFila) en el ambiente ordinario
$$
 Z_m(s)=\exp\{\theta(h_0(0)+H_{0,s}(0,m)-h_m(s))\}
$$
a cualquier $\theta>0$ fijo, con valor cero si no hay acceso. Como en §26 de [objetivo.md](objetivo.md),
$$
 (1-\chi)I_m(s)\le e^\theta Z_m(s).
\tag{InactivoReinicio}
$$
En efecto en este caso la ganancia inicial es exactamente uno y el candidato desde cero tiene que alcanzar por lo menos el valor previo del destino para que se elija ese origen.

Para cualquier evento $E$ de probabilidad $\le e_*$ de las filas $0,\ldots,M$ en $(0,U]$, $U\ge1$, se cumple
$$
 \left\|\left(
 \mathbb E\left[\int_U^\infty Z_m(s)\mathbf1_E\,ds\ \middle|\ \mathcal B\right]
 \right)_m\right\|_{[n]}
 \le C_{\theta,K}(1+U+M)^3\sqrt{e_*}\,\mathcal E_n .
\tag{RaroReinicio}
$$
Es el caso de (RaroFila) con inicio en cero sin exigir la primera entrada. Recordamos la prueba porque el evento puede usar más filas que el camino. Truncamos a un horizonte finito. Cortando en $U$ y sumando por el sitio $j$ del corte desde cero hasta $m$, el integrando se domina por la suma de
$$
 C_{jm}(s)=\min\{1,
 e^{\theta(h_0(0)+H_{0,U}(0,j)+H_{U,s}(j,m)-h_m(s))}\}.
$$
Cada sumando proviene de un camino admisible. La proyección de su integral en $\mathcal B_j(U)$ está acotada por el peso integrado y proyectado $W_{m-j}$ de (AfinFila) trasladado a $(j,U)$, multiplicado por la indicadora del acceso hasta $j$ en $U$. Esto usa $h_j(U)\ge h_0(0)+H_{0,U}(0,j)$.

Al proyectar el producto por la indicadora de $E$ desde $\mathcal B$, separamos en $\mathcal B_j(U)$ el producto de medias. Para éste Cauchy–Schwarz dada $\mathcal B$ da por cada $j$ un costo en norma de a lo sumo $\sqrt {e_*}\,\|W\|_{[n]}$. Si $j>M$, se gana el factor $\mathbb P(\operatorname{Pois}(U)\ge j-M)^{1/2}$, pues $E$ ya es conocido en $\mathcal B_j(U)$ y esas últimas filas necesitan una cadena ordenada independiente de $E$. Queda para $j<M$ la covarianza condicional, que se promedia en $\mathcal B$. Como en (DenFila), se revelan las filas hasta $\mathcal B_M(U)$. Las variaciones del predictor de $\mathbf1_E$ sólo intervienen en las filas $j<k\le M$ y tiempos $0<w\le U$, con suma integral de cuadrados en media dada $\mathcal B$ a lo sumo $e_*$. Allí los dos premios del numerador de $C_{jm}(s)$ se conservan. El efecto de una inserción sobre el predictor de su integral es a lo sumo $\theta L_{m-k}$ trasladado a $(k,w)$ para $k\le m$ y cero en otro caso. Así Cauchy–Schwarz en la isometría polarizada da a la covarianza un costo en norma $\le\theta\sqrt{e_* MU}\,\mathcal E_n$ para cada $j<M$. Sumamos sobre $j$, usamos (AfinFila) y retiramos el horizonte por convergencia monótona. Esto demuestra (RaroReinicio).

### 3.2. Una comparación desde el primer tramo

Fijamos $y=r-d$ con $d>0$ pequeño fijo y $\delta>0$ tal que $v'(y)<c-3\delta$ y $c-2\delta>0$ uniformemente, por (CU). Dejamos margen a la izquierda de $y$. Podemos pagar en norma $[n]$ un costo acotado por $C_{K,T}$ por los casos
$$
 s\le C_0 T,\qquad\text{o}\qquad m<(c-\delta)s ,
\tag{ExcepcionesReinicio}
$$
donde $C_0$ será grande fijo. Basta considerar la parte con $(1-\chi)I_m(s)=1$. Para el primer caso se usa el cono de Poisson y se suma en $m$. En el segundo, para $s$ grande, por [A] (Sand) a pendiente $r-d'$ con $d'>0$ pequeño fijo y presión cuadrática, el premio sin inserción satisface
$$
 H_{0,s}(0,m)+rm\le sv(r)-a_1s
$$
salvo error exponencial en $s$. En efecto $v(r-d')-v(r)+d'(c-\delta)\le-\delta d'/2$. Pero $h_m(s)-h_0(0)+rm-sv(r)$ tiene norma de todo orden fijo $q$ acotada por $C_q(s^{1/p_0}+s^{2/(p_0+1)})$ para alguna potencia disponible $2<p_0<3$ por [G] (Pol), el paso característico de [objetivo.md](objetivo.md) §25.3 y [F] (EspP). Al ganar una sola unidad, la probabilidad de alcanzar al ganador anterior es menor que toda potencia inversa de $s$. Se aplica Minkowski, integrando la raíz cuadrada de la suma de probabilidades en $m<(c-\delta)s$.

En adelante $s\ge C_0T$ y $m\ge(c-\delta)s$. Para $z$ en el compacto ampliado y un horizonte de longitud $U$ **posterior a $T$**, denote $b_x(z,U)$ el mejor premio desde $(x,T)$ añadiendo en $(k,T+U)$ el suplemento $\max(zk,z(k+1))$. Entonces
$$
 b_x(z,U)=\max(a_x(z,U),a_{x+1}(z,U))
$$
donde $a$ es la altura reflejada desde la recta $zk$ en esos relojes en orden inverso. Se verifica en cada marca de $i$ por la actualización de $a_i$ a $1+\max(a_i,a_{i+1})$, que aumenta $b_i$ en uno y cambia $b_{i-1}$ a $\max(b_{i-1},1+b_i)$.

Tomamos $d_1>0$ pequeño fijo, $L$ grande y $0<\vartheta<1/2$ como en [palm_unidades.md](palm_unidades.md) §2 (Orden), con $L\vartheta^4\ge2$ y $\log(1/\vartheta)/\log L<1/100$. Fijamos
$$
 U_j=C_1 T L^j,\qquad z_j=y-d_1\vartheta^j,\qquad j\ge0 ,
$$
con $C_1$ grande fijo. Se toma $C_0>2(C_1+1)$.

**Primer nivel.** Salvo un evento $E_*$ de probabilidad $\le C e^{-a_2T}$, ningún óptimo desde $(0,0)$ con el suplemento de $z_0$ a tiempo $T+U_0$ pasa por $(0,T)$ y todos pasan en $T$ por alguna fila de $[0,\lceil 3T\rceil]$. Para el intervalo de filas usamos el cono. Una trayectoria que permanece en la fila cero tiene premio total a lo sumo
$$
 N_0(0,T]+b_0(z_0,U_0).
$$
Por [C] (Gauss), en la orientación reflejada en los dos sitios contiguos, y la cola de Poisson, esto es a lo sumo $T+U_0v(z_0)+\epsilon T$ excepto con probabilidad exponencial a todo $\epsilon>0$ fijo. El óptimo desde cero con el mismo suplemento es al menos $(T+U_0)v(z_0)-\epsilon T$ con el mismo tipo de error. Podemos elegir $2\epsilon<\inf(v(z_0)-1)$ en el compacto. La marca insertada no se cuenta en estos premios, que parten del sitio cero inmediatamente después de la inserción. El suceso $E_*$ se puede elegir medible en las filas $0,\ldots,\lceil 6(T+U_0)\rceil+4$ hasta tiempo $T+U_0$, declarando fallo si la cadena más rápida desde cualquiera de las dos filas iniciales alcanza el extremo. Esto sólo agrega un costo exponencial.

**Comparación de suplementos en el corte $T$.** En cada enlace pedimos
$$
 a_{x+1}(z_j,U_j)-a_x(z_j,U_j)
 \le a_{x+1}(z_{j+1},U_{j+1})-a_x(z_{j+1},U_{j+1}),
 \qquad 0\le x\le \lceil3T\rceil .
\tag{EnlaceReinicio}
$$
Es la orientación reflejada de (Orden), aplicada a distancia uno a las dos pendientes menores que $y$. Con $C_1$ suficientemente grande se cumple la condición de longitud, pues $d_1\vartheta^j U_j$ crece desde $d_1 C_1 T$. La probabilidad de fallo queda acotada por
$$
 C(1+U_{j+1})^3 e^{-a_3 2^j T}.
$$
Tal como en el primer nivel podemos tomar como evento de fallo $E_j$ uno de las filas $0,\ldots,\lceil 6(T+U_{j+1})\rceil+4$ hasta tiempo $T+U_{j+1}$, por el cono y unión sobre las filas iniciales. Si la diferencia de dos perfiles $a$ es no decreciente, la de sus máximos en dos sitios vecinos también lo es, pues en $x$ queda comprendida entre las diferencias en $x$ y $x+1$. Así (EnlaceReinicio) implica que al pasar de la primera máscara $b$ a la segunda, el suplemento en cada $x$ entre uno y $\lceil3T\rceil$ aumenta al menos tanto como en cero.

Terminamos en el mayor $j_*$ con $U_{j_*}\le s-T$. Del nivel $j_*$ a $(y,s-T)$ usamos de nuevo (Orden) con perturbación final cero. El error de este último enlace está acotado por $C e^{-a_4 s^{24/25}}$, pues $U_{j_*}\ge(s-T)/L$ y $U_{j_*}\vartheta^{4j_*}\ge c_1 s^{24/25}$. Aquí y en lo que sigue los exponentes absorben prefactores polinómicos. Si no hay fallos, el candidato del primer nivel que ganaba estrictamente a todo paso por cero en $T$ sigue ganándole con el suplemento $b(y,s-T)$, por comparación de las diferencias. En particular **todo** óptimo al suplemento de $y$ a tiempo $s$ abandona cero antes de $T$.

**Comparación al destino fijado.** Salvo error exponencial en $s$, todo óptimo al suplemento de $y$ acaba en $k<(c-\delta)s$. Se comparan los máximos desde cero para $y$ y para $y+\epsilon'$ con $\epsilon'>0$ suficientemente pequeño. Los máximos se concentran en $sv$ de sus pendientes a tolerancia lineal arbitraria por [C] (Gauss) y la identidad reflejada. La pendiente secante es menor que $c-2\delta$ y la corrección constante del suplemento es acotada.

Si un óptimo desde cero hasta $m$ permaneciera en cero hasta $T$, tendría que encontrarse tras $T$ con el óptimo del suplemento de $y$ que en $T$ está más a la derecha y termina más a la izquierda. Intercambiando las colas obtendríamos un óptimo para ese suplemento que permanece en cero hasta $T$. En efecto el valor total de ambos caminos se conserva y cada uno sigue siendo admisible con el correspondiente destino. Es una contradicción. Cuando $J_m(s,T)=1$ el tramo elegido desde cero es precisamente óptimo al destino fijo.

Por tanto fuera de (ExcepcionesReinicio), $J_m(s,T)=1$ exige $E_*$, algún $E_j$ con $T+U_{j+1}\le s$, o una excepción del enlace final o del control del destino del suplemento. Estas últimas se pagan por su probabilidad absoluta y el cono para $m>3s$, nuevamente por Minkowski. Para $E_*$ y cada $E_j$ aplicamos (InactivoReinicio) y (RaroReinicio) con los horizontes y filas de sus respectivos rectángulos. Como $U_j=C_1 T L^j$, la suma de los costos polinómicos por $e^{-a_3 2^j T/2}$ está acotada por $Ce^{-aT}$ para algún $a>0$. Esto completa (EsperaReinicio).

## 4. Cambiar de fila antes de $T$

Por (InactivoReinicio), (RaroReinicio) y la cota del cono para $s<T$, la contribución de $\chi=0$ y $N_0(0,T]>K_0$ a $\|P\|_{[n]}$ cuesta a lo sumo
$$
 C_{K,T}+C_{K,\theta}(1+T)^3
       \mathbb P(\operatorname{Pois}(T)>K_0)^{1/2}\mathcal E_n .
$$
En el resto basta considerar las trayectorias que avanzan por primera vez antes de $T$, pagando (EsperaReinicio) para las demás y el cono para $s<T$. Al entrar en la fila uno, la trayectoria de antepasados necesariamente cobra una marca de reinicio de esa fila. Desde esa marca hasta el destino se encuentra entre sus descendientes.

Escribamos $\omega^+=\omega+\delta_{(0,0)}$ para el ambiente con inserción. Para $m\ge1$, por la unión sobre las marcas de uno hasta $T$, inserción de Poisson en esa fila y proyección en $\mathcal B_1(w)$, la contribución restante está acotada punto a punto por
$$
 U_m=\mathbb E\left[
    \mathbf1_{\{N_0(0,T]\le K_0\}}\int_0^T
    \rho_{m-1}(\Theta_{1,w}\omega^+)\,dw
      \ \middle|\ \mathcal B\right],\qquad U_0=0 .
\tag{HijoReinicio}
$$
El registro trasladado en $w$ contiene el reloj completo de cero con la inserción, y el pasado estricto de la fila uno **sin** la marca ensayada en $w$. Las filas ocultas y el futuro de uno conservan su ley. La función $\rho_{m-1}$ en ese registro se entiende mediante la integral explícita sobre esos relojes ocultos. Su versión no afecta la integral en $w$, por la continuidad absoluta que probamos a continuación. Se ha retirado la exigencia de que el prefijo hasta esa marca tenga el antepasado deseado, de modo que sólo se obtiene un mayorante.

Para toda función $F\ge0$ del registro,
$$
 \mathbb E\left[
    \mathbf1_{\{N_0(0,T]\le K_0\}}\int_0^T
    F(\Theta_{1,w}\omega^+)\,dw\right]\le (K_0+1)\int F\,d\mu .
\tag{CostoReinicio}
$$
En efecto al centrar en $(1,w)$ hay una marca agregada en la fila $-1$ al tiempo $-w$. La restricción sobre el número de marcas implica en particular que hay a lo sumo $K_0$ marcas estrictamente posteriores a esa marca y anteriores a cero en la misma fila. Por la identidad de inserción a la inversa, al integrar en $w$ obtenemos una cota por el valor medio ordinario de $F$ multiplicado por el número de marcas de la fila $-1$ en $(-T,0)$ con a lo sumo $K_0$ sucesoras antes de cero. Ese número es a lo sumo $K_0+1$. No se ha tomado el valor medio respecto de los relojes ocultos con la ley ordinaria de la fila que acaba de recibir la marca fija.

Por Cauchy–Schwarz y (CostoReinicio) aplicada al cuadrado de la densidad,
$$
 \|U\|_{[n]}^2\le T(K_0+1)\,\|\rho\|_{[n]}^2 .
$$
En consecuencia para $\theta$ fijo, por ejemplo uno,
$$
 \|P\|_{[n]}\le C_{K,T}+(1+\sqrt{T(K_0+1)})\,\|\rho\|_{[n]}
 +C_K\left(e^{-aT}+(1+T)^3
        \mathbb P(\operatorname{Pois}(T)>K_0)^{1/2}\right)\mathcal E_n .
$$
Por (DuracionFila), $\mathcal E_n\le C_*\|P\|_{[n]}$. Elegimos primero $T$ grande fijo y después $K_0$ grande fijo para que el último término se absorba en $\|P\|_{[n]}/2$. Por (DensidadReinicio), $\|\rho\|_{[n]}\ge\sqrt n$ y el costo acotado también se paga con esa norma. Se obtiene (ReinicioArea), pues el otro sentido es inmediato de $\rho_m\le P_m$ y (DuracionFila).

## 5. Una formulación de la estimación que falta

La aplicación $Q$ es determinista en los datos de $\mathcal B$, a pesar de que $\rho_m$ se calcula promediando los futuros ocultos. Definimos el operador de transporte $\mathcal R$ por dualidad
$$
 \int F\,\mathcal R g\,d\mu=\int (F\circ Q)\,g\,d\mu
$$
para $g$ integrable y $F$ acotada. Existe por (DensidadReinicio) con $m=0$, es positivo y es una contracción en primera norma. Entonces $\rho_m=\mathcal R^{m+1}1$. Por dualidad en segunda norma,
$$
 \|\rho\|_{[n]}=
 \sup\left\{\sum_{m=0}^{n-1}\mathbb E[F_m\circ Q^{m+1}]:
       F_m\ge0,\quad \|F\|_{[n]}\le1\right\}.
$$
Para la potencia tres el costo buscado del supremo es $O(n^{2/3})$. La prueba de (ReinicioArea) utiliza el hecho de que en un intervalo inicial largo cada óptimo que contribuye significativamente tiene que cambiar de fila con alta probabilidad en la norma considerada. No controla el sesgo de las épocas de reinicio elegidas al iterar $Q$. En particular $\rho_0$ se anula en $\{\chi=0\}$ y no se ha supuesto invariancia de $\mu$ por $Q$.


## 6. Un promedio de longitud uno de la densidad de entrada

**Mejora de la formulación en [objetivo.md](objetivo.md) §27.** Usamos el operador $\mathsf T$, la entrada corriente $A$ de ley $\pi_r$, $\theta_a A(t)=A(a+t)-A(a)$, $q_m=\mathsf T^m1$ y $q_0=1$ de esa sección. Escribimos
$$
 S_n=\left(\sum_{m=0}^n\int q_m^2\,d\pi_r\right)^{1/2},
 \qquad
 \bar q_m(A)=\int_0^1 q_m(\theta_s A)\,ds .
$$
La densidad $q_{m+1}$ es la proyección de $\rho_m$ sobre la sola corriente de entrada por (EntradaPosterior). Demostraremos que
$$
 \boxed{\displaystyle
 c_K S_n^2\le \sum_{m=0}^n\int\bar q_m^2\,d\pi_r\le S_n^2 .}
\tag{PromedioReinicio}
$$
En particular se puede usar $\bar q_m$ en lugar de $q_m$ en (IterarEntrada). El paso del valor instantáneo al promedio en la desigualdad de la izquierda requiere una regularidad relativa. Usaremos la salida rápida de la primera fila comprobada independientemente en (SalirFila) de esa sección, ahora para todos los reinicios.

### 6.1. Trasladar una marca hacia la derecha

Partimos de $A$ en la fila $-1$ y del reloj independiente $N_0$ en cero. Los relojes de las filas siguientes son independientes de ambos. Llamamos $D_{m,a}$ a la duración total de los tiempos de la fila $m-1$ que seleccionan como reinicio de la fila cero la marca insertada en $a$, en el ambiente con esa marca. Si la marca no reinicia tomamos cero. Para $m\ge1$,
$$
 q_m(\theta_a A)=\mathbb E[D_{m,a}\mid A]
$$
por (EntradaPosterior) y traslación. Cuando se elige la marca en $a=0$, llamamos $x$ al tiempo en que la trayectoria avanza de cero a uno. Si $m=1$ se toma $x$ igual al tiempo de observación en cero. Por (OrigenEntrada), dados $A$ y $N_0$, la proyección de la duración de $D_{m,0}$ que tiene $x\in I$ es
$$
 \chi\int_{I\cap [0,\tau^+)}q_{m-1}(\theta_x B^+)\,dx
\tag{CorteReinicio}
$$
para $I$ boreliano, con $B^+,\chi,\tau^+$ de (OperadorEntrada). Para $m=1$ es la longitud del intervalo indicada cuando hay reinicio.

Fijemos $0<h<1$. En las mismas marcas y la misma entrada, cambiamos el instante de la única inserción de cero a $h$. Cuando $N_0(0,h]=0$, se conservan **todos** los tiempos que usaban el reinicio de cero con $x>h$, ahora seleccionando la marca de $h$. En efecto, si la marca original reinicia, la nueva también lo hace por monotonía de $A$. El valor de la fila cero desde $h$ hasta el primer reinicio siguiente del ambiente original aumenta exactamente en $A(h)-A(0)$, ya que en las marcas intermedias se seguía la propia fila. La nueva marca sigue siendo el reinicio elegido en ese intervalo. En el resto de los tiempos posteriores el aumento es a lo sumo $A(h)-A(0)$ por la contracción del máximo y antes de $h$ el valor no aumenta.

Para $m\ge2$ podemos escribir la altura a tiempo fijo en $m-1$ como máximo sobre los pasos de cero a uno, de la altura a la entrada más el premio posterior independiente del valor de esa entrada. El tiempo de paso elegido $x$ es el mayor entre los que maximizan. En efecto en cada fila la elección del último maximizador en (Cola) es no decreciente en el tiempo de observación, y se aplica la propiedad por inducción desde la última fila. Por lo tanto si el candidato de $x$ gana al principio y recibe todo el aumento, ningún otro lo supera y ningún paso posterior lo iguala. Para $m=1$ basta la comparación en la propia fila. Esto prueba la conservación, sin requerir ausencia de saltos de $A$ en $(0,h]$.

Como complemento, en un tramo donde $A$ es constante el sentido inverso da
$$
 q_m(\theta_0 A)\ge q_m(\theta_h A)
 \quad\text{sobre }\{A(h)=A(0)\}
\tag{MesetaReinicio}
$$
para cada $h>0$ fijo. En efecto un reinicio al insertar en $h$ exige que no haya marcas en $(0,h)$, pues cualquiera de ellas dejaría altura estrictamente mayor que $A(h)$. Mover la inserción a cero conserva todos los valores desde $h$ y eleva la salida anterior sólo en $[0,h)$. Si cambia el ganador hacia las filas posteriores para un tiempo que utilizaba la marca de $h$, sólo puede ganar un candidato mejorado en ese intervalo, que usa la marca de cero. De nuevo el caso $m=1$ es directo. La formulación para tiempos fijos evita exigir una versión regular simultánea de todas las densidades.

### 6.2. El costo en norma de la pérdida

Escribamos $\|F\|_{\le n}^2=\sum_{m=0}^n\int F_m^2\,d\pi_r$. Para $D$ entero grande fijo se tiene
$$
 \left\|\big(q_m-q_m\circ\theta_h\big)_+\right\|_{\le n}
 \le C_K+\big(C_K e^{-aD}+\sqrt h+\sqrt{Dh}\big)S_n .
\tag{PerdidaReinicio}
$$
La parte positiva se toma coordenada a coordenada. El término de $m=0$ es cero. Por la conservación de §6.1 para $m\ge1$ basta pagar las duraciones proyectadas correspondientes a $x\le h$, a $h<x\le D$ con $N_0(0,h]>0$, y a $x>D$.

Recordemos que para toda función $f\ge0$ de la corriente,
$$
 \mathbb E\left[\chi\int_0^{\tau^+}f(\theta_x B^+)\,dx\right]
 =\int f\,d\pi_r ,
$$
por conservación de la primera media de $\mathsf T$. Por (CorteReinicio), Jensen en la proyección sobre $A$ y Cauchy–Schwarz en $x$ sobre $[0,h]$, el costo cuadrático de la primera parte para $m$ es a lo sumo $h\int q_{m-1}^2d\pi_r$. En la segunda el evento tiene probabilidad condicional en $A$ a lo sumo $h$ por independencia. Aplicamos Cauchy–Schwarz en la proyección sobre $A$ entre la indicadora y la integral de (CorteReinicio) y otra vez en el intervalo de largo a lo sumo $D$. Al retirar la restricción sobre $x$ en la integral del cuadrado, el costo cuadrático es a lo sumo $hD\int q_{m-1}^2 d\pi_r$.

Para $m\ge2$ la tercera parte es la proyección a $A$ de $\chi P_{m-1}^{>D}$. Se usa (SalirFila) de [objetivo.md](objetivo.md) §27.2 y $\mathcal E_n\le C_K S_n$ por (DensidadEntrada). Para $m=1$ basta el costo acotado de $q_1$ por la misma nota a $n=1$. Al sumar se obtiene (PerdidaReinicio).

Por estacionariedad en tiempo,
$$
 \|q-q\circ\theta_h\|_{\le n}^2
 =2\sum_{m=0}^n\int q_m(q_m-q_m\circ\theta_h)\,d\pi_r
 \le 2 S_n\left\|(q-q\circ\theta_h)_+\right\|_{\le n}.
$$
Como $S_n\ge\sqrt{n+1}$, tomando $D$ proporcional a $\log(1/h)$ resulta en particular
$$
 \limsup_{n\to\infty}\sup_{r\in K}
 \frac{\|q-q\circ\theta_h\|_{\le n}^2}{S_n^2}
 \le C_K\sqrt{h\log(e/h)} .
\tag{ModuloReinicio}
$$

### 6.3. Demostración del promedio y lectura por dos cortes

En (PerdidaReinicio) elegimos $D$ fijo grande y luego $h_*>0$ fijo pequeño para que el coeficiente de $S_n$ sea a lo sumo $1/4$ para todo $0<h\le h_*$. Por positividad,
$$
 q_m(A)\le h_*^{-1}\bar q_m(A)+h_*^{-1}\int_0^{h_*}
   \big(q_m(A)-q_m(\theta_h A)\big)_+\,dh .
$$
Tomamos normas, aplicamos Minkowski y absorbemos $S_n/4$. El costo aditivo se absorbe en $\|\bar q\|_{\le n}$ porque $\bar q_0=1$. Esto prueba el primer sentido de (PromedioReinicio). El opuesto es Jensen y estacionariedad. El intervalo de longitud uno puede sustituirse por cualquier longitud positiva fija, normalizando su integral y admitiendo constantes que dependan de esa longitud.

Hay una expresión de $\bar q_m$ donde no se inserta ninguna marca. Iniciamos dos cortes temporales en $a=0,1$ de la entrada $A$, y en cada una de las $m$ filas subsiguientes enviamos cada corte al primer reinicio a partir de su llegada a la fila anterior. Sea $X_m(a)$ su tiempo final, con $X_0(a)=a$. La entrada es ordinaria, sin sesgo. Todos los reinicios aquí se calculan en el mismo tándem sin marcas adicionales. Los tiempos que al recorrer la trayectoria hacia atrás dan un tiempo de paso por la entrada en $[0,1)$ son precisamente $[X_m(0),X_m(1))$, por composición de las aplicaciones de último reinicio. Por tanto (OrigenEntrada) da
$$
 \boxed{\displaystyle
 \bar q_m(A)=\mathbb E[X_m(1)-X_m(0)\mid A],\qquad
 \mathbb E[X_m(1)-X_m(0)]=1.}
\tag{DosCortesReinicio}
$$
Esto reduce (IterarEntrada) al segundo momento de la **separación condicional media de dos cortes deterministas** a distancia inicial uno. Sólo se conoce una corriente de entrada y se integran todos los relojes de las filas siguientes con sus historias. No se usó un segundo momento de la separación de los dos cortes en el mismo futuro realizado.

