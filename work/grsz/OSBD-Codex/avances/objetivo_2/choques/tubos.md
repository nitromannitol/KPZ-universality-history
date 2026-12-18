# Salidas simultáneas de los dos orígenes

## 1. Los observables

Conservamos los datos y el acoplamiento de [ventanas](ventanas.md). Usamos el índice $s\in\{+,-\}$ como signo, también de la pendiente y de su escala. Escribamos
$$
 \begin{gathered}
      H_+(t)=Y(t)+V(t)/2,\qquad H_-(t)=Y(t)-V(t)/2,\\
      O_s(t)=A^s_{e_s t}(0),\qquad
      t_j(r)=u_j T+r w,\qquad |r|\le B ,\\
      E_{sj}(r)=\frac{H_s(t_j(r))-O_s(t_j(r))}{\sigma_s T^{1/3}} .
 \end{gathered}
$$
Por (AlturaChoque), $H_+(t)=A^+_{X(t)}(t)+D_{X(t)}(t)$ y $H_-(t)=A^-_{X(t)}(t)$. El signo en $E$ etiqueta los sumandos y usamos $H_s$ sólo en esta nota y las que siguen sobre el choque para esas combinaciones, sin denotar con él el premio entre dos puntas.

Para cada perfil $\eta^{sj}$ de (BloquesOrigen) tomamos la evolución estacionaria ordinaria de esas pendientes a futuro, de alturas centradas $A^{sj}$, con ancla inicial determinista en cero. En una realización simultánea las $2m$ evoluciones son independientes entre sí e independientes de los dos brownianos $\mathcal B_\pm$ de (BloquesOrigen). Definimos
$$
  F_{sj}(r)=
       \frac{A^{sj}_{z_{sj}+c_s u_jT+e_s r w}(u_jT)
                       - A^{sj}_{z_{sj}+e_s r w}(0)}
                        {\sigma_s T^{1/3}}.
 \tag{CopiasCorrientes}
$$
Se usa interpolación espacial. Para cada $j,s$ y $|r|\le B$ determinista,
$$
             \mathbb P\{|E_{sj}(r)-F_{sj}(r)|>R^{-g}\}\le C R^{-g}
 \tag{HastaCorte}
$$
con algún $g>0$ uniforme en los parámetros de [ventanas](ventanas.md). Será importante que se usa el mismo acoplamiento para todos los $r$. La estimación en este punto es por consulta.

## 2. Cómo elegir los relojes

Sobre la construcción de entradas independiente de todo reloj futuro tomemos los relojes frescos del par bajo $\Pi_I$. Hacemos coincidir los relojes de la copia $sj$ con ellos en el tubo
$$
    \mathcal U_{sj}=\{(i,v):0<v\le t_j^*,\
                   |i-z_{sj}-c_s v|\le 2L T^{2/3}\},\qquad
                    t_j^*=(u_j-\epsilon)T .
$$
Los tubos son disjuntos para $R$ grande. Con un mismo signo las rectas son paralelas con separación $\ge c_a M$. Con signos opuestos a un tiempo $v$ en ambos, el centro positivo queda a la izquierda de $bv$ a distancia $d_+(u_jT-v)\ge c\epsilon M$ y el negativo a la derecha a distancia al menos $c\epsilon M$ también. Esto domina el radio. Por tanto se completa cada copia fuera del tubo con relojes nuevos independientes, obteniendo las independencias declaradas antes de (CopiasCorrientes). Cada copia es ordinaria, incluso en los sitios donde aún no sabemos si coincidirán sus datos con los del proceso de la unidad.

## 3. Transporte en un tramo corto final

En (VolverChoque) de [seguir](seguir.md) se puede cambiar el tiempo inicial de la comparación a un tiempo determinista $a_0\ge0$ manteniendo el sesgo en **tiempo cero**. En efecto se promedia igualmente la ubicación de la unidad a tiempo cero sobre $\lceil t^{2/3}\rceil$ sitios, donde $t$ es la duración de comparación. La traslación conjunta de todo el proceso para centrar allí la unidad inicial traslada por el mismo número de filas ambos sitios deterministas de la comparación. En la ley ordinaria antes de ponderar, a tiempo $a_0$ hay estacionariedad y los relojes posteriores son frescos. La prueba del promedio, incluyendo las dos oscilaciones y la segunda norma del peso de tiempo cero, se mantiene. Vale también con interpolación del argumento final. Tras aplicar la cota en los dos sitios vecinos, en el extremo inicial los distintos redondeos distan a lo sumo dos filas. Se usa (VentanaChoque) con radio $3\lceil t^{2/3}\rceil$ para absorberlos por el mismo precio. Por tanto
$$
    \|A^s_i(a_0+t)-A^s_{i-c_s t}(a_0)\|_p\le C_p t^{1/3}
 \tag{VolverDesde}
$$
en todo $i$ real determinista, para $t\ge1$, $\delta^3 t\ge1$. En la ley ordinaria de las copias se tiene esa cota sin la restricción de $\delta$.

Para $t=t_j(r)$, (AlturaChoque) y (MoverChoque) dan
$$
       \|H_s(t)-A^s_{bt}(t)\|_p\le C_{p,a,B}\, T^{1/3} R^{-1/12}.
$$
En efecto $\sqrt{r_*}$ de esa prueba es de orden $(T/\delta)^{1/4}=T^{1/3}R^{-1/12}$ y absorbe el costo del sitio de la unidad. Aplicamos (VolverDesde) a la duración $t-t_j^*$, comprendida entre $\epsilon T/2$ y $2\epsilon T$ pues $w/T=R^{-1/3}$. El punto en el corte es
$$
         i^*=bt-c_s(t-t_j^*)=z_{sj}+e_s r w+c_s t_j^* .
$$
Así, al reemplazar la altura dinámica en $E_{sj}$ por $A^s_{i^*}(t_j^*)$ se paga en unidades normalizadas a lo sumo $C_p(R^{-1/12}+\epsilon^{1/3})$ en norma $p$. En la copia de (CopiasCorrientes), el mismo reemplazo con $A^{sj}_{i^*}(t_j^*)$ tiene costo $C_p\epsilon^{1/3}$ por la cota ordinaria.

## 4. Igualdad en el corte

En el evento de (BloquesOrigen), los incrementos iniciales de ambos perfiles coinciden en las filas a distancia $\le 3LT^{2/3}$ de $z_{sj}$. El punto donde se resta el valor inicial en las dos lecturas es el mismo, $e_s t=z_{sj}+e_s r w$, dentro de esa ventana por $|e_s r w|\le C_B T^{2/3}$. Afirmamos que los dos óptimos hacia cada uno de los dos enteros vecinos de $i^*$, en el sistema de la unidad y en la copia, pueden tomarse dentro del tubo y con origen dentro de la ventana de igualdad, salvo costo $\le C_q L^{-q}$ para todo $q$ fijo. Usamos costos marginales, sin condicionar en el acierto inicial.

En la copia basta (TubM) de [G, §12.1](../../../notas/G/OSBD_RepQ_mejora_polinomica.md) con duración comparable a $T$ y radio $L T^{2/3}/2$, pues el desplazamiento del destino respecto de la recta central es a lo sumo $C_B T^{2/3}+1$. Para la ley de la unidad promediamos de nuevo su ubicación al comienzo en un bloque de $\lceil T^{2/3}\rceil$ filas, con norma dos del peso acotada. En la ley ordinaria basta que los caminos hacia los dos extremos del intervalo de sitios trasladados se confinen a ese radio de sus propias rectas. Por orden se tienen caminos confinados para todos los puntos intermedios, al costo añadido de la longitud del intervalo, que se absorbe en el radio disponible. Tras la traslación de vuelta se sigue dentro del tubo y dentro de la ventana inicial. Se aplica (TubM) a los dos extremos, y Cauchy–Schwarz con potencia doble. Los márgenes incluyen las filas vecinas de las marcas.

En éxito los precios desde el valor de anclaje inicial hasta el destino de corte coinciden. En efecto se evalúa el óptimo confinado de cada muestra en la otra, con las mismas marcas y los mismos incrementos iniciales. Se interpola en las dos puntas. Por las dos comparaciones de §3, Markov, la potencia de (BloquesOrigen) y el costo de confinamiento se obtiene (HastaCorte). El paso por un corte anterior en $\epsilon T$ es el que permite la independencia conjunta de las dos copias cuyas rectas terminarían en el mismo sitio.
