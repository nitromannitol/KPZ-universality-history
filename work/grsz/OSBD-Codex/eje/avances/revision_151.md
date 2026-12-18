# Revisión adversarial de [151] · Costos y relojes de los dos exteriores

**Dictamen favorable a (1)–(4).** Versión fe22fac5798d5dff de [151](151_costos_con_relojes_en_ambos_exteriores.md). Revisé los cambios a [132](132_influencia_de_una_fibra_espacial_en_los_relojes_lejanos.md), [133](133_correlacion_del_conteo_con_duracion_y_relojes_anteriores.md) y [134](134_duracion_del_sufijo_en_la_correlacion_con_el_peso.md) y el alcance de los insumos empleados. No encontré una brecha. Importan el índice $i-1$ en la expulsión de la palabra futura, la conservación de la orientación original de la canónica al cobrar cada disjunción y la distinción entre el fallo de un test exterior y los valores de los relojes sobre la fibra entera.

La ley es la de una raíz determinista de relojes de Poisson independientes de tasa uno. El resultado admite cualquier función medible acotada como en §1 del **par** de exteriores, incluso si los exteriores limitan exactamente con $J$. Equivale a acotar en primera media la esperanza condicional del residuo dados esos relojes, por elección del signo como test. No implica una cota uniforme para cada realización condicionada ni permite elegir el intervalo después de observar el ambiente.

## 1. Índices físicos de la inversión

En un tiempo ordinario $z$ y un pivote $h$, en cada lado de la fibra de [132, §1] están fijos los tiempos ordenados de las marcas, el tableau de registro y los renglones inferiores de inserción. Por inversión RSK de los dos tableaux inferiores quedan fijas las expulsiones con sus tiempos. La primera línea del alfabeto entero, como proceso temporal, también está fija. Los únicos terminales libres en índices físicos corresponden a $h+1,\ldots,h+n-1$. En el pasado se invierte desde $M$ hasta $g$ usando como último terminal necesario $A_{g-1}$, fijo pues $g-1\ge h+n$. En el futuro se invierte desde la fila física $1$ hasta $l$ con terminales de índice a lo sumo $l+1\le h$. Así sólo quedan por controlar el pasado de las primeras filas y el futuro de las últimas.

Para el segundo caso uso el corte $t$ tras $t$ símbolos en la lectura invertida de la palabra futura, de longitud $N$. Escribo $C_j(t)$ para el perfil desde la fila física $j$, $C_j=C_j(N)$ y $R_j$ para el contador de expulsiones de esa etiqueta física. De [124, (1)](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md) se obtiene
$$
 C_j(t)=\min\left\{
 C_j-R_{j-1}(N)+R_{j-1}(t),\quad
 \min_{u\ge t}\{C_{j-1}(u)-R_{j-1}(u)+R_{j-1}(t)\}
 \right\}.
$$
Iterando, llamo $L^R_{a\downarrow b}(t,u)$ al libre en las etiquetas $a,a-1,\ldots,b$ de las expulsiones, después de $t$ y hasta $u$. Entonces
$$
 C_g(t)=\min\left\{
 \min_{2\le i\le g}\{C_i-L^R_{g-1\downarrow i-1}(t,N)\},\quad
 \min_{u\ge t}\{C_1(u)-L^R_{g-1\downarrow1}(t,u)\}
 \right\}.
$$
La alternativa terminal en $i$ ya descontó la fila $i-1$. El caso $g=M$ queda incluido.

Como control de índice, para $M=g=4$ se pueden leer las palabras futuras $(1,1,4)$ y $(4,1,2)$, escritas en **orden temporal inverso con etiquetas físicas**. La primera longitud total en ambas sigue $1,2,2$ y la única expulsión es de etiqueta $1$ en el tercer instante. Los terminales $(C_1,C_2,C_3,C_4)$ son $(2,1,1,1)$ y $(2,2,1,1)$. En $t=1$ el perfil $C_4(t)$ vale respectivamente $0$ y $1$. El cero exige restar la expulsión de $1$ en la alternativa $i=2$. Es una comprobación determinista de la fórmula.

Si varían los relojes desde $g$, debe variar $C_g(\cdot)$ porque éste y los terminales y expulsiones fijos determinan esas filas. En un corte de diferencia, en la realización con menor valor del mínimo toda opción minimizante usa un terminal variable. En la otra, el valor de esa misma opción crece a lo sumo $2H_1$ por [132, (3)] y el mínimo crece. Así en cualquiera de las dos se tiene
$$
 \max_t\{C_g(t)+L^R_{g-1\downarrow i-1}(t,N)\}\ge C_i-2H_1.
$$
La brecha a la salida $i-1$ es a lo sumo $D+4H_1\le5H_1$ pues los índices $i-1,i$ están dentro de (3). La duplicación de [124, §3] y Greene dan dos cadenas, cada una de peso al menos $C_{i-1}-5H_1$. Sustituir las copias por tramos reales permite que compartan marcas en $g,\ldots,M$ y deja intacta la disjunción en $i-1,\ldots,g-1$.

En la realización ensayada, con $i=h+j$ y $1\le j<n$, [132, (6)] da
$$
 A_{i-2}+C_{i-1}\ge A_h+C_h+(j-2)D-(j-1)D-2H_1
 \ge L-1-D-2H_1.
$$
El índice $-1$ de (6) cubre $j=1$. Se pega el mismo prefijo libre hasta $i-2$, a tiempo $z$. Cada déficit queda por debajo de $10H_1$ y el corte común tras $i-2$ dista a lo sumo $2n+2$ filas de $h$. A su derecha hay $g-i+1\ge r-n+2$ filas de disjunción. Basta $r'=\lfloor r/2\rfloor$. Así se obtiene precisamente el suceso de [131, §2](131_salidas_proximas_y_marca_de_una_omision.md) en el ambiente ensayado. Para una falta de constancia en la parte (3) siempre se puede comparar este ambiente regular con otro de esa parte que difiera de él. La alternativa de comparación no necesita (6).

## 2. Selección y cobro de las fibras espaciales

La exigencia de constancia de ambos exteriores en (3) es verificable enumerando las alternativas de [132, (1)] con la información $\mathcal F_n$. Esta información sigue decreciendo en el radio. La ley uniforme en la fibra completa bajo la medida restringida al pivote persiste porque cada par de patrones compatible da una palabra por lado con los mismos tiempos y registros, y las restricciones del pivote sólo usan los terminales. En el mayor radio bueno, el test extendido desde cualquier alternativa de (3), con valor cero si faltan, es medible en $\mathcal F_n$ junto con la elección. La diferencia frente al test realizado se paga integrando la excepción de (6) contra la medida sin normalizar. Esto deja disponible la media de $W$ sobre la fibra entera.

Los fallos de paredes y de constancia anterior están cubiertos por [132, (8)]. El fallo nuevo queda cubierto por §1. Usando $n\le (r')^{2/3}\ell^{-\rho}$ todos dan la misma unión de lados en [131, (2)–(3)]. En Mecke se inserta después de retirar las excepciones de regularidad. Los testigos siguen disponibles ignorando la marca, con aumento de déficit a lo sumo uno y con el mismo lado del corte en ambos si la inserción es allí. Para el salto de predecesor $h$ y tamaño $j$, [05, §2](05_conteo_interior.md) da exactamente el pivote con $W_j=1$. Para $j=0$ hay a lo sumo $K\ell$ marcas ensayadas salvo excepción y el peso es $p^2$. Un salto positivo con ese predecesor es único. En $j=1$ el peso es $O(p)$ y en $j\ge2$ se conserva la exigencia de omisión canónica de $h+1$ en el ambiente con la marca. Por eso subsiste la última cota de [133, (2)] a $n_0$ polilogarítmico. En el regreso con test se cumple $l<h\le h+j\le h+n_0<g$ para todo salto truncado. El valor del test queda fijo.

Para comprobar el balance, en la fibra buena [05, §5] con los márgenes de [133, §3] da $|\mathbb E_n W|\le Kp^2/n$, pues $n\le h_I^{2/3}\le\ell$ absorbe el término $Kp^3$. Se puede aumentar la potencia de logaritmo de $n_0$ como allí. El último radio de la lista cuesta $K/(\ell n_*)$, cada radio menor cuesta $K n/(\ell (r')^{4/3})$ por el fallo a $2n$, y la ausencia de admisible cuesta $C_\alpha\ell^{-1+\alpha}(r')^{-4/3}$. Se eligen $\rho,\alpha>0$ pequeñas respecto de la potencia inferior de $r$ y de la pérdida permitida. El resultado por fila es $C_\epsilon\ell^{-1+\epsilon}r^{-2/3}$. El paso por los bordes del intervalo y el libre entre cortes de la misma canónica en [133, §4] cuesta en primera media $K(\ell^{-1}+p^2s_{h_I})\le K q_{h_I}r^{-2/3}$. El coeficiente de la duración en la suma de saltos es $p^2(1+1/D)=-p'$. Queda (2).

## 3. Relojes y fallos en las dos caras de la omisión

En este apartado $H,W$ designan radios temporales. En [04, §3](04_costos_y_omision.md) los datos $\mathcal D_H$ fijan expulsiones y terminales de las dos caras, la parte exterior y los límites en $s$ de sus perfiles, los estados $I(H)$ y las medidas de puntos exteriores de la fila privada. Así se preserva el salto en $s$ al interpolar cada mitad de $C$ en orden reflejado. La inversión de cada cara sólo necesita su propio test (F). En efecto, el cambio uniforme de entrada a la cuerda es $\le B_H$ en regularidad, el del mínimo es $\le B_H$ y el de la brecha $\le2B_H$. Con (F) se excluye todo candidato interior para el mínimo. Los terminales y términos restantes determinan el perfil en el nivel de salida de la inversión y luego todos los relojes requeridos. Esto vale hasta $i-1-m$ y desde $i+1+m$, respectivamente, con $m=\lfloor r/4\rfloor$.

Las dos pruebas (F), las separaciones de pisos y las condiciones de puntas de [20, §2](20_pisos_y_costos.md) se deciden en $\mathcal D_H$. El anidamiento permite seleccionar el mayor radio que las pase. El test de los dos exteriores es constante en la parte regular de la fibra elegida y se prolonga como en [04, §3], pagando la irregularidad en la ley de partida. No se fijan los totales del reloj privado en las semiventanas. Tampoco se exige regularidad interior al aplicar [03, (8)] a los dos puentes. La reflexión usada aquí recupera relojes. En particular no requiere que la canónica inferior reflejada use los mismos desempates.

Sea $F^\pm_i(b)$ el evento de disjunción de dos cadenas de déficit $\le b$ en el tercio central de las $m$ filas inmediatamente posteriores o anteriores a $i$. Si falla (F) a radio $W$ en una cara regular, la brecha real es $\le6B_W+1$ en algún corte de la ventana. La duplicación y Greene en esa cara dan dos tramos disjuntos en las filas indicadas. Para la cara derecha se les antepone el mismo prefijo libre hasta $i-1$, tomando el lado compatible del corte y omitiendo $i$. En $O_i$ la suma $A+C$ parte del libre en $s-$ y de una unidad menos en $s$. Los incrementos lineales se cancelan en ambas direcciones, de modo que el déficit global se acota por $b=K\sqrt W$ en las dos orientaciones.

Escribo $F=F^-_i(b)\cup F^+_i(b)$ y $p_i=\Pr(O_i)$. En los rangos de [04, (R2)–(R3)] se obtiene, salvo errores de potencia arbitraria,
$$
 \Pr(O_i,F)\le Kp_i(b+1)/s_m,\qquad
 \Pr(O_i,\mathcal R(a,u),F)
 \le K p_i\frac{u+1}{s_m}\left(1+\frac b{\sqrt a}\right).
$$
Comprobé en particular la segunda desigualdad para un retorno al lado opuesto del fallo.

* Para cada banda de disjunción, [08, §§2–3](08_geometria_minima.md) separa una de las dos cadenas de la canónica por al menos la mitad de la separación mutua en algún corte de la malla. En [08, (4)] se conserva la cara del corte que contiene a $i$. Con el indicador de omisión se obtiene la primera cota.
* Si a la rival del retorno le falta una de las dos marcas comunes con la canónica a distancia $\le m/100$ de $i$, se conserva una banda interior a ese lado sin marcas comunes, de altura comparable con $m$. Basta la primera cuenta a déficit $u$, olvidando $F$. El costo es $Kp_i(u+1)/s_m$.
* Si ambas marcas son cercanas, el test de sustitución de [04, §4] se lee en ese vecindario. El cruce privado o la visita quedan entre las marcas y la pérdida del arco es a lo sumo $u$ por optimalidad del resto de la canónica entre extremos fijos. En $O_i$ el tiempo $s$ es el de la primera marca canónica de las filas $>i$, visible por la existencia del ancla derecha. Recíprocamente el injerto que pasa el test da un retorno en la raíz. El indicador conjunto de omisión y existencia de tal injerto tiene media $\le Kp_i\min(1,(u+1)/\sqrt a)$ por [04, (R1)]. Para cualquiera de las dos bandas alejadas, ese indicador sólo usa la cara conservada en [08, (4)]. Se multiplica su media por $K(b+1)/s_m$, suficiente para la segunda cota pues $b\ge1$.

Los fallos simultáneos quedan incluidos en la unión. En ninguno de estos cobros se usa $Y$ como peso de [08, (4)]. Al acotar el módulo del test prolongado se conserva sólo el indicador de selección. El fallo a la escala superior exige $F$ o la brecha pequeña de [20, (4)] fuera de excepciones. Esto explica por qué la lectura de relojes en los dos lados no exige una anticoncentración con costo de dos caras.

Finalmente $m\le c_0M/16$ crece como potencia y los umbrales $K\sqrt W$ y $u+1\lesssim K\sqrt H$ son $o(s_m)$ con margen de potencia por $\sqrt{H_{\max}}=s_m\ell^{-\rho}$. Para $m<\ell$ siguen valiendo las condiciones de [134, §1] pues sólo las alturas de las bandas de separación deben crecer como potencia y los puentes admiten $\sqrt{H_{\min}}=\ell^\rho$. Con $H<W$ consecutivos se paga $K/\sqrt H$ veces la primera cota, y el error $K/(1+j)$ de cada estado $j=J(H)$ se suma por niveles diádicos hasta $\sqrt H$ con la segunda y $a=H/2$. Los prefijos largos y cambios de mínimo usan la segunda con distancia al menos $H$ dividida por un polilogaritmo y tolerancia polilogarítmica. El otro motivo de fallo usa directamente [20, (4)–(5)]. El precio por radio queda en $C_\alpha K\ell^\alpha(1+\sqrt{W/H})/(\ell s_m)$. En la punta superior basta $Kp_i/\sqrt{H_{\max}}$ y sin radio admisible se usa la unión a escala mínima, a costo $C_\alpha K\ell^{\alpha+\rho}/(\ell s_m)$. Como $p_i\le K/\ell$ y $\sqrt{W/H}\le\ell^{2\rho}$, esto da (3).

## 4. Suma con separación variable

En la aplicación de §§2–3 se usan intervalos deterministas $I\subset J$, de modo que heredan los márgenes de la raíz. Sumando (3) y aplicando (2) con el mismo test se obtiene (4) por $r^{1/3}\le\sqrt\ell$. La descomposición de §4 respeta todas las hipótesis.

* En cada mitad, antes de cada bloque entero posterior al inicial ya se han separado tantas filas como su longitud prevista. El resto que se agrega al último es menor que el doble de esa longitud. La distancia al exterior cercano es por ello al menos un tercio de la longitud final. En el lado opuesto queda además la otra mitad, salvo el redondeo de una fila.
* Si $h>L_0$, cada pieza de la partición equilibrada tiene longitud entre $L_0/2-1$ y $L_0$. La separación se mantiene al pasar a las piezas. Para todo bloque o pieza no inicial, $r=\lfloor h_I/4\rfloor$ supera una potencia fija, por ejemplo $\ell^{c_1/8}$ para $\ell$ grande en el rango no vacío. Es $\le c_0M/4$ por $H\le M\ell^{-c_2}$. La suma geométrica de los bloques no iniciales sin partir cuesta $O_\epsilon(\ell^\epsilon H^{1/3}/\ell)$ y las piezas de los partidos cuestan en total $O_\epsilon(\ell^\epsilon q_H L_0^{-2/3})$.
* En los dos iniciales, [01, §5], [08, (2)] y $|p'|\lesssim\ell^{-2}$ dan costo $K h_0/\ell$, absorbible pues $h_0\le 2H^{1/4}$. Las excepciones tienen momentos suficientes. Se suman las duraciones de una misma canónica con los mismos lados en cada frontera compartida.

Para pasar a $D_J$ basta una sola aplicación de [128, (3)](128_cortes_y_costos_interiores_uniformes_en_la_altura_madre.md) con [138, §1](138_margenes_mas_alla_de_tres_medios.md), con costo en primera media $C_\epsilon\ell^\epsilon q_H\ell^{-5/6}$. Si $\zeta\ge1$ alcanza el rango original de [128]. La convención de cero en inviabilidad es compatible. Incluso la falta de una cadena que visite todas las filas de la raíz tiene probabilidad $\le M e^{-\lambda}$ al reservar un intervalo de tiempo de longitud $\lambda$ a cada fila. Todos los costos finitos se dominan por el total de marcas. Esto completa la verificación de (1).
