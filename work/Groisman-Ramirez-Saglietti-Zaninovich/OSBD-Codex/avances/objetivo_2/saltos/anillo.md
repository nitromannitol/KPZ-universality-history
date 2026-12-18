# Una prueba de costo fijo en dos franjas de OSBD

## 1. El ensayo

Suponemos (CU) con pendiente $\rho$ en un compacto interior y usamos $c,\tau,\sigma$ como en [cuatro consultas](cortes.md). El ensayo se realiza en una escala temporal $S$. En torno a un centro determinista de fila real $x_*$ y tiempo $s_*$ usamos la coordenada
$$
           x=\frac{i-x_*-c(t-s_*)}{\tau S^{2/3}},
                   \qquad u=(t-s_*)/S .
$$
Se redondea a la fila más próxima con una convención fija. Los premios se centran en sentido físico por $+\rho\Delta i-v(\rho)\Delta t$ y se dividen por $\sigma S^{1/3}$. Se trabaja en las franjas temporales en coordenada $u$
$$
             [-1,-\lambda^3],\qquad [\lambda^3,1],
                  \qquad 0<\lambda<1/2.
$$
La primera se lee en sentido directo y la segunda desde la punta final hacia atrás, con los premios tal como son en los relojes originales. Sean $D=\lambda^{-\zeta}$ y $I=[-2D\lambda^2,2D\lambda^2]$ para cierto $\zeta>0$ pequeño.

En cada una de las dos fronteras exteriores $u=\pm1$ se dan precios deterministas reales sobre una lista no vacía de filas en $[-D,D]$. Denotamos por $F_1,F_2$ los máximos desde esos precios en las respectivas fronteras interiores. Escribimos $F_j(v)$ para el valor en la fila de coordenada $v$ redondeada, y permitimos también consultar el valor en una fila dada de la red. En esta última convención la coordenada exacta de la fila es su argumento. Además, en cada franja tomamos como entrada auxiliar única la fila de coordenada $-D-1$ redondeada.

En una franja pedimos acceso y que estén disjuntas en posiciones, incluyendo ambos lados de las marcas, las dos trayectorias siguientes. Se piden en el orden indicado y los desempates toman el mínimo y el máximo punto a punto entre los óptimos respectivos.

1. La inferior desde la entrada auxiliar hasta el extremo izquierdo de $I$ redondeado.
2. La superior desde los precios dados hasta el extremo derecho de $I$ redondeado.

El ensayo completo pide ambos pares disjuntos y la condición
$$
       \sup_{v\in I} F_1(v)+\sup_{w\in I} F_2(w)
                 \ \ge\ \sup_{|v|\le2}(F_1(v)+F_2(v))-D\lambda .
 \tag{ComparacionCentral}
$$
Se exige que los dos supremos de la izquierda sean finitos. El ensayo se lee sólo en las dos franjas, con los precios de sus fronteras exteriores dados. Para todo $\epsilon>0$ fijo, se puede tomar $\zeta>0$ suficientemente pequeño y luego $\lambda$ suficientemente pequeño para tener
$$
           \mathbb P\{\text{ensayo completo}\}\le\lambda^{7-\epsilon}
              \qquad(S\ge S_0(\lambda)).
 \tag{Anillo}
$$
La cota y el umbral son uniformes en precios, listas, pendiente y fase de redondeo. El umbral puede depender de los otros parámetros ya fijados. Se puede condicionar en datos exteriores que mantengan fresca la ley de los relojes de las franjas.

## 2. Paso cualitativo a la referencia a razón fija

Fijamos $\lambda,\zeta$ con $4D\lambda^2<1/4$. Consideramos sucesiones de datos con $S\to\infty$. Extraemos pendiente convergente y restamos en cada entrada el máximo de los precios. Dejamos aparte la semilla auxiliar de precio cero de cada franja cuya posición converge a $-D-1$. Para las entradas dadas tomamos límites de los hipógrafos en $[-D,D]\times[-\infty,0]$, añadiendo la base completa a nivel $-\infty$ y usando compactificación en altura. Por compacidad de los cerrados podemos hacerlo por subsucesiones simultáneas. Los límites corresponden a precios semicontinuos superiores con máximo cero. Al sumarlos a núcleos continuos, la evaluación del máximo es continua en esta convergencia y en la uniforme de núcleos en el compacto, también uniformemente sobre los destinos en un compacto. En efecto se puede truncar muy por debajo del nivel realizable desde el mejor precio, para un radio acotado en norma de los núcleos.

Por (Paisaje) de [OSBD](../paisaje/osbd.md) y la independencia de las franjas se obtienen los perfiles límite de dos hojas parabólicas independientes de duración $1-\lambda^3$. El segundo núcleo se traspone, operación que conserva la ley en la referencia por [Dauvergne y Virág, (14.1) y (14.2)](https://arxiv.org/pdf/2104.08210#page=108). No se emplea inversión en ley de una losa de OSBD. Hay acceso simultáneo en las cajas de esta comparación con probabilidad que tiende a uno, por el cono de Poisson en direcciones interiores. Se pueden reemplazar los redondeos por interpolaciones continuas al costo de un error uniforme que tiende a cero en probabilidad. En particular la desigualdad (ComparacionCentral) se hereda en el límite conjunto con el indicador del ensayo cuando ese indicador vale uno.

Extraemos también un límite conjunto de las cuatro trayectorias elegidas en el ensayo. Detallamos los hechos que se usan. En acceso, sus premios centrados de tránsito están acotados inferiormente en probabilidad por el competidor de precio inicial cero. Esto vale en las dos orientaciones. El módulo de [cuatro consultas §2](cortes.md) se obtiene aquí con una constante ajustada en probabilidad a $\lambda,\zeta$ fijos, aplicando (Trayecto) con los dos extremos en compactos. Se tienen ajuste tras interpolación y premios inferiores ajustados en cada intervalo interior determinista. Las curvas límite son geodésicas óptimas para las entradas límite. Se extrae junto con cada curva el precio de su origen, ajustado por el control de los premios y el competidor. Ese precio en el límite es a lo sumo el de la entrada límite en el origen límite. Por composición en cualquier partición racional, la suma de los premios de los tramos más el precio límite del origen alcanza ya el máximo. Por ello el precio no puede mejorar y la curva cumple las igualdades en todas las particiones, por continuidad. Es el argumento de [saltos §2 del tomo II](../paisaje/saltos.md), que vale para el transpuesto al leer los mismos premios en orden inverso. Los fallos de acceso se pueden completar arbitrariamente.

Para las dos entradas de cada franja, auxiliar y dada, y ambos extremos prefijados de $I$ hay unicidad de las geodésicas óptimas en el límite, casi seguramente. En efecto en cada corte racional interior se usa la sección de destino fijo independiente del perfil anterior y (DosZonas) de [maximizador §3](../cuantitativo/maximizador.md) para excluir empates entre intervalos racionales separados, agotando por compactos. La continuidad fija toda la curva, incluido su origen. Esta afirmación es para las cuatro consultas fijas por franja.

## 3. Lo que impone la disjunción

Sean $F_j^*$ los supremos límite y $E_j^*$ los precios puntuales de las entradas auxiliares en el límite. Si $F_j^*-E_j^*$ es constante en $I$, los óptimos desde el perfil dado al extremo izquierdo y desde la entrada auxiliar al extremo derecho deben encontrarse en un tiempo interior. Sus orígenes están estrictamente ordenados, con separación al menos uno, en orden inverso al de los destinos. Intercambiar en ese encuentro conserva la suma. La igualdad de las diferencias en las puntas implica que cada nueva curva es óptima para su consulta. Por unicidad, son las dos curvas límite de la pareja solicitada. Por tanto estas últimas se encuentran en un tiempo interior.

Por [Dauvergne, lemas 3.3(2) y 5.1](https://arxiv.org/pdf/2302.07802), en el paisaje ese encuentro incluye un intervalo de coincidencia de longitud positiva. Este hecho es simultáneo en las geodésicas y se aplica en cada franja. Tal coincidencia es imposible casi seguramente si el indicador del ensayo en el límite vale uno. Para verlo fijamos cualquier subintervalo racional cerrado interior no degenerado y un piso $-H$ de premio en él en las unidades del total para el camino derecho. En OSBD el izquierdo es el elegido inferior desde la semilla dada. La probabilidad de disjunción con distancia en todo ese intervalo menor que $h$ y con el piso se hace arbitrariamente pequeña al bajar $h$ después de hacer crecer $S$, por (SinParCercano) de [estabilidad §3](../estabilidad.md). Sirve en las dos orientaciones. Se puede pagar el fallo del piso por separado con probabilidad pequeña tomando $H$ grande, por §2. Pasando por el abierto de distancia uniforme menor que $h$ con indicador uno, con margen para las interpolaciones, y tomando la unión numerable sobre los intervalos se obtiene la exclusión.

Así el indicador uno exige las dos diferencias no constantes a la vez, aun cuando los valores originales fueran enteros antes del centrado. Es esencial usar el precio de la entrada derecha también en (ComparacionCentral). La semilla auxiliar da el segundo óptimo para probar la variación.

## 4. Exponentes

En la referencia se puede sustituir el lado izquierdo de (ComparacionCentral) por el máximo de la suma en $I$ con un error $\le K\lambda$ salvo fallo $C\lambda^{10}$. Se usa el módulo de $F_2^*$ en $I$ de [contacto §2](contacto.md). Aquí $K$ es polinómico en $D$ con grados fijos, tomando $r=\lambda$, $A=D$ en esa nota. El intervalo de comparación de radio uno desde el extremo izquierdo de $I$ está contenido en $[-2,2]$. Aplicamos (ContactoDoble) con referencias $-D-1$ y precios dados en los límites. La probabilidad límite del indicador uno es $\le C D^C\lambda^7+C\lambda^{10}$, uniformemente. Se trata de una afirmación sobre cada límite conjunto, sin pasar por continuidad del evento de constancia.

Tomamos $\zeta$ suficientemente pequeño en función de $\epsilon$ y de esos grados. Para todo $\lambda$ suficientemente pequeño la cota es menor que $\lambda^{7-\epsilon}/2$. Como se pudo extraer desde cualquier sucesión, para ese $\lambda$ basta $S$ grande uniformemente en los datos, como afirma (Anillo).

