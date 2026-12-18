# 036 · Presión y desviaciones superiores de las rutas

14 de diciembre de 2026, versión 1. BD lateral bilateral de tasa uno en la recta, ley ordinaria. Usamos 002 v2 §1, 013 v2 §3, 025 v2, 031 v1 §§2–3 y 035 v1. Se mantienen las convenciones de (202) para $K,K',r,c,T,L,h,B,R,\kappa$ y la hipótesis (168) en $K'$. Las constantes son locales en los mismos parámetros. La concentración de esta nota es respecto del centro de forma.

## 1. Un núcleo entre celdas

En un bloque temporal de duración $T$ particionemos la coordenada móvil $\xi=i-cs$ en las celdas $[jR,(j+1)R)$, $j\in\mathbb Z$. Denotemos por $A_{ij}$ el supremo de $Z_r$ sobre segmentos en el bloque con inicio en la celda $i$ y final en la celda $j$. Los dos tiempos son libres. Se usa $-\infty$ cuando la colección es vacía. Por (203), para todo $\lambda$ con $\theta/2\le\lambda B\le\theta$ y constantes uniformes,
$$
          \mathbb E\exp(\lambda A_{ij})
                       \le C e^{-a|i-j|}.
 \tag{208}
$$
En efecto con $b=(j+1/2)R$, el desvío en (203) es $\ge (|i-j|-1)R$ y $hR=B$. Los momentos a exponente menor están acotados por Jensen.

Se usan $k$ bloques consecutivos de esa duración y las mismas celdas móviles, sin reiniciar la coordenada espacial al cambiar de bloque. Los núcleos de bloques distintos son independientes y la cota (208) es uniforme en la traslación por la velocidad del centro al origen de cada bloque. Si un camino de duración $kT$ termina en un punto fijo, su precio centrado es la suma de los de los tramos determinados por esos cortes. Se toma el máximo sobre los itinerarios y se acota su exponencial por la suma. Al usar (208) desde la última celda hacia atrás se obtiene
$$
             \mathbb E e^{\lambda(W_{kT}(r;0)-kTv(r))}
                     \le \left(C\sum_{l\in\mathbb Z}e^{-a|l|}\right)^k.
$$
No se ha exigido independencia de las celdas de un mismo bloque. La existencia del límite de presión y su cota inferior por Jensen en 013 §3 dan así
$$
       0\le\mathcal P(\lambda,r)-\lambda v(r)\le C/T
                     \quad(\theta/2\le\lambda B\le\theta).
 \tag{209}
$$

## 2. Contacto superior y colas de una lectura

Con (176) se toma $h=(L^3/T)^\kappa$ y entonces $B=T^\kappa L^{3(1-\kappa)}$. Para $\lambda>0$ suficientemente pequeña elijamos $T$ real con $\lambda B=\theta$, que existe por continuidad y crecimiento. Se tiene $\log(2+T)\le C\log(1/\lambda)$. De (209) se sigue
$$
    \mathcal P(\lambda,r)-\lambda v(r)
             \le C\lambda^{2+\alpha}\log(1/\lambda)^{3(1+\alpha)} .
 \tag{210}
$$
En particular para Lebesgue casi toda pendiente interior el lado derecho se puede tomar $C_r\lambda^3\log^6(1/\lambda)$ por (179). El resultado es incondicional en cada pendiente distinta de cero que cumple (176), usando (141). No se sustituye (75) en la vertical sin verificar las hipótesis en ella.

Para todo tiempo $t\ge2$ pongamos $B(t)=t^\kappa\ell(t)^{3(1-\kappa)}$, con $\ell(t)=\log(2+t)$, y $\beta=1/(1-\kappa)=(2+\alpha)/(1+\alpha)$. Por la caracterización de la presión como supremo se obtiene
$$
     \mathbb P\{W_t(r;y)-tv(r)>u\}
            \le C\exp\{-a\min(u,(u/B(t))^\beta)\},\qquad u\ge0 .
 \tag{211}
$$
Para $u\ge B(t)$ se usa la desigualdad exponencial con
$$
        \lambda=\epsilon\min\left(1,
                   (u/(t\ell(t)^{3(1+\alpha)}))^{1/(1+\alpha)}\right)
$$
y $\epsilon>0$ fija suficientemente pequeña. El logaritmo de $1/\lambda$ es a lo sumo $C(1+\log(1/\epsilon))\ell(t)$. Por (210) el coste del momento centrado es $\le\lambda u/2$ al elegir $\epsilon$, ya que $\epsilon^{1+\alpha}(1+\log(1/\epsilon))^{3(1+\alpha)}$ tiende a cero. El caso de $u$ menor se cubre con una constante. Esto prueba (211). También se aplica a $H^+_{0,t}(x,y)+r(y-x)-tv(r)$ cuando $|y-x|\le t$, por $v(r)\ge |r|$ y la dominación de todo premio accesible por la recta. El centro de la lectura de semilla es aquí el de la tangente.

## 3. Coste de apartarse de la dirección en algún instante

Volvemos a (202), admitiendo que $h$ dependa de $T$. Sea $b$ un centro fijo de la coordenada móvil. Para las rutas de dos tiempos libres en $[0,T]$ con $|\xi(\mathrm{fin})-b|\le R$, hay constantes $C_1,C_2,a,\epsilon>0$ tales que para cada potencia de dos $k$ con $1\le k\le\epsilon T/L^3$,
$$
  \mathbb P\left\{\sup_{\pi}
        \big(Z_r(\pi)+a h k^\kappa D_b(\pi)\big)>
                         C_1 k^{1-\kappa}B\right\}\le C_2 e^{-ak}.
 \tag{212}
$$
Vale también si se especifica la celda inicial. En particular, para $1\le s\le(\epsilon T/L^3)^{1-2\kappa}$,
$$
 \begin{aligned}
  &\mathbb P\{\exists\pi:\ D_b(\pi)\ge C_3 s R,\
                          Z_r(\pi)\ge-s^{(1-\kappa)/(1-2\kappa)}B\}\\
  &\hspace{32mm}\le C_4\exp\{-a_1 s^{1/(1-2\kappa)}\}.
 \end{aligned}
 \tag{213}
$$
Para $\alpha=1$ aparecen las potencias dos para el déficit y tres para la cola. Se trata de un control de todos los competidores con el déficit especificado. Para acotar el desvío de un óptimo hay que agregar la cola inferior del máximo.

Para probar (212) se divide en $k$ bloques de duración $t=T/k$, con $h_t=h k^\kappa$, $B_t=B k^{-\kappa}$ y $R_t=R k^{-2\kappa}$. Se dispone de (203) dentro de cada bloque con estas escalas. Detallamos por qué no se necesita comparar $L$ con $\ell(t)$. La prueba de (204) en 035 §2 vale en cada sublosa diádica del bloque para los tres precios $w=r,r\pm h_t/4$. En efecto $h_t\le C_0(L^3/t)^\kappa\le C_0\epsilon^\kappa$ queda dentro del margen para $\epsilon$ pequeña. A duración $t'\le t$ se usa $h_{t'}\ge h_t$ y la misma cota $t'h_{t'}\mu([r-h_{t'},r+h_{t'}])\le C_0 B_{t'}$. El argumento de (205) sólo usa los cocientes exactos de las escalas, incluidos los residuos a duración entre uno y dos. Las paradas y las salidas de 035 §§4–5 se aplican con $h_tR_t=B_t$, el precio acotado y $t h_t\mu([r-h_t,r+h_t])\le C_0 B_t$. Todas las constantes son por tanto uniformes.

En las celdas móviles de tamaño $R_t$ sea $b_j$ el centro de la celda $j$. Usemos el núcleo modificado
$$
        \widetilde A_{ij}=\sup_\pi
                   \{Z_r(\pi)+\theta' h_t D_{b_j}(\pi)/2\}
$$
en un solo bloque entre esas celdas, con la $\theta'$ del (203) recién justificado. Reservando la otra mitad de la penalización se obtiene
$$
            \mathbb E\exp(\theta\widetilde A_{ij}/B_t)
                                   \le C e^{-a_2|i-j|}.
$$
Para una ruta que termina en la ventana de radio $R$, su desvío $D_b$ está acotado por $R$ más la suma de las oscilaciones de $\xi$ en los tramos de bloque. Cada oscilación es a lo sumo dos veces el $D_{b_j}$ del tramo correspondiente. Por tanto $Z_r+\theta' h_tD_b/4$ está acotado por la suma de los núcleos modificados más $\theta' h_t R/4$.

Hay a lo sumo $k^2$ elecciones de bloques extremos y a lo sumo $C k^{2\kappa}$ celdas finales admisibles. Para cada elección, la suma exponencial sobre los itinerarios cuesta a lo sumo $C^k$ por (208) en su versión modificada. Además $h_t R/B_t=k^{2\kappa}\le k$. Resulta una cota $e^{C k}$ para el momento exponencial del supremo con exponente $\theta/B_t$. La desigualdad exponencial concluye (212), disminuyendo $a$ si hace falta. Para la otra orientación se toma $b_i$ en el núcleo y se suman las columnas en el sentido opuesto. Finalmente se toma la mayor potencia de dos $k\le s^{1/(1-2\kappa)}$. Como $k^\kappa s\ge 2^{-\kappa}s^{(1-\kappa)/(1-2\kappa)}$, eligiendo $C_3$ grande se deduce (213).
