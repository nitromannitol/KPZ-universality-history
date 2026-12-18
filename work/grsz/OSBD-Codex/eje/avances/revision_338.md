# Revisión independiente de [338] · Cancelación al doblar el paso

**15 de diciembre de 2026 UTC. Dictamen favorable para (1)–(6) bajo [337, (2)].** Revisé [338](338_cancelacion_de_las_diferencias_segundas_de_la_primera_linea.md), SHA-256 abreviado 05a27d2dd2465782. Cotejé el cambio respecto de bb26a0a6d0062b67, circunscrito al último párrafo. Es decisivo eliminar del indicador grueso la condición de cercanía a la cuerda al definir los multiplicadores. La coincidencia de este indicador con el completo se utiliza en la comparación de sumas y se evita al condicionar. No encontré una falla de cancelación, ley o potencia. En §5 preciso el alcance de la aplicación a [152] y [156].

Tomé como lema [337, §1 y párrafo final](337_contar_brechas_pequenas_en_tiempos_separados.md) adc9cc1f1bbfd91c, objeto de revisión separada. Cotejé [07, (MC3)](07_tres_brazos.md) 8ccef29692a96d46, [119, §1](119_anticoncentracion_con_testigo_de_un_solo_lado.md) 7841aac02710d3de, [124, §§1–5](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md) 1ad62b6c014b26ef y [125, §§1–3](125_desplazamientos_en_una_malla_y_momentos_del_peso.md) 6071775aa29ce05a. Para los ejemplos y la selección usé [126, §2](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) dcc64de5b6b66256, [248, §§2–3](248_centrar_antes_de_la_ultima_banda_libre.md) 466963f942d4039b, [152, §§1–3](152_seleccionar_nodos_con_los_dos_exteriores.md) 6b748df8f1d58faf y [156, §§2–3](156_cambios_sucesivos_en_una_malla.md) f3a558366d172231.

## 1. Una sola regularidad para las dos mallas

La caja, su frontera y los pasos se fijan antes de observar los relojes. La regla medible de $g$ se toma común a los niveles, con las dos propiedades de §1. El resultado es simultáneo en los intervalos de la malla y admite unión polinómica de datos deterministas. La invariancia de la regla en cada fibra es una hipótesis real, adicional al tope de $g$.

Para $d\le a\le s_m\ell^{-\eta/2}$ tanto $a$ como $D=\sqrt2 a$ quedan en el rango de [337] reduciendo el exponente a $\eta/3$. El prefijo $f$ es macroscópico, $\lambda\asymp\ell$ y $a^2\le w_m\ell^{-\eta}$, de modo que incluso $4a^2=o(\lambda f^{2/3})$. La suma de los desplazamientos de los vecinos auxiliares al extender las mallas sucesivas es $O(w_m)$. Todo el corredor ampliado cabe en el de [07] y permanece en el interior temporal por los márgenes de [337].

Al sustraer la deriva $\mu=1+\lambda^{-1/2}$, (MC3) acota los incrementos desde el extremo izquierdo hasta cualquier punto del par de intervalos por $Ka$. Se obtiene la misma cota respecto de la cuerda usando además el extremo derecho. Así $n=2\mu a^2+O(Ka)\in[a^2,4a^2]$ y $|v-n/2|\le Ka$, también con el parámetro propio de cada nivel grueso. Tomando $Q$ común, polilogarítmico, al menos $\log^2(2+\ell)$ y suficientemente grande, el desvío es $\le Qa/2$ y la oscilación $\le Qa$. La elección depende de la potencia de fallo requerida. El número de niveles es logarítmico y el de nodos e intervalos, polinómico.

## 2. Parte lineal y soporte del resto

En esa regularidad las dos evaluaciones de $\psi$ son uno, pues $b/a\le\ell^{-\eta}$. Para $|l-v|\le b$ desarrollo
$$
 \log\frac{n-l}{l+1}
 =-\frac{4(v-n/2)}n+
 O\left(\frac{b+1}n+\frac{(Ka+b+1)^2}{n^2}\right).
$$
El desarrollo es uniforme porque $n\asymp a^2$. Para $g_j<0$ se suman con signo negativo los pasos de $v+g_j$ a $v$. El logaritmo acumulado es $O(Kb/a)=o(1)$, luego la exponenciación añade $O(Kb^2/a^2)$, admitiendo cambios del polilogaritmo. Así $1-p_{v+g_j}/p_v$ tiene término lineal $4g_j(v-n/2)/n$, con el signo de (3). Como $2v-n=\nabla^2 C_j$, cambiar $2/n$ por $1/(\mu a^2)$ cuesta $O(Kb/a^2)$. Aplicar también la expansión al cambio unitario y multiplicar por $g_j$ da (3). Si el indicador fino es cero ambas expresiones ponderadas se anulan. En $3+w_H/a^2$ nodos el error agregado es $O(Kb^2w_H/a^4)=O(KT_a^2)$, ya que $w_H/a^2\ge1$.

Con $\gamma_j=1$ y la regularidad, la brecha real en los cuatro intervalos finos es mayor que $3999Q\sqrt2 a$. Domina tanto $2b$ como el tope alternativo $B$ permitido. En las tres cuerdas finas pertinentes la brecha es mayor que $(3999\sqrt2-1)Qa>4000Qa$. Así un coeficiente interpolado no nulo sólo aparece en un nodo fino bueno. Si ambos vecinos pares de un impar tienen $\gamma=1$, sus valores de $g$ coinciden con el de ese impar y el resto es cero. Los pares con $\gamma=1$ también tienen resto cero.

En la regularidad un par con $\gamma=0$ requiere un corte a distancia $\le D^2$ con brecha $\le4002QD$. El margen cubre incluso la aproximación de un ínfimo. Para contar restos en $I$ basta ampliar un índice por lado, tomar sólo los pares y cobrar tres índices por cada defecto. El segmento grueso tiene a lo sumo $C(1+w_H/D^2)$ nodos. [337, (2)] da (4), pues $(w_H/D^2)(D/s_m)=w_H/(\sqrt2 a s_m)$. Esta cuenta se efectúa en la ley original.

## 3. Desintegración en el nodo de multiplicidad uno

Escribo $\mathcal F_i$ para los terminales, los perfiles expulsados $R_l$ con sus tiempos, la primera línea fuera de $(x_{i-1},x_{i+1})$ y sus dos alturas extremas. Quedan libres las posiciones interiores y el reparto. En la ley de [125, §3], antes del piso hay $n$ uniformes ordenados en el par, con reparto de pesos $p_v$. El piso se paga con un único normalizador para todos los repartos.

Si la probabilidad condicional $q_i$ de $\mathcal B_i$ es positiva, comparar con una realización buena deja una brecha $>3\cdot1000Qa$ en el intervalo. En el tubo de [125] todas las candidatas con los extremos fijados y sin coincidencias son legales. La inversión conserva $C_{f-m}$ y por ello $B_f$ en todos los cortes. Estas propiedades son las de la fibra completa del tubo de radio $1000Qa$, aunque falle la regularidad más estricta (2). Por hipótesis también se conserva $g$ entero en todo el dominio consultado. Para [126] basta su déficit truncado a $B$ porque el cargo está en $[0,B-b]$. Para [248] se conserva primero el pago de entrada y después, por [124, §5], su déficit propagado a tope $2b$. La brecha del tubo supera el tope pertinente más dos. La constancia a lo largo de los intervalos de brecha grande resulta en ambas variantes de [124, (6)]. No hace falta imponer los sucesos de calibración de los cargos dentro de las fibras.

Para el peso unitario, la media sin piso y con el indicador de tubo retirado es cero por la suma de $p_v\psi(v)-p_{v+1}\psi(v+1)$, pues la zona central queda estrictamente dentro del soporte. La masa excluida por el tubo es $\le C(1+4a^2)e^{-cQ^2}$ y la normalización del piso está entre uno menos esa cantidad y uno por [125, §3]. Resulta $|\mathbb E(W_i(1)\mid\mathcal F_i)|=O_A(\ell^{-A})$ para cada $A$. Donde $q_i=0$ el peso es nulo.

Para una tupla de una sola clase con índice simple $i$, reúno en $V$ el factor $r_i$ y los demás factores $r_jW_j(1)$, con sus repeticiones. Los otros pesos finos están a distancia al menos dos, así que su intervalo no invade el interior que varía. Si son impares, todas las consultas de $\gamma$ son en extremos pares y en $B_f$. Si la clase es par módulo cuatro, en el sentido de uno de los residuos 0 o 2, las consultas son en el otro residuo par y en $B_f$. Las consultas directas a la primera línea de esos indicadores nunca incluyen $C(x_i)$. Las coincidencias con $x_{i-1}$ o $x_{i+1}$ están permitidas. En cambio exigir cercanía del recorrido en toda la cuerda gruesa podría mirar dentro de la fibra.

Por tanto $V$ es común sobre $\mathcal B_i$. Se puede tomar la versión exterior
$$
 \bar V=\mathbf1_{\{q_i>0\}}\,\frac{\mathbb E[V\mathbf1_{\mathcal B_i}\mid\mathcal F_i]}{q_i},
$$
definiendo cero donde $q_i=0$. Es de tamaño polinómico incluso si $q_i$ es pequeño. Se tiene $V W_i(1)=\bar V W_i(1)$ y el producto tiene esperanza de orden arbitrariamente pequeño. El argumento usa las definiciones originales de $\gamma$ y $r$, sin condicionar por (2), por los índices con $r_j\ne0$ ni por las celdas seleccionadas. Tampoco presupone independencia entre niveles.

## 4. Momentos, bordes y último paso

Pongo $U=w_H/(a s_m)\ge1$. Tras descartar en esperanza los productos con algún índice simple, cada tupla restante usa a lo sumo $p$ índices diferentes. En el suceso de (4) con pérdida $\rho/2$, la suma de los módulos de estos productos se acota realización por realización por
$$
 C_p(\ell^{\rho/2} U)^p (Kb/a)^{2p}
   = C_p K^{2p}\ell^{p\rho/2}
                       \big(T_a\sqrt{a/s_m}\big)^{2p}.
$$
La igualdad usa $w_H=s_H^2$. En el complemento basta la cota de todos los productos por los topes individuales y el número polinómico de tuplas. Para $p$ fijo el recíproco de la escala estimada también es polinómico. Markov contra el umbral de (5) deja $C_p K^{2p}\ell^{-3p\rho/2}$ más un error de potencia elegible. Se elige $p$ para la unión de intervalos, niveles y clases y luego las potencias de excepción para la integración. Los polilogaritmos se fijan según esas potencias antes de observar la muestra. Así se justifica la separación de los dos usos de regularidad.

Por (3), $W_j(g_j)=r_jW_j(1)+v_j\nabla^2 C_j/(\mu a^2)+O(Kb^2/a^2)$ en la regularidad. La identidad de diferencias segundas de §5 cancela las dos entradas impares y deja el denominador $2\mu a^2$ que exige la malla doble. Para un intervalo finito la discrepancia de agrupación sólo usa las aristas entre un impar y un par que cruzan la frontera del intervalo. Hay a lo sumo dos, también para un único índice, y su costo es $O(Kb/a)$ por (2). Es absorbible porque $a/s_H\le\sqrt{a/s_m}$. Extender los extremos exteriores no modifica los pesos originales, que sólo usan el desplazamiento del propio nodo y el perfil original entre sus vecinos.

El nuevo intervalo tiene cardinal $\le(|I|+1)/2$, dando la longitud requerida para iterar. Un intervalo vacío aporta cero. Las dos escalas de error en (6) se multiplican sucesivamente por $2^{-3/4}$ y $1/4$. En la última malla, [125, (5)] da el momento a escala $\sqrt{3+w_H/a_*^2}\,b/a_*=O(T_{a_*})$. Esto vale para la clase de reglas de [338] porque la prueba por paridades de [125] sólo usa invariancia del vector y de los otros pesos en las fibras buenas, el tope y la media condicional. Para esta última se congela el valor común de $g_i$ y se reindexa por ese entero en vez de por uno. Finalmente $a_*>s_m\ell^{-\eta/2}/\sqrt2$ y $x=d/s_m\le\ell^{-\eta}$ dan $T_{a_*}/T_d\le2\ell^\eta x^2\le2x\le2\sqrt x$. Esto prueba (1).

## 5. Aplicación y límites

Confirmé las dos precisiones incorporadas. La comparación con [152, (3)] conserva el rango adicional de [338, §1], en particular $d\ge\sqrt\ell\,\ell^\eta$. Para $H>\ell$, las hipótesis de [152] por sí solas admiten pasos menores. En [152] las dos mitades centrales y la prioridad en los empates dejan índices consecutivos por celda. En [156, §2], cada término de inclusión y exclusión impone admisibilidad en a lo sumo $n+1$ particiones. Dentro de una celda de longitud $w_H$ cada partición sólo puede excluir los nodos a distancia $\le d^2$ de un número acotado de divisiones, pues $d^2=o(w_H)$. Quedan $O_n(1)$ segmentos, incluso al recortar por una suma parcial. Aplico primero (1) a todos los segmentos deterministas y después sumo en las celdas elegidas con los relojes, en el acierto del control de su número de [152, §2]. Se eligen pérdidas cuya suma sea menor que la pedida.

El factor $\sqrt{d/s_m}+T_d$ mejora la potencia cuando también $T_d$ es pequeño como potencia. Si resulta grande se conserva la cota anterior para la suma simple. La suma de cuadrados sigue usando el tope individual y el conteo. El argumento no eleva automáticamente el nuevo factor a la potencia del orden de un producto ni controla selecciones arbitrarias de índices.

Como contrastes finitos suplementarios, verifiqué en memoria las consultas de indicadores para los 6.209 pares ordenados de la misma clase en $[-64,64]$ y la identidad de agrupación con su borde en 3.402 intervalos, incluidos los vacíos. También calculé con fracciones 16.800 cocientes binomiales para $a=16,32,64,96$, $n-2a^2$ en $\{-a,-1,0,1,a\}$, $|v-\lfloor n/2\rfloor|\le a$ y $1\le|g|\le4$. Al comparar $1-p_{v+g}/p_v$ con $g(2v-n)/a^2$ el error fue siempre $\le16g^2/a^2$. La prueba uniforme con deriva $\mu$ es la de §2. Estos cálculos sirven para detectar errores de signo o de índices.
