# Pareja del corte con las exigencias exteriores

**15 de diciembre de 2026. Objetivo A.** En [370, §3] se conserva la pareja vecina en cada corte hasta llegar a grupos de la altura de las hojas. En [392] se paga a partir de ahí el costo de completar parejas, que iguala el de las hojas. Aislamos el borde también en el último término de [129, (3)] aun cuando los grupos exteriores ya están exigidos. Esto permite bajar la altura de las hojas sin cargar el costo de la pareja vecina a esa altura.

## 1. Tercera diferencia

Usamos la raíz ordinaria determinista, los márgenes, la anulación conjunta y las cotas de [370, §1]. En particular el intervalo determinista $Q$ tiene $H\le\ell^{3/2-\zeta}$ filas, $\zeta>0$ fijo. Sean $r,r+1\in Q$, $Z_r=\delta(r,r+1\mid\varnothing)$ y $S\subseteq Q\setminus\{r,r+1\}$ determinista. Para $k\in S$ ponemos $h_k=\max(|k-r|,|k-r-1|)\ge2$. Entonces para todo $\epsilon>0$,
$$
   \mathbb E|\delta(r,r+1\mid S)-Z_r|
       \le C_\epsilon\ell^{-5/2+\epsilon}
                    \sum_{k\in S} h_k^{-1/3}
       \le C'_\epsilon\ell^{-5/2+\epsilon}|S|^{2/3}.                 \tag{1}
$$
Más generalmente en el primer miembro se puede tomar la diferencia entre las dos exigencias previas deterministas $S,S'\subseteq Q\setminus\{r,r+1\}$ y a derecha usar $S\mathbin{\triangle}S'$.

Pasamos de una condición previa a la otra quitando y agregando filas en orden determinista. Para un cambio de $F$ a $F\cup\{k\}$ sean $i$ el extremo de la pareja más próximo a $k$ y $j$ el más lejano. La tercera diferencia de [117, (1)] es simétrica en las tres filas, por tanto
$$
  \delta(i,j\mid F\cup\{k\})-\delta(i,j\mid F)
           =\delta(k,j\mid F\cup\{i\})-\delta(k,j\mid F).            \tag{2}
$$
En ambas interacciones de la derecha la distancia es $h_k$. Esto incluye $k=r-1$ y $k=r+2$. Se aplica [370, (1)] en cada término, se suma, y se usa que en cada distancia hay a lo sumo dos filas. Para una supresión se invierte el signo de (2). No se ha maximizado sobre subconjuntos aleatorios.

## 2. Esquina de los grupos

Dividimos $Q$ en dos intervalos consecutivos $A,J$ con $\max A=r$ y elegimos $1\le l\le\min(|A|,|J|)$. Quitamos las últimas $l$ filas de $A$ y las primeras $l$ de $J$ para obtener $A',J'$. Ponemos
$$
      C_l=\delta(A\setminus A',J\setminus J'\mid A'\cup J') .
$$
Se tiene
$$
          \boxed{\displaystyle
      \mathbb E|C_l-Z_r|\le C_\epsilon\ell^{-5/2+\epsilon}
                                       (l^{5/3}+H^{2/3}).}          \tag{3}
$$
En efecto enumeramos en [117, (2)] las filas de las dos puntas desde la frontera hacia afuera. La única pareja vecina da $\delta(r,r+1\mid A'\cup J')$, a la que aplicamos (1). El resto está formado por parejas con distancias $2\le h\le 2l-1$ con conjuntos deterministas de exigencias previas, que pueden incluir filas entre las dos elegidas. Por [370, (1)] el costo sumado se acota usando $\sum_{h\le 2l} h\cdot h^{-1/3}\le C l^{5/3}$. La prueba también permite reemplazar $A'\cup J'$ en $C_l$ por cualquier subconjunto determinista suyo, cambiando $H^{2/3}$ por la potencia del cardinal del subconjunto. En la aplicación a [129, (3)] se conserva el conjunto completo.

## 3. Potencias para el árbol

Tomemos el marco de [392, §1] con cualquier $7/15\le\Gamma<2/3$ fijo, $q=11/6+\Gamma$,
$$
      H_0=2^{\lfloor(1-3\Gamma/2)\log_2\ell\rfloor},\qquad
      R_{\rm alto}=2^{\lfloor(1+3\Gamma)\log_2\ell\rfloor},\qquad
      P_H=H\ell^{-q}.
$$
El precio por fila de las hojas es $\ell^{-5/2}H_0^{2/3}\le\ell^{-q}$ antes de pérdidas por [370, (4)]. En cada padre de tamaño $2H_0\le H\le R_{\rm alto}$ se necesita ahora
$$
                     |\mathbb E(\delta(A,J)-Z_r)|
                           \le C_\epsilon\ell^\epsilon P_H .         \tag{4}
$$
En efecto en la identidad para el costo de cada padre se resta $\delta(A,J)$. Contando en las hojas las parejas interiores y restando además $Z_r$ en cada padre se incluye una sola vez cada pareja dentro de cada bloque de altura $R_{\rm alto}$. Sólo faltan las fronteras entre bloques y el eventual ajuste de una pareja por la longitud total. En medias por fila esto cuesta $\le C\ell^{-2}/R_{\rm alto}$ por [265, §2], sin término $\ell^{-2}/H_0$. Las convenciones de anulación conjunta se usan en todas las identidades.

Para $H\le\ell$ la parte de (4) correspondiente a $C_l-Z_r$ queda cubierta por (3) con
$$
     x=\log_\ell H-1\in(-3\Gamma/2,0],\qquad
     y=3(x-\Gamma)/5,\qquad l=\lfloor\ell^{1+y}/16\rfloor .
$$
En efecto $-1<-3\Gamma/2\le y\le x$ y las dos potencias relativas a $P_H$ son
$$
               5y/3-x+\Gamma=0,\qquad
               \Gamma-1-x/3\le 3\Gamma/2-1<0 .
$$
Para $H>\ell$ se puede pagar $|\mathbb E Z_r|$ por separado pues $\ell^{-2}/P_H\le\ell^{\Gamma-7/6}$. Esto elimina la restricción $\Gamma\le7/15$ debida al borde de las hojas. Siguen pendientes los tres términos de grupos separados de [129, (3)] en el rango ampliado y la estimación de la esquina alta. La afirmación (4) completa, uniforme en los padres deterministas, es una condición suficiente para esta parte del árbol. $\square$
