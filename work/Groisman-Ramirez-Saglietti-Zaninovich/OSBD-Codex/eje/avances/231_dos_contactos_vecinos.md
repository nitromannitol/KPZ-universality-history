# Dos columnas vecinas con actividad en una ventana corta

**14 de diciembre de 2026.** En una discrepancia temporal, la existencia de un pago adicional contemporáneo en la columna anterior tiene un costo que tiende a cero al reducir la ventana respecto de $\ell$. Se prueba una cota para esa probabilidad y también para el número de pagos. Usamos un comparador libre con fuente de Poisson y huecos geométricos.

## 1. Resultado

Tomemos las dos pendientes en la ley ordinaria de [229]. En un intervalo $(0,u]$ llamemos $V_u$ al suceso de al menos una transferencia de discrepancia en la columna cero. Denotemos por $R_i(u)$ el exceso de corriente de la pendiente mayor en la columna $i$ en ese intervalo, como en [229]. En particular $R_0(u)$ es al menos la cantidad de eventos de transferencia en la columna cero. Para cada $0<\epsilon<1/2$ y $p\ge1$ fijos, con $M=\sqrt\ell$, $N=2\ell/\delta^2\to\infty$ y $N\le\ell^\nu$, se tiene
$$
 \mathbb E\left[\mathbf1_{V_u}\mathbf1_{\{R_{-1}(u)>0\}}
          \left(1+\frac{R_0(u)}{\sqrt u}\right)^p\right]
        \le \frac{C_{p,\epsilon,\nu}}{\sqrt N}
                               (u/\ell)^{1-\epsilon}
                                  \qquad(1\le u\le\ell).          \tag{1}
$$
En el lado izquierdo los dos pagos pueden estar en cualquier orden y en instantes arbitrariamente próximos.

## 2. El comparador con fuente

En una lista finita de columnas $b,\ldots,0$, $b<0$, colocamos en $b$ una fuente que sube de a uno según un Poisson de tasa $1+\lambda$ desde altura cero. En las demás columnas usamos los Poisson unitarios. Sean $F_j(t)$ las alturas del modelo **libre**, con aumentos permitidos en el índice de columna sin cobro ni consumo de tiempo. Al usar una marca en $j>b$, $F_j$ sube una unidad y se empujan los valores consecutivos de su derecha que eran iguales al valor previo. En una marca de la fuente se empuja con la misma regla. Esta evolución conserva las alturas no decrecientes. Se obtiene también por maximización desde las alturas iniciales con las transiciones libres, incluyendo la opción de permanecer en la fuente un tiempo cualquiera y luego avanzar. Se verifica directamente por inducción sobre las marcas.

Tomamos los huecos iniciales $F_j-F_{j-1}$ independientes, con ley
$$
           \Pr(Y=k)=(1-z)z^k\quad(k\ge0),\qquad
                 z=(1+\lambda)^{-1},\qquad \mathbb E Y=1/\lambda .
$$
Esa ley producto de huecos se conserva en cada tiempo determinista. En efecto numeremos los huecos $1,\ldots,d$ donde $d=-b$, con la fuente en el índice auxiliar cero. Un reloj interior de índice $i$ suma una unidad en el hueco $i$ y la sustrae del primer hueco positivo estrictamente posterior si existe. La fuente sólo sustrae la unidad en el primer hueco positivo, si lo hay. Para sumar las tasas de entrada de un vector final de huecos, incluidas las transiciones nulas de la fuente, fijemos primero el índice $k$ del que se ha sustraído, $1\le k\le d$. El reloj causante debe ser el último índice positivo estrictamente anterior a $k$ en el **vector final**, o el de la fuente si no lo hay. El predecesor queda determinado restaurando la unidad en $k$ y quitándola del índice causante si es interior. La razón de sus pesos producto, anterior sobre final, es uno para un reloj interior y $z$ para la fuente. Multiplicando por la tasa da uno en ambos casos. Para $k=d+1$ que significa sin sustracción, se usa el último índice positivo o la fuente si no hay ninguno. El aporte es $1/z$ tanto para una transición interior como para la nula. La suma es $d+1/z$, la tasa de salida total incluyendo la transición nula. El número de marcas es localmente finito con tasa constante, así se concluye la invariancia.

## 3. Un intervalo anterior y sus orígenes

Pongamos $A=\ell/u\ge1$. Elegimos $0<\alpha<1/100$ suficientemente pequeño según $p,\epsilon$ al final. Sea
$$
         B=B_0 A^\alpha,\qquad K=B^4,\qquad T=\ell K,\qquad
         W=2K^{2/3},
$$
con $B_0$ constante suficientemente grande. Para $V_u=\{Z_0(0)>Z_0(u)\}$ usamos la localización de [228, §2] con $D=B$ y con los destinos adicionales de la pendiente mayor en las tres columnas $-2,-1,0$ en los tiempos cero y $u$. Se tiene $DW\le K/8$ y $K$ queda en un grado polinómico fijo. El suceso $U$ de masa anterior y el éxito $G$ de localización cumplen por [226, (2)–(4)] y [227],
$$
 \Pr(U)\le C B^2/\sqrt N,\qquad
         V_u\cap G\subset U,\qquad
 \Pr(V_u\cap G^c)\le C_q B^{-q}/\sqrt N                          \tag{2}
$$
a orden arbitrario, ya que $L\le C K$ en la notación de [226]. El suceso $U$ se determina hasta $-T$. En el acierto $G$, todos los orígenes indicados caen dentro de $I=\mathbb Z\cap[-3K,-K/3]$ para $B_0,\ell,N$ grandes, por $c'/c\to1$. Se puede exigir la misma inclusión para todos los tiempos intermedios en esas tres columnas. En efecto, con la entrada fija a tiempo $-T$, el menor y el mayor origen óptimo hacia un mismo sitio son no crecientes con la duración. Si un óptimo de un destino anterior empezase estrictamente a la izquierda de uno hacia el mismo sitio a tiempo posterior, se encontrarían a más tardar en el destino anterior. Intercambiando prefijos resultarían ganadores los dos orígenes hacia ambos destinos, lo que da las dos monotonías. Se leen las alturas después de las marcas y se pueden usar también límites a izquierda.

Los momentos necesarios para absorber fallos son
$$
        \mathbb E[\mathbf1_{V_u}(1+R_0(u)/M)^q]\le C_q/\sqrt N
                                                           \quad(q\ge1).
                                                                    \tag{3}
$$
En efecto se procede como en [229, §2] con los momentos de orden $q$ en [228, (1)], usando $m=1$. Basta $R_0(u)\le R_0(2\ell)$. Para el Poisson centrado en esa duración se integra la cota de [226, (2)] hasta nivel $N$ en unidades $M$, eligiendo orden de fallo y de cola mayor que $4q+10$, y sobre $N$ la cola ordinaria a ese mismo orden. Se usa también $\Pr(V_u)\le C/\sqrt N$ por [227, (2)].

## 4. Comparación con caminos libres en una caja finita

Añadimos a la losa desde $-T$ el modelo de §2 con $b=-\lceil4K\rceil-1$, fuente y huecos iniciales mutuamente independientes e independientes de la realización estacionaria original completa, incluidos los gradientes y las marcas, tasa $1+\lambda$ con
$$
                            \lambda=B^2/M .
$$
Se tiene $\lambda\le1$ para $\ell$ grande en todo el rango. En las columnas interiores se usan los relojes originales. Sea $F^I$ la evolución libre desde las alturas originales de pendiente mayor en $I$ a tiempo $-T$, sin más entradas ni fuente. El modelo $F$ de §2 y $F^I$ usan costos libres idénticos en las columnas $\ge\min I$.

Salvo probabilidad $\le C_q B^{-q}$ para todo $q$ fijo, se cumplen las propiedades siguientes, expresables sólo con los relojes y los auxiliares desde $-T$.

1. En $F$ para los destinos $-2,-1,0$ a tiempo cero, todos los óptimos provienen de la fuente. Para comprobarlo, el valor de cada destino es al menos la cuenta de la fuente en $T$, que es $\ge T+\lambda T/2$ con el costo de fallo indicado por Chernoff, pues $\lambda\sqrt T=B^4$. La mayor altura inicial de las columnas interiores es la suma de $d=O(K)$ geométricas. A todo orden fijo su norma es $\le C_q K/\lambda=C_q M B^2$, mientras que $\lambda T=M B^6$. Por Markov a orden suficiente esa altura es $\le\lambda T/8$ con el costo indicado. La mejor cadena sin fuente tiene, antes del precio inicial, premio a lo sumo el libre en $d$ columnas a duración $T$. Por [113, (1)] es $\le T+\lambda T/4$ salvo el mismo tipo de fallo, pues su centro es $T+2\sqrt{Td}=T+O(M B^4)$ y su escala de cola es a lo sumo $\sqrt T=M B^2$. La ley de la cadena más larga se lee con la misma orientación de columnas, por reflexión si se invierte la numeración.

2. Para toda pareja de $i\in I$ a $j\in\{-2,-1,0\}$ y duración $T+s$, $0\le s\le u$, el libre y el premio de semilla original difieren en a lo sumo
$$
                           E=C K^2\log^2(2+\ell) .
$$
En efecto en las $O(K)$ columnas y el tiempo total $T+u$ exigimos que cada intervalo completo de la malla de longitud $l=\log^2(2+\ell)$ contenga entre una y $3l$ marcas y que el último parcial no exceda $3l$. Vale salvo fallo menor que toda potencia de $\ell^{-1}$ por unión y las colas de Poisson, ya que la duración y el número de columnas están acotados polinómicamente en $\ell$. Un intervalo de longitud $h$ tiene entonces $\le C(h+l)$ marcas por columna y todo intervalo de longitud $3l$ contiene una marca interior.

   El libre reparte la duración en $j-i+1$ intervalos consecutivos que pueden ser vacíos, recogiendo marcas de cada columna en su propio intervalo. Para hacerlos viables se mezcla su partición con la uniforme en proporción $3l(j-i+1)/(T+s)<1$, dando a cada tramo longitud al menos $3l$. Cada corte se mueve $\le 3l(j-i+1)$ y la pérdida total es $\le E$ por las cotas de cuentas, incluso al descartar las marcas en los cortes. La nueva cadena visita todas las columnas y es viable para la semilla de [59, §2]. El otro sentido es inmediato por libertad de avance.

3. Para cada columna interior, el Poisson compensado desde cero en $[0,u]$ tiene máximo en módulo $\le B\sqrt u$. Esto sigue de Doob y las normas de Poisson a orden suficientemente alto, antes de la unión sobre $O(K)$ columnas, porque $u\ge1$.

Denotamos el acierto de las tres pruebas por $J$. En $G\cap J$ se tiene
$$
      F_j^I(s)-E\le h_j^{r+\delta}(s)\le F_j^I(s),
                \qquad j=-2,-1,0,\quad 0\le s\le u .              \tag{4}
$$
Se usan las mismas constantes de anclaje para la entrada y la salida. Además, por la tercera prueba y la monotonía de las alturas libres en la columna,
$$
                  F_j^I(s)-F_j^I(0)\le s+C K B\sqrt u .
$$
En efecto cada candidato empieza desde un sitio en el corte cero con altura a lo sumo $F_j^I(0)$ y en cada una de las $O(K)$ columnas su cuenta difiere de la duración del tramo en $\le 2B\sqrt u$ (ampliando la constante para marcas en las puntas). No hay fuente en $F^I$. Así para los tres destinos, usando también el Poisson propio como minorante de los aumentos de OSBD,
$$
             \left|h_j^{r+\delta}(s)-h_j^{r+\delta}(0)-s\right|
                 \le E+C K B\sqrt u\le C_\alpha B^9\sqrt u .
                                                                    \tag{5}
$$
Usamos $\log^2(2+\ell)\le C_\alpha (\ell/u)^\alpha\sqrt u$ en el rango de (1). Los controles incluyen los límites izquierdos.

## 5. Dos huecos del comparador

La primera prueba de §4 da por intercambio en el modelo libre
$$
       F_i(0)-F_{i-1}(0)\le F_i^I(0)-F_{i-1}^I(0),
                       \qquad i=-1,0.                            \tag{6}
$$
En efecto el camino hacia $i$ desde la fuente y el de $F^I$ hacia $i-1$ deben cruzarse por el orden de las puntas. El primero parte a la izquierda de todos los orígenes permitidos del segundo. Se expande cada avance libre en pasos contiguos sin premio y se intercambian los sufijos en un contacto en una columna interior, conservando los dos precios iniciales. Si el contacto está a la hora de una marca, se lee el camino en la malla ordenada de instantes antes y después de cada cobro, con los pasos de columna permitidos en cada corte. Los cobros que efectivamente usan las dos trayectorias se mantienen con multiplicidad en la suma. La cola del camino procedente de la fuente ya no usa esa fuente después de entrar en las columnas del otro camino.

En $V_u$ y $R_{-1}(u)>0$, cada uno de los dos gradientes $\eta_{-1},\eta_0$ de la pendiente mayor fue estrictamente positivo justo antes de alguna marca en $(0,u]$. Por (5), en el acierto $G\cap J$ esto obliga a
$$
        h_i^{r+\delta}(0)-h_{i-1}^{r+\delta}(0)
                                 \le C_\alpha B^9\sqrt u
                           \qquad(i=-1,0).
$$
Por (4) y (6) los dos huecos correspondientes de $F$ están entre cero y $C'_\alpha B^9\sqrt u$. En la ley marginal de $F$ el costo es, por §2,
$$
            \le C_\alpha \lambda^2 B^{18} u
                            = C_\alpha B^{22}/A .                 \tag{7}
$$
Se usó $\Pr(Y\le v)\le (1+v)\lambda$. Este suceso sobre $F$ es independiente de $U$, no se condiciona en $G$ ni en $J$ al evaluar su costo. Por (5) y la tercera prueba de §4, $R_0(u)\le C_\alpha B^9\sqrt u$. En consecuencia por (2) y (7) el término de (1) sobre $G\cap J$ se acota por
$$
                        C_{\alpha,p}\frac{B^{24+9p}}{A\sqrt N}.
$$

En la parte de $V_u$ excluida, por (2) y la independencia de $U$ respecto de $J$ la probabilidad es $\le C_q B^{-q}/\sqrt N$ a orden arbitrario. Para los momentos del factor de (1) se usa Cauchy–Schwarz con (3) a orden $2p$. El costo es $\le C_q A^{p/2} B^{-q/2}/\sqrt N$. Se elige $\alpha(24+9p)<\epsilon$ y después $q$ suficientemente grande. Esto demuestra (1).

La comparación de huecos con fuente retoma el mecanismo de [05, §4] y [M, lema 5.2]. Se dio el balance directamente para el modelo libre y se usaron [113], [226]–[228] para los demás controles. No se ha supuesto una ley geométrica para los gradientes de OSBD. El factor $N^{-1/2}$ al multiplicar (7) por la cota de $U$ procede de la localización relativa, y en ningún paso se condicionó el producto geométrico en una discrepancia contemporánea.
