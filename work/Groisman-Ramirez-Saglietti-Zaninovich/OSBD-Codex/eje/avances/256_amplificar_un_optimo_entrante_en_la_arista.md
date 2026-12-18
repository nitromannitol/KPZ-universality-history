# Amplificación sobre un solo óptimo entrante en la arista

**14 de diciembre de 2026. Objetivo B.** Usamos las definiciones (1) de [255], en particular el corte $u$, la arista $i,j=i+1$ y la restricción $P_j-P_i\le z$. Mostramos una cota absoluta para la parte de $\mu_z$ donde hay suficiente tiempo disponible para agregar marcas con costo controlado. Las filas elegidas dependen de los relojes. No confinamos los ganadores de los máximos laterales.

## 1. Enunciado

Sea $S\ge2$ determinista y considérese la losa $[u-S,u]$. Cada camino lleva la altura de su origen en $u-S$ más una unidad por marca cobrada. En cada marca de la fila $p$ puede llegar a $p$ desde $p$ o $p-1$. Un óptimo que lleva la altura en $(i,u)$ realiza las alturas en todos sus prefijos y cobra cada marca de la fila ocupada mientras permanece allí. De otro modo se podría mejorar el premio total. La longitud de su lista es el número de marcas cobradas, incluidos los avances.

Para un tal óptimo $\gamma$ llamamos admisibles los tiempos $t\in(u-S,u-1)$ sin marca en la trayectoria en que
$$
          h_{\gamma(t)-1}(t-)\le h_{\gamma(t)}(t-).
$$
Sea $V_i(S,\epsilon)$ el suceso de que existe al menos un óptimo de longitud $\le S(1+\epsilon)$ con un conjunto de tiempos admisibles de longitud de Lebesgue $\ge(S-1)(1-\epsilon)$. Suponemos $0\le\epsilon\le1/2$. La selección puede hacerse de modo medible, por el cono finito de antecesores, la lista finita de caminos allí y la lectura de las historias de alturas en las filas vecinas. Se pueden ordenar los caminos primero por longitud y luego por la lista de pasos leída hacia atrás.

Para $z\ge0$, $K\ge1$ enteros y $m=4(z+1)$,
$$
 \boxed{\displaystyle
 \mu_z\big({\bf1}_{\{k_i(u)\le K\}}{\bf1}_{V_i(S,\epsilon)}\big)
  \le C(K+1) S (z+1)^2
    \left(\frac{S(1+\epsilon)+m}{(S-1)(1-\epsilon)}\right)^m .}     \tag{1}
$$
El cono $k_i$ es el de [254, §2]. La constante es absoluta. Por ejemplo, si $S\ge 2(z+1)^2$ y $\epsilon\le1/(2(z+1))$ el último factor es acotado.

## 2. Los dos máximos

Recordamos, dando la prueba para los dos tiempos finales iguales, el conteo de la [prueba reunida](../../avances/prueba_objetivo.md), 7aee037f6303ef62, §§81.7–8 y del [tomo III](../../avances/objetivo_2/manuscrito_forma.md), 1c082de9ff1a19bb, cap. 78 §§1 y 6. Es determinista y no requiere las cotas interiores sobre tubos o curvatura. Para cada entero $l$ dividimos las filas viables de cada corte $t$ según
$$
         Q_p(t)\le P_p(t)+l,\qquad Q_p(t)>P_p(t)+l.
$$
Los máximos respectivos de $h_p(t)+P_p(t)$ y $h_p(t)+Q_p(t)$ se denotan por $L_l(t)$ y $R_l(t)$, con $-\infty$ en vacío. En cada ambiente son no decrecientes y están acotados por los valores finales $F,G$. En efecto, si se sigue desde una fila izquierda un óptimo de su premio $P$, éste sigue a la izquierda en cada corte posterior por empalme, pues un precio $Q$ allí estrictamente mayor que el de $P$ más $l$ contradiría la comparación inicial. El mismo argumento con la desigualdad complementaria vale a la derecha. La altura posterior domina la que lleva el prefijo.

Por intercambio de caminos cruzados los precios $Q_p-P_p$ están ordenados en la lista viable, admitiendo un infinito de cualquiera de los dos signos. Si el precio de la fila menor hacia el destino derecho y el de la mayor hacia el izquierdo son finitos, los caminos se encuentran y se pueden intercambiar, incluidos los accesos a las dos puntas. Por eso para cada corte y nivel $l$ hay a lo sumo una arista $J_i$ con $i$ a la izquierda y $j$ a la derecha.

En $C_i(z)$ elegimos en el intervalo $[Q_i-P_i,Q_j-P_j)$ el entero $l$ más cercano a $Q_j-P_i$. Existe por la desigualdad estricta y la integralidad, incluso con extremos infinitos. Cumple
$$
                  |l-(Q_j-P_i)|\le z+1.                            \tag{2}
$$
En efecto $Q_i-Q_j\le z$ por $d_i\le z$, y $P_j-P_i\le z$ por definición. Este nivel sólo usa los relojes posteriores a $u$.

## 3. Inserciones admisibles

Fijados $i,u$, partimos del suceso en (1) con $C_i(z)$. Anclamos el proceso antes de $-N-S$. Primero contraemos como en [254, §4] el cono de las dos puntas en la última unidad para vaciar $i-1,i,j,j+1$ en $(u-\tau,u)$ con $\tau=1/(K+1)$. La densidad imagen respecto de la ley ordinaria es $\le e$. Se mantiene el perfil en $u$ y también $V_i(S,\epsilon)$. En efecto, toda lista óptima hasta $u$ conserva sus pasos y su puntaje al permutar marcas de filas no vecinas. En dos operadores consecutivos permutables el camino no puede cobrar ambas marcas y no se modifica la posibilidad de los pasos. Alternativamente se conservan en cada extremo todas las parejas de fila de origen y longitud realizables, por conmutación de las actualizaciones de conjuntos en filas a distancia al menos dos. Las trayectorias hasta $u-1$ y sus tiempos admisibles no cambian. Se trabaja en los conos finitos, como en la prueba citada.

En el ambiente ya contraído elegimos un óptimo $\gamma$ del enunciado. Agregamos $m$ marcas, con tiempos independientes uniformes en el conjunto admisible, en las filas ocupadas por $\gamma$ en esos tiempos. Agregamos además una marca en $j$ a tiempo uniforme independiente en $(u-\tau,u)$. No tocamos el futuro de $u$. Usamos prima para el nuevo ambiente y $Y=h_i(u)$ antes de las inserciones.

**Control de cualquier camino.** Sin la última marca especial, en todo prefijo de la losa el puntaje de un camino nuevo es a lo sumo la altura original en su extremo más el número de las $m$ marcas agregadas que cobró. En una marca antigua esto sigue por la regla de máximo. En una agregada de fila $p$, tanto la altura anterior en $p-1$ como la de $p$ en el ambiente original se acotan por la de $p$ por admisibilidad. Así la cota vale incluso si el camino avanza en la marca agregada. La trayectoria $\gamma$ puede cobrarlas todas sin alterar su ruta y gana $m$. En particular la altura en $i$ queda exactamente en $Y+m$, y **cada** óptimo hacia $i$ debe cobrar las $m$ marcas. En cambio en una fila y tiempo arbitrarios agregar una sola marca puede ganar más de una unidad, de modo que un simple borrado de las marcas de avance no justificaría esta cuenta.

La última marca sólo afecta a $j$ en el perfil en $u$, por el vacío. Como $h_j(u)\le Y+z$, se cumple
$$
 h'_i(u)=Y+m,\qquad Y+m+1\le h'_j(u)\le Y+m+1+z .
$$
Se tiene por tanto
$$
 \begin{split}
 0&\le F'-(Y+m+P_i)\le 2z+1,\\
 0&\le G'-(Y+m+1+Q_j)\le z .
 \end{split}                                                       \tag{3}
$$
En efecto las filas distintas de $j$ dan a lo sumo $F+m,G+m$ y se usan $C_i(z)$ y $P_j-P_i\le z$ para la contribución de $j$. Por (2) el nivel elegido cumple
$$
 |l-(G'-F')|\le 4(z+1),\qquad
 F'-L'_l(u)\le 2z+1,\qquad G'-R'_l(u)\le z.                        \tag{4}
$$

Todo camino que lleva la altura de un ganador del lado izquierdo en $u$ debe haber cobrado al menos $m-z$ de las primeras $m$ marcas. En efecto, termina fuera de $j$ y si cobró $p$ de ellas da a lo sumo $F+p\le Y+z+P_i+p$, frente al competidor $i$. Para un ganador derecho fuera de $j$ se compara $G+p$ con $Y+m+1+Q_j$. En $j$ el camino da una altura a lo sumo $Y+z+1+p$, incluyendo la última marca especial sea que permanezca o avance. También a la derecha hacen falta al menos $m-z$.

Por tanto **uno de los dos máximos laterales tuvo que crecer estrictamente entre $u-S$ y $u$**. De permanecer constantes, desde sendos ganadores en $u-S$ se pueden seguir óptimos de sus premios futuros. Se mantienen en lados diferentes en todos los cortes y en $u$ llevan las alturas de ganadores de cada lado, pues toda mejora aumentaría el máximo correspondiente. Los dos caminos deben tener una marca agregada común, ya que $2(m-z)>m$. Inmediatamente después de ella estarían en la misma fila, en contradicción con las dos clases disjuntas. Las cuentas se pueden efectuar en los cortes inmediatamente posteriores o en un intervalo sin marcas relevantes a continuación.

## 4. Multiplicidad e integración

Llamamos $W(i,u)$ al suceso en un ambiente ordinario de que hay un $l$ que separa $i,j$ en $J_i$, con las propiedades (4) sin primas y un aumento estricto de al menos un máximo en $[u-S,u]$. En una única realización anclada antes de $-N-S$,
$$
           \int_{-N}^0 \sum_i {\bf1}_{W(i,u)}\,du\le C S(z+1)^2 .   \tag{5}
$$
En efecto hay a lo sumo $8(z+1)+1$ niveles, pues $G-F$ es fijo. Para cada nivel y máximo, los últimos aumentos antes del corte cuyo valor posterior ya está a distancia $\le 2z+1$ de la cota final son a lo sumo $2z+2$, por integralidad y monotonía, contando el que llega desde $-\infty$ si corresponde. Cada uno cubre a lo sumo $S$ unidades. Se usa la unicidad de la arista por nivel y corte de §2 y basta el cono finito desde ambas puntas.

Falta comparar con la probabilidad de la imagen para $i,u$ fijos. Tras la contracción integramos las $m+1$ marcas etiquetadas. Respecto del producto de conteo en filas y Lebesgue en tiempos, su densidad condicional se acota por
$$
                 \tau^{-1}[(S-1)(1-\epsilon)]^{-m}.
$$
La fórmula factorial de Mecke a entrada fija transforma la integral en esperanza sobre el ambiente con las marcas, contando las listas ordenadas distintas que se pueden retirar para obtener una preimagen admisible. El factor $e$ de la contracción se pagó antes, sin invertirla de nuevo. La última marca especial sólo puede ser la última de $j$ antes del corte. Una vez retirada elegimos un óptimo de longitud mínima hacia $i$ en la losa resultante, con cualquier desempate medible común a todas las listas inversas. Para cada inversa posible las $m$ marcas están en ese mismo óptimo por §3. Su longitud es $\le S(1+\epsilon)+m$, pues la $\gamma$ de la preimagen aumentada en esas marcas ya es óptima. Así el número de listas ordenadas es $\le [S(1+\epsilon)+m]^m$. No se multiplica por otro factorial. Este argumento usa Mecke en el proceso de Poisson a ancla determinista, con filas numerables y probabilidad cero de coincidencias, sin suponer que las filas seleccionadas sean independientes de la lista.

Toda imagen pertenece a $W(i,u)$. Multiplicando su probabilidad por estos costos, sumando en $i$ e integrando en $u$, (5) da (1). $\square$

Para aplicar (1) queda probar $V_i$ con error bajo la medida de (1) de [255]. Un intervalo del camino que termina cobrando sin avance es admisible en su interior. Durante él la altura de la fila ocupada permanece constante y el predecesor es no decreciente. Si la superase antes de esa marca el óptimo podría mejorar. Los intervalos que terminan en avances y el intervalo terminal requieren otra cota.
