# Geometría certificada en un solo intervalo de tiempo

## 1. La dificultad de las ventanas próximas

Cuando las llegadas se acercan, hay que pagar el costo de una masa exacta incluso sobre las excepciones geométricas que localizan un camino. El módulo de [cuerdas](cuerdas.md) pierde uniformidad si el cociente de tiempos es mayor que cualquier potencia del parámetro de fallo. Vamos a combinar controles de los relojes de intervalos disjuntos. Una excepción se detectará mirando uno de ellos. En cada escala se podrá usar otro para estimar una masa.

Se trabaja bajo (CU) con las ampliaciones compactas habituales. Todos los tiempos de corte son deterministas. Consideramos un origen en $(i,0)$ y una llegada en $(j,T)$ con $|j-i-cT|\le L T^{2/3}$ y $L$ fijo. Escribimos
$$
 r_k=T2^{-k},\quad b_k=r_k^{1/3},\qquad
 I_k=[T-r_k,T-r_{k+1}]\quad (0\le k<M),\qquad
 I_M=[T-r_M,T].
$$
Se ignoran los extremos comunes sin marcas. Las duraciones están entre $r_k/2$ y $r_k$. Sean $D_k\ge1$ suficientemente grandes con
$$
       2^{-\epsilon}\le D_{k+1}/D_k\le2^\epsilon,\qquad
       D_k/b_k\le d_0,\qquad \epsilon=1/40 .
 \tag{MargenAnillo}
$$
Para $d_0$ suficientemente pequeño hay eventos $G_k$ medibles cada uno en los relojes de $I_k$, con
$$
 \mathbb P(G_k^c)\le C e^{-d D_k^3}.
$$
En la intersección hay acceso y todo ganador $\pi$ cumple, con ambas lecturas en las marcas,
$$
     \sup_{u\in I_k}
       |\pi(u)-j+c(T-u)|\le C_L D_k b_k^2
                           \quad(0\le k\le M).
 \tag{Anillos}
$$
Las constantes son independientes de $M,T$ y de la lista admisible. La intersección se puede usar para todos los orígenes admitidos respecto del mismo destino.

## 2. Pruebas locales uniformes en la dirección

En un intervalo $I_k$ usaremos las coordenadas relativas a la recta que llega a $j$ en $T$ con velocidad $v'(\rho')=c'$. Para evitar confusión, $v$ es siempre la función de flujo. El premio de un tramo en este intervalo es
$$
       Z_k(c')=H_\pi+\rho'(\pi(\sup I_k)-\pi(\inf I_k))
                                      -v(\rho')|I_k| ,
$$
con $H_\pi$ el número de cobros. Sean $X^{c'}(u)=\pi(u)-j+c'(T-u)$ y $O_k(c')$ su oscilación en $I_k$. Para todo $H\ge1$ fijo, podemos tomar $G_k$ de manera que para
$$
                     |c'-c|\le H D_k/b_k
$$
se cumplan las dos propiedades siguientes.

1. Toda trayectoria, sin restricción en sus extremos, satisface
$$
 Z_k(c')\le C_0 D_k^2 b_k+
     \lambda (D_k/b_k)|X^{c'}(\sup I_k)|
                 - a (D_k/b_k) O_k(c') .
 \tag{AnilloSuperior}
$$
2. Entre cualesquiera dos filas a distancia a lo sumo dos de esa recta en las caras hay acceso y el óptimo del tramo en este centrado es $\ge-C_0 D_k^2 b_k$.

Aquí $a>0$ y $C_0$ son independientes de $H$ y del $0<\lambda\le1$ elegido de antemano. Se permite que la constante del fallo dependa de $H,\lambda$ y que $d_0$ se reduzca según $H$.

Para una velocidad fija aplicamos (Multiescala) de [premio superior](../forma/premio_superior.md) con unidad $b_k/D_k$ y celdas terminales de ancho $b_k^2$ contadas desde la recta. Esta aplicación es la de (TechoRecta) de [techos](../cuantitativo/techos.md) conservando la oscilación completa. El tiempo de esa unidad es comparable a $r_k/D_k^3$ y es admisible. En la celda de índice entero $z$ se usa $u=D_k^3+\lambda D_k^2 |z|/4$. Se multiplica la desigualdad por $b_k/D_k$. Resulta (AnilloSuperior) con coeficiente $\lambda/4$ en lugar de $\lambda$, aumentando $C_0$ por una constante independiente de $\lambda$, pues $|z|\le 1+|X^{c'}(\sup I_k)|/b_k^2$. La suma del fallo cuesta $C_\lambda e^{-d D_k^3}$. La segunda propiedad para una ventana de radio $4b_k^2$ se obtiene por (PisoCaja) en la dirección elegida.

Para todas las velocidades usamos una red de paso $\delta/b_k$ con $\delta$ fijo pequeño. Se emplean a lo sumo $C_{H,\delta}(1+D_k)$ velocidades, en el compacto ampliado por la elección de $d_0$. Si $c''$ es la aproximación, la diferencia de pendientes es $\le C\delta/b_k$ y las rectas se apartan a lo sumo $\delta b_k^2$. Por (CU), sustrayendo el término lineal de $v$ en la diferencia de premios,
$$
                 |Z_k(c')-Z_k(c'')|
                     \le C(\delta/b_k) O_k(c')+C\delta^2 b_k .
$$
En el techo el primer término se absorbe tomando $\delta$ pequeño antes de elegir los demás parámetros, y los cambios en la oscilación y la distancia terminal sólo aumentan el intercepto en $C D_k^2 b_k$. En el piso el cambio de premio depende sólo de las puntas, cuyo desplazamiento difiere del de la recta verdadera en a lo sumo cuatro filas. Esto prueba las propiedades con constantes independientes de $H$, y la unión preserva la forma del error.


## 3. Composición hacia el destino

Tomamos primero $a,C_0$ de §2 y $\lambda$ tan pequeño que
$$
             \lambda\sum_{k<l} D_k/b_k
                            \le (a/2)D_l/b_l
$$
para todo $l$, posible por el margen geométrico. Supongamos que al tiempo $T-r_h$ se parte en una fila $i_h$ con
$$
              |i_h-j+c r_h|\le H D_h b_h^2 .
$$
La velocidad de la cuerda $c'=(j-i_h)/r_h$ cumple el margen de §2 para todo $k\ge h$. Redondeando la cuerda en las fronteras de esos intervalos, el piso de §2 da un camino a $j$ de premio centrado a $c'$ al menos
$$
       - C_0\sum_{k\ge h}D_k^2 b_k\ge - C_1 D_h^2 b_h
$$
pues $2\epsilon<1/3$. Esto da acceso para $h=0$ tomando $H\ge L$. Sobre cualquier camino del mismo tramo final se tiene
$$
          |X^{c'}(\sup I_k)|\le\sum_{l>k}O_l(c')
$$
porque termina en la recta. Sumando (AnilloSuperior), el precio es a lo sumo
$$
         C_1 D_h^2 b_h-(a/2)\sum_{k\ge h}(D_k/b_k)O_k(c').
$$
En particular para cualquier ganador su oscilación en la primera franja respecto de la cuerda satisface $O_h(c')\le C_2 D_h b_h^2$ con $C_2=4 C_1/a$ independiente de $H$.

El resto de un ganador desde cada corte es óptimo. Para $h<M$ la desviación respecto de la velocidad original en el próximo corte es por tanto $\le(H/2+C_2) D_h b_h^2$. Elegimos
$$
                H\ge L+1,\qquad H/2+C_2\le H\,2^{-2/3-\epsilon}.
$$
Entonces se conserva la hipótesis del paso inductivo. Eligiendo al final $d_0$ como en §2, esto prueba (Anillos) en todas las franjas tomando $C_L=H+C_2$.

## 4. Un número fijo de escalas observadas

Para $U$ suficientemente grande y $B=T^{1/3}\ge U^2$ tomemos
$$
      M=M(U)=\max\{k\ge0:b_k\ge U^2\},\qquad
      D_k=U\,2^{\epsilon\,\operatorname{dist}(k,\mathcal J)}
                                      \quad(0\le k\le M)
 \tag{AnillosElegidos}
$$
con $\mathcal J\subset\{0,\ldots,M\}$ conteniendo $M$ y de cardinal acotado. El máximo de $D_k/b_k$ ocurre al final y es $\le1/U$. La suma de las probabilidades de fallo es $\le C|\mathcal J| e^{-d' U^3}$, por suma de las dos series de distancias a cada índice. En todo $h\in\mathcal J$ la desviación en **todo** $[T-r_h,T]$ es $\le C_L U b_h^2$ porque $D_k b_k^2$ decrece. El fallo sigue contenido en una unión de eventos de un solo intervalo de la partición. Esto vale asimismo para cualquier número fijo de ambientes que tengan marginalmente la ley de los relojes originales.

