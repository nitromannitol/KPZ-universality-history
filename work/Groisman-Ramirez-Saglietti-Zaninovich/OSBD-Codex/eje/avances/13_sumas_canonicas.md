# Sumas simultáneas de puntajes locales sobre la canónica

**13 de diciembre de 2026.** Se combinan [12, (1)–(3)] y la transferencia (TRm) de [02, §2] en la versión de tres brazos de [07]. El objetivo es un control simultáneo de la suma con signo. El término de potencia $2/3$ refleja el módulo en la pendiente de la media. En la derivada de Taylor se separan todos los retardos diádicos. El uso de un único retardo y de una cota por la suma de los módulos llevaría a una potencia mayor.

## 1. Teorema

En las ventanas polinómicas de [08] sean $Z_i$ puntajes de la misma regla en bloques consecutivos de tamaño $r$, $r\ge\ell^\gamma$ para $\gamma>0$ fijo. Todos los parámetros del puntaje, incluidas las truncaciones, son deterministas. Se permite una familia de tamaño polinómico de reglas con constantes uniformes. En cada bloque se lee solamente la canónica y los relojes en las $3r$ filas que resultan de añadir $r$ filas a cada lado. La lectura de la canónica usa las marcas recogidas allí o sus cortes interiores determinables desde esas marcas. Por herencia se conserva al restringir y al coincidir con otra canónica en un tramo que contenga esas filas. Se usa la convención local incluso si faltan marcas para determinar algún corte. Se exige que el puntaje sea invariante por traslación, independiente de la pendiente, y que cumpla [12, (G)] para la banda de $9r$ centrada en el bloque. Se suponen medibles los supremos de las sumas en celdas. Sean $g,L$ entre potencias fijas de $\ell$ y $\ell^{-1}$ con
$$
 0<g\le L,\qquad |Z_i|\le L.
$$
Usamos el $z_r(\lambda)$ de [12] con horizonte suficientemente grande para que el error aditivo de (3) sea despreciable después de cualquier suma considerada. Más precisamente se toma una potencia $A$ mayor que diez veces la suma de los grados polinómicos de la ventana, del tope y de $1/g$, más diez. La definición de la media no depende de los exponentes de pérdida ni de excepción de este teorema.

Para todo $\epsilon>0$, simultáneamente en todas las cajas de pendiente $\lambda$ comparable con $\ell$, en todos los inicios de bloque y todas las tiras de $n$ bloques consecutivos cuyos $3r$ de lectura están dentro de la caja,
$$
 \boxed{\ 
 \left|\sum_{i=1}^n(Z_i-z_r(\lambda))\right|
       \le C_\epsilon\ell^\epsilon
                \big(L+\sqrt{ngL}+n^{2/3}g\big).
 \ }                                                               \tag{1}
$$
Como en [08], simultáneo significa con fallo $O_A(\ell^{-A})$ para todo $A>0$ ajustando constantes. Si se necesita un mínimo en tiempo para una restricción, las ventanas se amplían por un factor fijo.

## 2. Ganancia en media a la altura ya controlada

Escribimos
$$
 B(n)=n^\tau L+\sqrt{n g L}+n^{2/3}g,\qquad 0<\tau<1/10.
$$
Supongamos que (1) con lado derecho $C\ell^\eta B(n)$ vale simultáneamente para $n\le n_0$, con $\eta>0$ pequeño. En una caja **determinista** de altura $M$ supongamos que la tira de $n\le n_0$ bloques tiene márgenes $\ge c_0 M$ a cada lado, $c_0>0$ fijo, y $n\ge\ell^d$ para un $d>0$ fijo. Entonces
$$
 \mathbb E\left|\sum_{i=1}^n(Z_i-z_r(\lambda))\right|
           \le C'\ell^{3\eta/4}B(n).                             \tag{2}
$$
El crecimiento de $n$ permite la banda de $9r$ de [12] con márgenes de proporción fija.

Para la prueba ponemos $X_i=Z_i-z_r(\lambda)$ y $P_j=\sum_{i\le j}X_i$, con suma cero antes de empezar. Por [12, (1)] y $|z_r|\le L$ se tiene para todo $\alpha>0$
$$
 \mathbb E|X_i|\le C_\alpha\ell^\alpha g,\qquad
 \mathbb E X_i^2\le 2C_\alpha\ell^\alpha Lg .
$$
Con $a=\ell^{2\eta/3}B(n)$, $\Phi(x)=\sqrt{a^2+x^2}$, Taylor da
$$
 \mathbb E|P_n|\le a+\sum_{i=1}^n\mathbb E[X_i\Phi'(P_{i-1})]
                         +C_\alpha \ell^\alpha n Lg/a.
$$
Se escribe la derivada como suma sobre $k=1,2,4,\ldots$, $k<n$, de
$$
 T_{i,k}=\Phi'(P_{i-k})-\Phi'(P_{i-2k}),
$$
pues $\Phi'(0)=0$. Si no hay términos la derivada es cero. Por el control simultáneo anterior y $\|\Phi''\|_\infty\le1/a$, se puede recortar $T_{i,k}$ en módulo $C\ell^\eta B(k)/a$ con error de potencia arbitraria en la esperanza final. El recorte es determinista, sin indicar el evento simultáneo, y puede incluir también la cota dos.

Para $k\ge\ell^\delta$ con $\delta>0$ pequeño, el test recortado se lee en el prefijo requerido por [12, (2)] con $m=\lfloor c_1kr\rfloor$ para una constante $c_1>0$ suficientemente pequeña según $c_0$. En efecto el último bloque usado se amplía en $r$, la banda nueva en $4r$, y $kr\le nr\le M$. Se cumplen $m\le f/2$, $m\ge r\ell^{\delta/2}$ y los márgenes. La contribución absoluta por producto es a lo sumo
$$
 C_\alpha'\ell^{\eta+\alpha}g\, k^{-1/3} B(k)/a
$$
más la excepción. En los retardos menores se usa la primera media de $|X_i|$, que da la misma cota con factor adicional $\ell^{\delta/3}$. Por la elección de $\tau$,
$$
 ng\sum_{k\ {\rm diádico},\,k<n}k^{-1/3}B(k)
 \le C_\tau ng \big(L+n^{1/6}\sqrt{gL}+n^{1/3}g\big)
 \le C_\tau' B(n)^2.
$$
El producto cruzado es precisamente $n^{2/3}g\sqrt{ngL}$. Tomando $\delta,\alpha<\eta/20$ se obtiene (2). Los tests tienen el alcance de prefijo sólo después de separar los retardos. El evento que justifica los topes puede depender del futuro.

### Extremos en celdas

En la misma geometría, para dos celdas deterministas de ancho $\le w_M$ y diferencia de centros $M\lambda_0+O_{\log}(w_M)$,
$$
 \mathbb E\sup_{x,y}
 \left|\sum_{i=1}^n (Z_i(x,y)-z_r(\lambda_0))\right|
       \le C''\ell^{4\eta/5}B(n).                                \tag{3}
$$
Se usa [02, §2, (TRm)] con [07, (B3)] como en [08, §5, prueba de (6)]. Se recorta un total de a lo sumo $c_0 M/4$ filas en cada borde, de modo que el soporte de lectura sigue estrictamente dentro, y los márgenes de los bloques son aún una fracción fija. La cantidad transferida es el módulo de la suma con el mismo centro en todas las restricciones. Al encontrar una geodésica de vértices en ambos bordes la canónica coincide en la tira. En el fallo de un borde se recorta conservando la tira. Así se cumple la condición de localidad para la recursión, con cota polinómica $2nL$. En los vértices de cada recorte se tiene una caja determinista con pendiente $\lambda'$ de diferencia relativa $O_{\log}(M^{-1/3})$ respecto de $\lambda_0$. Por [12, (3)] el cambio de centro es
$$
 \le C_\alpha\ell^\alpha K\,n g (r/M)^{1/3}+O(n\ell^{-A})
       \le C_\alpha'\ell^\alpha K\,B(n).
$$
Se toma $\alpha<\eta/10$. El factor polilogarítmico de la recursión sobre (2) se absorbe en (3). La prueba no ha evaluado (2) condicionalmente a unos extremos elegidos.
## 3. Ganancia simultánea a la altura siguiente

Fijados $\eta<\epsilon/3$ y $\tau<\epsilon/(3(P+1))$ con $P$ un grado que domina el número de filas, elegimos $0<d<\eta/100$. La hipótesis de §2 vale para tiras de $n\le\ell^{3d}$ por la cota $2nL$. Desde una altura de inducción $n_0\ge\lfloor\ell^{3d}\rfloor$ se pasa a $n_0<n\le\ell^d n_0$ con la misma potencia $\eta$. Se redondean las alturas. Hay un número acotado de pasos. Las constantes y los compactos de pendiente se pueden ampliar por factores fijos en el uso de las bandas anteriores.

Partimos la tira en $b=\lceil 2\ell^d\rceil$ grupos de números de bloques $n_j$ equilibrados, de modo que $\ell^d\le n_j\le n_0$. Los grupos primero y último se pagan por la hipótesis simultánea en la propia raíz, a costo
$$
 O(\ell^\eta b^{-\tau} B(n))=o(\ell^\eta B(n)),
$$
pues $B(n_j)\le C b^{-\tau}B(n)$. Para el grupo $j$ interior usamos como caja las filas de los tres grupos $j-1,j,j+1$, de altura $M_j\asymp n_j r$, entre los cortes de la canónica madre. Así toda la lectura se conserva. La partición se usa para tiras en cualquier lugar de una caja, no sólo en su centro.

Se redondea el tiempo de entrada de la canónica madre a la tira a un entero $u$ y su pendiente global a una malla de paso $\ell^{-P-3}$, de valor $\lambda_0$. Dados esos dos datos y las filas, por [08, (2)] las entradas de la caja de tres grupos están en una ventana determinista de radio $K w_{nr}$ centrada en el tiempo lineal predicho desde $u$. Al principio se admite error de una unidad. La duración difiere de $M_j\lambda_0$ en $\le K w_{M_j}$. Por tanto para cada grupo se usan $\le K b^{2/3}$ pares deterministas de celdas de ancho $w_{M_j}$ como en (3). Se cubre primero la entrada y después las salidas compatibles con esa celda inicial. La diferencia del centro para la pendiente redondeada en la suma de todos los grupos es $o(\ell^\eta B(n))$ por [12, (3)] y el paso de malla, pues $r\le\ell^P$. Si se permite un grado mayor en los parámetros temporales se aumenta el grado de la malla.

En cada grupo interior tomamos el máximo de los supremos de (3) para esos pares, recortado en
$C_2\ell^\eta B(n_j)$ con $C_2$ suficientemente grande. Esta variable $W_j$ depende sólo de los relojes de los tres grupos para los datos redondeados fijos. Domina el módulo de la suma del grupo con centro redondeado en los cortes verdaderos. En efecto, antes de recortar lo hace por las celdas, y el tope lo hace por la hipótesis simultánea en la madre y el pequeño cambio de centro. En una clase módulo tres las variables son independientes. Además,
$$
 \sum_j\mathbb E W_j
 \le K\ell^{4\eta/5} b^{5/3} B(n)=o(\ell^\eta B(n)),\qquad
 0\le W_j\le C_3\ell^\eta b^{-\tau} B(n).
$$
Para cada clase, usando $\mathbb E e^{W_j/R}\le1+(e-1)\mathbb E W_j/R$ con $R$ el último tope común, la probabilidad de superar $\ell^\eta B(n)/6$ es $\le\exp(-c b^\tau)$. Esto admite unión sobre todos los datos redondeados, tiras, reglas y alturas, un número polinómico. Se añaden las excepciones simultáneas ya citadas. Queda el paso inductivo. Como $n^\tau\le\ell^{P\tau}$, se concluye (1).

## 4. Primera aplicación y límite de este argumento

Para $F_i$ de [10, (7)] se tiene $g=q_r\ell^{-5/6}$ y $L=\ell^{\eta_1}q_r$ con $r=\lceil\ell^{3/2}\rceil$. Si se fijó una vez el tope con $\eta_1>0$, se puede usar para (1) un tope menor $\ell^\alpha q_r$, $\alpha>0$ arbitrario, sin cambiar la media más que en el error de [12, (2)] en una caja auxiliar de altura tan grande como se necesite. En esa caja los dos puntajes coinciden por [06, (3)] y [08, (5)] fuera de la excepción arbitraria. La misma igualdad vale simultáneamente en la ventana de interés. Tomando $\alpha$ pequeño, para $n\le C\ell^3/r$,
$$
 \left|\sum_{i=1}^n (F_i-\mu_r(\lambda))\right|
 \le C_\epsilon\ell^\epsilon\big(q_r+\sqrt{n q_r}\big).
$$
En efecto $g\le1$, $n^{1/6}g/\sqrt{q_r}\le C\ell^{-1/3}$. El enunciado general se usará también con puntajes de visitas completas y con incrementos de imponer cortes de [10, (3)]. Para una media del orden de $r/\ell$ y $r$ pequeño, el término $n^{2/3}g$ conduce a la escala $M^{2/3}/\ell$ para $M=nr$, salvo el factor $r^{1/3}$. Hacer pequeño ese factor no quita la fluctuación que puede producir la pendiente. Una mejora posterior tendrá que tratarla explícitamente o evitar la comparación con los mismos relojes.
