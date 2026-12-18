# Dos bandas independientes y un ahorro en la característica

**Sin (CU), en compactos de $r<r_*$.** Usamos [módulo de velocidad](estirado.md), [umbral](umbral.md), [orden de momentos](orden.md) y el equilibrio ordinario. Sea $c=v'(r)$, $j=v(r)$. Escribimos para duraciones $s$ grandes
$$
           L_s=\exp(\kappa\sqrt{\log s}),\qquad R_s=s/L_s^8 ,
$$
con $\kappa>0$ localmente uniforme suficientemente pequeña. En esta nota una probabilidad es **pequeña a escala $s$** si para todo $B>0$ fijo es a lo sumo $C_B\exp(-(\log s)^B)$ para $s$ grande, con constantes uniformes en las pendientes y los índices especificados. Una unión de $\exp((\log s)^{B_0})$ fallos de esta clase con controles uniformes sigue siendo pequeña para cualquier $B_0$ fijo. Esto incluye pasar a otra escala cuyos logaritmos y los de $s$ se dominan mutuamente por potencias fijas, aumentando el exponente usado en el control de probabilidad.

La comparación con [eje, 167](../../../eje/avances/167_desviaciones_logaritmicas_simultaneas.md) y [eje, 168](../../../eje/avances/168_tangentes_y_cortes_a_escala_logaritmica.md), consultados el 13 de diciembre de 2026, se refiere al uso de estimaciones simultáneas de tramos interiores. En ellos la longitud está acotada por potencias de $\ell$ y se aprovechan las aproximaciones en $\ell$ creciente. Aquí $\ell$ queda acotado. En lugar de trasladar esas estimaciones comparamos dos ventanas disjuntas de la **misma** losa estacionaria.


## 1. Confinamiento

En la losa $[-s,0]$ todos los óptimos de equilibrio hacia una fila fija $y$ satisfacen
$$
              |i(-u)-y+cu|\le R_s \qquad(0\le u\le s)
 \tag{BandaEstirada}
$$
salvo probabilidad pequeña a escala $s$. Para verlo se consideran $u=s$ y los enteros $\sqrt s\le u\le s$. En la entrada a tiempo $-u$ se miden los incrementos respecto de $y-m$, $m=\lfloor cu\rfloor$. Salvo probabilidad pequeña, el cono sólo admite desplazamientos $l\le 3u$. En todos estos sitios, por (ListaRara) de [orden](orden.md), las alturas relativas difieren de $r(l-m)$ en a lo sumo $u^{2/3}$, con fallo pequeño. El candidato de desplazamiento $m$ tiene acceso y premio al menos $ju-rm-2u^{2/3}$, por [control inicial](puntual.md) y Lipschitz local de $g$.

Aplicamos la cota superior del máximo afín a los dos precios $z=r\pm u^{-1/8}$ con error $u^{2/3}$, con fallo también pequeño. Por (ModuloEstirado) se tiene $|v'(z)-c|\le C e^{-d\sqrt{\log s}}$ para algún $d>0$. Si $l>m$, usar el precio mayor da, para un óptimo,
$$
      (z-r)(l-cu)\le C u^{2/3}
                        + u(z-r) C e^{-d\sqrt{\log s}} .
$$
Para $l<m$ se usa el precio menor con la misma fórmula en valor absoluto del desplazamiento y de la diferencia de precios, añadiendo una unidad de redondeo si hace falta. Por tanto el error en la fila es $\le C s^{19/24}+C s e^{-d\sqrt{\log s}}$. Eligiendo $8\kappa<d$ hay margen para aplicar la unión y para los tiempos entre cortes y hasta $\lceil\sqrt s\rceil$, por monotonía de la fila. Todo prefijo visto desde el destino es óptimo con la entrada de su corte. Las pruebas requeridas son sólo pruebas de los relojes en la losa y de sumas de gradientes en los cortes indicados.


## 2. Trasladar la banda

Sea $m=\lfloor cs\rfloor$ y sean
$$
 X_y=h_y(0)-h_{y-m}(-s)+rm-js,\qquad
 W_y=\max_{\pi:\ \pi(0)=y}\{H(\pi)+r\Delta i\}
$$
en duración $s$. Escribimos $V_y$ para el mismo máximo restringido a (BandaEstirada), truncado inferiormente a cero, incluso en falta de caminos. El origen es libre en los dos máximos y se usa el reloj ordinario. Entonces, salvo probabilidad pequeña,
$$
 \begin{aligned}
      |X_y|+|W_y-js|&\le\sqrt s/L_s^2,\\
      |H(\pi)+r\Delta i-js|&\le\sqrt s/L_s^2
        \quad\text{para todo óptimo de equilibrio hacia } y .
 \end{aligned}
 \tag{AhorroCaracteristico}
$$

En efecto, por (ListaRara) para cualquier lista de $O(s)$ incrementos de longitud $\le 10R_s$ en un corte, los módulos centrados son $\le a_s=\sqrt s/L_s^3$ salvo probabilidad pequeña, pues $\sqrt{R_s}=\sqrt s/L_s^4$. Se tiene además $|X_y|\le s^{2/3}$ salvo fallo pequeño, por corriente y suma. Aplicando §1 y esos controles a la entrada, obtenemos
$$
        |X_y-(V_y-js)|\le a_s
$$
y la misma comparación con $H(\pi)+r\Delta i$ en vez de $V_y$ para todo óptimo de equilibrio. El truncamiento a cero no interviene por $j>1$. Los óptimos con entrada lineal de precio $r$ tienen desplazamiento en $[cs-R_s,cs+R_s]$ salvo fallo pequeño por las mismas comparaciones a precios vecinos de §1, sin término de error espacial de entrada. En esta última afirmación sólo se controla el desplazamiento total. Como todo origen de ese intervalo lleva error de entrada a lo sumo $a_s$, obtener $|X_y-(W_y-js)|\le a_s$ sólo requiere el control de las posiciones en el corte inicial de ambas clases de óptimos.

Sea $y'=y+\lceil4R_s\rceil$. Usamos el mismo equilibrio en ambas filas. Por las dos diferencias espaciales en los tiempos extremos, $|X_y-X_{y'}|\le2a_s$ salvo fallo pequeño. Por tanto $|V_y-V_{y'}|\le4a_s$ con la misma calificación. Pero $V_y,V_{y'}$ son independientes e idénticamente distribuidos. Los conjuntos deterministas de relojes en las bandas son disjuntos, incluso con una fila adicional en los bordes. Se deduce que si $d_s$ es una mediana de $V_y$, la probabilidad de $|V_y-d_s|>4a_s$ es pequeña por independencia y las dos cotas de mediana. Además $\mathbb E X_y=0$, y $X_y,V_y$ tienen segunda norma $O(s)$ por (TemporalCrudo), los momentos espaciales y (Cam). En los fallos Cauchy–Schwarz da un costo $o(1)$ y $|d_s|=O(s)$. Luego $|d_s-js|\le 5a_s+o(1)$. Esto demuestra (AhorroCaracteristico) con margen. Los controles de $V_y,W_y$ son ya eventos de los relojes de la losa solamente, aunque la prueba de su probabilidad haya usado el equilibrio.

## 3. Escasez de caminos en una región delgada prescrita

Usamos la idea de [extinción de marca §6](../../extincion_marca.md). En duración $s$ sea $\mathcal T$ una región determinista medible con a lo sumo $L_s$ filas en cada tiempo, y $\mathcal D$ una lista determinista con $\le s^2$ destinos en el corte final. Es pequeña la probabilidad de que haya un camino de origen libre y destino en $\mathcal D$ tal que
$$
     H(\pi)+r\Delta i-js\ge-\sqrt s/L_s^2,\qquad
     |\{u:(i(u),u)\in\mathcal T\}|\ge s/2 .
 \tag{PocoTiempo}
$$
Aquí las barras de la segunda condición miden tiempo. Se añade en $\mathcal T$ un Poisson de intensidad $1/(\sqrt s L_s)$ independiente. El segundo momento de la densidad del nuevo ambiente es a lo sumo $\exp(1/L_s)$ por el volumen. Si existe un camino de los requeridos, se fija un certificado antes de mirar los puntos nuevos, mediante las listas finitas de los conos. Se pueden cobrar en la fila ocupada todas las marcas agregadas sin variar los avances. Con probabilidad condicional al menos $1/2$ se ganan al menos $\sqrt s/(4L_s)$ cobros por Chernoff. Así en el ambiente aumentado se superaría el umbral superior para $W_y$ en (AhorroCaracteristico) en uno de los destinos. Usando Cauchy–Schwarz con la densidad, esto tiene probabilidad pequeña, como se afirmaba. La prueba permite un factor constante en el tamaño de las secciones o de la lista y cualquier fracción positiva fija de ocupación.

El ahorro se refiere al máximo con origen libre y a los caminos de equilibrio. Para una conexión de origen y destino ambos prescritos, (AhorroCaracteristico) no da por sí solo una cota inferior.

