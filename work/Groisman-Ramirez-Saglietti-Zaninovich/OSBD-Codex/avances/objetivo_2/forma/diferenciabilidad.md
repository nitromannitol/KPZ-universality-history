# Diferenciabilidad de la forma de semilla en toda dirección interior

**Teorema sin (CU).** En el modelo OSBD de relojes independientes de Poisson de tasa uno sobre la recta, para toda dirección $0<c<1$ hay una única pendiente $r(c)$ que realiza la dualidad y se tiene
$$
 \boxed{\quad g\in C^1((0,1)),\qquad
       g'(c)=-r(c),\qquad
       \arg\min_r(v(r)-cr)=\{r(c)\}.\quad}
 \tag{FormaUno}
$$
El argumento para la existencia de la derivada es puntual en $c$. La continuidad da el desarrollo de primer orden local uniforme. La derivada puede tener, hasta donde muestra este teorema, intervalos de constancia.

Se sigue la estructura de etapas de [Janjigian, Rassoul-Agha y Seppäläinen, §7](https://arxiv.org/pdf/2611.33433). Las estimaciones requeridas aquí se demostraron para OSBD en [cruces](cruces.md) y [extremos](extremos.md). No se usa la cota (Anillo) ni se supone que existan equilibrios para cada pendiente.

## 1. Ocurrencias disjuntas verificables por puntos de Poisson

En una región determinista con volumen finito, para sucesos crecientes $A_1,\ldots,A_d$ de las marcas de Poisson, consideramos la existencia de $d$ sublistas disjuntas de la lista observada que satisfacen los respectivos sucesos. Para las pruebas de caminos utilizadas abajo se cumple
$$
 \mathbb P\{A_1,\ldots,A_d\text{ con sublistas disjuntas}\}
                    \le\prod_{i=1}^d\mathbb P(A_i).
 \tag{Disjuntos}
$$
Las búsquedas con tiempos libres son medibles por [extremos §3](extremos.md), y basta enumerar sublistas de una familia finita de marcas. Una trayectoria da un certificado con las marcas cobradas, pues los saltos sólo requieren sus marcas de llegada. Las comprobaciones son crecientes por la posibilidad de permanecer en cada llegada adicional.

Para precisar el paso de la desigualdad de van den Berg y Kesten de Bernoulli a la versión necesaria (véase también [D, (BK)](../../../notas/D/OSBD_obstruccion_CPo.md)), se parte de una lista de Poisson de intensidad $m$ veces la original, $m$ entero, y se retiene cada punto con probabilidad $1/m$ independientemente. Dada la lista se aplica la desigualdad finita a los bits de retención. Para $d$ sucesos se itera, pues la ocurrencia disjunta de sucesos crecientes es creciente, y una unión de sublistas disjuntas la certifica. Las sublistas de puntos retenidos que aquí se emplean son certificados positivos. La ley no condicionada de los retenidos es siempre la original. Para cada $i$ la probabilidad condicional $p_i$ de $A_i$ converge en segunda media a su probabilidad ordinaria. En efecto para su segundo momento se usan dos retenciones condicionalmente independientes. Las listas que sólo quedan en una de las dos son Poisson independientes de intensidad $1-1/m$ en unidades de la original. La parte común es Poisson de intensidad $1/m$. Por acoplamiento completando con dos copias independientes de esa parte, el error frente a dos listas originales independientes es a lo sumo tres veces el volumen dividido por $m$. Así converge el segundo momento al cuadrado de la media. Se pasa al límite en la media del producto de los $p_i$, acotados por uno. Esto da (Disjuntos) incluso para sucesos idénticos en una misma región, sin redondear los tiempos aleatorios.

## 2. Las pruebas raras en cada caja

Supongamos $r_-<r_+$ para algún $c\in(0,1)$ y escribamos
$$
 \sigma=(r_+-r_-)/2>0,\qquad r_0=(r_-+r_+)/2,\qquad h=\sigma s/4 .
$$
La letra $\sigma$ es local a la prueba. Elegimos $K=\sigma$ en la definición de $N(s)$ y un número $q_0>0$ pequeño que se fijará por el conteo de §4. Tomamos $s=2^k$ grande de (RecordTubo), $n=N(s)$. Para enteros $m,b$ consideramos la celda de inicio
$$
                 mn\le u<(m+1)n,\qquad b s\le y(u)<(b+1)s.
$$
Asociamos la caja de tiempo $[mn,(m+3)n]$ y radio transversal $3s$ alrededor de
$$
           z_{m,b}=\lfloor c(m+1)n+b s\rfloor-c(m+1)n .
$$
El centro se elige con relación al comienzo del intervalo temporal del medio. En esa caja definimos el suceso $A_{m,b}$ como la unión de los dos siguientes.

1. Algún camino contenido en la caja durante todo el intervalo $[(m+1)n,(m+2)n]$ tiene en ese intervalo $Z_{r_0}\ge -4h$.
2. En algún subintervalo de la caja hay un camino contenido en ella con $Z_{r_-}>h$ o $Z_{r_+}>h$.

La primera prueba tiene probabilidad a lo sumo $q_0$ por traslación exacta y la definición de $N(s)$. La segunda cuesta $o_s(1)$ por (Subtramo) con $C=R=3$ y $\epsilon=\sigma/4$. Por tanto para $s$ suficientemente grande,
$$
                          \sup_{m,b}\mathbb P(A_{m,b})\le 2q_0 .
 \tag{CajaRara}
$$

## 3. Etapas y cobro de cada exceso

Sea un camino desde $(0,0)$ hasta tiempo $T$ arbitrario, leído hacia adelante. Desde el punto actual de tiempo $a$ terminamos una etapa cuando han transcurrido $2n$ o por primera vez $|y(u)-y(a)|\ge s$, lo que suceda primero. Si ya no alcanza el tiempo se considera un resto, de longitud posiblemente nula. La definición usa los valores por derecha. Hay un número finito de marcas en el camino casi seguramente, pues el avance más rápido desde cero tiene tiempos sucesivos de llegada con diferencias exponenciales independientes. Entre saltos hay deriva transversal constante $-c$ y los saltos son de tamaño uno. Los extremos izquierdos en el sentido temporal no se cobran de nuevo. Se obtiene una lista de $M$ etapas completas y un resto. Se tiene $M\ge T/(2n)-1$.

Cada etapa y el resto caben en la caja de su celda inicial. El desplazamiento transversal de la etapa es a lo sumo $s+1$ en módulo, incluyendo el posible exceso en el salto final, y la distancia inicial al centro es $\le s+1$. Una etapa completa con $Z_{r_0}>-2h$ certifica el suceso de su caja usando sólo sus propias marcas cobradas. En efecto, para una salida transversal
$$
          \max(Z_{r_+},Z_{r_-})=Z_{r_0}+\sigma|y(u)-y(a)|>h .
$$
Para una salida por duración, el camino contiene todo el intervalo del medio. Si no certifica la primera prueba, su premio centrado allí es $<-4h$. Alguna de las otras dos piezas debe tener $Z_{r_0}>h$, lo que certifica la segunda, por ser $Z_{r_0}$ la media de los dos apoyos. El empate entre formas de salida se puede resolver por cualquiera.

Una etapa puede dar un exceso mayor. Para cada etapa o resto reiniciamos el recuento de $Z_{r_0}$ cada vez que el incremento desde el último reinicio supera $h$. El proceso decrece entre marcas a velocidad $v(r_0)>0$ y cada salto es $\le 1+|r_0|$. Para $s$ grande cada fragmento cerrado así da un premio centrado $\le 2h$ y un certificado propio de la segunda prueba. Si hay $d$ fragmentos de este tipo, la suma total en la etapa o resto es a lo sumo $2hd+h$. Si $d=0$ en una etapa completa con $Z_{r_0}>-2h$, usamos su certificado anterior y ponemos $D=1$. En los demás casos ponemos $D=d$. Resulta
$$
 \begin{aligned}
       Z_{r_0}(\text{etapa})&\le -2h+5hD,\\
       Z_{r_0}(\text{resto})&\le h+5hD .
 \end{aligned}
$$
Cada $D$ certifica esa cantidad de ocurrencias de $A_{m,b}$. Los certificados de toda la lista son disjuntos por la partición en intervalos abiertos por la izquierda y cerrados por la derecha. Esto sigue valiendo para visitas repetidas a la misma celda.

## 4. Conteo y contradicción

La celda de inicio es fija. Entre dos consecutivas el índice de tiempo crece en $0,1$ o $2$ y el transversal cambia en a lo sumo dos. Hay a lo sumo $15^M$ itinerarios incluyendo el resto. Si $Z_{r_0}$ total es $>-Mh$, la suma de los certificados es $>(M-1)/5$. Para $M\ge 2$ podemos conservar exactamente $k=\lfloor M/10\rfloor$ certificados, repartidos en $M+1$ posiciones de a lo sumo $2^{M+k}$ formas. Dada una lista de celdas y esta distribución, la probabilidad de las ocurrencias disjuntas es a lo sumo $(2q_0)^k$ por (CajaRara) y (Disjuntos), aplicados a la unión finita de las cajas correspondientes. El costo sumado sobre $M\ge T/(2n)-1$ para $T$ grande tiende a cero al crecer $T$ con $s,n$ fijos si se toma de entrada
$$
                  30 (4q_0)^{1/10}<1 .
$$
En particular, con probabilidad tendiente a uno todos los caminos desde cero hasta tiempo $T$ tienen $Z_{r_0}\le -hT/(4n)$ para $T\ge4n$.

Desde la semilla en cero al destino $\lfloor cT\rfloor$, (PuenteForma) con una tolerancia fija menor que $h/(8n)$ y continuidad de $g$ dan un camino que contradice esa conclusión con probabilidad tendiente a uno. Luego $r_-=r_+$. Por (Laterales) existe $g'$ en todo $(0,1)$ y $g'(c)=-r(c)$. Si $c_j\to c$ interior, los minimizadores están en un compacto y cualquiera de sus límites minimiza en $c$. La unicidad da continuidad. Integrar la derivada da el resto local uniforme $o(|\Delta c|)$. Esto demuestra (FormaUno).

El paso a una cota bilateral para las diferencias de $r(c)$ sigue pendiente. Las constantes de (Subtramo) se eligen a una tolerancia fija por vez y no proporcionan esa cota.

