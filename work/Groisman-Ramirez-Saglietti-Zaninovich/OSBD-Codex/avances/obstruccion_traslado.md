# Qué exigiría una separación estricta del costo de traslación

**Resultado condicional.** Estudiamos (CostoTraslado) de [compresión de innovaciones](compresion_innovaciones.md) §8. En esta nota se supone (CU) **y** la cota cúbica de presión disponible en un compacto de pendientes con margen para los comparadores. El propósito de suponer la potencia buscada es comprobar qué debería implicar una solución por separación estricta del cociente. Al final obtenemos la implicación adicional de varianza sublineal para las sumas espaciales. No se ha probado que esta varianza sea o no sublineal.

## 1. La prueba por una innovación espacial

Se trabaja en equilibrio a tiempo ordinario, a una sola pendiente $r$. Sean
$$
 c=v'(r),\quad X_j=\eta_j(0)-r,\quad
 k_j=f(\eta_j(0))=1+\eta_j(0)^+,\quad K_j=k_j-v(r).
$$
Denotamos por $C_j$ las historias de incrementos de la fila $j$ hasta cero. La traslación $\tau_j$ lleva los índices al sumarles $j$. Dados $d\ge1$ y $n\in\mathbb N\cup\{\infty\}$ con $n\ge d+10$, usamos las proyecciones
$$
 \Pi_i=\mathbb E[\ \cdot\mid\eta_j(0),\ j\ge i,\ C_j,\ j\ge i+n],
 \qquad \Pi=\Pi_1,\qquad Q=I-\Pi,\qquad D=\Pi_0-\Pi_1 ,
$$
omitiendo las historias si $n=\infty$. Sea $1/2\le z<1$, $\delta=1-z$, $N=1/\delta$ y
$$
 S=\sum_{j\ge0} z^j X_{-j},\qquad B=\sum_{j\ge0} z^j K_{-j},
 \qquad H=\Pi S,\quad Y=QS,\quad F=DS,\quad m=\|F\|_2.
$$
Por anidamiento y traslación
$$
  F=X_0+z\tau_{-1}H-H,\qquad
  Y=F+z\tau_{-1}Y,\qquad \|Y\|_2^2=m^2/(1-z^2).
\tag{PruebaEspacial}
$$
En efecto $\Pi_0 S=X_0+z\tau_{-1}H$ y $S-\Pi_0 S$ es ortogonal a $F$. Para $\partial_i$ tomamos la diferencia de la evaluación tras la marca en $i$ y la anterior, conservando las historias remotas. La función $F$ es admisible para (CostoTraslado) con $L\le n$ si $L\ge d+1$ y $F\ne0$. De hecho está centrada incluso al dar todos los gradientes desde el sitio uno y las historias desde el sitio $n+1$. Las funciones tienen momentos de todos los órdenes a $z$ fijo y las diferencias pedidas tienen segundo momento finito por (HistoriaRemota) de [amplitud en el borde](amplitud_borde.md) §8.2 con $q=2$ o (PalabraTerminal) de [borde condicional](borde_condicional.md) §5.

Pongamos $b_N=N^{-1/12}(\log(2N))^{1/4}$. Entonces, con constante independiente del radio $d$ y del corte $n$,
$$
 \boxed{\displaystyle
   \mathsf D_{d,1}(F)\le
    (1-c)m^2+C\left\{b_N(m+b_N)
           +\delta d(m+b_N)^2\right\}\qquad(d\le N).}
\tag{ObstruccionTraslado}
$$
Sólo se usa la fase uno. En particular si $d=o(N)$ y se exige $\mathsf D_{d,1}(F)\ge(1-c+\epsilon)m^2$ para esta familia, con $\epsilon>0$ fijo, necesariamente $m=O_\epsilon(b_N)$.

## 2. Proyección sobre el semieje derecho

Sea $P_t$ el semigrupo del perfil de gradientes y $\mathcal L$ su generador en $L^2$. Para observables que además leen las historias desde $n$ se utiliza el proceso ampliado formado por el perfil y esas historias en el instante actual, con el último tiempo trasladado al origen. Su semigrupo $\widehat P_t$ actúa en la ley estacionaria ampliada y coincide con $P_t$ sobre funciones del perfil. El futuro de ese dato se genera con relojes independientes. Para toda función real $U$ sólo del perfil, en el dominio de $\mathcal L$ con momentos de todos los órdenes, y toda prueba real $J$ del dato ampliado también con esos momentos, se tiene
$$
 \lim_{h\downarrow0}\frac{\langle QJ,(\widehat P_h-I) Q U\rangle}{h}
           =\langle QJ,\mathcal L U\rangle
                    -\langle D J,\partial_0\Pi U\rangle .
\tag{ProyeccionDerecha}
$$
Para la parte $\Pi U$ se separa según el número de marcas en cero entre tiempos cero y $h$. Sin marcas el dato de $\Pi$ a tiempo $h$ se calcula con el dato inicial de $\Pi$ y los relojes independientes a la derecha, de modo que se anula la contribución al producto con $QJ$. La contribución con al menos dos marcas es $o(h)$ por Hölder con momentos de orden ocho y la probabilidad $O(h^2)$.

En el caso de una marca en cero el dato inicial es ordinario, y la evaluación final de $\Pi U$ converge en segunda norma a su evaluación tras la actualización de los gradientes conservando las historias. En general, este mismo hecho vale para toda función del dato ampliado en cuarta norma, con una única marca en $i$ dentro de cualquier conjunto finito de filas considerado que incluya $i$, para $0\le i\le d$. Explicamos el control. Para cilindros acotados con un número finito de instantes deterministas basta la ausencia de otras marcas locales en el lapso y de saltos en las historias en los instantes consultados. 
Para el dato a tiempo $h$, la medida de ese suceso dividida por $h$ está dominada por una medida de densidad
$$
         h^{-1}\int_0^h \widehat P_w^* r_i\,dw
$$
por Mecke, siendo $r_i$ la densidad de la actualización terminal respecto de la ley ordinaria del dato ampliado. En efecto se agrega la marca en $h-w$ al proceso ordinario y la inserción en ese instante no modifica ninguna historia de las filas desde $n$. Esa densidad promedio tiene segunda norma acotada por la de $r_i$, finita por (HistoriaRemota). El error de aproximación en segunda norma para las evaluaciones, incluida la terminal, se controla por el error de cuarta norma inicial, como en [objetivo.md](objetivo.md) §43.2.

La contribución de una marca en cero dividida por $h$ converge por tanto a $\langle QJ,\partial_0\Pi U\rangle$. Como la evaluación modificada es medible para $\Pi_0$, se puede usar $DJ$ en vez de $QJ$. Esto demuestra (ProyeccionDerecha).

Sea $e(G)$ el límite de $h^{-1}\mathbb E[(G(h)-G(0))^2]$ para el proceso ampliado, cuando existe. Por estacionariedad y (ProyeccionDerecha),
$$
 \begin{aligned}
    e(U)&=-2\langle U,\mathcal L U\rangle ,\\
    e(QU)&=-2\langle QU,\mathcal L U\rangle
                       +2\langle DU,\partial_0\Pi U\rangle,\\
    \sum_{i=0}^d\|\partial_i G\|_2^2
       &\le e(G) \qquad(G=U,\ QU).
 \end{aligned}
\tag{EnergiaDerecha}
$$
La última cota retiene los sucesos disjuntos de una única marca en las filas de cero a $d$ y usa la misma convergencia. Para dos elementos $U,V$ como arriba, la polarización de $e$ entre $QU,QV$ existe y tiene módulo $\le\sqrt{e(QU)e(QV)}$ por Cauchy–Schwarz en los incrementos. No se afirmó pertenencia a un dominio del generador para las proyecciones.

## 3. La energía de $Y$ y el costo a fase uno

Por la ecuación de conservación y la convergencia de las series en segunda norma,
$$
      \mathcal L S=-K_0+\delta\tau_{-1}B,\qquad
      \partial_0 S=-k_0,\qquad \partial_i S=0\quad(i\ge1).
$$
Aquí las coordenadas están en el dominio por compensación de los relojes, fuerte continuidad del semigrupo en segunda norma y momentos locales. Se pasa de las sumas finitas a $S$ por cerradura. Como $\langle Y,K_0\rangle=\langle F,k_0\rangle$, (EnergiaDerecha) da
$$
 e(Y)=-2\langle F,\partial_0Y\rangle-2\delta\langle Y,\tau_{-1}B\rangle.
\tag{EnergiaResidual}
$$
Por tanto
$$
 \|F+\partial_0Y\|_2^2+\sum_{\ell=1}^d\|\partial_\ell Y\|_2^2
  \le m^2-2\delta\langle Y,\tau_{-1}B\rangle=:T.
\tag{RestoTraslado}
$$
Para el primer término de $\mathsf D_{d,1}$ se tiene por (PruebaEspacial)
$$
 F-\partial_0\tau_1 F= F-k_0-z\partial_0H
           = F+\partial_0Y+\delta\partial_0H.
$$
Para $\ell\ge1$ por el mismo cálculo
$$
 \partial_\ell\sum_{j=1}^{\ell+1}\tau_j F
             =z\partial_\ell H
                  -\delta\sum_{j=1}^{\ell}\partial_\ell\tau_j H .
$$
En efecto la suma de los $X_j$ se conserva y $\tau_{\ell+1}H$ no lee el par. Como $\partial_\ell H=-\partial_\ell Y$ para $\ell\ge1$, y $\|\partial_0 H\|_2\le C+\sqrt{e(Y)}$, se obtiene
$$
 \sqrt{\mathsf D_{d,1}(F)}
     \le\sqrt T+C\delta\left\{\sqrt d+d\sqrt{e(Y)}\right\}.
\tag{RadioTraslado}
$$
Se separa $j=\ell$, de costo $\|\partial_0H\|_2$ para cada $\ell$ por estacionariedad. Los restantes índices constituyen sumas parciales de los costos de orden positivo, y la norma de la lista de esas sumas en $\ell^2(\{1,\ldots,d\})$ es a lo sumo $d$ por la norma de la lista inicial.

## 4. Comparar la actividad con el gradiente

Ahora usamos la hipótesis cúbica. Por [F] (EspP) y suma por partes, $\|S\|_2\le C\sqrt N$, de donde $m\le C$. Para
$$
        D_*=\tau_{-1} B-c S,\qquad W(w)=\int_0^w P_u D_*\,du
$$
se tienen uniformemente en $0\le w\le N$
$$
 \begin{aligned}
 \|B\|_2+\|\mathcal L W(w)\|_2+
           \|(\tau_1-I)W(w)\|_2&\le C\sqrt{N\log(2N)},\\
 \|W(w)\|_2&\le C N^{4/3}.
 \end{aligned}
\tag{PrimitivaIzquierda}
$$
Para $B$ basta sumar sobre los pares del mismo desfase la cota de covarianza $C/(1+|j|)$ de (DosPuntos) de [pasado simétrico](pasado_simetrico.md) §5. Por integración del semigrupo se tiene $\mathcal L W(w)=P_w D_*-D_*$. La diferencia de trasladar en uno cada lista de coeficientes de $D_*$ tiene suma de módulos acotada. Por tanto para la diferencia de traslación de $W$ basta el control en segunda norma de la integral en tiempo de $X_i$ o $K_i$ en un sitio fijo, sin condicionar en el perfil inicial. 
Se aplica la estimación temporal de (DosPuntos) al doble integral.

Para la segunda línea se usa el argumento de (PrimitivaDescuento) de [objetivo.md](objetivo.md) §45.4 con pesos $a_j=z^{-j}\mathbf1_{\{j\le0\}}$. Precisamos la adaptación. Al cambiar $\tau_{-1}B$ por $B$, el error integrado es de norma $\le N(\delta\|B\|_2+\|K_0\|_2)=O(N)$. Antes de condicionar en el perfil inicial se compensa la suma de los aumentos de altura con estos pesos hasta $w$, con error de segunda norma $\le C\sqrt{wN}$ por los relojes independientes. Por (ViajeActividad) de [borde de actividad](borde_actividad.md) §3, con $l(u)=\lfloor cu\rfloor$,
$$
       Z_j(u)=h_j(u)-h_{j-l(u)}(0)+r l(u)-v(r)u
$$
tiene norma $\le C(1+u)^{1/3}$. La suma de los aumentos centrados ponderados difiere de $\sum_j a_j\sum_{i=0}^{l(w)-1}X_{j-i}$ en $\sum_j a_j Z_j(w)$. La suma de los gradientes centrados ponderados a tiempo $u$ difiere de $\sum_j a_j X_{j-l(u)}$ en $\sum_j(a_{j+1}-a_j)Z_j(u)$. Esta última diferencia integrada con factor $c$ cuesta $\le C N^{4/3}$ pues la variación total de los pesos es dos. La integral de la suma transportada con el mismo factor da la suma doble salvo una fracción de norma $O(N)$. Como $\sum_j a_j=N$, al condicionar se obtiene (PrimitivaIzquierda). Todas las series e integrales tienen momentos de todos los órdenes a $N$ fijo por Minkowski.

Denotemos por $W$ cualquiera de esas primitivas. La proyección en una sola innovación satisface
$$
       \|DW\|_2^2\le 2\|W\|_2\|(\tau_1-I)W\|_2 .
\tag{UnaInnovacion}
$$
En efecto la lista $a_j'=D\tau_j W$ en el espacio de Hilbert tiene suma de cuadrados a lo sumo $\|W\|_2^2$ por ortogonalidad de las proyecciones $\Pi_{-j}-\Pi_{1-j}$ para $j\in\mathbb Z$. La lista de diferencias sucesivas tiene suma de cuadrados a lo sumo $\|(\tau_1-I)W\|_2^2$ por lo mismo. Telescopar los cuadrados de normas desde $-\infty$ y usar Cauchy–Schwarz da la cota.

Por (PrimitivaIzquierda), (UnaInnovacion) y (EnergiaDerecha),
$$
            \|DW\|_2+\sqrt{e(W)}+\sqrt{e(QW)}\le C N b_N.
\tag{CostoPrimitiva}
$$
En la última raíz se usa $\|\partial_0\Pi W\|_2\le\sqrt{e(W)}+\sqrt{e(QW)}$ en la fórmula para $e(QW)$ y se absorbe el término que contiene $\sqrt{e(QW)}$.

La comparación buscada es
$$
 E_*:=2\delta|\langle Y,D_*\rangle|
         \le C b_N\left\{m+\sqrt{e(Y)}+b_N\right\}.
\tag{ActividadDerecha}
$$
Usamos $D_*=P_w D_*-\mathcal L W(w)$ y promediamos en $0\le w\le N$. Para el primer término el costo en $E_*$ es a lo sumo $2N^{-2}\|Y\|_2\|W(N)\|_2\le C N^{-1/6} m$. Para el segundo aplicamos (ProyeccionDerecha) y polarizamos (EnergiaDerecha) entre $Y$ y $QW$. Obtenemos
$$
 \langle Y,\mathcal L W\rangle=
  -e(Y,QW)-\langle QW,\mathcal L S\rangle
       +\langle DW,\partial_0H\rangle+\langle F,\partial_0\Pi W\rangle,
$$
donde $e(Y,QW)$ es la forma bilineal asociada a $e$. Los dos términos del centro se suman exactamente en
$$
         -\delta\langle QW,\tau_{-1}B\rangle
                     -\langle DW,\partial_0Y\rangle .
$$
En particular no hay que pagar $\|DW\|_2$ por una constante fija proveniente del borde. Por (CostoPrimitiva),
$$
 2\delta|\langle Y,\mathcal L W\rangle|
 \le C\delta^2\|W\|_2\|B\|_2
        + C b_N\left\{\sqrt{e(Y)}+m\right\}.
$$
El primer costo es $O(b_N^2)$ por (PrimitivaIzquierda). Esto prueba (ActividadDerecha).

Por (EnergiaResidual) y $\langle Y,S\rangle=\|Y\|_2^2$ se tiene
$$
 e(Y)\le 2m\sqrt{e(Y)}+E_*,
 \qquad \sqrt{e(Y)}\le C(m+b_N)
$$
absorbiendo por (ActividadDerecha). Insertando el resultado en (RestoTraslado),
$$
 T\le \left(1-\frac{2c}{1+z}\right)m^2+C b_N(m+b_N)
       \le (1-c)m^2+C b_N(m+b_N).
$$
Finalmente usamos (RadioTraslado) y $\delta\sqrt d\le b_N$ para $d\le N$. Resulta (ObstruccionTraslado).


## 5. Qué significa un costo separado para la varianza espacial

Denotemos
$$
                V(l)=\left\|\sum_{j=1}^l X_j\right\|_2^2 .
$$
Con las hipótesis de §1, si $m=o(1)$ cuando $z\uparrow1$ para una elección cualquiera de $n=n(N)$, necesariamente
$$
                         V(l)=o(l).
\tag{SublinealTraslado}
$$
En particular basta que el costo esté separado por encima de $1-c$ en las innovaciones reales de §1 con $d=o(N)$. Para esta afirmación no es preciso usar a la vez un mismo $n$ para escalas diferentes.

### 5.1. Información de todo el semieje de historias

Sea $\mathcal T_0=\sigma(C_i:i\ge0)$ y denote $P$ la proyección en ese dato. Contiene el dato de $\Pi$ para todo $n$ por [A] (Cola), pues de dos historias consecutivas se reconstruye el gradiente mediante el reloj de salida, visible por sus saltos. En particular
$$
      \|(I-P) S\|_2\le \|Y\|_2=o(\sqrt N).
$$
Para $X_{-j}$ el proyector $P$ da la predicción basada sólo en $C_0$, pues las historias siguientes se generan a partir de ese dato y relojes independientes de las filas hasta cero. Se tiene, sin suponer $m=o(1)$,
$$
          \|P X_{-j}\|_2\le C(1+j)^{-1/2}\qquad(j\ge0).
\tag{SepararHistoria}
$$
Se puede demostrar por separación de características. Damos los detalles de la adaptación de (PasadoFila) de [pasado simétrico](pasado_simetrico.md) §3 pues aquí la observación y el extremo final del pasado están al mismo tiempo.

Trasladamos las filas para ensayar $X_0$ contra una función $Z$ de $C_j$, de segunda norma a lo sumo uno. Suponemos $j$ grande. Separamos por la frontera $i=cw+j/2$ a tiempo $w\le0$, dejando la igualdad a la izquierda. 
Para los tiempos diádicos $u=2^h j$ hasta el último $T\le j^{3/2}$, a partir de la historia común hasta $-u$, formamos $X^{(u)}$ reemplazando en $(-u,0]$ los relojes a la derecha por una copia independiente. Para $Z^{(u)}$ reemplazamos en cambio los de la izquierda por otra copia independiente. Se usan las mismas tres familias de relojes para todos los cortes. Las marginales son las originales y las innovaciones de relojes de las dos pruebas después de $-u$ son independientes. Por (CorteTemporal) de la referencia la media del producto en $T$ tiene módulo $\le C T^{-1/3}$.

En $u=j$ el cambio con respecto al producto original cuesta $O_M(j^{-M})$ en esperanza para cada $M$ fijo. En efecto por [G] (TubM) con tolerancia $j/8$ en las dos versiones y hacia los destinos $-1,0$ y $j$ a tiempo cero, se preservan los valores salvo una probabilidad menor que cualquier potencia negativa, pues la anchura es $j^{2/3}$. En el destino $j$ se preserva también toda la historia. Para cada instante anterior de la losa se toma un óptimo que usa sólo las marcas de la derecha, intercambiando su prefijo hasta el último encuentro con el óptimo hacia $(j,0)$ si hace falta. El sitio del destino anterior está débilmente a la derecha del camino largo al tiempo de aquel destino, por monotonía de los caminos. Este argumento de (PasoFila) sirve en las dos versiones, con una misma ancla a $-u$, en tiempos racionales y extremos, de donde se conservan todos los incrementos. El error en el producto se paga con cuarta norma para la observación centrada y segunda para la prueba.

En el paso de $u$ a $u/2$ se paga
$$
  \left|\mathbb E[X^{(u)} Z^{(u)}-X^{(u/2)} Z^{(u/2)}]\right|
     \le C_M\left\{u^{-1/3}(u^{2/3}/j)^M+j^{-M}\right\} .
$$
Al cambiar $Z$ contra $X^{(u/2)}$, la probabilidad de cambio es $\le C_l (u^{2/3}/j)^l$ por el mismo argumento del óptimo de la derecha, para todo $l$ fijo. Dadas las historias hasta $-u/2$ y los relojes posteriores usados por las dos versiones de $Z$, la predicción de $X^{(u/2)}$ tiene cuarta norma $\le C u^{-1/3}$ por independencia de los relojes que faltan y (CorteTemporal). Se usa Hölder con ese predictor, las pruebas y la indicadora.

Al cambiar $X$ contra $Z^{(u)}$ se busca el primer desacuerdo de los gradientes entre las dos versiones en las ventanas a tiempo $-u_a=-2^{-a}u$, hasta $u_a=j$, con centros $-cu_a$ y radios
$$
             j/4-\sum_{b=1}^a \epsilon j2^{-b/4}\ge j/8.
$$
La probabilidad de primer desacuerdo en $a\ge1$ es $\le C_l(u^{2/3}/j)^l2^{-a(2/3-1/4)l}$. Se usa (TubM) en el primer paso con tolerancia $\epsilon j2^{-1/4}/2$ para que los óptimos hacia los extremos sólo lean marcas comunes de la izquierda. En los pasos siguientes basta (OriM) con tolerancia $\epsilon j2^{-a/4}/2$ para que los orígenes estén dentro de la ventana precedente, donde las alturas diferían en una constante. El confinamiento para destinos interiores sale por cruce, igual que en (DesacuerdoFila) de la referencia. El primer desacuerdo en $a$ está decidido en $-u_a$. Los relojes restantes de ambas versiones de $X$ son comunes e independientes conjuntamente de lo anterior y de los relojes restantes de $Z^{(u)}$. Por tanto se paga $C u_a^{-1/3}$ por la cuarta norma de cada predictor, multiplicado por una cuarta potencia de la probabilidad. Se suma en $a$ eligiendo $l$ grande según $M$. En caso de acuerdo hasta $u_a=j$, el desacuerdo final requiere un origen a distancia al menos $j/8$ del centro salvo redondeos, y cuesta $O_M(j^{-M})$. 
Esto da el paso indicado. Se suman los pasos tomando $M$ grande, con costo $O(T^{-1/3})=O(j^{-1/2})$, y se obtiene (SepararHistoria) por dualidad.

### 5.2. Aproximar sumas sin descuento

Para $\varphi$ de clase $C^1$ y soporte compacto en $(0,\infty)$ se tiene, bajo $m=o(1)$,
$$
       \left\|(I-P)\sum_{j\ge0}\varphi(j/l) X_{-j}\right\|_2=o(\sqrt l).
$$
En efecto para cada entero $a\ge1$ fijo esto vale con $e^{-ax}$ por tomar $z=e^{-a/l}$. Basta aproximar $\varphi(x)$ por polinomios en $e^{-x}$ sin término constante. La función $y\mapsto\varphi(-\log y)$ extendida por cero en $y=0$ tiene derivada continua en $[0,1]$. Aproximamos esa derivada con error uniforme $\epsilon$ por un polinomio e integramos desde cero. El error $g(x)$ al volver a la variable inicial satisface $g(\infty)=0$, $|g'(x)|\le\epsilon e^{-x}$. Por (EspP) y Abel
$$
       \left\|\sum_{j\ge0}g(j/l)X_{-j}\right\|_2
                \le C\int_0^\infty \sqrt{1+lx}\,|g'(x)|\,dx
                \le C'\epsilon\sqrt l.
$$
Se hace tender primero $l$ a infinito y luego $\epsilon$ a cero. El mismo resultado para la indicadora de $[A,A+1)$, $A$ entero positivo fijo, sale por aproximación por funciones suaves con transición monótona en dos franjas de ancho $\epsilon$. Para la diferencia en cada franja basta Abel desde su primer índice con variación acotada y (EspP), a costo $\le C\sqrt{1+\epsilon l}$.

La parte proyectada en $P$ de la suma para esa indicadora tiene segunda norma $\le C\sqrt{l/A}$ por (SepararHistoria). Por estacionariedad, $\limsup_{l\to\infty}V(l)/l\le C/A$ para cada $A$, lo que demuestra (SublinealTraslado). La conclusión es uniforme en el compacto si el supuesto sobre $m$ lo es.

## 6. Una pérdida de potencia obligada al separar el costo para todas las pruebas

La estimación anterior admite una versión cuantitativa. Supongamos que para cada $N$ suficientemente grande existen $d\le N^{3/4}$ y $n\ge d+10$ como en §1 tales que
$$
       \mathsf D_{d,1}(F)\ge (1-c+\epsilon)\|F\|_2^2
\tag{SeparacionFuerte}
$$
con $\epsilon>0$ fijo, para las innovaciones $F=DS_z$ con $|z|=1-1/N$ **complejo**. Basta la misma desigualdad en sus partes real e imaginaria por separado. No se necesita que la desigualdad valga a otras fases en el funcional $\mathsf D$. Bajo esta condición y las hipótesis de §1,
$$
          \boxed{\displaystyle V(l)\le
                   C_\epsilon\,l^{34/35}(\log(2l))^{1/2}.}
\tag{PotenciaTraslado}
$$

### 6.1. Descuentos complejos

Sea $z=(1-1/N)e^{i\theta}$ y $A=1+N|\theta|$. Usamos las series $S_z,B_z$ de §1 y las mismas proyecciones. Entonces
$$
            \|(I-P)S_z\|_2\le C_\epsilon \sqrt N\, A^2 b_N.
\tag{ComplejoTraslado}
$$
Para $A\ge N^{1/8}$ basta la cota $\|S_z\|_2\le C\sqrt{N\log(2N)}$ de (DosPuntos). Supongamos ahora $A\le N^{1/8}$.

Detallamos cómo cambian los costos de §§2–4. Tomamos el producto escalar conjugado en la primera variable. En (PruebaEspacial) la normalización es $m^2=(1-|z|^2)\|Y\|_2^2$. En (EnergiaResidual) y (RestoTraslado) se toman partes reales de los productos, con el factor $1-z$ dentro de la parte real en el término con $\tau_{-1}B_z$. En (RadioTraslado) el factor $\delta$ se cambia por $|1-z|\le A/N$. Se mantienen $\|\mathcal L W\|_2+\|B_z\|_2\le C\sqrt{N\log(2N)}$. Los costos para $\|(\tau_1-I)W\|_2$ y $\|W\|_2$ se multiplican a lo sumo por $C A$, por la variación total de las listas de pesos. En particular (CostoPrimitiva) vale con $C A N b_N$ en el lado derecho.

La polarización compleja para $Y,QW$ usa la forma sesquilineal con términos
$\langle Y,\mathcal L W\rangle+\langle\mathcal L S_z,QW\rangle$ y correcciones de borde $\langle F,\partial_0\Pi W\rangle+\langle\partial_0 H,DW\rangle$. Así se conserva la cancelación en $\langle\partial_0Y,DW\rangle$. Procediendo como en (ActividadDerecha) se obtiene
$$
 \begin{aligned}
 E_*&=2|1-z|\,|\langle Y,D_*\rangle|\\
 &\le C\left\{ A^2 N^{-1/6}m+
            A^3 b_N^2+A^2 b_N\left(m+\sqrt{e(Y)}\right)\right\}.
 \end{aligned}
$$
En el término principal se usa
$$
        2c\operatorname{Re}((1-z)\langle Y,S_z\rangle)
              =\frac{2c(1-\operatorname{Re}z)}{1-|z|^2}m^2
              \ge c m^2.
$$
Por absorción $\sqrt{e(Y)}\le C(m+A^2 b_N)$ y $T\le(1-c)m^2+C A^2 b_N(m+A^2 b_N)$. El error de radio en la raíz cuesta
$$
       C(A/N)\left(\sqrt d+d(m+A^2 b_N)\right)
                  \le C A^2 b_N+C N^{-1/8}m .
$$
Al comparar con (SeparacionFuerte) se obtiene $m\le C_\epsilon A^2 b_N$. La normalización y la inclusión de datos en $P$ prueban (ComplejoTraslado).

### 6.2. Ventanas suaves y sumas ordinarias

Sea $\varphi$ fija, suave de soporte compacto en la recta. Para toda longitud real $l\ge2$ y todo centro real $y$, afirmamos
$$
      \left\|\sum_{j\in\mathbb Z}
                \varphi((j-y)/l)\,X_{-j}\right\|_2
         \le C_{\epsilon,\varphi}\,
                    l^{17/35}(\log(2l))^{1/4}.
\tag{VentanaTraslado}
$$
Tomamos $N=l^{36/35}$ y usamos la traslación entera para que $y\in[N,N+1)$, de modo que para $l$ suficientemente grande sólo aparecen índices $j\ge0$. La proyección en $P$ cuesta $\le C_\varphi l/\sqrt N$ por (SepararHistoria).

Para $a=1-1/N$ sea $\psi(x)=a^{-y-lx}\varphi(x)$. Esta familia tiene soporte fijo y derivadas de cada orden uniformemente acotadas, pues $y=O(N)$ y $l\le N$. Usando la transformada de Fourier con núcleo $e^{-iux}$ e inversión se tiene
$$
      \sum_j\varphi((j-y)/l)X_{-j}
         =\frac{1}{2\pi}\int_\mathbb R
             \widehat\psi(u)e^{-iuy/l} S_{a\exp(iu/l)}\,du .
$$
El intercambio es lícito por la suma absoluta con pesos $a^j$ y la integrabilidad uniforme de $(1+|u|)^2|\widehat\psi(u)|$. Por (ComplejoTraslado) el costo de la parte $I-P$ es
$$
       C_{\epsilon,\varphi}\sqrt N\,b_N(N/l)^2
             \le C'_{\epsilon,\varphi}l^{17/35}(\log(2l))^{1/4},
$$
igualando la potencia de $l/\sqrt N$. Esto prueba (VentanaTraslado).

Para la suma ordinaria de largo entero $l$ se escribe la indicadora $0\le j<l$ como diferencia de escalones $\mathbf1_{\{j\ge0\}}-\mathbf1_{\{j\ge l\}}$. Sea $g$ suave, igual a cero en $(-\infty,-1]$ y uno en $[1,\infty)$. Se empieza con $g(j/l)-g((j-l)/l)$, de la forma de (VentanaTraslado). Al reducir a la mitad la longitud usada en los denominadores de ambos escalones se agrega la diferencia de dos ventanas con la función $g(2x)-g(x)$. Se itera hasta que la longitud sea menor que dos y en los extremos sólo quedan por pagar un número acotado de términos de segunda norma acotada. Al sumar la serie geométrica y elevar al cuadrado se obtiene (PotenciaTraslado).

**Alcance.** De ser válida una separación estricta para todas las admisibles de (NecesarioTraslado), uniforme en cada compacto como en aquella nota, se obtendría primero la potencia cúbica y después (PotenciaTraslado) con $n=\infty$. El mismo costo adicional de varianza sublineal aparece si se refuerza el centrado conservando historias distantes como en §1 y se verifica (SeparacionFuerte). No se estableció una contradicción con [F] (Rug), cuyo minorante bajo la hipótesis cúbica es de orden $l^{1/2}$.

