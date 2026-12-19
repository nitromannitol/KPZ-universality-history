# Coincidencia exacta de saltos en listas de ventanas

## 1. Medidas de las dos leyes

Trabajamos en el acoplamiento de [proceso](proceso.md), bajo (CU) en un compacto interior, con $S=S_T=\exp(\xi_*(\log T)^{1/40})$ para $T$ grande. En particular se usa el mismo paisaje para todos los tamaños, con los cambios de escala indicados en [semillas remotas](../campo/lejos.md). Para $Y=V^T$ crudo o $V^{(T)}$ y $\xi<\eta$ escribimos
$$
        D^Y_{\xi,\eta}(y,t)=Y_\eta(y,t)-Y_\xi(y,t),\qquad
        \mathcal M^Y_{\xi,\eta}(t)=d_y D^Y_{\xi,\eta}(\cdot,t).
$$
La convención es de continuidad a derecha en la variable de espacio en OSBD, por el piso en la lectura de filas, y a derecha en el índice $\xi$ en ambas leyes. Se permite tomar límites laterales en el índice en las dos definiciones, incluyendo el intervalo de una sola dirección excepcional entre su límite izquierdo y su valor derecho. Como la pendiente física decrece al crecer $\xi$, son medidas positivas. Para el paisaje se usa el paso del orden por (Bilateral) de [direcciones](../paisaje/direcciones.md), la continuidad en espacio y tiempo y los límites laterales. La masa de $(x,y]$ es el incremento entre $x,y$. En los sitios discretos es la masa original dividida por $\sigma T^{1/3}$.

Un salto visible en la ventana $(x,y]$ a tiempo $t$ es un salto del escalar $Y_\xi(y,t)-Y_\xi(x,t)$ como función de $\xi$. Su tamaño en estas unidades es la masa de esa ventana en el salto. A tiempo fijo, en cada intervalo de índices compacto admisible hay sólo una cantidad finita de tales saltos y la función es escalonada. Véanse [proceso del tomo II](../paisaje/proceso.md) y la estacionariedad del perfil reanclado en cualquier tiempo de [direcciones](../paisaje/direcciones.md).

## 2. Número de saltos visibles muy pequeños

Tomemos $W=(x,y]$ determinista, $w=y-x$, un tiempo determinista y un intervalo determinista de índices de longitud $l$, con las pendientes físicas en el compacto ampliado. Sea $N(s)$ la cantidad de saltos visibles de tamaño en $(0,s]$ en esa ventana. Para $w\ge 2/(\tau T^{2/3})$ y $0<b\le1$ dado por [pequeña masa](pequena.md) se tiene
$$
    \mathbb E N(s)\le
    \begin{cases}
       C l \sqrt w \,(s/\sqrt w)^b,&Y=V^T,\\
       l s, &Y=V^{(T)}.
    \end{cases}
 \tag{VisiblesChicos}
$$
En la segunda línea se admite todo $w>0$. En efecto en la primera el número de filas es comparable a $\tau T^{2/3}w$ y la separación física de pendientes es $2\sigma l/(\tau T^{1/3})$. Se utiliza (PequenaPotencia) o (Numero) si el umbral relativo supera uno.

En la segunda, para un intervalo de índices de largo $h>0$ la masa de $W$ entre sus dos extremos tiene ley
$$
       2\left(\sup_{0\le u\le w}(B_0(u)+hu)-E_h\right)^+ ,
 \tag{MasaReferencia}
$$
con $B_0$ browniano estándar y $E_h$ independiente exponencial de parámetro $2h$. Es la representación de [horizonte §4](../paisaje/horizonte.md) con derivas separadas por $2h$ y origen en $x$. Condicionando en el supremo se paga $\le h s$ por una masa en $(0,s]$. Se suma en una subdivisión del intervalo y se usa Fatou al refinar, como en [pequeña masa §3](pequena.md).


## 3. Un único emparejamiento

Fijemos
$$
            0<\omega<\min(10^{-9},b/10^5),\qquad Q=S^\omega .
$$
Consideremos cualquier lista determinista de a lo sumo $Q^{20}$ ventanas a tiempos prefijados, con tiempos y extremos de módulos $\le Q$ y anchos $\ge Q^{-10}$. Para todo $T$ suficientemente grande, con fallo $\le C Q^{-10}$, se cumple lo siguiente. Con el mismo cambio global $\lambda_T$ de (HorizonteFuerte) de [proceso](proceso.md), para todas las ventanas de la lista y todos los índices $-Q\le\xi<\eta\le Q$,
$$
    \mathcal M^{V^T}_{\lambda_T(\xi),\lambda_T(\eta)}(t)(W)>0
       \quad\Longleftrightarrow\quad
    \mathcal M^{V^{(T)}}_{\xi,\eta}(t)(W)>0 .
 \tag{AtomoConTasa}
$$
Se admiten las convenciones laterales de §1, que se transportan por la biyección creciente. La diferencia en los valores de las masas es a lo sumo $4 S^{-1/160}$. En particular las dos listas de saltos visibles se corresponden exactamente tras ese único cambio de índice, en cada ventana y en cualquier intersección o unión de condiciones de visibilidad en ellas.

En efecto para ambas leyes pedimos que en $[-2Q,2Q]$ no haya saltos visibles en la lista de tamaños en $(0,S^{-1/300}]$. Por (VisiblesChicos) el costo es a lo sumo
$$
        C Q^{20}\big(Q^{3/2}S^{-b/300}+Q S^{-1/300}\big)
                                        \le C Q^{-10}.
$$
Usamos (HorizonteFuerte) con $U=T$ incluyendo la cota uniforme de precios, también válida por límites laterales. El error de las cuatro evaluaciones es menor que $S^{-1/300}$ y $\lambda_T([-Q,Q])\subset[-2Q,2Q]$. Si una masa es positiva debe contener un salto visible por el carácter escalonado. Esto da el resultado, sin imponer separación adicional entre las fechas de los saltos.

Podemos fijar también una lista determinista de a lo sumo $Q^{20}$ extremos de índice en $[-Q,Q]$ y pedir (AtomoConTasa) para pares de esos extremos **sin cambiarlos**. En OSBD la probabilidad de que haya un salto visible en alguna de las ventanas a distancia $\le S^{-1/25}$ de uno de esos extremos es $\le C Q^{40+1/2} S^{-1/25}$ por (Numero). Esto permite mantener tanto la equivalencia como la cota sobre la masa, pues en cada ventana la función escalar queda constante hasta la imagen del extremo. Se mantiene el mismo orden de fallo.

## 4. Intensidad y momentos de la cuenta

Para una ventana e intervalo de índices con extremos prefijados en un compacto fijo, las cuentas de saltos de las dos leyes quedan iguales salvo probabilidad $\le C Q^{-10}$, con las fechas correspondientes a distancia $\le S^{-1/25}$. Para $0<v<d$ de (MomentosSaltos) se tiene en ambas leyes
$$
            \|N_{\rm total}\|_{1+v}\le C_v(1+l\sqrt w).
$$
En OSBD el número de filas se toma con los redondeos y para esta fórmula pedimos $w\ge 2/(\tau T^{2/3})$. Basta dividir en $O(1+l\sqrt w)$ intervalos con $z\le1$ y usar (Numero), (MomentosSaltos) y Minkowski. En la referencia se usa (Intensidad) y (CambioG) de [proceso del tomo II](../paisaje/proceso.md). Para $l\sqrt w\le1$ la media del exceso sobre uno es
$$
     2\sqrt{2/\pi}\,l\sqrt w-(1-S_{\rm esp}(l^2w))=O(l^2 w),
$$
donde $S_{\rm esp}$ es la cola de (Cola) de [horizonte](../paisaje/horizonte.md). La suma por capas de [pequeña masa §3](pequena.md) da el momento con $v<1$ y luego se divide el intervalo.

En particular para alguna constante $e>0$, para extremos fijos en un compacto y $w\ge Q^{-10}$, se tiene
$$
       \left|\mathbb E N_{\rm total}^{\,T}
                   -2\sqrt{2/\pi}\,l\sqrt w\right|
                                               \le C S^{-e} .
 \tag{IntensidadConTasa}
$$
Se usa Hölder en el fallo con $e=10\omega v/(1+v)$. La misma estimación en esperanza vale para la distancia acotada Lipschitz entre las dos medidas de conteo en el acoplamiento. Se puede marcar cada fecha con la masa de su salto, usando la distancia suma de la fecha y la masa. En el éxito basta sumar el error de fecha y el de masa por cada punto. La intensidad límite se refiere a pendientes de salto distintas, sin ponderar por sus masas.


## 5. La ley de la marca de un salto visible

En la referencia guardamos la marca completa, la función de crecimiento del salto desde $x$ hasta $x+u$, $0\le u\le w$. Se escribe $J_\theta(u)$ para el salto en el índice $\theta$ del escalar $Y_\xi(x+u,t)-Y_\xi(x,t)$ como función de $\xi$. En un intervalo de índices $I$ de largo $l>0$, para toda función de prueba continua acotada $f$ en $I\times C[0,w]$ con $I$ cerrado, la medida de intensidad marcada es
$$
 \begin{aligned}
     \mathbb E\sum_{\theta\in I:\ J_\theta(w)>0} f(\theta,J_\theta)
      &=2\int_I \mathbb E\!\int_0^{M(w)}
              f\big(\theta,2(M(\cdot)-q)^+\big)\,dq\,d\theta,\\
      M(u)&=\sup_{0\le v\le u} B_0(v) .
 \end{aligned}
 \tag{Marca}
$$
En efecto, al partir el intervalo en piezas de ancho $h$, a cada una con incremento positivo del escalar en $w$ se le asigna el incremento completo como función de $u$ y la punta izquierda como fecha. Por positividad sobre todos los subintervalos espaciales, si un trozo no tiene salto en $w$ tampoco lo tiene en ningún $u$. Para una partición suficientemente fina cada incremento no nulo corresponde a un solo salto. La suma está dominada por la cuenta integrable multiplicada por $\|f\|_\infty$. Para el cálculo de su esperanza se usa (MasaReferencia) como proceso, sustituyendo $w$ por $u$ en el supremo y manteniendo el mismo exponencial. Integrar esa variable y dividir por $h$ da una integral con peso $2e^{-2h q}$ hasta $\sup_{0\le v\le w}(B_0(v)+hv)$. Cuando $h\downarrow0$ hay convergencia uniforme del máximo en $u$. Se aplica convergencia dominada también para las fechas de partición que tienden a cada punto de $I$, por la integrabilidad de $M(w)+w$. Así se obtiene (Marca).

En particular la intensidad en fecha y masa $s>0$ tiene densidad
$$
                        2\Phi\!\left(-\frac{s}{2\sqrt w}\right)
                                                   \,d\theta\,ds,
$$
por la ley del máximo browniano. Ésta es la densidad **antes** de dividir por la cuenta media. La integral de su primer momento en masa por unidad de índice es $2w$, consistente con la deriva. En la probabilidad obtenida al normalizar la esperanza de la suma, la fecha es uniforme e independiente de la marca. Para simular esta última se sesga el browniano por $M(w)/\mathbb E M(w)$ y dado el camino se toma $q$ uniforme en $[0,M(w)]$.

En OSBD se puede tomar la marca cruda como función escalonada del espacio. En el emparejamiento de §3, al usar también (HorizonteFuerte), la distancia uniforme por marca es $\le4 S^{-1/160}$ en todo $[0,w]$ por las dos evaluaciones espaciales y los dos lados del índice. Para obtener marcas en $C[0,w]$ se pueden interpolar los valores crudos en los nodos de cambio de fila y en los dos extremos. Para el error de interpolación del paisaje se usa que a tiempo fijo cada salto en $I$ tiene incrementos espaciales no negativos dominados en cada intervalo por el incremento de la diferencia entre los dos perfiles extremos de $I$. Ambos son marginalmente brownianos con deriva acotada en compactos. Por reflexión y unión sobre las celdas de la red su oscilación en cada celda es $\le T^{-1/4}$ salvo costo $\le C_p T^{-p}$ para todo $p$. Por tanto se mantiene la cota de §4 en distancia acotada Lipschitz para la intensidad de las marcas completas, con distancia uniforme en el factor funcional. Esto vale también para las probabilidades normalizadas si $l,w$ están separados de cero en compactos.

