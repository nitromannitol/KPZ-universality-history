# Dependencia espacial y actividad

En el equilibrio ordinario a precio $r$, $\mathcal F_u$ es la información de los relojes hasta la época $u$. Las alturas se usan sólo a través de diferencias, con los gradientes realizados por los relojes pasados. Las entradas auxiliares se toman independientes de esa información cuando se indica.

## Dos entradas

En una losa de duración $T\ge1$ propaguemos por los mismos relojes dos entradas de ley $\mu_r$, con cualquier acoplamiento independiente de los relojes de la losa. Denotemos por $\eta^1,\eta^2$ los gradientes finales. Para un intervalo $J$ de a lo sumo $R_T+1$ sitios se tiene, con $p\ge1$ fijo,
$$
        \left\|\sum_{i\in J}|\eta_i^1-\eta_i^2|\right\|_p
                           \le C_p B_T .
 \tag{Dos-entradas}
$$
También vale con un múltiplo fijo del tamaño indicado, cambiando la constante por subdivisión. En efecto en las dos entradas originales ensayamos comparadores auxiliares **comunes** a precios $z_\pm=r\pm a/B_T$, con $a$ grande y $a\le B_T^\delta$ como en (Radio-inclinado). Elegimos las dos entradas auxiliares en su ley ordenada conjunta, independiente del par original y del futuro. Aplicamos a cada comparación el orden de orígenes en los extremos de la ventana, incluyendo las dos filas necesarias para cada gradiente.

Salvo coste $C_q a^{-q}$ para todo $q$ fijo, todos los orígenes del precio mayor quedan a la izquierda de todos los originales y los del menor a la derecha. Para los originales usamos (Tránsito-propio) y la cota de sus óptimos a radio una fracción suficientemente pequeña de $A R_T$ con $A\ge d a^\alpha$ como en (Radio-inclinado). Para los auxiliares se usa precisamente el encierro demostrado allí. Como en (Retirada), al cruzar las opciones entre cada pareja de filas consecutivas se obtiene
$$
            \eta_i^{z_-}\le\eta_i^1,\eta_i^2\le\eta_i^{z_+}
                                             \qquad(i\in J).
 \tag{Encierro}
$$


En el éxito basta entonces la diferencia de las sumas auxiliares, de norma $2p$ a lo sumo $C_p(1+a)B_T$ por (Difusivo) y el cambio de media. Tomamos valores diádicos de $a$ hasta $B_T^\delta$, reteniendo el primer éxito. En cada término posterior al inicial se paga el fallo anterior elevado a $1/(2p)$ por Hölder. Escogiendo $q$ grande se suman estos términos y también el del fallo final, donde basta la norma $2p$ cruda de orden $R_T+1$. Para tiempos acotados usamos (Gradiente). Esto prueba (Dos-entradas). En un acoplamiento invariante por traslaciones, promediando en un intervalo de longitud comparable con $R_T$ se deduce $\mathbb E|\eta_i^1-\eta_i^2|\le C/B_T$.

## Mezcla con las dos semirrectas exteriores

Sean $I\subset[-l/4,l/4]$ de $m$ sitios, $E=\{i:|i|\ge l\}$, y $F$ una función de constante Lipschitz $L$ en distancia $\ell^1$. Se tiene
$$
 \left\|\mathbb E[F(\eta_I)\mid\eta_E]-\mathbb E F(\eta_I)\right\|_1
                         \le C Lm/\sqrt l,\qquad l\ge1.
 \tag{Mezcla}
$$
Basta $l$ grande y estimar la covarianza con cualquier función $g$ del exterior acotada por uno en módulo. Para $l$ acotado usamos las primeras normas de gradientes tras restar $F(0)$.


Sea $T$ el mayor diádico con $R_T\le l/32$, de modo que $R_T\asymp l$ por (Reloj). Para $s=T,T/2,\ldots,1$ iniciemos a tiempo $-s$ un perfil auxiliar independiente de ley $\mu_r$ y usemos los verdaderos relojes hasta cero. Llamemos $Y_s$ al vector resultante y $Y_0$ a una copia independiente a tiempo cero. Se toman las entradas auxiliares independientes entre sí y de todo el ambiente. Para
$$
              D_s=\mathbb E\!\left[F((Y_s)_I)
                  \big(g(\eta_E)-\mathbb E g(\eta_E)\big)\right]
$$
entendemos la esperanza del producto. $D_0=0$ y sustituir $\eta_I$ por $(Y_T)_I$ en la covarianza cuesta $C Lm/B_T$ por la última afirmación para dos entradas.

Vamos a estimar $D_s-D_{s/2}$ para $s\ge2$, y $D_1-D_0$ en el último paso. Por estacionariedad lo podemos escribir promediando las traslaciones simultáneas de los dos conjuntos de índices por $x=0,\ldots,\lfloor R_s\rfloor$, con las funciones sobre las coordenadas trasladadas. En $[-s,0]$ mantenemos, para el par interior, los relojes del tubo $|i-cu|\le l/2$ a tiempo $u$ y sustituimos el exterior por una copia independiente común al par. Para el cálculo exterior mantenemos los de fuera del tubo y sustituimos los de adentro por otra copia independiente. Cada lado tiene su ley original y los dos lados son independientes, por lo que las covarianzas resultantes son cero.


Todos los argumentos de las funciones permanecen iguales en las dos versiones salvo probabilidad $\le C_q(R_s/l)^{2q}$. Para el interior se controlan los óptimos a los dos extremos de la ventana que cubre todos los destinos trasladados, con la fila previa para los gradientes. Basta radio $l/10$ en la cota de (Tránsito-propio), tanto en el original como en el sustituido, para que estén dentro del tubo. Para el horizonte menor se usa $R_{s/2}\asymp R_s$. Para las dos semirrectas exteriores basta controlar los destinos más cercanos al tubo en la unión de las traslaciones, incluyendo las filas previas. En cada caso se eligen óptimos con desempate consistente hacia atrás, por ejemplo optando por la menor fila anterior en cada empate. Si dos de ellos se encuentran, comparten todo el pasado desde el encuentro. Por orden de esas trayectorias, para todos los demás destinos se conserva una opción óptima en la zona no alterada de cada ambiente. Comparando primero en un sentido y luego en el otro hay igualdad de alturas, pues se usan las mismas entradas de cada cálculo y las marcas de los caminos. No se hace una unión de fallos en las semirrectas.


En el fallo debemos pagar, en cada versión, a lo sumo
$$
               2L\sum_{i\in I}\sum_{0\le x\le R_s}
                            |Y_s(i+x)-Y_{s/2}(i+x)|
$$
antes de promediar. Tiene norma dos $\le C Lm B_s$ por (Dos-entradas) para la duración común $s/2$, subdividiendo en una cantidad acotada de bloques por (Reloj). Si $s=1$ se reemplaza $s/2$ por cero y bastan los momentos locales. Cauchy–Schwarz y el promedio dan
$$
       |D_s-D_{s/2}|\le C_q Lm B_s^{-1}(R_s/l)^q
$$
con el mismo convenio. Como $B_s=\sqrt{R_s}$, la suma en $s$ diádico con $q=2$ está acotada por $C Lm/\sqrt l$ usando (Reloj). La dualidad con las funciones $g$ demuestra (Mezcla).

## Actividad a distancia grande

En todo intervalo de $n$ sitios, para $\epsilon>0$,
$$
      \left\|\sum_{i=1}^n(f_i-j)\right\|_2\le C_\epsilon n^{1/2+\epsilon}.
 \tag{Actividad-intervalo}
$$
Para ver la ganancia sobre la suma directa de (Mezcla), a distancia $d$ grande tomamos $0<\gamma<1/8$ pequeño, $B=d^{1/2-\gamma}$, $T=t_r(B)$ y $a=B^\gamma$. Con los comparadores de (Encierro) elegidos en el tiempo $-T$ independientemente del pasado, en cada sitio se tiene
$$
                \|\mathbb E[f_i-j\mid\mathcal F_{-T}]\|_2
                                      \le C_\gamma a/B .
$$


En efecto las actividades auxiliares tienen medias condicionales $v(z_\pm)$, a distancia $\le a/B$ de $j$. La actividad es creciente en el gradiente. Al tomar las esperanzas condicionales de las cotas entre comparadores se paga por Jensen y Hölder a lo sumo la cuarta norma de la suma de las tres actividades por la raíz cuarta de la probabilidad de fallo, tan pequeña como cualquier potencia de $d^{-1}$.

Para el producto en $0,d$ mantenemos en cada cálculo sólo los relojes originales de un tubo de radio $d/4$ en torno a la característica de su destino y reponemos el exterior con una copia privada, independiente de todo el resto. Los dos cálculos resultantes son independientes dada $\mathcal F_{-T}$ y tienen las mismas medias condicionales respectivas. Como $d/R_T=d^{2\gamma}$, los dos destinos de cada gradiente conservan sus alturas salvo coste de todo orden en $1/d$, por la localización en cada ambiente antes y después de la sustitución. Por Hölder, también el error en la esperanza del producto es de todo orden. Por tanto
$$
          |\operatorname{Cov}(f_0,f_d)|
                    \le C_\gamma d^{-1+3\gamma}
$$
pues $(a/B)^2=d^{-1+3\gamma-2\gamma^2}$. Al sumar con las multiplicidades de las distancias y elegir $\gamma$ suficientemente pequeño se obtiene (Actividad-intervalo). Esta prueba usa la pequeñez de **las dos** medias condicionales, cada una en segunda norma.

