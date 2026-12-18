# Segunda lectura de los ensayos con umbral y de la omisión forzada

**13 de diciembre de 2026. Dictamen favorable** a la variante de [revisión de 89, §§3–7](revision_89.md), prefijo SHA-256 0d7dc3b1d641, y a [revisión de 93, §§1–4](revision_93.md), prefijo d7cce61290f8, incluida la elección de un umbral de duración **independiente de $J$**. No encontré una implicación inválida. En particular el signo estricto de (R1) se mantiene en los átomos. La lectura es en cajas y bandas deterministas o trasladadas por datos independientes de los relojes que intervienen.

En §§1–5 rehago los cálculos y las recuperaciones. En §§6–7 propongo dos mejoras separadas del dictamen, para otra revisión. La primera quita el resto de (R1) para todo umbral y da un rango polinómico de filas. La segunda identifica hasta un error de orden $1+J$ el logaritmo de la probabilidad del ensayo construido en [93, §§3–4](93_una_omision_forzada_en_tres_filas.md).

## 1. Dos tableaux antes de la llegada

En [revisión de 89, §3] se trabaja con $T=3\ell$, $\Lambda=\log(2+\ell)$, $n\le\Lambda^{C_0}$, $T/3\le u\le2T/3$, $v=T-u$, relojes independientes de tasa uno. El libre $L_n$ es el largo máximo de las cadenas de tiempos estrictamente crecientes y etiquetas no decrecientes en la caja. Para formar $N_2$ se cuenta una vez cada marca de llegada en el tercio central que tenga algún testigo óptimo con salto de dos o más etiquetas. Para $n<3$ la cuenta es cero. Las cadenas y sus testigos se miden por enumeración en la lista finita de marcas.

A tiempo $u$ determinista las dos palabras a izquierda y derecha son independientes y excluyen $u$. Para insertar una marca de etiqueta $j$ se usa Mecke con intensidad $du$ por fila. Escribimos $A_r=L_{[1,r]}([0,u))$ y $B_r=L_{[r,n]}((u,T])$, donde el subíndice denota la banda de filas del libre. El mejor peso sin esa marca es
$$
              D=\max_{1\le r\le n}(A_r+B_r).
$$
En efecto el prefijo en filas $\le r$ y el sufijo en filas $\ge r$ se concatenan, y para cualquier cadena hay un $r$ entre ambas etiquetas de corte, incluso con una parte vacía. El mejor peso usándola es $A_j+1+B_j$. Si un óptimo la utiliza inmediatamente después de una marca de etiqueta $\le j-2$, su prefijo alcanza $A_j$ en las filas hasta $j-2$, y su sufijo alcanza $B_j$. De $A_{j-2}+B_{j-2}\le D\le A_j+B_j+1$ sale la tolerancia uno. Se obtiene en la notación de (R2) el evento necesario
$$
 E_j=\{A_{j-2}=A_j,\ B_{j-2}-B_j\le1,\ D\le A_j+B_j+1,\ b\le A_j+B_j+1\}.
$$
En particular
$$
  \mathbb E[N_2\mathbf1_{\{L_n\ge b\}}]
              \le\int_{T/3}^{2T/3}\sum_{j=3}^n\Pr(E_j)\,du.
$$
La ley de $D$ en cada integrando es la del libre de duración $T$ sin ninguna llegada fijada.

En el tableau izquierdo los niveles se leen $A_1,\ldots,A_n$ y en el derecho $B_n,\ldots,B_1$, porque se invierten tiempo y etiquetas en la segunda palabra. La fórmula de [69, (4)](69_bordes_colas_superiores.md) asigna la masa de **un arreglo completo** de particiones entrelazadas, ya sumada sobre el tableau de registro. Sólo la forma terminal entra en esa masa. Si en un lado de duración $s$ se aumenta únicamente la primera longitud terminal en $e\ge0$, con los cambios interiores admisibles, el cociente de masas de imagen y partida es exactamente
$$
 \left(\prod_{k=2}^n\frac{z_1+e-z_k}{z_1-z_k}\right)
                   \prod_{p=1}^e\frac{s}{z_1+p},
   \qquad z_i=\lambda_i+n-i .
$$
El primer producto es $\ge1$. En los cambios de [revisión de 89, §3] se aumenta $A_{j-1}$ en $e_1$, $A_r$ para $r\ge j$ en $e_2$, $B_{j-1}$ en $f_1$ y $B_r$ para $r\le j-2$ en $f_2$. Se preserva cada entrelazamiento porque los aumentos de las primeras longitudes son no negativos y no decrecientes en el orden de niveles de cada tableau.

Sea $W=1+n/\sqrt T+(A_n-u)_+/\sqrt T+(B_1-v)_+/\sqrt T$. En ambos lados $z_1-s\le\sqrt T W$. En $W\le\sqrt T$, el logaritmo del cociente inverso para $e\le7J$ es a lo sumo $C J(\sqrt T W+J)/T$ por $\log x\le x-1$, con $J=\lfloor\sqrt T/W\rfloor\ge1$. Es un costo acotado. Se eligen $e_1,f_1\in[5J,6J]$ y $e_2,f_2\in[6J,7J]$ enteros. Hay $(1+J)^4\ge T^2/W^4$ elecciones. En $W>\sqrt T$ se fijan los cuatro aumentos iguales a dos y hay cuatro factores factoriales en total, con cociente inverso $\le C(1+W/\sqrt T)^4\le C' W^4/T^2$.

Denoto $S_r=A_r+B_r$. Por (R2), $S_{j-1}\ge S_j\ge\max(D,b)-1$. La ganancia en $j-1$ es $\ge10J$ y en los otros índices $\le7J$, o cuatro y dos en la segunda rama. El máximo de la imagen es único en $j-1$ y supera estrictamente $b$. Esto recupera $j$. Se leen $A_{j-2}$ y $B_j$ intactos. Los dos $A$ originales adyacentes a la derecha de $j-2$ coinciden con $A_{j-2}$, y los dos $B$ adyacentes a la izquierda de $j$ están en $\{B_j,B_j+1\}$. Quedan así a lo sumo cuatro posibilidades. Fijada una de ellas, las restas de valores en cada uno de esos cuatro niveles recuperan los cuatro aumentos, incluso los que se prolongan por niveles ulteriores. Se recuperan luego todos los datos originales y con ellos $W$ y la rama de la construcción. Los casos $j=3,n$ sólo acortan las listas.

Para cada original de masa $p$ la suma de las masas de sus imágenes **ponderadas por su propio $W^4$** es al menos $cT^2p$, pues $W$ sólo aumenta. La multiplicidad cuatro incluye el original, $j$ y la elección, así que sumando sobre cualquier restricción de los arreglos se obtiene (R3). Las probabilidades de los sucesos de imagen se evalúan en la ley de partida de los dos tableaux, por suma de masas sobre conjuntos. No se supone que las configuraciones transformadas conserven esa ley.

## 2. Masas terminales, dos puntos y colas

Los niveles inmediatamente anteriores a $z$ tienen coordenadas con escalera $z_{i+1}\le y_i<z_i$ para $i=1,\ldots,n-1$. El orden estricto entre los $y_i$ es automático. En el Vandermonde de los $y_i$ se usan columnas de grados descendentes $n-2,\ldots,0$ de factoriales descendentes mónicos. Sumar cada fila del determinante en su intervalo y aplicar la diferencia finita de $(x)_{k+1}$ da el determinante de diferencias entre filas consecutivas del Vandermonde de $z$, sin la columna constante, dividido por $(n-1)!$. Añadir la fila final y la columna constante da $\Delta(z)/(n-1)!$ con signo positivo. Por inducción el número de arreglos bajo el terminal es $\Delta(z)/\prod_{k=1}^{n-1}k!$. Así se obtiene la ley con dos Vandermondes y el peso de Poisson de [revisión de 89, §4].

Con $w_s,P_k,\phi$ de esa sección, para $Z_0$ Poisson de media $s$ se tiene
$$
 \mathbb E[e^{\alpha Z_0}(1+r)^{Z_0}(1+q)^{Z_0}e^{-s(r+q)}]
  = e^{s(e^\alpha-1)} e^{s(e^\alpha-1)(r+q)}e^{s e^\alpha r q}.
$$
Los coeficientes se pueden extraer bajo la esperanza por los momentos exponenciales de todo orden. En $\alpha=0$ da exactamente las normas que hacen ortonormales los $P_k$. El cuadrado del determinante de los vectores $\phi$ da la masa terminal en orden estricto, con normalización uno por Cauchy–Binet. Se puede aplicar primero en un conjunto finito de enteros y dejarlo crecer. El término bilineal en dos sitios distintos $x,y$ da
$$
             \|\phi(x)\|^2\|\phi(y)\|^2
                         -\langle\phi(x),\phi(y)\rangle^2 .
$$
Por ello la media de la suma sobre pares ordenados distintos de $f(z_i)g(z_j)$ se acota por el producto de las medias de las sumas individuales para dos funciones no negativas, también sin soporte finito por truncación.

Al extraer el coeficiente $r^k q^k$ de la generadora, el término mixto de grado $k-l$ en cada variable da, tras la normalización,
$$
 e^{s(e^\alpha-1)+k\alpha}
       \binom{k}{l}\frac{[s(e^\alpha-1)^2 e^{-\alpha}]^l}{l!}.
$$
Se usa $(e^\alpha-1)^2e^{-\alpha}=4\sinh^2(\alpha/2)$, $\binom{k}{l}\le k^l/l!$ y la cota de la suma por el cuadrado de la serie de $e^{\sqrt a}$. Como $k\le n-1$, el centrado compensa $k\alpha$ y queda (R4). La pareja terminal de índices $1,2$ contribuye uno de los sumandos positivos de la estimación de pares con exponentes aplicados a $z_i-n+1-s$. Es crucial el desplazamiento de la segunda variable, que allí es $\lambda_2-1-s$.

Para $0<s\le T$ y $0\le\alpha\le1$ el logaritmo de (R4) queda acotado por $\log n+C T\alpha^2+C\sqrt{nT}\alpha$. En Chernoff a exceso $r\sqrt T$ se toma $\alpha=c\min(r/\sqrt T,1)$, primero con $c$ chico y luego $r\ge C_1\sqrt n$. Esto deja exponente $\le-c'\min(r^2,r\sqrt T)$, absorbiendo también $\log n$ para $1\le n\le T$. Por integración, para todo orden fijo $k>0$,
$$
       \mathbb E W^k\le C_k n^{k/2}\qquad (1\le n\le T),          \tag{A}
$$
pues $1+n/\sqrt T\le2\sqrt n$. Con $k=4$ y (R3) se obtiene (R1) para $b=-\infty$ sin resto. Para una cota con resto y $(n+\Lambda)^2$ se puede cortar $W$ en $C_A\sqrt{n+\Lambda}$ y usar (A) con $k=8$ en Cauchy–Schwarz en el fallo.

## 3. Umbrales y recuperación en el rango alto de la prueba revisada

Escribo $p_b=\Pr(L_n>b)$ y $z=(b-T)_+/\sqrt T$. Cuando $z>C_A\sqrt{n+\Lambda}$ basta aplicar la cola de §2 al nivel $C_A\sqrt{n+\Lambda}/2$, y Cauchy–Schwarz con la cuenta de todas las marcas, de norma segunda $\le nT+\sqrt{nT}$. Tomando $C_A$ suficientemente grande el costo es $O_{A,C_0}(T^{-A})$. Para el rango complementario, los primeros $\lfloor\sqrt T/(1+z)\rfloor$ enteros estrictamente mayores que $T+z\sqrt T$ son $\le2T$ para $T$ grande. El costo de Poisson en cualquiera de ellos es
$$
 I_T(k)=k\log(k/T)-k+T
 \le \frac{(k-T)^2}{2T}\le z^2/2+1.
$$
Se integró $\log(1+x)\le x$. Por Stirling aplicado a una sola fila resulta (R5), también si $b<T$. Para $z\le D_0\sqrt n$ se separa en (R3) el suceso $W\le D_1\sqrt n$ y su complemento. La parte del momento cuarto del complemento es $\le C n^2 e^{-cD_1^2n}$ por §2 y (A) para todo $T$ suficientemente grande en el rango polilogarítmico. Se elige $D_1$ según $D_0$ para que quede acotada por $C n^2 p_b$.

### 3.1. Restricción a (R6)

En $D_0\sqrt n<z\le C_A\sqrt{n+\Lambda}$ ponemos $Z=z\sqrt T$. Se aplica (R3) a los originales de $E_j$ excluidos de (R6). Las siguientes condiciones se evalúan sobre las imágenes en esa desigualdad.

* Si una coordenada terminal primera excedía su duración en más que $D_2 Z$, la $W$ de imagen supera $D_2z$. En general la parte $W>D_2z$ cuesta en el momento cuarto $\le C n^2 e^{-cD_2^2z^2}$ por (A) y §2, absorbible en $C n^2p_b$ por (R5).
* Si $A_{j-2}<u+Z/10$, entonces $B_1\ge B_j>v+0.9Z-1$ por (R2), y sigue así en la imagen. Para la otra minoración se invierten los papeles. Con $s\le2T/3$, $\alpha=1.35 z/\sqrt T$, (R4) y Chernoff, el coeficiente cuadrático es a lo sumo $-0.9(1.35)+(1.35)^2/3=-0.6075$.
* Si la segunda longitud $U_2$ del lado izquierdo supera $u+Z/20$, sigue superándolo porque los cambios sólo afectan primeras longitudes. Además $A_n+B_1\ge D>b$ en la imagen. En la ley de los tableaux se usan la independencia entre lados y la cota de dos puntos en el izquierdo. Con $\alpha=z/\sqrt T$, $\beta=\alpha/20$, se obtiene $e^{-\alpha Z-\beta(Z/20-1)} M_u(\alpha)M_v(\alpha)M_u(\beta)$. El término cuadrático es $(-1/2-1/400+(u/T)/800)z^2$, a lo sumo $-(1/2+1/800)z^2$. Para $V_2$ se usa $v$ en vez de $u$ en el último sumando.

En las dos últimas cuentas los errores son $O(z\sqrt n+\log n+z^3/\sqrt T+z/\sqrt T)$ por Taylor en (R4). Al elegir $D_0$ suficientemente grande y después $T$ grande, en ambas queda un margen $c z^2$ por encima del costo $z^2/2$. En $W\le D_2 z$ se paga entonces $\le C z^4 e^{-(1/2+c)z^2}\le C p_b$ en el momento cuarto. La unión sólo usa los dos lados y los tipos de fallo. El índice $j$ ya fue pagado por la multiplicidad de (R3).

### 3.2. Imágenes de los originales retenidos

Sea $J=\lfloor\sqrt T/z\rfloor$. Los aumentos terminales son ambos $7J$. Con los dos topes sobre primeras longitudes, el logaritmo del cociente inverso de masas está acotado por $C J(Z+n+J)/T=O(1)$. Las disminuciones anteriores a esos niveles no cambian la masa terminal.

En la izquierda sea $H=\lceil u+Z/20\rceil$ y $A_0=0$. El número de elecciones para disminuir el tramo desde $r$ hasta $j-2$ es
$$
     d_r=(A_r-\max(A_{r-1},H))_+
                =(A_r-H)_+-(A_{r-1}-H)_+ .
$$
La suma es $(A_{j-2}-H)_+\ge Z/20-1$. Para $1\le h\le d_r$ la primera longitud al inicio del tramo, después de restar $h$, es al menos la anterior y al menos $H$. Las siguientes del tramo conservan su orden y siguen por encima de $H$ en sentido débil. Como todas las segundas longitudes de los niveles son $\le U_2\le H$, también se cumplen los entrelazamientos hacia el nivel siguiente, incluido el último borde del tramo. La derecha se verifica en el orden $B_n,\ldots,B_j$ con $B_{n+1}=0$ y techo para las segundas longitudes $\lceil v+Z/20\rceil$. El cálculo vale también cuando sólo hay un nivel disponible en uno o en ambos lados.

Las disminuciones sólo afectan competidores de $j-1$. Por tanto el máximo de la imagen sigue siendo único allí y estricto sobre $b$. Al leer $j$, restar $7J$ en $A'_j$ y $B'_{j-2}$ recupera $A_j,B_{j-2}$. Se conocen $A_{j-1}=A_{j-2}=A_j$ y quedan a lo sumo cuatro opciones para $B_{j-1},B_j$ dentro de $\{B_{j-2}-1,B_{j-2}\}$. Las diferencias en los índices $j-2,j$ de las disminuciones recuperan sus dos magnitudes, y las del índice $j-1$ recuperan los aumentos libres. Dados los dos índices iniciales de las disminuciones, se invierten todos los cambios. Hay a lo sumo $4n^2$ preimágenes con elecciones. Por otro lado se hicieron al menos $c J^2 Z^2\ge c'T^2$ elecciones por original, usando $J\ge\sqrt T/(2z)$. Sumando las masas se obtiene $C n^2p_b/T^2$ para la suma en $j$. La integración en $u$ completa (R1).

## 4. Cuenta ponderada de las parejas en [revisión de 89, §7]

Fijados la llegada y el índice de salida $i$, la única marca anterior candidata es la última de esa fila antes de la llegada. Cualquier marca posterior de la misma fila aún anterior a la llegada podría insertarse. Para distancia dos hay un único $i=j-2$ y se paga por (R1). Para distancias al menos tres el peso agregado por llegada está acotado por $n^{d+1}$ para exponente $d\ge0$ y es necesario el suceso de (R2) con $j-3$ en vez de $j-2$.

En la transformación de seis elecciones son suficientes los cambios siguientes, escritos en el orden de niveles de cada tableau.

* En $A_{j-2},A_{j-1},A_j$ se usan los intervalos enteros $[0,J]$, $[5J,6J]$, $[6J,7J]$.
* En $B_{j-1},B_{j-2},B_{j-3}$ se usa $[5J,6J]$ y luego una pareja ordenada de $[6J,7J]$.

El último aumento de cada lista se prolonga hasta su terminal. Hay al menos $c J^6$ elecciones. El competidor más favorecido fuera de $j-1$ podría ser $j-2$, con aumento $\le8J$ frente a $\ge10J$. Se recupera $j$. El $A_{j-3}$ intacto fija los tres originales de la izquierda, y $B_j$ deja a lo sumo $2^3$ opciones en la derecha. De las restas en esos sitios se recuperan todos los aumentos. Para $J=\lfloor\sqrt{T/(n+\Lambda)}\rfloor$ en $W\le C_A\sqrt{n+\Lambda}$ el costo de masas es acotado y la integración da $C_A n^{d+1}(n+\Lambda)^3 p_b/T^2$. Se pueden absorber el peso y las uniones del fallo eligiendo primero su grado, pues $n$ es polilogarítmico. Así se verifica §7. Si $b=-\infty$, el resto se absorbe también en la cota principal. Para integrar un umbral independiente, basta condicionar en él antes de iniciar la prueba. Esa operación no se justifica por sí sola para una banda elegida con sus relojes.

## 5. Segunda lectura de [revisión de 93](revision_93.md)

### 5.1. Omitir la última fila

Una marca propia de la fila $i$ aumenta $F_i$ en uno porque se puede agregar a una cadena óptima de las primeras $i$ filas. Si el aumento viene de $F_{i-1}$ se toma el máximo de su valor nuevo y el valor anterior de $F_i$. Esto da la recurrencia con reflexión de $W_i$. En las filas desde la segunda, los aumentos de la salida en la segunda fila del sistema corto están incluidos en los del largo. Si hay inclusión de las entradas de una fila, las subidas propias son las mismas y las bajadas adicionales del sistema largo sólo reducen su $W_i$. En una bajada compartida que el sistema corto transmite por estar en cero, el largo también está en cero y la transmite. Por tanto se propagan la inclusión y el orden de las diferencias, lo que da $\mathbb EW_i\le\mathbb EW_{i-1}$ para $i\ge3$ por traslación en filas.

En [91, (1)](91_dos_tableaux_y_el_indice_del_salto.md) las subidas y los pasos de cero a cero en el proceso directo se corresponden al invertir con las bajadas y pasos de cero a cero. El balance detallado de la geométrica conserva la ley de esta cadena con épocas y lazos. La salida tiene así tasa $\lambda$ y ley de Poisson, y es independiente de las siguientes filas aún no usadas. Con $\lambda=1+\sqrt{m/u}$, $u=m\ell-1$,
$$
 (m-1)\mathbb E W_m(u)
        \le\mathbb E F_m(u)-u\le2\sqrt{mu}.
$$
No se ha multiplicado una ley de salida por la del estado inicial para calcular la esperanza. Luego $\mathbb E W_m(u)\le4\sqrt\ell$ incluso para $m=2$.

La inserción debe usarse sin inversión para que la primera longitud de nivel $r$ sea $F_r(u)$. En las formas de [69, §2], fijadas todas las demás longitudes, $\lambda^{(m-1)}_1$ recorre desde $\max(\lambda_2^{(m)},\lambda_1^{(m-2)})$ hasta $\lambda_1^{(m)}$ en enteros, con nivel cero interpretado como cero. La condición con la segunda longitud del mismo nivel está incluida, ya que ésta no supera $\lambda_2^{(m)}$. La masa depende sólo de la forma terminal, por lo que $W_m$ es uniforme entre cero y el diámetro entero $D$ y $\mathbb ED=2\mathbb EW_m$. Por convexidad,
$$
       \Pr(W_m=0)\ge(1+8\sqrt\ell)^{-1}.
$$
En la unidad final, independientemente, hay exactamente una marca de $m-1$ y ninguna de $m$ con probabilidad $e^{-2}$. El empate permite sumar la de $m-1$. Toda cadena no vacía del plano que contribuye a la salida tiene que recoger alguna marca de $m$ por [59, §2](59_transferencia_osbd.md), luego terminó antes de esa unidad. La vacía vale cero. Esto verifica [93, (1)].

### 5.2. Las tres filas y las dos marcas especiales

Por [69, (4)] aplicado en el orden invertido, para $E_2(v)$ de [70, (4)](70_bordes_orden_exacto.md) las tres primeras longitudes son iguales. Fijada la forma terminal queda sólo la elección de $\lambda^{(2)}_2$ entre $\lambda^{(3)}_3$ y $\lambda^{(3)}_2$, con $z_2-z_3$ posibilidades. La escalera suma tres. Para $Y_i$ independientes de ley Poisson de media $v$ se obtiene
$$
 \Pr(E_2(v))=v^{-3}\mathbb E\left[
    \mathbf1_{\{Y_1>Y_2>Y_3\}}
      (Y_1-Y_2)(Y_1-Y_3)(Y_2-Y_3)^2\right].
$$
Para $v$ grande, el cuarto momento centrado $v+3v^2$ y Hölder dan la cota superior $C/v$. En tres intervalos de cuentas centradas separados por múltiplos de $\sqrt v$, de ancho comparable a $\sqrt v$, el límite normal da probabilidad minorada y el producto es $\gtrsim v^2$. Para $v$ acotado basta el vacío y la cota uno. Resulta la comparabilidad con $(1+v)^{-1}$.

Para cada unidad $[n,n+1]$ contenida en $[b/3,2b/3]$, las condiciones izquierda y derecha se leen desde la unidad, con inversión de filas y tiempo sólo en la izquierda. La igualdad del libre con una cuenta extrema en un lado completo implica la de todo tramo requerido, anteponiendo o agregando las marcas de esa misma fila en el complemento. Si la punta variable es una marca se usa un solo lado del corte para ella. Los tres tramos son independientes a $n$ fijo. Las dos marcas especiales en la unidad tienen probabilidad $e^{-3}/4$ con todas las demás prohibidas en ella. El costo total está entre $c/b^2$ y $C/b^2$.

Para marcas de tiempos $x\in I_1=[0,b/4]$ en la primera fila e $y\in I_3=[3b/4,b]$ en la tercera el libre restringido a $[x,y]$ es exactamente $N_1([x,n])+2+N_3([n+1,y])$. Esto se alcanza conservando ambas puntas y las dos marcas especiales. Perder cualquiera de las especiales cuesta al menos uno. Elegir ambas excluye toda marca de la segunda fila por orden y por vacío entre ellas. Toda visita a la segunda de una cadena que usa las dos puntas está entre las puntas. Así la sustitución mejora en al menos uno y conserva el exterior. Para el intervalo entero se aplica la misma descomposición. Dos unidades favorables exigirían que todo óptimo use una marca de la tercera fila antes de otra de la primera. Por tanto son incompatibles. Se suman probabilidades sobre las unidades incluso si son contiguas.

### 5.3. Oscilaciones después de imponer el ensayo

Para un lado de longitud $v\asymp b$, orientado desde la unidad, la condición es $E_2(v)$. La ley de ese lado dado el ensayo entero se obtiene condicionando sólo en $E_2(v)$. Para un evento $H$ sobre los incrementos de $[w,2w]$ con $w=v/2^j\ge1$, la inclusión en $E_2(w)$ y la independencia original dan
$$
 \Pr(H\mid E_2(v))\le\frac{\Pr(E_2(w))}{\Pr(E_2(v))}\Pr(H)
                                       \le C(v/w)\Pr(H).
$$
El supremo de las desviaciones de todas las cuentas de subintervalos de una fila se acota por dos veces el máximo de la martingala centrada en módulo desde el inicio del tramo, incluyendo límites laterales. Por Doob en cuarto momento, con umbral $K\sqrt v(w/v)^{1/8}$ la probabilidad condicional de superarlo está acotada por
$$
       C K^{-4}\frac vw
                      \frac{w+3w^2}{v^2 (w/v)^{1/2}}
                  \le C' K^{-4}(w/v)^{1/2}.
$$
En el resto cuya longitud pertenece a $[1,2)$ basta el factor $Cv$ por el condicionamiento y el umbral $K v^{3/8}$, de costo $O(K^{-4}v^{-1/2})$. Las probabilidades y los umbrales divididos por $\sqrt v$ son sumables, también tras unir sobre las filas y los dos lados. La unidad aporta un error acotado. Usando las piezas de cada subintervalo con puntas complementarias en sus uniones se obtiene un $C_0$ numérico con probabilidad condicional al menos $1/2$. Así, al sumar los ensayos incompatibles, el suceso con oscilaciones de los relojes iniciales cuesta al menos $c/b$.

### 5.4. Cambio de intensidades con un umbral absoluto

Denotemos por $\mathcal H_{b,J}$ el evento de que se cumple alguno de los ensayos de [93, §3] y además [93, (2)] en la configuración observada, con $C_*=C_0+2$. Este evento es intrínseco a los tres relojes. La construcción por superposición se usa para minorar su probabilidad en la ley aumentada. La densidad posterior se aplica al evento en los relojes **agregados**, sin requerir que se puedan distinguir las marcas añadidas.

En cada uno de los dos tramos reforzados se añade independientemente un Poisson de tasa $4J/\sqrt b$, de media total $a=J\sqrt b$. Las adiciones conservan la unidad especial y las igualdades de los dos lados, pues se agregan en cada lado a la fila cuya cuenta ya alcanzaba el libre y el máximo no puede aumentar más que el número agregado.

Si $\sqrt b\ge64J$, por Doob en segundo momento la probabilidad de que alguna oscilación centrada adicional exceda $\sqrt b$ es $\le 32a/b\le1/2$, incluyendo los dos procesos. Si $\sqrt b<64J$ y $b\ge9$, entonces $a<64J^2$ y $k=\lfloor a\rfloor\ge1$. Se divide **cada tramo** en $k$ partes de igual longitud. El costo de pedir exactamente una adición por parte, para un tramo, es
$$
                     e^{-a}(a/k)^k\ge e^{-a}.
$$
La cuenta de cualquier subintervalo difiere de la fracción proporcional de $k$ en a lo sumo dos por las partes extremas. Pasar de $k$ a $a$ cuesta menos de uno y $3\le\sqrt b$. Se incluyen subintervalos degenerados y se recorta al tramo reforzado si se lo cruza. Las dos exigencias sobre los procesos añadidos son independientes entre sí y de los ensayos iniciales. En los dos casos la ley aumentada da a $\mathcal H_{b,J}$ probabilidad al menos $c b^{-1} e^{-128J^2}$, con $b$ mayor que una constante numérica.

Para $N=N_1(I_1)+N_3(I_3)$ en la configuración agregada, la densidad de la ley aumentada respecto de la original es
$$
                  e^{-2J\sqrt b}(1+4J/\sqrt b)^N .
$$
En $\mathcal H_{b,J}$ se tiene $N\le b/2+2(J+C_*)\sqrt b$ por [93, (2)]. El logaritmo de la densidad es $\le8J(J+C_*)$ por $\log(1+x)\le x$. Entonces la probabilidad original es al menos la aumentada multiplicada por $e^{-8J(J+C_*)}$. Se demuestra la precisión de [revisión de 93, §4] con
$$
 \Pr(\mathcal H_{b,J})\ge c b^{-1}e^{-C J^2}
             \qquad (b\ge b_0,\ J\ge1)
$$
para $c,C,C_*,b_0$ numéricos. Es uniforme en los parámetros deterministas. No afirma un único evento para todos los $J$ o para una terna escogida con sus relojes.

---

## 6. Mejora separada para (R1). Eliminar el resto para todo umbral

Propongo la siguiente extensión de [revisión de 89, §§3–7] para segunda lectura. Sea $T\ge1$, con el tercio central y $N_2$ de §1. Para $1\le n\le T$ entero y todo $b\in\mathbb R\cup\{-\infty\}$,
$$
           \mathbb E[N_2\mathbf1_{\{L_n\ge b\}}]
                         \le \frac{C n^2}{T}\Pr(L_n>b).            \tag{B}
$$
Para el peso $P_d$ de §4, suma de $(j-i-1)^d$ sobre las parejas distintas realizadas en algún óptimo con salto de al menos dos y llegada central, se tiene
$$
   \mathbb E[P_d\mathbf1_{\{L_n\ge b\}}]
                \le \frac{C_d n^2}{T}\Pr(L_n>b)
             \qquad (d\ge0,\ n^{2d+3}\le T).                     \tag{C}
$$
El caso del umbral independiente sigue por mezcla. La uniformidad en $b$ requiere tratar incluso el régimen $b/T\to\infty$. Allí se permiten empates en la recuperación y se cobra la multiplicidad usando los intervalos entre máximos consecutivos.

### 6.1. Dos cotas de comparación

Se conserva la notación de §§1–4, en particular $W$ y $p_b$, y se asume $n\ge3$. Para $h=2,3$ sea $E_j^{(h)}$ la condición de (R2) con $j-h$ en vez de $j-2$, donde $h+1\le j\le n$. Se tiene $E_j^{(3)}\subset E_j^{(2)}=E_j$ por monotonía. Para cualquier familia de subconjuntos de arreglos $F_j\subset E_j^{(h)}$ vale
$$
 \sum_j\Pr(F_j)\le \frac C{T^h}\,
      \mathbb E[W^{2h}\mathbf1_{\mathcal I_h}],
           \qquad \mathcal I_h\subset\{D>b\},                    \tag{D}
$$
donde $\mathcal I_h$ es la unión de imágenes de las transformaciones siguientes. Para $h=2$ se usa exactamente el cálculo de §1, válido sin corte superior de las primeras longitudes. Para $h=3$, en $W\le\sqrt T$ se usa §4 con $J=\lfloor\sqrt T/W\rfloor$, con costo acotado por §1 y al menos $c T^3/W^6$ elecciones. En $W>\sqrt T$ se eligen los aumentos $(1,3,3)$ en $A_{j-2},A_{j-1},A_j$ y $(3,3,3)$ en $B_{j-1},B_{j-2},B_{j-3}$, prolongados al final de cada lista. El índice $j-1$ gana seis y los demás a lo sumo cuatro. Se recupera igual que en §4 y hay seis factores factoriales de costo inverso conjunto $\le C W^6/T^3$. La suma ponderada como en §1 prueba (D).

Para $b\ge T$ usaremos
$$
 Z=b-T,\qquad r=Z/\sqrt b,\qquad
 I=b\log(b/T)-b+T,\qquad
          p_b\ge \frac{c\,T}{b(1+r)}e^{-I}.                     \tag{E}
$$
Para demostrar la última cota basta una fila. Se suman los primeros $k=\max(1,\lfloor\sqrt b/(1+r)\rfloor)$ enteros estrictamente mayores que $b$. Para $0<t\le k$,
$$
 I_T(b+t)\le I+t\log(b/T)+t^2/(2b).
$$
Si $k\ge2$, entonces $Z/b\le1/2$ y $k\log(b/T)\le 2kZ/b\le2$. Si $k=1$ se paga a lo sumo $\log(b/T)$. Siempre $k\le\sqrt b$ y los enteros están en $[b,2b]$. Por Stirling cada masa es $\ge c b^{-1/2}e^{-I}T/b$. Como $k\ge\sqrt b/(2(1+r))$ se obtiene (E).

### 6.2. Umbrales hasta $r\le D_0\sqrt n$

Fijaremos una constante numérica $D_0$ suficientemente grande en §6.3. Para $b<T$, incluyendo $-\infty$, se toma $r=0$ y se usa $p_b\ge p_T$. Para $b\ge T$ y $r\le D_0\sqrt n$ la razón $b/T$ es acotada en términos de $D_0$, pues $(b/T-1)^2/(b/T)=r^2/T\le D_0^2$. Por $I\le Z^2/(2T)$ y (E) se obtiene en todo este rango $p_b\ge e^{-C_{D_0} n}$.

Para $D_1$ bastante grande, §2 y $n\le T$ dan
$$
    \Pr(W>D_1\sqrt n)
              \le C e^{-c\min(D_1^2n,D_1\sqrt{nT})}
              \le C e^{-c D_1 n}.
$$
Eligiendo $D_1$ según $D_0$, por Cauchy–Schwarz y (A) resulta $\mathbb E[W^{2h}\mathbf1_{\{D>b\}}]\le C n^h p_b$. Entonces (D) da
$$
         \sum_j\Pr(E_j^{(h)})\le C n^h p_b/T^h.                 \tag{F}
$$

### 6.3. Umbrales altos. Desviaciones conjuntas sin desarrollo en $\log(b/T)$

Sea $b>T$ y $r>D_0\sqrt n$. Escribo $X=A_n-u$, $Y=B_1-v$ en unidades sin dividir por $\sqrt T$, y $U_2,V_2$ para las segundas longitudes terminales. En los sucesos $E_j=E_j^{(2)}$ retengamos
$$
 \begin{split}
 X,Y&\le 2Z,\\
 A_{j-2}&\ge u+Z/10,\qquad B_j\ge v+Z/10,\\
 U_2&\le u+Z/20,\qquad V_2\le v+Z/20.
 \end{split}                                                      \tag{G}
$$
Sea $F_j$ la parte excluida de $E_j$. Afirmo que
$$
             \sum_j\Pr(F_j)\le C T^{-2} p_b e^{-c r^2}.          \tag{H}
$$

Usamos (D) con $h=2$. Toda imagen de estos originales cumple $X+Y>Z$, pues $A_n+B_1\ge D>b$. Además en la imagen se verifica por lo menos una de las cuatro condiciones
$$
 X>0.9Z-1,\quad Y>0.9Z-1,\quad
 U_2-u-1>Z/20-1,\quad V_2-v-1>Z/20-1 .
$$
Para la segunda línea de (G) se usó el otro lado de la suma en (R2). Los fallos de la primera línea ya están cubiertos por el mismo tope $0.9Z-1$. Se aplican estas condiciones en la ley de los tableaux, como en §3.

Sean $\alpha=\log(b/T)$, $\beta=Z/(100b)$, $\delta=1/\sqrt b$, $\psi(t)=e^t-1-t$. Para estimar el peso de (D) se usa
$$
 W^4\le C\left[n^2+(b/T)^2(e^{\delta X}+e^{\delta Y})\right].   \tag{I}
$$
En efecto $x_+^4\le C b^2 e^{x/\sqrt b}$ y $1+n/\sqrt T\le2\sqrt n$. Verificaré la cota $C\exp(-I-c r^2)$ para la probabilidad de cada una de las cuatro alternativas junto con $X+Y>Z$, y también para la esperanza de su indicador multiplicado por $e^{\delta X}$ o $e^{\delta Y}$.

Se usa Chernoff con $\alpha$ en la suma y $\beta$ en la condición adicional. Las generadoras de las primeras longitudes se acotan por (R4), con la estimación de dos puntos de §2 cuando interviene la segunda de un lado. Sin la condición adicional ni el peso exponencial, el exponente de los términos de tipo Poisson es exactamente
$$
                  -\alpha Z+T\psi(\alpha)=-I .
$$
Si la condición adicional es sobre la primera longitud del lado de duración $s$, la variación del exponente de esos términos es
$$
 \begin{split}
    &-\beta(0.9Z-1)+s[\psi(\alpha+\beta)-\psi(\alpha)]\\
    &\qquad= -(0.9-s/T)\beta Z+\beta+(s/T)b\psi(\beta)
             \le -(0.9-2/3)\beta Z+\beta+b\beta^2 .
 \end{split}
$$
Si es sobre la segunda longitud, se agrega en cambio
$$
           -\beta(Z/20-1)+s\psi(\beta)
                         \le-\beta Z/20+\beta+b\beta^2 .
$$
Ambos cambios son $\le -c_0 r^2+1$ para un $c_0>0$ numérico por la elección de $\beta$. La inclusión del peso exponencial sobre una primera longitud cambia $s\psi(t)$ a $s\psi(t+\delta)$ con $t=\alpha$ o $\alpha+\beta$. El incremento es
$$
 s[(e^t-1)\delta+e^t\psi(\delta)]\le C(r+1),
$$
porque $s(e^t-1)\le C(Z+b\beta)$, $s e^t\le C b$ y $\delta\le1$.

Para todos los parámetros utilizados en (R4) los términos restantes suman a lo sumo $3\log n+C\sqrt n(r+1)$. En efecto
$$
 \sqrt T\sinh(\alpha/2)=r/2,\qquad
 \sqrt T\big[\sinh((\alpha+\beta+\delta)/2)-\sinh(\alpha/2)\big]
                \le C\sqrt b\,(\beta+\delta)\le C(r+1).
$$
Para la segunda longitud basta $\sqrt T\sinh(\beta/2)\le C r$. Se absorben todos esos errores al tomar $D_0$ grande, ya que $r>D_0\sqrt n$. Se obtiene el exponente anunciado, sin acotar $\alpha$ por una constante. Finalmente $n\le r^2$ y $b/T\le 2+4r^2$, usando $r^2\ge b/4$ si $b\ge2T$. Los factores de (I) y de la comparación (E) son por tanto polinomios en $1+r$ y se absorben en parte del margen exponencial. Esto prueba (H).

### 6.4. Transformaciones con y sin unicidad del índice

En los originales que satisfacen $E_j$ y (G), se mantienen las dos disminuciones de §3.2. Hay al menos $c Z$ elecciones de cada lado por la segunda línea de (G). Los cambios terminales se eligen de la siguiente manera.

1. Si $Z\le T$, se usa $J=\lfloor T/Z\rfloor$, $e_2=f_2=7J$ y los dos aumentos libres $e_1,f_1\in[5J,6J]$ de §3.2. El logaritmo de la pérdida de masa es $\le C J(Z+n+J)/T\le C'$ ya que $Z\ge D_0\sqrt{nT}$. El máximo es único en $j-1$.
2. Si $Z>T$, se elige $e_1=e_2=f_1=f_2=1$. Los dos factores factoriales dan cociente de masas de imagen y partida $\ge c(T/b)^2$ porque $u,v\ge T/3$ y las primeras longitudes con escalera más uno son a lo sumo $2b$ por (G) y $n\le T$. No se exige unicidad.

Así la suma de las masas de las imágenes con elecciones es $\ge c T^2$ veces la masa original en los dos casos, pues $J^2 Z^2\ge T^2/4$ en el primero y $Z^2(T/b)^2\ge T^2/4$ en el segundo.

En el segundo caso sea $p=j-1$. En la imagen $S'_p=S_p+2\ge\max(D,b)+1$. Toda otra suma sube a lo sumo uno, luego $p$ pertenece al conjunto $\mathcal M$ de máximos de la imagen, con $D'>b$. En los dos tramos disminuidos toda suma sube a lo sumo cero, pues la disminución es al menos uno. Por tanto **ningún otro máximo de la imagen está en esos tramos**.

Dado un candidato $p\in\mathcal M$, sean $p^-,p^+$ los máximos vecinos a izquierda y derecha, usando $0,n+1$ en ausencia de vecino. El tramo disminuido a izquierda termina en $p-1$ y su inicio es $>p^-$. En la derecha comienza, en el orden de índices ordinario, en $p+1$ y termina antes de $p^+$. La cantidad de parejas de sitios que pueden delimitar ambos tramos es a lo sumo $(p-p^-)(p^+-p)$. Para $p$ y esos dos sitios fijos, la recuperación de §3.2 sigue válida porque se conocen los aumentos terminales. Quedan a lo sumo cuatro preimágenes. En total la multiplicidad se acota por
$$
   4\sum_{p\in\mathcal M}(p-p^-)(p^+-p)
          \le 4\left(\sum_{p\in\mathcal M}(p-p^-)\right)
                 \left(\sum_{p\in\mathcal M}(p^+-p)\right)
          \le 4 n^2 .
$$
Esto cubre los empates con el mismo costo que en el caso único. Por suma de masas e inclusión en $\{D>b\}$ resulta $\sum_j\Pr(E_j\cap\text{(G)})\le C n^2 p_b/T^2$, donde (G) se entiende con el índice $j$ de cada término. Con (F), (H) y la integración de Mecke se concluye (B).

### 6.5. El peso de saltos más largos

En el rango de (F) la contribución de las distancias al menos tres, antes de integrar, es a lo sumo $C n^{d+4}p_b/T^3$, porque el peso por llegada es $\le n^{d+1}$. En el rango alto, la parte excluida de (G) se paga mediante $n^{d+1}$ veces (H), a lo sumo $C_d n^2 p_b/T^2$ pues $r^2\ge n$.

Para $E_j^{(3)}$ en (G) se tiene $A_{j-3}=A_{j-2}=A_j$. Mantengamos §6.4 excepto por la disminución de la izquierda. Para un inicio $k\le j-3$ usemos el número $d_k$ de §3.2. Se disminuye el tramo $A_k,\ldots,A_{j-3}$ en $a$ y el valor $A_{j-2}$ en $a'$ con
$$
                 1\le a'\le a\le d_k .
$$
El orden se mantiene, también entre los dos valores finales del tramo por la igualdad original. Se conserva la cota inferior $H$ donde se disminuyó. La cantidad de elecciones es
$$
     \sum_{k=1}^{j-3}\frac{d_k(d_k+1)}2
                 \ge\frac{(\sum_{k=1}^{j-3}d_k)^2}{2n}
                 \ge c\, Z^2/n .
$$
La suma de masas de imágenes con elecciones se multiplica así por al menos $c T^2 Z/n$ respecto de la masa de cada original, usando la cuenta de la derecha y los aumentos de §6.4.

La multiplicidad sigue acotada por $4n^2$. En efecto $A_j$ determina los tres originales a su izquierda y las diferencias con los valores de imagen en $j-3,j-2$ recuperan $a,a'$. Como $a'\ge1$, todo el tramo $k,\ldots,p-1$ se ha disminuido en al menos uno, de modo que la exclusión de otros máximos en ese tramo se mantiene en el caso de empates. El argumento de recuperación a derecha no cambia.

Así la contribución de estas llegadas, antes de integrar, es a lo sumo
$$
                C n^{d+1}\frac{n^3}{T^2 Z}\,p_b .
$$
Como $n^{2d+3}\le T$ implica $n^{d+2}\le\sqrt{nT}\le Z$ en el rango alto y también $n^{d+2}\le T$ en el bajo, los dos costos son $\le C_d n^2p_b/T^2$. Se integra en $u$ y se aplica (B) a las distancias dos. Queda (C).

## 7. Mejora separada para el ensayo de tres filas

Sea $\mathcal H_{b,J}$ el evento intrínseco de §5.4, con $C_*$ fijo como allí. Defino
$$
   \delta=4J/\sqrt b,\qquad
   R(b,J)=\frac b2\big[(1+\delta)\log(1+\delta)-\delta\big].
$$
Para $b\ge b_0$ numérico y $J\ge1$ se puede precisar el cambio de medida hasta
$$
 \left|\log\!\big(b\Pr(\mathcal H_{b,J})\big)+R(b,J)\right|
                 \le C\big(1+J/\sqrt b+\sqrt b\log(1+\delta)\big).
                                                                    \tag{J}
$$
En particular el error es $O(1+J)$ uniformemente. Este cálculo se refiere al evento **con la unidad favorable** que construye [93]. No acota por arriba la probabilidad de cualquier otro modo de realizar sólo las dos propiedades de [93, §2].

### 7.1. Cota superior

Para cada unidad favorable $[n,n+1]$ se exigen las igualdades extremas en $[b/4,n]$ y $[n+1,3b/4]$ por la propiedad de cola y prefijo. Ambas longitudes son $\ge b/12$. Son ensayos independientes entre sí y de la cuenta $N$ de §5.4. Su probabilidad conjunta es $\le C/b^2$ por [70, (4)]. A la vez, [93, (2)] implica
$$
                    N\ge (b/2)(1+\delta)-2 C_*\sqrt b .
$$
En la ley inicial $N$ es Poisson de media $b/2$. Chernoff con parámetro $\log(1+\delta)$ da probabilidad a lo sumo $\exp(-R(b,J)+2C_*\sqrt b\log(1+\delta))$ para esa desigualdad. Multiplicar las dos cotas y sumar sobre las $\le b$ unidades demuestra la cota superior en (J).

### 7.2. Costo de las oscilaciones añadidas para la cota inferior

Para **un** proceso añadido, de media total $a=J\sqrt b$, voy a exigir oscilación centrada en todos los subintervalos $\le\sqrt b$ a probabilidad $\ge c e^{-C a/b}$. Para $a\le\eta b$ con $\eta>0$ numérico suficientemente chico basta Doob en segundo momento como en §5.4.

Si $a>\eta b$ dividimos su tramo en $k=\lceil a/(\eta b)\rceil$ partes de igual duración con media $\mu=a/k\in[\eta b/2,\eta b]$. En cada parte el incremento total centrado tiene probabilidad al menos $p_0>0$ de caer en $[\sqrt\mu/4,\sqrt\mu/2]$ y también al menos $p_0$ de caer en $[-\sqrt\mu/2,-\sqrt\mu/4]$ para $\mu\ge\mu_0$ numérico, por convergencia normal de la Poisson. Fijemos $K$ numérico con $4/K^2\le p_0/2$. Por Doob la probabilidad de que en una parte el máximo en módulo del incremento centrado desde su inicio sobrepase $K\sqrt\mu$ es $\le4/K^2$. Así la intersección con la cota del máximo conserva al menos $p_0/2$ para cada elección de signo.

En cada paso se exige el signo opuesto al del error acumulado al inicio de la parte, con elección cualquiera en cero. El error acumulado en las puntas sigue de módulo $\le\sqrt\mu/2$ por inducción. La probabilidad condicional del paso es $\ge p_0/2$ por independencia de los incrementos de la parte respecto del pasado. En el acierto de todas las partes, el módulo del error acumulado en cualquier tiempo es $\le(K+1/2)\sqrt\mu$. Tomemos $\eta$ tan chico que $2(K+1/2)\sqrt\eta\le1$ y luego $b_0$ tan grande que $\eta b_0/2\ge\mu_0$. Así se cumple la cota de oscilaciones, incluso con límites laterales, y la probabilidad es $\ge(p_0/2)^k\ge c e^{-C a/b}$.

Aplicando el argumento a las dos adiciones independientes e intersectando con el evento inicial de §5.3 se obtiene
$$
                \Pr_{\rm aumentada}(\mathcal H_{b,J})
                                \ge c b^{-1}e^{-C J/\sqrt b}.
$$
En el mismo evento el logaritmo de la densidad de la ley aumentada respecto de la inicial es a lo sumo $R(b,J)+2C_*\sqrt b\log(1+\delta)$ por el tope superior de $N$ en §5.4. Esto prueba la cota inferior en (J). Se eligieron $p_0,K,\eta,b_0$ en ese orden y con independencia de $J$.
