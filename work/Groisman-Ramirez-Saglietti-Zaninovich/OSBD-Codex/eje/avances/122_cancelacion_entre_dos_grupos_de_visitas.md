# Cancelación entre dos grupos de visitas separados por una franja libre

**13 de diciembre de 2026.** Se concluye la reducción de [117] empleando la suma por partes de [121] y el test sobre un prefijo de [12, (2)]. La estimación del error antes de la suma por partes está en [120]. Para cuantificar el costo individual local basta una versión algo más débil que la transferencia de supremos de [08, §5]. La deducimos directamente de [111].

## 1. Una regla local de radio corto

En los parámetros de [117, §3] y [120] sea $i$ una fila en el intervalo central $J_0$ y
$$
                    n=\lfloor\ell^{1/10}\rfloor.
$$
Usamos la canónica de menor etiqueta y últimos cruces del libre. En los relojes del intervalo de $9n$ filas que empieza tras $i-4n-1$ filas tomamos como regla $Z_i$ el costo siguiente en la canónica. Si la fila $i$ se visita ponemos cero. De otro modo tomamos el mínimo déficit al sustituir entre dos marcas suyas que encierren a $i$ y estén a lo sumo a $n$ filas de ella a cada lado. Se conservan ambas y es obligatorio **visitar $i$** en la sustitución. Se usa el tope $K_*=(\log(2+\ell))^{200}$, también si no hay candidato. Es la regla de [20, §3] ahora con radio más corto. La restricción canónica a la banda entre sus propios cruces da la misma regla, por herencia. Es invariante por traslación temporal, sin dependencia en $\lambda$, y se lee en un conjunto finito de alternativas dado el orden de las marcas. En caso de duración nula en la banda usamos cero como en [12], lo que cuesta una excepción arbitraria por [08, (2)].

Con $c_i$ el costo de la sola visita en la raíz,
$$
                \mathbb E|Z_i-c_i|\le K/(\ell s_n).               \tag{1}
$$
La media es para la caja determinista. En efecto se tiene $\Pr(O_i)\le K/\ell$ para la omisión canónica por [01, §5]. Por la inserción del mismo apartado $c_i<K_*$ salvo excepción arbitraria. En detalle, eligiendo el corte de la omisión se puede pasar a la primera marca de $i$ en tiempo logarítmico y retirar las recogidas en ese lapso. En los márgenes de la caja cabe ese tiempo por [08, (2)]. Las marcas perdidas pertenecen a lo sumo a $C\Lambda^{12}$ filas consecutivas por la misma duración, con $O(\Lambda)$ marcas cada una en ese lapso, $\Lambda\asymp\log(2+\ell)$.

En la omisión tomemos un óptimo de visita individual. Si entre sus dos encuentros con la canónica inmediatamente antes y después de $i$ cabe el injerto de la regla, vale $Z_i=c_i$. Esto se debe a que las pérdidas en los arcos restantes son no negativas y el arco que contiene $i$ ya es admisible por sí solo. Si un encuentro falta o queda demasiado lejos, hay una banda de altura $\asymp n$ disjunta en marcas, por ejemplo entre distancias $n/4$ y $n/2$ a uno de los dos lados de $i$. En ella los dos tramos son de déficit $\le K_*$ y se aplican [08, (2)] y [08, §3]. En alguna de $O(\Lambda)$ fronteras prefijadas se obtiene separación $\ge c w_n/\Lambda^3$. Usamos [08, (4)] con el indicador de omisión canónica, leído en la cara que contiene a $i$. Si se dispone de dos cortes separados distintos del corte canónico uno al menos está separado de éste por la mitad de la distancia, lo que basta también para esa cota. Se usan la altura de la banda para el ancho de la terna del reparto y la altura de la raíz para el corredor de los perfiles, como en [119, (1)]. La probabilidad es $\le K\Pr(O_i)/s_n$ tras la unión. Esto demuestra (1), pagando las excepciones por momentos del total de marcas. De manera equivalente, la comparación de [119, §2] conserva el último corte canónico al elevar la celda de ese corte, al igual que en [08, §4].

## 2. El precio de la regla en una banda privada

En las solas $9n$ filas y entre extremos en celdas deterministas de anchos $\le w_n$ y diferencia de centros $9n\lambda+O_{\log}(w_n)$, se tiene
$$
               \mathbb E\sup_{\rm extremos}|Z_i|
                          \le K n^{2/3}/\ell .                   \tag{2}
$$
He aquí una prueba sin el ensayo de tres brazos en esta altura. Fijemos la escala de la ventana polinómica. Para todas las elecciones de extremos, por [08, (2)] los cortes alrededor de la fila $i$ de un óptimo están en una ventana determinista de longitud $\le K w_n$. Se suman la incertidumbre en el origen, la variación permitida en la pendiente y el error de duración hasta $i$. El mismo enunciado vale al escoger una representación de la cadena que dé duración cero a la fila omitida, pues se pueden hacer coincidir sus dos cortes y la cadena sigue siendo óptima.

Si se omite $i$, sea $z$ ese tiempo común y tomemos en la malla de paso $\ell$ un intervalo de tiempo de longitud $3\ell$ que contenga $z$ en su tercio central. Se pueden fijar $O(K n^{2/3})$ intervalos posibles, todos interiores a la caja para $\ell$ grande, por los márgenes de proporción fija. Casi seguramente no hay marcas en las puntas de ninguno. En cada extremo del intervalo elegimos la fila activa de la representación por cortes. La primera etiqueta es estrictamente menor que $i$ y la última estrictamente mayor. Ambas distan de $i$ en a lo sumo $C\Lambda^{12}$ filas, pues un tramo completo de $\lceil\Lambda^{12}\rceil$ filas tendría duración $\gtrsim\ell\Lambda^{12}$ por [08, (2)]. La restricción entre esas dos etiquetas inclusivas y dentro del intervalo temporal es óptima libre por sustitución conservando los segmentos exteriores en las filas extremas. Se conserva el tiempo común de la fila $i$.

Unimos sobre las parejas de etiquetas polilogarítmicas, antes de condicionar en cualquier selección. Para cada rectángulo determinista aplicamos [111, (2)] con $w=1$ y umbral cero. La fila rápida es interior y el costo de la condición de regularidad que falta se hace de potencia arbitraria por Chernoff como en [112, §2]. Resulta $\le K/\ell$ por elección. Con el tope de la regla esto da (2), incluyendo los dos lados de las puntas. Se trata de una cota en el supremo, no de una probabilidad puntual para los extremos seleccionados.

## 3. Una estimación condicional para las visitas de la derecha

Sean $B\subset J_0$ y $f$ con los márgenes de [120]. Para cualquier $Y$ de módulo $\le1$ medible en los relojes de las primeras $f$ filas se tiene uniformemente
$$
             |\mathbb E[Y(D_B-\mathbb E D_B)]|\le C\ell^{-1/5}.
                                                                    \tag{3}
$$
La variable $D_B$ es la de [121] y se pone cero en inviabilidad total. La afirmación equivale a una cota en primera media de la diferencia de su media condicional con la media.

En efecto, por [117, (3)–(4)] con $l=M$, el costo en primera media de sustituir $D_B$ por $\sum_{i\in B}c_i$ es
$$
               \le C_\epsilon\ell^{2\tau+12d-5/6+\epsilon}.
$$
La sustitución siguiente por $\sum_{i\in B}Z_i$ cuesta $\le K\ell^\tau/s_n$ por (1). Valen para conjuntos no necesariamente contiguos. Ahora se aplica [12, (2)] a cada $i$, con $n$ como parámetro de radio en lugar de $r$ de esa nota, y $g=n^{2/3}/\ell$ por (2) de aquí. El margen derecho y el izquierdo de la banda son proporcionales a $M$, y el retardo se puede tomar igual a $m$ de [120], ya que $i\ge f+4m$ y $n=o(m)$. En particular $m$ es menor que la mitad del margen izquierdo y excede $n$ por un factor de potencia. El test $Y$ no lee la rejilla exterior del prefijo permitido. Por [12, (2)] para $Y$ y para el test uno,
$$
     \left|\mathbb E[Y(Z_i-\mathbb E Z_i)]\right|
            \le C_\epsilon\ell^\epsilon
                    \frac{n^{2/3}}\ell\frac{s_n}{s_m}.
$$
La regla se emplea con una misma elección de su horizonte auxiliar en ambos tests. Sumando en a lo sumo $M$ filas se paga
$$
               C_\epsilon\ell^{\epsilon+\tau+1/10-0.996/3}.
$$
Como $\tau+1/10-0.996/3<-1/5$, los tres errores, incluyendo los de centrado, dan (3). Se usó el signo en los costos pequeños. El control de las sumas absolutas sin centrado no daría este exponente.

## 4. Cancelación

Bajo las entradas citadas se tiene, en las condiciones de [120] y con $A,B\subset J_0$,
$$
                   |\mathbb E\delta(A,B\mid\varnothing)|
                             \le C\ell^{-5/6-1/400}.               \tag{4}
$$
En [121, (1)] aplicamos (3) con $Y=\ell^{0.748}W$, admisible por [121, (2)] para $\ell$ grande. Como $\mathbb EW=0$, el término $|\mathbb E[W D_B]|$ se acota por $C\ell^{-0.948}$. El resto de [121, (1)] se acota por
$$
                C_\epsilon\ell^{-5/6+1/750+2d-0.01+\epsilon},
$$
con $1/750+2d-0.01<-1/400$. Basta elegir $\epsilon$ suficientemente pequeño. Si los conjuntos están en orden inverso se intercambian sus nombres. En [117, §3] la frontera de los hijos antes del recorte da precisamente un $f$ admisible para cada pareja no vacía. Se concluye [117, (6)–(7)], en particular
$$
 \left|\mathbb E D_U-\sum_{i\in U}\mathbb E c_i\right|
               \le C q_R\ell^{-5/6-2\cdot10^{-6}}                 \tag{5}
$$
para el intervalo interior de $R\asymp\ell^{1+20\cdot10^{-6}}$ filas en la caja determinista de $M\asymp\ell^{1+24\cdot10^{-6}}$ filas. Esta cota sólo controla la diferencia de las medias. La raíz tiene la orientación de los libres y las visitas completas. El paso al centro físico exigirá comparar el costo global del intervalo con el de imponer los cortes de su canónica.
