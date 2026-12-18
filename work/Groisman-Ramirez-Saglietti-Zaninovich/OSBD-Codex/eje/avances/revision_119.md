# Revisión de la anticoncentración con testigo en una sola cara

**13 de diciembre de 2026. Dictamen favorable para [119, (1)–(4)](119_anticoncentracion_con_testigo_de_un_solo_lado.md), prefijo SHA-256 7841aac02710d3de.** No encontré una implicación inválida. El costo de la intersección lleva el factor $\Pr(Z)$ incluso si ninguna testigo de $Z$ es óptima. Para conservarlo importan tanto el carácter existencial del test como la prohibición de leer marcas de la cara que se mueve. Sólo se fijan en esa cara los datos de RSK indicados abajo. Los enunciados son uniformes para cajas, fronteras y bandas deterministas en sus rangos. Los cortes temporales y las testigos sí pueden elegirse con el ambiente.

## 1. Escalas, lados y localización

En las $M$ filas de Poisson independientes de tasa uno, $\ell^\gamma\le M\le\ell^P$, $T=M\lambda$ y $\lambda\asymp\ell$, tomo la ventana de [08](08_geometria_minima.md) de grado mayor que $P+1$ para incluir la duración. Una frontera interior deja al menos $\zeta M$ filas en cada lado. En cada tiempo se permiten las dos versiones de corte aun cuando no haya marca, usando **la misma** versión para concatenar. Al invertir la cara posterior se invierten tiempos, lados y filas. Así su libre hasta el tiempo invertido es la primera longitud creciente que produce RSK. Casi seguramente no hay marcas coincidentes. Los supremos de pesos se alcanzan por finitud de la palabra. Para un test arbitrario de los admitidos se usa la hipótesis de medibilidad de los sucesos de existencia, incluidas las restricciones a las celdas de la prueba.

Escribo $G=C_k+F_k$ y $L=\max G$. Si $G(z)\ge L-B$ hay una cadena de ese presupuesto que cruza en $z$, por concatenación de libres. La recíproca se sigue por restricción. En (1), $1\le B\le\ell^{-\eta}\sqrt U\le\ell^{-\eta}s_M$. Por [08, (2)] con [113, (10)](113_colas_de_charlier_por_el_semigrupo.md), la duración del prefijo de cualquier cadena de ese presupuesto da $|z-k\lambda|\le K w_M$. En efecto $k\asymp M$ y $k^{-1/3}\sqrt{\Lambda+B/s_k}=o(1)$. La distancia de este corredor a las dos puntas es de orden $M\ell$, pues $K w_M/(M\ell)=K M^{-1/3}=o(1)$.

Sea $l=U/10$ en (1), o la longitud solicitada en (3). En ambos casos $c\ell^{2\eta}\le l\le w_M$. Cada celda relevante y sus dos vecinas son completas. El corredor invertido está a distancia $\le K' w_{M-k}$ del tiempo $(M-k)\lambda$, con constante que admite depender de $\zeta$. El módulo [07, (MC3)](07_tres_brazos.md), con el alcance por secantes de la [auditoría geométrica, §3](auditoria_coeficiente_geometria.md), da en cada vecina $\beta_\lambda l+O(K\sqrt l)$ saltos de la primera longitud, $\beta_\lambda=1+\lambda^{-1/2}$. Si $l$ supera el rango directo del módulo, bastan $O_\zeta(1)$ subdivisiones, permitiendo también las constantes del compacto de pendientes. Por ello el total $n$ en ambas y la cantidad $j$ en la primera en sentido creciente satisfacen $n\asymp l$ y $|2j-n|\le K\sqrt l$. Estas condiciones necesarias se usan en la fuente. Se descarta el fallo común antes de comparar masas.

## 2. Qué ley se mueve

Para una familia determinista de ternas disjuntas se fija la cara anterior completa y, si corresponde, los datos independientes del test. En la posterior se fija el tableau de inserción terminal, las **trayectorias** de todas las longitudes desde la segunda, las épocas de aumento de la primera fuera de las ternas, las épocas de aumento en cada central sin altura de base y el total $n_i$ en las dos vecinas **por terna**. Denoto esos datos por $\mathcal D$.

Verifiqué la aplicación de [100, §2](100_listas_de_cortes_y_casi_empates.md). Para $m=M-k$ filas el peso de una palabra en épocas ordenadas es $e^{-mT}$ respecto de Lebesgue, por cancelación entre la masa del total, las letras uniformes y las épocas ordenadas. En cada región de orden el paso a épocas por renglón es una permutación. El registro se obtiene por el orden de esas épocas. Fijados los renglones inferiores, hace falta y basta que el primero domine débilmente al segundo en todo instante, pues así cada forma intermedia es una partición. Por la inversión de [69, §2](69_bordes_colas_superiores.md) se recupera una única palabra. Esta identidad finita no depende del rango de $m$ de las cotas de [100, §1].

Dadas dos listas de $n_i$ uniformes en las respectivas vecinas de la terna $i$, se toman sus primeros $j_i,n_i-j_i$ puntos **en orden de generación** y sólo después se ordenan. Si $\nu_{\mathcal D}$ es la ley producto de las listas $V$, la ley auxiliar condicional es
$$
 \frac{\mathbf1_{\{\text{piso respetado}\}}}{Z(\mathcal D)}
       \prod_i 2^{-n_i}\binom{n_i}{j_i}\,\nu_{\mathcal D}(dV)
$$
con medida de cuenta en los repartos. Los volúmenes sin piso son $l^{n_i}/(j_i!(n_i-j_i)!)$. Hay un normalizador común al variar los índices, positivo para casi todo dato considerado. Con las listas fijas se comparan los pesos de origen y destino. No hace falta independencia entre repartos después de condicionar ni conservar las etiquetas de los relojes físicos de la cara posterior fuera de la terna. Esas etiquetas pueden cambiar al invertir RSK.

Para $d_*=\lfloor\sqrt l/\Lambda^{C_1}\rfloor$ se escoge $C_1$ mayor que el exponente del desequilibrio de §1. Entonces $d_*/B\to\infty$ uniformemente. Para $1\le d\le d_*$, $j+d\le n$ y
$$
 \left|\log\frac{\binom n{j+d}}{\binom n j}\right|
 \le \sum_{a=1}^d \left|\log\frac{n-j-a+1}{j+a}\right|
 \le C(dK/\sqrt l+d^2/l)=O(1).
$$
El cambio agrega $d$ saltos antes de la central y retira $d$ después. La diferencia del perfil queda entre cero y $d$, vale $d$ en toda la central y cero fuera de la terna. Esto conserva el piso, las puntas y los datos fijados. Las coincidencias con épocas de los otros renglones o con fronteras de celdas son nulas en las listas finitas. La comparación es válida simultáneamente para los dos lados de cada tiempo.

## 3. La existencia de una testigo y el conteo inverso

Para una celda central $J_i$ y su terna $D_i$, se conserva en la fuente la existencia de una testigo de $Z$ con cruce $z\in J_i$, la existencia de un corte de presupuesto $B$ fuera de $D_i$ y los requisitos de reparto de §1. Llamo $S_i$ a ese evento. Se limita la lista a ternas completas. En el acierto de regularidad, $Z\cap\mathcal A_k(B,U)$ obliga a algún $S_i$, pues al menos uno de los dos cortes separados está a distancia $\ge U/2$ del de la testigo y $3l<U/2$. No se escoge un índice de celda para después condicionar en su elección.

Al aumentar $j$ en cualquier entero $3B<d\le d_*$, el nuevo máximo $L'$ está en $[L+d-B,L+d]$. Si $a$ es el peso del prefijo de la testigo, puede ocurrir $a<C_k(z)$. Aun así $a+F_k(z)\ge L-B$, y en la imagen
$$
 a+F'_k(z)=a+F_k(z)+d\ge L-B+d\ge L'-B .
$$
Se conserva el prefijo con todos sus cortes y se reemplaza el sufijo por un óptimo desde $z$ con el mismo lado. El instante sigue siendo admisible incluso si dejó de ser una marca posterior. La propiedad $\mathcal R$ sólo lee datos conservados. Así $Z$ vale en la imagen. Además $L'>L$ y el exterior de $D_i$ no cambió, luego todos los cruces óptimos están en $D_i$.

A datos y listas fijos, los supremos central y exterior son $c+j$ y $e$, con $c,e$ independientes de la variación de $j$. En $S_i$ ambos están en $[L-B,L]$. Por tanto $|c+j-e|\le B$, lo que deja a lo sumo $2B+3$ índices de origen incluso al variar $L$. Dado el índice de destino cada origen determina $d$. Hay al menos $c_0 d_*$ destinos por origen. La comparación de masas de §2 y la integración en los datos y las listas dan
$$
 \Pr(S_i)\le C(B/d_*)\Pr(Z\cap\{\arg\max G\subset D_i\}).
$$
El lado derecho usa la ley ordinaria, porque se mayoró por **todos** los destinos que cumplen la condición indicada. Esta condición se lee en el ambiente de destino sin las listas auxiliares. Para sumar celdas se toma cualquier tiempo óptimo de cada ambiente, que pertenece a lo sumo a cuatro ternas cerradas. Se obtiene (1) con $K B/\sqrt U$ y un único fallo arbitrario, uniforme en $\mathcal R$.

## 4. Banda, momentos y origen aleatorio

**Banda.** En (2) cada restricción a $I$ tiene déficit local $\le B$ por sustitución y pendiente comparable por [08, (2)], ya que $h^{-1/3}\sqrt{\Lambda+B/s_h}=o(1)$. Se cumple $B\le s_h/\Lambda$ para $\ell$ grande. [08, §3] da en el evento simultáneo un corte de su malla determinista de $O(\Lambda)$ puntos con distancia $\ge U=c w_h/\Lambda^3$. Aquí $1\le U\le w_M$ y $B/\sqrt U\le C\Lambda^{3/2}\ell^{-\eta}\le\ell^{-\eta/2}$. Todos los cortes ensayados tienen los márgenes de §1. Si $I=[a+1,b]$, la propiedad leída hasta una frontera $f\le a$ puede leerse en el prefijo hasta cada uno de ellos, preservando la misma definición de $Z$. Se aplica (1) en cada candidato y se suman los precios. Para el sufijo se invierten ambos órdenes y los lados.

**Momentos.** En (3) fijo $r=\lceil p\rceil$ y elijo primero la potencia de excepción mayor que $(P+1)r+2$, pues hay $O(1+T)$ celdas. En cada clase módulo ocho considero sólo ternas completas, lo cual no pierde celdas relevantes en el acierto. Para un conjunto $S$ de $j_0\le r$ índices distintos de la clase se cambia en todos el reparto por el desplazamiento fijo $d_*$. Las ternas son disjuntas. La comparación de §2 cuesta $C^{j_0}$ y a listas fijas la preimagen para $S$ dado es única. En el destino cada central de $S$ supera estrictamente al máximo global de origen. Ninguna terna de la misma clase fuera de $S$ cambió. Luego $S$ es el conjunto de los $j_0$ mayores supremos de terna en esa clase, con separación estricta del resto aun si hay empates internos.

Como en §3 se integra mayorando por ese criterio en la ley original. A $j_0$ fijo hay a lo sumo un conjunto posible en cada imagen y $j_0!$ listas ordenadas. Los momentos factoriales en el acierto quedan acotados por $C^{j_0}j_0!$. Expandir potencias enteras en factoriales, sumar las ocho clases y pagar el fallo por el tope determinista da (3). Se usa $N^p\le N^r$ para conteos enteros. La constante no depende del origen determinista de la partición.

**Malla aleatoria.** En (4) se toma primero una partición fija de paso $u$, aplicable a (3) por $1\le u\le l/2\le w_M$ y la condición de tolerancia. Dado el ambiente, cada celda relevante engrosada $u$ a ambos lados tiene longitud $\le3u$. La probabilidad de intersecar la malla independiente trasladada es $\le\min(1,3u/l)$ por reducción módulo $l$. La primera media del número de celdas da $C u/l$. Para la intersección final se fija primero ese origen, se expresa la proximidad como existencia de una cadena de déficit $\le B$ cuyo corte en $k$ cumple la condición de distancia y se aplica (2) en la banda posterior. La condición de distancia es de prefijo. La equivalencia con $G(z)\ge L-B$ proviene de la concatenación de §1. Al integrar el origen se gana el factor $u/l$, con fallo arbitrario uniforme.

En los usos previstos en [120, §§2–4](120_traslacion_local_del_costo_en_una_cara.md), los requisitos adicionales de los tres sucesos $Z_i$ se leen en las primeras $f$ filas fijando la malla independiente. La relevancia se expresa por el presupuesto $20b$. Las bandas a distancia $O(m)$ de $f$ dejan márgenes proporcionales porque $m=o(M)$. Se tiene $s_r/s_m\asymp\ell^{-0.01}$, $\sqrt l/s_r=\ell^{-0.015}$, $\sqrt u\asymp\ell^{0.801}$ y $b\asymp\ell^{0.00005}$. Los cocientes requeridos admiten margen de potencia aun tras factores polilogarítmicos. Esto verifica la interfaz probabilística de [119]. Las implicaciones deterministas propias de [120] requieren su revisión separada.
