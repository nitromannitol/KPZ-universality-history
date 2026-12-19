# Auditoría de la reinserción y las sumas canónicas para la pendiente física

**13 de diciembre de 2026. Dictamen favorable a [10, (11)], [12, (1)–(3)] y [13, (1)] en la cadena de [115, §2].** Verifiqué [10](10_cortes_canonicos.md), [12](12_reinsercion.md), [13](13_sumas_canonicas.md) y las reglas de [15](15_centro_canonicidad.md) que se conservan en [23](23_jerarquia_afin.md). Los prefijos SHA-256 son respectivamente 01bd2f9fcbc6, b656cee99a3d, 81753921f5f9, a98a12953cdf y 06abc5cdc98b. Cotejé el arranque ordinario con $P=8/3$ de [115](115_arranque_directo_y_pendiente_de_apoyo.md), versión 46c6907530d1. No encontré una pérdida de potencia ni una condición faltante para los puntajes de esta aplicación.

Hay cuatro precisiones que importan en la integración.

* El costo localizado en [10, (7)] exige **visitar la fila ensayada**, como en [20, §3]. El tope por falta de injerto y el valor cero por no poder leer un corte son convenciones distintas.
* El prefijo de [12] incluye el tiempo y el lado de su último corte. Sus relojes son los de las filas permitidas. No incluye etiquetas exteriores ni la rejilla de todas las marcas de filas futuras. Para [13] se entienden todas las condiciones de regla de [12, §1], incluida la medibilidad conjunta.
* La potencia del residuo determinista en [12, (3)] se fija **antes** del horizonte. Luego se pueden pedir todas las potencias de excepción y pérdidas arbitrariamente pequeñas con ese centro.
* Para la dispersión basta [112, (2)]. Para [20, §3] y [21, §5] también se usa una media de omisión de **una fila fijada** en cajas de altura del orden de $\ell$. En §1 doy la comprobación en ese rango desde [01], sin usar la demostración de [08, §5].

## 1. Entradas, geometría y lectura

Trabajo en la ley de filas independientes de Poisson de tasa uno, extendidas en tiempo si hace falta, con $D=\sqrt\ell$, $q_h=h/\ell$, $s_h=D h^{1/3}$ y $w_h=s_h^2$. La duración por fila $\lambda$ satisface $\lambda/\ell$ en un compacto positivo ampliable. Los grados de las ventanas son arbitrarios y fijos. $K$ permite potencias fijas de $\Lambda\asymp\log(2+\ell)$. Los fallos de potencia arbitraria se fijan antes de las uniones y de integrar topes polinómicos. Distingo la media para extremos deterministas, el supremo sobre celdas deterministas y las cotas simultáneas anteriores a cualquier selección de extremos.

Tomo [01]–[08] con las precisiones de [ahorro](auditoria_coeficiente_ahorro.md), [conteos](auditoria_coeficiente_conteos.md) y [geometría](auditoria_coeficiente_geometria.md). [113, (1), (2), (10)] da la entrada de colas, la repulsión a tiempo fijo y la tangente de toda duración. El módulo [07, (MC3)] se usa desde orígenes deterministas a separaciones $\le 2w_h$ salvo factores fijos, en corredores de radio $K w_h$, con centrado por la pendiente verdadera. Si se excede esa separación por un factor polilogarítmico se subdivide. [08, (2)] da en una subfranja de $h\gtrsim\Lambda^{12}$ filas, a déficit $b$, error relativo
$$
 C_A\big(\sqrt\Lambda\,h^{-1/3}+\sqrt{b/(D h)}\big)
$$
cuando tiende a cero. Cada restricción hereda déficit por sustitución. En los usos de [08, §3] las alturas crecen como potencia, las cadenas originales son disjuntas en marcas, la primera pendiente es comparable y los déficits locales son $\le s_h/\Lambda$ con margen. Se obtiene separación $\gtrsim w_h/\Lambda^3$ en una malla de $O(\Lambda)$ cortes. En [08, (4)] el corte es determinista con márgenes $\gtrsim h$ y $(1+b)/s_h$ decrece como potencia. Al aplicar la forma ponderada se usa sólo un costo no negativo y de cota polinómica de la canónica y de los relojes de una cara. En la imagen binomial en la otra cara, sube el máximo exactamente en el incremento, conservando el último cruce con sus lados y la restricción en la cara cobrada. Esto permite incluir el cruce en el test.

**Una fila.** [01, §5] da $\Pr(O_i)\le K/\ell$ a margen $\ge\ell$ en el dominio de esa nota, incluso si el margen es pequeño respecto de la altura total. En una caja de $M\ge\ell^\gamma$ con márgenes $\ge cM$ se verifica la misma cuenta. En efecto sea $m_0=\lceil\Lambda^{12}\rceil$ y tómese una banda de $2m_0+1$ filas centrada en $i$. Por [08, (2)] las restricciones a banda, prefijo y sufijo del óptimo tienen duraciones características, y en la banda se puede sustituir su libre por $(1+1/\sqrt\lambda)v+(2m_0+1)\sqrt\lambda$ con error $K\sqrt\ell$. Para esto basta Chernoff por fila en tiempos $\le C m_0\ell$ y una partición de la duración $v$ según la cadena. La lista de entrada de [01, §2] sólo usa las filas exteriores. Las vecinas de largo $\lambda\Lambda^{K_0}$ caben porque este largo es $o(w_{\lfloor cM/2\rfloor})$ para cualquier $K_0$ fijo. El prefijo tiene altura $\gtrsim M$ y el corredor de las entradas admisibles está en el de (MC3). El desequilibrio de las vecinas se acota en unidades de la raíz de su largo con exponente logarítmico fijado antes de $K_0$. El desplazamiento de $O_{\log}(\sqrt\ell)$ saltos en esas vecinas, como en §4 de este dictamen, da media polilogarítmica del número de celdas. No se requiere $M/\ell\to\infty$.

En la omisión hay una llegada de salto que cruza $i$, en filas a distancia $<m_0/4$ del centro salvo fallo arbitrario por duración, con espacio temporal $\ge c' m_0\ell$ a ambos lados dentro de la banda. Cada celda exterior permite una ventana determinista de longitud $K\ell$ para la llegada. En el prefijo y sufijo de la llegada se exigen respectivamente dos gradientes de suma $\le0$ y dos de suma $\le1$ por [01, §2], con reinicio a cero en intervalos contiguos de longitud $c''m_0\ell$. En la fórmula de Mecke se retira la propia llegada, excluida de ambos intervalos. Por la comparación de gradientes de [auditoría de geometría, §8](auditoria_coeficiente_geometria.md), con ancho $\asymp m_0$, cuesta $K/\ell$ por lado y $O(e^{-c m_0})$ adicional. Los dos intervalos son independientes en la ley de la banda a tiempo de llegada fijado. Se integra su producto en $K\ell$ unidades de tiempo y se suman $O(m_0^2)$ parejas de filas y la lista exterior. Resulta $K/\ell$. La transferencia siguiente aplicada al indicador de $O_i$ da el caso de [08, (6)] usado para la fila central en $9\lceil\ell\rceil$ filas. Para (SP), [112] con $r=1$, $a=b=0$ controla simultáneamente los intervalos de cada óptimo, pues se pueden completar todas las filas omitidas con duración cero.

**Transferencia de medias.** Se usa la recursión de [02, §2] para un puntaje canónico no negativo de tope polinómico y soporte interior, con centro y parámetros fijos. En cada paso se corta, si es necesario, una franja de $h_0\asymp M/\lceil\Lambda\rceil$ filas, con constante pequeña según los márgenes. Hasta profundidad $\lceil\Lambda\rceil$ las franjas recortadas dejan el soporte estrictamente dentro y márgenes proporcionales. Para celdas de ancho $\le w_M$ se usan piezas de ancho $\delta_0 w_{h_0}$, $\delta_0=\Lambda^{-B}$. Los vértices de los recortes tienen pendiente a distancia relativa $O_{\log}(M^{-1/3})$ de la inicial. En efecto al recortar se multiplica la desviación de duración por $1-h_0/M'$ a altura actual $M'$ y se suma a lo sumo $K(w_M+w_{h_0})$, durante $O(\Lambda)$ pasos.

En caso de encuentros con los dos flancos hay una canónica de esquina que coincide en el soporte. Si se encontraron flancos distintos se usa el extremo inicial del primero y el final del segundo, pues el orden fuerza encuentros con esa esquina en ambos bordes. Vale la herencia entre vértices de la rejilla, incluidos pasos verticales. Si falla un lado hay tres óptimos sin encuentro en ese borde y disjuntos en marcas. Se amplía la salida a la ventana determinista de radio $K w_{h_0}$ obtenida por duración y se olvida la otra punta. La variación atribuible a esa punta es $O((h_0/M)w_M)=O(w_{h_0})$. Se quita la condición de duración antes de multiplicar por la media residual, que lee filas disjuntas. [07, (B3)] cuesta $K\delta_0^{9/8}$, y se suman $K/\delta_0$ piezas de **un solo extremo**. Las potencias de estos $K$ son independientes de $B$. Se hace $K\delta_0^{1/8}\le\Lambda^{-2}$, suficiente para absorber el tope al final de la recursión. El costo de vértices sí puede depender de $B$ y sigue polilogarítmico. Este argumento de primera media permite conservar un mismo centro en todos los recortes.

## 2. Costo de imponer un corte de [10]

Verifiqué también la parte de [10] que precede al puntaje pequeño. Aquí $B_h=1+\sqrt{q_h}+q_h\ell^{-\xi}$ y $5/6\le\xi\le1$. (1) y (4) son implicaciones de (V) y (D). [06, (3)] da la entrada de visitas completas con $\xi=5/6$ y el centro de dos términos.

Para $l\le\ell$ se puede ampliar el intervalo de visitas a $\max(l,\lceil\Lambda^{12}\rceil)$ filas, truncando en la caja, y pagar las visitas completas entre cortes de la canónica. El centro es acotado. Para $l\ge\ell$ se usa directamente el intervalo. Se tiene $q_l l^{-1/3}\le B_l$, por comparación con $\sqrt{q_l}$ hasta $\ell^3$ y con $q_l/\ell$ después. Con (V) esto da el lado alto. Para el bajo basta una rival de pérdida $b<l v_*(\lambda)$. Al liberarla en el intervalo se gana al menos el costo completo allí, conservando sus dos cruces. Si $\Delta$ es el cambio relativo de pendiente y $b'$ el déficit que queda, se tiene
$$
 \Delta\le K l^{-1/3}+C\sqrt{b/(Dl)}=o(1),\qquad
 b'\le C_\eta\ell^{2\eta}(B_l+q_l\Delta).
$$
La primera desigualdad vale ahora con $b'\le b$. Con $x=B_l/q_l\ge\ell^{-1}$ queda
$$
 \Delta\le Kx+C_\eta\ell^{-3/4+\eta}\sqrt{x+\Delta}
 \le Kx+C_\eta'\ell^{-3/4+\eta}\sqrt x+\Delta/2+
                       C_\eta''\ell^{-3/2+2\eta}.
$$
Para $\eta<1/4$ resulta $q_l\Delta\le K B_l$. (D) y (V) en el costo pagado dan (1).

En (3) el signo positivo es la pérdida adicional por forzar el cruce de la canónica, ya que el libre se suma en ese cruce. Para una escala $h$ de anclas se incluyen ambas filas de marcas reales y se excluyen las marcas mismas del cálculo central. Se quitan de la exigencia esas filas ya visitadas, manteniendo la de cualquier extremo ficticio. Las visitas pendientes siguen formando un intervalo. Por sustitución la rival paga exactamente su costo central y la canónica es libre allí. Las pendientes de la caja central y sus dos hijos canónicos se encierran usando los cortes contiguos a las anclas, con diferencia de a lo sumo dos filas. El cambio relativo es $O_{\log}(h^{-1/3})$. La diferencia entre imponer los dos hijos y el costo central es una cota superior de $X$, de orden $\ell^{2\eta}B_h$ por (1), (V). Si es positivo hace falta una omisión canónica en el intervalo central pendiente.

Salvo en el mínimo, el fracaso de $h/2$ deja sin marca común el tramo de distancias entre $0.07h$ y $0.10h$ en uno de los lados. Está dentro de las anclas elegidas, a distancia comparable con $h$ de ellas. Liberar las dos partes en un corte allí, conservando el tiempo de la rival, deja déficit $\le C_\eta\ell^{5\eta}B_h$. En efecto para $h\ge\ell$ se aplica la absorción anterior a las dos pendientes usando ahora (1) arriba en el centro y abajo en las partes, con $b\le C_\eta\ell^\eta q_h$. Para $h<\ell$ basta $b$.

En bloques de $m=\lfloor\min(h/1000,\ell^{9/4-\zeta})\rfloor$ se suma el déficit local de la rival **antes** de liberar. Es $\le b$, por lo que la fracción por encima de $s_m/(2\Lambda)$ queda en $K\ell^{\eta-2\zeta/3}$ para $h\ge\ell$. Para $h<\ell$ ya $b\ll s_m/\Lambda$. Se obtienen $\gtrsim h/m$ cortes separados distintos entre $K h/m$ candidatos, pues una frontera se cuenta a lo sumo dos veces. Cada cruce se conserva por separado al liberar. Para el uso de [08, (4)], hasta el tope se tiene
$$
 B_h/s_h\lesssim \ell^{-1/2}+h^{1/6}/\ell+h^{2/3}\ell^{-3/2-\xi},
$$
y después $B_h\lesssim\ell^{7/6}$ por $M\le\ell^3$, $s_m\asymp\ell^{5/4-\zeta/3}$. Bastan $\eta<\zeta/4$ y $5\eta+\zeta/3<1/12$ con $0<\zeta<1/20$.

Pagar (5) por el número de candidatos exitosos dividido por la multiplicidad necesaria da (6). Para $h<\ell$ se cobra en cada corte la cuenta de omisiones de las $O(h)$ filas cercanas a $f$, por caras separadas, de media $\le Kq_h$ por margen $\gtrsim H\gg\ell$. Cuesta $K\ell^{7\eta}q_h/s_h$. El tamaño mínimo cuesta $K\ell^{2\eta+\delta-1}$, admisible por $\delta<1/16$. Hasta el tope $q_h\ell^{-2\xi}$ queda acotado y $q_h/s_h$ crece como $h^{2/3}$. Después se suma $q_h(1+q_M\ell^{-2\xi})\ell^{-5/4+\zeta/3}$. Con $H\gtrsim r$ y $\sum_Pq_H=O(q_M\log M)$ se sigue (4) eligiendo primero $\zeta$ y luego $\eta$. Los testigos permiten el supremo en $J$ con partición determinista de filas. En [23] se usa la identidad de (3) y la cota de [22] para los incrementos mayores. No hay que extender (4) de [10] más allá de $\ell^3$.

## 3. El puntaje $F$ y las reglas locales de [15]

En un bloque de $r$ filas se usa la regla individual $\widehat c_j^{\,r}$ de [20, §3], con $K_*=(\log(2+\ell))^{200}$, común a todos los radios y grados fijos una vez que $\ell$ es suficientemente grande. Si se visita $j$ vale cero. En la omisión se minimiza la pérdida entre dos marcas canónicas de filas estrictamente menor y mayor a distancia $\le r$, conservándolas y exigiendo la visita a $j$. Se trunca en $K_*$ y se usa ese valor si no hay injerto viable. El requisito de visitar todas las intermedias se deducirá en los injertos aislados. Imponerlo en la definición individual cambiaría la regla de [20].

Para un corte tras la fila $f$ se busca la primera marca recogida en $f+1,\ldots,f+r$ y se toma su instante por la izquierda. Si existe es la primera en las filas mayores. Todo cruce anterior se podría posponer hasta allí conservando la cadena. El criterio incluye saltos que atraviesan varias filas en un mismo instante. La marca que determina la entrada queda disponible y la que determina la salida queda fuera. Si falta una marca requerida se usa cero para el puntaje del bloque. Esta última convención se aplica a $F$ y a los incrementos de [15, §2], usando $h$ en lugar de $r$ para éstos. Si se pudieron leer los cortes pero hay inviabilidad, se satura en el tope superior para $F$ y la regla de déficit completo, y se usa cero para el incremento. Así la lectura, incluso excepcional, cabe en las $3r$ o $3h$ filas. Las elecciones y los supremos en celdas se reducen a palabras finitas y posiciones laterales de cortes. No hay dependencia de la pendiente. Las canónicas que coinciden en ese tramo dan los mismos puntajes con los mismos relojes.

En tamaños que crecen como potencia, la falta de marcas en todo un radio contradiría [08, (2)] por completación de duración cero en una subfranja. Para $r\asymp\ell^{1+\delta}$ con $0<\delta\le1/2$, [06, (3)] aplicado a la caja entre ambos cortes y (SP) en la madre dan $D_i^\pi+S_i^{[r]}\le C_\alpha K_*\ell^\alpha q_r$ simultáneamente. Así el recorte de [10, (7)] no actúa fuera de la excepción si $\alpha<\eta$. Para el cálculo de primera media se conserva siempre el recorte.

**Localización individual.** En un óptimo que visita $j$ el arco entre marcas comunes que la encierra tiene pérdida $c_j$ al injertarlo solo. En efecto las demás pérdidas son no negativas y el arco aislado ya impone la visita. Todo candidato local se prolonga en la raíz. Por [01, §5] una inserción a distancia temporal $O(\Lambda)$ sacrifica marcas de $O(\Lambda^{12})$ filas y cabe en $K_*$ salvo fallo arbitrario. Por tanto una discrepancia exige omisión y un arco sin ancla a distancia $\le r$ en al menos un lado. En ese lado cabe una banda determinista de altura $\asymp r$ a distancias entre $r/3$ y $2r/3$, incluso con márgenes de sólo $c'r$, $c'>1$. La rival tiene déficit polilogarítmico. La separación y [08, (4)] con costo la omisión en la cara que contiene $j$ cuestan $K\Pr(O_j)/s_r$. La multiplicación por los topes y la suma en las filas dan [10, (8)], con $q_r/s_r\le g_r=q_r\ell^{-5/6}$. Los costos individuales en filas vacías se toman cero y las excepciones se pagan por momentos del total de marcas.

**Signo bajo en (9).** Sea $J$ el bloque, $M\asymp r$ y márgenes $\ge c'r$. El costo de imponer $J$ desde la raíz es $\le D_i^\pi$. Los ahorros positivos de sus arcos cortos se pagan por [01, (5)]. Para los largos se necesita la demostración de [02, §5], pues la tira puede ser menor que $M/2$. En esa prueba se parte ahora de (U) ya establecido para todos los intervalos, por ejemplo hasta $\ell^Y$ con $3/2<Y<8/3$. Los márgenes son de proporción fija y se puede tomar $5d<\delta$ en [02]. Para un arco de ahorro positivo de escala $h\ge2\ell$, entre los cortes canónicos exteriores de sus filas, su pérdida $d_e$ es menor que $S_e\le |I_e|v_2(\mu)+C\ell^\alpha\sqrt{q_h}$ por sustitución y (U). Aquí $I_e$ es la parte exigida entre las anclas y $\mu$ la pendiente del tramo. Luego $d_e\le C\ell^\alpha q_h$. En un corte de la mitad central las pendientes de la rival son próximas a $\mu$ con error relativo $K h^{-1/3}+C\ell^{\alpha/2-3/4}$ por duración. Al multiplicar por $q_h$ este error es $\le K\sqrt{q_h}$ en el rango $h\le C\ell^{3/2}$. Liberar las dos partes conservando el cruce gana al menos $|I_e|v_2(\mu)-C_\alpha\ell^\alpha\sqrt{q_h}$ por (U), pagando centro acotado si una de las partes tiene menos de $\ell$ filas. Tanto el ahorro como el déficit restante son $\le B=C_\alpha'\ell^\alpha\sqrt{q_h}$.

En una malla de bloques de altura $\asymp h$ dentro de la mitad central, $d_e/s_h\lesssim\ell^{\alpha-1/2}$ permite la separación antes de liberar. Hay $K M/h$ candidatos que pueden servir cada uno en el interior de a lo sumo un arco. El precio por [08, (4)] es $K(M/h)B^2/s_h\le K q_M\ell^{2\alpha-5/6}$. Esto verifica el uso de (L) para ese $J$ sin aplicar a un intervalo corto la hipótesis (I). La suma de escalas y (8) dan el signo requerido.

**Signo alto.** Todas las filas cuestan en la raíz con margen mayor que $20\ell$. Fuera de $\mathcal X$ de [01, (4)] el arco aislado de costo $c_j$ tiene longitud $a_j<\lceil\ell\rceil$ y no hay otra fila evitable en radio $6d_j$, $d_j=\max(a_j,\lceil\ell^{1/8}\rceil)$. Una fila intermedia que faltara sería evitable por el propio injerto. Si se deja margen $3d_j$ hasta ambos bordes del bloque, las zonas de radio $2d_j$ son disjuntas por la mayor de las dos distancias. En la reparación de [06, §2] dentro del bloque se usan cortes auxiliares en la última marca por fila visitada de la misma cadena, con el extremo temporal de salida fijado. Las rachas de retraso tienen largo $<\lceil\Lambda^{12}\rceil\ll d_j$. Las dos fronteras de cada zona están en filas visitadas sin cabeza de racha en las filas previas necesarias. Allí coinciden los cortes auxiliares y reparados. Se reponen la cadena y el injerto en cada zona. La escalera final de [06] no las toca. Sólo se cobran las rachas nacidas en fallidas, sus sucesoras y, si hay fallidas, el cierre en una de ellas. Si no hay fallidas, basta el injerto directo en la canónica para visitar todas las filas, incluida la última. Una constante adicional incondicional destruiría la media a esta escala.

Las fallidas en $\mathcal X$ cuestan $C_\alpha\ell^\alpha g_r$ en media. Las omitidas a distancia $O(\ell^{1/8})$ del borde artificial cuestan $K\ell^{-7/8}$. Para las restantes con $h\le a_j<2h$ hay que tener $j$ a distancia $O(h)$ del borde. Para $\ell^{1/8}/2\le h\le2\ell$ se toma un bloque entero de malla de altura proporcional a $h$ estrictamente dentro del arco. Hay $K$ cortes candidatos por borde y escala, de márgenes $\gtrsim r$ en la raíz. Se cobra en cada cara de cada candidato la cuenta de omisiones de las $O(h)$ filas de borde correspondientes. Su media es $\le Kq_h$. [08, (4)] con presupuesto polilogarítmico da $Kq_h/s_h$, de suma $\le K\ell^{-5/6}\le K g_r$. Con el recorte en las excepciones esto verifica (10) y (9).

**Extremos móviles.** En las $9r$ filas la lectura ocupa $3r$ y tiene $3r$ libres a cada lado. Se puede usar la transferencia de §1 con $h_0=\lfloor 3r/(8\lceil\Lambda\rceil)\rfloor$, conservando más de $2r$ de margen al bloque en cada recorte. Se aplica (9) a los vértices con los mismos $r,L,K_*$, usando como puntaje $|F_i|$. Los anchos $K w_r$ admiten cubiertas polilogarítmicas. Esto da [10, (11)] con cualquier pérdida solicitada y también para el $r$ diádico de [23].

## 4. Eliminación y reinserción de [12]

Sea $H=9r$, $T=M\lambda$, $f$ la altura anterior, $p=M-f-H$ la posterior, $f,p\ge c_0M$. Al trasladar el sufijo en $-V_0$ con $V_0=H\lambda_0$ y $|\lambda_0-\lambda|\le C\ell r^{-1/3}$ queda la caja **determinista** de altura $M-H$, tiempo $T'=T-V_0$ y pendiente $\theta$ con $|\theta-\lambda|/\ell\le C r^{2/3}/M$. Sean $A,C$ las caras del prefijo y sufijo en su coordenada común. El último cruce $s$ maximiza $A+C$ en $s-$ cuando es interior. Debe haber una caída unitaria de $C$ y no hay salto simultáneo de $A$ casi seguramente. Los márgenes y la duración lo sitúan a distancia $K w_M$ de $f\theta$ y a distancia macroscópica de ambas puntas.

El problema original se escribe $A(x)+L_B(x,y+V_0)+C(y)$. Por mínimo y máximo coordenados de cortes óptimos se pueden escoger simultáneamente los dos cruces más tardíos, y después la canónica de la banda entre ellos. Con los lados se preserva la disponibilidad de las marcas de frontera. [08, (2)] en las $H$ filas da
$$
 |x-y|\le C_A\sqrt\Lambda\, w_H+H|\lambda-\lambda_0|
           \le R=\Lambda^2 w_r=o(V_0).
$$
En el prefijo y sufijo da $|x-f\theta|+|y-f\theta|\le K w_M$ y $0<x,y<T'$. Sólo se precisa en este evento la representación en el dominio reducido. En las ventanas truncadas se subdivide por los saltos de las caras y las marcas de $B$ en ambas coordenadas, distinguiendo lados y usando los extremos alcanzables al intersectar con el polígono. Son opciones finitas y medibles. No hay coincidencias entre saltos distintos al desplazamiento fijo de una frontera oblicua casi seguramente. La misma marca de $B$ no puede intervenir en ambas puntas pues $V_0>R$. Con el desempate lexicográfico común, un óptimo de la ventana grande estrictamente dentro de los dos límites de la menor se conserva, también si toca la restricción oblicua común.

Para los pares considerados la expansión del libre en $B$ tiene pendiente $\mu_0=1+\lambda_0^{-1/2}$ y resto $K s_r$. En efecto las colas de [113] valen en la malla entera con redondeo bilateral y $R^2/(\ell^{3/2}r)=O_{\log}(s_r)$. En $C$ el signo de la pendiente es negativo, y $|\theta^{-1/2}-\lambda_0^{-1/2}|\le C/s_r$. (MC3) sobre distancias $\le R$, por subdivisión si exceden $2w_p$, produce el mismo error en la cancelación con $\mu_0(y-x)$. Comparar con $(s,s)$ en los lados del máximo obliga a
$$
 A(x)+C(x)\ge \max(A+C)-u,\qquad u=K s_r .
$$
Las ventanas físicas truncadas se toman como en [12, §2] y están en el mismo corredor. En falta de espacio se aplica la convención de valor cero.

**Lista exterior.** Se construye en las caras, sin condicionar los relojes de la banda. Si el corredor contiene sólo un número polilogarítmico de celdas de ancho $w_r$ basta tomar todas. En otro caso se agrupan en piezas de largo $l=w_r\lceil\Lambda^b\rceil\le w_M$. En las dos vecinas hay $n\asymp l$ saltos de $A$ y reparto $j,n-j$ con $|j-n/2|\le K_1\sqrt l$ por (MC3) desde el origen fijo, subdividiendo por un factor fijo si hace falta. La potencia de $K_1$ se fija antes de $b$. Se fijan la cara opuesta, el exterior del triple, los tiempos y cantidad de saltos centrales y el piso. Con dos listas uniformes ampliadas de longitud $n$ rige el peso binomial por el indicador de piso. Pasar $d=\lceil2u\rceil+2$ de la segunda vecina a la primera eleva el centro en $d$ y no baja el perfil. El logaritmo del cociente de masas está acotado por abajo por $-C(d K_1/\sqrt l+d^2/l)$ para $b$ suficientemente grande.

Para índices separados por ocho se efectúan a la vez los cambios, inyectivos dados los índices y las listas ampliadas. Cada pieza cambiada supera el máximo anterior y fuera de las ampliaciones nada cambió. Localizando un máximo en la imagen se conoce una pieza movida salvo una posición a cada lado. Se borran las posiciones a distancia hasta tres de ese máximo y se repite. Se elimina una sola ampliación pertinente por vez. Esto acota la multiplicidad para cada momento factorial en cada clase módulo ocho. La regularidad sólo se pidió en la fuente. Volver a celdas de ancho $w_r$ cuesta un polilogaritmo. Se obtiene (7).

Si $\mathcal R(a)$ es el retorno de [12] a distancia $\ge a$, tomando $h\asymp(a/\ell)^{3/2}$ en [08, (4)] se tiene $w_h\asymp a$, $s_h\asymp\sqrt a$, $(1+u)/s_h\le K\ell^{-\delta/2}$ para $w_r\ell^\delta\le a\le w_M$. Esto prueba (8), ajustando constantes por los márgenes. En cada celda candidata hay $K$ vecinas para $y$, con distancia de centros en coordenadas originales $H\lambda+O_{\log}(w_r)$. Se trunca la longitud de la lista en $\ell^{\epsilon/3}$ por momentos de todos los órdenes, se dominan los puntajes por los supremos de (G), y se retiran las condiciones que leen $B$. Para todo evento exterior $W$ se paga $C_\epsilon\ell^\epsilon g\Pr(W)+O_A(\ell^{-A})$ por (G) e independencia de $B$. El mismo argumento admite un número logarítmico de radios. Si $U\gg R$, una diferencia entre $Z$ y $Z^U$ requiere $\mathcal R(U/2)$ salvo los fallos ya pagados. Así se puede usar ese retorno en (9).

## 5. Ley armónica y puentes de [12, §3]

Los dos pares parten de cero, son independientes y en cada uno se usa la transformada armónica del orden débil, con tasa $\mu=1+\lambda^{-1/2}$. La densidad en tiempo $U$ es $h=P(U)-Q(U)+1$ por el indicador de orden hasta $U$. La brecha más uno detenida al morir en cero es una martingala, integrable en horizontes acotados por la suma de las cuentas más uno. Conserva masa uno. En la cara izquierda se leen hacia atrás los incrementos de $A$ y luego los de $C$ en la orientación opuesta. En la derecha las funciones en ese orden son $C(0)-C(u)$ y $A(u)-A(0)$. La unidad $C(0-)-C(0)=1$ impone desigualdad estricta del valor a la derecha y permite empates a la izquierda. No hay quinta cuenta aleatoria para la caída central.

Por reflexión e inversión de Fourier, el núcleo de la brecha estricta transformada entre $d,e\ge1$ es
$$
 \frac ed\frac2\pi\int_0^\pi e^{-2\mu t(1-\cos v)}
                      \sin(dv)\sin(ev)\,dv
 \le C e^2(1+t)^{-3/2}.
$$
Se usa $|\sin(kv)|\le kv$ y $1-\cos v\gtrsim v^2$. Al sumar hasta $K s_r$ en $t=j w_r$ se obtiene $\min(1,K'j^{-3/2})$ uniformemente en el estado de partida. Las cuentas tienen concentración simultánea en $[0,U_\infty]$ por malla, Chernoff y Cauchy–Schwarz, pues el segundo momento de la densidad es polinómico. Se aplica [113] en toda la banda de tiempo polinómico y se vuelve a comparar con el origen. Toda celda candidata obliga a brecha $\le K s_r$ en su extremo más cercano a cero. Iterando el núcleo en índices ordenados y sumando sus incrementos se acotan todos los momentos de la cuenta por polilogaritmos. Si $U\ge4R$ y cambia el puntaje en $U'\ge U$, el candidato de la ventana mayor satisface $|x|\ge U-R$, así que el precio del retorno se acota por la cola desde $j\ge U/(3w_r)$, de orden $K s_r/\sqrt U$. Para $w_r\le U\le4R$ el cociente inverso se absorbe en los logaritmos. La misma estimación de listas con la banda independiente da (11). Las diferencias se calculan con **los mismos procesos y la misma banda en ambos radios**.

**Densidad.** Para un prefijo ordenado hasta $(i,j)$ a tiempo $U$ y terminal $(a,b)$ a tiempo $V$ denoto $d=i-j+1$, $e=a-b+1$, $z=b-i-1$. Al sumar uno a la coordenada superior, el núcleo sin colisión en el resto es
$$
 p_{V-U}(a-i)p_{V-U}(b-j)
       -p_{V-U}(b-i-1)p_{V-U}(a+1-j),
$$
donde $p_t$ es la masa de $\operatorname{Pois}(\mu t)$. La razón del producto cruzado al directo es $\prod_{\nu=1}^d(z+\nu)/(z+e+\nu)$ por factoriales. La probabilidad de orden desde el comienzo dados los terminales es $e/(a+1)$. Se divide también por $d$ para pasar de la ley del prefijo libre a la armónica. Esto reproduce la densidad de [12, (12)].

Con $U/V\le\ell^{-\rho}$ y puntas típicas todos los argumentos del resto son positivos. En Stirling, al cambiar $V$ por $V-U$ y el desplazamiento centrado en $O_{\log}(\sqrt U)$, el logaritmo del cociente de cada masa escalar es $O_{\log}(U/V+\sqrt{U/V}+V^{-1/2})$. Para el producto, la suma de las cantidades que se restan de uno es
$$
 S=\sum_{\nu=1}^d\frac e{z+e+\nu}
 =\frac{de}{\mu(V-U)}\big(1+O_{\log}(V^{-1/2})\big)
 \le K\sqrt{U/V}.
$$
El complemento del producto está entre $S-S^2/2$ y $S$. El error es relativo aun si una brecha vale uno. Como $(a+1)/(\mu(V-U))=1+O_{\log}(U/V+V^{-1/2})$, resulta (12). Las colas atípicas cuestan una potencia arbitraria bajo ambas leyes por el momento de la densidad armónica y por las binomiales de los puentes divididas por una probabilidad de orden $\ge1/(a+1)$. La desviación de sus centros binomiales es $O_{\log}(U/\sqrt V)$.

En los dos pares se multiplican las densidades. Para $V\ge w_r\ell^{3\rho}$ se empieza en $U_0=w_r\ell^\rho$ y se duplica hasta $U_*=V\ell^{-\rho}$. El término inicial de (13) cuesta $K\ell^\alpha g\sqrt{U_0/V}$. En un salto $U\le U'\le2U$ se transporta la diferencia bajo la ley común hasta $U'$, con precio $K\ell^\alpha g\sqrt{U'/V}\,s_r/\sqrt U$. Se paga la cola hasta $U_\infty$ por (11) a $U_*$. Sumando resulta $C_{\epsilon,\rho}\ell^{\epsilon+\rho/2}g s_r/\sqrt V$ con $\alpha<\epsilon$, incluso con puntaje con signo. En los complementos se usó el tope polinómico.

## 6. Datos de las caras y prefijo en [12, §4]

En coordenadas originales la inversión de [04, §3] se efectúa en $[0,T']$ en las primeras $f$ filas y en $[V_0,T]$ en las últimas $p$, con inversión de tiempo y filas en la segunda cara. Se revelan los relojes crudos **fuera de los respectivos intervalos**, las listas expulsadas y terminales intermedios, los dos perfiles fuera de $(s-V,s+V)$ en coordenadas reducidas, los valores a ambos lados de $s$ y $s$ mismo. El fallo de espacio para el mayor radio es medible en $s$ y de potencia arbitraria. Descontado éste, $\mathcal D_W\subset\mathcal D_V$ para $W\ge V$. Nada se revela en $B$.

Para verificar la ley condicional, en una cara creciente, con reloj $Y_j$ y perfil $A_j$, se tiene
$$
 K_j=\sup_{v\le\cdot}(A_{j-1}(v)-Y_j(v)),\quad
 R_j=A_{j-1}-K_j,\quad A_j=Y_j+K_j .
$$
El mínimo entre el terminal $K_j(T')$ y el ínfimo futuro de $A_j-R_j$ recupera $K_j$ porque hay igualdad con su nivel actual antes del próximo aumento, o sirve el terminal. Los saltos del mínimo futuro truncado ocurren en los de $A_j$, y reconstruyen cuentas $A_{j-1}=R_j+K_j$ y $Y_j=A_j-K_j$ con los terminales previstos. Cuando se varía el perfil superior, el piso $L_{R_{2:j}}(0,\cdot)$ en el paso $j$ garantiza el de $A_{j-1}$ por concatenación con $R_j$ en toda opción de ínfimo. La opción terminal conserva esa desigualdad por la realización original. Así la segunda longitud es el único piso que se debe imponer arriba, con los terminales fijados.

La transformación conserva los tiempos y es biyectiva con esos datos discretos. La densidad de tiempos ordenados y etiquetas de cada cara es constante en las configuraciones admisibles. Marcar la caída de $C$ que da el último máximo interior distingue una única caída y se integra con $ds$, sin factor de longitud de meseta. La parte exterior de ser último máximo está decidida, y la interior equivale precisamente a los dos órdenes débiles, usando la unidad de caída. Una vez fijadas las puntas por los datos anteriores quedan dos pares independientes de puentes ordenados con sus pisos. Condicionar un puente de Poisson por su cuenta final elimina la tasa común. Se puede así tomar $\mu$ en los dos pares y trasladar la banda independiente alrededor de $s$ por invariancia temporal.

**Tests buenos.** La regularidad de las puntas a radio $V$ es exterior. La diferencia de derivas cuesta, en unidades $\sqrt V$,
$$
 \sqrt V\,|\theta^{-1/2}-\lambda^{-1/2}|
 \le C m^{1/3}r^{2/3}/M\le C.
$$
(MC3) da el resto. Para las cuerdas separadas del piso por $\Lambda^{C_2}\sqrt V$, el fallo de orden respecto del piso bajo los puentes con sólo los dos órdenes cuesta una potencia arbitraria. Basta concentración binomial en la malla y el inverso polinómico de la probabilidad de orden. La distancia en variación total al retirar los pisos se controla por ese fallo.

Sea $l=f-m$. Iterar la inversión a la izquierda da
$$
 A_l(z)=\min\{C_l(z),\inf_{u\ge z}[A(u)-L_{R_{l+1:f}}(z,u)]\},
 \qquad
 G_l(u)=A(u)-\sup_{z\le u}\{A_l(z)+L_{R_{l+1:f}}(z,u)\}.
$$
$C_l$ contiene las opciones terminales determinadas. Al interpolar $A$ por cuerdas, un error $B_V=K\sqrt V$ cambia $A_l$ en $\le B_V$ y $G_l$ en $\le2B_V$. Por tanto el test exterior (F) de [04] con umbral $4B_V$ permite, en la realización regular, suprimir toda la ventana del ínfimo. Se recuperan $A_l$ en todo el intervalo y los relojes anteriores por inversión. Si se quieren todos los relojes de esas filas, también se revelaron los que exceden $T'$.

La identidad de dos filas $L_{A_{j-1},Y_j}(z,x)=L_{R_j,A_j}(z,x)$ vale en cualquier subintervalo. Si aumenta $K_j$ los supremos de las diferencias son $K_j(x)$ y $-K_j(z)$, el segundo por el instante anterior al primer aumento. Si no aumenta se cancelan las constantes. Iterando, el óptimo al salir en $x$ con cruce de $l$ posterior o igual a $z$ vale
$$
 A(x)+\sup_{z\le u\le x}\{A_l(z)+L_{R_{l+1:f}}(z,u)-A(u)\}.
$$
Por (F) la igualdad con $A(x)$ sólo puede alcanzarse con $u$ anterior a la ventana para todo $x$ en ella. La prueba de existencia de un cruce $\ge z$ y por tanto el último cruce con su lado son idénticos para todas esas salidas y legibles en el exterior. La herencia determina el prefijo. De ahí el test $Y_V$ de módulo $\le1$ en $\mathcal D_V$. Se puede tomar su valor recuperado en $s-$ y cero en datos inválidos. Se usa la igualdad con $Y$ sólo en la realización original regular con $x$ en la ventana. La ley de puentes se calcula sin exigir esa regularidad.

**Fallo de un radio.** Si falla la separación de pisos, (MC3) implica una brecha $\le K\sqrt V$ en $s$ en una de las caras. Redondear $s$ en el corredor de longitud $K w_M$ a la malla de paso $V$, y aplicar [113, (2)] en la cara de altura comparable con $M$, cuesta
$$
 K(w_M/V)(\sqrt V/s_M)^3=K\sqrt V/s_M .
$$
Si falla (F) hay un punto $u$ en la ventana con $G_l(u)\le6B_V+1$. Al anteponer dos copias de $A_l$ a las filas finales de la cara, se ordenan los pares simultáneos en etiquetas decrecientes. Una cadena toma a lo sumo una. La primera longitud sigue siendo $A(u)$. Las expulsiones consisten en una copia y $R_{l+1:f}$, en el mismo orden decreciente cuando hay dos en un par. La segunda longitud es el supremo que se resta en $G_l$. Por Greene hay dos cadenas disjuntas que pierden en total $G_l(u)$ respecto de $2A(u)$. Se puede sustituir en cada cadena su parte de las copias por un prefijo real sin pérdida. Se conserva la disjunción en las últimas $m$ filas de la cara. Pegar el mismo sufijo desde $u$ cuesta por cadena $\le K\sqrt V$ por (MC3) y cancelación de derivas. Son testigos en la caja reducida con déficit $\le b_V=K\sqrt V$, sin usar $B$.

En el tercio medio de esas $m$ filas la duración permite aplicar separación y una de las dos cadenas se aparta de la canónica al menos en la mitad del umbral. Hay $K$ cortes deterministas posibles y $b_V/s_m\le K\ell^{-\rho/2}$. Se obtiene (14) por [08, (4)]. Se puede usar $m$ comparable con $M$, ya que $m\le f/2$ y el otro margen es $\ge c_0 M$.

**Fallo conjunto con retorno.** En el caso de brecha pequeña, en el propio corte $f$ se cobra su indicador, legible en una cara y el cruce $s$ conservado. Con $h\asymp(a/\ell)^{3/2}$ el precio es $K(s_r/\sqrt a)(\sqrt V/s_M)$. En el caso de disjunción se examina primero la rival de retorno. Si no hay ancla común dentro de $c m$ en algún lado de $f$, cabe una banda determinista allí sin marcas comunes, de altura proporcional a $m$. Con $c$ suficientemente pequeño según $c_0$ se paga $K s_r/s_m$ por separación a déficit $u=K s_r$, olvidando el fallo de (F). Si hay anclas cercanas en ambos lados se pide, entre cualesquiera dos en ese radio, la posibilidad de un injerto de pérdida $\le u$ que realice el retorno. Es necesario por sustitución y suficiente por prolongación canónica. El tiempo $s$ se ve por la primera marca recogida a la derecha de $f$, visible gracias al ancla derecha. Así el test se lee en la cara derecha de cada corte de la malla **del tercio medio anterior**. Su media es $\le K s_r/\sqrt a$ más el fallo arbitrario por (8). Cobrarlo a déficit $b_V$ da $K(\sqrt V/s_m)(s_r/\sqrt a)$. Estas son las dos contribuciones de (15). La probabilidad conjunta no se factorizó por independencia.

## 7. Selección, decorrelación y módulo en la pendiente

Para $m\ge r\ell^{\gamma'}$, $0<\rho<\gamma'/10$,
$$
 \frac{V_{\max}}{V_{\min}}=(m/r)^{2/3}\ell^{-4\rho}
      \ge\ell^{2\gamma'/3-4\rho}>1 .
$$
Basta una lista determinista de longitud acotada según el grado y $\rho$ con cocientes $\le\ell^\rho$, incluyendo los dos extremos. Elegir el mayor radio bueno da $I_V$ medible en $\mathcal D_V$ por anidamiento. Si no hay ninguno, se aplica (9) y (11) a la cota de (14) en $V_{\min}$, pagando $C\ell^{\epsilon'+3\rho/2}g\,s_r/s_m$ más el fallo arbitrario. La primera de (11) y (9) con evento seguro ya dan [12, (1)], sin necesitar $m$.

En un radio elegido ponemos $U_*=V\ell^{-\rho}$. Como $U_*/2\ge w_r\ell^{2\rho}/2\gg R$, si el cruce verdadero queda a distancia $<U_*/2$ de $s$ las dos coordenadas están en el interior y $Y=Y_V$ en regularidad. Para pagar la sustitución se usa $\mathcal R(U_*/2)$ en (9), junto con (11) para el centro. El radio máximo da $s_r/\sqrt{U_*}=\ell^\rho s_r/s_m$. En cualquier otro hay además fallo en el radio siguiente $W\le V\ell^\rho$. (15) da el precio relativo $K(s_r/s_m)(1+\sqrt{W/U_*})\le C K\ell^\rho s_r/s_m$. El argumento usa (8), (15) con $\delta=\rho$, en su intervalo de validez.

En el producto restante se fijan $I_VY_V$ al condicionar en $\mathcal D_V$. Quitar pisos y aplicar (13) cuesta $C\ell^{\epsilon'+\rho/2}g(s_r/\sqrt V)\mathbb E I_V$ más el fallo arbitrario. En el mayor radio se usa uno y en los demás $\mathbb E I_V\le K\sqrt W/s_m+O_A(\ell^{-A})$. El precio en ambos es $\le C K\ell^{\epsilon'+\rho}g s_r/s_m$. Primero se eligen $\rho,\epsilon'$ suficientemente pequeños frente a la pérdida y luego las potencias de excepción frente a los topes. Queda (2) con el mismo centro $z_{r,\lambda_0}(\lambda)$ para todas las raíces del dominio fijado y todos los tests de prefijo permitidos.

Para (3) sea $A_0$ la precisión determinista pedida. Si $r\le\ell^P$, $g\le\ell^G$ con $G\ge0$, en la comparación de traslados se puede tomar una raíz de altura $\lceil\ell^B\rceil$, $B>P+3(A_0+G+3)$, y $N$ suficientemente grande, en particular $N>1+2B/3$. Se fija el mismo $R=\Lambda^2 w_r$ en ambas comparaciones, pues la constante de (5) dependiente del grado multiplica sólo $\sqrt\Lambda$. El test uno con $m$ una fracción pequeña de esa altura compara ambos centros con la esperanza del mismo puntaje verdadero, a error $O(\ell^{-A_0-1})$. Las hipótesis (G) y de lectura de la regla son las mismas en la raíz ampliada.

Si $\Delta=|\lambda'-\lambda|/\ell\ge r^{-1/3}$ basta (1). En otro caso se usa un único $\lambda_0$ para ambas leyes. La tasa de la banda sigue siendo uno. Los factores armónicos de los cuatro relojes se cancelan en la densidad y queda
$$
 e^{-4(\mu'-\mu)U}(\mu'/\mu)^{N_U}.
$$
Como $|\mu'-\mu|\le C\Delta/\sqrt\ell$, sobre los datos típicos el logaritmo es $O_{\log}(\sqrt{U/\ell}\Delta+(U/\ell)\Delta^2)$. Si $\sqrt{U/\ell}\Delta\le\ell^{-\delta}$, la desviación de la densidad respecto de uno es $\le K\sqrt{U/\ell}\Delta$. En el otro caso se usa suma de módulos en ambas leyes, perdiendo el factor $\ell^\delta\sqrt{U/\ell}\Delta\ge1$. Telescopando desde $w_r$ hasta $U_\infty$ se paga con (11) la primera media inicial y las diferencias de radios consecutivos en el mismo ambiente. Cada término cuesta $C\ell^{\epsilon'+\delta}g (s_r/\sqrt\ell)\Delta$ más un error que se puede hacer $O(\ell^{-A_0-1})$. El número es logarítmico y $s_r/\sqrt\ell=r^{1/3}$. Esto prueba (3) al volver a los traslados originales. La regla de $F$ en (16) da $\ell|\mu_r|/r\le C_\epsilon\ell^{-5/6+\epsilon}$ y $r^{1/3}\ell^{-5/6}=O(\ell^{-1/3})$ a $r\asymp\ell^{3/2}$. El retardo $\lceil\ell^2\rceil$ da el factor $\ell^{-1/6}$ en las cajas que admiten ese retardo.

## 8. Sumas de [13]

Se fija una misma regla trasladada para toda la tira. Se puede tomar un evento común para una familia polinómica con constantes uniformes, sin alternar arbitrariamente las reglas dentro de la suma. Sea
$$
 \mathcal B(n)=n^\tau L+\sqrt{ngL}+n^{2/3}g,\qquad 0<\tau<1/10.
$$
Supongo el control simultáneo $C\ell^\eta\mathcal B(n)$ hasta $n_0$ con cualquier potencia de excepción. En una tira determinista interior de $\ell^d\le n\le n_0$ cada banda de $9r$ tiene márgenes de proporción fija por $M\ge nr$. Las convenciones de duración nula sólo pueden discrepar en la excepción de [08, (2)]. Para $X_i=Z_i-z_r$, $|X_i|\le2L$, $\mathbb E|X_i|\le C_\alpha\ell^\alpha g$ y $\mathbb E X_i^2\le 2C_\alpha\ell^\alpha Lg$ por [12, (1)].

Con $a=\ell^{2\eta/3}\mathcal B(n)$ la segunda derivada de $\sqrt{a^2+x^2}$ está entre cero y $1/a$. Si $P_i$ es la suma hasta $i$ y vale cero para $i\le0$, las diferencias $\Phi'(P_{i-k})-\Phi'(P_{i-2k})$ sobre los retardos diádicos $k<n$ telescopan a $\Phi'(P_{i-1})$. Se recortan a módulo $D_k=\min(2,C\ell^\eta\mathcal B(k)/a)$ porque $P_{i-k}-P_{i-2k}$ es una tira de a lo sumo $k$ bloques. La suma del error en esperanza se acota por $C n(1+\log n)L$ por la probabilidad de fallo de la hipótesis anterior. El test es la diferencia recortada dividida por $D_k$, sin multiplicar por el indicador de éxito.

Si la tira comienza después de $f_0$ filas y se numera desde uno, la banda nueva empieza tras $f=f_0+(i-5)r$ filas. Para un término no nulo el test llega a lo sumo a $f_0+(i-k+1)r$, dejando $(k-6)r$ filas. Para $k\ge\ell^\delta$, $m=\lfloor c_1 k r\rfloor$ sirve con $c_1$ pequeño según el margen, pues $kr\le M$, $m\le f/2$ y $m\ge r\ell^{\delta/2}$. [12, (2)] da costo $C_\alpha\ell^\alpha g k^{-1/3}D_k$. En retardos menores se usa $\mathbb E|X_i|$ con factor adicional $\ell^{\delta/3}$ en esa cota. Se verifica
$$
 ng\sum_{k\text{ diádico}<n} k^{-1/3}\mathcal B(k)
 \le C_\tau ng(L+n^{1/6}\sqrt{gL}+n^{1/3}g)
 \le C_\tau'\mathcal B(n)^2 ,
$$
con término intermedio $n^{2/3}g\sqrt{ngL}$. Los tres precios de Taylor en unidades de $\mathcal B(n)$ son $O(\ell^{2\eta/3})$, $O(\ell^{\alpha-2\eta/3})$ y $O(\ell^{\eta/3+\alpha+\delta/3})$. Tomar $\delta,\alpha<\eta/20$ da [13, (2)].

Para (3) se conserva el centro $z_r(\lambda_0)$ en la transferencia de §1. El módulo de la suma tiene tope $2nL$ y lectura interior aun tras recortar $c_0M/4$ en cada borde. Los vértices deterministas pagan [13, (2)] y por [12, (3)] el cambio de centro
$$
 C_\alpha K\ell^\alpha n g(r/M)^{1/3}+C n\ell^{-A_0}
 \le C_\alpha'K\ell^\alpha\mathcal B(n)+C n\ell^{-A_0}.
$$
Si $n\le\ell^P$, $g\ge\ell^{-Q}$, la razón del residuo a $\mathcal B(n)$ es $\le C\ell^{P+Q-A_0}$, cubierta por [13, §1]. Los logaritmos caben entre $3\eta/4$ y $4\eta/5$.

**Inducción.** Con $0<d<\eta/100$, el tope $2nL$ basta hasta $n\le\ell^{3d}$. Al pasar a $n_0<n\le\ell^d n_0$, los $b=\lceil2\ell^d\rceil$ grupos equilibrados cumplen $\ell^d\le n_j\le n_0$. Primero y último se pagan en la madre a costo $O(\ell^\eta b^{-\tau}\mathcal B(n))$. En cada interior se usan los tres grupos consecutivos centrados en él, de altura $M_j\asymp n_jr$ y márgenes proporcionales. Los extremos se toman en la canónica madre, preservando la lectura.

Se fijan el entero de entrada a la tira y la pendiente redondeada a paso $\ell^{-P-3}$. La distancia en filas de la entrada de la tira al inicio de cada caja de tres grupos es cero o crece como potencia. Por [08, (2)] se predice la entrada en radio $K w_{nr}$ y dada esa celda la salida en radio $K w_{M_j}$. Hay $K b^{2/3}$ pares de celdas de ancho $w_{M_j}$ usando la altura real de cada grupo. El cambio de pendiente en toda la tira cuesta, en unidades de $\mathcal B(n)$, a lo sumo $C_\alpha\ell^\alpha(nr)^{1/3}\ell^{-P-4}+C\ell^{P+Q-A_0}$ por [12, (3)].

Con esos datos redondeados **fijos** el máximo sobre pares de los supremos de (3), truncado en $C_2\ell^\eta\mathcal B(n_j)$, es una variable $W_j$ de las filas de los tres grupos. Antes de truncar domina el módulo de la suma real con centro redondeado por cobertura. El tope también lo domina por la hipótesis anterior en la madre y el pequeño cambio de centro. En cada clase módulo tres las filas son disjuntas. Sin imponer los eventos de selección o regularidad se tiene
$$
 \sum_j\mathbb E W_j\le K\ell^{4\eta/5}b^{5/3}\mathcal B(n)
                 =o(\ell^\eta\mathcal B(n)),\qquad
 0\le W_j\le R_0=C_3\ell^\eta b^{-\tau}\mathcal B(n).
$$
Se usó $5d/3<\eta/5$. El producto de las cotas $1+(e-1)\mathbb E W_j/R_0$ para las exponenciales da fallo $\le\exp(-c b^\tau)$ por clase al umbral $\ell^\eta\mathcal B(n)/6$. Se une sobre todos los datos redondeados, tiras, reglas y alturas, un número polinómico. Se añaden los fallos simultáneos previos. El margen de un medio deja lugar a los bordes y el redondeo. Hay un número acotado de etapas con compactos ampliados y se puede elegir $\eta+P\tau<\epsilon$. Esto prueba [13, (1)], incluso para tiras sin margen adicional al de lectura en la madre.

## 9. Aplicaciones efectivas a [20]–[23] y [115, §2]

**Cambios de radio y omisión.** En [20, §3] se resta la misma regla individual en radios $h$ y $h/2$, con $h=2r,4r,\ldots$ hasta $\ell^{150}$ y $r\ge\ell$. La lectura de ambos cabe en las $3h$ filas centrales. La diferencia es no positiva por inclusión de candidatos. En los recortes de $9h$ filas, con margen $>2h$ desde la fila, la cuenta de §3 por fila y §1 para la omisión dan $K/(\ell s_h)$ para el módulo de la diferencia. El precio de (G) se sigue por transferencia. Para los tamaños $h\le m\ell^{-\gamma'}$ el margen desde el inicio de la banda hasta la última fila del test es al menos $m-5h-O(1)\ge\lfloor m/2\rfloor$, y este retardo es $\ge h\ell^{\gamma'/2}$ y menor que la mitad del prefijo por $m\le c_0 M/10$. Por [12, (2)] cuesta $C_\alpha\ell^\alpha/(\ell s_m)$ por fila. Para los mayores de la suma física hasta $m/100$ basta (6) de [20] y [12, (1)] perdiendo $\ell^{\gamma'/3}$. La cola puramente determinista del centro se suma por $1/s_h$. En la variación de [20, (7)] se usa $h^{1/3}/s_h=\ell^{-1/2}$ y se fija el horizonte para el grado que cubre $\ell^{150}$ y el residuo pedido.

En [21, §5], el indicador de la omisión en fila central de $9\lceil\ell\rceil$ satisface (G) con $g=1/\ell$ por §1. [12, (2)] con test uno en $M_0=\lceil\ell^{120}\rceil$ a retardo proporcional suficientemente pequeño cuesta $C_\alpha\ell^\alpha\ell^{-1}(\lceil\ell\rceil/M_0)^{1/3}\ll\ell^{-33}$. Se puede trasladar así la media de la mitad central hasta las filas declaradas, siempre a margen proporcional. Esa cuenta usa la estimación previa del promedio de [21]. Para [21, §3] la descomposición de retardos de [13] usa tests recortados con lectura hasta $i-k+r$. Para $k\ge\ell^{1+2\delta}$ y $r\asymp\ell^{1+\delta}$ cabe un retardo $c_1 k$ con margen de potencia respecto de $r$ en [20, (8)]. La transferencia de [21, §4] puede leer ambos cortes auténticos por las marcas de la ampliación y conserva la misma duración al coincidir en ese tramo.

**Arranque de [23].** Escribo aquí $B_h=1+\sqrt{q_h}$. En $R=2^{\lfloor P\log_2\ell\rfloor}$, $P=8/3$, se tiene $h\ell^{-11/6}/\sqrt{q_h}=\sqrt h\,\ell^{-4/3}\le1$ hasta $R$. [06, (3)] da la entrada de visitas completas con centro $v_2$. Por derivación de sus dos términos, $v_2'-\kappa p'=O(\ell^{-5/2})$, $v_2''=O(\ell^{-3})$, suficientes para [22, (A)]. Los argumentos siguientes usan los enunciados de [21, (2), (3), (8)] y [22, (6), (8)] como entradas separadas. Verifiqué el alcance de sus aplicaciones. Esta auditoría no reemplaza las demostraciones internas de los tubos, los conteos y la separación afín.

Para $r=2^{\lceil(1+\delta)\log_2\ell\rceil}$ y $\delta>0$ pequeño, $r$ divide $R$ y la regla $F$ de §3 tiene tope $L_r=\ell^\delta q_r$. Para $2r\le h\le R$ diádico se usa el incremento ordinario de [15, §2] de tope $\ell^\delta B_h$. En [22, §4] la altura que se limita a $H_*=R$ es la del padre. Una raíz determinista de $9h$ filas o uno de sus recortes puede exceder $R$. Se toma la pendiente de esa raíz como referencia, hijos de mitad del padre y visitas de todas sus filas. La sustracción afín del tramo completo se cancela y se dispone de (8) de [22] sin constante aditiva. El mínimo $\ell^{1+c_1}$ se cumple con $c_1<\delta$. Para $P=8/3$ se puede usar $Y=3$ en [22]. En etapas posteriores se toma $P<6$ y $Y\ge P$, $Y<6$. Las pérdidas de [22] se toman pequeñas frente a la del tope y a la pedida en (G). Así el tope no actúa en la madre verdadera por (6), y (8) en los vértices y la transferencia de §1 dan (G) con $g_h=q_h/s_h$ para $h>r$.

Se cumple $g_h L_h\le C\ell^{2\delta}q_h$ por $B_h/s_h\le C$ hasta $\ell^6$ y $q_r\asymp\ell^\delta$. Además $g_h h^{1/3}/q_h=\ell^{-1/2}$ para $h>r$ y en $r$ es $\asymp\ell^{-1/2+\delta/3}$. En la definición de $v_R$ se conserva la esperanza de [15, (1)] con el tope $\ell^{10}$. Como regla local puede usarse el déficit entre los cruces de $R$ filas, con el mismo tope y las convenciones de §3. La falta de una marca para leerlos es excepcional aun en $M_0$. Con $g=\ell^{10}$ trivial y retardo $\lfloor M_0/20\rfloor$, los bloques de margen $M_0/5$ tienen medias dentro de $C\ell^{11}(R/M_0)^{1/3}\le C\ell^{-27}$ de un mismo centro por [12, (2)]. En la comparación con $v_0$ basta (D) en cada bloque. En el promedio de una tira macroscópica la parte lineal es $\le K q_R M_0^{-1/3}$ por duración en la tira completa. No se aplicó (D) en $M_0$.

En el telescopado entre cruces de la misma canónica el signo es
$$
 D^\pi(R)=\sum_{j\in R}\widehat c_j^{\,r}
           +\sum_{\text{hojas}} F-\sum_{\text{internos}}X_h
$$
en regularidad. En las unidades de [23, (7)] el error de [21, (3)] cuesta $\ell^{-29}$ y el de [12, (2)] en los puntajes cuesta
$$
 C_\alpha\ell^\alpha\sum_h(g_h/q_h)(h/M_0)^{1/3}
 \le C_\alpha K\ell^{\alpha-40-1/2+\delta/3}.
$$
Las truncaciones hacen integrables las excepciones. [12, (3)] controla la variación de las medias a costo $C_\alpha K\ell^{\alpha-1/2+\delta/3}\Delta$ más el residuo, fijando la precisión suficiente para [13] y [23] de antemano. Se puede variar $\delta$ para estudiar el mismo $v_R$. En una tira de $u\le\ell^6$ filas con margen $R$, [13, (1)] se usa sobre $u/h$ puntajes de una misma regla en cada altura. El término mayor que requiere verificar es
$$
 (u/h)^{2/3}g_h\le C\ell^{\delta/3}q_u/s_u
                       \le C\ell^{\delta/3}\sqrt{q_u}.
$$
Los otros cuestan $\le C\ell^{2\delta}B_u$ antes de la pérdida de [13]. El residuo de (7) multiplicado por $q_u$ es $\le\ell^{-17}$. Con [21, (2)] se conserva la duración auténtica en el término lineal. La partición final de [15, §4] reúne el resto no vacío con el bloque anterior y corta ese trozo en dos tamaños entre $R/3$ y $R$ por redondeo. Quedan sólo un número acotado de piezas de borde, cubiertas por la estimación a altura $\le R$. La suma de las partes lineales en la caja completa es cero.

**Alcance.** No se necesita ninguna conclusión inductiva de [15]–[17] para estas aplicaciones de la reinserción. El arranque ordinario a $8/3$ conserva los radios, márgenes y grados auxiliares. La iteración de [24] y el paso de la función auxiliar a los apoyos físicos en [115, §§3–4] son etapas posteriores, fuera de este dictamen.
