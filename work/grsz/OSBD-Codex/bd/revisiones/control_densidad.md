# Dictamen independiente sobre la intensidad conjunta de posiciones de [120]

**Favorable para (A) y (B)** de la adenda de [revisiones/120.md](120.md), SHA-256 7761d152c68d73479da88afb819c422e5936215142ade7afa13be0c5a648ffda. La cota incluye todas las ramas y todos los empates. Cada coordenada se cuenta en una fecha determinista diferente con separación positiva, entre ventanas exteriores de épocas variables. No deduzco una densidad conjunta para varias posiciones de una misma fecha. En adenda propia refuerzo la envolvente a una cola cúbica usando [124].

15 de diciembre de 2026, Santiago de Chile (UTC−03). Revisión interna, independiente del autor de la propuesta. Ya revisé [111 v1](../avances/111_cortes.md) en la segunda auditoría de paisaje. Aquí compruebo la adaptación a las dos fronteras libres en tiempo y el paso a la familia completa mediante [119 v1 §§1–5](../avances/119_acoplamiento.md) y [120 v1 §§4–5](../avances/120_red.md).

## 1. Las fechas libres no atraviesan el intervalo de conteo

Para $K$ no vacío, se amplía a una caja que contiene una vecindad de $K$ manteniendo $\max s<u_1$ y $\min t>u_m$. Se escoge $d$ como en la propuesta. Fijados los parámetros de traslación, las copias leídas hasta las fronteras deterministas tienen la ley de los Poisson originales. Cada bloque contiene en tiempo original su intervalo común $[\bar\alpha_i,\bar\beta_i]$ dentro de **cualquier** trayectoria consultada. Así, tras la traslación, la fecha inicial efectiva en la copia es $\le\bar\alpha_i+dT$ y la fecha final es $\ge\bar\beta_i$. Las ventanas $J_-,J_0,J_+$ de [111 §2] con barras quedan dentro. Esto cubre también $m=1$ con dos fronteras móviles. La marca en $Tu_i+a_i$ dista al menos $5dT$ de las dos puntas efectivas y está estrictamente dentro de $J_0$. El desplazamiento transversal de la copia respecto de la coordenada original es $e_i-ca_i\in[-1,R]$.

Las fronteras internas originales son deterministas. Para cada parámetro, casi seguramente no son épocas de marcas, y tampoco lo son los $Tu_i$ antes de insertar. Basta esa afirmación para casi todo parámetro por Tonelli. Las puntas exteriores pueden elegirse en marcas con la regla de [001 v2 §1](../avances/001_insercion.md) sin afectar la comparación. Las familias discretas de la caja se miden por agotamiento de los conos y partición de las épocas por cambios de filas de los bordes y por las marcas como en [120 §1].

## 2. Referencia común en la retirada y certificación de las marcas

En el ambiente imagen de cada copia, [091 v1 §§1–4](../avances/091_tramos.md) da (655) y (657) con un radio fijo suficiente, incluso con épocas variables y duración $\ge dT$. La longitud de cada copia está en un compacto positivo en unidades de $T$. Las cotas integradas de [111 §3] se mantienen usando el mismo $V$ para todas las copias por máximo finito. El intervalo mayor de fechas no cambia la estimación cruda, porque el conjunto de todas las filas de llegada tiene cardinal $O(T)$ y se puede esperar hasta la fecha final determinista.

Al eliminar una marca, la primera conexión acaba en la fecha de esa marca en una fila distinta a la que sonó. No pudo usarla ni como permanencia ni como salto porque un salto llega al sitio del reloj. La segunda conexión comienza después de la marca. Deshaciendo las traslaciones se unen ambos tramos y las copias por las filas elegidas en los cortes comunes. La conexión resultante es del ambiente original, con piso $-2mVB$. Los techos de la imagen se conservan al quitar opciones. Los diámetros por bloque no cambian por traslación, y su suma domina el de la trayectoria en las coordenadas originales. El techo global es así $C V(1+A+D)^\xi-\kappa D$ en unidades de $B$. Como $\xi<1$, se deduce un control polinómico de $D$ y de todos los premios parciales descontando los techos de los complementos. Se puede fijar $A$ para todo $T$ grande por (795) de [109 v1 §2](../avances/109_exponentes.md).

La trayectoria que atestigua la posición $z_i$ en $Tu_i$ puede depender del índice. Se conserva la pareja de extremos de su restricción en el bloque. Antes de agregar la marca esa restricción era óptima por sustitución. En la copia se puede cobrar una permanencia adicional. Toda óptima posterior usa por ello la nueva marca, aunque para alguna el uso sea un salto de premio nulo. Se elige la inferior y se la restringe al intervalo fijo que comienza con $J_-$ y termina con $J_+$. Sigue siendo la inferior para sus propias puntas por la consistencia de [092 v1 §3](../avances/092_ramas.md), y todavía usa la marca. Los techos y el piso ya vistos dan un único $W$ polinómico en $1+V$ para dominar posiciones, pérdidas de subtramos y $d_z$. La nueva trayectoria no tiene que seguir ganando para la consulta que dio la marca.

## 3. El costo por copia en el ambiente ordinario

La aplicación de (814) es por su demostración en [111 §4], pues aquí las dos fechas del intervalo de conteo ya son fijas. Para precisar el punto, en $W\le k^{1/4}$, si $k$ inferiores se mantienen disjuntas en $J_-$, se fuerzan $k$ testigos ordenados sin marcas comunes de las condiciones de (664), con radio y pérdida $\le C_d k^{1/4}$ en las unidades del intervalo. Igual en $J_+$. La cota de probabilidad usa la existencia en la ley ordinaria sin condicionar en $W$. La alternativa $W>k^{1/4}$ se paga a cualquier orden y los rangos $k>T^{3/2}$ son imposibles en el tubo por la cantidad de filas de un corte. Los máximos $N_-,N_+$ de tales familias tienen todas las normas uniformes. Una familia de restricciones distintas sobre $J_0$ tiene cardinal $\le N_-N_+$ por el orden de las disjuntas y la consistencia entre dos encuentros. Se computan también las permanencias cobradas, pues una óptima que permanece en su fila cuando suena debe cobrar. El máximo largo de lista hacia una punta del tubo al final de $J_0$ tiene normas $\le C_r T$ por la cola factorial y la separación de $W>h$ al nivel $h\ge CT$. En consecuencia $\|M_i\|_r\le C_rT$ bajo la ley conjunta ordinaria de las copias. No se requiere independencia entre esos conteos.

Para cada banda de inserción se recuperan $a_i$ a partir de la fecha y luego $n_i$ de la fila. La imagen tiene medida exacta $\Lambda$ por copia. La aplicación de Mecke en cada una lleva las pruebas de la imagen a la ley ordinaria. En éxito se amplía a todas las marcas contadas en $J_0$ y en fallo sólo se cuentan las de las bandas. El primer término de (815) se acota por $C_p T^m(1+d_z)^{-p}$ por Hölder con $W$ y los $M_i$. En el segundo los conteos de banda son Poisson de media $\Lambda$ y se aplica Cauchy al indicador del fallo. Tras dividir por $\Lambda^m$ se absorbe cualquier potencia inversa solicitada para $|z_i|\le C_0T$ tomando el orden de la excepción suficientemente grande. Fuera, la cola factorial de la longitud de una trayectoria desde el corte más alejado hacia una de las filas de llegada de la caja es suficiente. Así queda (B), con todos los retornos en el ambiente original.

## 4. Medida en el paisaje

Se toma $b<u_1\le u_m<d'$ dentro de los márgenes de la caja, separando $b,d'$ de las épocas extremas. Por (885) el número de trazas en ese intervalo domina cada $|S_i|$ y tiene momentos de todos los órdenes. Un modo explícito de medir la cantidad de posiciones en un abierto $U$ es pedir $k$ geodésicas racionales de puntas a distancia $<1/n$ de $K$, para todo $n$ suficientemente grande, con posiciones en $u_i$ separadas entre sí y del complemento de $U$ por más de $1/j$ para algún $j$ común. En una dirección se usa la aproximación por las racionales. En la otra se extraen conjuntamente las $k$ curvas en la caja ampliada por compacidad de [120 §5]. Quedan posiciones separadas por al menos $1/j$ y todavía interiores a $U$. La posición en la fecha real se mide por continuidad. Esto determina las medidas de conteo.

Bajo (884) para cada posición de la familia finita se puede escoger una aproximación a lo largo de toda la sucesión, eventualmente con las puntas en la caja ampliada. Al deshacer el cambio afín del tiempo, los valores en $u_i$ convergen por continuidad y por el margen temporal. Las posiciones distintas permanecen distintas eventualmente en cada fecha. Se puede hacer la elección camino por camino para la desigualdad de sumas dentro de la realización, sin pedir un selector medible adicional. La suma de una prueba continua no negativa de soporte compacto sobre el producto límite es a lo sumo el límite inferior de las sumas discretas.

Se aplica Fatou y después (B). La malla trasladada en cada coordenada tiene paso $1/L_T$ y $d_z=(L_T/R)\|\boldsymbol z^{\rm nor}\|_\infty$ para las coordenadas normalizadas. La razón $L_T/R$ está entre dos constantes positivas, suficiente para las sumas de Riemann sin extraer otra subsucesión. La desigualdad para pruebas no negativas se extiende a las medidas borelianas finitas por regularidad, de donde (A). Para todos los exponentes se puede tomar una misma versión de la densidad excluyendo el conjunto nulo de la unión sobre los enteros. Toda selección medible de una posición en cada fecha tiene su ley dominada por esa intensidad.

---

## Adenda propia. Envolvente cúbica de la misma intensidad

Propuesta separada para revisar. Con [124 v1 §§1–5](../avances/124_ventanas.md) se puede obtener
$$
 \mathbb P\{z_i\in S_i^T,\ 1\le i\le m\}
 \le C R^{-m}\exp\{-b\min(d_z^3,d_z R)\},
 \qquad
 \frac{d\mu_K}{d\boldsymbol z}\le C e^{-b\|\boldsymbol z\|_\infty^3}.
 \qquad\text{(C)}
$$
La clave es cobrar la mala excursión en la imagen **antes** de aplicar Cauchy, conservando los factores $R^{-1}$ de las inserciones.

Para $d_z$ acotado basta (B). Para $d_z>C_2T/R$ con $C_2$ grande el cono hasta las posibles filas finales de la caja cuesta $Ce^{-b d_z R}$, absorbiendo $R^{-m}$ al disminuir $b$. Supongamos entonces $C_3\le d_z\le C_2T/R$. En el ambiente original podemos omitir, con costo $\le C e^{-b_1 T}$, todas las consultas en que se necesiten rutas de diámetro normalizado $>C_4 T/R$, tomando $C_4$ fijo suficientemente grande. En efecto ninguna ruta de la caja supera ese diámetro salvo la misma clase de cola factorial. El costo se absorbe en (C) porque $d_z^3\le C T$ en este rango. Podemos también pagar el fallo de $G$ en (815) exponencialmente en $T$, usando (908) al nivel máximo para el acceso simultáneo de las referencias y Cauchy con las bandas.

En el suceso original recortado, una ruta que atestigua la coordenada de módulo normalizado máximo tiene diámetro $D\ge d_z-A\ge d_z/2$. Consideremos las escalas diádicas $u=2^j d_z/2$, $j\ge0$, $u\le C_4T/R$, para cubrir $D\in[u,2u]$. Por cada escala, en las copias de la imagen pidamos (907) para todas las puntas de referencia posibles de los tramos de esa ruta y (908) para las conexiones que sobreviven al borrado. Se toma el parámetro $M=\alpha u^3$ con $\alpha>0$ constante pequeña. Para (907) basta cubrir la banda de radio $(A+2+2u)R$ por $O(1+u)$ ventanas de radio fijo en unidades de las copias. Para (908) sólo se usa el radio fijo de $G$. Cada copia tiene duración comparable con $T$ y las referencias tienen separación $\ge dT$. Las constantes de las ventanas permanecen fijas. Se elige $\alpha$ pequeño según $C_4$ para estar bajo el umbral de [124], usando $R\asymp T^{2/3}$, y $C_3$ grande al final para tener $M\ge1$.

En éxito de todas esas estimaciones, la comparación entre la ruta original y las referencias que sobreviven al borrado da
$$
 -C M^{2/3}\le Z/B\le C M^{2/3}-\kappa M^{1/3}D.
$$
El techo se suma por bloques en las copias, con el diámetro de cada restricción y con su premio original, permitido también en la imagen. El piso sólo emplea conexiones de la imagen que evitan la marca de su copia. Por tanto $u\le D\le C' M^{1/3}=C'\alpha^{1/3}u$, imposible al tomar $\alpha$ aún menor según las constantes de ventana. La unión $E$ de fallos en la imagen para todas las escalas tiene probabilidad ordinaria
$$
 \mathbb P(E)\le\sum_u C(1+u)e^{-d\alpha u^3}\le C'e^{-b' d_z^3}.
$$
Es una prueba que depende de las copias y los parámetros deterministas de la consulta, sin identificar cuál de sus marcas fue insertada.

En la primera esperanza de (815) se puede, pues, insertar $\mathbf1_E$ para el suceso recortado. Cauchy y $\|M_i\|_{2m}\le C T$ la acotan por $C T^m e^{-b'd_z^3/2}$. Dividiendo por $\Lambda^m$ y sumando las excepciones anteriores queda (C). En cada compacto espacial de la prueba de Fatou, eventualmente el mínimo del exponente es el término cúbico. Las sumas de Riemann dan la segunda desigualdad de (C). No se usó la mejora de (559) propuesta en otro dictamen.
