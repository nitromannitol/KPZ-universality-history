# Conteo interior por el perfil marcado

**13 de diciembre de 2026.** Reconstrucción de [2, §§1–6], [34, (CB5)–(CB8)] y [D, (C3)]. Se prueba el insumo de conteo requerido en [02, (I)] también por debajo de $M=\ell^{8/5}$. Se detalla la comparación de energía y se usa la repulsión cúbica incluso en la fibra mala inicial, sin estimar la ley condicional al pivote en esa fibra.

## 1. Ley, canónica y fuente de saltos

En la caja determinista de [04, §1], $V=M\lambda$, $\lambda\asymp\ell$, $D=\sqrt\lambda$, $q=M/\lambda$, $p=(1+D)^{-2}$ y $\ell^{1+c}\le M\le\ell^Y$, $Y<8/3$. Tomamos un intervalo $J$ de longitud al menos $M/2$ con márgenes $\ge\alpha M$, $c,\alpha>0$ fijos. Los relojes son independientes de Poisson de tasa uno. $N_J$ cuenta las filas de $J$ omitidas por la canónica inferior de último cruce. Escribimos $K$ por constantes polilogarítmicas en $\Lambda=\log(2+MV)$, que pueden variar. Probaremos
$$
 \mathbb E|N_J-p|J||\le K\sqrt q .                                      \tag{N}
$$
La prueba usa (Dur), la cota por fila de [01, §5], [M, Lemas 5.2, 5.4, 14.13 y Prop. 5.8], [R, §1 y (MF1)] y RSK. Los errores de potencia arbitraria se entienden para cada potencia fija que se precise, eligiendo las constantes de las estimaciones previas. Totales de marcas y volúmenes tienen momentos de cualquier orden acotados por potencias de $\ell$.

En el corte temporal $z$ sean $A_i$ el libre de las filas $1,\ldots,i$ en el pasado y $C_i$ el de $i,\ldots,M$ en el futuro, usando intervalos de tiempo disjuntos. Con $A_0=0$, el perfil es $y_i=A_i-A_{i-1}$. La etiqueta es el menor índice que maximiza $A_i+C_i$, o cero si su altura pasada es cero. El máximo vale $L=L(V,M)$. En el sentido directo, el reloj $r$ aplica $T_r$ al perfil aumentando $A_i$ en uno para $r\le i<l$, con $l$ el siguiente incremento positivo tras $r$ o $M+1$. Al deshacerlo, si la etiqueta posterior es $r$, se recoge la marca y se va al último $h\le r$ con $y_h>0$ o a cero si no lo hay. Aquí $y$ es el perfil anterior. En otro caso se conserva la etiqueta.

Para comprobar la regla, todo óptimo que usa la marca alcanza $A_r+1+C_r$ y el primero que lo hace parte del primer índice de la meseta de $A_r$ hacia la izquierda. Si $r$ maximiza después y es el menor, ningún índice anterior a esa meseta podía ya alcanzar el óptimo sin la marca. Si la etiqueta posterior es distinta de $r$, su altura no aumentó, pues un índice elevado a su derecha es dominado por $r$. Un nuevo índice estrictamente menor que la etiqueta que empatara gracias a la marca requeriría que $r$ también maximizase después, a la derecha de la etiqueta. La meseta debería extenderse a la izquierda de la etiqueta y eso contradice la minimalidad de ésta, por monotonía de $C$. El código cero conserva la convención de arranque sin marca. Esta elección es la mínima en cada columna de la rejilla de la palabra, equivalente a posponer los cruces. La cadena elegida tiene $L$ marcas. El proceso marcado en tiempo inverso es markoviano. El pasado dado el perfil y todo el futuro tiene ley que depende sólo del perfil y las etiquetas anteriores se recuperan por la regla verificada. La etiqueta y los perfiles posteriores se determinan a partir del perfil y el futuro en el corte.

Se llama salto contado a una marca recogida. Sea $B=r-h$ su desplazamiento y $n_0=\lceil\Lambda^{12}\rceil$. Sumamos sólo por predecesores $h\in J$ y $B\le n_0$. Con
$$
 g_p(b)=(b-1)_+-2pb+p^2(b+1),\qquad Y_J=\sum g_p(B)
$$
se tiene
$$
 \mathbb E|N_J-p|J|-Y_J|\le K(1+q M^{-1/3}).                         \tag{1}
$$
En efecto, salvo fallo de potencia arbitraria, los saltos y los tramos inicial y terminal sin marca tienen longitud a lo sumo $n_0$. Si no, se puede colapsar a duración cero un bloque de $n_0$ filas de una geodésica, contradiciendo (Dur) en ese tamaño. Si en (Dur) se ha aumentado la potencia inferior de logaritmo, se aumenta también la de $n_0$ en toda esta nota. Los interiores de los saltos cuentan las omisiones y los saltos positivos particionan las distancias recorridas. Así las sumas de $(B-1)_+$ y de $B$ difieren de $N_J$ y de $|J|$ respectivamente en $O(n_0)$ por los bordes. El número de marcas contadas difiere del recogido en $J$ en a lo sumo dos, por monotonía de las filas. La restricción canónica es libre entre sus propios cortes. Su duración difiere de $\lambda |J|$ en $O(K\lambda M^{2/3})$ por (Dur). Por [M, Lema 14.13], simultáneamente en los cortes comparables por encierro entre tiempos enteros, su peso es $(\lambda+2D)|J|+O(K\lambda M^{2/3})$. Esto da (1) usando $p^2(1+\lambda+2D)=p$.

## 2. Energía y traslado a pivotes

Sea $\mu_z$ la ley del estado marcado $Z_z$. Las aristas en tiempo inverso tienen conductancias $J_z(v,w)$ dadas por masa inicial por tasa, con canales de reloj distinguidos. La fórmula de Mecke las calcula insertando una sola marca en $z$, sumando la ley de los medios pasado y futuro ordinarios para los que esa inserción da la arista. Definimos
$$
 \mathcal E_z(f)=\tfrac12\sum_{v,w}J_z(v,w)(f(w)-f(v))^2,\qquad
 \|b\|_{-1,z}^2=\sup_f(2\langle b,f\rangle_{\mu_z}-\mathcal E_z(f)).
$$
Para una fuente de densidad $b_z$ se tiene
$$
 \mathbb E\left(\int_0^V b_z(Z_z)\,dz\right)^2
          \le 2\int_0^V\|b_z\|_{-1,z}^2 dz.                       \tag{2}
$$
En el sentido en que corre el proceso, sea $u$ la esperanza dada la posición presente del integral restante. El integral acumulado más $u$ es una martingala. La isometría de sus saltos iguala la izquierda con el segundo momento inicial de $u$ más $2\int\mathcal E_z(u_z)dz$. Abriendo el cuadrado e integrando primero hacia el futuro del proceso, la misma izquierda es $2\int\langle u_z,b_z\rangle_{\mu_z}dz$. El supremo por múltiplos de $u$ y Cauchy–Schwarz dan (2). Se puede localizar en subintervalos interiores y conjuntos finitos de estados, tomando luego límites. En efecto, el conteo de saltos está dominado por el total de marcas, su compensador es de segundo momento finito por la isometría, y los integrales de módulos de las fuentes usadas se mayoran por éste multiplicado por constantes dependientes de $M,V$. El proceso es puro salto con canales absolutamente continuos en tiempo por Mecke. En subintervalos interiores las tasas por estado de masa positiva son localmente acotadas por la continuidad y positividad de esa masa. La martingala de esperanza condicional del integral terminal es cuadrado integrable y su variación cuadrática se obtiene de los saltos de $u$.

La diferencia de $Y_J$ con el integral de su tasa de recompensa cuesta en segundo momento
$$
 \mathbb E\sum g_p(B)^2\le C p^4\mathbb E L+C p^2 M+Kq\le K q .       \tag{3}
$$
Para $B\ge2$ se carga una fila omitida distinta en $J$ ampliado en $n_0$, usando [01, §5]. Alternativamente se puede omitir la referencia a [01] en esta cuenta. Por el pivote que sigue y Mecke la media de tales saltos es $\le n_0\int W_2\,d\nu_z dz\le Kq$ por el cálculo de $W_2$ en (11) y (12), independiente de (3), como se detalla en [revisión de 05, §5](revision_05.md). Los desplazamientos unitarios son a lo sumo $M$. Se usa $\mathbb E L\le V+2\sqrt{VM}$ por [M, Cor. 5.3].

En un corte ordinario fijamos $h\in J$, $y_h>0$, y exigimos que la inserción en $h$ seleccione la etiqueta $h$. Llamamos pivote a este evento y $d\nu_z$ a la ley ordinaria restringida a él, sumada sobre $h\in J$. Su masa integrada es a lo sumo $\mathbb E L$. Escribimos $U_j=A_{h+j}-A_h$, $V_j=C_h-C_{h+j}$ y $W_j={\bf1}_{\{U_j=V_j=0\}}$. Para $0\le b\le n_0$, la inserción en $h+b$ da un salto contado de predecesor $h$ precisamente en el pivote con $W_b=1$. La meseta pasada es necesaria para ese predecesor y la futura para ganar estrictamente al índice $h$ si $b>0$. En ellas, las restricciones restantes son iguales para las dos inserciones. Por tanto la conductancia $w_b$ a perfil y $h$ fijos es a lo sumo $w_*=w_0$.
En la acción de la tasa sobre un test $f$ se puede reemplazar $f(T_{h+b}y,h+b)$ por $f(T_hy,h)$ al costo integrado en norma dual cuadrática de $Kq$. Se pasa por $(y,h)$ mediante las dos aristas reales. Por Cauchy–Schwarz y la identificación de las aristas por perfil, etiqueta y canal, el costo por familia es a lo sumo
$$
 C\sum_{b\ge1} w_b g_p(b)^2+C(\sum_{b\ge1} w_b g_p(b))^2/w_*
 \le C(1+n_0)\sum_{b\ge1}w_b g_p(b)^2 .
$$
Se omiten familias de masa cero. Se integra y usa (3) por Mecke. La tasa trasladada actúa por
$$
 \int W f(T_hy,h)\,d\nu_z,\qquad W=\sum_{b=0}^{n_0}g_p(b) W_b,\qquad
 |W|\le K(p^2+p W_1+W_2).                                         \tag{4}
$$
Al tratar otros pesos en lugar de $W$ se usará su densidad sobre el mismo estado marcado. La cota en media del módulo del integral temporal se obtiene integrando el módulo del peso contra $d\nu_z\,dz$.

## 3. Comparación con dos caminos confinados

Las dos palabras de marcas independientes del corte, la futura leída invirtiendo filas y tiempo, producen por RSK patrones de Gelfand–Tsetlin independientes $\lambda^{+,i},\lambda^{-,i}$. El nivel $i$ corresponde a las primeras $i$ letras de cada alfabeto ordenado. Sus primeras partes son $A_i,C_{M-i+1}$. Cada patrón es uniforme dado el nivel máximo, porque todas las palabras de la misma longitud tienen el mismo peso y los tableaux de registro posibles sólo dependen de la forma. Para $n\ge n_0$, $h+n<M$, fijamos como exterior $\mathcal O_n$ todas las partes salvo las primeras correspondientes a $U_j,V_j$ con $1\le j<n$, fijando en particular $X=U_n,Y'=V_n$. En una fibra de masa positiva bajo $\nu_z$ la ley es uniforme sobre los dos recorridos no decrecientes desde $0,0$ con esos extremos y restricciones
$$
 U_j\ge \alpha_j=\lambda_2^{+,h+j+1}-A_h,\quad
 V_j\le \beta_j=C_h-\lambda_2^{-,M-h-j+2},\quad U_j\le V_j+1.          \tag{5}
$$
Las dos primeras son las de entrelazamiento. La última se debe al pivote, que exige $A_i+C_i\le A_h+C_h+1$ a la derecha, y $A_i+C_i\le A_h+C_h$ a la izquierda. Donde la inserción eleva $A_i$ a la derecha, la restricción más fuerte ya vale por monotonía de $C$ y constancia de $A$. La condición del extremo $X\le Y'+1$ está incluida.

Para toda familia exterior de fibras retenidas y un peso $b$ centrado en cada una, la densidad $\mathcal B$ de su acción como en (4) satisface
$$
 \|\mathcal B\|_{-1,z}^2
 \le C n\int_{\rm retenidas}(3+n+X+Y')^2\mathbb E_n(b^2)\,d\nu_z .      \tag{6}
$$
Aquí $\mathbb E_n$ es la media en la fibra. Se detalla la prueba de [2, (4)–(5)], incluida la contracción por torres de Wilson.

**Poincaré.** Sea $\Omega$ el conjunto de (5), con extremos fijos. Su grafo cambia una suma parcial en una unidad. Para una función $F$ sobre ese grafo,
$$
 \operatorname{Var}_\Omega F\le
 C(3+n+X+Y')^2|\Omega|^{-1}\sum_{v\sim w}(F(v)-F(w))^2 .              \tag{7}
$$
Representamos los dos caminos norte-este desde $(-1,0),(-2,2)$ hasta $(n-2,X),(n-3,Y'+2)$ poniendo los pasos horizontales de índice $j$ en las alturas $U_j,V_j+2$. En las abscisas comunes la altura máxima del tramo vertical inferior y la mínima del superior se comparan con el mismo $j$, así que la disjunción equivale al orden de (5). Tras girar, la diagonal $d=x+y$ es el argumento y $a=y-x$ es la altura. Son dos caminos de pasos $\pm1$ con separación al menos dos en las diagonales comunes. El superior comienza una diagonal más tarde y termina en la misma o más tarde. La condición de piso de la curva inferior es una barrera fija inferior en estas coordenadas. En efecto, para caminos con iguales extremos el orden diagonal equivale al orden de las alturas de los pasos horizontales, y se puede usar el menor recorrido compatible con ese piso solo. Análogamente se obtiene una barrera superior fija. Se mantienen los extremos fijos de cada camino. El conjunto es cerrado por mínimo y máximo, luego tiene extremos ordenados.

En cada camino y diagonal interna se intenta a tasa uno por signo subir un valle o bajar un pico en dos unidades de altura girada. Si lo impide el otro camino se mueven los dos a tasa $1/2$, cuando el movimiento conjunto respeta paredes y extremos. Si un valle inferior está a distancia dos del superior, éste también es valle cuando tiene ambos vecinos, pues los vecinos deben mantener separación dos. Vale el enunciado análogo para el pico superior. El movimiento doble inverso se inicia en el otro camino y tiene la misma tasa. La medida uniforme es reversible.

Se acoplan dos configuraciones ordenadas con los mismos intentos y la misma moneda para el caso doble. Para subir importa sólo la igualdad de la altura en la diagonal modificada. Si el intento en la configuración menor es un valle, en igualdad de altura también lo es en la mayor. Un movimiento simple permitido abajo sigue permitido arriba, por orden del otro camino. En el caso doble, arriba puede quedar libre el movimiento de la curva iniciadora. Si la curva llevada tenía también igualdad, las dos alturas en la mayor coinciden con las de la menor y se mueve la misma pareja, pues el valle necesario existe y las paredes son fijas. Esto último se aplica asimismo si sólo se suponía igualdad en la curva llevada, ya que fuerza la de la iniciadora por separación. Las bajadas se comprueban al revés. Se conserva el orden.

En cada diagonal la deriva de la **suma** de las alturas es la suma de los laplacianos discretos de los caminos que allí tienen sitio interior, salvo intentos suprimidos por fronteras fijas. En efecto una torre permitida tiene impacto cuatro a tasa $1/2$ en lugar de dos a tasa uno. Para dos configuraciones acopladas, la corrección por supresión sólo disminuye la deriva de la diferencia mayor menos menor. Un intento ascendente suprimido en la menor por pared propia también lo está en la mayor, pues la altura ya es máxima allí y los vecinos conservan el valle. Si se suprimió por pared o extremo del camino llevado, las dos alturas en la diagonal son forzosamente iguales entre configuraciones y el intento también está suprimido en la mayor. Se razona simétricamente al bajar. Prolongando las diferencias por cero a las diagonales ajenas y a los extremos, omitir laplacianos en extremos fijos sólo disminuye la cota superior, pues allí son no negativos.

Por tanto el valor esperado de la diferencia total ponderada con el primer seno de Dirichlet en el intervalo de todas las diagonales, con ceros justo afuera, decrece al menos a tasa $c/(3+n+X+Y')^2$ por suma por partes. Para esta fibra finita domina, salvo una constante dependiente de la fibra, la probabilidad de no coalescencia de los extremos. Se obtiene irreducibilidad y la misma cota inferior de brecha espectral aplicando el decaimiento a cada autofunción no constante cuando el tiempo tiende a infinito. Una torre doble se descompone en dos giros simples, primero el del camino libre. La arista simple fija la diagonal y la curva, quedando un número universal de elecciones de dirección y posición en la torre. Por Cauchy–Schwarz la forma de torres se domina por una constante por la de las aristas simples. Esto demuestra (7).

**Proyección a las aristas reales.** Se usa (7) con $F=f(T_h y,h)$. Para $X=0$ el test es constante, pues el nivel del primer incremento positivo después de $h$ está fijado fuera o no existe. Con $X>0$, $T_h$ eleva primeras partes desde $h$ hasta justo antes del primer incremento positivo en $h+j_0$, $1\le j_0\le n$. Conserva el entrelazamiento y el nivel máximo, por tanto también la masa del patrón, y es inyectiva fijado $j_0$. Cambiar el futuro deja el test fijo. Para la subida de un $U_i$ en uno se tenía $U_i<U_{i+1}$. Tras $T_h$, la altura en $h+i$ es $A_h+\max(1,U_i)$. Si $U_i=0$ ambas imágenes coinciden. Si $U_i>0$, el reloj $h+i$ sobre la imagen inferior $x=T_h y$ da exactamente la superior y se detiene en la fila siguiente. Con el mismo futuro, la etiqueta superior sigue en $h$ por el pivote, y deshacer el reloj conserva $h$. La masa de patrones que usan esa arista es a lo sumo $n$ veces su conductancia real $\Pr(y=x)\Pr(\text{etiqueta tras }T_{h+i}x\text{ igual a }h\mid x)$ por la multiplicidad de la inversión. El extremo marcado y el canal fijan $h,i$. Así, al integrar en las fibras, la suma normalizada de cuadrados de diferencias del test es $\le C n\mathcal E_z(f)$. Aplicando Cauchy–Schwarz a la suma de covarianzas condicionales, con el diámetro de (7) en el factor del peso, y optimizando en $f$, se obtiene (6).
## 4. Volumen de tubos malos

Se toman $n=2^i n_0$ hasta el último $n_*\le M^{1/3}$. $G_n$ es el evento exterior
$$
 \begin{split}
 |X-nD|+|Y'-nD|&\le K_1 D a_n,\qquad a_n=\sqrt{n\Lambda}+\Lambda,\\
 \alpha_j&\le j X/n-K_2 D a_n,\qquad
 \beta_j\ge j Y'/n+K_2 D a_n\qquad(1\le j<n),
 \end{split}                                                       \tag{8}
$$
donde $K_1,K_2$ son constantes, tomadas en ese orden. Probaremos
$$
 p^2\int_0^V\nu_z(G_n^c)dz\le K q n^{9/2}M^{-5/3},\qquad
 \int_0^V\nu_z(G_{2n}\cap G_n^c)dz=O_A(\ell^{-A}).                 \tag{9}
$$

**Pendientes.** El pivote implica $A_h+C_h\ge L-1$. Empalmando en $h$ y usando (Dur) en $h-1,h$ filas, basta el corredor determinista $|z-h\lambda|\le K\lambda M^{2/3}$. En él, salvo excepción de potencia arbitraria en la ley ordinaria, se tiene
$$
 |U_j-jD|+|V_j-jD|\le C_A D a_n,\quad -1\le j\le 2n+3 .              \tag{10}
$$
Basta un corte fijo antes de integrar. Para dar los detalles del rango, la comparación de [2, §2] en un prefijo de $i\asymp M$ filas de tiempo $z$ usa una fila fuente de tasa $1+\delta$ y huecos iniciales independientes geométricos de media $1/\delta$. A tiempo $z$ los huecos siguen siendo producto de esa ley por el balance directo de [M, Lema 5.2]. Con
$\delta_\pm=(1\pm e)\sqrt{i/z}$, $e=C\sqrt\Lambda\,i^{-1/4}$, el terminal estacionario tiene media
$$
 (1+\delta_\pm)z+i/\delta_\pm
 =z+2\sqrt{zi}+ e^2\sqrt{zi}/(1\pm e)
$$
y desvío $\le C_A\sqrt z\Lambda$ por las dos colas de Poisson y de suma geométrica, sin suponer independencia de la fuente al final. Para el signo más, las rutas que salen de alturas iniciales en una fila $j$ tienen peso a lo sumo $z+2\sqrt{zi}+C_A'\sqrt z\Lambda$, por [M, Lema 5.4] y
$j/\delta_++2\sqrt{z(i-j+1)}\le2\sqrt{zi}+\sqrt{z/i}$. Para el signo menos, las rutas por la fuente hasta $u$ tienen la misma cota por la versión de sufijos y $\delta_-u+2\sqrt{(z-u)i}\le2\sqrt{zi}$. La prueba de 5.4 por Chernoff y malla permite cualquier potencia al cambiar la constante. Al elegir $C$ grande, las salidas óptimas quedan forzadas a la fuente para más y al eje de alturas para menos. Usando más con $i=h+j$ y menos con $i=h$, los cruces con los libres a $h$ y $h+j$ respectivamente y el intercambio de colas encierran $U_j$ entre sendas sumas de $j$ huecos. Estas tienen error $\le C_A D(\sqrt{j\Lambda}+\Lambda)$ sobre $j/\delta_\pm$. Cambiar la media de cada hueco a $D$ agrega en unidades $D$ a lo sumo
$$
 C_A(n\sqrt\Lambda M^{-1/4}+n^2/M+nK M^{-1/3})=O_A(a_n).
$$
Se refleja para el futuro. En $j=-1$ se toman $U_{-1}=A_{h-1}-A_h$ y $V_{-1}=C_h-C_{h-1}$ y se aplica la comparación en los niveles $h-1,h$. Esto cubre en particular el techo $A_{h-1}+C_h$ de la barrera $\beta_1$. Aquí se usa $n\le M^{1/3}$ y $h$ interior, sin exigir $n<D$. Por (10) se elige $K_1$. La diferencia de cuerdas en índices comunes de $n,2n$ es a lo sumo $C_A D a_n$. Como $a_{2n}-a_n=(\sqrt2-1)\sqrt{n\Lambda}$, elegir $K_2$ grande implica la segunda parte de (9).

**Techo y brecha.** Un fallo restante de (8) implica por (5), (10) una brecha de las dos primeras longitudes $\le H=K D\sqrt n$ en uno de $O(n)$ niveles contiguos. Para una brecha en el pasado hasta $i$, sea $Z_i(v)=A_i(v)+C_{i+1}(v)$. Para una en el futuro desde $i$ se usa $A_{i-1}(v)+C_i(v)$. En ambos casos las dos caras usan filas disjuntas y las pendientes de (10) se cancelan, de modo que
$$
 Z_i(v)\le L\le Z_i(z)+H
$$
para todo $v$, aumentando $K$. Se mantiene sólo este techo y la brecha. El centro $z$ está en el corredor de $i$ pues $n\ll M^{2/3}$. La brecha cuesta $K(H/s_M)^3$, $s_M=DM^{1/3}$, por [M, Prop. 5.8] con la unidad de escalera. En las dos semiventanas de longitud $c_\alpha s_M^2$ desde $z$, se fijan las puntas y pisos de las dos primeras líneas de la cara de la brecha y de la primera de la opuesta. Sus incrementos de punta en la orientación creciente se separan de $(1+1/D)c_\alpha s_M^2$ en a lo sumo $K s_M$ fuera de una excepción por [R, (MF1)] y Taylor. Se quitan los pisos por FKG para el techo decreciente en las alturas físicas, manteniendo el orden de las dos primeras. Reflejando la opuesta, las tres líneas deben ordenarse con diámetro $\le 2H+O(1)$ en el centro y $\le K s_M$ lejos. El cociente de [R, (2)] en cada mitad cuesta $K(H/s_M)^2$, tal como en [04, §2, (P)]. Las mitades son independientes dados los datos revelados y las condiciones de puntas son exteriores. Esto da $K(H/s_M)^7$ por nivel. El volumen de corredores es $\le K\lambda M^{5/3}$, lo que prueba la primera parte de (9).

**Inicio sin pivote en las fibras malas.** Afirmamos
$$
 \int_0^V\int_{G_{n_0}^c}|W|\,d\nu_z dz\le Kq M^{-1/3}.             \tag{11}
$$
Por (4) y (9), los términos con $p^2,pW_1$ cuestan $\le Kq\ell M^{-5/3}$, suficiente. Para $W_2$ trabajamos dentro del corredor a corte y fila fijos. Quitamos el pivote. Por (10) y la repulsión cúbica sin techo en $O(n_0)$ niveles, la probabilidad ordinaria de $G_{n_0}^c$ es $\le K/M$. En particular esta estimación vale sin exigir $X\le Y'+1$, condición que **no** forma parte de (8). Se descartan antes las pendientes atípicas de los extremos, a costo de potencia arbitraria.

Condicionados los exteriores ordinarios, las dos curvas son independientes, con sólo su piso o techo propio. El piso del pasado sólo reduce la probabilidad de $U_2=0$ por FKG y la cuenta sin piso la acota por $Kp$, pues $X\asymp n_0 D$. En el futuro, $g=C_h-\lambda_2^{-,M-h+1}$ es exterior y todos los techos son al menos $g$. Agregar la condición $V_{n_0-1}\le g$ aumenta la probabilidad de $V_2=0$ por FKG y deja una tupla ordenada uniforme de $n_0-1$ posiciones entre $0$ y $a=\min(g,Y')$. Estas aplicaciones de FKG valen para las leyes uniformes sobre retículos de secuencias no decrecientes con barreras fijas, cerrados por mínimo y máximo. La cuenta de los dos ceros es
$$
 \frac{(n_0-1)(n_0-2)}{(a+n_0-1)(a+n_0-2)}.
$$
Si $g\ge D$ cuesta $\le Kp$, que se multiplica por $Kp$ y la probabilidad exterior $\le K/M$. Para $g<D$ se usa $K/(1+g)^2$ y se olvida el fallo del tubo. Por [M, Prop. 5.8], $\Pr(1+g\le d)\le C d^3/(MD^3)$, de modo que la suma diádica sobre $d\le 2D$ da $\mathbb E[{\bf1}_{g<D}/(1+g)^2]\le C/(MD^2)$. Junto al pasado se paga otra vez $\le Kp^2/M$. Al multiplicar por el volumen $K\lambda M^{5/3}$ se obtiene (11).
## 5. Cancelación y suma

Se pone $S_n=\mathbb E_n W$, notación local a esta sección. En $G_n$ afirmamos
$$
 \mathbb E_n W_j\le Cp^j\quad (j=1,2,3),\qquad |S_n|\le Kp^2/n.       \tag{12}
$$
Primero se quitan las dos paredes individuales de (5), manteniendo el orden. El número de pares antes de imponer el orden es $\binom{X+n-1}{n-1}\binom{Y'+n-1}{n-1}$. Después se resta
$\binom{X+n-2}{n}\binom{Y'+n}{n-2}$ por intercambio de colas al primer encuentro en la representación de §3. El cociente del segundo conteo total (ya restado) por el primero es
$$
 H_n=1-(1-1/n)f_n,\quad
 f_n=\frac{X(X-1)}{(Y'+1)(Y'+2)}
          \left(1+\frac{Y'+1-X}{X+n-1}\right).
$$
Para $X\ge2$ y $e=Y'+1-X\ge0$ vale $f_n\le (X-1)/(X+e+1)$, por lo que $H_n\ge1/n$. Además $n|H'_n|\le C H_n$, tratando $n$ como real con totales fijos. En efecto $f_n/n\le H_n$ y la contribución restante está acotada por $nX(X-1)e/[(X+e)(X+e+1)(X+n-1)^2]\le C(1-f_n)$. En $G_n$ se tiene $X,Y'\asymp nD$. Al exigir los $j$ ceros iniciales se reemplaza $n$ por $n-j$ en los conteos. Para $j=1,2,3$ se obtiene
$$
 \Pr(W_j=1\mid\text{orden, sin paredes})=
 v^j(1+O(1/n)),\quad
 v=\frac{n^2}{(n+X)(n+Y')},\qquad
 |v-p|\le Cp\sqrt{\Lambda/n}.
$$
Las paredes modifican esa ley en variación total en una potencia arbitrariamente pequeña. Para una curva sin restricciones con total $X$, el valor en $j$ se representa por $\operatorname{Bin}(X,Q_j)$ con $Q_j$ la estadística de orden $j$ de $n-1$ uniformes independientes, por las separaciones uniformes de Dirichlet. La desigualdad binomial para las estadísticas de orden y la de Hoeffding condicional, seguidas de la unión en $j$, controlan las desviaciones mayores que $K_2 D a_n$ con cualquier potencia, eligiendo $K_2$ suficientemente grande. Se procede igual con $Y'$ y se divide a lo sumo por $H_n$. Así, por $g_p(1)=-2p(1-p)$, $g_p(2)=1+O(p)$ y (4),
$$
 S_n=p^2-2pv+v^2+O(K(p^2/n+p^3)).
$$
Los términos de índice $\ge3$ se acotan por $K W_3$. Como $n\le M^{1/3}\le\ell$, esto prueba (12).

En $G_{n_0}$ se reemplaza $W$ por $X_0$, su proyección sobre el exterior y toda la primera curva pasada. La acción en (4) queda intacta. Se tiene $\mathbb E_{n_0}X_0^2\le K p^3$. Para $pW_1$ esto sigue de Jensen y (12). La proyección de $W_2$ es de media $\le Cp^2$ y está acotada por $Kp$, pues dado el pasado se puede quitar por FKG la restricción creciente $V_j\ge U_j-1$ para acotar por arriba los dos ceros. El techo solo cambia la cuenta libre en un error de potencia arbitraria por (8). Por (6), el costo integrado en norma dual cuadrática de $G_{n_0}(X_0-S_{n_0})$ es $\le K V\lambda n_0^3 p^3\le K q$, usando $G$ también para su indicador. El resto inicial se pagó en (11).

Como los exteriores decrecen bajo $\nu_z$, para cada paso
$$
 G_n S_n-G_{2n}S_{2n}
   =G_{2n}(S_n-S_{2n})+G_n(1-G_{2n})S_n-(1-G_n)G_{2n}S_n .
$$
El primero está centrado en cada fibra de $2n$. Por (6), (9) y (12), cuesta en norma dual cuadrática integrada
$$
 K V\lambda n^3 p^4/n^2+O_A(\ell^{-A})\le K q n/\ell .
$$
En efecto en la excepción de herencia se usa la cota bruta $K$ y los extremos de $G_{2n}$. El segundo cuesta en primera media $\le K q n^{7/2} M^{-5/3}\le K q M^{-1/2}$ por (9) y (12). El último es despreciable por (9). El término terminal $G_{n_*}S_{n_*}$ cuesta $\le K V p^2/n_*\le K q M^{-1/3}$ por la masa integrada de los pivotes. Sumando las normas por (2), junto con (1), (3), (4) y (11), se obtiene
$$
 \mathbb E|N_J-p|J||\le K(1+\sqrt q+q M^{-1/3}).
$$
La última contribución dividida por $\sqrt q$ es $M^{1/6}\lambda^{-1/2}=o(1)$, lo que prueba (N).

## 6. Consecuencia para la inducción

Uniendo (N), [04, (CI)] y [03, (13)], se tiene en estas cajas deterministas
$$
 \mathbb E\left|\sum_{r\in J}c_r-|J|v(\lambda)\right|
 \le C_\epsilon\ell^\epsilon\sqrt q+O(M/\lambda^2).
$$
El segundo error dividido por $\sqrt q$ es $O(M^{1/2}\lambda^{-3/2})=o(1)$. Es exactamente [02, (I)], pues el cociente $\lambda/\ell$ está en un compacto. No se ha tomado ningún supremo aleatorio en esta cuenta. El coeficiente de segundo orden se necesita para $Y>2$. Las restricciones a $Y<8/3$ en este cierre proceden de [04] y [02]. Los cálculos del conteo admiten por sí solos $Y<3$.
