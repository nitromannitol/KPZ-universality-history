# Datos de dos cortes y relojes exteriores sin autosimilitud exacta

**Sin (CU).** Para $N=\log_2 n$ tomamos
$$
     N/4\le j\le N/2,\qquad S=2^j/c,\qquad
     B=B_S(r),\quad R=B^2,\quad
         d_j=2^{\lfloor\log_2 R\rfloor},\quad w=d_j/R .
$$
Los tiempos se particionan en intervalos de longitud $S$ y la coordenada transversal $i-ct$ en intervalos de longitud $d_j$, cerrados a izquierda, con extremos múltiplos enteros. Las celdas $C$ tienen centro $(t_C,x_C)$ en estas coordenadas y usaremos
$$
               s=(t-t_C)/S,\qquad x=(i-ct-x_C)/R .
$$
El sitio físico $ct_C+x_C$ es entero para $n$ grande, así como el de coordenada cero en los cortes $s=\pm2$. Dos celdas a la misma escala y pendiente se identifican por una traslación de tiempo y de un número entero de filas, que conserva las subdivisiones en toda escala inferior. Se tiene $1/2<w\le1$. Dejamos que el ancho se repita entre escalas sucesivas.

## 1. Anidamiento de los recintos

Para $U_C=\{|s|\le2,\ |x|\le W\}$ con $W$ fijo suficientemente grande los dominios de relojes de los descendientes están contenidos en el de $C$. En efecto
$$
                        R_{2t}(r)/R_t(r)\ge1+d_0
 \tag{MargenRadio}
$$
para $t$ grande con $d_0>0$ uniforme. Para $h$ pequeño y $0<\epsilon<1$ los dos intervalos exteriores que se agregan a $w_h$ al pasar a $(1+\epsilon)h$ tienen masa a lo sumo $C\epsilon^\alpha w_h$ por (RadiosRelativos) en sus propios centros y comparación a radio $h$ con el centro $r$. Si $B_{2t}/B_t=1+\epsilon$ fuese arbitrariamente próximo a uno, $2\le(1+\epsilon)^2(1+C\epsilon^\alpha)$ sería imposible. Esto demuestra (MargenRadio). El corrimiento del centro transversal es a lo sumo $R/2$, lo que se absorbe al fijar $W$. Para la coordenada temporal la inclusión es directa. Con $q=2^{-k}$ la cantidad de descendientes a $k$ pasos está acotada por
$$
                 2^k\,d_j/d_{j-k}\le C q^{-(1+2\Theta)} .
 \tag{CantidadHijas}
$$
Usamos (Reloj) y el redondeo por potencias de dos.

## 2. Frecuencia de las condiciones

Usamos los datos y los requisitos de [datos exteriores §§1–4](../datos_exteriores.md). La información $\mathcal O_C$ son los relojes fuera de $U_C$. Los datos $f,P,Q$ son la altura centrada de entrada a $s=-2$ y los dos premios futuros centrados desde $s=2$ hacia $0,n$, divididos por $B$ y anclados en la coordenada cero en sus respectivos cortes. Las condiciones de aquella nota, con (FondoCaja) y su enlace de [coronas](coronas.md) en vez de las potencias originales, valen con la frecuencia requerida para esta partición. Es decir, salvo una probabilidad $O(n^{-\kappa})$ en la ley ordinaria se cumplen para la celda de la separación con a lo sumo $\eta N$ excepciones, donde $\eta>0$ puede ser prefijado tan chico como se quiera. Para las celdas del punto marcado de $\nu_n$ el costo es $\le C_p(\log n)^{-p}$ para todo $p>0$. Las constantes son locales uniformes.

**Los dos puertos.** En la ley ordinaria se pueden probar conjuntamente todas las celdas candidatas de la fila de separación y la época de separación desplazada entre cero y uno hacia el presente. Hay una cantidad acotada de posibilidades por índice para cada centro entero $(i,\lfloor u\rfloor)$ del volumen polinómico de (ZonaLibre). El corte superior de todas las candidatas queda al menos $2^j$ después de la separación y dista más de $2 S$ del presente. Para $X,Y$ de [cambio](cambio.md), (CambioLibre) y (Reloj) dan entonces una pérdida $\ge d_*B$ al continuar a cero desde la posición de $Y$ en el corte superior, con $d_*>0$ uniforme, salvo las excepciones permitidas. Al sumar la pérdida no negativa de ir a $n$ desde $X$ se obtiene
$$
              (P-Q)(X)-(P-Q)(Y)\ge d_* ,
$$
una vez comprobados los accesos.

Por (EntornoLibre) y (CaminoLibre) ambas posiciones en los cortes $2,3$ están en un compacto prefijado y las alturas en $-2,2,3$ satisfacen la cota de crecimiento con ancla común. Se usan cajas de índice $j+k_0$ con $k_0$ fijo por el mínimo de $c$. Entre $2$ y $3$ se puede pedir acceso y premios acotados en todo el compacto por (CuatroLibre), en un ensayo a distancia positiva en el futuro del centro entero. Conservando el futuro desde la posición de cada rama en $3$, todo sitio del compacto en $2$ tiene déficit acotado. Los premios $P,Q$ allí están acotados en módulo. Globalmente se obtiene
$$
               |f(x)|,\ P(x),\ Q(x)\le D(1+|x|)^{3/4}
$$
por comparación con los máximos, y éstos a su vez, con los precios normalizados, son $\le D$ aumentando $D$. En particular lo son los de los caminos que evitan $U_C$.

Todos los óptimos desde el compacto a los dos destinos están en un compacto mayor en $3$ por (CaminoLibre). Basta la lista común en ese corte para cada máximo. El módulo de los puentes por (CuatroLibre) da el de los precios en el compacto de salida. A precisión $d_*/8$ separa las posiciones de $X,Y$ en un radio fijo y después permite redondear a una malla fina. Se consiguen $D,d>0$ fijos y, para cada $\lambda>0$ suficientemente chico, un radio $\zeta>0$ y una malla finita en $[-D,D]$ con dos puntos $p<q'$ a distancia $\ge d$ en los que
$$
                (P-Q)(p)-(P-Q)(q')\ge d .
 \tag{PuertosLibres}
$$
Ambos precios son de módulo $\le D$ y oscilación $\le\lambda$ en los dos radios $\zeta$, con el convenio de sitio más próximo de aquella nota.

**Fondo condicional.** Para todo $p_0>0$ dado se puede pedir
$$
     \mathbb P\{\text{(FondoCaja) y enlace en }[-2,2]\mid\mathcal O_C\}
                       \ge 1-p_0
$$
con constante $L$ independiente de $W$. Las probabilidades se definen por integración de los relojes de Poisson de $U_C$ bajo la ley ordinaria. Para cada centro entero usamos (FondoCaja) por las coronas de [coronas §2](coronas.md) con $J=j+k_0$. Para la de índice $k\le J+1$ y $l=J+2-k$ se pide
$$
    \mathbb P\{W_k>L_0 2^{l\theta/16}\mid\mathcal O_C\}\le p_0 2^{-l}.
$$
El fallo tiene costo $\le C_m p_0^{-1} L_0^{-m}2^{-l(m\theta/16-1)}$ por Markov. Aunque cambie $\mathcal O_C$, cada probabilidad condicional sólo usa los relojes de la corona $k$ fuera de $U_C$. Por cada $k$ se toma el mayor $l$ de fallo sobre candidatos e índices, o cero. Estas variables son independientes en $k$, dominan en suma la cantidad de índices fallidos y tienen momentos exponenciales a parámetro arbitrario fijo que tienden uniformemente a uno por la suma en $l$, tomando $m$ suficientemente grande. Por Chernoff se obtiene la frecuencia pedida en la ley ordinaria, pues la traslación al centro de la celda cuesta un factor acotado en la constante del fondo.

**Pruebas de premios.** Consideramos tres opciones de fechas de una cantidad fija de losas breves con separación positiva fija entre opciones, como en [datos exteriores §4](../datos_exteriores.md). Para cada consulta de (Premios) de [relleno §4](relleno.md), el evento local $E$ queda en $U_C$ y se pide
$$
                    \mathbb P(G^c\mid E,\mathcal O_C)\le\sqrt\pi .
$$
Para una prueba determinista el costo ordinario del fallo es $\le\sqrt\pi$ y sólo usa los relojes exteriores en esa losa. Al menos dos opciones quedan a distancia temporal de una fracción positiva de $S$ del centro entero. Por [coronas §3](coronas.md) aplicado a cada lado, la condición se obtiene para todas las pruebas de al menos dos opciones con la frecuencia requerida, escogiendo $\pi$ suficientemente pequeño una vez fijados el número de ensayos y la separación de las opciones. Los eventos se transportan desde una celda canónica para cada índice y pendiente.

En las tres partes transferimos únicamente la condición exterior, por (PalabraLibre) con los parámetros de (ZonaLibre). En efecto la palabra entera se inserta dentro de las cajas de los índices probados para el punto marcado, y la separación resultante está en la fila y el margen de tiempo ya admitidos en el argumento ordinario. El anclaje de los perfiles en cortes deterministas se lee por el pasado como en [ramas §3](ramas.md). No se exige que las alturas interiores usadas en la demostración ordinaria sean medibles en $\mathcal O_C$.

