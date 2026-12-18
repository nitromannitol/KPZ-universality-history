# El peso de un contacto domina una separación elegida

Supongamos (CU) y usemos las convenciones de [palabra marcada](palabra_marcada.md) y [contactos §1](contactos.md). Aquí el paso de una separación a un contacto es exacto y no cuesta la densidad de (Palabra).

En una losa finita con entrada entera cualquiera, considérese una marca real en $j=i+1$ que separa los óptimos elegidos a dos destinos ordenados $a<b$, en el sentido siguiente. Justo antes ambos caminos elegidos están en $i$. Justo después el dirigido a $a$ permanece en $i$ y el dirigido a $b$ está en $j$. Se elige la trayectoria inferior en empates. Se retira la marca real y se evalúan $I_{ab},B_{ab}$ en el ambiente sin ella, con arista $(i,j)$ en ese tiempo. Entonces
$$
        \boxed{\qquad B_{ab}\ge1,\qquad I_{ab}\ge1/2.\qquad}
 \tag{Borrar}
$$
El argumento también vale para dos terminales con precios enteros en un mismo corte siempre que se verifique la separación indicada y que un empate para el segundo destino prefiera el sitio $i$ a $j$.

En efecto sean $h$ las alturas sin centrar antes de la marca, $P,Q$ los premios futuros a los dos destinos y $F',G'$ los valores **con** ella. Entonces
$$
 h_i\ge h_j,\quad F'=h_i+P_i,\quad G'=1+h_i+Q_j,\quad
 P_i\ge1+P_j,\quad Q_i<1+Q_j .
$$
La primera desigualdad usa el predecesor elegido en la marca y la última el sitio elegido inmediatamente después. Se permiten $P_j,Q_i=-\infty$. Como los premios y las alturas de OSBD son enteros, $1+Q_j-Q_i\ge1$. Con $f=1+(h_{i-1}-h_i)^+$ la altura tras la prueba en $i$ es $h_i+f$. Los vectores de [contactos](contactos.md) en el ambiente sin la marca satisfacen
$$
         X_a=f,\quad d_a=0,\qquad
         X_b=(f-(1+Q_j-Q_i))^+\le f-1,\quad d_b=f-X_b .
$$
Basta usar que el vector $h^j$ de esa nota en los dos destinos es $(F',G')$. Así $B_{ab}=f-X_b$ e $I_{ab}=(f^2-X_b^2)/2$. Esto prueba (Borrar), incluida la igualdad $P_i=1+P_j$.


**Consecuencia de Mecke.** Sea $\mathcal C$ un conjunto determinista de aristas y tiempos de la losa, y para cada uno de sus puntos una prueba no negativa $U(i,t,\omega)$ en la configuración sin la marca. Sea $\omega\setminus j_t$ el ambiente que omite la marca de $j$ a tiempo $t$. Bajo relojes independientes de tasa uno,
$$
 \int \mathbb E\sum_{i:(i,t)\in\mathcal C} I_{ab}(i,t) U(i,t,\omega)\,dt
 \ \ge\ \frac12\,\mathbb E
        \sum_{\substack{(i,t)\in\mathcal C:\\
             j_t\ \mathrm{separa}}} U(i,t,\omega\setminus j_t).
 \tag{SeparacionInterior}
$$
Se aplica Mecke en $j=i+1$ y (Borrar) a cada término. La versión con $B_{ab}$ usa factor uno. El cálculo se puede condicionar en todos los relojes exteriores a una región determinista que contenga los sitios de inserción $j_t$ consultados, manteniendo cualquier entrada fijada antes de la losa y datos futuros exteriores. Para la ley ordinaria se toma un ancla anterior y se quita el horizonte como en (Palabra). Hacia dos destinos fijos de la misma realización, con el desempate indicado hay a lo sumo una separación por consistencia. En equilibrio bilateral existe casi seguramente por (DosOrigenes). En particular la integral de $I$ sobre un conjunto de aristas y tiempos es al menos la mitad de la probabilidad de que la separación caiga en él.

Esta dirección aprovecha la elección de predecesores. En [predicción del bit §11](../prediccion_bit.md) se contaba la desaparición de **todo** origen óptimo común, lo que imponía una desigualdad estricta adicional. Aquí basta reconocer la separación elegida.

