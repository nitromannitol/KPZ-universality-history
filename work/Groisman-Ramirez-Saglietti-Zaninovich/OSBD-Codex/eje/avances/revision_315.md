# Revisión independiente de [315] · Coronas y controles laterales

**15 de diciembre de 2026 UTC. Dictamen favorable bajo [313] y [314].** Revisé [315](315_controles_en_coronas_y_ventanas_laterales.md), SHA-256 b4788655da85b2b37577dc7e684fec20729451848e71dad614b90568ded8a280. Se sostienen (1)–(4) y el presupuesto de excepciones en la ley ordinaria. No encontré una brecha. Verifiqué los cambios respecto de d1e87fe4beb1169e. En §3 la longitud $\ell_m$ ya se distingue del umbral fijo $L_0$. En §5 se precisan el uso de puentes sin interpolar en el ensayo lateral, la ampliación de la caja y la medibilidad conjunta de las listas.

El evento de probabilidad $1-O(n^{-H})$ sirve para cada centro de la lista determinista de cardinal $\le n^{A_0}$. Los hasta $\epsilon N$ índices excepcionales pueden depender del centro. Los parámetros $M,n$ superan umbrales según los órdenes fijos necesarios, sin restricción superior de uno en función del otro.

## 1. Insumos y versiones

Tomé como hipótesis [313, §1](313_conexiones_desde_cualquiera_de_las_puntas.md), 30c2058adeddd99b, con un control medible en cada losa por separado, y [314, (1)](314_la_porcion_del_pasado_que_detecta_un_fallo.md), 02d39a8a2efe1004, con sucesos de cobertura que sólo usan los relojes en el intervalo indicado allí. Cotejé el reloj de [285, §2](285_escala_movible_y_curvatura_hasta_radios_superpolinomicos.md), 4357eff51d482a00, las unidades y exponentes de [307, §1](307_exceso_de_tramos_y_cola_derecha_uniformes.md), 06e004084e229077, y los alcances de [288, §§1,3–4](288_compacidad_del_campo_con_escala_de_radio_finito.md), 3b68188679ed1aad, [306, §1](306_del_punto_marcado_a_la_ley_ordinaria_y_regreso.md), 0694ac8c487c7e4c, y [310, §§1–2](310_estabilidad_entre_dos_listas_en_un_corte.md), d9a164c0f2383a2e.

**Cotejo puntual de [313].** La adición final en su §3 recoge la precisión de [su revisión, §4](revision_313.md), b693a16eb6ba1243, para la medibilidad de (3). Incluye los bordes de celda y duración, separa intervalos abiertos, caras y extremos del bloque, fija las listas por pieza y reduce el exceso sobre un umbral a desigualdades afines. Agotar las estrictas por márgenes cerrados, minimizar la violación por densidad numerable en el cuadrado compacto y pasar a franjas crecientes por estabilización cubre incluso una pareja admisible aislada de épocas irracionales. La aproximación lateral directa queda reservada a las consultas sin esas restricciones. No se reabre aquí el resto de esa auditoría.

Coinciden las huellas de [41, líneas 3–110](../../avances/auditoria_kpz/prueba/41_coronas.md), 37a6de390ae7ee37, y [su segunda lectura, §§2–3](../../avances/auditoria_kpz/lecturas/coronas.md), 9590ef00c149b581, consultadas en sólo lectura. Recalculé la suma con el exponente $1/4$ de [313] y las duraciones reducidas. El premio $Z$ y el perfil $h$ se miden en unidades de altura física $M$ antes de dividir por $B$. La velocidad en el marco es uno. El argumento no condiciona en una separación ni en la ley de un punto marcado.

## 2. Conteo temporal

Fijado el centro, las dos coronas de índice $k$ tienen duración $2^k$. Se agrega la pieza central de duración dos a $k=0$. Se cubre hasta distancia $4S$ inclusive al usar $k\le j_1+1$. Se toma un mismo $W_k$ para todas las cajas que consultan ese índice. Los relojes de las piezas de diferentes índices son independientes, pues las fronteras son deterministas y casi seguramente carecen de marcas. La medibilidad interna de [313] es esencial. No se necesita independencia entre cajas ni entre centros.

Cuando falla (3) por $k$ se tiene
$$
  1\le j_1+2-k<(16/\theta)\log_2(W_k/L_0).
$$
De ahí la dominación del número de índices fallidos por la suma de las variables $Y_k$ de la línea 36. A parámetro $a>0$ y orden fijo $q>16a/\theta$, la diferencia $\mathbb E 2^{aY_k}-1$ se acota por $C_a L_0^{-q}\mathbb E W_k^q$ en virtud de la restricción $W_k>L_0$. Por ello el costo de más de $\epsilon N/3$ fallos es a lo sumo
$$
 2^{-a\epsilon N/3}(\sup_k\mathbb E 2^{aY_k})^{a_2N+2}.
$$
Se elige $a\epsilon/3>H+A_0+3$ y luego $L_0$ suficientemente grande. Se puede aumentarlo al tratar los fallos de la entrada.

## 3. Composición y descuento

Los tramos se parten en cortes fijos sin marcas. Los dos extremos variables del tramo total se toman en las caras indicadas. Para la conexión prescrita al comienzo se recorre la partición hacia adelante y para la prescrita al final se recorre hacia atrás. La simultaneidad de [313] permite escoger la fila siguiente al terminar el paso anterior. La suma $D_*$ de las oscilaciones completas en unidades $R$ domina a $D$ y controla el desplazamiento de cada punta interna desde la de referencia.

Escribo $\rho_k=B_{T_k}/B$, $\sigma_k=T_k/S$, $\delta_k=(1+s_k')/T_k$. Se cumple $\delta_k\le\min(2,\delta/\sigma_k)$. La oscilación $D_k$ del trozo en unidades $R$ es $D_k/\rho_k^2$ en sus unidades propias. Tras multiplicar por $\rho_k$, la parte positiva queda acotada por
$$
 C L_0(1+|x|/R+D_*)^\xi
       \sigma_k^{-\theta/16}\rho_k^{1-2\xi}
                           \min(1,\delta/\sigma_k)^{1/4}.
$$
Para $\sigma_k\le1$ se usa $\rho_k\le C\sigma_k^\theta$, y para $1\le\sigma_k\le2$ basta comparabilidad. La pieza central excepcional cambia sólo una constante. Queda la suma diádica con exponente
$$
 e=\theta(1-2\xi-1/16)=71/250>1/4>\theta/2 .
$$
La parte $\sigma_k\le\delta$ cuesta $O(\delta^e)$ y la otra $O(\delta^{1/4})$ porque $e-1/4>0$. La multiplicidad por escala es acotada y $\delta\le9$. Por tanto el costo es $O(\delta^{\theta/2})$.

Con ambos signos de $Z$ el descuento tiene coeficiente
$$
 \kappa\rho_k^{-1}\delta_k^{-\theta}
    \ge c\sigma_k^{-\theta}(\delta/\sigma_k)^{-\theta}
    =c\delta^{-\theta}.
$$
Aquí $\kappa$ en el coeficiente denota la constante positiva de [313]. La suma conserva este factor en $D_*$. El término $C L_0\delta^{\theta/2}D_*^\xi$ se absorbe dejando la mitad del descuento y $C_{L_0}\delta^{\theta/2}$, pues $\delta^{-3\theta/2}\ge9^{-3\theta/2}$ y $\xi<1$. La aditividad vale para $Z$ y $-Z$. Se obtiene (1) con las dos versiones de existencia, incluso para una consulta de duración cero entre las caras permitidas por [313].

## 4. Cobertura espacial

En $t_0$ la fila del ancla está a lo sumo a media fila del eje. Para la primera ventana que contiene una fila de posición $x$ se tiene $2^m\le C(1+|x|/R)$. Las longitudes $\ell_m=4\cdot2^mR$ se pueden entender como longitudes de intervalos reales intersectados con la red. Redondear cuesta sólo constantes. El umbral de [314] es $b\sqrt{\ell_m}=2L_0 B 2^{3m/4}$. Esto da (2) en el corte en ausencia de los sucesos de cobertura.

Como $S\ge n^{a_1}$, para $n$ grande el reloj ya es exacto en $B=B_S$. Su inversa en $\sqrt{\ell_m}=2\cdot2^{m/2} B$ cumple por [307, (1)]
$$
 t_p(\sqrt{\ell_m})/S\le C\,2^{m/(2\theta)}.
$$
El tiempo de consulta de [314] es $2s_k$, con $b^2=L_0^2 2^{m/2}$. Resulta el exponente $1/2+1/(2\theta)=33/16$ de la línea 60. Eligiendo $C'$ fijo grande, el evento unido por $j_1,l$ sólo consulta edades desde $u_0$ en
$$
 [4\cdot2^{j_1},\,4\cdot2^{j_1+l+1}).
$$
Así dos intervalos enteros disjuntos implican independencia de los eventos unidos completos. Dentro de cada unión hay a lo sumo $C(l+1)^2$ posibilidades. Como $l+1\le C''(1+k+\log_2 L_0+m/4)$, tomar el orden inicial mayor que $C''(q+3)$ en [314] absorbe la multiplicidad y da $C_q' 2^{-q(l+1)}$ uniformemente en $L_0\ge1$.

La familia inicial tiene un testigo por índice fallido y es finita aun si las longitudes posibles no están acotadas. Un intervalo elegido por longitud máxima cubre, al triplicarse, a todos los que toca y elimina. Con cardinal $l+1$ cubre a lo sumo $3(l+1)$ enteros. Si los índices exceden $\epsilon N/3$, la suma de cardinales seleccionados excede $\epsilon N/9$. Se vuelve a las familias **deterministas** disjuntas para multiplicar probabilidades. Después se libera la disjunción sólo en la suma numérica, dejando a lo sumo una longitud por inicio. Se obtiene
$$
 2^{-a\epsilon N/9}
 \left(1+\sum_{l\ge\log_2 L_0} C_q'2^{-(q-a)(l+1)}\right)^{1+a_2N}.
$$
Basta $a\epsilon/9>H+A_0+3$, luego $q>a+1$ y finalmente $L_0$ grande. Los órdenes fijos se eligen antes de los umbrales de $M,n$. No se multiplican probabilidades de oscilaciones del equilibrio en cortes distintos.

Para propagar a una posición final $x$ se usa $|x_{\rm inicial}|/R\le |x|/R+D$. Para la cota superior se usa (1) en cada candidato del máximo. Para la inferior, la conexión prescrita al final satisface $-Z/B\le C(1+|x|/R)^\xi-cD$. Así en las dos estimaciones el costo variable queda dominado por $C D^{3/4}-cD$, de supremo finito. El ancla es la misma durante toda la caja. Se suman los errores espaciales y temporales y la unión sobre los centros cuesta a lo sumo $n^{A_0}$.

## 5. Ensayos laterales y déficit

En cada clase con $2^{l_0}>D_0/d$ las ventanas están disjuntas. Para datos de pasado, entre índices prefijados se elimina por la torre el último ensayo en **tiempo físico**, pues todos los anteriores se conocen al comienzo de éste. Para datos de futuro se elimina el primero en tiempo físico, dado que los demás se conocen desde su final. Del lado negativo el orden físico de las escalas es inverso al de sus índices. En las dos direcciones se obtiene $p^m$. La unión por clases y subconjuntos da el costo de la línea 88. Basta, por ejemplo, $(\epsilon'/l_0)\log_2(1/p)>a_2+H+A_0+3$ por grupo, con la tolerancia dividida entre los grupos fijos. Se exigen las dos partes de cada condición de filtración. Sin medibilidad al final en el caso directo se podría repetir un mismo ensayo de probabilidad $p$ posterior a todas las ventanas.

El déficit es no negativo por composición en el perfil centrado y se suma exactamente al cortar. Para una punta en compacto y déficit $\le AB$, (2) da un piso $Z/B\ge -C_A-C'(1+D)^{3/4}$. La cota (1) con esa punta acota $D$ por una constante. Cada subtramo tiene entonces las dos puntas en compacto y déficit $\le AB$, luego $Z/B\ge-C_A$ allí. Aplicar (1) al subtramo da (4). La constante depende también del compacto inicial.

Para el módulo de las alturas se usa un corte previo del mismo lado, ampliando la caja si hace falta. Las separaciones temporales de los puentes, divididas por $S$, están acotadas y separadas de cero. Por (4) aplicado con déficit cero basta un mismo compacto determinista de orígenes en toda la ventana. En [288] la distancia espacial normalizada es $|i-i'|/(2R)$ a tiempos iguales. El ajuste de la interpolación en una ampliación compacta y el error uniforme de (2) de esa nota, más el fallo de acceso, dan el módulo solicitado. Las caras se obtienen por límites con filas fijas. El ensayo se formula sobre los puentes crudos confinados en tiempo al intervalo lateral. Para acotar su ley se permite usar interpolaciones que consulten más relojes. El módulo del máximo se acota por el supremo de las diferencias con la misma entrada por cada origen.

En [310] ambas listas se fijan conjuntamente al condicionar en el lado correcto. Las diferencias del equilibrio reancladas al inicio se leen en el pasado por [306, §1]. En lectura inversa se usan las listas del futuro a partir del corte tardío. La reducción a soporte acotado conserva la elección inferior siempre que se retenga su origen. La localización se usa en la intersección final, sin condicionar en ella para aplicar [310].

Una ampliación fija y todos los factores de escala de un compacto positivo caben en una caja de índice desplazado por una constante común. Por [307, (1)] cambian sólo factores acotados en $B,R,\delta$. Si se requiere un ancla en el nuevo corte, su diferencia respecto de la anterior se controla por (2). Para los controles de caja se obtiene simultaneidad en esos factores. Para los ensayos adicionales debe pagarse el costo condicional de la prueba conjunta efectivamente pedida. Una cota por cada factor aislado no autoriza elegir el factor analizando los relojes del intervalo.
