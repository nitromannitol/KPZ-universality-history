# 15 · Altura y oscilaciones con una semilla

El paso de la recta al núcleo exige recuperar una partida dada en lugar de la que optimiza. La haremos competir con dos precios y aplicaremos la misma comparación en tiempo inverso. Para hacerlo usaremos el adjunto (7.1).

## 1. Ventana de dos puntas

Fijemos $q$ interior con margen, $c=c(q)$ y las escalas $h,B,L$ de (14.6). Para $K=H$ o su adjunto $K=H^\dagger$ escribamos
$$
       Z_K(x,y)=K_T^+(x,y)+q(y-x),\qquad K_T^+(x,y)=\max(0,K_{0,T}(x,y)).
$$
El piso se aplica sólo en la lectura y antes de sumar la corrección. Todos los máximos que determinan óptimas conservan $-\infty$ en la falta de acceso.

**Proposición 24.** Sean $A_0<\infty$ fijo, $T$ grande, $|y-x-cT|\le A_0 L$, $1\le l\le L$. Para cada orden fijo $p\ge1$,
$$
 \begin{aligned}
     \|Z_K(x,y)-Tv(q)\|_p &\le C_p B,\\
     \left\|\max_{|i-x|\le l}|Z_K(i,y)-Z_K(x,y)|\right\|_p
       +\left\|\max_{|j-y|\le l}|Z_K(x,j)-Z_K(x,y)|\right\|_p
                                          &\le C_p\sqrt l .
 \end{aligned}
 \tag{15.1}
$$
Las constantes pueden depender de $A_0$. Como $L=o(T)$, todas las velocidades están en un compacto interior. Para cualquier número polinómico de pares en esa región hay acceso simultáneo en ambas reglas salvo probabilidad $\le Ce^{-dT}$ por el alcance. Las normas crudas de los premios con piso son $\le C_p(1+T)$ por el cono.

## 2. Dos palabras en los mismos relojes

En el orden cronológico original se tiene
$$
 H^\dagger(i,y)\le\max_{|j-y|\le1}H(i,j),\qquad
 H(i,y)\le\max_{|k-i|\le1}H^\dagger(k,y).
 \tag{15.2}
$$
En una lista no vacía del adjunto la primera columna es $i$ y la última está a distancia a lo sumo uno de $y$. La misma palabra sirve en la regla clásica hasta esa última columna, cobrando uno al principio en lugar del posible cobro al final, con las mismas coincidencias de columnas sucesivas. Para la otra dirección se empieza en la primera columna de la palabra clásica y se cobra uno al final. Las listas vacías son comunes.

Abreviemos $W_{T,r}(y)=W_T(r;y)$. Para $b_0\le b\le s_0'/h$, $s_0'>0$ pequeño fijo, tomemos $r_\pm=q\pm bh$, $u_b=U(q,bh)$. Por (14.4),
$$
 \begin{aligned}
     |c(r_\pm)-c|&\ge d u_b,\qquad U(q,h)\le C b^{-\alpha}u_b,\\
          U(r_\pm,h)&\le C b^{-\alpha}U(r_\pm,bh)\le C' b^{-\alpha}u_b .
 \end{aligned}
$$
El intervalo de centro $r_\pm$ y radio $bh$ cabe en el de centro $q$ y radio $2bh$. A $r_\pm$ aplicamos la proposición 14 con paso $h$ y velocidad $c(r_\pm)$. Para todo orden fijo el coste de desviación de los orígenes es
$$
                  \le C_p(L+T U(r_\pm,h))\le C'_p b^{-\alpha} T u_b
$$
por (8.2), (13.1) y (14.6). La separación determinista respecto de $x$ es al menos $d T u_b-A_0 L$. Por tanto si $b_0$ es grande, salvo fallo $\le C_m b^{-m}$ a todo orden fijo $m$, todos los orígenes de $W_{T,r_+}(y)$ están a izquierda de $x$ y los de $W_{T,r_-}(y)$ a derecha. Basta Markov a orden mayor que $m/\alpha$.

En ese éxito se accede desde $x$ a $y$, pues al menos una de esas rutas pasa por $x$ y es posible esperar allí. Por (1.4), para cualquier $j<y$ accesible desde $x$,
$$
   H_{0,T}(x,j)-H_{0,T}(x,y)+q(j-y)
               \le W_{T,r_+}(j)-W_{T,r_+}(y)+bh|j-y| .
 \tag{15.3}
$$
En efecto se intercambia con una ganadora hacia $y$ de la recta a $r_+$. Si $j>y$ vale la misma cota con $r_-$. El control es unilateral y simultáneo en los destinos accesibles.

## 3. Incrementos y altura

Para dos destinos fijados a distancia $l\le L$ usamos (15.3) con cada uno de referencia, ampliando $A_0$ en uno. Por (13.1) y $bh l\le b\sqrt l$, el módulo del incremento compensado de $H^+$ tiene cola $\le C_m b^{-m}$ al nivel $2b\sqrt l$ en el rango de $b$. Se integra hasta el extremo $s_0'/h$. La contribución de su exceso a la norma $p$ es $\le C_{p,m}T B^{-m/(2p)}$ por Cauchy con los momentos crudos. Está acotada para $m>8p$ por $B\ge d T^{1/4}$.

Al invertir el orden temporal, por (7.1) la misma cota vale en la partida para el adjunto, con precio reflejado y las mismas unidades. Para los máximos se dividen por mitades los intervalos desde la referencia. En el nivel $j$ hasta alcanzar unidades el máximo de $O(2^j)$ incrementos de largo $\le C2^{-j}l$ cuesta $C_m2^{j/m-j/2}\sqrt l$ en norma $m>\max(p,2)$. Por (15.2) con piso, acotando una parte por el máximo de las diferencias vecinas de llegada en el modelo clásico y la otra por las de partida en el adjunto, obtenemos
$$
            \|H_T^+(x,y)-(H^\dagger)_T^+(x,y)\|_p\le C_p .
 \tag{15.4}
$$
Un máximo de estos errores en $O(l)$ sitios cuesta a lo sumo $C_p\sqrt l$ a orden auxiliar al menos dos. Queda demostrada la segunda línea de (15.1). En $O(L^2)$ parejas de la ventana, el máximo de los errores dividido por $B$ tiende a cero en toda norma fija por unión a un orden mayor que cuatro y que el pedido.

## 4. Premio a partida fija

Para la primera línea tomemos un origen ganador $I$ de $W_T(q;y)$. Tenemos $\|I-x\|_p\le C_p L$ y $\|W_T(q;y)-Tv(q)\|_p\le C_p B$. En acceso $Z_H(x,y)\le W_T(q;y)$. Para el sentido opuesto sea $J$ a distancia a lo sumo uno de $I$ con $H^\dagger(J,y)\ge H(I,y)$ por (15.2).

Aplicamos (15.3) en los relojes invertidos desde $y$ con llegada de referencia $x$ y precio $-q$. La comparación es simultánea en los destinos accesibles. Salvo fallo $\le C_m b^{-m}$ se cumplen las comparaciones, $|J-x|\le 2bL$, el acceso a $(x,y)$ en ambas reglas y la oscilación de cada recta comparadora en ese radio es $\le C b^{3/2}B$ por (13.1) y Markov. Así
$$
 \begin{aligned}
 W_T(q;y)-Z_H(x,y)
     &\le H^\dagger(J,y)-H^\dagger(x,y)-q(J-x)\\
     &\qquad +|q|+|H^\dagger(x,y)-H(x,y)|\\
     &\le C b^{3/2} B+2 b^2B+|q|+|Z_{H^\dagger}(x,y)-Z_H(x,y)|.
 \end{aligned}
$$
Se integra como antes el exceso sobre el último término con órdenes auxiliares suficientemente altos para la potencia dos de $b$. El último término se paga por (15.4) en el sitio fijo, sin condicionar en $I$ ni en $J$. Resulta (15.1) para $H$ y por (15.4) también para el adjunto.

## 5. Un techo fuera de la ventana

Sea $m_T=\lfloor cT\rceil$. Consideremos las celdas $[a,a+1]$ y $[b,b+1]$ de índices enteros cualesquiera en las coordenadas $i/L$ y $(j-m_T)/L$ respectivamente. Para el núcleo sin piso de ambas reglas, con supremo sobre las filas de esas celdas,
$$
 \left\|\left(
  \sup_{i,j}\frac{K_{0,T}(i,j)+q(j-i)-Tv(q)}{B}
                                      +|b-a|\right)^+\right\|_p\le C_p .
 \tag{15.5}
$$
Elegimos el precio $r=q\pm h$ con el signo de $b-a$. Por el desplazamiento se gana $-h|b-a| L+O(B)$ y la variación de forma $T[v(r)-v(q)-(r-q)c]$ cuesta $O(B)$ por (14.4). En el modelo ordinario, la oferta de cada partida a $r$ se acota por la lectura de la recta al mismo destino. Centrada en $Tv(r)$, esta última tiene norma $C_p B$ por (8.3) y $U(r,h)\le C U(q,h)$. El máximo en la celda de llegada cuesta el mismo orden por (13.1). La prueba admite ampliar ambas celdas en dos sitios, lo que da la misma conclusión para el adjunto por (15.2) pagando además $|q|$ por el cambio de fila.

## 6. Dos ofertas y el sesgo

**Proposición 25.** Bajo las hipótesis de la proposición 24 se tiene, en ambas reglas,
$$
                  d B\le Tv(q)-\mathbb E Z_K(x,y)\le C B.
 \tag{15.6}
$$

Basta la cota inferior para $H$ por (15.1) y (15.4). Por traslación escribimos $x=0$, $y=m$.

Sea $f(l)=\mathbb E Z_H(0,l)$. En $|l-m|\le L$ se tiene $|f(l)-Tv(q)|\le C B$ por (15.1) con margen $A_0+1$. En el interior,
$$
                2 f(l)\ge f(l-1)+f(l+1)-\epsilon_T,\qquad
                              \epsilon_T=C e^{-dT}.
$$
En efecto usamos (1.4) con las filas $0,1$ y las columnas $l,l+1$ y trasladamos para identificar las tres medias. En acceso vale la desigualdad sin error porque las correcciones afines se cancelan. El fallo se paga por Cauchy con las cotas crudas. Así $f(l)-\epsilon_T(l-m)^2/2$ es cóncava discreta y sus diferencias en la mitad central se acotan en módulo por $CB/L=C/B$ mediante secantes a los extremos. Reponiendo la corrección cuadrática,
$$
                 |f(m+s)-f(m)|\le C |s|/B\qquad(|s|\le L/4).
 \tag{15.7}
$$

Sea $e$ el equilibrio de precio $q$ anclado en cero al inicio. Pongamos $n=\lfloor\delta L\rfloor$ para $0<\delta<1/4$ fijo, $S_n=e_n(0)+qn$. La lectura $e_m(T)+qm$ tiene media $Tv(q)$ y en acceso desde $0,n$ domina
$$
                          \max\{Z_H(0,m), Z_H(n,m)+S_n\}.
$$
La desigualdad de medias sin pedir acceso cuesta un error $\le Ce^{-dT}$ por Cauchy. Las segundas normas son $O(T)$ por el cono y (13.1), también para el equilibrio usando la suma de sus gradientes iniciales en el cono. Condicionando en la entrada, la media del máximo domina el máximo de las medias porque los relojes son independientes de la entrada. Por (13.2) y (15.7),
$$
 \begin{aligned}
    Tv(q)-f(m)&\ge\mathbb E(S_n+f(m-n)-f(m))^+-Ce^{-dT}\\
               &\ge d_0\sqrt n-C n/B-Ce^{-dT}\ge d_1 B .
 \end{aligned}
$$
Se elige primero $\delta$ pequeña y después $T$ grande. No se requiere que la velocidad de la semilla sea exactamente $c(q)$.
