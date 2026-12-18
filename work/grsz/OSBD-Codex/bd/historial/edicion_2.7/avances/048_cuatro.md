# 048 · Módulo simultáneo de espacio y tiempo en los dos extremos

14 de diciembre de 2026, versión 1. BD lateral bilateral, tasa uno, un mismo conjunto de relojes ordinarios en la recta. Insumos en 001 v2 §§1–2, 002 v2 §4, 033 v2 §1, 037 v1 §§1–3 y 047 v1 §§1–5. La partición simultánea desarrolla la adenda C.2 del dictamen de 043. Tanto los dos sitios como los dos tiempos de una lectura podrán variar en una misma caja después de observar el ambiente.

## 1. Resultado a escala de tiempo proporcional

Tomemos las hipótesis, los parámetros $r,c,T,\alpha,B,h,\delta,Q,D$ y los exponentes $\theta,\beta$ de 047 §1. Fijemos $x_0,y_0$ enteros con $|y_0-x_0-cT|\le1$. Para $P=(s,t,i,j)$ pongamos
$$
 \begin{aligned}
   X&=x_0+\lfloor cs\rfloor+i,\qquad
   Y=y_0-\lfloor ct\rfloor+j,\\
   V(P)&=H^+_{s,T-t}(X,Y)-(T-s-t)v(r)+r(Y-X).
 \end{aligned}
$$
La semilla vale cero en $X$ y $-\infty$ en los demás sitios. Sólo se recorta el premio a cero al leer y se usan las marcas en $(s,T-t]$. Sea $\mathcal D$ el conjunto de puntos
$$
    0\le s,t\le T/8,\qquad i,j\in\mathbb Z,\qquad
                                      |i|,|j|\le\epsilon_1 Q .
$$
Para $P,P'$ en él definamos
$$
      d_t(P,P')=(|s-s'|+|t-t'|+1)/T,\qquad
      d_x(P,P')=(|i-i'|+|j-j'|)/Q.
$$
Hay una constante uniforme $\epsilon_1>0$ tal que para $0<\gamma<\beta$, $0<\zeta<1/2$, $m\ge1$ fijos,
$$
 \left\|\sup_{P\in\mathcal D}|V(P)|\right\|_m+
 \left\|\sup_{P,P'\in\mathcal D}
       \frac{|V(P)-V(P')|}{d_t(P,P')^\gamma+d_x(P,P')^\zeta}
                                      \right\|_m
                          \le C_{m,\gamma,\zeta} B .
 \tag{289}
$$
También hay acceso simultáneo en toda la caja salvo probabilidad $\le C e^{-a T}$. Si $D$ está acotado se admite $\gamma<\theta$ en lugar del primer rango. En Lebesgue casi toda pendiente interior, el resultado sin piso inferior adicional usa $B=C(r)T^{1/3}\ell(T)^2$, $\gamma<1/4$ y el ancho $Q$ de 047. Siempre $Q\le B/h$. Bajo contacto superior e inferior cuadrático $Q$ es comparable con $T^{2/3}\ell(T)$ y se admite $\gamma<1/3$.

## 2. Un incremento por vez

En todo el recinto se tiene $T-s-t\in[3T/4,T]$ y
$$
      |Y-X-c(T-s-t)|\le 3+2\epsilon_1 Q .
$$
Se puede dejar un margen de cuatro unidades adicionales en ambos intervalos espaciales. Por la comparabilidad de escalas de 047 §1 basta tomar $\epsilon_1$ pequeña para aplicar (283) y para que dos lecturas que cambian sólo una coordenada espacial quepan en una misma caja de (214) a la duración correspondiente. Para esta última aplicación se puede elegir el centro con el mismo extremo fijo y el otro a desplazamiento redondeado de la dirección.

Si sólo se cambia $t$, por (283) en sentido directo, con $u=|t-t'|$ y redondeo de error menor que uno,
$$
          \|V(P)-V(P')\|_m\le C_m B((1+u)/T)^\beta .
 \tag{290}
$$
Para $s$ usamos la orientación traspuesta y el desplazamiento con el signo opuesto. En ambos casos los centros se cancelan exactamente al restar los $V$. Para cada coordenada espacial con diferencia $n$ de índices usamos (214), obteniendo $C_m B\sqrt{n/Q}$, y si $n\le4$ también $C_m$ por la primera cota de (214). Si $D$ está acotado se sigue la misma prueba cambiando $\beta$ por $\theta$ en (290).

## 3. Una malla con distintas escalas en los ejes

En cada eje temporal tomemos una grilla de $\lceil T/8\rceil$ pasos iguales en $[0,T/8]$. En cada eje espacial tomemos todos los índices del intervalo ampliado de §2. Escribamos los cuatro lados como índices $0,\ldots,n_e$, normalizando sus longitudes a uno. Las distancias normalizadas en tiempo son comparables con las diferencias de tiempos divididas por $T$ y en espacio con las diferencias de índices divididas por $Q$. En la malla, si una coordenada temporal cambia, su diferencia es al menos $1/2$ para $T$ grande.

Para explicitar la suma de escalas tomemos $\gamma<\gamma'<\beta$ y $\zeta<\zeta'<1/2$, y sea $a_e=\gamma'$ en las dos coordenadas temporales y $a_e=\zeta'$ en las espaciales. En el nivel entero $l\ge0$ usamos en cada lado las posiciones
$$
           \left\lfloor k n_e /2^{j_e(l)}\right\rfloor ,
             \quad 0\le k\le 2^{j_e(l)},\qquad
 j_e(l)=\min\{\lfloor l/a_e\rfloor,\lceil\log_2 n_e\rceil\}.
$$
Las posiciones son anidadas y se quitan las repeticiones. Al llegar al segundo índice del mínimo se ha completado el lado. Consideremos en cada nivel las aristas entre vecinos de una coordenada que aún no se había completado en el nivel anterior, incluyendo todas en el nivel cero. Las longitudes normalizadas de esas aristas son $\le C 2^{-l/a_e}$. Para el nivel en que el lado se completa se usa que $j_e$ aumenta en a lo sumo $\lceil 1/a_e\rceil$ en un paso. El número de aristas es $\le C 2^{l\sum_e 1/a_e}$. Por §2 el máximo $M_l$ de sus oscilaciones, cero para colección vacía, satisface
$$
       \|M_l\|_q\le C_q B\,2^{-l(\kappa-q^{-1}\sum_e 1/a_e)},
                 \qquad \kappa=\min(\beta/\gamma',1/(2\zeta'))>1 .
$$
Elijamos $q\ge m$ tan grande que $\kappa-q^{-1}\sum 1/a_e>1$. Así $\|\sum_l 2^l M_l\|_q\le C_q B$.

Dos puntos distintos de la malla con diferencias normalizadas $d_e$ tienen $\max_e d_e^{a_e}$ entre $2^{-l-1}$ y $2^{-l}$ para algún $l\ge0$. Se proyectan por redondeo inferior en el nivel $\max(l-3,0)$. Si un lado estaba completo en un nivel anterior, los índices en él coinciden, pues el paso mínimo $1/n_e$ supera $2^{-l/a_e}$. En los otros lados se conectan las proyecciones por un número acotado de aristas, ya que el paso mínimo antes de completar es al menos la mitad del paso medio y en el nivel de completado rige la cota de salto de $j_e$. En cada refinamiento posterior un punto proyectado cambia por un número acotado de aristas del nuevo nivel, por la misma cota de salto. La oscilación es a lo sumo $C 2^{-l}\sum_k 2^k M_k$. Esto da en la grilla el cociente buscado incluso con $\gamma',\zeta'$.

## 4. Marcas en tiempos elegidos

Dentro de cada celda temporal de los dos tiempos, fijadas las posiciones $X,Y$ de una lectura concreta, por espera el premio está entre los premios con esas posiciones de las esquinas de mayor y menor duración. La comparación incluye el recorte y no necesita continuidad de los relojes en el instante elegido. En cada esquina se representan las mismas posiciones cambiando los índices espaciales a lo sumo en uno. En consecuencia para la oscilación de $V$ en una celda con $i,j$ fijos basta el máximo de una cantidad acotada de diferencias de esquina respecto de una esquina de referencia, con cambios de índices a lo sumo en uno, más un coste acotado de centro. También para el acceso basta la esquina de menor duración. La unión sobre las $O(T^2 Q^2)$ posiciones de referencia, celdas y vecinos da la afirmación de acceso por (10).

Por (290) y la cota espacial para vecinos, cada mayorante de oscilación tiene norma $q$ a lo sumo $C_q (1+B T^{-\beta})$. Como $Q\le T$ y $B T^{-\beta}\ge1$ a $T$ grande, el máximo cuesta $\le C_q B T^{4/q-\beta}$. Al dividir se paga a lo sumo $T^\gamma$. Basta aumentar $q$ con $4/q<\beta-\gamma$. Al proyectar los tiempos a la grilla sin mover los índices, las distancias temporales normalizadas cambian a lo sumo en $2/T$. Se obtiene el segundo término de (289) por la estimación en la malla y la de oscilaciones. El primer término se deduce de ese módulo y (190) aplicado en el ancla. Los supremos son medibles por la partición en tiempos de marcas y redondeos en conos finitos, considerando los límites laterales necesarios.

## 5. Qué se obtiene al interpolar

Si en cada lado se parametrizan los índices de la grilla entre cero y uno y se interpola linealmente en cada una de las cuatro variables, las leyes de los campos de valores $V/B$ interpolados son ajustadas para la norma uniforme en el cubo de dimensión cuatro. En efecto, la prueba de §3 da un módulo de Hölder sin término de malla en los nodos, con normas de todos los órdenes, y ese módulo se conserva salvo un factor fijo en la interpolación. En una celda basta la proporcionalidad al incremento dentro del lado, y para distancias mayores se insertan los nodos extremos de los intervalos completos. La cota en el ancla y el criterio de compacidad de Arzelà y Ascoli dan el ajuste. La sustitución de los tiempos reales por la interpolación temporal a índices espaciales fijos produce error normalizado que tiende a cero en toda norma fija por §4. No se deduce que un límite sea no degenerado ni se identifica su ley.
