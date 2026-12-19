# Conservar las igualdades durante la continuación

## 1. Pruebas que usan sólo la pieza correspondiente

Trabajamos en las unidades de una celda madre como en [empalmar](empalmar.md), con duración $S$, escalas $R,\sqrt R$ y centro transversal propio. Escribimos $q_j=b^{-3j/2}$ para la duración relativa restante a profundidad $j$ bajo esa madre. Las duraciones físicas todavía pendientes son $\ge1$. Usaremos dos pruebas por profundidad, en
$$
             [-q_j S,0],\qquad [-q_j S,-q_{j+1}S]
$$
respectivamente. La segunda sólo se usa si hay un nivel siguiente. En ambos casos, si $U$ es el premio centrado normalizado de un camino durante esa pieza, $D'$ la oscilación de su coordenada transversal normalizada, $y$ su punta final y $\xi=1/20$, pedimos

* para todo camino en la pieza,
$$
                  U\le q_j^{1/8}(1+|y|)^\xi-k q_j^{-1/3}D',
$$
* hacia cada salida $y$ al menos un camino con
$$
                  -U+q_j^{-1/3}D'\le q_j^{1/8}(1+|y|)^\xi.
$$

Se elige $k>0$ suficientemente pequeño según el compacto. Denotamos las pruebas por $H_j$ para toda la parte restante y $H'_j$ para el paso. En Poisson ordinario el fallo de cada una cuesta
$$
                   \mathbb P(H_j^c),\ \mathbb P((H'_j)^c)
                                     \le C_p b^{-p j}\qquad(p>0).
 \tag{PiezaFinal}
$$
En efecto las pruebas se leen sólo en la pieza y quedan garantizadas por (Trayecto) y (Enlace) de [coronas §1](../coronas.md) aplicadas en la losa de referencia que la incluye si su variable de control $V$ es $\le \tfrac12 q_j^{-1/8}$. En efecto con $s=(1+\text{duración física})/S\le 2q_j$ y $A=V s^{1/4}(1+|y|)^\xi$ tomamos $k$ a lo sumo $2^{-1/3}$ veces el coeficiente de (Trayecto). Sobre el camino de (Enlace), sumando (Trayecto), se tiene $s^{-1/3}D'\le 2A$. Luego
$$
     -U+q_j^{-1/3}D'
          \le A+(2^{1/3}-1)s^{-1/3}D'
          \le (2^{4/3}-1) A
          \le q_j^{1/8}(1+|y|)^\xi.
$$
Se usó $(2^{4/3}-1)2^{1/4}<2$. Con los momentos de todo orden se obtiene la probabilidad indicada. No se requiere ninguna independencia entre las dos pruebas.


## 2. Composición

Supongamos que a profundidad $h$ vale (TramoComun) con $q=q_h$. A partir de ahí las dos continuaciones tienen los mismos relojes, por traslación de las madres. Para $j\ge h$ suponemos que se cumplen
$$
              H'_h,\ldots,H'_{j-1},\ H_j .
$$
En todo el tramo desde $-q_hS$ hasta el final se obtienen los dos controles de §1 con coeficiente positivo $C q_h^{1/8}$ en vez de $q_h^{1/8}$ y descuentos $k' q_h^{-1/3}$ para alguna constante $k'>0$. En efecto, cortamos el tramo en las piezas indicadas y escribimos $d$ para la suma de sus oscilaciones. La parte positiva de la suma es a lo sumo
$$
               C q_h^{1/8}(1+|y|+d)^\xi
$$
por progresión geométrica. Se absorbe el término en $d^\xi$ en la mitad del descuento y un sumando $C' q_h^{1/8}$. Para el segundo control se construye el camino hacia atrás usando sucesivamente los enlaces. En los dos casos la oscilación total está acotada por $d$.

Para $|y|\le3w/4$ el enlace así obtenido tiene pérdida a lo sumo $C q_h^{1/8}$ y oscilación que tiende uniformemente a cero al crecer $h$. Para la última afirmación sumamos las dos desigualdades para ese mismo camino. Por el crecimiento lineal de las cuatro entradas en el corte $-q_h S$, el enlace da un piso fijo en los cuatro máximos y el primer control con descuento creciente obliga a que **todos** sus ganadores nazcan a distancia $<\min(\beta/2,w/8)$ de $y$, para $h$ suficientemente grande. Por tanto sólo usan el intervalo de coincidencia inicial. Con el módulo en (TramoComun), el valor de salida difiere del valor en la fila inicial más próxima a la coordenada $y$ en a lo sumo $d_1/8+C q_h^{1/8}$, al tomar $R$ suficientemente grande.


En particular, en las dos salidas redondeadas de coordenadas $\pm w/4$ podemos comparar directamente con las dos evaluaciones redondeadas en el corte inicial en esas mismas coordenadas reales, dejando la otra mitad de $\beta$ para los redondeos. En consecuencia, con $h$ suficientemente grande,

1. cada par de alturas correspondientes de las dos muestras tiene incrementos idénticos en $[-3w/4,3w/4]$ a tiempo cero. Basta componer con los mismos relojes desde la región donde diferían en una constante,
2. en la unión $J_h$ de las descendientes de profundidad $h$ incluidas en $[-w/2,w/2]$ a tiempo cero, la masa física de discrepancia es común y $\ge d_1\sqrt R$. En efecto la unión contiene el intervalo de sitios entre las dos evaluaciones anteriores ya que $b^{-h}<w/10$. El aumento de la diferencia sólo pudo disminuir en $4(d_1/8+C q_h^{1/8})$ en unidades de madre.

Tomamos para pertenencia de la celda a $J_h$ ambas puntas de su intervalo. La primera conclusión incluye los gradientes en un entorno entero de radio $n$ de cada sitio de $J_h$ cuando $n+1\le w R/8$.

Denotamos estas dos conclusiones por (Persistencia).

## 3. Costo de la celda admisible

Tomando la otra muestra igual en sus entradas a la primera, las losas hasta $-q_h S$ de [empalmar](empalmar.md) conservan sus marginales ordinarias. Se puede añadir a continuación la misma parte final fresca, usando $H_h$. Por (TramoComun) y (PiezaFinal) esto da probabilidad $\ge p_0/2$ de masa $\ge d_1\sqrt R$ dentro de la madre, en cada marginal. Por tanto para toda madre admisible, con $R$ suficientemente grande, vale
$$
                c_*\sqrt R\le p_C\le C_L\sqrt R .
 \tag{NormalizarCelda}
$$
Aquí $c_*=d_1 p_0/2$ y el techo es (CostoMadre) de [entradas](entradas.md). El umbral inicial de $h$ se puede aumentar conservando las constantes si todas las escalas físicas efectivamente usadas son suficientemente grandes.

