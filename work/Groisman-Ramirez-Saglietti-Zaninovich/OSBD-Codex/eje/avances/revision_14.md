# Revisión adversarial de la separación por nueve cortes

**13 de diciembre de 2026.** Versión de [14](14_separacion_visitas.md) de SHA256 25c93e89269f808b80f69b3aee5a13baf2fdcb032738423b74d63958dfb8cf0d. La numeración sin prefijo es la de esa versión.

**Dictamen favorable.** Acepto (1) y (7) bajo (H), (B), (V), la cota simultánea de tamaños pequeños y las condiciones de omisión del enunciado. Verifiqué la conservación de los cruces, los eventos necesarios en filas disjuntas y las pérdidas de potencia. La precisión incorporada en [14, §1] durante esta revisión resuelve el tránsito por $\ell$ en las cajas entre anclas. En §5 doy también una deducción independiente del tope usado allí.

Trabajo con relojes Poisson independientes de tasa uno en una ventana polinómica, ampliada en los bordes si hace falta. Todas las escalas usan el mismo $\ell$. Las pendientes son duración por fila, comparables a $\ell$ en los compactos fijos ampliados. (1) es simultánea con fallo de potencia arbitraria. En (7) son deterministas la raíz, las filas del padre y el corte en filas. Se evalúa en los tiempos de la canónica inferior de la raíz y la esperanza domina el supremo **en el intervalo de visitas**. Reviso las implicaciones a partir de las entradas locales de [07, §§1–3, 6], [08, §§2–5], [01, §§2, 5] y la recursión de [02, §2]. No supongo una comparación de visitas para alturas mayores que el tope ni una cota de omisión en una fila de borde físico.

## 1. El ensayo de dos cadenas a escala de potencia

Para (2) tomé $n\asymp l$, $T$ la diferencia real entre centros, $\lambda=T/n$ y $\mu=1+\lambda^{-1/2}$. Se resta $\mu$ por unidad de duración en cada peso. La anchura $K d w_l$ es $o(w_l)$, y $d w_l$ crece como potencia, ya que $l\gtrsim\ell^{3/2}$ y $\eta<1/10$. Las entradas preceden a las salidas.

Con entrada común, un bloque de letras artificiales mayores que todas las reales insertado tras $u$ y más largo que la palabra da, por Greene y la primera reflexión de [07, §2],
$$
 P_2(u,v)=X_1(u)+X_1(v)-\min_{[u,v]}(X_1-X_2)
 \quad(u\le v)
$$
sin escalera. Al ordenar conexiones cruzadas se conserva el peso agregado salvo $O(1)$ por extremos. En efecto, con dos etiquetas activas $f_1\le f_2$ basta usar $\min(n-1,f_1)$ y $\min(n,\max(f_2,f_1+1))$. Conservan la presencia de cada etiqueta original, son estrictamente ordenadas y evolucionan monótonamente, también al entrar la segunda por abajo o salir la primera por arriba. Se asignan las marcas en sus filas. En las dos tablas de cruces separadas, mínimo y máximo coordenados conservan tanto las desigualdades de separación como la suma de los pesos. Resulta la desigualdad cuadrangular de [07, §2] para $P_2$, válida también tras centrar.

La operación segura es comparar la **suma de los libres escalares de los pares originales** con el máximo doble ordenado. No se necesita conservar la optimalidad individual al ordenar. Para pasar al par común de centros se mueve primero la entrada desde el borde izquierdo de su ventana. La desigualdad cuadrangular encierra la variación centrada entre las obtenidas tomando ambas salidas en uno u otro borde de la ventana final. Por inversión en esas dos anclas basta la fórmula anterior. Con entrada común se mueven después las salidas, y se puede volver desde el borde inicial al centro por las mismas cotas. [07, (MC3)] con la pendiente de los centros acota las variaciones escalares y del máximo doble por $K(1+\sqrt d\,s_l)$, pues también acota la oscilación de la brecha que entra en el mínimo. Se usan un número acotado de anclas deterministas y una excepción de potencia arbitraria.

Al centrar, la suma de duraciones se conserva por permutación. En el par de centros los dos libres suman $2X_1$ y el doble vale $X_1+X_2$. La brecha estricta es entonces $\le K\sqrt d\,s_l$. La repulsión cúbica de [07, §§3, 6] cuesta $K'd^{3/2}$. Esto extiende el ensayo de [08, (3)] en el caso requerido sin extender [07, (B3)] a anchuras de potencia.

## 2. El indicador de (3) y los recortes

Para una pareja de anclas en filas $i\le j<i'$ de $J$, la primera marca canónica recogida en fila $>j$ está en $J$. Su límite izquierdo fija el último cruce de $j$. Si el cruce fuera anterior, podría posponerse hasta entonces conservando todas las marcas y bajando la etiqueta en el hueco. El tramo sustituible, la pérdida en su interior y todos los cruces alternativos que conservan ambas marcas se leen entre ellas. La existencia de tal pareja es por tanto un puntaje canónico local aun cuando se modifique el exterior. Las variables de existencia sobre tiempos continuos son medibles. En cada palabra finita se fijan las posiciones respecto de las marcas, incluidos los lados, y quedan restricciones lineales sobre los tiempos admisibles y las distancias.

En un vértice de extremos deterministas se prolonga la sustitución con la canónica y se aplica [08, (4)] de peso uno. Para $h'=\lfloor d^{3/2}l\rfloor$ se tiene
$$
 h'\gtrsim\ell^{27/20},\qquad w_{h'}\asymp d w_l,\qquad
 \frac{b+1}{s_{h'}}\lesssim\ell^{-(\chi-\eta)/2}.
$$
Los márgenes son de orden $l$ y la distancia requerida excede la del ensayo a escala $h'$. No se cobra el indicador local como peso de una cara, pues puede leer ambas.

El recorte de [02, §2] en su versión canónica, como en [08, (6)] y [revisión de 02, §§1–2](revision_02.md), mantiene fijos $J,j,b,d,l$. Se cubren las dos celdas iniciales con un número polilogarítmico de celdas de orden $w_l$. Se recortan $r=\lfloor c_0 l/\lceil\Lambda\rceil\rfloor$ filas por paso con $c_0$ suficientemente pequeño para conservar márgenes $cl/2$. Si hay encuentros con los flancos en ambos bordes, la canónica de una esquina coincide entre encuentros por orden y herencia, incluso en el caso mixto. El indicador de esa esquina vale uno. Si falta un encuentro, los tres brazos del borde, localizados en una pieza de entrada y una ventana de salida por [08, (2)], sólo usan filas del borde al olvidar el resto. La restricción que conserva el indicador usa sólo las filas restantes tras cubrir determinísticamente su nuevo extremo. Se descarta la condición de localización antes de multiplicar probabilidades.

La subdivisión usa $\delta=\Lambda^{-B_0}$ en escala $w_r$, independiente del $d$ del indicador. El costo de [07, (B3)] por pieza es $K\delta^{9/8}$ más error arbitrario. Se unen $K/\delta$ piezas de un único borde en el término recursivo, de modo que el coeficiente es $K\delta^{1/8}$ con exponente logarítmico independiente de $B_0$. Tomarlo $\le\Lambda^{-2}$ y usar el tope uno tras $\lceil\Lambda\rceil$ pasos da (3). La unión sobre pares de vértices sólo multiplica el término puntual por un polilogaritmo fijo.

## 3. Liberación de ocho tramos, cruce conservado y cuenta de celdas

Para $h>\ell^2$ se tiene $l=h/(19N)\gg\ell^{19/10}$, $w_h/w_l=(19N)^{2/3}$ y $K w_h=o(l\ell)$. Los cortes interiores de los hijos pares dejan tramos de alturas entre $l-O(1)$ y $3l+O(1)$ y márgenes de al menos $l-O(1)$ en el grupo. La referencia usa la entrada de $\pi$ en la franja redondeada y la pendiente de su caja madre redondeada, aunque esta última tenga altura mayor que $H_*$. [08, (2)] en los prefijos de altura $\gtrsim l$ y el error de malla $O(1+h\ell^{-P-3})$ dan las ventanas $K w_h$ simultáneamente. La entrada misma no requiere regularidad.

Fijados los nueve cortes, (4) da para las pendientes $\mu_i$ de las ocho cajas de $\gamma$ y la pendiente $\mu$ del conjunto, respecto de la pendiente $\lambda$ de la madre de $\pi$,
$$
 \max_i\frac{|\mu_i-\lambda|+|\mu-\lambda|}{\ell}
 \le C\sqrt\Lambda\,l^{-1/3}+C d w_h/(l\ell)\le K l^{-1/3}.
$$
Se usó [08, (2)] en $\pi$ únicamente. La restricción de $\gamma$ a cada caja es óptima con las visitas de la intersección por filas, pues la sustitución que mantiene los cortes deja todas las demás filas intactas. El mismo hecho vale en la unión de las ocho. Así el déficit residual de $\Gamma$ frente al libre entre **sus propios** extremos es exactamente
$$
 b_{\rm res}=D_I-\sum_{i=1}^8D_{I_i}
            =L_{\rm total}-\sum_{i=1}^8 L_i\ge0 .
$$
Las exigencias se particionan, incluso en los límites laterales. Por (H), (V) y (B),
$$
 b_{\rm res}\le K B_{\lceil l\rceil}
  +C_\alpha\ell^\alpha q_l(K l^{-1/3}+\omega)
 \le C_\alpha K'\ell^\alpha B_{\lceil l\rceil}
 \le s_l\ell^{-\chi/2}/2
$$
si $\alpha<\chi/4$ y $\ell$ es grande. Se puede reducir $\chi$ a lo sumo a $1/2$, de modo que el presupuesto de (5) también admite la unidad extra de (3).

Si dos tramos distintos tienen marca común con $\pi$, sean $u,v$ esas marcas en orden. Un corte $j_i$, $2\le i\le8$, separa sus filas. El intercambio de los interiores abiertos conserva ambas marcas, sus lados y el cruce $t'_{j_i}$ del tramo insertado. La ganancia en $\Gamma$ al insertar la porción de $\pi$ es la pérdida en $\pi$ por el intercambio inverso. Está entre cero y $b_{\rm res}$, usando la optimalidad libre de $\pi$ y comparando con el libre **sin imponer los nueve cruces** a la cadena mejorada en $\Gamma$. No se necesitan extremos exteriores comunes. En la caja del grupo la restricción de $\pi$ es canónica. Se aplica (3) con $J=[j_1+1,j_9]$, unión sobre siete cortes y ventanas de ambos extremos del grupo. El costo es $K\ell^{-(\chi-\eta)/2}$ más error arbitrario.

En el otro caso se tienen al menos siete pares libres disjuntos en sus filas. En los nueve cortes se elige sólo la celda de $\pi$ de ancho $d w_h$. Su ampliación una celda a cada lado cubre a $\Gamma$ y tiene ancho $\le K d w_l$. Las pendientes entre centros son comparables para toda elección admisible. Fijadas las nueve celdas y los siete tramos, se olvida la coincidencia exacta de tiempos entre tramos contiguos. Los siete ensayos ampliados son independientes por filas, también para extremos con límites laterales. Hay a lo sumo ocho elecciones de siete tramos. La unión cuesta
$$
 8(K/d)^9(K'd^{3/2})^7\le K'' d^{3/2}.
$$
El exponente libre es $21/2-9=3/2$. Se eligen las excepciones antes de esa unión polinómica. El ensayo conjunto de (3) o (6) por grupo y tupla fija admite cualquier $0<c_3<\min(3\eta/2,(\chi-\eta)/2)$ en la cota $\ell^{-c_3}$. En su definición no se conserva una condición sobre la madre, la restricción de $\gamma$ ni el entorno regular.

## 4. Cuantificadores e inducción de (1)

**Base.** Si hay menos de $\Lambda^{-16}h$ cortes grandes, se toman dos pequeños en los octavos indicados en [14, §4]. La caja de $\gamma$ entre ellos tiene pendiente relativa a la de la madre de $\pi$ igual a $1+O(\sqrt\Lambda\,h^{-1/3})$. Su déficit $b$ satisface
$$
 b/s_h\le C\ell^{-1/6}+K\ell^{-\chi}
$$
por $h\le\ell^2$. Por sustitución se conserva la cota al restringir. [08, §3] aplicado en la mitad media da un corte separado por $\gtrsim w_h/\Lambda^3$. Para desplazamientos a derecha $r\in[h/(2\Lambda^{12}),h/\Lambda^{12}]$ se tiene $b/s_r\le C\Lambda^4 b/s_h=o(1)$. [08, (2)] para ambas cadenas y la diferencia de pendientes dan un cambio de diferencia temporal acotado por
$$
 C\sqrt\Lambda\,w_h(\Lambda^{-8}+\Lambda^{-12})=o(w_h/\Lambda^3).
$$
En consecuencia hay $\gtrsim h/\Lambda^{12}$ cortes grandes. El argumento no presupone pendiente comparable de la rival fuera de los dos cortes iniciales.

**Paso.** Para $h\le\ell^2 N^j$ con $h>\ell^2$ los hijos entran en la banda anterior, aun con redondeos. La canónica sigue siendo la restricción de la misma caja madre y la optimalidad de visitas y la disjunción en marcas se heredan. Con $p=p_{j-1}$ se tiene $pl\to\infty$ uniformemente porque $j=O_P(\log\ell/\log\Lambda)$ y $p\ge\ell^{-o(1)}$. Se pueden descartar los dos bordes de cada hijo. Si algún hijo par ofrece una fracción menor que $p/4$ de elecciones interiores con (4), el grupo consume al menos $pl/3$ cortes grandes distintos para el umbral de la madre. El fracaso en ésta admite menos de $3h/(1000l)=57N/1000$ grupos así.

Para cada referencia fija, el promedio del indicador sobre la medida uniforme producto en las nueve elecciones de un grupo tiene esperanza $\le\ell^{-c_3}$ por la cuenta anterior. Cada grupo restante fuerza un valor $\ge(p/4)^9$ en el evento regular porque cada tupla moderada implica el ensayo. Por Markov, alcanzar ese valor cuesta $\le\ell^{-c_3/2}$. Los promedios son independientes entre grupos para esa referencia determinista. El costo de la mitad de éxitos es $\le 2^N\ell^{-c_3N/4}$, menor que cualquier potencia incluso después de unir todas las franjas, alturas, mallas de tiempo y pendiente e índices $j$. Se agrega el fallo común de regularidad y (H) una sola vez. No se condicionó en la validez de la inducción para los hijos ni se unieron las tuplas de cortes. Finalmente $p_j\ge\ell^{-\eta}$ para $\ell$ suficientemente grande.

## 5. Anclas y tránsito por $\ell$ en (7)

**Verificación del tope pequeño.** De $h<\ell$ no se sigue que la caja central tenga altura $<\ell$. Por ejemplo las dos anclas pueden quedar a distancias de $0.8h$ y $0.9h$ para $h=0.8\ell$. Tampoco se deduce de (B) que $B_\ell$ sea subpotencia. La versión revisada de [14, §1] usa la cota pequeña hasta $4\ell$. Se justifica por $D_I\le D_{\rm total}\le B_* N_\pi+K_{\log}$ de [06, §2], el caso de alturas menores que $m$ allí y [08, (5)] con exponente menor que $\alpha$. También se deduce de la cota pequeña original mediante la siguiente extensión elemental.

Para todo $C_0$ fijo, la hipótesis $D_I\le C_\alpha\ell^\alpha$ hasta alturas estrictamente menores que $\ell$ implica la misma cota, cambiando la constante, hasta $C_0\ell$ dentro del tope. Para $n\in[\ell,C_0\ell]$ partir las filas en $\lceil 2n/\ell\rceil$ piezas equilibradas de alturas comparables a $\ell$ y estrictamente menores que $\ell$. Usar los tiempos de la **propia canónica libre** de la caja. Las pendientes de las piezas son comparables simultáneamente por [08, (2)]. Se imponen en cada una las visitas de la intersección real y se concatena, pagando la suma de un número acotado de déficits por aditividad del libre. Vale para todos los extremos seleccionados sobre el evento común. Esto da el tope pequeño incluso para la caja entre anclas y sus dos partes en $f$ cuando $h<\ell$. Si $h\ge\ell$ y alguna caja comparable queda debajo de $\ell$, su centro es $O(1)$ y el error $O_\alpha(\ell^\alpha)$ se absorbe usando $B_h\gtrsim1$. En escalas diádicas no enteras puede usarse $B_{\lceil h\rceil}$ para $\ell\le h\le H$.

Para abreviar, sea $c'=1/8$ cuando $c\ge1/3$ y en otro caso $0<c'<\min(c/2,1/8)$. Las anclas reales de [10, §2.1] están a distancias entre $c'h$ y $h$. Se mantienen sus filas en la caja, se excluyen las dos marcas de la cuenta interior y se exime de visitas a esas filas. En un extremo ficticio se mantiene el tiempo del padre y también la exigencia de la fila. Denoto por $I_0$ el intervalo restante. Las partes hasta y desde $f$ tienen altura $\asymp h$ y la caja entera altura $\le H$. Sus duraciones canónicas se encierran con las correspondientes a los cortes contiguos a cada marca real. Cambiar la altura nominal en a lo sumo dos filas y emplear [08, (2)] en ambos encierros da error relativo $O_{\log}(h^{-1/3})$.

Si $b=D_{I_0}$ es el déficit central y $D_-^\pi,D_+^\pi$ los dos costos con cruce canónico en $f$, se tiene
$$
 0\le X\le D_-^\pi+D_+^\pi-b .
$$
Para la desigualdad superior se conserva la rival fuera de las anclas. La canónica libre central es óptima, de modo que $X>0$ exige una omisión suya en $I_0$ a distancia $\le h+2$ de $f$. Las pendientes canónicas, (H), (V), (B) y la extensión anterior dan $X\le C_\alpha\ell^\alpha B_h$ para $h\ge\ell$ usando exponentes menores al absorber logaritmos. Para $h<\ell$ dan $X,b\le C_\alpha\ell^\alpha$.

Salvo en la escala terminal, falló la búsqueda en $h/2$ de un lado. La banda de distancias $[0.6c'h,0.9c'h]$ está en $[c'h/2,h/2]$ y entre anclas con márgenes de orden $h$, incluso si el extremo respectivo es ficticio. Hay sólo dos posibles bandas deterministas por escala y ambas están dentro del padre.

## 6. Liberar en cada testigo y cobrar las omisiones

En los tamaños grandes, con $b\le C q_h+K B_h$, la condición para aplicar [08, (2)] a ambos lados de cualquier corte $j$ de la banda se verifica porque
$$
 h^{-1/3}\sqrt{\Lambda+b/s_h}
 \lesssim \sqrt\Lambda\,h^{-1/3}+\ell^{-3/4}+\sqrt K h^{-1/3}\ell^{-\chi/2}=o(1).
$$
Sean $\Delta$ el máximo cambio relativo de pendiente y $b'$ el déficit tras liberar a los dos lados del mismo cruce de la rival. Se tiene $0\le b'\le b$. Las dos pendientes son las mismas antes y después de liberar. Comparando los centros y usando de nuevo [08, (2)] se obtiene
$$
 b'\le C_\alpha K\ell^\alpha(B_h+q_h\Delta),\qquad
 \Delta\le K h^{-1/3}+C\sqrt{b'/(\sqrt\ell\,h)} .
$$
Al absorber la raíz se paga $C_\alpha K'\ell^{2\alpha}q_h^2/(\sqrt\ell\,h)$, con $q_h^2/(\sqrt\ell\,h)=q_h\ell^{-3/2}\le C B_h$. Resulta $b'\le C_\alpha'\ell^{3\alpha}B_h$. En la transición $h\asymp\ell$ basta directamente la extensión de §5. La rival liberada se prolonga con la canónica de la raíz y ambas anclas, por lo que mantiene ese déficit en la raíz. Se permiten testigos distintos para cortes distintos.

* Para $h\ge\ell^{39/20}$ la banda tiene altura $\gtrsim h\ge\ell^{19/10}$ con margen de potencia. Antes de liberar vale (1) en ella. Después, al menos $c_1 h\ell^{-\eta}$ cortes de los $O(h)$ posibles exigen la existencia de una rival global de déficit $\le C_\alpha'\ell^{3\alpha}B_h$ y distancia $\gtrsim w_h\ell^{-\eta}$. Denótese ese suceso por $T_j$. [08, (4)] con peso uno en la raíz y escala $h\ell^{-3\eta/2}$ da costo $\le C_\alpha K\ell^{3\alpha+\eta/2}B_h/s_h$ por candidato, más el fallo arbitrario. El supremo de los incrementos realizados a esta escala se mayora puntualmente en regularidad por $C_\alpha\ell^\alpha B_h\,(\ell^\eta/h)\sum_j{\bf1}_{T_j}$. Así el costo es $C_\alpha K\ell^{4\alpha+3\eta/2}B_h^2/s_h$, sin unión sobre intervalos de visitas ni anclas.
* En $\ell\le h<\ell^{39/20}$ se tiene $q_h/s_h\le\ell^{-1/5}$. El déficit bruto decrece en unidades de $s_h$ con margen de potencia. [08, §3] en la banda sin encuentros requiere un candidato de una malla de $O(\Lambda)$ cortes. Se conserva ese cruce y se aplica [08, (4)] a escala comparable a $h$, dando la misma mayoración sin la pérdida en $\eta$.
* Para $h<\ell$ fuera de la escala terminal, usar [08, §3] con el tope pequeño. En un corte candidato $j$ definir $W_-,W_+$ como las cuentas de omisiones de $\pi$ en las filas del padre a distancia $\le h+2$ de $f$ que pertenecen respectivamente a cada lado de $j$. La suma domina uno para $X>0$ a esa escala. Cada peso por separado se lee en la canónica de su cara. Para $H<\ell^{1+c_4}$ la hipótesis explícita da $\mathbb E W_\pm\le K q_h$, y [08, §5] la garantiza con márgenes proporcionales en la raíz. Si $H\ge\ell^{1+c_4}$, toda fila contada dista al menos $cH-\ell-O(1)\ge\ell$ de ambos bordes de la raíz. Aquí basta [01, §5] en su versión de una fila, con lista exterior de una banda de [01, §2] y dos gradientes por lado a umbral constante. Mecke cuesta $K\ell^{-2}$ por unidad de tiempo en una ventana de longitud $K\ell$ y el número de ventanas tiene media polilogarítmica. Se obtiene $K/\ell$ por fila en la raíz determinista de altura polinómica, sin exigir márgenes proporcionales en este caso. Aplicando [08, (4)] por separado a $W_-$ y $W_+$, el costo por escala es $C_\alpha K\ell^{2\alpha}q_h/s_h$. La suma crece geométricamente hasta $\min(\ell,H)$.
* En la última escala $h\in[\ell^\zeta,2\ell^\zeta)$ basta la omisión necesaria y el tope pequeño. El costo es $C_\alpha K\ell^{\alpha-1+\zeta}$.

Por ejemplo, sirven $0<\eta<\min(1/10,\chi/4,\epsilon/8)$ y $0<\alpha<\min(\chi/12,1/10,\epsilon/16)$, con exponentes internos aún menores. Entonces $3\alpha+\eta/2<\chi$ y $4\alpha+3\eta/2<\epsilon$. En los fallos se usa la convención de cero en inviabilidad y la cota por el total de marcas de la ventana, de momentos polinómicos. Esto verifica (7). Con $H\ge\ell$ un término de la suma en $h\asymp\ell$ domina $q_\ell/s_\ell$ por (B).

## 7. Intento finito de refutación y alcance

Enumeré las 5461 palabras de longitud de cero a seis sobre cuatro filas y las quíntuplas no decrecientes de cortes entre letras, permitiendo extremos propios. Para la raíz completa maximicé primero el peso y luego lexicográficamente los tiempos de cruce. Para cada camino óptimo bajo las visitas de un intervalo, incluido el vacío, comprobé la identidad de §3 con corte conservado entre filas dos y tres por enumeración separada de los óptimos libres y exigidos. Fueron 734353 ensayos y 69028 residuos estrictamente positivos. Para todo camino, todo par de marcas que compartía con la canónica en filas distintas y cada frontera intermedia, comprobé la admisibilidad del cruce tras el intercambio y que la pérdida interior estaba entre cero y el déficit propio del camino. Fueron 584211 ensayos, con 281652 cruces diferentes del canónico. No apareció contraejemplo. Son controles de las identidades discretas, sin inferencia asintótica.

La aplicación inicial de [06, (3)] y [10, (1)] admite $\chi<1/3-\delta$ hasta $\ell^3$ con el $B_h$ declarado en [14, §6]. Para el tope mejorado propuesto, el cociente crítico de $q_h h^{-1/3}$ por $s_h$ es $h^{1/3}\ell^{-3/2}$. Hay margen para $Y<9/2$ si esa precisión está disponible. (1) y (7) por sí solas no establecen la comparación simultánea mejorada ni el campo. Para pasar de (7) a [12, (G)] en celdas se requiere una nueva transferencia de medias con lectura local, como la de [15, §2] para el puntaje truncado. El dictamen se limita al argumento de [14].
