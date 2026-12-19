# Revisión independiente de [233] · Tres óptimos en una franja

**14 de diciembre de 2026. Dictamen favorable a (1) y (2).** Revisé [233](233_tres_caminos_en_una_franja.md), versión d2cb479901239fb8. No encontré una brecha. Son esenciales las ventanas deterministas y el orden de los límites. La cota es uniforme en la elección determinista de las ventanas indicadas, con libertad de seleccionar los tres caminos y sus puntas dentro de ellas después de ver los relojes. El umbral de tamaño puede depender de $\lambda$ y de los factores constantes prefijados en los radios.

## 1. La ventana inicial de radio grande

Trasladé el tiempo final determinista $b$ a cero, mantuve el centro espacial cero y usé $h=D^{-3}/8$ en [166, (1), §4](166_ley_conjunta_de_observaciones_cercanas_y_separadas.md). Las unidades de tiempo, posición y altura son $h,1/(4D^2),1/(2D)$. Pasamos a un paisaje de la misma ley, sin trasladar por la punta aleatoria de ninguna curva. Si $x$ es la posición final en las unidades nuevas e $y$ la inicial, entonces
$$
 H=b/h\ge4D^3,\qquad
 |x|\le8D^3\lambda^2,\qquad
 |y-x|/H\le4D h^{1/3}/b\le4 .
$$
El exponente $\zeta<1/10$ asegura que el radio final tiende a cero. En [191, (1)](191_control_local_sin_logaritmo_del_horizonte.md), 99972ed11c0f0a38, vale la orientación hacia atrás con $B$ fijo, por ejemplo $B=4$ para estos radios y $\lambda$ pequeño. Para factores mayores se cambia $B$ según ellos. Con déficit cero y $v=1$, salvo costo $C\lambda^{10}$, **todas** las posiciones en $-1$ tienen módulo $\le C\log^{2/3}(2/\lambda)$ por la cola de $U$ en esa nota. Se incluye el radio final en esta cota. La restricción a $[-1,0]$ conserva el déficit cero y la disjunción en el abierto.

El radio en $-1$ puede superar uno. Aquí se necesita la prueba de [204, §§2–3](204_ventanas_del_paisaje_y_ausencia_de_brazos.md), f115984f6044b141. Puse $\alpha=C'D^{3/2}\lambda$ con $C'$ fijo grande y $L=\log(2/\alpha)\asymp\log(2/\lambda)$. Para admitir encuentros en las puntas, a $\lambda$ fijo se pueden ampliar los dos radios en $D^3\lambda^2$ y restringir a $[-1+u,-u]$ para $u\downarrow0$ determinista. Por continuidad, cada terna testigo queda eventualmente dentro de esos radios en las nuevas puntas y separada en todo el cerrado. Al restaurar duración uno el aumento adicional de radio es un factor $\le2^{2/3}$ para $u\le1/4$.

Los radios normalizados quedan así acotados por $C L^{2/3}$ y $C\alpha^2$. En la simulación de [204] con $\ell_*=n^{80}$, $S_*=\sqrt{\ell_*}n^{1/3}$ y $W_*=S_*^2$, las longitudes físicas son cuatro veces cada radio por $W_*$. Se aplica [203, (1)](203_cadenas_disjuntas_entre_ventanas_desiguales.md), 7cbc76e1b2355987, con la salida corta, $f=1$, $A\ge80$ fijo y $\log n\ge L^{14}$. Las dos longitudes caben en $L^A W_*$ y $L^A\alpha^2 W_*$ para $L$ grande. El déficit total recuperado es $o(S_*)$ en el paso de [204, §2] y cabe en $L^A\alpha S_*$. El compacto creciente en $L$ se mantiene fijo al enviar $n$ a infinito. Después se usa el límite inferior de los sucesos al retirar el recorte $u$. La cota final no conserva constantes de aproximación que crezcan con ese compacto. Para $k=3$ queda $L^C\alpha^3=C'^3 L^C D^{9/2}\lambda^3$. Se suma el fallo del control en $-1$ sin condicionar el último tramo en dicho control. Esto prueba (2).

## 2. Dos elecciones exteriores admisibles

Tras una traslación entera se puede suponer $|i_0|\le1$. Para $\lambda$ fijo y $K$ grande ambas ventanas tienen enteros y todo avance permitido vale $bK+O_\lambda(W)>0$. Los argumentos $x=i/W$, $y=(j-bK)/W$ recuperan exactamente los índices en [209, (2)](209_campo_en_tiempos_fisicos.md), a5a137f18955c4ec. Los módulos están acotados a $\lambda$ fijo y la duración es $\ge1/2$. La finitud simultánea de los valores de semilla en el acierto da los dos accesos con fallo $o(1)$.

Por [59, §2](59_transferencia_osbd.md) una lista completa de cobros y la partida determinan las posiciones. Hay sólo una cantidad finita de listas en las columnas relevantes casi seguramente. Los extremos temporales deterministas no llevan marcas. Cada salto de posición es de una unidad y dos marcas distintas nunca son simultáneas. Un cambio estricto de orden requiere igualdad en algún corte, admitiendo los dos lados de las marcas. Entre dos contactos de dos óptimos se pueden intercambiar los tramos, asignando cada marca de corte a un solo lado. La suma se conserva y cada ruta vuelve a sus propias puntas, de modo que ambas siguen siendo óptimas. Esto vale también con encuentro en una punta común.

Para puntas iguales, siguiendo por tramos los mínimos y máximos de dos trayectorias se realizan esos extremos como óptimos. La iteración finita da el mínimo y el máximo de todos. Para puntas ordenadas, una inversión estricta respecto del mínimo exterior izquierdo estaría entre dos contactos. El intercambio produciría un óptimo más a la izquierda en esa inversión, contradicción. Lo mismo vale para el máximo exterior derecho. Si las tres originales se ordenan $\pi_1<\pi_2<\pi_3$, se obtiene en cada lectura
$$
                 \pi_L\le\pi_1<\pi_2<\pi_3\le\pi_R .
$$
Un cobro común exigiría igualdad de posición después de la marca. Por tanto $\pi_L,\pi_2,\pi_R$ satisfacen la disjunción necesaria para cada par.

La selección extrema admite un orden fijo de certificados como exige [213, §§1, 5](213_dos_caminos_disjuntos_en_un_tubo.md), 36039550c9df71a6. Por ejemplo, entre listas de premio máximo se minimiza o maximiza la integral temporal de la posición y después se desempata lexicográficamente por la lista. Una desigualdad estricta respecto del extremo puntual en cualquier lectura persiste en un intervalo de longitud positiva por finitud local y ausencia de marcas en las puntas. Así este criterio realiza exactamente el extremo puntual. Las comparaciones son borelianas y dependen sólo de las listas y los parámetros deterministas. Quitar marcas ajenas deja viable al elegido y no introduce competidores. La elección se define en toda muestra con acceso, independientemente de la existencia de una terna.

## 3. Extracción con el indicador

Fijé una sucesión con $b_n\to b_*\in[1/2,1]$ y adjunté el indicador $I_n$ de existencia con los dos accesos. A valor cero sirven curvas ficticias idénticamente nulas. A valor uno se elige por enumeración finita una terna ordenada y se sustituyen sus exteriores. En el parámetro $u\in[0,1]$ las coordenadas de las posiciones son
$$
                 X_n(u)=\frac{\pi(b_n T u)-b_n K u}{W}.
$$
Se interpola en la malla común de [233]. Por [209, §3] con déficit cero, el costo uniforme de aproximación es $O_\lambda(E_R(0))=o(1)$ por [185, §1](185_aproximacion_bilateral_de_las_curvas_por_accion.md), con déficit continuo $O_\lambda(R^{-3})$ y $R=K^{\epsilon'}$ de [209]. El control se aplica a todos los testigos. [183, (4), (6)](183_curvas_de_accion_casi_maxima_en_el_paisaje.md) da ajuste y un módulo común en probabilidad. En particular la diferencia de la función de posiciones con su interpolada tiende uniformemente a cero en probabilidad, también al tomar ambas lecturas. Basta comparar con la curva continua que aproxima a la primera y usar su módulo en la malla.

En el límite conjunto se conserva la ley marginal del paisaje acoplado, en la topología de convergencia uniforme en compactos. La identificación de las geodésicas también puede formalizarse sin seleccionar mediblemente curvas auxiliares. En cada partición racional fija de $[0,1]$ las restricciones discretas maximizan entre sus propias puntas y los centros telescopan. En $I_n=1$ se recortan los radios con costo arbitrariamente pequeño por ajuste. Se aplica [209, (2)] a la suma de los tramos y al total, con las columnas reales del recorrido en cada corte. Todas las duraciones relativas están acotadas inferiormente por la mitad del menor paso de la partición. El módulo del paisaje en ese compacto permite usar las posiciones interpoladas con error $o_{\mathbb P}(1)$. Por tanto la diferencia entre la suma y el valor total, multiplicada por $I_n$, tiende a cero en probabilidad. Esta igualdad pasa al límite conjunto. Al agotar las particiones racionales y usar continuidad queda la condición de geodésica en $I=1$, incluso con extremos aleatorios. El desplazamiento $i_0/W$ desaparece y las puntas caben en las ventanas de (2).

## 4. Exclusión de un tramo común y de un contacto aislado

Fijé un intervalo racional interior $[a_0,a_1]$ de longitud $l>0$ en el parámetro $u$. Para los pares $(L,2),(L,R)$ se usa $\pi_L$ como elección en [213, §5]. Para $(2,R)$ se usa $\pi_R$. Cada elección tiene partida y destino deterministas para el tamaño dado, con entrada cero en un solo sitio. Los índices caben en $[-(K')^2,(K')^2]$ al tomar
$$
                 K'=b_nK,\qquad W'=b_n^{2/3}W,\qquad
                 S'=b_n^{1/3}S,\qquad T'=b_nT=\ell K'.
$$
Así $K'\to\infty$ y $K'\le\ell^\nu$. Se conserva la pendiente y el centro de la banda es $K'u$. El segundo miembro puede elegirse con los relojes. Nunca se condiciona en $I_n=1$ al usar la estimación de [213].

En la intersección con $I_n=1$, salvo costo arbitrariamente pequeño, se imponen una banda fija $C_0 W'$ y un piso de premio $-C_1S'$ para el rival. El radio sale del ajuste. Para el piso se aplica [209, (2)] a las puntas efectivas del rival y a duración relativa $b_n l\ge l/2$ en la carta original. El premio centrado es
$$
          \#\pi'-v T'l+r(\pi'(T'a_1)-\pi'(T'a_0)).
$$
La optimalidad del tramo y [183, (2)] en ese compacto dan el piso, pues $S/S'\le2^{1/3}$. El costo de ambos recortes se suma por separado. Con $l,C_0,C_1$ fijos, [213, §5] hace desaparecer el costo de la cercanía sin cobros comunes al tomar primero límite superior en los tamaños y después $\eta\downarrow0$ para distancia $\le\eta W'$. En concreto basta $d_0 l^{1/3}J^{2/3}>C_1$ y $\eta\le\lambda_0(l/J)^{2/3}$, con $J$ arbitrariamente grande fijado antes de los tamaños.

Para trasladar esa exclusión al límite se usa el abierto $I=1$ con distancia uniforme en el intervalo menor que $2^{-2/3}\eta/2$ en unidades de $W$. Contiene la coincidencia y su probabilidad límite es a lo sumo el límite inferior de las probabilidades discretas. Fuera del error de interpolación éstas se controlan con distancia $\le\eta W'$ porque $W'/W\ge2^{-2/3}$. Al final se retiran los recortes y se toma la unión numerable sobre los intervalos y los tres pares.

Comprobé en [Dauvergne, arXiv:2302.07802v2, pp. 24–25](https://arxiv.org/pdf/2302.07802v2#page=25) que el solapamiento se define cerrando los tiempos de igualdad interiores y que el lema 3.3(2) lo hace un intervalo, en un evento común. El [lema 5.1, p. 46](https://arxiv.org/pdf/2302.07802v2#page=46) excluye el caso de un solo punto simultáneamente para cualesquiera dos geodésicas. La continuidad fuerza por tanto un intervalo racional interior de coincidencia ante cualquier contacto interior. Los contactos exclusivos en las puntas quedan permitidos. La reflexión espacial en [209] conserva la ley del campo conjunto por [Dauvergne y Virág, arXiv:2104.08210v4, prop. 14.1, p. 108](https://arxiv.org/pdf/2104.08210v4#page=108).

## 5. Cuantificadores y dependencias

En el límite, $I=1$ implica la existencia de la terna del paisaje. Este último evento es medible en la completación por proyección, usando las particiones racionales y mínimos de separación positivos en compactos interiores exhaustivos. Se aplica (2) a la ley marginal del paisaje. Como el indicador es una coordenada discreta, su probabilidad converge en la extracción. Tomando $0<\zeta<\min(1/10,\epsilon/9)$ la cota de (2) es $o(\lambda^{3-\epsilon})$. El margen y la extracción de cualquier sucesión dan la uniformidad en $b$, centro y traslación temporal deterministas. No se requiere uniformidad del acoplamiento al variar $\lambda$ con el tamaño.

Cotejé el [tomo IX, caps. 189 y 190 §§1–2](../../avances/objetivo_2/manuscrito_unidades.md), cbb0d2d5999dbbb7, y los [dictámenes §§1–2 y 10](../../avances/objetivo_2/unidades/revision.md), e23b126057749b63, favorables bajo las hipótesis de esa línea. El [registro superior](../../REGISTRO.md) reconoce la inspiración de [204] para el cap. 189. El argumento aquí usa [191] y [203]–[204] para (2) y reemplaza el uso interior de muchas salidas de 190 por la elección exterior única para cada par en [213]. No se importa uniformidad de constantes de un compacto interior ni se identifica la probabilidad de una sola franja con una estimación multiescala.
