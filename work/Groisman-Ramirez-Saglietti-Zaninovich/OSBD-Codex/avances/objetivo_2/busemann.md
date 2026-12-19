# Límites de Busemann y árboles simultáneos en OSBD

**Marco.** Se supone (CU) en un intervalo abierto $I$ de pendientes y se escribe $c_\rho=v'(\rho)$. Fijamos una realización ordinaria de los relojes de Poisson bilaterales en la recta. Para $p=(i,s)$, $q=(j,t)$, $s<t$, $H(p;q)$ usa los cobros en $(s,t]$ y $-\infty$ si falta acceso. Escribimos $\nabla f_i=f_{i-1}-f_i$. Un potencial eterno es una solución de la evolución de alturas con valores finitos en la recta para todos los tiempos reales. Se usa la versión continua por derecha, con los valores anteriores a las marcas cuando se consulta una decisión de predecesor. Un camino **calibrado** por $f$ cobra en cada tramo $p,q$ el incremento $f(q)-f(p)$. Es una geodésica, es decir, cada tramo es óptimo entre sus puntas. Hacia atrás desde toda punta se pueden seguir predecesores maximizantes, con ambas opciones en empates. El cono de dependencia en tiempo finito es casi seguramente finito para toda ventana compacta. El resultado es simultáneo para todas las ventanas pues se pueden envolver por rectángulos enteros.

## 1. Dos versiones y conjunto de excepciones

Para un denso numerable determinista de $I$ tomamos los equilibrios de [A, §§3.1–3.2](../../notas/A/OSBD_integrabilidad_bulk.md). La estricta convexidad local y la tangencia en una dirección interior aseguran que cada pendiente es el único minimizador para su dirección. Los gradientes son funciones de los relojes pasados y están ordenados. A cada tiempo entero usamos los límites laterales en la pendiente, como en [saltos §1](paisaje/saltos.md), y propagamos entre enteros por los mismos relojes. Los gradientes son enteros y cada restricción a finitas filas en un compacto interior de pendientes cambia sólo una cantidad finita de veces. La evolución en cada caja finita usa una cantidad finita de gradientes del corte anterior. Así conmuta con ambos límites, incluso para todos los tiempos intermedios y ambos lados de cada marca.

Integramos las diferencias con una sola ancla $h_0(0)=0$ para cada potencial. Para fijar las alturas en la fila cero en las otras épocas se suman o restan las transferencias $1+(\nabla h_0)^+$ en sus marcas. Las otras filas se recuperan por suma espacial y la conservación de los gradientes asegura la evolución de alturas. Denotamos los límites desde pendientes menores y mayores por $h^{\rho-}$ y $h^{\rho+}$. Esos signos siempre son laterales en la pendiente física. El valor en cualquier rectángulo acotado se puede calcular con listas finitas de gradientes y marcas, incluyendo el trayecto de anclaje. Hay sólo una cantidad finita de cambios en esa restricción para cada compacto de pendientes.

Sea
$$
    \Xi=\{\rho\in I: h^{\rho-}\ne h^{\rho+}\}.
$$
Casi seguramente, $\Xi$ es numerable y denso en $I$, y **ninguna pendiente determinista dada** pertenece a $\Xi$ con probabilidad positiva. Además para toda $\rho\in\Xi$, en cada tiempo, hay saltos de gradiente en esa pendiente en infinitas filas hacia ambos lados, con densidad espacial cero incluso contando multiplicidades.

En efecto, la numerabilidad se sigue de la finitud por caja. La continuidad en un valor determinista vale por orden y la igualdad de la diferencia de medias de un gradiente con la diferencia de pendientes, usando una familia numerable de filas y tiempos enteros. Para dos valores distintos de la lista densa sus gradientes difieren con densidad media positiva a tiempo cero por la ley de grandes números a cada pendiente. Entre ellos hay por tanto un salto. Para la densidad cero a un lado o al otro, encerramos ambas versiones entre los valores de la misma lista y usamos sus densidades espaciales a cada tiempo entero. El argumento es simultáneo al estrechar los intervalos. Entre dos enteros las alturas de una misma fila son crecientes en el tiempo. El cambio en un sitio extremo $\pm n$ es $o(n)$ uniformemente en ese intervalo para cada pendiente de la lista, por el primer momento estacionario del incremento y Borel–Cantelli. Así valen también las densidades en todos los tiempos intermedios.

Fijemos un compacto de pendientes $K=[a,b]\Subset I$, con extremos deterministas. A tiempo cero, la esperanza de la cantidad de parámetros distintos de salto en $n$ gradientes es $\le C_K(b-a)\sqrt n$ por (Numero) de [saltos](paisaje/saltos.md), que sólo usa [bloque](bloque.md). Por traslación, la esperanza de la cantidad de parámetros con **primera** aparición en esos $n$ sitios, es decir con una fila más a la izquierda en toda la recta situada dentro del bloque, es $n$ veces la correspondiente a un sitio. Es a lo sumo la cota anterior. Al crecer $n$ resulta cero. Se aplica lo mismo a una última aparición, a los demás tiempos enteros y a un agotamiento de $I$.

Al evolucionar las dos versiones de una pendiente, la discrepancia se conserva por reparto y transporte hacia la derecha sin cancelaciones, simultáneamente para todas las pendientes. En tiempo acotado una unidad no puede escapar al infinito, y ninguna discrepancia aparece sin un ancestro en el corte anterior, por los conos de Poisson en ambas orientaciones desde filas y épocas enteras. De ahí que el conjunto de parámetros con discrepancia sea el mismo en todas las épocas. Las posiciones no acotadas por la derecha persisten por movimiento a la derecha, y las no acotadas por la izquierda se deducen del tiempo entero posterior. En particular con
$$
              D=h^{\rho-}-h^{\rho+},\qquad \rho\in\Xi ,
$$
$D$ es no decreciente en la fila, con límites $-\infty,+\infty$ en los extremos a cada tiempo.

## 2. Direcciones y estabilización local

Casi seguramente para ambas versiones, todas las pendientes de $I$ y todas las puntas, cada camino calibrado hacia el pasado infinito tiene dirección $c_\rho$. Por dirección entendemos
$$
                  \lim_{S\to\infty}\frac{-i(-S)}{S}
$$
para la posición $i(-S)$ del camino. De hecho, para una pendiente de la lista numerable y una punta de coordenadas enteras se aplica [G, (TubM)](../../notas/G/OSBD_RepQ_mejora_polinomica.md) a duraciones diádicas $L$, con radio $L^{2/3+1/12}$. La suma de los errores es finita y el control incluye todos los óptimos en toda la duración. Se extiende a puntas en una caja compacta por las posiciones posibles en una sección entera anterior y luego a todas las pendientes por orden. En el mismo sitio a la misma hora una pendiente mayor favorece al predecesor izquierdo, pues el signo de $\nabla h_i$ rige esa elección. De dos pendientes de la lista que encierran una dada, el camino inferior de la mayor y el superior de la menor encierran cualquier camino calibrado intermedio desde esa punta. Basta revisar cada marca y usar que un paso sólo cambia una fila. Ahora se usa la continuidad de $v'$.

Para toda sucesión de semillas $p_l=(i_l,-S_l)$ con $S_l\to\infty$ y $-i_l/S_l\to c_\rho$, ocurre lo siguiente. Hay acceso eventualmente a toda caja acotada. Cuando $\rho\notin\Xi$ se tiene, simultáneamente para todos los $q,q'$ de la caja, desde cierto índice en adelante,
$$
 \boxed{\quad H(p_l;q)-H(p_l;q')=h^\rho(q)-h^\rho(q').\quad}
 \tag{Busemann}
$$
El suceso de probabilidad uno es común a las sucesiones, incluso elegidas con los relojes. También se admite una consulta inmediatamente antes de una marca.

En efecto en una caja algo mayor encerramos $\rho$ entre dos pendientes de la lista. Sus caminos de comparación hacia todas las puntas de la caja pasan a tiempo $-S_l$ estrictamente a los dos lados de $i_l$, la pendiente mayor a la izquierda, para todo $l$ grande. Se usa la separación estricta de velocidades y la uniformidad sobre la caja probada antes. La espera y los cruces de [equilibrio local §3](equilibrio_local.md) dan acceso y encierran los gradientes de la semilla entre los de ambos equilibrios. Podemos elegir los dos valores tan próximos que en esa caja den exactamente las dos versiones laterales. Cuando coinciden, la igualdad de gradientes implica la de incrementos temporales al aplicar la regla en cada marca interior. Se sigue una fila de la caja y se agrega la suma espacial. Esto prueba (Busemann).

Para $\rho\in\Xi$ ambas versiones **se realizan** como límites a lo largo de sucesiones como las anteriores. Basta aproximar $\rho$ por un lado con la lista, aplicar (Busemann) en cada uno de esos valores y elegir por diagonal alturas temporales crecientes para cajas crecientes. Las dos versiones difieren en alguna caja. Así $(\text{Busemann})$ con un solo límite para todas las sucesiones vale exactamente fuera de $\Xi$. Para la aproximación a una pendiente determinista en el tubo característico, (Local) de [equilibrio local](equilibrio_local.md) da además una cota de error $\le C_K\sqrt n\,T^{-1/3}$ en el recinto de ancho $2n$ y duración $n^{3/2}$ especificado allí.


A cualquier pendiente, de toda sucesión como la anterior se puede extraer una subsucesión de las alturas de semilla ancladas en $(0,0)$ con estabilización exacta en cada caja. En efecto hay sólo una cantidad finita de listas posibles de gradientes, por el encaje a tiempo entero anterior y el cono de dependencia. Se incluyen las filas y tiempos necesarios para anclar. El límite $F$ es un potencial eterno con
$$
               \nabla h^{\rho-}\le\nabla F\le\nabla h^{\rho+}.
 \tag{Encaje}
$$
Para la desigualdad se estrechan los comparadores en cada caja. Si las semillas se tomaron sobre una geodésica hacia el pasado infinito, todo límite así obtenido calibra la geodésica en cada tramo, por la igualdad de incrementos desde esas semillas sobre el camino.

De hecho para cualquier geodésica hacia el pasado infinito, si el intervalo entre el límite inferior y el superior de $-i(-S)/S$ toca $v'(I)$, existe el límite. Si el intervalo no fuera un punto, en su interior habría una dirección de la lista numerable. Un camino calibrado de esa dirección hacia la misma punta cruzaría a la geodésica a antigüedades arbitrariamente grandes. Cada cruce da una posición común antes o después de una marca o en un corte ordinario. El tramo de la geodésica desde ese punto hasta la punta realiza el incremento del potencial de la lista por optimalidad. En tal tramo cada subtramo lo realiza, pues los incrementos del potencial mayoran los premios de cada camino y se suman. Por tanto la geodésica completa estaría calibrada por el potencial de la lista y tendría dirección única, una contradicción.

## 3. Coalescencia simultánea de los árboles con desempate fijado

Fijamos un desempate, siempre inferior o siempre superior. Casi seguramente, **para todas** las pendientes y en cada una de sus dos versiones por separado, los caminos elegidos hacia atrás desde dos puntos cualesquiera coinciden desde un cierto momento hacia el pasado infinito. Es suficiente considerar a tiempo cero las filas $x,x+1$, luego todas las épocas enteras por estacionariedad y las demás puntas por un corte entero común anterior. Cuando se encuentran dos elegidos siguen los mismos predecesores.

Damos una cota. Para $T$ grande tomemos $R=T^{2/3}$, $B=\sqrt R$, $L=R^{1/16}$, y un intervalo compacto $K$ interior. La probabilidad de que para alguna pendiente de $K$ una de las versiones tenga diferentes elegidos en $-T/2$ desde las filas $0,1$ a tiempo cero es
$$
                    \le C_K R^{-1/2+3/32}.
 \tag{Arboles}
$$
La existencia en ese enunciado es medible, pues cada corte finito sólo usa una caja aleatoria finita y los valores laterales allí se realizan en un denso, incluyendo los extremos deterministas de $K$.

Partimos $K$ en $O_K(B)$ intervalos de longitud $\le 1/B$, con extremos deterministas. En uno de ellos promediamos sobre $x=0,\ldots,\lfloor R\rfloor-1$. Con fallo $\le C_q L^{-q}$ para todo $q$, los orígenes en $-T$ de todos esos usos, incluidos los dos extremos del subintervalo considerado y con ambos desempates, están para el intervalo considerado en una ventana determinista $W$ de radio $C_K L R$ alrededor de $-c_*T$, usando la dirección $c_*$ del extremo izquierdo del intervalo. Basta (TubM) en las dos filas extremas y las dos pendientes extremas del intervalo, por orden de caminos y (CU).

Recortamos las entradas a $W$ y restamos su valor en una misma fila de $W$ para consultar sólo los gradientes del pasado. Hasta constante aditiva, el número de listas distintas en el intervalo tiene esperanza $\le 1+C_K\sqrt L$ por (Numero), ya que $|W|\le C_K L R$. Condicionalmente en el pasado hasta $-T$ aplicamos (RamasD) de [bloque §2](bloque.md) a cada lista. La esperanza del número de posiciones elegidas distintas en $-T/2$ hacia las filas de prueba es $\le C_K L$. Para justificar el radio creciente se usa su prueba, dividiendo $W$ en $O_K(L)$ partes de longitud $\le R$. La dirección corregida en cada una dista $O_K(LR/T)=o(1)$ de la central y se usa (Ramas) de [estabilidad §2](estabilidad.md) a radio fijo. La cuenta por caminos ordenados con prefijos consistentes es idéntica con el desempate superior. Al restringir a la parte con el origen elegido, éste y su trayectoria siguen elegidos. Los precios son arbitrarios y la losa es independiente del pasado.

Por monotonía en el destino, el número de parejas de vecinos con ambos accesos y distinta posición en $-T/2$ es menor o igual a ese número de posiciones. En el éxito de localización, cada trayectoria completa figura en alguna de las listas recortadas, pues conserva su desempate. Se suma el mayorante sin condicionar en el éxito. Por traslación el costo por pareja y por intervalo es por tanto $\le C_q L^{-q}+C_K L^{3/2}/R$. La suma sobre los intervalos da (Arboles), con $q$ suficientemente alto. Se concluye por agotamiento o Borel–Cantelli diádico. La prueba sólo necesita el primer momento de la cuenta de saltos.

## 4. Encuentros con desempates arbitrarios en una pendiente prefijada

Para cada pendiente determinista, casi seguramente, en cualquier caja acotada de puntas **todos** los caminos calibrados hacia el pasado infinito comparten una sucesión de marcas a antigüedades que tienden a infinito. En efecto aplicamos [punta §5](punta.md) con $h$ fijo suficientemente grande para cubrir la caja en $\mathcal V$, usando la entrada estacionaria a antigüedad $T$. El costo es $\le C_K((1+h)T^{-1/3})^\alpha$, sumable a lo largo de los $T$ diádicos. La menor antigüedad de esas losas crece al menos como una constante por $(1+h)^2T^{1/3}$. El agotamiento por cajas enteras da la conclusión. En esa pendiente toda geodésica de su dirección es calibrada, por (Busemann).

El encuentro para cualquier desempate no implica identidad de los prefijos en presencia de empates. En el §4 la pendiente se fija antes de ver los relojes. Para los saltos aleatorios se usa otra prueba en [tres ramas](paisaje/ramas.md).

