# Copias por convergencia de geodésicas

Se conserva aquí la reconstrucción de V287 §3. Se usan las convenciones de [referencia](../prueba/73_referencia.md). La prueba principal emplea en su lugar el argumento de cinco premios, válido en ambos modelos.


Para probar (Tubos) basta $R_1$. Fijemos $D$ grande y la lista finita determinista $\mathcal Y$ de destinos. Queremos acoplar a $R_1$ copias $R^{[y]}$ de su misma ley, independientes entre grupos de centros a distancias mutuas mayores que $2D$, de modo que
$$
 \mathbb P\{R^{[y]}(x;y)=R_1(x;y)\text{ para todo }|x-y|\le D/4\}
 \ge 1-C_jD^{-j},\qquad j>0 .
 \tag{Copias}
$$
Usaremos el último paso browniano de [DOV, teorema 1.5](https://arxiv.org/pdf/1812.00309v7#page=7). A tiempos 0 y 1 las conexiones van de $(2xn^{-1/3},0)$ a $(1+2yn^{-1/3},-n)$ en coordenadas de posición horizontal y fila. Al premio se le resta $2\sqrt n+2(y-x)n^{1/6}$ y se multiplica por $n^{1/6}$. Los núcleos así obtenidos convergen localmente en ley a $R_1$. Para cada $y$ retenemos los incrementos originales de cada browniano de fila $i$ en el intervalo de posiciones $a$ determinado por
$$
                  \left|\frac{i+na}{2n^{2/3}}-y\right|\le D .
$$
Fuera de esos intervalos usamos incrementos de una fuente privada independiente para esa copia, anclando en cero por integración. Las filas de cada ambiente resultante son movimientos brownianos independientes. Se usan incrementos independientes de cada fila original sobre conjuntos disjuntos, por lo que los grupos de copias separados como se requiere son conjuntamente independientes.

Consideremos en el original y en la copia los dos orígenes $x=y\pm D/4$. Para cada una de las cuatro conexiones, la probabilidad de que una óptima elegida salga del tubo tiene límite superior a lo sumo $C_jD^{-j}$ al crecer $n$. Justifiquémoslo. Para extremos fijos la geodésica límite es única casi seguramente y, para los extremos cero a duración uno, su norma suprema tiene todos los momentos por [DOV, teorema 1.7](https://arxiv.org/pdf/1812.00309v7#page=8). Por traslación y cizalla del lema 10.2 la desviación respecto de la recta tiene esa misma ley en duración uno. En efecto, la corrección en cada segmento de una partición con cizalla de velocidad $c$ es $2c$ veces el desplazamiento espacial más $c^2$ veces la duración. La suma sólo depende de los extremos. Se preserva la optimalidad.

En la coordenada $(i+na)/(2n^{2/3})$, tras parametrización afín del intervalo horizontal, las óptimas discretas convergen en ley uniformemente a esa geodésica. Para usar [DOV, teorema 13.5](https://arxiv.org/pdf/1812.00309v7#page=73) basta extraer de cualquier subsucesión una ulterior con convergencia casi segura sobre compactos en el acoplamiento del teorema 1.5, por la cota del error y diagonalización. Los segmentos verticales en un salto quedan entre sus dos valores laterales, incluyendo los extremos prescritos. La recta está a distancia a lo sumo $D/4$ del centro. Una salida del tubo exige en el límite una desviación de al menos $3D/4$, con la cota indicada por los momentos. La cota del límite superior es independiente de los extremos aunque la convergencia se usó con puntos fijos.

Cuando las dos trayectorias extremas de un ambiente se mantienen dentro, cada origen intermedio admite una óptima en el tubo. Para verlo agreguemos una óptima cualquiera desde ese origen y ordenemos las tres listas de tiempos de paso de fila, coordenada por coordenada, incluyendo inicio y fin. Los tres estadísticos de orden son listas no decrecientes, con los mismos extremos prescritos. La suma de los premios no cambia, pues para cada fila se mantienen los multiconjuntos de entradas y salidas y se cobran diferencias de valores brownianos. Por optimalidad de las tres anteriores, las tres nuevas son óptimas. La mediana está entre los dos valores extremos originales en cada coordenada. La convexidad del intervalo retenido en cada fila asegura el confinamiento de la trayectoria mediana. Así, en el evento de las cuatro conexiones confinadas, el supremo original y el de la copia son ambos el supremo restringido en el mismo ambiente de incrementos para **todos** los orígenes intermedios.

Por finitud de la lista y ajuste marginal extraemos un límite conjunto de los núcleos en una red numerable densa, incluyendo para cada $y$ una lista densa de los orígenes de esa sección. Se puede asignar un valor cualquiera a pares sin acceso, pues cada punto fijo tiene acceso para $n$ grande. Las marginales se extienden por continuidad con la ley $R_1$. La independencia por grupos pasa al límite. La coincidencia sobre una sección de la red es un evento cerrado en el producto numerable. Por el teorema de Portmanteau la cota inferior de probabilidad pasa al límite, y por continuidad se obtiene (Copias), por destino, sin factor de cardinalidad.

Finalmente se toma esta construcción independiente de $\beta$ y $\xi_y=R^{[y]}$. Se calcula la corriente con esa copia restringiendo los orígenes a distancia $D/4$ y truncando el resultado a $[-D,D]$. Por (Copias) y los momentos de la distancia máxima y el valor absoluto de la corriente original en el recorte, hay igualdad salvo probabilidad $C_jD^{-j}$. Para $D$ acotado basta aumentar las constantes. Esto completa la prueba de (Tubos) y la verificación de la referencia.

