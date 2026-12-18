# Revisión de la integración del tomo de la forma · Interacciones

**Dictamen favorable para el enlace de las partes VII–X con los dos tomos y para su uso en la introducción.** No encontré una implicación inválida que obligue a condicionar la expansión, reducir $15/19$ o cambiar las constantes. Al final indico precisiones de lectura y referencias que conviene dejar explícitas.

Verifiqué la versión integrada del 13 de diciembre de 2026 de [manuscrito_forma.md](manuscrito_forma.md), SHA-256 6bc3994c3ed92cc58869d43ee4e1f0588efc1817edbb6ed336f6bb91e61cbcf2, con [manuscrito_eje.md](manuscrito_eje.md), SHA-256 b4c22c12b5aa0cb15539c0f790ef53e61c8f6da42da150fbd96b54f468b000e5. Cotejé los veinte capítulos de la segunda parte con las notas sueltas, los dictámenes y las entradas que utilizan. [118] es un programa omitido, sin dependencia matemática pendiente. Los cambios de integración son de presentación y referencias. Compruebo aquí en especial los pasos que necesitan más de un capítulo. Uso las pruebas individuales para los resultados internos ya revisados.

## 1. Ley, convenciones y signo

La raíz tiene $M$ filas con procesos independientes de Poisson de tasa uno y duración $M\lambda$, con $\lambda/\ell$ en un compacto fijo de $(0,\infty)$. El grado de ventana debe cubrir también el tiempo de la raíz de altura $\lceil\ell^{120}\rceil$. Las medias uniformes de [117]–[137] se calculan para datos deterministas, con constantes independientes de esos datos dentro del rango. Para puntas seleccionadas se usa el enunciado simultáneo, un supremo sobre celdas, el cambio de ley o la reinserción especificados en la prueba.

Es compatible poner todas las pérdidas de la raíz a cero en inviabilidad. Pedir una marca en la fila $i$ durante el $i$-ésimo intervalo de longitud $\lambda$ muestra que la excepción cuesta a lo sumo $Me^{-\lambda}$. Las diferencias con las convenciones individuales se integran por momentos del total de marcas. Los perfiles parciales con visitas imposibles en un corte se leen con valor $-\infty$ antes de truncar el déficit. Las leyes de RSK y de las copias se usan sin condicionar a la viabilidad.

Al invertir filas y tiempos se invierte también el lado de la marca. [119] permite ambos lados en las fronteras privadas, con un único lado común al concatenar. La canónica inferior de últimos cruces conserva la elección entre dos cortes suyos. El último cruce antes de una marca de la parte siguiente usa el lado anterior de esa marca. Las marcas de anclaje de un injerto de [06] o de un costo local no sustituyen esta regla para determinar $V_J$. La comparación gráfica final usa las dos columnas extremas y tiempos en $[u,v)$.

Con el signo de [117], para $P=A\cup B$ partido en sus dos hijos,
$$
 D_P=D_A+D_B-\delta(A,B\mid\varnothing),\qquad
 \Delta_M(U)=\mathbb E D_U-\sum_{i\in U}\mathbb E c_i
             =-\sum_P\mathbb E\delta(A_P,B_P\mid\varnothing).
$$
Para signo positivo se comparan óptimos con $S$ y $S\cup I\cup J$, para signo negativo los de $S\cup I$ y $S\cup J$. El intercambio desde una marca común intermedia preserva $S$ en ambas cadenas. En la esquina de [129, (3)] se ordenan las filas retiradas de la izquierda de menores a mayores y las de la derecha de mayores a menores. Las exigencias previas para $i<j$ quedan en dos intervalos estrictamente exteriores a $[i,j]$, como exige la segunda cota de [127, (1)]. Los otros tres sumandos tienen conjuntos previos vacíos, condición importante para [134] y [136].

## 2. Alcance de los primeros cierres

La cadena [117, §3]–[120]–[121]–[122]–[123] da un primer cierre. [119] se usa también en los argumentos posteriores. Las restricciones $\tau<1/100$ de [117, §2], las potencias de [120] y la forma aritmética de $M$ en [123] no se trasladan al cierre de [137]. En particular [127] amplía explícitamente el régimen de la madre y [135] elimina el precio relativo de cambio de raíz de [128, (5)].

* El recorte de [117] dispone de $m\asymp\ell^{0.996}$ y hojas de orden $\ell^{0.998}$. Con $d=50\cdot10^{-6}$, $12d+2\cdot10^{-6}$ es menor que los tres márgenes en [117, §3]. Los extremos del hueco dan los $4m$ a cada lado de [120]. Para $r\asymp\ell^{0.966}$, $s_r/s_m\asymp\ell^{-0.01}$. La suma en [121] cuesta en exponente a lo sumo $2(1+\tau-0.966)/3+0.03+d-0.801<-0.748$. El peso proyectado es centrado y legible por la izquierda. En [122] el ensayo $\ell^{0.748}W$ es admisible, da $\ell^{-0.948}$ y el otro error lleva $1/750+2d-0.01<-1/400$ sobre $-5/6$. Se recuperan [117, (6)–(7)]. Con $\delta=10^{-6}$, $\alpha=20\delta,\tau=24\delta$, la raíz central de [123] es admisible y la ganancia es $\min(2\delta,4\delta,4\delta/3)=4\delta/3$.
* [128, (4)] reutiliza el radio corto de [122] con $n=\lfloor\ell^\xi\rfloor$ y $\xi$ fijo pequeño. Siguen disponibles $n\gg\log^{12}\ell$, una lista de $O(K n^{2/3})$ ventanas deterministas de duración $3\ell$ y [111, (2)] para una fila. La regla local exige la visita. La localización se prueba directamente en [122, §1]. Citar sólo [20, (6)] sería insuficiente para esos radios. El retardo en [12] deja leer el test hasta $f$ y supera a $n$ por una potencia. En [128, (3)], por debajo de $\ell^{1+c_2}$ el precio adicional $7c_2/6$ se elige según la pérdida permitida. Por encima se aplica la transferencia con margen de exponente menor que $c_2$.
* En [129] se tiene $\gamma=2/63,\alpha=3\gamma,\tau=6\gamma$. Se necesita [128, (5)], pues $\tau<3\alpha/2$ sería falso. Recalculé $E_2=-\gamma$, $E_3-E_1=2p-x-1/2<0$ en el intervalo que usa la malla y $E_1+\gamma\le17\gamma/2-(1-6\gamma)/3=0$. La igualdad es admisible con pérdida arbitraria. Los tres mínimos de [128, (5)] dan $\gamma$, con error por fila $\ell^{-235/126+\epsilon}$, $\nu<149/42$ y $a<149/191$. [137] sólo toma de [129] la descomposición determinista.

## 3. Perfil, ley condicional e inversión

[119] conserva una existencia con un presupuesto común. La propiedad del prefijo puede leer la salida de la testigo y relojes hasta la frontera indicada. El libre global sólo interviene al imponer el presupuesto. Se retiran las condiciones de regularidad ajenas al lado fijo antes de alterar la otra cara. Es esencial que la testigo pueda ser distinta de las que producen la separación, tanto en [126] como en [130] y [136]. En [119, (3)] el ancho $W$ de celda pide una ganancia de potencia en el cociente presupuesto sobre $\sqrt W$.

En [124] el índice de la brecha duplicada se refiere al nivel de salida, con la entrada $k$ fijada. En [120] la misma construcción se identifica por la entrada. Las dos copias de cada salto van en orden decreciente de letras. Se compara la brecha en cortes completos, con error a lo sumo uno al apartar un corte intermedio. La inversión usa terminales y listas expulsadas. Si se cambia la primera línea lejos de la segunda, [124] conserva los relojes hasta $k$ y el déficit truncado en **todo** el perfil, incluido el exterior del intervalo modificado.

En [125] se dejan libres los tiempos interiores de la primera línea. Con el exterior, las expulsiones, los terminales y $n$ fijados, las listas provienen de $n$ puntos uniformes con la restricción de legalidad y un denominador común. Una alternativa buena da un tubo de alternativas legales que conserva las lecturas de $g$ y los demás pesos de igual paridad. El margen $H_{\rm nodo}=1000Qd$, $Q\ge\log^2(2+\ell)$, domina $B$ y los errores de una unidad. Si la alternativa no existe, el peso del nodo se anula. No se requiere una cota uniforme de la probabilidad de legalidad en toda fibra exterior. Al cambiar el nodo $j$ los números efectivos son $a+g_{j-1}-g_j,n-a+g_j$. Reindexar por $a-g_j$ explica el signo del cociente $p_{a+g_j}/p_a$ de [125, (3)]. La cota simultánea de los prefijos de pesos se usa en la ley original, con $\sqrt N\le K s_M/d$.

En [126] se tiene $2\Phi(C)=D_{B_1}-D_{B_0}-(e_1-e_0)$ y $\delta_*=2(\Phi(C-g_0)-\Phi(C-g_1))$ en la regularidad. El costo real antes de reoptimizar es a lo sumo $5b+e_i\le20B$. En $f+m$ se recobra al menos $e_i-b$, dejando déficit $\le6b$ y la disjunción intacta. Por ello la anticoncentración de la derecha tiene numerador $b$. [126, §4] verifica también la cota inferior en esa segunda frontera mediante [10, §1] para el tramo exigido, con [06, (3)] simultáneo y la pendiente efectiva controlada por [08, (2)].

El fallo de inversión cerca de un corte relevante da dos cadenas con **la misma salida** y disjunción en las últimas $m$ filas por la duplicación. En [130] se conserva el ensayo tardío al amplificar en la parte temprana mediante [119] reflejado. Las condiciones restantes se exigen después en la ley ordinaria. En cada par de celdas la repulsión central da una potencia cúbica, los dos techos interiores dan dos factores cuadráticos y los exteriores dos factores $s_m/s_M$. El producto es $K(d/s_m)^7(s_m/s_M)^2$. Se cuenta la brecha central una sola vez. Los $O(K s_M^2s_m^2/d^4)$ pares dejan la potencia tres y el primer cambio recupera la cuarta. [126, (5)] conserva además el factor $b/s_m$ al ensayar la separación a la derecha con la propiedad de nodo malo legible a la izquierda.

## 4. De las salidas próximas al test con duración

En [131] el ajuste de una salida en una ventana de $O(n)$ filas deja una banda de orden $r$ hasta una frontera fija a distancia $\lceil4n\rceil+4$ de $h$. Para $d=D\sqrt n$, $n\le r^{2/3}\ell^{-\rho}$, se tiene $d/s_r\lesssim\ell^{-\rho/2}$ y distancia temporal entre las dos nuevas salidas $\le Kd^2$. La duplicación y el módulo de ambas caras permiten aplicar [130] sin unir en las $n$ filas. En el caso polilogarítmico con omisión de $h+1$ se rescata una subbanda alejada de la banda privada y se cobra esta última por las listas exteriores y los ensayos de [01]. Así [131, (3)] admite $\ell^{-1+\epsilon}r^{-4/3}$ con la potencia inicial de logaritmo fijada en [133].

[132] usa otra fibra, a tiempo fijo $z$ y con medida de pivote **sin normalizar**. Aquí sí se fijan los tiempos y ambos registros, además de todas las partes de inserción salvo $U_j,V_j$, $1\le j<n$. Las palabras de etiquetas tienen pesos iguales. Se conservan las paredes y $X\le Y'+1$. La inversión reflejada fija el futuro en las filas físicas anteriores a $h$. En el pasado el término que se detiene en $A_i(z)$ resta el libre de las expulsiones hasta $i+1$ inclusive. Por ello la brecha pequeña se detecta en $i+1$, con posibilidad de completar las cadenas por la misma cola. El rango de [131, (2)] admite ese desplazamiento. [132, (6)] usa el módulo del corredor de [07] y la duración de [08], sin prolongar el radio inicial de [05, (10)].

En [133] se elige $n_0$ tras fijar la potencia que domina los errores de regularidad. La información exterior decrece con el radio, por lo que seleccionar el mayor radio bueno se decide en la fibra elegida. Se reemplaza el test por una lectura exterior pagando las excepciones en la integral. La media se calcula en la fibra completa. Con $n_*\asymp r^{2/3}\ell^{-\rho}\le\ell$, la cancelación de los coeficientes $g_p(j)$ da $(p-v)^2+O(K(p^2/n+p^3))=O(Kp^2/n)$ en la notación local. Las contribuciones por fila quedan acotadas por
$$
 K\ell^{-1}(n_*^{-1}+n_*r^{-4/3})
       +C_\alpha\ell^{-1+\alpha}r^{-4/3}.
$$
Insertar la marca de $h+j$ en Mecke no altera el test de filas hasta $l$. En las puntas se paga $K/\ell$ y en la tangente $Kp^2s_H$, ambos absorbibles porque $r\le H\le\ell^{3/2}$. Se obtiene $p'=-(1+1/D)p^2$, con signo negativo.

[134, (2)] requiere la **prueba por fila** de [20, (3)] con radio $\lfloor r/2\rfloor$, incluso por debajo de $\ell$. Los extremos de las escalas temporales tienen raíces $\ell^\rho,s_{\lfloor r/2\rfloor}\ell^{-\rho}$ y el test queda antes de las anclas. Con $\rho$ fijo suficientemente pequeño se cumplen los márgenes de [03, §3], [04, (R1)–(R3)] y [20, (4)–(5)]. La disjunción y el retorno se usan en alturas de potencia y $1/s_r\le r^{-2/3}$. El error de [128, (3)] cubre también los intervalos pequeños.

El reemplazo [134, (4)] es dentro del producto con el peso. Una lectura de duración se trunca a $K_0w_H$, se cambia un solo nodo y se usa que un encuentro en la banda libre fuerza la misma cola canónica, incluida la entrada a $J$. El precio de la duración multiplicado por $|p'|$ es $O_\epsilon(\ell^\epsilon q_H H^{-1/3}b/s_m)$. Para el residuo, el peso total truncado y normalizado sólo lee las primeras $f$ filas. No se deduce el exponente $2/3$ para la correlación sin restar duración contra todo test.

## 5. Activaciones en [136]

Para $H\le\ell$, $b=B=\lceil\ell^\xi\rceil$ permite tomar $a_i=e_i=0$ por [126, §4] con pérdidas menores. La activación izquierda se exige en algún punto del intervalo de nodo, incluso cuando se compara la trayectoria final con el perfil exacto. Los indicadores sólo entran para mayorar las diferencias de lecturas. Introducirlos como pesos arbitrarios en [125, (4)] cambiaría la ley sobre la fibra y no estaría justificado.

En [136, (3)] se conserva la misma condición exterior $Q$ y se amplía sólo el presupuesto de las testigos. Las bandas reoptimizadas dejan intactos ambos cortes y las partes exteriores. La copia determina la lista recortada de $O(K\ell^{2\delta})$ pares de celdas mediante [119, (3)] a ancho $w_r\ell^\delta$ y la duración de [08]. Al retirar la regularidad conjunta, la banda antigua es independiente de esa lista. El cobro por celda $K/\ell$ requiere **[08, (6)]** con $J$ unitario. [112] por sí solo para el número total de omisiones sería insuficiente. En [08, §5] la cuenta de dos ceros de [05] a radio inicial, [07, (B3)] y la recursión de [02, §2] permiten $9r$ menor que $\ell$ mientras crezca como potencia.

* A la izquierda $r_1=\lceil(d/\sqrt\ell)^3\rceil$ deja libres las últimas $\lfloor m/2\rfloor$ filas antes de $f$ y $s_{r_1}\asymp d$. Se conserva la salida común para [130] a presupuesto $Kd$, de donde procede $q_H(d/s_m)^{4\iota}$.
* A la derecha se fija primero una frontera $k$ del tercio central. La amplificación por [01, §3] en las filas inmediatamente posteriores aumenta de $20b$ a $2D$, cuesta $K\ell^{\epsilon'} b/D$ y conserva el prefijo, la separación y la omisión privada. La segunda testigo cruza las filas enteras fuera de la ventana. Se vuelve a la ley ordinaria antes de sumar las listas. Sólo entonces se cambia la banda de radio $r_0=\lceil\ell^\delta\rceil$. Basta conservar la separación en $k$ y el test izquierdo. Con $u_0=K's_{r_0}\le d$, [119, (1)] aporta $K u_0/s_m$. Sumando en las filas se obtiene el segundo factor $q_H$, pues $u_0/D\le K\ell^{\delta/3}$.
* En la variación de duración de [134] se conserva la activación izquierda y la disjunción. Esto explica el único factor $q_H$ adicional en el último término de [136, (2)]. La visita derecha puede no modificar el costo en esta comparación.

## 6. Transferencia de medias en [135]

La ganancia respecto de [128, (5)] requiere comparar a cada altura la misma regla en las dos raíces. Para $0<\delta<\min(\alpha/2,\epsilon/10,1/20)$ y $r$ la potencia de dos inmediatamente superior o igual a $\ell^{1+\delta}$, la identidad de [135, (3)] resta de la suma de las hojas tanto los incrementos de corte como las diferencias de radios individuales. Los tres precios en [12, (G)] se obtienen respectivamente de [10, (11)], [14, (7)] con [02, §2] y [20, §3]. El segundo usa $h\ge2r$, topes inactivos por [06, (3)] y (TRm) para la regla de [15, §2] con todos los cruces y visitas. El control de la cantidad de omisiones en las reglas completas usa [112, (2)] a radio uno.

En [12, (2)] cada par dispone de un mismo horizonte auxiliar y retardos proporcionales a cada madre, con fracción menor que un octavo del margen de cada una. El precio por altura es $2q_R/s_M$ y para las hojas $O(\ell^{\delta/3}q_R/s_M)$, antes de la pérdida arbitraria. Al regresar del puntaje a $\Delta_M$, [128, (1)] paga los cortes en $3R,2R$ y el encuentro en las dos franjas contiguas. Esto y [20, (6)] cuestan $O_\epsilon(\ell^\epsilon q_R/s_R)$. En la raíz auxiliar la media de cada costo individual difiere de $\kappa_Dp$ en a lo sumo $\ell^{-30}$ por [123, §3] con [21, (7)].

En [123, §4] se reutiliza la prueba de calibración y la suma de [22, (8)] hasta $R_3\asymp\ell^3$, prescindiendo de la hipótesis anterior sobre el tamaño de $\Delta_M$. Para [22, (A)] hay que conservar la función auxiliar de [115, (1)] con $Y=7/2$ y su residuo $\ell^{-10}$. Sólo al final se usa [115, (2), (6)] para el cambio de pendiente en la caja de altura $R_3$ y la media física. El costo por fila $O_\epsilon(\ell^{-2+\epsilon})$ cabe en el de transferencia por $s_R\le\ell$. El signo en [135, (1)] es el de $v-\kappa_Dp-\Delta_M/R$. Este paso usa el control previo de la pendiente física sin necesitar el resto mejorado de [137].

## 7. Presupuestos simultáneos del último balance

Con $0<\Gamma<1/6,\alpha=3\Gamma,\tau=3\Gamma+\theta$ basta fijar $0<\theta<\min(\Gamma,1/6-\Gamma)/10$. Para [127] se puede elegir $\zeta<1/2-3\Gamma$ y el umbral $\ell^{\gamma_0}$ con $\gamma_0<1/6-\Gamma$, ambos exponentes positivos. La esquina cuesta, salvo pérdida arbitraria,
$$
 H\ell^{-2+\gamma_0}+\ell^p l^{5/3}\ell^{-5/2}.
$$
Si $x\le-3\Gamma/2$, $l=H/2$ anula los grupos separados y $2x/3\le-\Gamma$. En el resto $y=3(x-p-\Gamma)/5$ da $p+5y/3-x=-\Gamma$. Los tres pares de grupos conservan longitudes entre $7H/16$ y $H/2$. Con los redondeos escritos se tiene $m\gtrsim\ell^{3/4}$, $m\le H/64$, $m^{2/3}\lesssim\ell^{5/6}$, $H/M\le\ell^{-\theta}$. Esto permite usar un mismo margen fijo de potencia en todos los niveles que necesitan [134].

Se cumplen $\theta\le a_d\le3\Gamma/10+\theta$, $d/D\gtrsim\ell^{1/3-4\Gamma/5-\theta}$ y $d/s_m\le\ell^{-\theta}$. Para $x>0$ se usan $b\lesssim\ell^{p+\xi},B\lesssim\ell^{2p+\xi}$, $2p\le3\Gamma<1/2$, con [130] y [134]. Para $x\le0$ se usa [136], incluidos sus topes sin centrar. Las restricciones de potencia para [126], [130] y las bandas privadas se pueden fijar uniformemente.

Al dividir [137, (5)] por $q_H\ell^{-5/6}$, tomando $m^{-2/3}$ en el primer término, obtengo
$$
\begin{split}
 E_1+\Gamma&\le 4\Gamma-2/3+7\theta/3,\\
 E_2+\Gamma&=-4\theta,\\
 E_3+\Gamma&\le 73\Gamma/20-5/6+7\theta/3,\\
 E_4+\Gamma&\le 7\Gamma/5-1/3 .
\end{split}
$$
En el primer caso es el límite por la derecha de $-3\Gamma/2$ lo que determina la restricción. Los cuatro márgenes son estrictos. Se eligen después $\xi$ y las pérdidas del remuestreo y las transferencias. En la esquina se reserva parte del $\epsilon$ final para la suma logarítmica, pues allí puede haber igualdad. Cada generación suma exactamente $q_R$. La pérdida por fila de [135] lleva $\alpha/3=\Gamma$. Se toma $1/6-\Gamma<\epsilon/2$ con $\Gamma$ fijo antes de pasar al límite y se usa [03, (13)]. Se obtiene [137, (6)] sin uniformidad en $\Gamma\uparrow1/6$.

## 8. Enunciados de la introducción

* En A, $v=a_0-g$ y $v_2=\kappa/\lambda-b_P/\lambda^{3/2}$ tienen los signos y constantes de [03], [114] y [137]. La afirmación de pendiente para cualquier apoyo superior es [115, (2)], basada en la variación de la media auxiliar y la curvatura del primer tomo. No se deriva el resto de [137].
* Para B y la fórmula (C), en un compacto de $s<t$ el costo en unidades verticales respecto del centro de [59] es $O_\epsilon(K^{2/3}\ell^{-5/2+\epsilon}+K^{1/3}\ell^{-3/2})$. En una altura sólo entra el primer término. Esto da $\nu<15/4$ y $a<15/19$. [59] admite ambos redondeos y todos los perfiles entre semilla y plano. Se usa convergencia uniforme en probabilidad en el acoplamiento para los crudos y convergencia en ley en $C(U)$ para las interpolaciones con la convención de vértices indicada.
* El teorema C mantiene los dos centros distintos de [116] y las mismas marcas por índice. Su tasa requiere las escalas y perturbaciones precisas de [87], con resultado cualitativo al usar equivalentes. El cociente $B_h/s_h$ da margen de potencia para $\nu<6$, equivalente al alcance de la tabla $a<6/7$ entre potencias fijas. La comparación de leyes para todo $a<1$ usa [59] y [87].
* Verifiqué las traslaciones $-\kappa r(t-s)$, $+b_Pr(t-s)$ y $+2\kappa r(y-x)$ en las tres ventanas descritas en la tabla, con exponentes $9/13,3/4,9/11$. El dos del último término viene de la escala espacial del paisaje. No se afirma que $15/19$ o $6/7$ sean valores necesarios ni se identifica un tercer coeficiente.

## 9. Precisiones de redacción

1. El comienzo de [117] aún dice «con las precisiones de la auditoría del ahorro». La referencia no es necesaria. Se puede escribir «La segunda parte usa [01, (1)], incluidos los reinicios comunes de su §2 y el tránsito enteramente exterior de su §3, además de [08, §§2–3], [112, (2)] y [06, (3)] para las visitas completas». Esas precisiones están ya en la versión integrada de [01]. También se puede suprimir en [22, §4] la alusión ilustrativa al contraejemplo «de la revisión del presente capítulo» si el lector sólo recibe los dos tomos.
2. En «Dependencias efectivas» haría explícito que [01, §2] aplica el reinicio y las cotas de gradientes de [D, §9, (Par1)–(Par2)] con la ley de [M, Lema 5.2]. Las franjas locales son polilogarítmicas. Para tiempos menores que el umbral del ensayo se usa la cota trivial con pérdida polilogarítmica. La comparación estacionaria de los pivotes está en [05, §4]. El manuscrito permite ya rastrear la dependencia por [08, §6] y [01].
3. En [128] conviene decir «$U,f$ y las particiones en filas se fijan antes de ver los relojes». En [134, §2] explicitaría que «con $H$ como en §1» conserva $M\ge\ell^{1+c}$, $H\le\min(M\ell^{-c_2},\ell^{3/2})$, además de las cotas de tamaño de los grupos y del hueco. [136] y [137] lo respetan.
4. El teorema C se entiende con $K,\ell\to\infty$ como en B y [116]. Repetirlo facilitaría leer el enunciado aisladamente.

Estas precisiones no alteran el alcance verificado. La afirmación de la introducción sobre la esperanza del ahorro se lee con $R$ diádico y $U$ determinista de [137, §1], con $\theta$ elegida en función de $\Gamma$. La cota de [128, (3)] para la media del valor absoluto tiene otro orden.
