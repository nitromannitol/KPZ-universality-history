# Una transferencia más económica si se permite mover tiempos

Conservamos los objetos, la ley de muestreo y la uniformidad de [la localización del contacto](../prueba/34_palabra.md). La idea es eliminar el costo de exigir un vacío previo. Esto requiere una implicación algo distinta para el suceso que se quiera transferir.

## La transformación

Sea $\mathcal A$ la unión de las antecesoras de $(i,u)$ y de $(i+1,u)$ en la última unidad en el sentido de [Niveles](../prueba/09_intercambio.md). En particular contiene todas las marcas de $i-1,i,i+1,i+2$ de esa unidad. Sea $K$ su cardinal. Para $l\ge2$ se tiene
$$
                        \nu_n(m_i+K>l)\le C e^{-d l}.
$$
En efecto (Contacto) cubre $m_i>l/2$. En el resto, $J_i$ y $D_i\le l$, con $I\le l^2$. El costo condicional de $K>l/2$ dados la historia hasta $u-1$ y los relojes posteriores a $u$ es $\le C e^{-c l}$ por la cota ordinaria de [Niveles](../prueba/09_intercambio.md) en las dos filas. Se aplican (Consulta) a duración uno y (Aristas) como para el fallo del vacío en (Palabra), absorbiendo $(\log(2+l))^{100}=o(l)$ en el exponente.

En $m_i+K\le l$ contraemos todos los tiempos de $\mathcal A$ por el factor $1/2$ desde el comienzo de la unidad. La lista de antecesoras permanece identificable por los órdenes entre marcas vecinas, porque toda marca vecina anterior en esa unidad a una de la lista también es antecesora. Se preservan los gradientes en $u$ y todo el futuro de $u$, de donde $m_i,d_0,I$ quedan inalterados. Por el mismo cálculo de símplices de (Niveles), condicionando ahora en el exterior de las filas $[i-l-2,i+l+3]$ y en sus conteos durante la unidad, la densidad restringida de la imagen es a lo sumo $2^l$. El éxito se reconoce explorando hasta $l+1$ antecesoras. La elección de mover marcas mucho más antiguas que el comienzo de la nueva palabra es admisible porque se preservan todos los órdenes que afectan a la evolución de las alturas en $u$.

Agregamos entonces (Lista-separación) con $\tau=1/2$ y tiempos uniformes ordenados sorteados de nuevo en el vacío fabricado, independientemente de todo auxiliar conservado. Si $E$ en el ambiente inicial con $I>0,\ m_i+K\le l$ implica el suceso ordinario $A$ **después de ambas operaciones**, el argumento de recuperación de una sola lista de (Palabra) seguido de la cota de densidad da
$$
           \nu_n(E)\le C e^{-d l}
                   +\exp\{C l\log(2+l)\}\mathbb P(A).
 \tag{Contraer}
$$
En detalle, se cambia primero a la ley del fondo contraído a $i,u$ fijos, usando el suceso transportado por el cambio inyectivo. Se usa $I\le l^2$ y Mecke en este fondo, con la recuperación por la segunda letra. El factor preciso está acotado por $C2^l(1+l)^3(2(l+2))^{l+2}$. Si $E$ implica $-u<t$ se admite el factor adicional $\min(1,t)$ en el segundo término al integrar en $u$.

## Consecuencias y límite de alcance

Para la zona de $(i,u)$ la contracción no afecta las implicaciones hacia la separación ordinaria. Repitiendo la prueba de (Zona) para $L$ grande con $l=\lfloor a\log L/\log\log L\rfloor$, $\tau=1/2$ y $a$ pequeño, se obtiene para $L\ge2$
$$
 \nu_n\{-u\notin[T_n/L,LT_n]\ \text{o}\ |i-cu|>Ln\}
       \le C\exp\left\{-\frac{d\log L}{\log\log(L+e^e)}\right\}.
$$
La misma mejora frente al costo de una probabilidad ordinaria $\le L^{-p}$ con $p>0$ fijo vale para todo ensayo que cumpla la implicación de (Contraer) a esa elección de $l$. Por ejemplo los datos de relojes estrictamente fuera de $[i-l-2,i+l+3]\times[u-1,u]$ se conservan exactamente, además de producir la separación dentro de la última media unidad. Esta mejora no se usará para pruebas sobre el interior de la unidad. Mover las marcas podría invalidar una inferencia por mera monotonía al añadir puntos.

