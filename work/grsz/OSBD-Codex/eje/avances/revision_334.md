# Revisión independiente de [334] · Tres semillas y bandas aleatorias

**15 de diciembre de 2026. Dictamen favorable** para [334](334_tres_semillas_y_bandas_aleatorias_para_los_dos_centros.md), SHA-256 abreviado a6910e4d48225d70. No encontré una implicación inválida en (1)–(7) ni en el traslado final a los tres campos. La insesgadez condicional exacta corresponde a la aleatorización ideal de la banda. El cálculo por bits finitos conserva los órdenes asintóticos. Ninguno de esos órdenes proporciona por sí mismo intervalos efectivos a tamaño fijo.

Tomé como insumos [333, (1)–(2)](333_restriccion_a_una_franja_de_ancho_transversal_con_momentos.md) 6984ad2c5078a429 y [326, §§1–2](326_osbd_hasta_el_eje_sin_restriccion_de_crecimiento.md) 4381f4a96a32cd89. Cotejé la reflexión y los momentos del paisaje en [291, §2](291_tres_cartas_y_tracy_widom_en_un_regimen_superpolinomico.md) 7986eed44eba5379, los apoyos en [267, §2](267_martingala_inversa_y_certificado_de_la_forma.md) 751f46097f96af2e y [325, (9)](325_varianza_y_curvatura_con_errores_sumables_hasta_radio_cero.md) 9c3bed007210d13f, y la construcción de la palabra en [331, §§1–2](331_muestreo_de_la_lista_afin_con_un_numero_finito_de_bits.md) 32518826d66a21f0. Para la transferencia comparé [330, §4](330_inversion_de_una_sola_lista_con_probabilidad_de_error_prefijada.md) 7c8acf25d9961ddd y [332, §4](332_el_sesgo_afin_depende_del_numero_efectivo_de_filas.md) 80c9c3dfcf17c8d9. Estas dos últimas notas sirven para los factores del cambio de centro. Las estimaciones de [334] no dependen de los experimentos afines ni se emplean para demostrar [326].

## 1. Signos, avances y dos cancelaciones

En [326, (4)] tomé $K=m$, razón $\lambda$, tiempos macroscópicos $0,1$ y abscisas $-eh/(2m^{2/3}),0$. Las filas son exactamente $-eh,m$, por lo que el centro es $m\lambda b_\lambda+(m+eh)c_\lambda=mg(\lambda)+ehc_\lambda$. Hay $m+eh$ avances, aunque se incluyan ambas filas extremas. La reflexión da el límite con abscisa inicial $e$. Los tres puntos permanecen en un compacto fijo. Con piso previo al centrado, [326, (5)] y la continuidad dominada por el supremo del paisaje dan convergencia conjunta en el acoplamiento en cada norma fija, y por Hölder también de los momentos mixtos.

Al dividir el contraste de las dos semillas por $2h$, el término determinista es $c_\lambda$. Queda exactamente
$$
 \sqrt\lambda\,m^{1/3}(B_m-b_\lambda)
   =m^{-1/3}Z_0-\frac{m^{2/3}}{2h}(Z_1-Z_{-1}).
$$
El coeficiente del contraste tiende a $1/4$ en valor absoluto. La simetría iguala las medias límite de sus dos términos, aun con su desplazamiento parabólico común. Para $A_m$ la parte de esperanza en unidades de $\sqrt\ell\,m^{-2/3}$ es la diferencia de las medias de $Z_0$ de los dos tamaños, cada una multiplicada por su propio $\sqrt{\lambda/\ell}$, dividida por tres. En efecto $4\cdot8^{-2/3}=1$. Basta la igualdad de los límites de las medias. Para las normas se aplica la desigualdad triangular sin exigir independencia entre tamaños.

Para $n=m,8m$ el redondeo se hace con $t_n=\lceil n\ell\rceil$ por separado. El desplazamiento de $g$ cuesta $O(1/n)$ y el de $b$ cuesta $O(\ell^{-3/2}/n)$ por las cotas de apoyo y curvatura citadas. Sus cocientes respectivos son $O(\ell^{-1/2}n^{-1/3})$ y $O(\ell^{-1}n^{-2/3})$. Esto da (3) en todo límite conjunto determinista.

## 2. Regiones, relojes y listas

En [333] se puede usar $D=3,\ \delta=1/2,\ u=2^k$ con razón $\lambda$. En cada bloque, incluso en sus extremos, $|v-j|\le2$. La desigualdad $(3+2^k)m^{2/3}+2\le w_k-1$ cubre el borde asimétrico de filas y vale en ambos bloques incidentes a un corte. En el nivel superior se conserva $[-h,m]$ en todo instante. Todo camino de esas semillas al destino permanece en ese intervalo por monotonía. Las bandas son anidadas, de modo que
$$
 0\le\Delta_e^k\le X_e-X_e^{k-1}.
$$
Se aplica (2) de [333] al nivel determinista $k-1$, absorbiendo $2^N$ en (5). La uniformidad en $u$ permite el tope creciente.

Dado el ambiente completo, cada peso $4^k{\bf1}_{\{L\ge k\}}$ tiene media uno, también en el último nivel, cuya masa es $4^{-k_*}$. Si $k_*=0$ no hay corrección. Para la diferencia con $X_e$, la suma de normas dividida por $M m^{1/3}$ queda acotada por $C_{r,N}\sum_{k\ge1}(1+4^k)2^{-kN}$ con $N>2$. Al pasar a $G_m$ se divide por $m$ y al contraste en $B_m$ por $2h\lambda$, lo que conserva ambas escalas. La esperanza se conserva exactamente antes de discretizar las longitudes. La ley límite de (4) se usó para las entradas irrestrictas.

Para comprobar la coincidencia de listas consideré primero una palabra ideal en la banda de nivel $L$, condicionando sólo en $L$. En el bloque $j$ una letra $z$ determina la fila física $a=j+w_L-1-z$. En el nivel $k$ se conserva si $i=z-(w_L-w_k)$ satisface $0\le i<2w_k$. Una marca accesible aumenta en uno el valor de su fila y transmite ese valor a $i+1$ si existe, tomando máximo con la opción de esperar en $a-1$. La fila exterior carece de esa opción de transmisión. Al retroceder de $j$ a $j-1$, una misma fila pasa del índice $i$ al índice $i-1$. Se pierde la entrada $0$ y se agrega al final una inaccesible. Esto equivale exactamente a intersectar las regiones en el corte, porque allí no hay saltos y la fila ocupada debe ser la misma a ambos lados. Se inicializa con cero sólo en el destino y se mantiene la inaccesibilidad hasta leer las semillas, antes de aplicar el piso. Así coinciden simultáneamente las listas filtradas con las que daría la restricción de los mismos relojes. Remuestrear una palabra independiente en cada nivel no justificaría (5).

Como control finito adicional confronté este barrido con la dinámica directa por semilla en tres bloques $j=0,1,2$, anchos $w_k=2,4$, inicios $-1,0,1$ y destino 3. Enumeré las 47.961 ternas de palabras del alfabeto de ocho filas de cada bloque con longitudes máximas $2,2,1$. En 4.156 casos las listas crudas de las semillas diferían entre los dos niveles. En todos coincidieron los dos sentidos del cálculo a cada nivel y el ancho mayor recuperó la dinámica irrestricta. También verifiqué por enumeración de pares de bits las colas de $L$ para los topes de 0 a 6. Estas comprobaciones sólo contrastan las convenciones finitas.

## 3. Costos y ley de bits

Para $k_*>0$ se tiene $w_{k_*}<2(m+h+2)$. Si $k_*=0$ basta $w<16m^{2/3}$. Luego $w_L=O(m)$ y $4^{k_*}=(w_{k_*}/w)^2=O(m^{2/3})$. El total condicional ideal tiene media $2w_Lt$. Contando todos los recorridos, la media es a lo sumo $2wt\sum_{k\ge0}(k+1)2^{-k}=8wt$. El costo adicional de los cortes es $O(mw_L)$ por la suma de anchos y su esperanza es $O(mw)$. También al añadir el tamaño $8m$ queda $O(\ell m^{5/3})$.

Los bloques ideales son independientes dado $L$ por incrementos en intervalos deterministas disjuntos. Dada la longitud de un bloque, sus letras en orden inverso son uniformes independientes por superposición. Las longitudes de los bloques temporales son $\lfloor\lambda\rfloor$ o $\lceil\lambda\rceil$. De ahí $c\ell m^{2/3}\le\mu_j\le C\ell m$. La tabla de [331] usa aquí sólo una media entera positiva y un alfabeto de cardinal potencia de dos. Como $\log^2(2+t)=O(t^{2/3})=O(\ell m^{2/3})$, su radio de recorte es $O(\mu_j)$ y sus pesos, sumas y productos tienen $O(\log^2(2+t))$ bits. Cada tabla requiere $O(\mu_j)$ operaciones enteras y $O(\log^2(2+t))$ bits aleatorios. El número de bits de cada letra es $O(1+\log m)$. La longitud consumida antes de cada nueva etapa es una parada acotada de la cinta, de modo que se mantiene la ley de bits frescos. Las cuentas para $h$ y $w$ se pueden hacer con comparaciones de cubos. Para la pareja se entienden suministrados ambos enteros $t_m,t_{8m}$.

Se acopla el mismo $L$, luego las longitudes por bloque y, en igualdad de éstas, exactamente las mismas letras. La probabilidad de discrepancia por tamaño es a lo sumo $m2^{-b_0-1}$ para el tamaño $m$. No se paga por cada nivel ni por cada semilla. En cualquier cinta el resultado ponderado tiene módulo a lo sumo $C4^{k_*}\sum_jY_j\le C\ell m^{8/3}$, donde $Y_j$ son las longitudes usadas. La misma cota vale en norma $2r$ para el ideal por el total Poisson condicional. Hölder da en unidades de $M m^{1/3}$ el error
$$
 C_r\sqrt\ell\,m^{7/3}(m2^{-b_0-1})^{1/(2r)}=o(t^{-A})
$$
para todo $A$ fijo, porque $m,\ell\le t$ y $b_0$ crece cuadráticamente en $\log t$. Esto conserva también los restos pequeños de las medias. El recorte $C\mu_j$ permite el mismo orden medio de trabajo y da $O(\ell m^2)$ letras generadas en el peor nivel. Recorrerlas en todos los niveles puede costar un factor logarítmico más. Completar la cinta a una cota determinista permite expresar las esperanzas como sumas racionales finitas, sin atribuir al cálculo de esas sumas el costo medio de una muestra.

## 4. Potencias y alcance para el campo

Para $\alpha=3q/2+3/4$ obtuve
$$
 \tfrac12-\tfrac23\alpha=-q,\qquad
 -\tfrac12-\tfrac13\alpha=-\tfrac34-\tfrac q2,\qquad
 1+\tfrac53\alpha=\tfrac94+\tfrac{5q}2.
$$
Así resultan (7) y el costo de una muestra. Si $\Delta g,\Delta b$ son los errores, hay que usar conjuntamente $\Delta c=\Delta g-\ell\Delta b$. En perfiles los factores de $\Delta g,\Delta b$ son $K(t-s),\widehat w(y-x)$. En visitas son $j-i,(v-u)-\ell(j-i)$. En la carta física son $j-i,T(t-s)-\ell(j-i)$ con los índices efectivos. Por tanto, aun con los márgenes de [326], el cambio normalizado uniforme en un compacto está dominado por una constante del compacto por
$$
 \frac{K^{2/3}}{\sqrt\ell}|\Delta g|+\sqrt\ell\,K^{1/3}|\Delta b|.
$$
Para la altura basta el primer término con $K=k$. Se conservan los tiempos nominales al aplicar las perturbaciones.

Con $m\asymp\ell^\alpha$ los dos términos son de órdenes $D=K^{2/3}\ell^{-q-1/2}$ y $\sqrt D$ en cada norma fija, con órdenes pequeños para las esperanzas deterministas. Si $K=T^{a_*+o(1)}$, el exponente de $D$ es $2a_*/3-(q+1/2)(1-a_*)+o(1)$, negativo en el rango estricto indicado. Las esperanzas admiten $D=O(1)$, equivalente a $K=O(\ell^\alpha)$ y en particular a $K=O(\ell^{9/2})$ para $q=5/2$. Interpreto la salvedad sobre una sola muestra en el borde como límite de la garantía obtenida. La primera línea de (3) allí sólo da acotación.

Para tamaños generales los órdenes son $(K/m)^{2/3}$ y $(K/m)^{1/3}$. Esto cubre una muestra si $m/K\to\infty$ y las medias si $m=\lceil K\rceil$. Para este último tamaño las copias mutuamente independientes dan, en potencia par $2l$, a lo sumo $l$ índices distintos en cada término no anulado de la suma centrada. El costo en norma del promedio es $O_l(R_K^{-1/2})$ más el sesgo $o(1)$, sin exigir tasa para éste. Basta escoger $2l\ge r$ fijo.

Se usa una pareja de centros común a todo el compacto. La independencia entre esa pareja y el campo es prescindible, conservando la ley conjunta de las copias requerida para promediar. El acoplamiento de [326] se extiende mediante la ley condicional de las cintas dados los relojes de cada índice. La cota uniforme del cambio de centro conserva las conclusiones en probabilidad y, con piso, en normas fijas, así como la interpolación por convexidad. No se requiere uniformidad al crecer el orden del momento ni se deduce una tasa para los sesgos pequeños.
