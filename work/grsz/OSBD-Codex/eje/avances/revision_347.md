# Revisión independiente de [347] · Disjunción y soporte exterior

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [347, §§1–3](347_tres_potencias_de_la_disjuncion_sin_leer_los_exteriores.md), SHA-256 `a2526898fcd974fc32b410ab1e9cea7f843ee1d297ac1753d1085880e57dfc9b`. Se justifican (1), (5) y (6) con sus orientaciones reflejadas. No encontré una brecha matemática. La cuenta es $3+2+2-2-2=3$. La salida móvil se trata después de fijar los dos puntos de malla y cuesta a lo sumo un polilogaritmo. En (6) se conserva la probabilidad del soporte salvo el error aditivo de potencia arbitraria.

## 1. Reducción a una brecha y a un único camino

Uso la ley de Poisson de tasa uno, la ventana de grado fijo, $r\ge\ell^c$, $\lambda\asymp\ell$, $s=s_r$, $w=w_r=s^2$ y $x=d/s\le\ell^{-\eta}$. Las celdas iniciales son deterministas. El corte incluye el lado del tiempo. Si un punto de una malla tiene que quedar dentro de la caja se puede recortar la última celda o extender los relojes a una ventana determinista mayor. Los sucesos de existencia se leen en la palabra finita con sus cortes, incluidos los huecos y los dos lados de cada marca.

Por sustitución, la restricción de cada testigo a cualquier parte tiene déficit $\le K_0 d$ frente al libre entre **sus propios cortes**. Para verificar (2), al invertir filas, tiempos y lados en las primeras $r$ filas, se leen dos salidas desde el mismo origen. El máximo de la suma de dos cadenas disjuntas es
$$
 V(a,y)+V(a',y)-\min_{a\le t\le a'}(V(t,y)-V_2(t,y)).
$$
En [08, §3] el bloque de letras mayores en la primera salida se añade a una sola de las dos cadenas. En sentido inverso un óptimo aumentado tiene que usar el bloque, cuyas copias se pueden concentrar en una sola cadena que termina sus letras ordinarias a más tardar allí. La pérdida de la suma de los dos libres es el mínimo de la primera brecha **sin** escalera por [07, §2]. La reflexión conserva las longitudes por Greene. El argumento vale incluso si ambas entradas coinciden. Comparar con las dos restricciones da el factor $2K_0d$ de (2).

El corte $t$ del mínimo puede ser ajeno a ambas cadenas. Para cada $a_i\in\{a,a'\}$, la desigualdad a usar es
$$
 V(a_i,u)+F_z(u)\le L(a_i,z)\le V(a_i,y)+F_z(y)+K_0d
 \qquad (a_i\le u\le z).
$$
Si $u\ge y$, se tiene $t\le a'\le y\le u$ y por cruce el incremento $V(t,u)-V(t,y)$ es a lo sumo el de $a'$. Si $t\le u\le y$, el orden $a\le t\le u\le y$ da la cota por el de $a$, válida incluso para $u<a'$. El intercambio de colas en un vértice de la rejilla de cortes preserva la suma sin error de una marca. Se toma el máximo sobre todo $[t,z]$. Esto prueba (3) con un único $K_0d$.

Para cada entrada la pendiente efectiva $\theta_i=(z-a_i)/(2r)$ satisface $r|\theta_i-\lambda|\le K w$. [08, (2)] se aplica a cada mitad con $r^{-1/3}\sqrt{\Lambda+K_0d/s}=o(1)$. Por tanto $y-a_i$ y $z-y$ están en $r\lambda+[-Kw,Kw]$. También $y-t$ está allí. Esto justifica simultáneamente el corredor de $y$ y los corredores de las dos caras.

En el redondeo por $d^2=o(w)$, [07, (MC3)] da para $V,V_2$ el cambio $\mu(\Delta y-\Delta t)+O(Kd)$ con $\mu=1+\lambda^{-1/2}$. Para $L$ da $-\mu\Delta t+O(Kd)$ y para $F_z$ da $-\mu\Delta y+O(Kd)$. Aquí se conservó el mismo $z$ y se usó en $L$ el corredor a altura $2r$. La inversión da la estimación en el extremo inicial. Una punta restante móvil se encierra entre dos anclas enteras usando monotonía de las longitudes individuales por inserción y reflexión. El error de los intervalos de longitud uno se cubre por el mismo módulo en la otra orientación, o redondeando primero las dos puntas a enteros y acotando las esquinas. Son uniones polinómicas en la ventana. Los términos lineales se anulan por separado en las dos líneas de (4). Se sumarán a lo sumo $K(w/d^2)^2=K x^{-4}$ pares, incluso si $I$ mide $K w$.

## 2. Dos ventanas del techo a salida fija

Sea $r'$ el número actual de filas de la segunda franja, $7r/8\le r'\le r$. Tomo $t_0,y_0,z$ deterministas con
$$
 y_0-t_0=r\lambda+O(Kw),\qquad z-y_0=r'\lambda+O(Kw).
$$
El segundo control también se deduce del primero y de $z-t_0=(r+r')\lambda+O(Kw)$. Ambas duraciones exceden $U=w/4$ por un factor que tiende a infinito. Por concatenación, (4) implica en $[y_0-U,y_0+U]$ el techo sobre $V(t_0,u)+F_z(u)$ de [347, §2].

Las filas de las dos caras son independientes. Revelo en cada una los datos de Gibbs de [08, §4], con las dos primeras líneas retenidas en la primera cara y una en la segunda, los pisos completos y las alturas en $y_0,y_0\pm U$. Sólo se revela el exterior de las ventanas en esos perfiles. En particular no se fija la trayectoria interior mediante los relojes originales. Mantengo de la regularidad sólo condiciones de puntas. Los tres incrementos, cada uno en el sentido creciente de su perfil físico, valen $\mu U+O(Ks)$ salvo fallo de potencia arbitraria por [07, (MC3)]. Si $U$ supera el dominio de un incremento de ese lema se subdivide un número acotado de veces, pues $\lambda/\ell$ permanece en un compacto y $r'\asymp r$. La brecha del centro ya forma parte de los datos revelados.

El techo con esas puntas es decreciente en las alturas físicas de $V,F_z$ y constante en $V_2$. Por asociación se quitan los pisos conservando el orden del primer par. Sólo entonces, en el sentido de $u$ creciente en cada mitad, se usan los tres puentes
$$
 V_2(t_0,u),\qquad V(t_0,u)+1,\qquad
 V(t_0,y_0)+F_z(y_0)+\lceil K_1d\rceil+3-F_z(u).
$$
El último se obtiene de un puente leído al revés cambiando su signo. El orden estricto es necesario para el techo. Si falla en una punta el ensayo es imposible. El diámetro central es $\le Kd$ por la primera línea de (4). Por las tres estimaciones de incrementos el otro diámetro es $\le Ks$ y cada desplazamiento cruzado vale $\mu U+O(Ks)\asymp U$. En particular el diámetro central no paga una potencia de $s$ por la escalera.

El cociente de [08, §4] divide por el orden de los dos inferiores ya impuesto. Con diámetros $D_0,D_1$ da $C(D_0D_1/U)^2\le K x^2$ aunque la punta cercana sea la final. Las dos mitades son independientes condicionalmente a los datos revelados, incluido el centro. Se cobra $Kx^4$ y al integrar se conserva la indicatriz de la brecha central. Por [113, (2)] con $n=r$, tiempo $y_0-t_0\ge r$ y escala $\sqrt{y_0-t_0}\,r^{-1/6}\asymp s$, la brecha estricta $\le K_1d+1$ cuesta $Kx^3$. Así se obtiene $Kx^7$ a cada salida fija. No se condicionó la ley marginal de la brecha a una elección de $z$ ni a la regularidad interior.

## 3. Recorte del único extremo pendiente

Fijo $D_0'=\lceil\Lambda\rceil$, $b=\lfloor r/(16D_0')\rfloor$ y $\delta=\Lambda^{-B_0}$. Se tiene $b\ge\ell^{c/2}$ para $\ell$ grande y $r'=r-jb\ge15r/16$ para $0\le j\le D_0'$. La segunda línea de (4) equivale a disponer de una testigo que cruza en $y_0$ y tiene el presupuesto $K_1d$. Se la elige óptima en cada lado de ese corte. Los recortes dejan intactas las primeras $r$ filas y todo encuentro en las últimas $b$ filas ocurre después de la frontera del corte.

* Si la testigo encuentra en ese borde a la canónica desde $t_0$ hacia un vértice de la pieza terminal, se sustituye en la canónica todo el prefijo hasta el encuentro. El prefijo de la testigo pierde a lo sumo $K_1d$ contra cualquier otro hasta ese punto, pues una mejora mayor mejoraría la testigo completa en más de su déficit. El camino híbrido aún pasa por $y_0$, luego prueba (4) al vértice con el mismo presupuesto. El contacto es en la rejilla de cortes, distinguiendo los dos lados de una marca. Si ocurre dentro de una fila, al partir su intervalo la suma de las dos cuentas es exactamente la original.
* Sin encuentro, recorriendo hacia atrás las filas del borde, los intervalos horizontales de la testigo permanecen estrictamente entre los de ambos flancos. Parten en ese orden en la salida y un cambio lo rompería en un vértice común. Así tampoco se tocan los flancos. Las tres restricciones son óptimas entre sus propios cortes y disjuntas en marcas. Al retirar el borde, la testigo conserva el cruce y su déficit por sustitución. La primera desigualdad de (4) no cambia. Se puede volver a optimizar a cada lado del cruce.

Para una pieza de centro $v$ y ancho $\le\delta w_b$ en altura actual $n'=r+r'$, los tres cortes antes del borde caen en una ventana determinista de radio $K w_b$ en torno a
$$
                 u_*=(1-b/n')v+(b/n')t_0 .
$$
Basta [08, (2)] para las dos canónicas y el orden anterior. Si $E$ es el desvío del centro de la celda actual respecto de $t_0+n'\lambda$, se tiene
$$
 v-u_*=b\lambda+O((b/n')(|E|+Cw)),\qquad
 E_{\rm siguiente}=(1-b/n')E+O(w+Kw_b).
$$
Por $bw/n'\lesssim w_b$ y la profundidad $O(\Lambda)$, los errores de la primera y la segunda relación quedan acotados respectivamente por $K w_b$ y $K w$, con grados independientes de $B_0$. Esto conserva también el control de $z-y_0$ respecto de la altura **restante** por $\lambda$.

Invertidos filas, tiempos y lados, la pieza es la entrada del ensayo [07, (B3)] en las $b$ filas retiradas. Sus escalas $W,S$ son comparables con $w_b,s_b$, por lo que se permite ajustar $\delta$ por una constante y aumentar un grado el límite inferior logarítmico del lema. El precio es $K\delta^{9/8}+O_A(\ell^{-A})$. Se conserva sólo la existencia entre esas ventanas deterministas y se retira la condición de localización. El nuevo extremo del camino restante puede ser aleatorio, pero se pide únicamente que exista en una de las $K$ celdas que cubren la ventana. Así los dos sucesos ampliados se leen en filas disjuntas. Esto incluye el caso de un corte colocado junto a una marca de la franja eliminada, pues la prueba restante admite cualquier corte en la celda.

Hay $O((w/w_b)/\delta)\le K/\delta$ piezas en un solo extremo. Para el supremo $F_j$ de probabilidades de (4) a esa altura y con esas celdas, la cuenta da
$$
 F_j\le K_{B_0} x^7+K\delta^{1/8}F_{j+1}+O_A(\ell^{-A}).
$$
El grado del segundo $K$ se fija antes de $B_0$ por [07, (B3)] y por la cuenta de desplazamientos. Se elige $B_0$ para tener factor $\le\Lambda^{-2}$. El resto terminal se acota por $\Lambda^{-2D_0'}$, ya que $F_{D_0'}\le1$. Es menor que cualquier potencia inversa de $\ell$. El error de los demás pasos se absorbe eligiendo el exponente de excepción suficientemente grande, pues $1/x$ está acotado por un polinomio fijo. Queda (5), y la unión en los pares de malla da (1).

## 4. Ley de la raíz y soporte del test

La raíz y la banda son deterministas y la entrada es interior a escala $M$. Puedo completar las dos testigos a partir del corte común con el mismo óptimo de la cola, manteniendo la disjunción ya exigida. Se obtiene una única salida $z$ de las $2r$ filas. Para las dos entradas $a_i$, [08, (2)] en la raíz da a la vez
$$
 |y-a_i-r\lambda|\le K w,\qquad |z-a_i-2r\lambda|\le K w .
$$
La primera cota controla la distancia entre entradas y la segunda localiza la salida. La disjunción de las primeras $r$ filas se conserva en los relojes originales.

Al cambiar las $2r$ filas por una copia independiente, llamo $\widetilde L,L$ a los dos libres de raíz. Los extremos en la banda de la antigua testigo y los del nuevo óptimo tienen duraciones comparables con $2r\ell$ fuera de la excepción de [08, (2)]. Para los mismos dos cortes en ambas realizaciones, [113, (1), (10)] con pendiente efectiva, redondeo a enteros y unión polinómica dan diferencia de libres locales $\le K s$. Los centros $v+2\sqrt{2rv}$ a duración $v$ coinciden exactamente. Al pasar el nuevo óptimo a los relojes anteriores se obtiene $\widetilde L\le L+K s$. Al pasar una testigo anterior a la copia con sus cortes intactos se alcanza peso $\ge L-K_0d-K s$. Por tanto el presupuesto nuevo $K's$ basta. Sólo se necesita localizar una entrada en la copia.

Elijo $0<\rho<\min(2c'/3,\epsilon/2)$. Para el ancho $l=w\ell^\rho$ se tiene $l/w_M\le\ell^{\rho-2c'/3}$ y $K's/\sqrt l\le\ell^{-\rho/3}$. [119, (3)] se aplica a la entrada. Con orden de momento $p>A/\rho$ la probabilidad de más de $\ell^\rho$ celdas relevantes es $O_A(\ell^{-A})$. Trunco la lista en la copia, subdivido cada celda en $O(\ell^\rho)$ piezas y amplío cada una para contener las dos entradas a distancia $\le K w$. El cálculo de §§1–3 admite esta ampliación de la entrada porque el recorte empieza con $t_0$ ya fijo. Para la salida única basta cubrir su ventana por $K$ celdas de ancho $w$. Hay a lo sumo $K\ell^{2\rho}$ ensayos.

Sea $\mathcal G$ la información de los relojes exteriores, la copia privada y los auxiliares independientes. La lista truncada y $Y$ son $\mathcal G$-medibles. Tras pagar **fuera del condicionamiento** las excepciones de la ley conjunta, el ensayo en los relojes privados originales tiene, para cada par de la lista, probabilidad condicional $\le K x^3$ por (1) e independencia. Por unión e integración,
$$
 \Pr(\mathcal P\cap Y)\le K\ell^{2\rho}x^3\Pr(Y)+O_A(\ell^{-A}).
$$
La holgura $\epsilon-2\rho>0$ absorbe los polilogaritmos. La reflexión conserva la ley y la sigma-álgebra exterior correspondiente. Esto prueba (6) en ambos sentidos.

Para utilizar la cota en la situación de [249, §2] el soporte debe poder leerse fuera de las **dos** franjas en la ley a la que se aplica (6). El error aditivo queda fuera del factor $\Pr(Y)$. Dividir por una probabilidad arbitrariamente pequeña de soporte no daría un control condicional uniforme. La estimación de una medida de pivote exige además el traslado a esa ley, paso que [347] no presupone ni necesita para su enunciado.

## 5. Insumos cotejados

Indico los primeros dieciséis dígitos SHA-256 de cada texto. Los resultados de las notas anteriores se toman en los rangos señalados.

* [02, §§1–2](02_induccion_cajas.md) `c96ff8c783388a64`, rejilla de cortes y recorte.
* [07, §§1–2 y 5](07_tres_brazos.md) `8ccef29692a96d46`, (MC3), bloque artificial y (B3) con grado independiente de la subdivisión.
* [08, §§2–4](08_geometria_minima.md) `e290b22afb1755c4`, duración, suma disjunta de dos caminos y cociente de puentes.
* [113, (1), (2), (10)](113_colas_de_charlier_por_el_semigrupo.md) `46a233703d175e83`, brecha puntual y colas del libre.
* [119, §§1 y 3](119_anticoncentracion_con_testigo_de_un_solo_lado.md) `7841aac02710d3de`, partición determinista y todos los momentos.
* [130, §§2 y 5](130_dos_cadenas_disjuntas_con_una_salida_comun.md) `89ff194cf1a01285`, cuadrangular y cálculo del techo interior. La cuarta potencia de [130, (1)] no se usó como premisa.
* [136, §2](136_precio_de_dos_omisiones_en_la_malla.md) `5cefd1c4237c5d20`, traslados en ambos sentidos entre el original y la copia.
* [249, §§1–2](249_test_exterior_de_soporte_pequeno.md) `ddaf3d3136cedcc1`, alcance del soporte para el uso propuesto.
* [341, §§1 y 3](341_cruces_canonicos_exactos_y_omisiones_con_extremos_moviles.md) `a312217bfff95b6e`, flancos y selección de celdas. Aquí se usa sólo el extremo de salida.
