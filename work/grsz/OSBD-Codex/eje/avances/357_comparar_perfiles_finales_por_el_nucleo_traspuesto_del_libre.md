# Comparar perfiles finales por el núcleo traspuesto del libre

**15 de diciembre de 2026. Objetivo B.** El problema local es acotar la probabilidad de que dos alturas adyacentes sean casi iguales mientras una de ellas compite con todos los otros sitios. Para el modelo libre podemos separar esas alturas bajando un tramo entero del perfil final y pagar una razón de probabilidades acotada. El argumento trabaja a volumen finito.

## 1. Los dos núcleos

Sean $K$ entero grande, $1\le m\le4K$, $S\ge K^{20}$ real, $R=\lfloor\sqrt S/K^6\rfloor$. En el espacio $\mathcal W_m$ de las $m$-uplas de enteros en orden no decreciente, a una marca de la fila $i$, definimos
$$
 (U_i x)_j=\begin{cases}
          x_j,&j<i,\\
          \max(x_j,x_i+1),&j\ge i.
       \end{cases}
$$
A cada fila corresponde un reloj independiente de Poisson de tasa uno. Se permiten coincidencias de alturas. Es el modelo libre, pues cada cobro en una fila puede llevarse en el instante a todas las siguientes, y a la nueva marca se llega con el máximo anterior entre los sitios a su izquierda incluido el propio. Escribimos $P_S(x,y)$ para la probabilidad de pasar de $x$ a $y$ en duración $S$.

Para cualesquiera $x,y,y'\in\mathcal W_m$ tales que $0\le y_i-y'_i\le R$ para todo $i$, se tiene
$$
      \boxed{\displaystyle P_S(x,y)\ge e^{-K^2}
          \quad\Longrightarrow\quad P_S(x,y')\ge\tfrac12 P_S(x,y).}  \tag{1}
$$
No hay restricciones sobre los saltos o el rango del dato inicial $x$. El umbral en (1) sólo sirve para limitar el error relativo de la comparación. Más abajo se controlará directamente la probabilidad total de los resultados bajo ese umbral.

En el proceso inverso una marca de $i$ actúa por
$$
 (V_i y)_j=\begin{cases}
         \min(y_j,y_i-1),&j\le i,\\
          y_j,&j>i.
        \end{cases}
$$
Denotamos su núcleo por $Q_S$. Entonces $P_S(x,y)=Q_S(y,x)$. En efecto, si en $x$ el salto de $i$ aumenta la meseta desde $i$ hasta $l$, en $y=U_i x$ el salto inverso de $l$ baja exactamente ese intervalo. La altura en $i-1$ si existe es estrictamente menor que $y_i$. La inversa desde una bajada vale por simetría. Queda una biyección para las trayectorias con un número fijo de marcas, leyendo la lista de operaciones a la inversa y cambiando los índices en cada paso. Las dos listas tienen la misma probabilidad $m^{-k}$ con $k$ marcas y la ley del número es la misma.

## 2. Acoplamiento desde el final

En el proceso inverso, partimos de $Y(0)=y$ y $\widetilde Y(0)=y'$. Usamos relojes comunes de tasa uno y dividimos $[0,S]$ en $m$ partes iguales, dedicadas sucesivamente a $i=m,m-1,\ldots,1$. En la parte de $i$ damos marcas extra a $Y$ en esa fila a tasa
$$
                         \lambda=2mR/S
$$
sólo mientras $Y_i>\widetilde Y_i$, según la condición inmediatamente antes de la marca. Se pueden usar propuestas de Poisson independientes a esa tasa durante toda la parte. La trayectoria de $\widetilde Y$ es la ordinaria.

Se preserva $0\le Y_j-\widetilde Y_j\le R$ para toda fila. En un salto común se usa la monotonía de $V_i$ y su conmutación con traslaciones. En un salto extra, para $j\le i$ tenemos $\widetilde Y_j\le\widetilde Y_i\le Y_i-1$, usando integralidad. Por tanto se conserva el orden y la cota superior se mantiene al disminuir sólo $Y$. Un sufijo ya emparejado permanece igual si sólo se agregan marcas a su izquierda, por la dirección de las bajadas.

Si al comienzo de la parte de $i$ coinciden las filas a la derecha, la diferencia en $i$ es no creciente durante esa parte. Una marca común en $i$ la conserva y una a la derecha toma el mínimo de los dos valores en $i$ con el mismo techo. Cada marca extra aceptada la reduce en uno. Basta por tanto que haya al menos $R$ propuestas en cada parte. Por la cola inferior de Poisson de media $2R$, salvo probabilidad $\le m e^{-dR}$ con $d>0$ absoluto, se alcanza $Y(S)=\widetilde Y(S)$.

## 3. Costo relativo

Describimos explícitamente el cambio de ley para evitar condicionar en la coincidencia de los dos procesos. Bajo la ley del acoplamiento $\mathbb P_1$, el reloj observado de $Y$ en la fila dedicada tiene tasa $1+\lambda$ cuando la condición está activa, y en ese caso se trata de una marca sólo de $Y$ con probabilidad $\lambda/(1+\lambda)$. En los demás casos las marcas se comparten. Tomemos una ley de referencia $\mathbb P_0$ con todos los relojes de $Y$ de tasa uno, etiquetando las marcas para $\widetilde Y$ con las mismas probabilidades dadas las trayectorias hasta justo antes de cada salto. En esta segunda ley $Y$ es ordinario. Denotemos por $N$ el número de marcas de $Y$ en la fila dedicada con condición activa y por $D$ la duración total activa. En las trayectorias etiquetadas
$$
          L=\frac{d\mathbb P_0}{d\mathbb P_1}
                          =e^{\lambda D}(1+\lambda)^{-N}.
$$
En efecto entre marcas y cortes de parte no cambian las tasas. Basta multiplicar las densidades de los tiempos y filas observados, ya que las probabilidades de etiqueta se cancelan. Hay un número finito de marcas casi seguramente por las tasas acotadas.

Para $p=K^3$ estimamos
$$
       \mathbb E_1 L^p\le
          \exp\left(S\left[p\lambda+(1+\lambda)^{1-p}
                                                    -(1+\lambda)\right]\right)
          \le\exp(C S p^2\lambda^2).
$$
Para la primera cota se divide $L^p$ por la densidad respecto de $\mathbb P_1$ de la ley en que la tasa activa de $Y$ es $(1+\lambda)^{1-p}$ y las etiquetas se sortean igual. El cociente es la exponencial del corchete por $D\le S$. El corchete es no negativo y tiene la cota indicada por Taylor, con valor y derivada nulos en $\lambda=0$. Por tanto para $A=\{Y(S)=x\}$,
$$
 \begin{aligned}
       P_S(x,y)=\mathbb P_0(A)
            &\le e^{C S p\lambda^2}\mathbb P_1(A)^{1-1/p},\\
       \mathbb P_1(A)
            &\le P_S(x,y')+m e^{-dR}.
 \end{aligned}
$$
Si $P_S(x,y)\ge e^{-K^2}$ se obtiene
$$
        \mathbb P_1(A)\ge P_S(x,y)
             \exp\left(-\frac{K^2+C S p^2\lambda^2}{p-1}\right).
$$
Como $S\lambda^2\le64 K^{-10}$ y $R\ge K^4-1$, resulta (1) para $K$ suficientemente grande.

## 4. Salidas de probabilidad pequeña y separación de un par

Bajo $P_S(x,\cdot)$, la masa de las salidas de probabilidad menor que $e^{-K^2}$ es a lo sumo
$$
                          C e^{-d m S}+(2mS+1)^m e^{-K^2}.                      \tag{2}
$$
En efecto para cada $j$ la altura aumenta a lo sumo en la cantidad total de marcas de las $m$ filas. Se usa ese conteo con umbral $2mS$ a precio $e^{-d m S}$ y luego se suma en las salidas posibles. En particular si $\log S\le K^{1/2}$ el costo en (2) es $\le C e^{-K^2/2}$.

Para $1\le a<m$ denotemos por $v_a$ la indicadora de las primeras $a$ coordenadas. Sean $\mathcal A,\mathcal C\subset\mathcal W_m$ tales que para todo $y\in\mathcal A$,
$$
       0\le y_{a+1}-y_a\le b,\qquad
        y-l v_a\in\mathcal C \quad(0\le l\le R,\ l\text{ entero}),
$$
donde $b$ es entero no negativo. Por (1),
$$
 \boxed{\displaystyle P_S(x,\mathcal A)\le
         \frac{2(b+1)}{R+1} P_S(x,\mathcal C)+C e^{-K^2/2},
           \qquad \log S\le K^{1/2}.}                              \tag{3}
$$
Se suman los $R+1$ desplazamientos de cada salida por encima o en el umbral de (1). Cada imagen determina a lo sumo $b+1$ preimágenes con su desplazamiento, pues el salto entre $a$ y $a+1$ aumentó exactamente en $l$. El resto se paga con (2). No se aplica (3) al proceso de visitas sin un control adicional de la aproximación y del término aditivo. $\square$
