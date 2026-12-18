# 018 · Extinción uniforme de modificaciones finitas

14 de diciembre de 2026, versión 1. BD lateral clásico con el equilibrio minimizante de 016 v1 a una pendiente $r$ en un compacto interior $K$. Muestreo ordinario, misma evolución desde el corte para todas las entradas. Se usan 001 v2 §1, 004 v1 §4, 007 v2 §3 y 016 v1 §§1–5. El control de la cola de energía y la variación de las respuestas se inspiran en las adendas A y B de la revisión de 016. Para la adenda C se da un argumento más fuerte, comprimiendo el pasado en vez de aumentar las marcas del futuro. La compresión se inspira en la prueba de avances/objetivo_2/forma/dos_bloques.md §1 de la carpeta superior, copia del 14 de diciembre.

## 1. Cola de energía y tasas

Retenemos $p_i^y$, $S(t)=\sup_y p_0^y(t)$, $E(t)$ y $\lambda(t)$ de 016. Sean $\eta,\xi$ dos copias inicialmente independientes de $\nu^r$, evolucionadas con los mismos relojes durante $s$. Entonces
$$
      \int_s^\infty E(u)\,du
             =\tfrac12\mathbb E|\eta_1(s)-\xi_1(s)|^2=:B(s).
 \tag{99}
$$
En efecto, la identidad de energía a horizonte finito de 016 §2 se refiere a la proyección del gradiente estacionario en las últimas marcas. Al crecer el horizonte se recupera todo el gradiente por la propiedad de factor de 007 §3 y la convergencia en segunda media, ya que el gradiente tiene todos los momentos por (24) y (39). La energía restante es la media de la varianza condicional, que se mide con las dos copias condicionalmente independientes. Por (39) y los momentos uniformes de orden tres, $B(s)\to0$ uniformemente en $K$. Se puede usar la uniformidad en direcciones de (39), pues las direcciones correspondientes quedan en un compacto interior.

La demostración de (89) con el promedio en $[t/2,t]$ da para $t\ge2$
$$
 \|S(t)\|_{3/2}\le C(B(t/2)/t)^{1/3},\qquad
 \lambda(t)\le C(B(t/2)/t)^{1/6}+Ce^{-dt}.
 \tag{100}
$$
Para la segunda cota se optimiza $1/R+CR\|S(t)\|_{3/2}$ en 016 §4, tomando entero superior o haciendo $R\to\infty$ si la norma se anula. El control de las aristas allí vale para todo $R$. Así se obtiene $\lambda(t)=o_K(t^{-1/6})$.

## 2. Variación de la respuesta

Sea $D_i^y(t)$ la ganancia bruta de la inserción de 016 y $M(t)=\sup_y D_0^y(t)$. Para $i$ fijo la función de $y$ es de soporte finito y todos sus conjuntos de supernivel positivo son intervalos enteros, incluyendo el vacío. En el alcance desde $i$, que es un intervalo porque se puede esperar en cada sitio alcanzado, se tiene
$$
 D_i^y(t)=(a_i-G_i(y))^+,\qquad
 G_i(y)=\max_k\{h_k(0)-h_i(0)+H(k,y)-H(i,y)\}.
$$
Aquí $a_i$ es la amplitud de la marca y $H=H_{0,t}$. Para $k<i$ la diferencia de núcleos es no creciente en $y$ por cruce. Si $k$ llega a $y+1$ y $i$ a $y$, el cruce asegura también que $k$ llega a $y$. Esto conserva el orden con $-\infty$. Para $k>i$ es no decreciente por reflexión. El término $k=i$ vale cero. Por tanto los subniveles de $G_i$ son intervalos. En el exterior de la zona accesible la respuesta se anula y se obtiene la afirmación.

En cada rama monótona la suma de potencias $q$ de las diferencias absolutas está acotada por la potencia $q$ del máximo, para $q\ge1$. Por traslación y Tonelli,
$$
    \mathbb E\sum_i|D_i^1(t)-D_i^0(t)|^q
      =\mathbb E\sum_y|D_0^{y+1}(t)-D_0^y(t)|^q
      \le 2\mathbb E M(t)^q ,
 \tag{101}
$$
con igualdad para $q=1$. En particular, por integridad, la probabilidad de que **algún** sitio de inserción en el corte pueda alterar el gradiente entre cero y uno a edad $t$ es a lo sumo $2\mathbb E M(t)$. Para $L_y=\sum_i D_i^y(t)$ se obtiene también $\mathbb E|L_y-L_0|\le 2|y|\mathbb E M(t)$ por telescopía.

## 3. Una compresión anterior al instante inicial

Construimos la entrada en cero a partir de una copia estacionaria en $-1$ y las marcas posteriores. Se fija el ancla de alturas en $-1$, de modo que cualquier constante común es irrelevante para las comparaciones. Trabajemos primero en una caja finita de sitios para la descripción de la transformación de los relojes. Para $\Lambda_0=\{i-1,i,i+1\}$, llamamos antecesoras en $(-1,0]$ a todas las marcas de una lista cronológica de sitios sucesivos a distancia a lo sumo uno cuya última marca esté en $\Lambda_0$. Se considera la unión de todas esas listas y se denota por $N$ la cantidad de marcas de la unión. Para $0<\delta\le1/2$ movemos simultáneamente los tiempos $u$ de las antecesoras a
$$
                 -1+(1-\delta)(u+1).
$$
Las otras marcas quedan en su lugar.

El orden relativo en cada pareja de marcas de sitios a distancia a lo sumo uno se conserva. Si se mueve la posterior, también se mueve la anterior por la definición de antecesor. Si se mueve sólo la anterior no hay inversión. De aquí se siguen tres hechos. Primero, las alturas al corte cero permanecen iguales, pues sólo se pueden intercambiar operadores que conmutan. Segundo, la familia de antecesoras se recupera exactamente en la configuración transformada mediante la misma regla de listas. Tercero, no hay marcas de $\Lambda_0$ en $(-\delta,0]$.

En una caja, restringida a $N\le n$, la medida imagen de la ley de Poisson está dominada por $(1-\delta)^{-n}$ veces la ley ordinaria. Se condiciona en los conteos por sitio. Las densidades en las listas ordenadas por sitio son constantes. Se parte según cuáles son las marcas antecesoras, la imagen identifica esa misma parte y el jacobiano es $(1-\delta)^N$. Las posibles igualdades de tiempos tienen medida nula. Esta cuenta no multiplica por el número de partes.

En la recta, $N$ tiene cola $\mathbb P(N>n)\le Ce^{-dn}$. En efecto, si una antecesora está a distancia mayor que $l$ de $\Lambda_0$, hay una lista de largo al menos $l$ del cono terminal de uno de los tres sitios en una unidad. En su complemento se acota $N$ por el conteo de Poisson en las $2l+3$ columnas de la banda. Tomando $l=\lfloor n/10\rfloor$ y aplicando la cota factorial de 001 y Chernoff se obtiene la cola. Por tanto la transformación se estabiliza al agotar cajas, casi seguramente. La dominación de medidas se extiende primero a cilindros de relojes por convergencia de las imágenes estabilizadas con su indicador $N\le n$, y después a la sigma-álgebra generada, por clase monótona. La conservación de alturas se verifica para cada destino por el cono finito, ya que las listas de marcas iguales o vecinas y su orden se han preservado. El perfil anclado en $-1$ y los relojes posteriores a cero se mantienen independientes de esta operación.

## 4. Perturbaciones de soporte finito

Sean $t\ge2$, $A>0$ y $m\ge1$ entero. Para un sitio fijo $i$ hay una cota uniforme, incluso en $m$,
$$
 \begin{aligned}
 &\mathbb P\{\exists y:\ h_i(0)+H_{0,t}(i,y)>h_y(t)-m\}\\
 &\hspace{18mm}\le C_A(2+t)^{-A}
             + e\, m!\big(C_A\log(2+t)\big)^m\lambda(t).
 \end{aligned}
 \tag{102}
$$
Tomemos $n=\lceil c_A\log(2+t)\rceil\ge1$ tal que la cola de $N$ sea a lo sumo el primer término y $\delta=1/(n+1)$. Después de la compresión en $N\le n$ agreguemos $m$ puntos uniformes independientes de la columna $i$ en $(-\delta,0]$. Bajo la ley comprimida, el único sitio que puede cambiar su altura al corte al agregar los puntos es $i$, ya que sus vecinos están en silencio. El aumento es $a_i+m-1\ge m$, con $a_i$ calculado originalmente en cero.

La ley imagen está dominada por $e\,m!\delta^{-m}$ veces la ley ordinaria. En efecto $(1-\delta)^{-n}\le e$ y en la dominación del §3 se puede restringir la ley de comparación al silencio de las tres columnas en ese intervalo. Se reemplaza entonces el evento de conteo cero en $i$ por el de conteo $m$ en el mismo intervalo, con cociente de probabilidades $m!\delta^{-m}$. Las posiciones condicionales tienen la ley uniforme ordenada. El evento de la izquierda de (102) implica en la imagen que para algún destino $y$ el único origen óptimo al corte es $i$. Todos sus competidores conservaron sus precios y el valor creció estrictamente. Por (88) y traslación, la probabilidad ordinaria de ese último evento es a lo sumo $\lambda(t)$. Queda demostrada (102).

Fijemos ahora un conjunto finito determinista $\Lambda$. En el corte cero permitamos simultáneamente todas las entradas que coinciden fuera de $\Lambda$ y en su interior sólo tienen la restricción de no superar la altura inicial más $m$. Se admite $-\infty$ en los sitios alterados. Si una de estas entradas produce una subida en algún destino, un origen modificado satisface la desigualdad estricta de (102). Si produce una bajada, todos los orígenes antes óptimos para ese destino están en $\Lambda$. También en ese caso uno de ellos satisface esa desigualdad. El evento de alguna diferencia es medible por comparación con las dos entradas extremas. Su probabilidad está acotada por $|\Lambda|$ veces el lado derecho de (102).

En el mismo espacio se puede definir el tiempo de extinción como el ínfimo de los tiempos de igualdad en toda la recta para ambas entradas extremas y la original. La igualdad se preserva para siempre por la evolución común. La cota anterior controla entonces la probabilidad de que el tiempo de extinción supere $t$. Para $m$ y $\Lambda$ fijos, ese tiempo es finito casi seguramente. Por intersección numerable esto vale simultáneamente para toda modificación finita, incluso escogida con conocimiento del ambiente. También para familias crecientes deterministas, si $|\Lambda|\le t^\alpha$, $m\le(\kappa+o(1))\log t/\log\log t$ y $\alpha+2\kappa<1/6$, la probabilidad de alguna diferencia a tiempo $t$ es
$$
                     O(t^{-1/6+\alpha+2\kappa+o(1)}).
 \tag{103}
$$
Se usó $m!\le m^m$ y (100). En (103) el conjunto de sitios permitido se fija antes del muestreo.

## 5. Una inserción sin truncar en la transformación

Para $m=1$ el cambio de altura en §4 coincide exactamente con la inserción en el corte. Así, el mismo argumento con el evento $M(t)>0$ da
$$
 \begin{aligned}
 \mathbb P(M(t)>0)&\le C_A(2+t)^{-A}+C_A\log(2+t)\lambda(t),\\
 \mathbb E M(t)^q&\le C_{q,A}\big((2+t)^{-A}
                     +\log^{q+1}(2+t)\lambda(t)\big),\qquad q\ge1.
 \end{aligned}
 \tag{104}
$$
En efecto, si el valor cambia en algún destino, su único origen ganador después de la inserción es la columna modificada. La segunda línea se obtiene con la primera para $A+q+1$ y la cola exponencial de $M(t)\le a_0$ bajo la ley original, separando a altura $C_{q,A}'\log(2+t)$. Esto mejora (90). Ninguna de estas cotas permite sumar sin pérdida sobre un sitio elegido por dos futuros observados desde un mismo pasado.

