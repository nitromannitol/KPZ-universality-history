# Duplicación uniforme de la variación de velocidad

**14 de diciembre de 2026. Objetivo B.** Se obtiene una comparación entre todos los radios de precio en las unidades de [282]. La oscilación inferior proviene de la ley browniana de [279], disponible aun cuando el radio sea menor que toda potencia de $M^{-1}$.

## 1. Resultado

Sea $p$ en un compacto del semieje negativo y $M$ grande. Con $C_M,V_M,w_h$ de [282], hay $h_0>0$ y constantes comunes tales que
$$
                     w_{2h}(p)\le C w_h(p),\qquad 0<h\le h_0.       \tag{1}
$$
En particular existen $0<\alpha<1<\beta$ con
$$
          d(H/h)^\alpha\le \frac{w_H(p)}{w_h(p)}
                         \le C(H/h)^\beta,\qquad 0<h\le H\le h_0. \tag{2}
$$
Se deduce $|C_M(p+h)-C_M(p)|\le C h^\alpha$ en esos pasos. Los óptimos, los máximos y los precios se calculan con la regla de [282, (1)]. Se usan siempre ampliaciones compactas dentro de $p<0$.

Seguimos las pruebas de `../avances/auditoria_kpz/prueba/20_inmovilidad.md`, 66f91f32d30bd314, y `21_duplicacion.md`, c5bc3bcceeb6fc60, cotejadas el 14 de diciembre con la [segunda lectura de la losa corta](../../avances/auditoria_kpz/lecturas/losa_corta.md), 75b18cfcaf7b01ff. Los cambios de insumos son [282] y la comparación espacial que se precisa abajo. Para (2) usamos la prueba de (Radios) de `22_escalas.md`, c4a38a55157ccb45, también en III.85 de la versión indicada en [254], [revisión de esa ruta](../../avances/auditoria_kpz/lecturas/duplicacion.md), 29c2f67f02fa273d. No se usa una estimación del perfil a precio físico fijo al tender $t$ a infinito.

## 2. Horizonte corto en la escala de velocidad

Basta trabajar con sucesiones $M\to\infty$, $h\downarrow0$ y $p$ en el compacto. Si no existieran umbrales y constante comunes para (1), se podría exigir simultáneamente $M\ge i$, $h\le 1/i$ y cociente $>i$ para cada entero $i$ grande. Sea
$$
    B=1/h,\quad R=B^2,\quad c'=C_M(p),\quad m=\lfloor c'T\rfloor ,
    \qquad T>0,\qquad T w_h(p)/R\longrightarrow0 .                 \tag{3}
$$
En esta prueba $T$ es una duración en unidades reducidas. Para cada entero $N$ fijo [282, (4)] es aplicable hasta $NT$ desde cierto índice, con las mismas constantes para todos los $N$. Por [279] y $M_p/M=1/\sqrt{C_M(p)}$ acotado en ambos sentidos se tiene, para $S_p(x)=S_p(x,0)$ de [282] y $x$ entero de cualquier signo,
$$
 \mathbb E S_p(x)^+\ge d\sqrt{|x|}-C,\qquad
 \liminf \Pr\{S_p(x)>L B\}>0
        \quad\text{si } |x|/R\to a\in(0,\infty),\ L\text{ fijo}.  \tag{4}
$$
Para ver la uniformidad basta tomar $|x|,M\to\infty$ y extraer límites positivos del factor $M_p/M$. En cada caso se obtiene un normal de varianza positiva tras dividir por $\sqrt{|x|}$. La primera media pasa por [279, (2)], y para $|x|$ acotado se elige $C$ suficientemente grande. Estos límites no requieren una convergencia en común de dos entradas.

Para $\delta,\epsilon>0$ fijos, con probabilidad tendiente a uno existe una trayectoria de duración $T$ desde algún origen a una fila de distancia $\le\delta R$ de $m$, con $Z_p\ge-\epsilon B$. Supongamos en cambio una probabilidad de ausencia $\ge b>0$ en una subsucesión. En $N$ losas consecutivas, con probabilidad $\ge9/10$ hay una trayectoria de duración $NT$ que se mantiene en $|i(u)-c'u|\le D R$ y tiene $Z_p\ge-D B$, para $D$ grande independiente de $N$. En efecto se elige un óptimo de equilibrio hacia $\lfloor c'NT\rfloor$, se usa [282, (4)] y se retira la entrada por [282, (2)] en el radio ya fijado. Por [282, (3), (5)], con probabilidad $\ge9/10$ todos los prefijos desde cero y sufijos hasta $NT$ en esa franja tienen puntaje $\le D' B$, con $D'$ también independiente de $N$.

Cubrimos la sección final de cada losa por $k=k(D,\delta)$ traslaciones enteras de la celda. Cada ausencia es decreciente al añadir marcas, pues los cobros adicionales nunca perjudican a un camino. La asociación de los procesos de Poisson, primero limitando las filas y después abriendo el dominio, da probabilidad $\ge b^k$ para la ausencia en toda la sección. Los ensayos en losas distintas son independientes. Tomamos un entero $l$ con $l\epsilon>D+2D'$, luego $N$ fijo suficientemente grande para que la probabilidad de $l$ ausencias consecutivas sea mayor que $1/2$. En ese bloque el camino largo tendría puntaje menor que $-l\epsilon B$ y el resto a lo sumo $2D'B$, contradicción en un evento de probabilidad positiva. 

## 3. La conexión barata no se traslada

Por diagonalización tomamos $\delta=\epsilon=\delta_i\to0$, con $i$ el índice de la sucesión, en la conclusión anterior. En éxito elegimos un camino con una regla medible que se traslade al mover la celda junto con su referencia. Sirve ordenar los orígenes por distancia a cero y por índice y luego desempatar por palabras en el cono finito hacia la lista. Denotamos por $D_i$ su origen, tomando cero en el fallo. Afirmamos que $D_i/R\to0$ en probabilidad.

En $k$ losas, con $k$ arbitrario fijo, partimos desde el centro $x_k=km$. Buscamos hacia atrás en cada losa con centro final $x_l$ y tomamos el origen elegido como siguiente centro, con el desplazamiento por defecto $m$ en el fallo. Entonces
$$
             x_{l-1}=x_l-m+D_{i,l},\qquad x_0=\sum_{l=1}^k D_{i,l}
$$
con $D_{i,l}$ independientes de ley $D_i$, también independientes en conjunto de la entrada inicial. En efecto $x_l$ queda fijado por el futuro de la losa y la regla de búsqueda se traslada.

Sea $X^{(k)}$ el tránsito de equilibrio de $0$ a $km$ en duración $kT$, centrado a precio $p$ como en [282, (1)]. En el éxito de las $k$ búsquedas,
$$
             X^{(k)}\ge S_p(x_0)-k\delta_i B-\sum_{l=1}^k O_l,
$$
donde $O_l$ es la oscilación espacial de la altura corregida en radio $\delta_i R+1$ en torno a $x_l$ a tiempo $lT$. Usamos la desigualdad de evolución en cada losa y al final de ella pasamos de la llegada al centro usando el perfil real. Por independencia del centro respecto del perfil en el corte y [282, (2)] se tiene $\mathbb E O_l\le C(\sqrt{\delta_i}B+1)$. Además $\|X^{(k)}\|_2\le C(B+\sqrt k)$ por [282, (4)] con la corrección espacial en a lo sumo $k$ filas por redondeo. Tomamos partes positivas con el indicador del éxito y aplicamos (4) condicionalmente en las losas. Resulta
$$
             \limsup_i \mathbb E\big[\sqrt{|x_0|/R}
                       {\bf1}_{\{\text{éxito}\}}\big]\le C
$$
independiente de $k$. Para $k=1$ se obtiene ajuste de $D_i/R$, pues el fallo tiende a cero. En todo límite $D$ se tiene $\mathbb E\sqrt{|D_1+\cdots+D_k|}\le C$ para copias independientes, por truncación acotada y el paso al límite de las leyes producto a $k$ fijo. Por tanto sus sumas son ajustadas y sus funciones características $\phi(u)^k$ son equicontinuas en cero. Esto obliga a $|\phi|=1$ en un entorno de cero, luego $D$ es constante, por ejemplo usando dos frecuencias de razón irracional. El ajuste de las sumas obliga a $D=0$.

## 4. Barreras y cruces

Para cualquier $|z-p|\le h/4$ se tiene $\mathbb E|X_z(T)|=o(B)$. En efecto, la trayectoria de §3 tiene $\Delta i=c'T+o_{\mathbb P}(R)$ y $Z_p\ge-\delta_i B$ en el éxito. Por (3),
$$
 Z_z=Z_p+(z-p)(\Delta i-c'T)-T(V_M(z)-V_M(p)-(z-p)c')
                              \ge-o_{\mathbb P}(B).
$$
Sus extremos distan $o_{\mathbb P}(R)$ de cero y de $\lfloor C_M(z)T\rfloor$, respectivamente. Por [282, (2)] en radios deterministas $\eta R+2$, enviando después $\eta$ a cero, el costo de probar ese camino con el equilibrio de precio $z$ es $o_{\mathbb P}(B)$ en cada punta. La parte negativa de $X_z(T)/B$ tiende a cero en probabilidad y en primera norma por [282, (4)]. Se usa el centrado.

Hacia una celda fija de radio $o(R)$ a tiempo $T$, el máximo positivo de $Z_z$ sobre sufijos de cualquier duración es $o_{\mathbb P}(B)$. Se reinicia la lista de [282, §2] con valores $zi$ en la celda y se propaga sin recorte. Su valor medio inicial es $o(B)$ por (2) de esa nota y la primera norma de la martingala al tiempo final es $\le\mathbb E|X_z(T)|+o(B)$ por la misma comparación con una referencia. Basta Doob en la parte positiva, sin necesitar una cota previa de $U_z(T)$ de orden $o(B)$. Para prefijos desde una celda de ese radio a tiempo cero se usa la inversión con una fila adicional y costo $O(1)$.

En consecuencia existen $\eta_i\to0$ deterministas, $\eta_i R\ge2$, tales que con probabilidad tendiente a uno hay una trayectoria de duración $T$ en la banda $|\pi(u)-c'u|\le\eta_i R$ que cumple
$$
               |Z_p(\text{prefijo})|,\ |Z_p(\text{sufijo})|\le B
                         \quad\text{en todos los cortes}.            \tag{5}
$$
En efecto tomamos las celdas de ambas puntas de §3 con radios deterministas $o(R)$ que las contengan con alta probabilidad. La suma de los dos tramos es $\ge-\delta_i B$ y las cotas anteriores con $z=p$ dan simultáneamente módulos $o_{\mathbb P}(B)$. En el prefijo se aplican además ambas cotas con $z=p\pm h/4$, obteniendo
$$
             (h/4)|\pi(u)-\pi(0)-c'u|\le o_{\mathbb P}(B)+hT w_h(p)
$$
para todo corte. Se toma una envolvente determinista decreciente a cero de las desviaciones divididas por $R$ en probabilidad. La existencia en (5) sólo consulta relojes de esa banda.

Por otra parte, si las dos celdas deterministas de radio $o(R)$ se centran en enteros $a,b$ con $|b-a-c'T|/R\to d_0\in(0,\infty)$, entonces para cualquier $L>0$ fijo
$$
        \Pr\{\exists\pi\text{ de la primera a la segunda}:
                         Z_p(\pi)\ge-LB\}\ \longrightarrow 0.        \tag{6}
$$
Trasladamos para que $b=m$. Una conexión de ese costo da $X_p(T)\ge S_p(a)-LB-o_{\mathbb P}(B)$ por las oscilaciones en las dos celdas. La conexión es independiente del perfil inicial y por (4) la probabilidad de $S_p(a)>(L+1)B$ queda separada de cero. Una probabilidad de conexión no despreciable contradice el límite de $X_p(T)/B$.

## 5. Costo de atravesar muchas barreras

Usamos los centros $a_n=n\lceil R\rceil$ en la entrada y $a_n+m$ en la salida, $n\in\mathbb Z$, con radios $2\eta_i R$. Sea $Y_n$ la parte positiva del máximo de $Z_p/B$ hacia la celda final $n$ en la duración completa, con origen libre. Se tiene para $A\ge1$
$$
 \Pr(Y_n>A)\le C e^{-d\sqrt A}.
$$
También, para cada $L$ fijo, la probabilidad de un camino hacia esa celda con $Z_p\ge-LB$ que salga de $|\pi(u)-a_n-c'u|\le A R$ es $\le C_L e^{-d_L\sqrt A}$. Para desvío entre $sR$ y $2sR$ el sufijo desde un máximo desvío permite descontar al menos $(s-2)B/4-hT w_h$ usando $p\pm h/4$. Cada uno de los tres máximos de tramos de [282, §3] tiene cola exponencial en unidades $C\sqrt s\,B$ por [282, (3), (5)]. Se suma en anillos $s=2^k A$, pagando con una constante los $A$ acotados según $L$. Para $Y_n$ se añade la banda central $AR$. No se unió sobre las filas de la celda.

Para $\sigma=\pm1$ y $l\ge0$, sean $n=\sigma(2l+1)$, $n'=\sigma(2l+2)$. Sea $G_l^\sigma$ el indicador de que existen barreras (5) trasladadas en ambos centros y no hay conexión con $Z_p\ge-LB$ de la celda inicial $n'$ a la final $n$. Con $L$ fijo su media tiende a uno uniformemente en los pares por (5)–(6). Tomamos
$$
                     V_l^\sigma=Y_n+Y_{n'}+4-LG_l^\sigma .
$$
Con $L$ suficientemente grande fijo tenemos $\mathbb E V_l^\sigma\le-40$ desde cierto índice.

La suma centrada $D_k^\sigma$ de los $V_l^\sigma$ para $0\le l<k$ tiene norma $q$ a lo sumo $C_{L,q}\sqrt k$ para todo $q\ge2$ fijo. Para verlo, recortamos cada variable a los caminos en la unión de sus dos bandas de radio $AR$, $A\ge4$. Las barreras no cambian y el costo de modificar los máximos positivos o la conexión es $\le C_L e^{-d_L\sqrt A}$ por los desvíos anteriores. Por Hölder y las colas de $Y_n$, el error en norma $q$ es $\le C_{L,q}e^{-d_{L,q}\sqrt A}$. Las versiones recortadas son independientes dentro de cada clase módulo $\lceil4A+8\rceil$ por disjunción de regiones. En una clase con $k_0$ términos centrados de norma $2j$ a lo sumo $b_0$, $2j$ par $\ge q$, la norma de la suma es $\le C_j\sqrt{k_0}\,b_0$, pues sólo contribuyen productos con cada índice al menos dos veces. Aplicamos esto primero en $A=4$ y después a diferencias de recortes consecutivos en la sucesión diádica, con clases correspondientes al radio mayor y centrando en cada paso. Se paga un factor $\le C A$ por las clases y un error de norma exponencial en $\sqrt A$ por diferencia. Sumamos y pasamos al límite a $k$ fijo.

Para un camino hacia $m$ desde $x$ tomamos $\sigma$ con el signo de $x$ y
$$
        k=\max\left(0,\left\lfloor\frac{|x|/\lceil R\rceil-1}2
                                                    \right\rfloor\right).
$$
En $x=0$ se usa $k=0$. Simultáneamente para todos los caminos,
$$
                       Z_p/B\le Y_0+\sum_{l<k} V_l^\sigma .
$$
En efecto conservamos sólo los pares buenos y elegimos sus barreras. Están estrictamente ordenadas. El camino empieza por fuera de todas ellas y termina del otro lado. Encontramos las barreras de la más lejana a la más cercana, pasando por coincidencias de fila gracias a los saltos unitarios. En la coincidencia por salto se elige el corte después de la marca, asignada al primer tramo. Al completar cada tramo entre encuentros con el prefijo de la primera barrera y el sufijo de la segunda se pierden a lo sumo dos unidades de $B$. Dentro de un par se paga así $2-L$ y entre dos pares $2+Y_j$ con $j$ el índice de llegada. Al principio y al final se agrega un solo complemento y se paga $1+Y_j$ y $1+Y_0$, respectivamente. Las $Y_j$ se usan a lo sumo una vez y el costo fijo es cuatro por par conservado. Si no hay pares basta $Y_0$. Los sumandos omitidos son no negativos. Sólo se probaron cotas en celdas deterministas.

Sea $F=Y_0+\sum_{\sigma=\pm1}\sum_{k\ge1}(D_k^\sigma-10k)^+$, donde la suma en $\sigma$ recorre ambos signos. Su media es acotada por la norma anterior a orden $q>4$, que da $O_q(k^{1-q/2})$ por sumando. Así $Z_p/B\le F-30k\le F+36-6|x|/R$ pues $|x|/R\le4k+6$.

## 6. Duplicar

Ensayamos el equilibrio de precio $z=p\pm3h$. Por [282, (2)],
$$
              \mathbb E\sup_{x\in\mathbb Z}\{S_z(x)/B-|x|/R\}\le C .
$$
Basta el radio $R$ y las coronas de radio $2^lR$ donde el exceso positivo cuesta $C_q2^{l(1-q/2)}$ por el máximo a orden $q>2$. Por la media exacta de equilibrio hacia $m$ y el descuento anterior,
$$
       T(V_M(z)-V_M(p))-(z-p)m
       =\mathbb E\max_{x,\pi:x\to m}
             \{S_z(x)+Z_p(\pi)-(z-p)x\}\le C B .
$$
La perturbación cuesta $3|x|/R$ en unidades de $B$. Sumando ambos signos,
$$
                        hT w_{2h}(p)\le T\int_0^{3h} w_u(p)\,du
                                          \le 2 C B .
$$
Si el cociente de (1) divergiera elegiríamos $T=R/\sqrt{w_h(p)w_{2h}(p)}$. Ambas variaciones son positivas por [271]. Se cumpliría (3) mientras $hT w_{2h}(p)/B$ divergiría. Esto prueba (1).

Para la medida $dC_M$, dos intervalos adyacentes de igual longitud suficientemente chica tienen masas comparables por dos usos de (1) en un compacto ampliado, pues se puede cubrir cada uno desde el centro del otro cuadruplicando el radio. Aplicando esto a cada mitad del intervalo central y la mitad exterior contigua, $w_{2h}\ge (1+d)w_h$ para $d>0$ común. La iteración diádica y la monotonía dan (2), tomando $\alpha$ menor y $\beta$ mayor si hace falta. Se usa finalmente que $w_{h_0}$ está acotado y separado de cero por [271]. $\square$
