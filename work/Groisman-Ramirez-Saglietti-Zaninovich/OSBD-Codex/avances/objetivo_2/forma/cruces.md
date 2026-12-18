# Exceso sobre un apoyo de la forma en un tubo largo

**Línea separada del Objetivo 2. Sin (CU).** Se busca la diferenciabilidad de $g$ en toda dirección $0<c<1$, o equivalentemente la unicidad del minimizador de $v(r)-cr$. Esto excluiría un intervalo afín de $v$ de pendiente interior. La uniformidad bilateral de curvatura es una cuestión posterior. Aquí se prueba la primera estimación uniforme en la duración y se define la longitud que se usará para pasar a extremos arbitrarios.

La estrategia de las tres notas de esta prueba sigue a [Janjigian, Rassoul-Agha y Seppäläinen, *Differentiability of the shape function in the planar corner growth model*, §§3–7](https://arxiv.org/pdf/2611.33433), en adelante JRS, consultado el 13 de diciembre de 2026. En particular, §3 de esta nota corresponde a su proposición 4.4 y §4 a su lema 5.2. Su resultado para pesos de vértice iid no se aplica directamente. En OSBD los movimientos admisibles dependen de las marcas, los intervalos de tiempo son reales y una conexión de extremos dados puede faltar. Damos las pruebas en este modelo.

## 1. Convenciones y estimaciones de partida

Se usan los relojes de Poisson de tasa uno de la recta entera en tiempo bilateral, con ley ordinaria. Un camino en $[a,b]$ tiene fila $i(u)$ constante entre saltos. Puede avanzar una unidad al sonar la fila de llegada. Cobra una unidad por cada marca de su fila inmediatamente posterior, en $(a,b]$. Se toma continuo por la derecha. El camino puede quedarse quieto aunque haya marcas. En particular un camino sigue siendo válido al agregar marcas y su premio no baja. Al partirlo en un instante de salto se incluye ese salto sólo en el primer tramo.

Para $c\in(0,1)$ fijo sean
$$
 [r_-,r_+]=\arg\min_r(v(r)-cr),\qquad
 y(u)=i(u)-cu,\qquad
 Z_r(\pi)=W(\pi)-g(c)(b-a)+r(y(b)-y(a)),
$$
donde $W$ es el premio. Cada $Z_r$ es aditivo y si $r\in[r_-,r_+]$ es también $W(\pi)+r(i(b)-i(a))-v(r)(b-a)$. Por [A, §2](../../../notas/A/OSBD_integrabilidad_bulk.md), $v$ es convexa, no decreciente, 1-Lipschitz y $v(r)\ge1+r^+$. De aquí la compacidad local uniforme de los minimizadores para $c$ interior y la concavidad finita de $g$. Para $\theta\downarrow0$,
$$
 g(c+\theta)=g(c)-r_+\theta+o(\theta),\qquad
 g(c-\theta)=g(c)+r_-\theta+o(\theta).
 \tag{Laterales}
$$
En efecto, para $c+\theta$ cualquier minimizador es $\ge r_+$ sumando las dos desigualdades de minimización. Sus puntos de acumulación pertenecen al intervalo original, luego converge a $r_+$. Las dos desigualdades encierran el cociente incremental. La dirección contraria da el otro extremo.

Usaremos dos hechos de [A], (Inf) y (Sup), independientes de la existencia de equilibrios.

* Si $m/t$ se queda en un intervalo compacto de $(0,1)$, para cada $\epsilon>0$,
$$
 \mathbb P\{H_{0,t}(i,i+m)<t(g(m/t)-\epsilon)\}\le C e^{-d t}.
 \tag{PuenteForma}
$$
  El premio vale $-\infty$ sin acceso. En [A] §2.2, en un minimizador de $v_b(r)-wr$ se sortean los empates de la entrada afín a tiempo $b$ para obtener media de avances $wb$. La envolvente de la media del premio afín tiene derivadas laterales iguales a las medias de los avances extremos por dominación por el cono de Poisson. Esto justifica el sorteo y da media de premio $b g_b(w)$. Al concatenar hacia atrás en tiempos disjuntos desde el punto final, las parejas son iid por traslación y tienen momentos exponenciales por (Cam). Primero se fija $b$ con $g_b(w)>g(w)-\epsilon/4$ por convergencia uniforme en el compacto de minimizadores, y se deja una fracción fija suficientemente pequeña $\gamma$ de tiempo para corregir. El defecto de avances, para $m/t$ cerca de $w$, queda entre $w\gamma t/2$ y $(1+w)\gamma t/2$ salvo error exponencial por Chernoff. Se completa hacia atrás por el cono de Poisson en la losa restante. La continuidad de $g$ y un subcubrimiento finito dan (PuenteForma).
* Para cada pendiente fija $r$ y $\epsilon>0$,
$$
 \mathbb P\{\exists\,\pi\ \text{hasta la fila } j\text{ en }[0,t]:
          W(\pi)+r(j-i(0))>(v(r)+\epsilon)t\}\le C e^{-dt}.
 \tag{LibreForma}
$$
  Recordamos la comprobación de [A] §2.3. En una losa de duración $b$ el máximo afín con destino en un bloque de $w=\lceil\gamma b\rceil$ filas tiene, dividido por $b$, cota superior $v(r)+(2v(r)+|r|)\gamma+o_{\mathbb P}(1)$ al crecer $b$. Se conecta el extremo derecho del bloque con todos los sitios hacia atrás en $2w$ unidades de tiempo adicionales por el cono de Poisson, y se usa la ley de los grandes números de [A] §2.1. Esa ley se obtiene concatenando óptimos de duración fija y haciendo crecer luego la duración, por superaditividad de la media. (Cam) y la unión sobre los destinos dan integrabilidad uniforme de la exponencial de cada múltiplo fijo del máximo dividido por $b$ para $b$ grande. En $t=mb$, salvo fallo exponencial del cono del único destino final, las listas monótonas de bloques que se pueden visitar en los cortes suman a lo sumo $C_\gamma^m$ por conteo de composiciones. A lista fija los máximos de las losas son independientes. Elegir primero $\gamma$ pequeño, luego un parámetro de Chernoff grande en las unidades de $b$ y al final $b$ grande absorbe el conteo. Para otro $t$ se alarga hasta el múltiplo siguiente quedándose en la misma fila sin perder premio.

Por la misma razón de acceso, para dos puntos dados cuyo desplazamiento en filas dividido por la duración $t$ queda en $[0,1-\zeta]$ se puede pedir sólo una conexión con fallo $\le C_\zeta e^{-d_\zeta t}$. En toda conexión el premio es no negativo. Si $t$ y la distancia son $O(s)$, la trayectoria se queda en el intervalo espacial de sus extremos por monotonía, y su variación transversal es $O(s)$.

## 2. Un hecho de percolación que usaremos

En la malla cuadrada con pasos positivos de coordenada, se declaran vértices abiertos o cerrados. Si para todo conjunto finito $E$ de vértices
$$
               \mathbb P(E\text{ cerrado})\le q^{|E|},
 \tag{Cerrados}
$$
con $q$ suficientemente pequeño, hay probabilidad positiva de una trayectoria infinita abierta desde cero.

En efecto, salvo que el origen sea cerrado, si no hay tal trayectoria el conjunto alcanzable por pasos abiertos es finito por ramificación finita. Dibujar los cuadrados unidad centrados en sus vértices y tomar el contorno exterior de su unión. Tiene un recorrido cerrado de aristas distintas que deja los cuadrados a la izquierda y rodea el origen. Para verlo se puede recorrer la frontera de la cara no acotada de la red de lados de los cuadrados. La red es conexa por lados compartidos y cada arista pertenece a un ciclo, de modo que en esa cara no se repite arista, aunque se pueda repetir vértice. Por cierre, de las $m$ aristas de este recorrido exactamente $m/2$ tienen normal exterior con coordenada positiva. Los vecinos por esos lados son cerrados, pues son sucesores de vértices alcanzados. Cada uno puede cobrarse a lo sumo dos veces. Hay a lo sumo $C m^2 4^m$ recorridos posibles rodeando el origen, fijando primero el punto de inicio a distancia $\le 2m$. El costo total se acota por $q+\sum_{m\ge4}C m^2 4^m q^{m/4}<1$ para $q$ pequeño.


## 3. La probabilidad de exceder un apoyo en un cruce

Para $R,\epsilon>0$ fijos y $r=r_+$ o $r=r_-$,
$$
 \lim_{s\to\infty}
 \sup_{\substack{n>0,\ a,z\in\mathbb R}}
 \mathbb P\left\{\begin{array}{l}
       \exists\,\pi\text{ en }[a,a+n],\quad Z_r(\pi)>\epsilon s,\\
       |y(u)-z|\le R s\quad(a\le u\le a+n)
              \end{array}\right\}=0 .
 \tag{Cruce}
$$
Por traslación del tiempo y un entero en espacio basta $a=z=0$ ampliando el radio a $(R+1)s$. Fijaremos a continuación un radio $R$ arbitrario para ese caso. La estimación para los extremos implica la de cada pendiente intermedia por linealidad.

Supongamos que a lo largo de una sucesión $s\to\infty$, $n=n_s$, la probabilidad es al menos $p>0$. Denotemos por $e=1$ el caso $r_+$ y por $e=-1$ el caso $r_-$. Usaremos la malla de §2. En la capa $k=k_1+k_2$ del vértice $w=(k_1,k_2)$ el tiempo inicial será $t_k=k(n+d)$ con $d=L s$ a elegir. En esa capa colocamos $m$ tubos de duración $n$ por vértice, cada uno réplica por traslación espacio-temporal del de la prueba de cruce. Sus centros en la coordenada $y$ son
$$
 z_{w,l}=
 \big\lfloor c t_k+e\{A(k_1+2k_2)+lD\}s\big\rfloor-ct_k,
                     \qquad l=1,\ldots,m .
$$
Se fija $D>2R+4$ y $A=4mD$. Los tubos están separados dentro de la capa y las capas usan tiempos disjuntos. Los sucesos de cruce son conjuntamente independientes, ya que se determinan restringiendo los relojes a los respectivos tubos. Se dice que falla el primer requisito en $w$ si no hay cruce de los solicitados en ninguno de sus tubos. Su probabilidad es $\le (1-p)^m$.

En el intervalo de duración $d$ que sigue a esos tubos se exige que desde **cada** fila del extremo final de los tubos de $w$ a **cada** fila del inicio de los tubos de ambos sucesores haya conexión de $Z_r\ge-\epsilon s/2$. Es el segundo requisito. Para cualquiera de tales parejas el desplazamiento transversal $b$ cumple $0<e b\le4As$ para $s$ suficientemente grande. Su dirección es $c+b/d$. Elegimos $L$ grande después de $m$, de manera que todas estas direcciones sean interiores y por (Laterales)
$$
       d\,g(c+b/d)\ge d\,g(c)-r b-\epsilon s/4.
$$
La probabilidad de que falle el segundo requisito tiende a cero por (PuenteForma) con tolerancia $\epsilon/(4L)$ y la unión sobre $O_m(s^2)$ parejas. Todas las conexiones sólo usan filas en el intervalo entre sus extremos. En la coordenada $y$ basta radio $(5A+2L+2R)s$ en torno al centro del primer tubo del vértice. Por ello en cada capa se pueden colorear los vértices con $B=B(m,R,L)$ colores fijos de manera que los segundos requisitos de igual color sean independientes, por ejemplo usando $k_2$ módulo $B$ grande. También son independientes entre capas. El conjunto de segundos requisitos es independiente del de primeros por separación de tiempos.

Un vértice es abierto cuando cumple ambos requisitos. Para $q$ de §2 se elige primero $m$ con $(1-p)^m\le q/2$. Una vez fijados $L,B$, para $s$ suficientemente grande el fallo del segundo cuesta $\le(q/2)^B$. En cada elección de fallos del segundo tipo dentro de un conjunto dado se puede exigir sólo el color más numeroso, que contiene al menos la fracción $1/B$. Por independencia y suma sobre los dos tipos de fallo se obtiene (Cerrados).

A $s,n$ fijos de la sucesión suficientemente lejos hay así probabilidad positiva de concatenar indefinidamente los cruces por los conectores. Al tiempo $k(n+d)$ hay premio centrado $Z_r\ge k\epsilon s/2$ partiendo del tiempo cero. Las filas finales posibles hasta esa capa se incluyen en una lista de $O_{s,n}(1+k)$ enteros. Aplicando (LibreForma) a cada una con tolerancia fija $\epsilon s/(4(n+d))$ la probabilidad tiende a cero al crecer $k$. Esto prueba (Cruce).

## 4. Longitud de los cruces casi óptimos

Fijemos $r_0=(r_++r_-)/2$, $K>0$, $0<q_0<1$. Escribimos
$$
 \begin{aligned}
 P_s(n)&=\mathbb P\{\exists\,\pi\text{ en }[0,n]:
       |y(u)|\le 3s\text{ en todo el tramo},\quad Z_{r_0}(\pi)\ge -K s\},
 \\
 N(s)&=\min\{n\in\mathbb N,\ n\ge1:P_s(n)\le q_0\}.
 \end{aligned}
$$
Para $s$ grande esta longitud existe, y
$$
                   N(s)/s\longrightarrow\infty,\qquad N(s)\le\lceil s^3\rceil .
 \tag{LongitudTubo}
$$

Para la primera afirmación, consideremos $1\le n\le C s$ con $C$ fijo arbitrario. Si $n\le a s$, para $a$ suficientemente pequeño quedarse quieto desde cero basta, pues se pierde a lo sumo $v(r_0)n$ y se cumple el confinamiento. En $a s<n\le C s$ dividimos la duración en $m$ partes iguales con $m$ fijo mayor que $4C+2$. Unimos las filas $\lfloor cu\rfloor$ en los cortes. La monotonía de las filas deja toda conexión dentro del tubo. Por (PuenteForma), continuidad de $g$ en $c$ y error acotado en los desplazamientos, se logra la cota en todos los tramos sumados con probabilidad tendiente a uno uniformemente, usando tolerancia $K/(4(C+1))$.

Para la segunda afirmación sea $n=\lceil s^3\rceil$. En el tubo determinista añadimos un Poisson independiente de tasa $\gamma=s^{-2}(2K+4)$ por fila. El segundo momento de la densidad de la ley resultante con respecto a la original es
$$
             \exp\{\gamma^2\operatorname{vol}(\text{tubo})\}\le C_K,
$$
pues el volumen, con medida de cuenta por Lebesgue, es $\le (6s+2)n$. Cuando se logra el cruce original se fija uno medible. A lo largo de él se ganan, quedándose en la fila en cada marca nueva, tantas unidades como una Poisson de media $\gamma n$, condicionalmente en el ambiente viejo. Con probabilidad $1-o(1)$ esa cantidad supera $(K+1)s$. La elección medible se puede hacer enumerando las subsecuencias de saltos posibles de la lista finita. Por Cauchy–Schwarz la probabilidad $P_s(n)(1-o(1))$ queda mayorada por $C_K^{1/2}$ por la raíz de la probabilidad de un cruce con $Z_{r_0}>s$ bajo la ley original. Tiende a cero por (Cruce). Esta modificación usa la libertad de cobrar quedándose en la misma fila. No se presupone acceso simultáneo.

Finalmente hay infinitos $s=2^k$ para los cuales, si $s_j=s/2^j\ge 2^{k_0}$ y $j\in\mathbb Z_{\ge0}$,
$$
                     N(s_j)\ge 2^{-4j}N(s).
 \tag{RecordTubo}
$$
En efecto basta tomar mínimos sucesivos de $N(2^k)/2^{4k}$ desde un $k_0$ tal que las longitudes existan. El cociente tiende a cero. En la [extensión a extremos libres](extremos.md) se usarán sólo estas escalas.

