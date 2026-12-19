# Dos tableaux y el índice de un salto

**13 de diciembre de 2026.** Obtenemos una cota sumada en las posiciones de una transición rápida del óptimo libre. Se trabaja en toda la caja a ambos lados del intervalo estudiado. La primera longitud de cada tableau se aumenta en ciertos niveles para que la posición sometida a prueba sea recuperable en la imagen. El uso de dos aumentos para recuperar el índice surge de la revisión de [89]. Se permite aquí que los alfabetos de ambos lados tengan tamaños distintos y que una de las dos duraciones sea muy corta.

## 1. Un mayorante del libre

Sea $L_d(u)$ el máximo número de marcas con tiempos estrictamente crecientes y letras no decrecientes en $d\ge1$ filas de Poisson independientes de tasa uno en $[0,u]$. Para $u>0$ hay un acoplamiento tal que
$$
     L_d(u)\le Z+\sum_{j=1}^d Q_j,\qquad
       Z\sim{\rm Pois}(\lambda u),\qquad
       \Pr(Q_j=k)=(1-\lambda^{-1})\lambda^{-k},
       \quad k=0,1,\ldots,                                      \tag{1}
$$
para cualquier $\lambda>1$. Los $Q_j$ son independientes entre sí. No se pide independencia entre ellos y $Z$.

Para verlo añadimos en la izquierda un contador $F_0$ de Poisson de tasa $\lambda$, iniciado en cero. Ponemos $F_i(0)=\sum_{j=1}^i Q_j$ con estos datos y los relojes mutuamente independientes. En $F_i$ se suma uno en cada marca de la fila $i$ y se toma el máximo con el valor nuevo de $F_{i-1}$ cada vez que éste aumenta. Se hacen las actualizaciones de izquierda a derecha. Por inducción sobre las marcas, $F_d(u)$ domina al libre. En efecto los valores no decrecen en la fila ni en el tiempo y cada marca recogida en su fila aumenta el valor en uno.

Por inducción en $i$, los aumentos de $F_{i-1}$ son Poisson de tasa $\lambda$ independientes de $Q_i$ y del reloj de la fila $i$. La diferencia $F_i-F_{i-1}$ aumenta con tasa uno, disminuye con tasa $\lambda$ si es positiva y recibe una marca sin cambio con tasa $\lambda$ en cero. La ley de $Q_i$ es reversible por balance detallado. También lo es el camino en un intervalo fijo si retenemos las marcas sin cambio. En efecto en la densidad de una lista de transiciones interviene el factor de espera $e^{-(1+\lambda)u}$ y el producto de las tasas por la masa inicial. La identidad de balance en cada paso da el mismo resultado al invertir tiempos y transiciones, incluyendo las de cero a cero. Los aumentos de $F_i$ son los pasos hacia arriba y las marcas sin cambio. Al invertir se convierten en los pasos hacia abajo y las marcas sin cambio, que juntos forman el reloj de tasa $\lambda$. Esto cierra la inducción. Basta tomar $Z=F_d(u)-F_d(0)$.

Sean $D=\sqrt{du}+d$ y $z=L_d(u)+d-1$. Para constantes numéricas $c,C>0$ vale
$$
                \mathbb E\exp\{c (z-u)_+/D\}\le C.               \tag{2}
$$
Tomamos $\lambda=1+\sqrt{d/u}$. Así $\lambda u=u+\sqrt{du}$ y $\lambda u\le D^2$. La transformada exponencial de $(Z-\lambda u)/D$ en $2c$ está acotada por $\exp(C'c^2)$ para $0<c<1/4$. Para la suma de las geométricas la transformada en $2c/D$ es
$$
     \left(1-\frac{e^{2c/D}-1}{\lambda-1}\right)^{-d}
                \le(1-4c/d)^{-d},
$$
pues $D(\lambda-1)\ge d$. Se concluye con Cauchy–Schwarz tomando $c$ suficientemente chico. Para $u=0$ se usa $L_d(0)=0$.

## 2. Suceso de cruce

En $m$ filas y duración $T$ borremos un intervalo determinista $[s,t]\subset[0,T]$. Usemos las filas $1,\ldots,r$ a la izquierda y $l,\ldots,m$ a la derecha, con $1\le l\le r\le m$. Sean
$$
 \begin{split}
    X_a&=L_{[1,a]}([0,s)),\qquad
     Y_a=L_{[a,m]}((t,T]),\qquad l\le a\le r,\\
    w_-&=\sqrt{s/r},\qquad w_+=\sqrt{(T-t)/(m-l+1)},\qquad
        w=\max(w_-,w_+).
 \end{split}
$$
Aquí $L_I(U)$ denota el libre en las filas $I$ y el tiempo $U$. Fijado el entero $h\ge1$, para $l\le i\le r-h$ y un entero $b\ge0$ definimos
$$
              G_i(b)=\{\max_{l\le a\le r}(X_a+Y_a)
                                     \le X_i+Y_{i+h}+b\}.
$$
Existen $c_h,C_h>0$ tales que si $w\ge C_h$ y $0\le b\le c_h w$ entonces
$$
       \sum_{i=l}^{r-h}\Pr(G_i(b))
              \le C_h\frac{(1+b)^{2h}}
                  {(1+w_-)^h(1+w_+)^h}.                          \tag{3}
$$
No hay parámetro de corte en el número de filas. Si un óptimo de la caja entera usa filas $\le i$ antes del intervalo y filas $\ge i+h$ después, con a lo sumo $b$ marcas en el intervalo, necesariamente se cumple $G_i(b)$. Cada $X_a+Y_a$ es realizable omitiendo el intervalo. La prueba de necesidad admite que alguna de las dos listas de marcas sea vacía.
## 3. Prueba de (3)

La inversión de tiempos y letras permite suponer $w_+\ge w_-$. Usamos los dos tableaux de inserción de [69, §2], el de la derecha en el orden invertido de tiempos y letras. Sus configuraciones de formas son independientes. Las primeras longitudes a niveles $a$ y $m+1-a$ son respectivamente $X_a$ e $Y_a$, la primera no decreciente y la segunda no creciente en $a$. En $G_i(b)$, poniendo $j=i+h$, se tiene
$$
              0\le X_j-X_i\le b,\qquad 0\le Y_i-Y_j\le b.       \tag{4}
$$
Basta ensayar $j$ e $i$ en el máximo.

Fijemos $\delta>0$ chico según $h$ y pongamos $J_\pm=\lfloor\delta w_\pm\rfloor$. Aumentando $C_h$ y disminuyendo $c_h$ se tiene $J_+\ge1$ y $b\le J_+$. Para cada índice con el evento de (4) y $G_i(b)$, hacemos los siguientes cambios sólo en primeras longitudes.

* En el tableau de la izquierda, el aumento es cero hasta el nivel $i$. Se eligen sus $h$ incrementos sucesivos, en los niveles $i+1,\ldots,j$, en $[0,J_-]$.
* A derecha el aumento es cero hasta el nivel $m+1-j$ inclusive. Sus $h$ incrementos sucesivos se eligen en $[0,J_+]$ salvo el último, al llegar a la etiqueta $i$, que se elige en $[(h+3)J_+,(h+4)J_+]$.
* En cada tableau se prolonga el aumento final a todos los niveles posteriores.

Las elecciones son enteras e independientes como opciones de la transformación. Se conservan los entrelazamientos de [69, §2] al ser no negativo y no decreciente el aumento dentro de cada tableau. Denotemos por $S'_a$ las sumas $X_a+Y_a$ en la imagen y por $f$ el aumento en la derecha en la etiqueta $i$. Para $a\le i$ el aumento de la suma es $f$. Para $a>i$ el aumento es a lo sumo $f-3J_+$, pues $hJ_-\le hJ_+$. La suma original en $i$ estaba a distancia a lo sumo $b$ del máximo. Por tanto
$$
             i=\max\{a\in[l,r]:
                        S'_a\ge\max_{l\le d\le r}S'_d-b\}.       \tag{5}
$$
En particular no hace falta que el máximo se alcance sólo en $i$. Con $i$ recuperado, las longitudes originales $X_i,Y_j$ están intactas. Por (4) hay a lo sumo $(1+b)^{2h}$ posibilidades para las longitudes iniciales modificadas en los $h$ niveles de cada lado. Éstas y la imagen fijan los incrementos y también las dos prolongaciones constantes. La multiplicidad incluye tanto la configuración como el índice y la lista de elecciones.

Consideremos un lado de duración $u$, alfabeto de tamaño $d$, $w_0=\sqrt{u/d}$ y aumento final $e\le (2h+4)\delta w_0$. Denotemos por $z'$ la primera coordenada final de la imagen, incluida la escalera como en [69, (4)]. Si $e>0$, entonces $w_0\ge1$ para $\delta\le1$. Por [69, (4)] el cociente de la masa inicial por la de la imagen es a lo sumo
$$
     (z'/u)^e\le
       \exp\!\left( (4h+8)\delta
                     \frac{(z'-u)_+}{\sqrt{du}+d}\right).
$$
En efecto, el Vandermonde sólo aumenta y $w_0(\sqrt{du}+d)/u\le2$. Si $e=0$ se usa la cota uno, también para $u=0$. La esperanza en la ley original de tableaux del producto de ambos mayorantes evaluados en la variable de imagen está acotada por (2) y la independencia, eligiendo $(4h+8)\delta\le c$. Así, al sumar las masas iniciales con todas las opciones y acotar por las imágenes, se obtiene
$$
   (1+J_-)^h(1+J_+)^h\sum_i\Pr(G_i(b))
                               \le C^2(1+b)^{2h}.
$$
Como $1+J_\pm\ge c_\delta(1+w_\pm)$, queda (3). Si $w_->w_+$, se refleja todo el problema y se aplica el mismo argumento.

Una consecuencia para un solo tableau es, si $d>h$ y $0\le b\le c_h\sqrt{u/d}$,
$$
         \Pr\{L_d(u)-L_{d-h}'(u)\le b\}
                    \le C_h(1+b)^h(1+\sqrt{u/d})^{-h}.          \tag{6}
$$
El libre menor usa sólo las primeras o sólo las últimas $d-h$ filas. Aumentamos la primera longitud de los $h$ últimos niveles del tableau en el orden correspondiente, con incrementos enteros de cero a $\lfloor\delta\sqrt{u/d}\rfloor$. No hay índice por distinguir. La misma comparación de masas se usa con multiplicidad $(1+b)^h$, que corresponde a esos $h$ niveles. Este argumento también da (6) con cualquier $b\ge0$.
