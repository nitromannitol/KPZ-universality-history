# Coronas a escala variable y comparación desde tiempos remotos

**Sin (CU).** Usamos las unidades de [escalas](escalas.md) y la coordenada física $x=i-z-c(t-u_0)$ respecto de un centro determinista $(z,u_0)$. La altura centrada es $h(t,x)=h_i(t)+r i-v(r)t$, con el mismo anclaje al comparar tiempos. Para una trayectoria $Z$ es su premio centrado. La ley es la ordinaria estacionaria con relojes bilaterales.

## 1. Oscilación espacial con certificados de pasado acotado

He aquí una variante de [celdas §3](../celdas.md) que evita exigir que el cociente de las escalas de dos pendientes cercanas sea acotado a todo tiempo. A un corte fijo y en un intervalo determinista $I$ de longitud $L$ suficientemente grande, la excepción a
$$
                \operatorname{osc}_I h\le b\sqrt L
$$
para $b\ge b_0$ se cubre casi seguramente por sucesos $E_k$, $k\ge0$, que usan sólo los últimos
$$
                  2^{k+1} b^2 t_r(\sqrt L)
$$
de relojes y variables auxiliares propias del ensayo, independientes de todos los relojes y de la historia de equilibrio. Además
$$
                 \mathbb P(E_k)\le C_q(b2^k)^{-q}
                    \qquad(q>0).
 \tag{PasadoCorto}
$$
Para ensayos distintos se eligen las familias auxiliares independientes. Todas las conclusiones sobre los perfiles originales se devuelven a la ley original por proyección de probabilidades.

**Prueba.** A edad $s_k=2^k b^2 t_r(\sqrt L)$ inicializamos dos equilibrios independientes con pendientes $r\pm h_k$,
$$
           h_k=L^{-1/2}(2^k b)^{-\theta/2}.
$$
Todos usan los relojes verdaderos hasta el corte. Escribamos $B'=B_{s_k}(r)$, $R'=(B')^2$, $a=h_k B'$, $A=w_{h_k}(r)/w_{1/B'}(r)$. Por (Reloj) y (RadiosRelativos)
$$
             a\ge d(b2^k)^{\theta/2},\qquad A\ge d a^\alpha .
$$
Las velocidades del signo fijo a los niveles $k,k+1$ difieren en módulo en al menos $d w_{h_k}(r)$ por comparación de masas en subintervalos de proporción fija, pues $h_{k+1}/h_k=2^{-\theta/2}<1$. Lo mismo si se compara el nivel $k$ con la pendiente central. Las tres escalas de radio a tiempo $s_k$ para estas pendientes son $\le C a^{-\alpha} A R'$ por (RadioInclinado) de [puentes §1](puentes.md) y la comparación entre $h_k$ y $h_{k+1}$. Aquí la demostración de (RadioInclinado) se aplica sin la restricción $a\le (B')^\delta$ porque sólo requiere $h_k$ suficientemente pequeño en una ampliación compacta.

Para comparar dos de estas evoluciones hasta el corte, se miran sus dos perfiles de entrada en el mismo corte a edad $s_k$. Ambas tienen allí la ley marginal estacionaria correspondiente, independiente de los relojes posteriores. Usando los dos destinos extremos de $I$, (EscalaPropia) y el orden de los orígenes por destino, salvo probabilidad $\le C_q(b2^k)^{-q}$ todos los orígenes de la pendiente mayor están a la izquierda de todos los de la menor. En efecto la distancia prevista es al menos $d A R'$, domina $L$ y en las unidades propias supera $d a^\alpha$. Puede usarse el desempate mínimo común. Por cruce, todo incremento entre dos sitios ordenados de $I$ para la pendiente mayor es menor o igual al de la menor, con el mismo centrado $r$. Esto compara alturas finales sin comparar alturas de entrada. Al cruzar la trayectoria izquierda dirigida al destino derecho con la derecha dirigida al destino izquierdo se conservan los dos valores iniciales y se intercambian los destinos.

En $E_k$ incluimos el fallo del orden de orígenes de los auxiliares $k,k+1$ para alguno de los dos signos. Se usa la entrada al nivel $k$ del auxiliar más antiguo calculada a partir de su propia inicialización. Para $k=0$ incluimos también la oscilación mayor que $b\sqrt L$ de alguno de los dos auxiliares al corte. La última excepción cumple la misma cota por (DifusivoLibre), con costo de cambiar de centrado $h_0 L\le\sqrt L$ donde aquí $h_0$ es el primer desplazamiento de pendiente. Para la comparación de los auxiliares de nivel $k$ con el **verdadero** equilibrio no incorporamos ningún fallo a $E_k$. Por sumabilidad, casi seguramente para todo $k$ suficientemente grande la comparación los ordena. Si no ocurrió ningún $E_k$, el anidamiento de los intervalos de incrementos entre los dos signos da entonces la cota buscada a nivel cero. Esto prueba (PasadoCorto).


## 2. Un presupuesto de fallos en la escala del centro

Como en [coronas §2](../coronas.md), sean $0<a_1<a_2$, $A_0,M,\epsilon>0$ fijos y $N=\log_2 n$. Para cada uno de hasta $n^{A_0}$ centros deterministas y $a_1N\le j\le a_2 N$ entero, usamos $S=2^j$, $B=B_S$, $R=R_S$. Con probabilidad $1-O(n^{-M})$, en cada centro salvo a lo sumo $\epsilon N$ índices valen las siguientes afirmaciones con constante fija $C$ en toda la caja $|t-u_0|\le4S$.

* Para todo camino en un subintervalo de duración $s$, extremo inicial $x$ y oscilación transversal $D$ dividida por $R$, con $\delta=(1+s)/S$,
$$
         Z/B\le C\delta^{\theta/2}(1+|x|/R)^\xi
                         -k\delta^{-\theta}D,\qquad 0<\xi<\theta/8 .
 \tag{FondoCaja}
$$
Vale con el extremo final en lugar del inicial. También vale con $-Z$ en lugar de $Z$ para **algún** camino desde cada extremo inicial prescrito, o hacia cada extremo final prescrito, con su respectiva punta en la cota.
* Para una constante aditiva $b_*$ común a la caja,
$$
                 |h(t,x)-b_*|\le C B(1+|x|/R)^{3/4}.
 \tag{EntornoLibre}
$$

**Prueba para los caminos.** A distancias temporales entre $2^k$ y $2^{k+1}$ del centro a ambos lados se usan (Tramos) y (TramosInf) de [premio superior](premio_superior.md) con $T=2^k$. Incluimos en $k=0$ la losa interior de longitud dos. Tomamos el máximo $W_k$ de las constantes, independiente entre índices y con todos los momentos uniformes. Exigimos
$$
                 W_k\le L_0\,2^{(j+2-k)\theta/16}
                          \qquad(0\le k\le j+1).
$$
Por la cuenta de (Interior) de [coronas §2](../coronas.md), la cantidad de fallos en $j$ es a lo sumo la suma de variables independientes
$$
       (3+(16/\theta)\log_2^+(W_k/L_0))\mathbf1_{\{W_k>L_0\}} .
$$
Sus momentos exponenciales a parámetro arbitrario fijo tienden uniformemente a uno al aumentar $L_0$. Chernoff da un costo $\le n^{-M-A_0-2}$ para más de $\epsilon N/3$ fallos por centro, eligiendo primero el parámetro y después $L_0$.

Para componer caminos o cortar el dado, escribamos $D_*$ para la suma de las oscilaciones de los trozos en unidades de $R$, de modo que $D_*\ge D$. Con $\sigma_k=2^k/S$ el término positivo lleva un factor, salvo constantes,
$$
       \sigma_k^{-\theta/16}
         (B_{2^k}/B)^{1-2\xi}
         \min(1,\delta/\sigma_k)^{3\theta/4}.
$$
La suma es $\le C\delta^{\theta/2}$ por (Reloj), ya que $\theta(1-2\xi-1/16)>3\theta/4$. La penalización lleva el factor $(B/B_{2^k})((1+s_k')/2^k)^{-\theta}\ge d\delta^{-\theta}$ con $s_k'$ la duración del trozo. En el término positivo se absorbe $D_*^\xi$ de $(1+|x|/R+D_*)^\xi$ en la mitad de la penalización, con un costo $\le C_{L_0}\delta^{\theta/2}$. Esto da (FondoCaja).

**Prueba para las alturas.** Tomamos $b_*$ en el corte inicial en la fila más próxima al eje. Para controlar (EntornoLibre) en ese corte se usan intervalos de longitud comparable a $2^m R$, $m\ge0$, con $b=d L_0 2^{m/4}$ en (PasadoCorto), eligiendo $d$ fijo según el recubrimiento. Así cada fallo se cubre por sucesos de probabilidad
$$
             \le C_q(2^k L_0 2^{m/4})^{-q}
$$
con relojes en las últimas $C 2^k L_0^2 2^{m(1/2+1/(2\theta))} S$ unidades antes de $u_0-4S$, por (Reloj). Se asigna el intervalo entero $[j,j+l]$ con
$$
     l=\left\lceil C'+k+2\log_2 L_0+(1/2+1/(2\theta))m\right\rceil .
$$
Si son disjuntos, los relojes lo son aumentando $C'$, y los auxiliares también son independientes. Agrupadas por $j,l$ las probabilidades son $\le C_q'2^{-q(l+1)}$ para todo $q$ aumentando el orden inicial, con $l\ge\log_2 L_0$.

A más de $\epsilon N/3$ índices fallidos corresponde una subfamilia disjunta de longitud total al menos $\epsilon N/9$, eligiendo primero los intervalos más largos. Para cada subfamilia se multiplican las probabilidades. Al unir, se paga $n^{-a\epsilon/9}$ y se multiplica cada costo por $2^{a(l+1)}$. La suma restante es a lo sumo
$$
 \left(1+\sum_{l\ge\log_2 L_0}C_q'2^{-(q-a)(l+1)}\right)^{1+a_2N}.
$$
Se toman $a$ grande, $q>a+1$, después $L_0$ grande. Ésta es la misma selección por longitud que en [coronas §2](../coronas.md), también útil para tubos en la línea del eje. Sólo se usa aquí disjunción temporal de los ensayos con longitud certificada. La propagación desde el corte inicial por maximización y (FondoCaja) da (EntornoLibre), ya que la penalización lineal absorbe el crecimiento de potencia $3/4$ y el enlace desde la punta final tiene pérdida y desplazamiento $\le C(1+|x|/R)^\xi$ en las respectivas unidades. La unión sobre centros da el resultado.


## 3. Ensayos laterales y trayectorias con déficit acotado

Se conserva [coronas §3](../coronas.md) para grupos de pruebas condicionales dentro de intervalos de distancias $[d S,D S]$ a un lado del tiempo central. Basta dividir los índices en clases módulo un entero $k_0$ tal que $2^{k_0}>D/d$, usando la torre y el costo $p^m$ para $m$ fallos dados de una clase. Cada grupo usa una sola orientación, con $d,D$ fijos mientras se reduce $p$. Las pruebas de módulo y acceso son ahora [regularidad](regularidad.md), las de separación y continuidad al perturbar el destino son [estabilidad](estabilidad.md). El truncamiento de la entrada de equilibrio se reancla en el corte mismo. En la orientación inversa los precios de futuro se truncan allí, sin usar el pasado en el ensayo.

Un camino en la caja de déficit $\le A B$ respecto de las alturas de equilibrio, con una punta en un compacto transversal en unidades de $R$, permanece en otro tal compacto y cumple en coordenadas físicas
$$
             |x(t')-x(s')|\le C_A R((1+|t'-s'|)/S)^\theta.
 \tag{CaminoLibre}
$$
En efecto (FondoCaja) y (EntornoLibre) dan $D\le C_A+C'(1+D)^{3/4}$, y luego $Z\ge-C'_A B$ en cada subtramo por aditividad y no negatividad del déficit. Se reaplica (FondoCaja) allí. El módulo espacial de la altura en una ventana compacta y en una losa a un solo lado del centro se obtiene desde un corte anterior también de ese lado por la misma localización y el módulo de los premios.

Las conclusiones subsisten con $S=\lambda 2^j$ para $\lambda$ en un compacto de $(0,\infty)$ fijo para cada familia. Basta desplazar $j$ en una cantidad acotada y usar (Reloj) para las cajas, y el mismo argumento de clases para las pruebas adicionales.

