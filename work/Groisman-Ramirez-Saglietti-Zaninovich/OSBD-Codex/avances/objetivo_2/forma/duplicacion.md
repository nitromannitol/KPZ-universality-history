# La variación de la velocidad es una medida duplicante

**Teorema sin (CU).** Para cada intervalo compacto de pendientes interiores $K$ existen $C<\infty$ y $h_0>0$ tales que
$$
       \boxed{\quad
       w_{2h}(r)\le C w_h(r),\qquad
       w_h(r)=v'(r+h)-v'(r-h),\qquad r\in K,\quad 0<h<h_0 .
       \quad}
 \tag{Duplicacion}
$$
Equivale localmente a la comparabilidad de los incrementos de $v'$ en intervalos adyacentes de igual longitud. Se deducirá de [inmovilidad](inmovilidad.md) por un argumento de cruces a muchas distancias. No se usa la densidad de la medida $d v'$.

## 1. Exceso de precio al llegar a cada celda

Usamos las notaciones y la sucesión de (Corto), $B=1/h$, $R=B^2$, $m=\lfloor cT\rfloor$. Denotamos $a_n=n\lceil R\rceil$, $n\in\mathbb Z$. La celda $n$ de entrada tiene centro $a_n$ y la de salida centro $a_n+m$. El radio en ambas es $2\eta_i R$ con $\eta_i$ de (Barrera). Para la salida $n$ sea $Y_n$ la parte positiva del supremo de $Z_r/B$ sobre caminos de duración $T$ hacia esa celda sin restricción de origen. Entonces para $A\ge1$
$$
 \begin{aligned}
      \mathbb P(Y_n>A)&\le C e^{-d\sqrt A},\\
      \mathbb P\{\text{algún camino hacia la celda de salida }n
        \text{ sale de }|x-a_n-cu|\le A R,\ Z_r\ge-LB\}
                            &\le C_L e^{-d_L\sqrt A}.
 \end{aligned}
 \tag{LlegaCelda}
$$
En la segunda línea $L$ es fijo, $x$ es la fila a tiempo $u$ y los caminos son de duración $T$. Basta repetir (SalirFranja) y (ExcesoFranja) de [réplicas](replicas.md) sin altura de entrada. Detallamos la uniformidad en toda la celda. Para desvío máximo entre $sR$ y $2sR$, $s$ grande, cortamos en el máximo. En el sufijo el desvío del desplazamiento respecto de $c$ por la duración es al menos $(s-2)R$. Cambiamos allí a precio $r\pm h/4$, descontando al menos $(s-2)B/4-h T w_h$ en la cota de $Z_r$. La suma de máximos positivos en la franja de radio $2sR$ de prefijo a precio $r$ y sufijo a los dos precios desplazados tiene cola exponencial en unidades de $\sqrt s B$, por (LocalExacto) y (FranjaLibre). Esto permite la suma diádica desde $A$ para $A$ grande según $L$. En la primera línea se usa además la franja central de radio $A R$ y el precio $r$ sin cambio. No hay suma sobre destinos de la celda.

## 2. Variables para cada par de barreras

Fijemos $L>1$. Para $\sigma=1,-1$ consideremos los pares de índices $n=\sigma(2l+1)$, $n'=\sigma(2l+2)$ con $l\ge0$. Denotemos por $G_l^\sigma$ el indicador de que

* en ambas rectas trasladadas por $a_n,a_{n'}$ existen las barreras de (Barrera),
* de la celda de entrada $n'$ a la de salida $n$ no hay camino con $Z_r\ge-LB$.

Por (Barrera) y (CruceCostoso), $\mathbb E G_l^\sigma\to1$ uniformemente en $l$ y los dos signos a $L$ fijo. Se pone
$$
       V_l^\sigma=Y_n+Y_{n'}+4-LG_l^\sigma .
$$
Todas las normas fijas son uniformemente acotadas con constantes dependientes de $L$. Para todo $p\ge2$, $k\ge1$,
$$
        \left\|\sum_{l=0}^{k-1}(V_l^\sigma-\mathbb E V_l^\sigma)\right\|_p
                                   \le C_{L,p}\sqrt k .
 \tag{SumarCeldas}
$$
Para comprobarlo, se restringen las definiciones a la unión de las franjas de esos dos centros de radio $A R$, $A\ge4$, con la condición de permanecer dentro de la unión en todas las búsquedas. No se modifican las barreras. Por (LlegaCelda) la variable $V_l^\sigma(A)$ así obtenida coincide con la original salvo probabilidad $\le C_L e^{-d_L\sqrt A}$. La diferencia tiene norma $p$ a lo sumo $C_{L,p}e^{-d_{L,p}\sqrt A}$ por Hölder. Para $A$ fijo son variables independientes en cada clase módulo $\lceil 4A+8\rceil$ por la separación espacial a cada tiempo. Para variables centradas independientes con normas $p$ acotadas por $b$, la norma $p$ de la suma de $k$ términos cuesta $\le C_p\sqrt k\,b$, por simetrización y la desigualdad de Khintchine. Se aplica por clases y se suma sobre las clases por la triangular, primero a $A=4$ y luego a las diferencias centradas entre $2A$ y $A$ con $A$ diádico. La suma de los costos dividida por $\sqrt k$ es finita por la exponencial. Se pasa al límite en norma $p$, demostrando (SumarCeldas).

## 3. Un camino desde lejos

Para el destino $m$ y un origen entero $x\ne0$ con $\sigma=\operatorname{sign}(x)$ pongamos
$$
          k=\max\left(0,\left\lfloor
                     \frac{|x|/\lceil R\rceil-1}{2}\right\rfloor\right).
$$
Toda trayectoria desde $x$ a $m$ en duración $T$ satisface
$$
                  Z_r/B\le Y_0+\sum_{l=0}^{k-1} V_l^\sigma .
 \tag{PasarBarreras}
$$
También se usa $k=0$ para $x=0$. La prueba es simultánea en todos los orígenes.

En efecto para cada par con $G_l^\sigma=1$ elijamos sus dos barreras y conservemos solamente esas parejas. Las barreras están estrictamente ordenadas, pues sus radios son $o(R)$. Al inicio el camino está más alejado de cero que todas ellas del lado $\sigma$, y al final del lado opuesto de todas. Tomamos en orden desde la más lejana hasta la más cercana un punto de encuentro con cada una. Existen en ese orden por los saltos de una fila y la conservación del orden entre barreras. En una marca se usa la fila después del salto y, al pegar dos piezas allí, la marca del corte sólo se cobra en la primera. Las trayectorias cobran la marca de su fila posterior, tanto al llegar desde otra fila como al quedarse.

Para cada tramo entre encuentros consecutivos completamos por el prefijo de la primera barrera y el sufijo de la segunda. El nuevo camino dura $T$ y cada complemento tiene precio $\ge-B$. Dentro de un par, el tramo original tiene precio dividido por $B$ a lo sumo $2-L$. Entre parejas se acota por $2+Y_j$ siendo $j$ el índice de la barrera de llegada. Antes del primer encuentro sólo se necesita el sufijo y se paga $1+Y_j$. Después del último se paga $1+Y_0$. Así se pagan a lo sumo cuatro unidades por par conservado y cada $Y_j$ una sola vez a lo sumo. Sin par conservado basta $Y_0$. Agregar los términos no negativos de los pares restantes prueba (PasarBarreras). No se estima el costo de un tramo de duración escogida condicionando en sus tiempos.

## 4. La prueba a otra pendiente

Por (LlegaCelda) y $\mathbb E G_l^\sigma\to1$ podemos fijar $L$ suficientemente grande para que desde cierto índice $\mathbb E V_l^\sigma\le-40$ para ambos signos. Por (SumarCeldas), existe una variable no negativa $F$ de primera norma uniformemente acotada tal que, simultáneamente en $k$ y el signo,
$$
                 Y_0+\sum_{l<k}V_l^\sigma\le F-30 k .
$$
Basta sumar sobre signos y $k\ge1$ las partes positivas de la suma centrada menos $10k$ y agregar $Y_0$. A orden $p>4$ el costo por $k$ es $O(k^{1-p/2})$. Dado que $|x|/R\le 4k+6$ para $R\ge1$, aumentando $F$ por una constante se tiene para todas las trayectorias
$$
                           Z_r/B\le F-6|x|/R .
 \tag{CobrarLejos}
$$

Tomemos el equilibrio ordinario de pendiente $z=r\pm 3h$, independiente de las marcas de la losa al tiempo inicial. Sea $S_z(x)=h_x^z(0)-h_0^z(0)+zx$. Por (DifusivoLibre),
$$
             \mathbb E\sup_{x\in\mathbb Z}
                    ( S_z(x)/B-|x|/R )\le C .
$$
Se usa la norma uno en $|x|\le R$ y una norma $p>2$ en las coronas $2^j R\le|x|\le2^{j+1}R$. La esperanza de la parte positiva del exceso en una corona cuesta $C_p2^{j(1-p/2)}$. Al tomar el máximo sobre orígenes y caminos en (CobrarLejos), resulta
$$
 \begin{aligned}
 T(v(z)-v(r))-(z-r)m
   &=\mathbb E\max_{x,\pi:x\to m}
                 \{S_z(x)+Z_r(\pi)-(z-r)x\}\\
   &\le C B .
 \end{aligned}
$$
Aquí se usó la media exacta de la altura a $m$ con entrada $z$. Al sumar los dos signos se cancela incluso el redondeo y queda
$$
        hT w_{2h}(r)\le T\int_0^{3h}w_u(r)\,du\le 2C B
$$
para toda sucesión (Corto) a partir de cierto índice. Si (Duplicacion) fallara, por compacidad y crecimiento estricto de $v'$ tomaríamos $h\downarrow0$ con $w_{2h}/w_h\to\infty$ y $T=R/\sqrt{w_h w_{2h}}$. Se cumple (Corto) y la última desigualdad es imposible. Esto demuestra el teorema.

