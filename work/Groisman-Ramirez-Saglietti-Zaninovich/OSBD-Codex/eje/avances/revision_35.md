# Revisión adversarial de las ventanas de primera variación

**13 de diciembre de 2026. Dictamen favorable a (2) bajo las hipótesis de [35](35_ventanas_de_primera_variacion.md)**, versión SHA-256 11a72e65a1d1bc8d6581b7c46f14fc95e30c1fcd439ab948cf89a3c0e6f48523. Las fórmulas sin prefijo remiten a esa versión. Tomé como insumos [28, §1](28_suavizado_browniano.md) para la ley de las líneas, [30, (1)](30_caras_brownianas.md), [31, (1), §2.1 y (6)](31_pisos_en_el_maximo.md) y [34, (7)](34_serie_browniana.md) con su doble anulación (6). Verifiqué sus alcances en esta aplicación. El cálculo no necesita una estimación de [34] fuera del rango de puntas de su teorema.

El radio seleccionado se puede tratar mediante una desintegración a radio determinista. El costo probabilístico $Kq^2/N^4$ se aplica al evento de selección **junto con** (8), en la ley inicial. La cota $Kd/q^2$ se aplica a una media signada con esos datos exteriores. Las excepciones conservan el factor $d$. Conviene hacer explícita la ley condicional del núcleo en el caso de entradas aleatorias. En §6 doy una objeción a una lectura más débil.

## 1. Ley y partición en niveles

Fijo las dos entradas en la clase de [31, §1] y un intervalo determinista $I$. En estas condiciones se usan ambientes independientes, y el núcleo se extrae con ley $P$ o $Q$ independiente de ambos. Para la mezcla se condiciona de antemano en el par de entradas, independiente de los dos ambientes y auxiliares. Los compactos de [30, §1] incluyen los orígenes de las líneas y la ampliación de $I/N^2$. Los números de filas se piden suficientemente grandes para cada $N$ y después se hace crecer $N$. La uniformidad es sobre los datos fijados de ese modo.

Entiendo independencia e invariancia de las restricciones como leyes que incluyen sus pruebas de máximo. Cada supremo en un intervalo compacto es real por la diagonal y la cota superior. Es Lipschitz en los dos perfiles continuos con la suma de las normas uniformes. Su medibilidad para perfiles fijos implica la conjunta por separabilidad. Las particiones sólo usan un número finito de intervalos por $N$. Para entradas fijas también hay integrabilidad al promediar las caras, por el número finito de filas y los supremos brownianos en compactos.

Con $X=t-Y-\delta$, el lado derecho de [34, (2)] es $2(t-H(u)-C(v))$. La diagonal exige $X\ge-9\delta/8$ en todo punto de una serie cuyo ensayo pasa. Si un punto del par es libre y se satisface esa condición en el otro, (3) deja al menos $3\delta/8$ para $2D\le\delta/4$. Para $|u-v|>\rho$ el par está prohibido. Dos series distintas distan al menos uno incluso con celdas cerradas. La factorización se usa a nivel y perfiles fijos, con independencia conjunta en todos esos cuadrados. La diferencia de productos lleva $P$ a la izquierda, $Q-P$ en la marca y $Q$ a la derecha. Su integral da el negativo de la diferencia en (2).

Para (3) se aplica [30, (1)] en cada orientación. Los incrementos entre dos puntos están entre los de dos movimientos de varianza dos con derivas de módulo $\le K/N$. Para $s=\log(2+N)^{-4}$ basta cubrir $I$ con intervalos de longitud $2s$ y paso $s$. El costo adicional a la excepción de comparación es $\le C(1+|I|/s)e^{-c\delta^2/s}$ por reflexión, arbitrariamente pequeño en potencias de $N^{-1}$ para $\delta$ fijo.

## 2. Qué cortes del umbral conservan la distancia

Sea $F_Q-F_P$ la diferencia de funciones de distribución de una serie fija de longitud $l$ para los perfiles dados. Con $R(t)=(\mathbb E_Q-\mathbb E_P)(Z-t)_+$ para su máximo $Z$, se tiene
$$
 \int_a^b(F_Q-F_P)(t)\,dt=R(b)-R(a).
$$
El módulo es $\le 2d(1+l)^p$. El mismo límite vale con peso no decreciente entre cero y uno, escribiéndolo como integral de indicadores de intervalos finales. Esto cubre átomos y evita suponer regularidad de las funciones de distribución.

En cada clase separada por los máximos de celda más $\delta$, el umbral $\max_I Y-\delta$ y el corte inferior, los factores restantes dan tal peso. Hay $O(1+|I|)$ clases y se obtiene (4), también para cualquier unión de ellas y un número acotado de cortes extra. La integral sólo usa (5). Esta prueba es determinista y sigue valiendo si los perfiles se construyeron pegando puentes que violan los pisos. Sería inválido sustituirla por una cota de orden $d$ para el módulo de la diferencia de distribuciones a nivel fijo.

Para (6), en las caras originales se toman las dos comparaciones de [30, (1)] independientemente. La suma de los movimientos inferiores en las coordenadas comunes tiene incrementos brownianos independientes de varianza cuatro, aun invirtiendo la segunda orientación. En $J$ celdas la suma de las variaciones de las dos correcciones monótonas se acota por los dos incrementos orientados de las diferencias superior menos inferior. Las colas marginales gaussianas bastan para obtener $K'\sqrt J$ simultáneamente con fallo arbitrario. Se puede prefijar $K'$ ensayando todas las longitudes enteras hasta $N$, pues $KJ/N\le K\sqrt J$ y el número de ensayos es polinómico.

Si los máximos de las $J$ celdas caen en una banda de ancho $2\delta$, en cada par de variación total $\le\delta$ los máximos del movimiento solo difieren a lo sumo en $3\delta$. En efecto la corrección a cada máximo queda entre el mínimo y el máximo de la corrección en el par. Eligiendo $J\gg(K'/\delta)^2$ quedan al menos $J/3$ de esos pares. La diferencia en cada par depende sólo de sus incrementos. Dada la primera celda, el máximo relativo de la segunda tiene densidad acotada uniformemente para derivas de módulo $\le1$ por reflexión. Se descartan las restricciones sobre las correcciones y se hace la unión sobre subconjuntos de pares, con precio $\le2^J(C\delta)^{J/3}$. Para $\delta$ suficientemente pequeño y $J\gg\log N$ basta aun tras sumar sobre posiciones.

Para cada $l\le J$ los niveles que fijan la serie marcada, las celdas libres vecinas, el mínimo global admisible y el corte inferior forman un intervalo. Por (3) el resto del producto en él coincide con las dos distribuciones en las partes exteriores, incluyendo las celdas libres vecinas. El factor sin celdas vale uno. Aunque cambien otras series, el peso sigue siendo no decreciente. La suma de $2d(1+l)^p$ da $Kd$. Esta mejora se necesita para la falta de selección y se usa en la ley original.

## 3. El regulador y la información exterior

Fijo $i,q$ deterministas. Sea $\mathcal E_q$ la información de las dos entradas, las líneas ordenadas desde la segunda y ambas primeras líneas fuera del interior de $I_q$, incluidas las puntas. Se incluye el pasado hasta la entrada en la ventana en cada orientación. No se conservan los conductores originales ni los auxiliares de la comparación estacionaria.

En una cara, escribo $[s,e]$ en su orientación, $U=H-A_1$ y $u=U(s)$. El valor $u$ es exterior porque todas las entradas ocurren antes de $s$. El proceso $X_2$ se obtiene con las líneas desde la segunda, ya que un camino terminado en ella no pudo visitar la primera. Por [31, (1)] la constancia es exactamente
$$
 F_q^H=\{A_1(x)\ge X_2(x)-u\text{ para todo }x\in[s,e]\}.
$$
En ese evento se reconstruye $U$ usando su pasado, el valor $u$ en la ventana y, para $z\ge e$,
$$
 U(z)=\max\left\{u,\ \sup_{e\le x\le z}(X_2(x)-A_1(x))\right\}.
$$
En particular, para cada radio mayor se conocen el valor inicial del regulador, su constancia o cambio en el intervalo mayor y la cuerda de la primera línea. La prueba de separación usa esa cuerda y los pisos exteriores. El mismo razonamiento vale partiendo desde la derecha para $C$.

Si $S_q$ denota selección en $q$ junto con (8), se obtiene en la ley original
$$
 S_q=E_q\cap F_q^H\cap F_q^C,\qquad E_q\in\mathcal E_q .
$$
Para definir $E_q$ se ensayan las cuerdas en $q$ y (8) sobre la reconstrucción precedente. Además se exige que en cada radio mayor falle al menos **una** cara. No se examina ningún radio menor. La misma identidad vale suprimiendo (8) de ambos lados. Los supremos y los requisitos de constancia son medibles por continuidad.

Dada $\mathcal E_q$, las primeras líneas tienen leyes independientes de puentes de varianza dos condicionados a superar sus respectivas segundas líneas por [28, §1]. Al imponer $S_q$ sólo se agregan los dos pisos $X_2-u$, uno por cara. En $E_q$ las cuerdas dejan margen $D_0\sqrt q$ sobre ambos obstáculos en cada cara. El rechazo de los dos puentes libres tiene probabilidad $\le2e^{-D_0^2/2}$ por reflexión con duración $2q$. Se puede mantener la desigualdad débil del regulador. El condicionamiento es de probabilidad positiva.

En la comparación libre se suma $u$ al puente y se pega al exterior reconstruido, incluso si el puente habría hecho aumentar el regulador. Esta extensión de $V_i$ a los rechazos usa (4). Su error en esperanza condicional es $\le Cd(1+|I|)^{p+1}e^{-cD_0^2}$. La ley de los datos exteriores sigue siendo la verdadera bajo selección. No se imponen al nuevo puente las oscilaciones, la ubicación del máximo o el éxito de la partición original.

## 4. Precio de cada radio

Se pueden fijar las oscilaciones $K_0\sqrt q$ para todos los intervalos usados, incluso probando todos los radios enteros entre uno y $N^2/4$. Hay $\le KN^4$ pruebas y las longitudes normalizadas son $\le1/2$. Se aplica [30, (1)] a $H,C$ y [31, §2.1] a las líneas. Un cambio del regulador implica $H=X_2$ en algún punto por la recursión de máximo continuo. Con regulador constante, el fallo de la cuerda da (7) con coeficiente $D_0+K_0$ por comparación con la primera línea. Se unen las dos orientaciones.

* Si falta selección y $V_i\ne0$, (5) da un punto de la celda a menos de $2\delta$ del máximo. El ensayo fallido en $q_0$ da el punto con brecha pequeña. En [31, (6)] se usa $I_{q_0}/N^2$ de longitud $2r^2$, $r=\sqrt{q_0}/N$. La tolerancia vertical del primer punto, dividida por $N$, es $\le2\delta r$. La probabilidad es $\le Kq_0^2/N^4$ más excepciones. Por (6) y el carácter polilogarítmico de $q_0$ se paga $\le Kd/N^4$.
* Con selección y $V_i\ne0$, las oscilaciones buenas implican $\max_IY\le Y_-+2K_0\sqrt q+2\delta$ y suma de diferencias terminales $\le2K_0\sqrt q$. De ahí el descarte de los fallos de (8) mediante (4).
* En $S_q$ con $q$ menor que el último, se usa únicamente el fallo en $2q$. Bajo las oscilaciones buenas, (8) da $\max_I Y\le Y_-+\max(D_1,2K_0)\sqrt q$ aunque $V_i$ se anule. En [31, (6)] se prueba el intervalo determinista $I_{2q}/N^2$ de longitud $4r^2$ con $r=\sqrt q/N$, punto de casi máximo $(i-q)/N^2$ y tolerancia para la brecha $\sqrt2(D_0+K_0)r$. Esto da (9). El último radio supera $N^2/8$, de modo que basta uno allí.

En todos los usos $N^{-1}\le r\le1$. El margen $2N^2-2$ de la celda y $q\le N^2/4$ garantizan que el horizonte bilateral de longitud uno desde el punto de casi máximo cabe en $I/N^2$. La ampliación inicial garantiza los márgenes de dos del intervalo de prueba. Se usó [31, (6)] con sus dos testigos en una ventana determinista. No se elige un sitio al ver el máximo para luego aplicarle una cota puntual.

## 5. Bordes de la ventana y prueba de [34]

Tras quitar los pisos, $Y,W$ son puentes independientes de varianza cuatro dadas las puntas. La orientación inversa de la segunda cara preserva la ley de puente. Las diferencias de puntas tienen módulo $\le D_1\sqrt q$. Para (11), (5) da $Y_--\delta\le t<Y_-+\operatorname{osc}_{I_q}Y+\delta$. La cola de oscilación permite dos cortes fijos adicionales con costo por (4) en la excepción.

Si falta una libre entre las primeras $J'$ celdas para algún nivel contribuyente, sus máximos pertenecen a $(t-\delta,t+\delta]$. La existencia de esa banda se puede cobrar sin unión sobre niveles. En el segmento inicial de longitud $J'$ la densidad de $Y$ respecto del movimiento de deriva $\mu=(Y(i+q)-Y_-)/(2q)$ es
$$
 \frac{\phi_{2q-J'}(Y(i+q)-Y(i-q+J')-\mu(2q-J'))}{\phi_{2q}(0)}
 \le \sqrt{2q/(2q-J')},
$$
con $\phi_l$ de varianza $4l$. Basta $q_0>4J'$ y $q_0\gg D_1^2$ para usar el argumento de pares de §2. Se procede desde la derecha para la otra lista. El fallo para un nivel dado es unión de clases del umbral, así que su integral signada se cobra con (4). Para posiciones candidatas $u,v$ fijas, (12) falla con probabilidad arbitrariamente pequeña por las colas gaussianas y (8), antes de exigir celdas libres. Esta restricción es independiente del nivel para cada elección. El costo de retirar los términos fallidos usa (4) sobre las clases que dan esa elección y los cortes de (11). Hay a lo sumo $(J')^2$ elecciones.

Fijados el nivel y una elección, sólo se revelan los puentes fuera de $(u,v)$ y sus puntas. El requisito de que no haya libres antes de $u$ en la primera lista ni después de $v$ en la última es exterior. La libertad de $[u,u+1]$ y $[v-1,v]$ queda dentro del ensayo. Cuando se cumple, toda serie que atraviese un extremo original de $I_q$ por ese lado pertenece enteramente al exterior del nuevo intervalo, salvo la posible punta compartida. Sus probabilidades internas y restricciones de mínimo son factores exteriores de módulo $\le1$. La definición de $\mathcal D_i$ basta para esta factorización aun si (3) falla.

Si las dos puntas de $X$ son no negativas, en el interior se obtiene [34, §3] con
$$
 T=v-u,\quad n=i-u,\quad a=X(u),\quad b'=X(v),\quad w=W(v)-W(u).
$$
Con una punta negativa el ensayo vale cero. Por invariancia las restricciones tienen las leyes de [34], y $(1+l)^p\le e^{pl}$. Las dos celdas libres son parte del evento cuya media se estima. Se tiene $3q/2\le T\le2q$, $n,T-n\ge3q/4$, de modo que sirve $\gamma=1/3$. Por (12),
$$
 |a-b'|+|w|\le D_3\sqrt q\le T/2
$$
si $q_0\gg D_3^2$. Se aplican [34, (6)–(7)] con pérdida sólo polilogarítmica. El costo $Kdq^{-5/2}$ por nivel se integra en longitud $\le2D_2\sqrt q$ y se suman las elecciones para obtener (10). Fubini vale por el intervalo acotado y el módulo $\le1$ de cada producto. El orden de elección es consistente. Tras fijar la precisión y las oscilaciones se fijan $J,D_0,D_1$, después $D_2,D_3,J'$ y finalmente $q_0$ entero polilogarítmico suficientemente grande.

## 6. Suma, objeción de muestreo y alcance

El precio determinista por marca de (4) es $\le KdN^{2p+2}$. Aun sumado en todas las marcas, el evento (1) cuesta $\le KdN^{2p+4-A}$ al omitir las celdas enteramente contenidas en el margen, por (5) y $\delta<1$. La excepción de (3) se paga con la misma suma y con $d(1+|I|)^p$ para la prueba completa. Los otros fallos arbitrarios se pueden pedir con potencia $>30+4p$ tras las uniones polinómicas. Los cortes de §5 cuestan entonces $\le dN^{-6}$ por radio y marca, absorbibles en (10). El error de quitar los pisos admite el mismo margen. Ninguna excepción requiere una relación entre $d$ y $N$.

Para el aporte de $S_q$ se integra primero la media condicional de §3, usando (10), contra la medida exterior restringida a $S_q$ de masa (9). Resulta $K d q^{-2}q^2/N^4$ salvo los errores controlados. Se suma en $O(\log N)$ radios y $\le KN^2$ posiciones, añadiendo el caso sin selección. Se obtiene (2). Si falta (1) se justifica la suma interior especificada en [35, §1].

**Precisión sobre entradas aleatorias.** La frase «condicionados de antemano» debe incluir que el núcleo mantiene la ley $P$ o $Q$ después de fijar las entradas y los ambientes. En general bastan las hipótesis sobre las leyes condicionales correspondientes, con los mismos controles. La mera independencia del núcleo respecto de los ambientes brownianos, si se admitieran acoplamientos distintos con las entradas, no justificaría la primera factorización de §2 de [35].

Para verlo, partamos de cualquier par determinista admisible y escribamos $Y_0$ para su suma. Sea $\Pi$ un proceso de Poisson homogéneo de intensidad positiva independiente de los ambientes. Tomemos $D(x,x)=\epsilon\mathbf1_{\{x\in\Pi\}}$, $0<\epsilon\le\delta/8$, con el resto prohibido. Esta ley es estacionaria y tiene restricciones independientes en intervalos separados. Sean $P=Q$ esta misma ley, de modo que $d=0$ y las dos anulaciones valen. Pongamos $E=\{\Pi\cap I\ne\varnothing\}$, $p_E=\Pr(E)\in(0,1)$. Si se permitiera cambiar el acoplamiento, se podría elevar una entrada en $\mathbf1_E$ en el experimento $Q$ y en una Bernoulli independiente de parámetro $p_E$ en el experimento $P$. Las entradas tendrían igual ley, independiente de los ambientes, y (1) se conservaría por traslación vertical.

Sea $Z=\sup_{x\in I}(Y_0(x)+D(x,x))$ y $M=\max_IY_0$. En $E^c$ vale $Z=M$, mientras en $E$ se tiene $Z\ge M$ con probabilidad positiva de desigualdad estricta por continuidad de $Y_0$ y la posibilidad de un punto en $\{Y_0>M-\epsilon\}$. Para $\psi_b(z)=(z+1-b)_+-(z-b)_+$ la diferencia de las dos pruebas sería
$$
 p_E(1-p_E)\,\mathbb E[\psi_b(Z)-\psi_b(M)\mid E].
$$
Es no negativa y al integrar en $b\in\mathbb R$ da $p_E(1-p_E)\mathbb E[Z-M\mid E]>0$. Contradiría (2) para algún $b$. Este ejemplo queda excluido con la lectura condicional usada en el dictamen.

La prueba trata una inserción recortada y dos caras de la misma escala en las unidades de [35]. Quedan como hipótesis el ajuste, el margen para la prueba total y las estimaciones de distancia de las restricciones. El resultado no traslada por sí solo a OSBD la pérdida relativa $d$ al recortar y no modifica los exponentes de la ley puntual ni del campo.
