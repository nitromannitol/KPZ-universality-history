# Tres geodésicas entre ventanas desiguales del paisaje

## 1. Enunciado

Para cada $\epsilon>0$ hay $\zeta>0$ tal que, con $0<\lambda<1/2$, $D=\lambda^{-\zeta}$ y duración determinista $b\in[1/2,1]$, se tiene
$$
\begin{split}
 &\mathbb P\{\text{tres geodésicas del paisaje disjuntas en el abierto}\\
 &\qquad\text{entre }[-D,D]\ \text{y}\ [-D\lambda^2,D\lambda^2]\}
 \le C_\epsilon\lambda^{3-\epsilon}.
\end{split}
 \tag{Triple}
$$
Se permiten coincidencias en los extremos. La prueba admite cualquier factor fijo en los dos radios. El suceso se lee en la completación por proyección desde curvas continuas, imponiendo separación en una sucesión exhaustiva de compactos interiores y aditividad en particiones racionales.

Por inversión temporal, reflexión si fuera necesaria y escala, partimos de $|x|\le C D\lambda^2$ y llegamos a $|y|\le C D$ a duración uno. Usaremos el paisaje extendido de [Dauvergne y Zhang, teoremas 1.4 y 1.6](https://arxiv.org/pdf/2102.00954#page=9). Su hoja de duración uno se escribe $S$ para listas no decrecientes de igual longitud. En la misma realización, $S(\mathbf x,\mathbf y)$ es el supremo de la suma de longitudes sobre curvas disjuntas en el abierto entre las respectivas puntas. Por eso el suceso implica, para alguna pareja de ternas ordenadas,
$$
 S(\mathbf x,\mathbf y)=\sum_{j=1}^3 S(x_j,y_j).
$$
Cada curva separada aporta a lo sumo su peso puntual y las tres testigo alcanzan la suma.

## 2. Retraer la primera ventana

Para $\lambda$ suficientemente pequeño y $0<\zeta<1/10$, salvo probabilidad $\le C\lambda^{12}$, podemos reemplazar $\mathbf x$ por $0^3$ y los $x_j$ por cero con costo total a lo sumo
$$
 h=C D^C\lambda\log^C(2/\lambda).
$$
También podemos redondear en las tres primeras líneas que aparecen a continuación un argumento a distancia $\le\lambda^2$ en $[-CD-1,CD+1]$ al mismo costo. Las constantes absolutas en la potencia de $D$ se fijan antes de elegir $\zeta$ pequeña.

En efecto, por [Dauvergne y Zhang, lema 5.6](https://arxiv.org/pdf/2102.00954#page=44), las hojas de órdenes uno a tres corregidas con $\sum (x_j-y_j)^2$ tienen incrementos en dos puntos a distancia $q<1$ acotados por $a\sqrt q$ salvo probabilidad $Ce^{-d a^{3/2}}$. En una caja de radio $CD+2$ tomamos mallas de paso $D\lambda^2 2^{-j}$, $j\ge0$, con redondeo común por defecto que conserva el orden. Hay a lo sumo $C\lambda^{-12}2^{6j}$ pares vecinos a un múltiplo fijo del paso, incluyendo enlaces al padre. Tomando $a=C(\log(2/\lambda)+j)$, sumando y usando continuidad se obtiene la cota indicada para desplazamientos a lo sumo $C D\lambda^2$, incluyendo la variación determinista de las parábolas. Las sumas de las primeras $k$ líneas son $S(0^k,y^k)$, $k=1,2,3$.

## 3. La tabla de tres contactos

Escribimos $\mathcal A$ para las líneas parabólicas correspondientes. Vale simultáneamente
$$
\begin{split}
 \sum_{j=1}^3\mathcal A_1(y_j)-S(0^3,\mathbf y)
 =\min\{&G_1(t_1)+G_2(t_2)+G_1(t_3)\colon\\
 &y_1\le t_1\le y_2\le t_3\le y_3,\quad t_1\le t_2\le t_3\}.
\end{split}
$$
En efecto, [Dauvergne y Zhang, proposición 5.9, (62)](https://arxiv.org/pdf/2102.00954#page=47) da la suma de las tres líneas en $y_1$ más el máximo de la suma de incrementos entre $y_1$ y las salidas sobre las tres líneas. La primera curva sale inmediatamente. La segunda pasa de la línea dos a la uno en $t_1$ y la tercera de la tres a la dos en $t_2$ y de ésta a la uno en $t_3$. La segunda debe haber dejado la dos al entrar la tercera y ésta sólo llega a la primera cuando la segunda ya terminó. Son justamente las restricciones indicadas, por clausura para los empates. La fórmula resulta de telescopar, y se extiende a salidas repetidas por continuidad o tomando límites de las tablas.

Por positividad de las brechas, en el suceso de §1 hay tres pruebas como en [TresBrechas](brechas.md), todas de costo en altura a lo sumo $h$, aumentando la constante al redondear por defecto en una malla de paso $\lambda^2$. Tomamos $\zeta$ tan pequeño que $h\to0$. Hay a lo sumo $N=CD\lambda^{-2}$ lugares. Para distancia exterior $j$ en pasos hay $\le N(j+1)$ ternas y el factor singular de (TresBrechas) es $\le C(1+\lambda^{-1}(j+1)^{-1/2})$, pues $h\ge\lambda$. La suma de estos factores es $\le C(N^3+\lambda^{-1}N^{5/2})\le C N^3$. El precio total es $\le C D^C\log^C(2/\lambda)\lambda^3$. Esto prueba (Triple) eligiendo $\zeta$ y cubriendo los $\lambda$ restantes con una constante.

