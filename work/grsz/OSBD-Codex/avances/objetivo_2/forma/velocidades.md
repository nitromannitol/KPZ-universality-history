# El costo de seguir las velocidades extremas de un tramo afín

**Sin (CU), bajo la hipótesis de contradicción (Cara).** Usamos [conectores](conectores.md), incluida la convención $D(T)\ge1$ de (EscalaCara). Tomamos un extremo $e=a$ o $e=b$, posiblemente $b=1$. Para todo $\delta,\epsilon>0$ se tiene
$$
 \boxed{\ \lim_{L\to\infty}
 \inf_{T\ge L,\ z\in\mathbb R}\mathbb P\left\{
 \begin{array}{l}
 \text{existe un camino en }[0,L]\text{ contenido en }|i(u)-eu-z|\le\delta L\\
 \text{con } Z\ge-\epsilon D(T)\sqrt L
 \end{array}\right\}=1 .\ }
 \tag{ExtremoCara}
$$
Los extremos del camino son libres en la tira. El problema es que una trayectoria larga que se acerca a la velocidad $e$ puede elegir dónde atravesar cada losa. Primero acotamos su variación transversal total vista a la resolución de las losas. Luego contamos las listas de ubicaciones necesarias para esas trayectorias.

## 1. Variación transversal

Para todo $\mu>0$, existe $L_0$ tal que para cada $L\ge L_0$, con probabilidad tendiente a uno al crecer $N$ entero, hay un camino $\pi$ desde la fila cero a tiempo cero hasta el tiempo $NL$ con
$$
 \sum_{k=0}^{N-1}\sup_{0\le u\le L}
   |i(kL+u)-i(kL)-eu|\le\mu NL,\qquad
 Z(\pi)\ge -\omega NL .
 \tag{VarTrans}
$$
Podemos pedir cualquier $\omega>0$ después de fijar $L$.

**Prueba.** Sea $\sigma=-1$ en $a$, $\sigma=1$ en $b$. Para $h>0$ pequeño,
$$
         0\le v(r+\sigma h)-j-\sigma h e\le h\mu/32
$$
por la definición de los extremos del subdiferencial. Dividimos cada losa en $M$ partes iguales, con $1/M\le\mu/8$, de duración $l=L/M$. Para cada camino desde la fila cero de desplazamiento total a lo sumo $2NL$ y cada subconjunto de las $NM$ partes, usamos en éstas la pendiente $z=r+\sigma h$ y fuera la pendiente $z=r$. Salvo probabilidad que tiende a cero al crecer $N$ para $L$ grande fijo, simultáneamente
$$
          \sum_{\text{partes}}\{W(\pi_{\rm parte})+z\Delta i-v(z)l\}
                      \le (h\mu/32) NL .
 \tag{ElegirPartes}
$$
En efecto, para ambas pendientes y cada $\xi>0$ hay $\lambda>0$ tal que si $l$ es suficientemente grande,
$$
           \mathbb E e^{\lambda(W_l(z)-v(z)l)}\le e^{\lambda\xi l} .
$$
Esto se deduce de (LibreForma) en [cruces](cruces.md) con tolerancia $\xi/2$ y Cauchy–Schwarz en su excepción. Para precisar la última estimación, por (Cam) el máximo número de marcas $M_l$ tiene $\mathbb P(M_l\ge k)\le2^{-k}$ para $k\ge4\mathrm e\,l$ (aquí $\mathrm e$ es la base de los logaritmos), de modo que $\mathbb E e^{2\lambda(1+|z|)M_l}\le C e^{C_z\lambda l}$ para $\lambda$ pequeño. Elegimos $\lambda$ de forma que este exponente sea menor que el del error exponencial en (LibreForma). Así basta $\xi=h\mu/64$ y Chernoff a cada lista de destinos y subconjunto fijos, pues los máximos de extremo fijo de las partes son independientes. Las listas de filas son no decrecientes desde cero y hay a lo sumo
$$
                2^{NM}\binom{\lfloor2NL\rfloor+NM}{NM}
               \le [C(1+L/M)]^{NM}
$$
opciones con los subconjuntos. A $M$ fijo, la tasa de ese factor por unidad de tiempo se hace arbitrariamente pequeña al crecer $L$. Esto da (ElegirPartes).

Para cualquier camino de esa clase con $Z(\pi)\ge-h\mu NL/32$, se eligen las partes donde $\sigma(\Delta i-el)>0$. Por (ElegirPartes) se tiene
$$
        \sum_{\rm partes}(\sigma(\Delta i-el))^+\le 3\mu NL/32 .
$$
Si la velocidad total difiere de $e$ en a lo sumo $\mu/8$, la suma de los módulos de $\Delta i-el$ es a lo sumo $(6/32+1/8)\mu NL$. En el interior de cada parte, por monotonía de la fila y $e\le1$, el desvío desde el comienzo de la parte es a lo sumo $|\Delta i-el|+l$. Por tanto se obtiene el primer lado de (VarTrans), pagando sólo un $l$ por losa además de los módulos. Para realizar el camino elegimos $c\in(a,b)$ a distancia $<\mu/16$ de $e$ y el destino $\lfloor cNL\rfloor$. Por (PuenteForma) y la afinidad de $g$, para $N$ grande con probabilidad tendiente a uno se puede pedir $Z\ge-\min(\omega,h\mu/32)NL$. Así se obtiene (VarTrans) sin necesitar un teorema de acceso a velocidad uno.

## 2. Pocas listas de centros

Si vale la primera desigualdad de (VarTrans), sea $y_k=i(kL)-e kL$. Para un ancho $w=\eta L$ escogemos centros $z_k=w n_k$ con $n_0=0$. Cuando $|y_k-z_{k-1}|\le w$ mantenemos el centro, y en caso contrario lo sustituimos por el múltiplo de $w$ más cercano a $y_k$. En cada tiempo de cambio anterior, incluido cero, el error era a lo sumo $w/2$. Por tanto, en un cambio la variación acumulada de $y$ desde el cambio anterior es por lo menos $w/2$ y el salto del centro es a lo sumo esa variación más $w$. Tenemos
$$
 |y_k-z_k|\le w,\qquad \sum_{k=1}^N|n_k-n_{k-1}|\le 3\mu N/\eta .
 \tag{Centros}
$$
Además, excepto en a lo sumo $\mu N/\eta$ losas, la trayectoria se mantiene dentro de $|i(u)-eu-z_k|\le 2w$ en toda la losa $[kL,(k+1)L]$. Denotamos por $E$ el conjunto de las losas excepcionales. Si $\mu/\eta$ es pequeño, el total de pares posibles de listas de centros y conjuntos $E$ es a lo sumo $\exp\{N o_{\mu/\eta\to0}(1)+o_{N\to\infty}(N)\}$. En efecto, escribiendo $d=\lfloor3\mu N/\eta\rfloor$, las listas se cuentan por $2^d\binom{N+d}{N}$ distribuyendo los módulos y sus signos, y los conjuntos por $\sum_{s\le\mu N/\eta}\binom Ns$. El conteo no depende de $L$.

## 3. Comparación de los excesos y las pérdidas

Supongamos que a lo largo de una sucesión $L\to\infty$ con $T\ge L$ y centros dados la probabilidad de fallo en (ExtremoCara) es al menos $p>0$. Fijamos $0<2\eta<\min(\delta,1)$, que podremos disminuir. Para cada centro de cada lista determinista y cada losa, la probabilidad de que **ningún** camino de su tira de radio $2w$ alcance $-\epsilon D(T)\sqrt L$ es al menos $p$. Basta trasladar en tiempo y por un número entero de filas para que la tira quepa en la de radio $\delta L$ del supuesto fallo, usando que $(\delta-2\eta)L>1$. Para una lista fija son ensayos independientes entre losas. La probabilidad de que haya menos de $pN/2$ fallos es a lo sumo $e^{-d_p N}$.

Para un par determinista de lista y $E$, usamos en las losas no excepcionales la variable $Y_k=P_L(e,z'_k,2\eta)/(D(T)\sqrt L)$ de (ExponencialFina), con $z'_k=e kL+z_k$ en tiempo relativo. En las excepcionales la sustituimos por $P_L(I_k)/(D(T)\sqrt L)$ de (ExcesoCaja), con $I_k$ el intervalo de radio $w$ centrado en $e(k+1)L+z_{k+1}$. Esto cubre todos los posibles destinos por (Centros), aun si las excepciones tienen desplazamientos muy grandes. Las variables $Y_k$ son independientes por losas. Existe $\lambda>0$, independiente de $\eta$, para el cual los logaritmos de los momentos exponenciales de parámetro $\lambda$ de las excepcionales son a lo sumo una constante $C$. Por (ExponencialFina), se elige $\eta$ suficientemente pequeño y después $L$ grande para que en las otras losas los logaritmos sean a lo sumo $\lambda\epsilon p/32$. Tomando $\mu$ suficientemente pequeño con respecto a $\eta$ se asegura $C\mu/\eta\le\lambda\epsilon p/32$ y $\mu/\eta\le p/4$. Así
$$
             \mathbb P\{\sum_{k=0}^{N-1}Y_k>\epsilon pN/8\}
                      \le e^{-\lambda\epsilon pN/16}.
$$
Se fija $\mu$ aún menor si hace falta para que el conteo de §2 tenga tasa inferior a $\min(d_p,\lambda\epsilon p/16)$. Con estas elecciones y $L$ suficientemente grande de la sucesión, ambos controles valen para todas las listas y conjuntos cuando $N\to\infty$, con probabilidad tendiente a uno. El carácter aleatorio de la lista del camino ya no importa.

Todo camino con la primera desigualdad de (VarTrans) tiene por tanto al menos $pN/4$ losas no excepcionales con $Z<-\epsilon D(T)\sqrt L$. Las partes positivas en todas las losas suman a lo sumo $(\epsilon pN/8)D(T)\sqrt L$. Luego el exceso total es a lo sumo $-(\epsilon pN/8)D(T)\sqrt L$, lo que contradice (VarTrans) con $\omega=\epsilon p/(16\sqrt L)$. Primero se fijaron los parámetros, después una $L$ suficientemente grande y su $T$, y finalmente se hizo crecer $N$. Esto prueba (ExtremoCara).

