# Revisión adversarial de los cortes canónicos y el puntaje de bloque

**13 de diciembre de 2026.** Versión examinada de [10](10_cortes_canonicos.md) con SHA256 `01bd2f9fcbc64b071383121a21fb57b000c55c8ac95badce8315d451b6d490e0`. Numeración de fórmulas sin prefijo según esa versión.

**Dictamen.** Acepto (1)–(11) con el árbol de filas determinista de §2 y el convenio de lectura de §3 precisado abajo. No encontré un error de potencia ni una selección ilegítima de la ley. El resultado de (4) admite incluso la suma de los supremos en $J$ de los incrementos individuales. La caja raíz y los cortes **en filas** del árbol se fijan antes de mirar los relojes. Los tiempos de los cortes provienen de la canónica raíz. Un árbol elegido según los relojes requeriría otra prueba.

**Alcance.** (1) y (4) son implicaciones de (V), (D) y las entradas geométricas y de omisión indicadas abajo. [06, (3)] da el punto de partida $\xi=5/6$, $v_*=v$ de [02, §1]. (7)–(11) usan los resultados ya obtenidos a esa potencia. Esta revisión no presupone (D) para $\xi>5/6$. Tampoco establece un promedio con signo de bloques sucesivos, una ley de reinserción ni una extensión de la ley puntual o del campo más allá de $0<a<7/9$.

## 1. Duración y centro en (1), (2) y §2.2

Se trabaja con el mismo $\ell$ y escalas de [08, §§1–2] en toda la ventana, de tamaño polinómico suficiente para las cajas usadas. Los relojes son Poisson independientes de tasa uno. Las pendientes temporales divididas por $\ell$ se mantienen en compactos de $(0,\infty)$ que se amplían por constantes fijas. Las afirmaciones simultáneas se intersectan **antes** de seleccionar marcas o tiempos. Para el centro basta formular (D) sobre tal evento común. Si se quiere evaluar un centro aleatorio por composición, conviene exigir que $v_*$ sea boreliano. También se puede redondear su argumento a una malla determinista de paso $\ell^{1-\xi}$, pues el cambio por (V) en una altura $h$ se absorbe en $C_\eta\ell^\eta q_h\ell^{-\xi}$.

Para $0<l\le \ell$ hay una franja contigua que encierra $I$ de la altura propuesta en §1. Cuando tiene la altura de la caja se conoce su pendiente. En otro caso se usa [08, (2)] con déficit cero. La canónica allí es libre entre sus cortes. Reemplazarla por un óptimo de visitas completas cuesta $O_\eta(\ell^\eta)$, y $0\le l v_*(\lambda)\le C$. El vacío es inmediato. Para $l\ge\ell$ el mismo reemplazo en las $l$ filas prueba el lado alto, pues
$$
 \frac{q_l l^{-1/3}}{\sqrt{q_l}}=\frac{l^{1/6}}{\sqrt\ell}\le1
 \quad(l\le\ell^3),\qquad
 l^{-1/3}\le\ell^{-1}\le\ell^{-\xi}\quad(l\ge\ell^3).
$$
Esto comprueba (2).

Para comprobar el lado bajo y el paso con dos piezas de §2.2 usé la siguiente absorción. Denoto por $h$ la escala, por $\mu$ la pendiente de la caja de referencia, y por $\Delta$ el máximo de $|\lambda_i-\mu|/\ell$ para las piezas de altura comparable con $h$. En §1 hay una sola pieza, $h=l$, $\mu=\lambda$ y basta tratar $b<l v_*(\lambda)$. En §2.2 las dos piezas están en la caja central y $b=D_I$ allí. En ambos casos con $h\ge\ell$ se tiene $b\le C_\eta\ell^\eta q_h$. De [08, (2)] resulta
$$
 \Delta\le K h^{-1/3}+C\sqrt{b/(Dh)}
          \le K h^{-1/3}+C_\eta\ell^{-3/4+\eta/2}.
$$
Su condición de pequeñez está verificada. Las restricciones de la rival pagan al menos los respectivos déficits de visitas entre **sus propios** cortes. Al liberarlas se gana al menos esa suma, conservando los cortes. La cadena obtenida tiene déficit $0\le b'\le b$. En §1 se usa (D) para la visita completa. En §2.2 se usa (1), ya probado, tanto arriba para $b$ como abajo para las visitas en las piezas. En los dos casos (V) y la aditividad de las cantidades de filas exigidas dan
$$
 b'\le C_\eta\ell^{2\eta}(B_h+q_h\Delta).
$$
Por conservar los cortes, la misma $\Delta$ satisface de nuevo la desigualdad de duración con $b'$. Es lícito aplicarla porque $b'\le b$. Con $x=B_h/q_h$ se obtiene
$$
 \Delta\le K h^{-1/3}+C_\eta\ell^{-3/4+\eta}\sqrt{x+\Delta}
 \le Kx+C_\eta\ell^{-3/4+\eta}\sqrt x+\tfrac12\Delta+
                 C'_\eta\ell^{-3/2+2\eta}.
$$
Se usó (2). Como $x\ge\ell^{-1}$, para $\eta<1/4$ resulta $\Delta\le K' x$. De aquí $q_h\Delta\le K' B_h$ y $b'\le C_\eta\ell^{5\eta}B_h$ con margen para logaritmos. En §1 el déficit original es al menos el costo completo de la pieza, de donde se deduce el lado bajo de (1) por (D) y (V). Las pérdidas auxiliares se eligen menores que la pérdida final. Este cálculo evita cualquier hipótesis de convexidad.

## 2. Qué se puede sustituir entre anclas

Para el padre y sus hijos el libre es aditivo en los tiempos impuestos por $\pi$. Si $W$ es el óptimo de visitas del padre y $W_f$ el mismo óptimo forzando el cruce de $\pi$ en $f$, entonces $X=W-W_f\ge0$ cuando son viables. En el evento simultáneo las tres cajas tienen pendiente comparable y admiten visitas completas. Fuera de él se usa (3) con su convenio de inviabilidad. Siempre $0\le X\le N$, el número total de marcas de la ventana. El telescopado para un mismo $J$ vale en el evento simultáneo. No hace falta restar costos infinitos en media.

Sean las dos anclas comunes de filas $i,j$ a ambos lados de $f$. Si son reales, mantenerlas y trabajar en las filas **incluidas** $i,\ldots,j$ en el intervalo abierto entre sus tiempos permite usar otras marcas de la fila $i$ después de la primera ancla y de la fila $j$ antes de la segunda. Las filas $i,j$ ya están pagadas como visitas y se retiran de la exigencia. Si un extremo es ficticio, se usa la primera o última fila efectiva del padre y su corte temporal lateral original. Allí no se retira esa fila de la exigencia. En efecto, la parte exterior conservada sólo puede visitar filas a lo sumo $i$ o a lo menos $j$ cuando hay una marca congelada de ese lado, y del lado ficticio no queda parte exterior del padre.

Así, las visitas pendientes forman exactamente el intervalo $I$ de §2.1. Cada reemplazo central que las satisfaga se concatena con la rival exterior. Cada reemplazo libre se concatena con la canónica exterior. Por sustitución, el libre central es el peso de $\pi$ entre las anclas y el óptimo central obligado es el peso de la rival entre ellas. En particular $b=D_I$ **exactamente**. Si $D_-,D_+$ son los costos de las visitas correspondientes en los dos lados del cruce canónico, queda
$$
 0\le X\le D_-+D_+-b .
$$
La desigualdad superior permite que un óptimo forzado en el padre entero mejore el empalme construido. Si $\pi$ visita todas las filas de $I$ en la raíz, las visita entre anclas por la observación sobre los exteriores. El miembro derecho vale entonces cero. Esto demuestra la omisión necesaria incluso con un borde ficticio y cuando $I$ es vacío.

Por el tercio medio y la distancia mínima $h/8$, la altura central y ambas alturas en $f$ son comparables con $h$. La posición temporal de cada ancla real se encuentra entre los cortes canónicos que rodean su fila. Encajonar la duración entre franjas de la raíz que difieren en hasta dos filas añade $O(\ell)$ al error $K w_h$ de [08, (2)]. Todos los largos son de potencia positiva. Por tanto las pendientes temporales relativas cambian en $O_{\log}(h^{-1/3})$, también al mezclar una marca y un extremo del padre. De (1), (2), (V) y $|I_-|+|I_+|=|I|$ resulta (5), usando $B_{Ch}\le C' B_h$. Para $h<\ell$ ya basta la cota $O_\eta(\ell^\eta)$ de los costos. En el mínimo de la lista, una omisión necesaria está entre las anclas, a distancia a lo sumo $3\ell^\delta$ de $f$.

**Prueba finita de los convenios.** Enumeré las 5461 palabras de longitud $0$ a $6$ en cuatro filas. Elegí la asignación no decreciente de menor orden lexicográfico entre las de peso máximo en la rejilla de [34, §3], enumeré todas las subcadenas no decrecientes, todos los intervalos de visitas, los tres cortes interiores y todos los óptimos de visitas. En los 77474 casos de palabra, intervalo y corte viables también con el cruce impuesto, 928 dieron $X>0$. En 603636 elecciones de óptimo y pareja de anclas, incluidas las ficticias, se verificaron los dos óptimos centrales, la desigualdad de $X$ y la condición de omisión cuando $X>0$. La comprobación permite costo central forzado infinito fuera de regularidad.

La palabra $443433$ muestra el riesgo de quitar una fila en el extremo ficticio. Para $J=\{4\}$, $f=2$, la canónica recoge $333$ y cruza justo antes de la tercera letra. La rival $444$ visita la fila 4 con el mismo peso. Forzando ese cruce sólo se obtienen dos letras con la visita, de modo que $X=1$. No hay marca común en la pareja escogida. Al retirar la última fila efectiva se concluiría erróneamente que $I$ está vacío. [10] conserva esa fila. Este ensayo sólo controla las identidades finitas.

## 3. Déficit, multiplicidad y suma en (4)–(6)

Fuera de la escala mínima, el fracaso de $h/2$ en un lado excluye marcas comunes a distancias entre $h/16$ y $h/2$ de ese lado. La banda $[7h/100,h/10]$ está ahí y sus cortes quedan estrictamente entre anclas con distancia $\gtrsim h$ a ambas. Aun si $h=H$, las ficticias están a distancia $\ge H/3$ de $f$. En cada corte candidato $f'$ se conserva el tiempo de la rival. Se puede completar una vez su lista de cortes antes de ensayar las bandas. Después se optimizan libremente las dos partes centrales entre sus respectivos tiempos, con la canónica fuera de las anclas, manteniendo las marcas congeladas. El déficit en la raíz es el $b'$ central de §1 de este dictamen por aditividad del peso de $\pi$ entre sus marcas. Para $h<\ell$ basta $b'\le b$. El testigo libre puede cambiar con $f'$ y ya no necesita visitar $J$. La separación se obtiene sobre la rival **antes** de liberar y sobrevive en el cruce que se conservó.

Fijar $m=\lfloor\min(h/1000,\ell^{9/4-\zeta})\rfloor$. Para $\ell$ grande, $m\ge\ell^{\delta/2}$ y hay $\gtrsim h/m$ bloques enteros de la malla en la banda. Reoptimizar a la vez sus restricciones, con los cortes originales, muestra que la suma de déficits locales de la rival es a lo sumo $b$. Para $h\ge\ell$ la fracción que excede $s_m/(2\Lambda)$ es
$$
 \le K (m/h)b/s_m\le K\ell^\eta m^{2/3}\ell^{-3/2}
 \le K\ell^{\eta-2\zeta/3}.
$$
Para $h<\ell$ ya $b\ll s_m/\Lambda$. En los demás bloques se cumple [08, §3] para la rival y $\pi$, con duración comparable de $\pi$ y disjunción en marcas. Un corte de malla interna pertenece a lo sumo a dos bloques. Hay al menos $c h/m$ testigos distintos entre $K h/m$ candidatos deterministas al reunir los dos lados de $f$. Estos candidatos tienen márgenes $\gtrsim h$ en la raíz.

Sea $T_{f'}$ el evento de una rival de la canónica raíz separada por $w_m/\Lambda^3$ y de déficit a lo sumo $C_\eta\ell^{5\eta}B_h$ en ese corte. Para $m\asymp h$ se tiene
$$
 B_h/s_m\lesssim\ell^{-1/2}+h^{1/6}/\ell+
                                h^{2/3}\ell^{-3/2-\xi}.
$$
Aquí $h\lesssim\ell^{9/4-\zeta}$. Desde el tope, $s_m\asymp\ell^{5/4-\zeta/3}$ y $B_h\lesssim\ell^{7/6}$ por $h\le M\le\ell^3$ y $\xi\ge5/6$. Basta elegir $\eta<\zeta/4$, $5\eta+\zeta/3<1/12$ y luego disminuir $\eta$ según la pérdida requerida. El cociente con el presupuesto más uno satisface la hipótesis de [08, (4)] con margen de potencia fijo.

Para evitar una unión en $J$ se puede escoger el primer intervalo que maximice $X$, desempatar los óptimos y seleccionar así $h$. Todas las elecciones son finitas en la palabra. En regularidad y fuera del mínimo se tiene punto a punto
$$
 X\,{\bf1}_{\{\text{escala }h\}}\le
 C_\eta\ell^{2\eta}B_h\frac{m}{h}
 \sum_{f'\ {\rm candidato}} {\bf1}_{T_{f'}}
 \begin{cases}
 1 & h\ge\ell,\\
 W^-_{f'}+W^+_{f'} & h<\ell .
 \end{cases}
$$
Los $W^\pm_{f'}$ cuentan las omisiones de $\pi$ a distancia $\le2h+2$ de $f$ en cada cara de $f'$ por separado. Su suma es al menos uno en el segundo caso cuando $X>0$. Se aplica [08, (4)] una vez por cara con la canónica de la **raíz determinista**. Son costos acotados por números de filas. Para $h<\ell$ cada fila cobrada dista $\gg\ell$ de los bordes de la raíz por $H\gtrsim r$. Se usa la cota de una fila de [01, §5], válida con margen $\ge\ell$ aun si $H/M$ es pequeño. La versión de margen proporcional de [08, §5] sola no bastaría. De ahí $\mathbb E W^\pm_{f'}\le Kq_h$. Es importante quitar las condiciones de selección, escala y regularidad antes de usar la ley de [08, (4)].

La media resultante es (6) para $h\ge\ell$ y $K\ell^{7\eta}q_h/s_h$ para $h<\ell$, salvo el error de potencia arbitraria. En el mínimo la unión sobre las filas posibles da $K\ell^{2\eta+\delta-1}$, con $\delta<1/16$. Los errores se pagan con los momentos del total de marcas y el número polinómico de candidatos y padres.

Hasta el tope, $q_h\ell^{-2\xi}\lesssim1$ y $B_h^2\lesssim q_h$ para $h\ge\ell$. La suma de $q_h/s_h$ crece geométricamente como $h^{2/3}$. Para cada padre llega a lo sumo a $C q_H/s_H\lesssim q_H/s_r$. El precio de las escalas pequeñas $\ell^{-5/6}$, sin pérdidas, cabe en $C q_H/s_r$ porque $H\gtrsim r\ge\ell$. Desde el tope se suma $q_h$ y se mayoriza el factor restante por $C(1+q_M\ell^{-2\xi})\ell^{-5/4+\zeta/3}$. En cada nivel los padres son disjuntos en filas, luego $\sum_P q_H\le C q_M\log M$. Escoger primero $\zeta$, después $\eta$ y las pérdidas en (1) y (D) da (4). El telescopado exige un $J$ común aunque la cota de media admita un supremo distinto por padre.

## 4. Soporte y ley de (7), (8)

Sea $P_i=[a,b]$ de largo $r$. Para cada $f\in\{a-1,b\}$ se busca la primera marca recogida de las filas $f+1,\ldots,f+r$. Por monotonía de filas, si existe es la primera de todas las recogidas por encima de $f$. El último cruce canónico es su límite izquierdo. Un cruce más temprano se podría posponer hasta allí sin perder una sola marca, lo que contradice el desempate inferior de [34, §3]. Al entrar al bloque la marca siguiente queda disponible. Al salir queda del lado exterior. El salto sobre varias filas omitidas usa el mismo límite para todos los cruces intermedios. Si falta alguna de esas dos marcas se asigna $F_i=0$ por regla local. En una caja comparable esto está fuera de regularidad, pues $r$ filas consecutivas sin marcas recogidas admiten una completación con duración cero, excluida por [08, (2)].

El costo individual local de una omitida $j$ se entiende como el mínimo de la pérdida al imponer la visita de $j$ entre dos marcas conservadas, una de fila estrictamente menor y otra de fila estrictamente mayor, ambas a distancia en filas $\le r$. Se toma $K_*$ si el conjunto de injertos viables es vacío y se trunca el mínimo en ese tope. Las visitadas cuestan cero. Este mínimo sólo exige la visita individual. La condición de todas las intermedias de [06, §1] se verifica para los injertos **aislados** de (10). Los dos convenios por falta de candidato son distintos, uno para los cruces de $F_i$ y otro para cada sumando de $S_i^{[r]}$.

Con estas reglas, los relojes consultados están en $[a-r,b+r]$, entre las marcas que fijan cada tramo. Los tiempos de frontera se leen en las marcas de esa misma ampliación. Si se conservan allí las marcas de la canónica y los relojes entre ellas, se conserva el puntaje, aun cuando una de las búsquedas falle. Los parámetros $r,\ell,\eta,K_*,L$ permanecen fijos al recortar. La lectura es invariante por traslación de los tiempos. Para los supremos de celdas basta separar las posiciones de los extremos respecto de las finitas marcas de la ventana, con ambos límites laterales. La regla toma un número finito de valores medibles. El soporte local de este funcional de la **canónica y los relojes** no implica independencia de la canónica elegida en la raíz respecto del exterior.

En regularidad, [06, (3)] en el bloque de pendiente comparable y [08, (5)] para la canónica raíz dan $D_i^\pi+S_i^{[r]}\le C_\tau K_*\ell^\tau q_r$, tomando $K_*\ge1$ y $0<\tau<\eta$. Aquí $q_r\ge1$. Para $\ell$ grande no actúa el recorte. El tope polilogarítmico común se elige mayor que la cota de inserción corta de [01, §5] para la excepción deseada.

Para (8), escoger un óptimo que visita $j$ con costo individual $c_j$. El arco entre marcas comunes consecutivas que encierra a $j$, admitiendo extremos ficticios, cuesta exactamente $c_j$ al injertarlo solo. Las demás pérdidas son no negativas y el propio injerto visita $j$. Si las anclas son reales y distan a lo sumo $r$ de $j$, este candidato logra la igualdad local, pues todo candidato local se prolonga a la raíz. Si hay discrepancia en regularidad, de un lado el arco se prolonga más de $r$ filas, incluso con el margen reducido $c'r$, $c'>1$. A distancias entre $r/3$ y $2r/3$ de ese lado cabe una franja determinista de altura proporcional a $r$, sin marca común. [08, §3] y (4) allí y en la raíz, respectivamente, con déficit polilogarítmico y peso $\mathbf{1}_{O_j}$ en la cara correspondiente, dan costo $\le K\Pr(O_j)/s_r+O_A(\ell^{-A})$. Usando [01, §5] y sumando en $j$ se obtiene (8). En las excepciones, $S_{P_i}$ tiene momentos polinómicos por la convención de costo cero en fila vacía de [02, §1]. Además $q_r/s_r\le g_r$ para $r\ge\ell$.

## 5. Primera media en (9) y reparación de (10)

En esta parte $M\asymp r$, $r=\lceil\ell^\alpha\rceil$, $1<\alpha\le3/2$, con márgenes $\ge c'r$ y $c'>1$. El costo $D_J$ se calcula en la raíz para $J=P_i$. El costo $D_i^\pi$ impone también los dos tiempos canónicos. En regularidad,
$$
 (S_{P_i}-D_i^\pi)_+\le (S_J-D_J)_+
 \le\sum_e(S_e-d_e)_+ .
$$
La última suma corresponde a una sola descomposición del óptimo de visitas de $J$ en arcos entre marcas comunes consecutivas. Cada costo individual positivo aparece una vez, porque su fila es omitida por $\pi$. Para longitudes $\le2\ell$ sirve [01, (5)], que sólo requiere los márgenes proporcionales.

**Arcos largos con $J$ corto.** La formulación de [02, (L)] remite a $|J|\ge M/2$. Verifiqué la extensión requerida evitando invocar esa versión del enunciado. Para $2\ell\le h\le j-i<2h$ y $S_e>d_e$, encerrar el injerto en $P_e$ como en [02, §5], entre los cortes exteriores de las filas reales del arco, incluidas las de anclas reales. Así su costo es $d_e$ y la altura $H\asymp h$ está en $[\ell,M]$. Para la pendiente $\mu$ de esa franja, [02, (U)] ya probado a cualquier altura hasta $\ell^Y$ con $3/2<Y<8/3$ da
$$
 d_e<S_e\le S^{P_e}_{I_e}\le |I_e|v(\mu)+C\ell^\tau\sqrt{q_h},
 \qquad I_e=J\cap(i,j).
$$
El injerto visita $I_e$, de modo que las visitas individuales en $P_e$ son viables. Se tiene $d_e\le C\ell^\tau q_h$. En cualquier corte de la mitad central del arco, las dos pendientes de la rival cambian relativamente en $\le K h^{-1/3}+C\ell^{\tau/2-3/4}$ por [08, (2)]. Al multiplicar por $q_h$ esto es $\le K\sqrt{q_h}$ para $h\le C\ell^{3/2}$ y $\tau$ pequeño. Al liberar las dos partes conservando el cruce, [02, (U)] aplicado a los respectivos intervalos de visitas y $|v'|\le C/\ell^2$ dan ganancia al menos
$$
 |I_e|v(\mu)-C_\tau\ell^\tau\sqrt{q_h}.
$$
Si una pieza tiene menos de $\ell$ filas, su término de centro es $O(1)$ y basta ganancia cero allí. Puesto que la ganancia no supera $d_e$, tanto el ahorro como el déficit que queda son $\le B=C'_\tau\ell^\tau\sqrt{q_h}$.

En este rango basta un bloque fijo de malla de tamaño $\lfloor h/100\rfloor$ que caiga en la mitad central de cada arco. Se tiene $d_e/s_h\le C\ell^{\tau-1/2}$ porque $h\le C\ell^{3/2}$. Vale [08, §3] sobre las cadenas disjuntas originales. Para el corte separado se conserva el cruce tras liberar. Cada candidato sirve en el interior de a lo sumo un arco y hay $\le KM/h$ candidatos por escala. Por [08, (4)] con peso uno, el precio por escala es
$$
 K(M/h)B^2/s_h\le K q_M\ell^{2\tau-5/6}.
$$
Sumando diádicamente y eligiendo $2\tau<\epsilon$ queda el lado bajo de (9), tras (8) y el pago de las excepciones. Éste es el punto donde se necesita (U) para todos los intervalos, ya obtenido antes de estudiar (9).

**Lado alto.** Las filas del bloque distan más de $20\ell$ de los extremos de la raíz. Fuera de $\mathcal X$ de [01, §5], un arco óptimo individual tiene largo $a_j<L_0$, anclas reales y presupuesto polilogarítmico menor que el de evitabilidad. El injerto debe visitar todas las intermedias, pues cualquier otra omitida por él sería evitable. Ninguna otra omisión de $\pi$ se encuentra en el radio $6d_j$, $d_j=\max(a_j,\lceil\ell^{1/8}\rceil)$. Para las que dejan el margen $3d_j$ en el bloque, los intervalos de radio $2d_j$ son disjuntos y distan al menos $d_j$ de ambos bordes.

La canónica en el bloque entre sus cortes hereda las mismas marcas. Para aplicar [06, §2] se usan allí cortes auxiliares en la última marca recogida hasta cada fila, terminando en el tiempo de salida del bloque. Por [08, (2)] las rachas de retrasos de la reparación duran menos de $m_0=\lceil\Lambda^{12}\rceil$ filas y cada una con su sucesora cuesta $K$. Como $m_0\ll d_j$, en los dos cortes de las zonas a reponer hay filas visitadas sin cabeza de racha en las $m_0$ filas anteriores. Los tiempos reparados coinciden allí con los auxiliares. El injerto de costo $c_j$ reemplaza la zona, incluida toda racha nacida en $j$ y su sucesora. Fuera de ellas sólo se cobra a cabezas fallidas. El cierre de las últimas $m_0$ filas de [06, §2] no toca ninguna zona, pues todas distan al menos $\lceil\ell^{1/8}\rceil$ del borde. Si hay alguna fallida, puede pagar también el cierre. Si no hay ninguna, insertar directamente los arcos disjuntos en $\pi$ da todas las visitas entre los cortes, incluso la última. Esto justifica (10) sin término constante. En particular la ausencia de una marca recogida en la fila final obliga a contar una fallida.

Las fallidas de $\mathcal X$ cuestan en media $C_\epsilon\ell^\epsilon g_r$ por [01, (4)] y $M\asymp r$, reduciendo la pérdida de entrada para absorber $K$. Las restantes a distancia $O(\ell^{1/8})$ del borde artificial cuestan $K\ell^{-7/8}$. Si $h\le a_j<2h$ con $h\gtrsim\ell^{1/8}$, necesariamente $j$ está a distancia $O(h)$ de ese borde. Un bloque de malla de ancho $\asymp h$ en el interior del arco produce por [08, §3] un corte separado entre $K$ candidatos cerca del borde. Los márgenes en la raíz son $\gtrsim r$ pues $h\le2\ell\ll r$. En [08, (4)] se cobra el número de omisiones de esa vecindad en cada cara por separado, con media $\le K q_h$. Se obtiene $\le K q_h/s_h$ por escala y $\le K\ell^{-5/6}\le K g_r$ en total. En el complemento de regularidad sólo se paga el recorte $L$. Con (8) queda (9) para cualquier $\epsilon>0$, con $\eta>0$ fijo en el recorte.

## 6. Paso a extremos móviles en (11) e insumos heredados

En una banda determinista de $9r$ filas, la ampliación de lectura ocupa $3r$ y deja $3r$ de margen por lado. Se aplica la recursión de [34, §3, (TRm)] con [07, (B3)] para los tres brazos, como en [08, §5, prueba de (6)]. Se cubren primero los anchos $K w_r$ con un número polilogarítmico de celdas de ancho $\le w_r$. Con $d=\lceil\Lambda\rceil$ pueden recortarse hasta $d$ franjas de $h_0=\lfloor 3r/(8d)\rfloor$ filas de cualquiera de los dos extremos. Aun recortando siempre del mismo lado queda más de $2r$ de margen desde el bloque. La altura sigue comparable con $r$ y la pendiente difiere relativamente de la inicial en $O_{\log}(r^{-1/3})$ por la cuenta de [02, §2]. Así (9) vale en cada par determinista de vértices de cada recorte, con parámetros de lectura invariables.

Si hay encuentros en ambos bordes con la canónica de una esquina, incluida la esquina mixta por orden, sus tramos interiores coinciden por herencia de la canónica. §4 de este dictamen da igualdad del puntaje. Si falla uno de los encuentros, hay tres caminos óptimos disjuntos en ese borde. Se olvida el extremo opuesto y se encierra la salida en una ventana determinista por [08, (2)]. El evento ampliado usa sólo las filas del borde. El supremo residual con ese borde recortado y la regla de puntaje intacta usa sólo las filas restantes. Se retiran las condiciones de localización y selección antes de multiplicar esperanzas.

En detalle, con piezas de ancho $\delta w_{h_0}$, $\delta=\Lambda^{-B_0}$, se unen $\le K/\delta$ piezas de un solo extremo en el término de fallo. El costo de [07, (B3)] es $K\delta^{9/8}$ con potencia logarítmica independiente de $B_0$. Los factores fijos por la pendiente comparable se absorben ajustando el ancho de las piezas. Para los supremos de medias residuales $R_j$ queda
$$
 R_j\le K_{B_0}\sup_{\rm vértices}\mathbb E |F_i|
         +K\delta^{1/8}R_{j+1}+O_A(\ell^{-A}).
$$
Se hace $K\delta^{1/8}\le\Lambda^{-2}$ y se usa $R_d\le L$ polinómico. Aplicar (9) a exponente menor prueba (11). Esto usa la primera media de $|F_i|$ a extremos fijos. En particular (11) no es una esperanza condicional dada la selección de una banda por la canónica raíz.

**Dependencias de la revisión.** Contrasté los rangos y usos de [01, §5](01_dos_omisiones.md), [02, §§1–2 y 5](02_induccion_cajas.md), [06, §§1–3](06_puntaje_y_campo.md), [07, §1](07_tres_brazos.md) y [08, §§2–5](08_geometria_minima.md). La transferencia usa la recursión de [34, §3](../notas/OSBD_tres_cuartos.md) con la sustitución indicada de la cota de tres brazos. [03]–[05] entran a través de las medias previas para [02, (U)] y de los insumos de geometría y omisión. No repetí la demostración de esas medias, los cálculos de Palm o las entradas externas de Poisson LPP. En (4) y (8) la cota de omisión necesaria fuera de márgenes proporcionales procede de la lista de una banda y el ensayo de gradientes de [01, §§2 y 5]. En (9) se usó (U) de [02] una vez cerrada su inducción. Ningún paso de esta revisión condiciona la ley de una caja determinista a los tiempos elegidos por el óptimo.
