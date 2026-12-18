# Control del perfil con una porción acotada del pasado

Sea $h(t,i)=h_i(t)+ri-jt$ la altura centrada a la pendiente de referencia en equilibrio estacionario ordinario, con una única ancla aditiva. Las constantes siguen siendo uniformes en compactos interiores. Para un corte determinista $t_*$ y un intervalo determinista $I$ de filas de longitud $L$ suficientemente grande, el fallo de
$$
                      \operatorname{osc}_I h(t_*,\cdot)\le b\sqrt L
$$
con $b\ge b_0$ se puede cubrir casi seguramente por sucesos $E_k$, $k\ge0$, tales que
$$
 \begin{gathered}
         s_k=2^k b^2 t_r(\sqrt L),\qquad
         E_k\in\sigma\{N_i\text{ en }[t_*-2s_k,t_*]:i\in\mathbb Z\},\\
                        \mathbb P(E_k)\le C_q(b2^k)^{-q}\qquad(q>0).
 \end{gathered}
 \tag{Pasado-acotado}
$$
La historia del equilibrio anterior a esa porción del pasado no hace falta para decidir $E_k$. Damos una construcción usando sólo rectas deterministas como comparadores.

## Velocidades y radios de las rectas

A edad $s_k$ iniciamos en las mismas marcas las dos rectas de alturas $-z_k^\pm i$ con
$$
            u_k=L^{-1/2}(b2^k)^{-\theta/2},\qquad z_k^\pm=r\pm u_k .
$$
Al comparar dos horizontes $s_k,2s_k$ usamos sus respectivos datos iniciales y la evolución ordinaria. Sea $B'=B_{s_k}(r)$, $R'=(B')^2$, $a=u_k B'$ y $A=w_{u_k}(r)/w_{1/B'}(r)$. Por (Reloj) y (Radios)
$$
      a\ge d(b2^k)^{\theta/2},\qquad A\ge d a^\alpha,\qquad
      s_k w_{u_k}(r)=A R'.
$$
Se aumentan $b_0$ y el umbral de $L$ para trabajar siempre en la ampliación compacta y con el reloj sin truncar. La distancia entre las velocidades de las rectas del mismo signo a niveles $k,k+1$ es al menos $d w_{u_k}(r)$. En efecto, el intervalo de precios entre ellas tiene longitud $(1-2^{-\theta/2})u_k$ y su parte central tiene masa comparable a $w_{u_k}(r)$ por (Radios) y comparación de centros. Vale el mismo minorante entre cada precio de nivel $k$ y el precio central.

Para todos esos precios $z$ incluido $r$,
$$
                     R_{2s_k}(z)\le C a^{-\alpha}A R' .
 \tag{Comparador-remoto}
$$
La restricción superior en $a$ usada para otros fines en los puentes es innecesaria aquí. En efecto, $w_{1/B'}(z)\le C a^{-\alpha} w_{u_k}(z)\le C' a^{-\alpha} w_{u_k}(r)$ por (Radios) e inclusión, pues $|z-r|\le u_k$ es pequeño. Para $b'=C_0 (a^{-\alpha}A)^{1/2}B'\ge B'$ con $C_0$ suficientemente grande,
$$
         2s_k w_{1/b'}(z)\le (b')^2
$$
y basta invertir el reloj.


## Encerrar los incrementos

Consideremos el elegido inferior hacia cada sitio de $I$ desde la recta de precio $z$ inicializada a edad $s_k$ o $2s_k$ según corresponda. El soporte inicial es infinito, pero los conos son finitos y valen la elección consistente y el orden en el destino. Hacia cada uno de los dos destinos extremos, para toda la duración $s$ de esa recta, el premio centrado a precio $z$ tiene la ley de $W_s(z)-s v(z)$ por traslación. Por (Tránsito-propio) y (Celda) en ese precio, con fallo $\le C_p H^{-p}$, $H\ge1$, toda la trayectoria está a distancia a lo sumo $C H R_s(z)$ de la característica hacia ese destino. Esta estimación es válida en el corte intermedio del horizonte largo. No se supone que una recta ya evolucionada sea un equilibrio.

Por (Comparador-remoto), tomando $H$ igual a un múltiplo pequeño de $a^\alpha$, cada una de las dos posiciones extremas a edad $s_k$ está a menos de una fracción prefijada pequeña de $A R'$ de su centro predicho. La misma cota vale para el verdadero equilibrio a precio $r$ por (Tránsito-propio). El costo de cada fallo es $\le C_q(b2^k)^{-q}$ a orden arbitrario. La separación predicha entre dos precios a comparar es $\ge d A R'$ antes de permitir que los destinos varíen, y $L\le R'$ con $A$ grande. Por orden en cada familia, salvo ese mismo costo, **todas** las posiciones a edad $s_k$ de la pendiente mayor quedan a la izquierda de todas las de la menor.

Para dos sitios $i<j_1$ de $I$, el incremento final desde $i$ hasta $j_1$ es entonces menor o igual para la pendiente mayor que para la menor. En efecto, tomamos el elegido hacia $j_1$ para la pendiente mayor y hacia $i$ para la menor. En el tramo desde edad $s_k$ al presente se encuentran. Intercambiamos las colas después del encuentro, conservando la suma de premios y las dos contribuciones anteriores al tramo, aunque los horizontes de inicio no coincidan. La suma de los valores óptimos con los destinos permutados sólo puede ser mayor. El orden de los incrementos persiste al usar el mismo centrado de precio $r$.

En $E_k$ incluimos los fallos de orden a edad $s_k$ entre las rectas de niveles $k,k+1$ para cualquiera de los dos signos. Usan sólo el intervalo indicado en (Pasado-acotado). Los fallos al comparar el nivel $k$ con el equilibrio verdadero **no** se incluyen en $E_k$. Como sus probabilidades son sumables, casi seguramente la comparación con el equilibrio vale para todo $k$ suficientemente grande. Si no hay fallos de orden entre rectas, los intervalos de incrementos que dan los dos signos se encajan, pues $u_k$ decrece. Así los incrementos del equilibrio verdadero en $I$ están entre los de las dos rectas del nivel cero.


## El primer horizonte

En $E_0$ agregamos la excepción a la oscilación $\le b\sqrt L$ de cada una de estas dos salidas de recta, centradas a $r$. Para $z=z_0^\pm$ se tiene $t_z(\sqrt L)\asymp t_r(\sqrt L)$ por inclusión y (Radios), pues $|z-r|\le L^{-1/2}$. En particular
$$
       \sqrt L\le B_{s_0}(z)\le C b^{2\Theta}\sqrt L
$$
por (Reloj) y $b$ suficientemente grande. La salida anclada al plano $-zi+s_0 v(z)$ es exactamente el premio máximo centrado con origen libre a ese precio. Para **todos** los destinos de $I$ simultáneamente su parte positiva está controlada en cada norma $p$ por $C_p B_{s_0}(z)$ por (Exceso-total), pues $I$ entra en un radio propio. Para la parte negativa se compara desde una sola fila de entrada, la más cercana a la característica hacia el centro del intervalo. Por (Puentes) esto da la misma cota en acceso total, con fallo de acceso $\le C e^{-d s_0}$, que descontamos como evento aparte. El cambio de centrado cuesta a lo sumo $u_0 L\le\sqrt L$ en oscilación. Como $2\Theta<1$, Markov a orden suficientemente grande da probabilidad $\le C_q b^{-q}$ a esta excepción, incluido el fallo de acceso. Las dos oscilaciones a nivel cero acotan todos los incrementos reales por el encaje. Esto prueba (Pasado-acotado).

