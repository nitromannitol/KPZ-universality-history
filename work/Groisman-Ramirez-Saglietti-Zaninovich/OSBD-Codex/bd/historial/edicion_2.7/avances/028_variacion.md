# 028 · Variación entre dos perfiles y atracción desde una recta

14 de diciembre de 2026, versión 2. BD lateral clásico a tasa uno en la recta, evolución común a partir de dos perfiles. Insumos de 001 v2 §§1 y 4, 007 v2 §3, 016 v1 §1, 018 v1 §2, 025 v2 y 027 v1. El control de la variación se aplica camino por camino. Las estimaciones de atracción son para el muestreo ordinario antes de los relojes, en una arista y una edad deterministas.

## 1. Variación con un número fijado de tramos

Para dos perfiles finitos en cada sitio, denotemos por $D_i(t)$ la diferencia de sus alturas, en el orden primero menos segundo. Dado un intervalo entero $I$ y un entero $k\ge1$, definimos
$$
        V_k(D,I)=\max_{x_0\le\cdots\le x_k,\ x_j\in I}
                    \sum_{j=1}^k|D_{x_j}-D_{x_{j-1}}|.
$$
En caja finita $I$ cerrada a entradas exteriores esta cantidad no aumenta bajo el acoplamiento. En efecto al sonar $i$ sólo cambia $D_i$, y su nuevo valor es una combinación convexa de los antiguos $D_l$ con $l$ igual a $i$ o vecino dentro de la caja. Esto se debe a que la diferencia de dos máximos de listas con los mismos pagos añadidos está entre el mínimo y el máximo de las diferencias. Para cada lista ordenada, el coste al sustituir el nuevo valor es a lo sumo el máximo de los costes al sustituirlo por uno de los antiguos valores permitidos. Se sustituyen a la vez todas las apariciones de $i$ por el mismo $l$. La lista sigue ordenada por tratarse de vecinos y permitir repeticiones. El nuevo máximo no excede el anterior.

En la recta para un intervalo final $[0,n]$ se puede usar cualquier caja inicial $I$ que contenga los conos retrospectivos de esos destinos hasta la edad $t$, sin que toquen la frontera. Las evoluciones internas coinciden en los destinos y así, simultáneamente para todo $k$,
$$
                 V_k(D(t),[0,n])\le V_k(D(0),I).
 \tag{159}
$$
Por 001 §1, para $I=[-n,2n]$, el fallo a $t$ fijo es exponencial en $n$ grande respecto de $t$. Basta una unión de conos. El tamaño de esa caja se usará sólo en un límite con $t$ fijo.

## 2. Basta la coalescencia de una entrada

Supongamos que la segunda entrada tiene ley de equilibrio minimizante a pendiente $r$ en un compacto interior. La primera puede ser arbitraria por el momento. Se eligen los antepasados mínimos de la segunda para todos los destinos al tiempo $t$. Dentro de cualquier intervalo de destinos con el mismo antepasado $x$, la diferencia $D_y(t)$ es el máximo en $i$ de
$$
            h_i^{(1)}(0)-h_x^{(2)}(0)
                        +H_{0,t}(i,y)-H_{0,t}(x,y).
$$
El máximo sobre $i\le x$ es no creciente y el de $i\ge x$ no decreciente en $y$ por Monge con accesos, como en 018 §2. Por tanto en ese intervalo la diferencia primero no crece y después no decrece, admitiendo tramos vacíos. Si $N_n$ es el número de aristas de cambio de antepasado de la segunda entrada entre cero y $n$, la variación total satisface
$$
       \sum_{i=1}^n |D_i(t)-D_{i-1}(t)|
               = V_{3N_n+2}(D(t),[0,n]),\qquad
                         \mathbb E N_n=n\lambda(t).
 \tag{160}
$$
Se han reservado hasta dos tramos por intervalo y uno por arista entre intervalos. Las repeticiones cubren las posiciones sobrantes y la desigualdad inversa es la triangular. No hace falta estimar el antepasado de la primera entrada.

## 3. Desigualdad de transferencia

Mantengamos la segunda entrada de ley $\nu^r$ como en §2. Sean los gradientes iniciales conjuntamente invariantes por traslación e independientes de los relojes futuros, ambos con algún momento $p>1$ y la misma media $r$. Supongamos para cada entero diádico $l\ge1$ que
$$
         \left\|(|D_l(0)-D_0(0)|-b l)^+\right\|_p\le U_l,
               \qquad b\ge0 .
$$
Escribimos $A_1(t)=\mathbb E|D_1(t)-D_0(t)|$. Entonces
$$
       A_1(t)\le C b+C_p\sum_{l=1,2,4,\ldots}
               \frac{U_l}{l}\min(1,l\lambda(t))^{1-1/p}.
 \tag{161}
$$
Si la serie de $U_l/l$ es infinita y $\lambda>0$, la fórmula se entiende como trivial. En la aplicación será finita. Para todo $t$ fijo se tiene $\lambda(t)>0$, por ejemplo por el silencio de las dos columnas terminales en esa duración.

En efecto, fijemos $t$ y sea $n$ diádico. Dividimos (160) por $n$ y tomamos esperanza. Por traslación el primer miembro dividido da $A_1(t)$ en media. El fallo de (159) con $I=[-n,2n]$ cuesta $o(1)$ por Hölder, pues el promedio de módulos a ese tiempo tiene norma $p$ acotada independientemente de $n$. Esto se obtiene del cono, las normas iniciales, independientes de los relojes, y la triangular en diferencias respecto de cada ancla local.

En el éxito usamos (159) con el número de tramos de (160). Los intervalos de aristas entre los puntos elegidos en $I$ son disjuntos y su longitud total no excede $3n$. Se descompone cada uno en diádicos de la malla del intervalo ampliado $[-n,3n]$ de longitud $4n$. El conteo a longitud $l$ tiene esperanza a lo sumo $C\min(n/l,1+n\lambda(t))$ por (160) y la propiedad de los dos bordes de 027 §1. El máximo sobre listas finitas admite un desempate medible. El término $bl$ suma a lo sumo $3bn$. Para los residuos aplicamos Hölder a todos los subintervalos posibles de esa longitud y sus indicadores de uso, sin ninguna independencia. Resulta
$$
 A_1(t)\le 3b+o(1)+C_p\sum_{l\le4n}
           (U_l/l)\min(1,l(\lambda(t)+1/n))^{1-1/p}
$$
con suma diádica. Se envía $n\to\infty$ por dominación en el caso no trivial. Queda probada (161).


## 4. Aplicaciones

La primera entrada puede ser la recta exacta de pendiente $r$, la redondeada con fase uniforme o cualquier entrada conjuntamente estacionaria en gradientes como en §3 que cumpla
$$
       \left\|\sum_{i=1}^l(\eta_i^{(1)}(0)-r)\right\|_p
               \le C\sqrt l\,\ell(l)^{3/2},\qquad p>2 .
$$
Para la redondeada se pide el acoplamiento invariante de 017 v2 §1, por ejemplo el producto. Con $b=2\Delta(d)/d$, por (155) se puede tomar $U_l=C\sqrt{l/d}\,\ell(l/d)^{3/2}$. Si $r\ne0$ y $d=d_r$ se puede tomar $b=0$. Sumando (161) como en (154), con $1-1/p>1/2$, se obtiene para estas entradas la misma cota (154) de la distancia a la entrada de equilibrio. Por (156), uniformemente en compactos de pendientes interiores separados de cero, y en cualquier compacto interior si $c_*>0$, se sigue
$$
  \mathbb E|\eta^{(1)}_0(t)-\eta^{(2)}_0(t)|
      +\big|\mathbb E f_0^{(1)}(t)-v(r)\big|
               \le C(1+t)^{-1/11}\ell(t)^{19/11}.
 \tag{162}
$$
Para la actividad se usa su dependencia Lipschitz en los dos gradientes y la traslación. La primera entrada sólo requiere una cota de momento de sus sumas iniciales, con constante uniforme para la versión uniforme de (162).

También se admite en los mismos compactos un orden $1/2<\chi<1$ en lugar de la raíz con logaritmo, si se dispone de un $p>1/\chi$. En efecto por (141) o (140) sin penalización, basta $U_l=C l^\chi$ y se obtiene
$$
               A_1(t)\le C\lambda(t)^{1-\chi}.
 \tag{163}
$$
Se impone asimismo $p>1$ y las hipótesis de invariancia e independencia de §3. El umbral para sumar las escalas pequeñas es $1-1/p>1-\chi$.

En la vertical sin hipótesis de cara, el coste de (154) sigue dependiendo de $\Delta(d)$. El argumento da convergencia tomando primero $t\to\infty$ a $d$ fijo, por (88), y luego $d\downarrow0$ por diferenciabilidad en cero. Para una primera entrada con cota $C l^\chi$ y $p>1/\chi$, se hace el mismo cálculo con la suma de los dos mayorantes $C l^\chi+C_p\sqrt{l/d}\,\ell(l/d)^{3/2}$, manteniendo $b=2\Delta(d)/d$. Esto no da aún una tasa de potencia uniforme en la vertical.
