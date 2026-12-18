# Dos posiciones y dos tiempos reales

Con $B=B_T(r)$, $R=R_T(r)$ consideramos el campo de premios centrados
$$
 \begin{aligned}
 i&=\lfloor cTs+Rx\rfloor,\qquad j'=\lfloor cTt+Ry\rfloor,\\
 U_T(x,s;y,t)&=
  \frac{H_{Ts,Tt}(i,j')+r(j'-i)-v(r)(t-s)T}{B}.
 \end{aligned}
 \tag{Campo-propio}
$$
La versión finita $U_T^+$ cambia $H$ por $H^+$ **antes** del centrado. Se puede trabajar también sobre el conjunto de las posiciones reales de las filas divididas por $R$ en las coordenadas transversales, sin redondear. Tomamos parámetros en un compacto de $s<t$, ampliado un poco si hace falta. Acotamos las posiciones y los tiempos por una constante y separamos las duraciones de cero por $b>0$. Admitimos ambos lados de las marcas con la convención consistente de cobro. Todas las constantes pueden depender de ese compacto y del compacto interior de precios.

## Accesos y oscilación

La falta de algún acceso tiene probabilidad a lo sumo $C e^{-dT}$. En efecto $j'-i=c(t-s)T+O(R+1)$ con $R=o(T)$ y $c$ separado de cero y de uno. Consideremos una malla determinista de paso fijo suficientemente pequeño para que cualquier intervalo $[s,t]$ contenga estrictamente uno de la malla de longitud $u$ con $(j'-i)/(Tu)$ en un compacto interior de direcciones, para $T$ grande. Basta dejar a cada lado uno o dos pasos de margen. Por el cono de avances y unión en las $O(T^2)$ parejas de filas y las finitísimas parejas de fechas, se pueden unir todos esos extremos en los intervalos de malla correspondientes, con la probabilidad anunciada. Se prolonga por permanencias en los márgenes. Esta cota sólo concierne a la viabilidad.


Sea $\omega_\lambda$ el máximo en valor absoluto de las diferencias de $U_T$ entre puntos a distancia de supremo $\le\lambda$ en el compacto cuando están todas las conexiones. Para todo $q>0$, con $1/T\le\lambda\le\lambda_0$ y $\lambda_0$ pequeña fija,
$$
 \mathbb P\left\{\begin{array}{l}
   \text{falta un acceso, o }\omega_\lambda>C\lambda^{\theta/8},\\
            \text{o }\sup|U_T|> C\lambda^{-\theta/8}
                 \end{array}\right\}\le C_q\lambda^q .
 \tag{Cuatro}
$$
El supremo de diferencias se entiende incluyendo los límites. Los eventos son medibles. Se puede agotar el cono en las ventanas de tiempos acotados y partir según filas, cortes de marcas y ramas de los caminos. Las elecciones de filas por redondeo y las diferencias de precios se comprueban con desigualdades afines. Para la estimación basta tomar cajas cerradas con duraciones separadas de cero que cubran el compacto con margen.

Precisemos la uniformidad en $\lambda$. En fechas deterministas de malla de paso $\lambda$ separadas en al menos $b/2$, usamos (Módulo-espacial) con radio $l=\lambda^{\theta/2}$ en las unidades espaciales del campo. Volvemos a las estimaciones a tiempo finito que prueban ese módulo, pues el límite superior a radio fijo por sí solo no permite mover el radio. Obtenemos la cota $C_q l^q$ para todo $q$ fijo a esta escala. En efecto $a=l^{-1/4}\le T^{\theta/8}$ se admite en (Radio-inclinado) tomando $\delta=1/3$, pues $B\ge d T^\theta$ y el factor para la duración es acotado en ambos sentidos por (Reloj). Además $l R\ge d T^{3\theta/2}$ y el costo de precio de una fila, $O(1/B)$, es $o(l^{1/4})$ uniformemente en ese rango al crecer $T$. El fallo de acceso se absorbe en cualquier potencia de $\lambda$.


## Una malla interior común

Podemos exigir con la excepción de (Cuatro) que se cumplan simultáneamente los siguientes controles.

- En la caja temporal completa, la variable de (Todos-tramos) y (Conexión) es a lo sumo $\lambda^{-\theta/8}$. Aquí se aplica el resultado en una losa de duración múltiplo fijo de $T$, trasladando el centro y usando (Reloj) para convertir las unidades.
- En todas las parejas de fechas de malla indicadas, en el compacto espacial ampliado dos unidades hay acceso, el módulo del premio dividido por $B$ es $\le \lambda^{-\theta/8}$ y la oscilación en cada punta a radio $\lambda^{\theta/2}$ es $\le\lambda^{\theta/8}$.

Para el segundo punto se combina la estimación recién verificada con (Puentes) y unión sobre $O(\lambda^{-2})$ pares de fechas. Todo orden fijo requerido se puede aumentar antes de la unión.

Tomemos dos consultas a distancia $\le\lambda$. Llevamos el tiempo inicial mayor a la fecha de malla siguiente y el tiempo final menor a la anterior, dando en ambos casos un paso de malla adicional hacia adentro. Queda un intervalo común de duración normalizada al menos $b/2$, con huecos de a lo sumo $3\lambda$ en cada extremo para ambas consultas.

Para cada consulta, (Conexión) en los dos huecos desde la fila inicial y hacia la final da dos conexiones de precio normalizado $\ge-C\lambda^{5\theta/8}$ y oscilación lateral en unidades $R$ a lo sumo $C\lambda^{13\theta/8}$. En efecto $\delta\le C\lambda$ por $T\lambda\ge1$, y las filas prescritas tienen posiciones transversales normalizadas acotadas. Para la oscilación sumamos (Conexión) y (Todos-tramos) sobre la misma conexión, cancelando el precio y conservando el descuento en ambas cotas. Se unen en las fechas interiores por el segundo control, con lo que el premio óptimo completo es $\ge-C\lambda^{-\theta/8}$.


Para el óptimo de cada consulta, (Todos-tramos) da el mayorante $C\lambda^{-\theta/8}$ tanto para el tramo completo como para el complemento de cada hueco, usando la punta exterior correspondiente. Así cada uno de sus dos tramos de borde tiene precio normalizado $\ge-C'\lambda^{-\theta/8}$ y de nuevo por (Todos-tramos) oscilación lateral a lo sumo $C''\lambda^{7\theta/8}$ y precio normalizado $\le C\lambda^{5\theta/8}$. Todas las comparaciones admiten ambas caras en las puntas y cortes. Al pegar se cuida de cobrar en un único lado cada marca de corte.

Por consiguiente las puntas interiores del óptimo de la primera consulta y de las conexiones de la segunda distan a cada lado a lo sumo
$$
           \lambda+2/R+C\lambda^{7\theta/8}<\lambda^{\theta/2}.
$$
Se ha acotado aquí el cambio por redondeo, pues $1/R\le C\lambda^{2\theta}$. Para mayorar el primer valor se usa la parte interior de su óptimo, que no supera el premio en esas puntas de malla. Para minorar el segundo se usa el premio óptimo en las puntas de las conexiones construidas. Aplicando el módulo espacial y luego intercambiando las consultas queda (Cuatro). Para el control del supremo basta tomar cada consulta dos veces.

## Interpolación y momentos

Para cada $p\ge1$ se tiene $\|\sup|U_T^+|\|_p\le C_p$ uniformemente en $T$ grande. En efecto el supremo tiene inicialmente norma $p$ de orden a lo sumo $O_p(1+T)$ por (Palabras). Basta prolongar hacia adelante hasta una misma fecha por permanencia desde la fila final y tomar la unión en $O(T)$ filas de las colas factoriales por encima de un múltiplo grande de $T$. El costo por centrado es determinista del mismo orden. Para umbrales $l$ entre una constante grande y $C T^{\theta/8}$ usamos (Cuatro) con $\lambda=(C/l)^{8/\theta}$. Para los superiores basta el error en $\lambda=1/T$ y Hölder con la norma cruda doble. Esto prueba la cota de momentos.


Tomemos la malla diádica común de paso $\lambda_T\in[T^{-1/10},2T^{-1/10})$ en las cuatro coordenadas, con valores cero fuera de $s<t$, e interpolación multilineal de los valores finitos en los vértices. En todo compacto interior los vértices que intervienen están en una ampliación aún interior para $T$ grande. Para dicha interpolación $\widetilde U_T$ se tiene
$$
            \left\|\sup|\widetilde U_T-U_T^+|\right\|_p
                         \le C_p T^{-\theta/80}.
 \tag{Interpolación-propia}
$$
Basta (Cuatro) a paso $\lambda_T$ con orden suficientemente alto, convexidad de la interpolación y Hölder con el control del supremo en la ampliación. La aproximación es también uniforme en probabilidad para el crudo con $-\infty$ sin acceso por el control de accesos. Incluso se permite cualquier paso que tienda a cero dando en el error $C_p\max(\lambda_T,1/T)^{\theta/8}$.

De (Cuatro) a cada radio fijo y de esta aproximación se deduce el ajuste de las interpolaciones en la topología de convergencia uniforme sobre compactos de $s<t$. Se usa el criterio de módulo de continuidad sobre una exhaustión numerable, junto al ajuste en cada punto. Todo lo anterior admite dividir el eje de alturas por un factor determinista adicional y multiplicar la unidad espacial por otro, incluso dependientes de $r,T$, si ambos son positivos y tanto ellos como sus inversas están uniformemente acotados. En efecto los compactos y los radios usados cambian sólo por constantes, y se puede interpolar en las nuevas coordenadas.


## Geometría de los límites

Sea $A$ cualquier límite en ley de estas interpolaciones. La ley límite es invariante por traslaciones comunes de las dos posiciones y de los dos tiempos. Para listas finitas se trasladan los tiempos físicos en la cantidad requerida y las filas en el entero inferior del desplazamiento espacial físico más $c$ veces el desplazamiento temporal físico. El posible defecto de una fila se absorbe por (Cuatro) y la aproximación anterior. Las restricciones a intervalos temporales de interiores disjuntos son conjuntamente independientes. Basta verificarlo en listas finitas de tiempos deterministas, donde los crudos emplean intervalos abiertos a izquierda y cerrados a derecha con relojes independientes. La continuidad determina las restricciones mediante familias densas numerables.

En una misma realización del límite, simultáneamente,
$$
       A(x,s;y,t)=\max_z\{A(x,s;z,u)+A(z,u;y,t)\},\qquad s<u<t .
 \tag{Composición-propia}
$$
Para la desigualdad $\ge$ basta componer a través de la fila de $z$ en el crudo y pasar al límite con acceso y aproximación, primero en una lista densa y luego por continuidad. Para la igualdad fijemos un compacto de las cinco variables exteriores $x,s,y,t,u$ con los tiempos estrictamente ordenados. Las sumas de los dos crudos con $-\infty$ en caso de falta de acceso satisfacen para todos los $z$ reales el mayorante simultáneo
$$
                           V_T-d |z|
$$
con $V_T$ de todas las normas fijas acotadas uniformemente. En efecto aplicamos (Todos-tramos) en una losa que cubra la caja temporal, usando las posiciones exteriores para los pesos y el desplazamiento a $z$ para el descuento, con un error de redondeo de a lo sumo dos filas. Los factores de escala adicionales sólo alteran las constantes.


Al restringir $|z|\le M$ el máximo sobre el compacto de la suma más $d|z|$ es continuo en el campo. Por Portmanteau en el abierto donde supera $l$ y la aproximación en el compacto ampliado con ese $M$ fijo, su cola en el límite es $\le C_p l^{-p}$ para $l\ge1$ con constantes independientes de $M$. Dejando crecer $M$ se obtiene esa cota en todo el eje. En particular hay decaimiento al infinito localmente uniforme.

En los crudos, $z=0$ es simultáneamente accesible con probabilidad tendiente a uno y su premio está acotado inferiormente en probabilidad por el control en compactos. Así, para $\epsilon>0$, con $M$ determinista suficientemente grande, la probabilidad de que haga falta salir de $[-M,M]$ para realizar algún máximo tiene límite superior $\le\epsilon$. Se usa aquí que variando $z$ se representan todas las filas enteras del corte. En ese intervalo fijo el supremo sobre el compacto del defecto absoluto de la igualdad con máximo restringido es un funcional continuo. Usando de nuevo Portmanteau y (Interpolación-propia), la probabilidad límite de defecto mayor que cualquier umbral positivo es $\le\epsilon$, y por tanto también la de defecto no nulo. Ya probada la desigualdad $\ge$, la probabilidad de fallo de la igualdad irrestricta es a lo sumo $\epsilon$. Hacemos bajar $\epsilon$ a cero y agotamos el dominio por compactos numerables.

