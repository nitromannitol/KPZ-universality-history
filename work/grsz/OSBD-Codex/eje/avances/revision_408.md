# Revisión independiente de [408] · Omisión y nodo malo

**15 de diciembre de 2026. Dictamen favorable.** Verifiqué las dos desigualdades de (2), para $\iota=0,1$, bajo (1) y los márgenes, el grado fijo y la ley de la caja determinista de [119, §1]. El factor $b/s_m$ se conserva aun cuando las cadenas de la omisión izquierda y de la salida común tengan déficits de orden $Kd$ y cortes diferentes de los de la separación. No encontré una brecha que requiera corregir la prueba.

**Versión.** [408](408_omision_y_nodo_malo_con_testigos_distintas.md) `1f62bd42e40e41ca4eea140cc0d981b92a15fc9f25e8904a07b072e0c8afc2a6`. Entradas cotejadas por prefijos SHA-256.

- [07](07_tres_brazos.md) `8ccef29692a96d46`, [08](08_geometria_minima.md) `e290b22afb1755c4`, [100](100_listas_de_cortes_y_casi_empates.md) `da5bd5be6fc2d9a9`, [113](113_colas_de_charlier_por_el_semigrupo.md) `46a233703d175e83`.
- [119](119_anticoncentracion_con_testigo_de_un_solo_lado.md) `7841aac02710d3de`, [130](130_dos_cadenas_disjuntas_con_una_salida_comun.md) `89ff194cf1a01285`, [136](136_precio_de_dos_omisiones_en_la_malla.md) `5cefd1c4237c5d20`, [341](341_cruces_canonicos_exactos_y_omisiones_con_extremos_moviles.md) `a312217bfff95b6e`.

## 1. Escalas y cortes

De las dos cotas de $d$ resulta $m\ge\ell^{6\eta}$ y
$$
 \ell^{3\eta}\le r\le m\ell^{-3\eta}+1,\qquad
 s_r\asymp d,\qquad r_0=\lceil\ell^\delta\rceil,\quad 0<\delta<\eta/4.
$$
Ambas bandas privadas tienen altura de potencia y razón respecto de $M$ pequeña como potencia. La izquierda queda antes de las últimas $\lfloor m/2\rfloor$ filas hasta $f$. La derecha empieza después de $f+3m/4$. Esta última podría pisar la banda de $\mathcal E$, razón por la que es esencial haber extraído antes $T_k$ en el tercio central y abandonar la disjunción de $\mathcal E$.

La restricción de cada cadena de $\mathcal E(20b)$ al tercio central hereda déficit $\le20b$ entre sus cortes por sustitución. Por [08, (2)] tiene pendiente comparable y $20b/s_m$ es pequeño como potencia. Así [08, §3] da $U=c_*w_m/\log^3(2+\ell)$ en la lista determinista de $K$ fronteras, ajustando $c_*$ por la fracción de altura y la convención de logaritmos. Cada frontera usada en [119] tiene ambos márgenes de orden $M$.

Se mantienen los tiempos físicos con sus lados en cada empalme. Los dos tramos adyacentes usan el mismo corte. La eventual desaparición de una marca al cambiar de caja sólo identifica sus dos lados en la nueva palabra. Si otra marca queda en un corte se respeta la asignación por su lado. La concatenación es libre, permite saltar filas y conservar los puntos exteriores. Las condiciones de existencia, incluidos los óptimos restringidos por duración, se pueden decidir con la palabra finita y la factibilidad de desigualdades entre los cortes y los tiempos de las marcas, incluyendo igualdades. Esto permite usar selecciones medibles donde se necesita una cadena.

## 2. Elevación conjunta y una sola testigo

En (3) hay que repetir [119, §2]. La estimación (1) de esa nota, tomada literalmente, sólo garantiza una testigo. Para una celda central de uno de los dos cortes separados en $k$, el otro está fuera de la terna. Las tres celdas caben por [08, (2)] y los márgenes. [07, (MC3)] en orientación creciente de la cara posterior da $n\asymp U$, $|2j-n|\le K\sqrt U$. Dado el prefijo completo, [100, §2] deja el peso
$$
 2^{-n}\binom nj\,{\bf1}_{\rm piso}
$$
con un único normalizador en los datos fijos. Se usan listas auxiliares en orden de generación, ordenando en tiempo sólo los prefijos utilizados. Aumentar $j$ en $h$ añade $h$ saltos en la primera vecina y quita $h$ en la segunda. El piso persiste y el cambio de $F_k$ está en $[0,h]$ en ambas versiones laterales, vale $h$ en el centro y cero fuera. Para $d/2\le h\le d$, $j+h\le n$ y el logaritmo del cociente binomial tiene módulo $O(Kd/\sqrt U+d^2/U)=o(1)$ por (1).

El máximo nuevo está en $[L+h-u,L+h]$ y supera estrictamente el viejo. Para todo prefijo de peso $a$ con corte $x$ se tiene $a+F'_k(x)\ge a+F_k(x)$. Luego cada testigo aumenta su déficit a lo sumo en $h$ al optimizar la nueva continuación. Se conservan a la vez los dos cortes separados, la disjunción y el mismo corte de salida anteriores a $k$, y los cortes, marcas y libre privado de la omisión izquierda. Las etiquetas posteriores podrían variar incluso lejos de la terna por inversión RSK. Ya no se lee allí ni una omisión ni una disjunción.

Fijadas las listas, los supremos en el centro y en el exterior de la terna tienen diferencia $c+j$ con $c$ fijo y módulo inicial $\le u$. Quedan $\le 2u+3$ posibles orígenes de cada imagen, cada uno con $h$ determinado. Se obtienen al menos $c_1 d$ imágenes por origen. Se integra en las listas antes de sumar sobre las celdas. Todos los óptimos nuevos pasan en la terna, de modo que un solo corte óptimo acota la multiplicidad por cuatro aun incluyendo los extremos. Se obtiene $K'u/d$ sin pedir regularidad en la imagen.

En la segunda línea de (4), para $B=K''d$ y $\iota=1$, se utiliza en cambio directamente [119, (1)]. Al fijar el prefijo de una cadena hasta $k$, la pregunta por otro prefijo hasta $f$ de valor $\ge C_f(y)-B$ con la disjunción exigida se decide antes de $k$. Dada la pareja de $\mathcal P(B)$, el déficit de cada prefijo hasta $y$ es $\le B$ por sustitución. Recíprocamente, si la testigo de $Z$ tiene peso $a$ hasta $y$ y $v$ después, el prefijo adicional de peso $a'$ cumple
$$
 a'+v\ge C_f(y)-B+v\ge a+v-B\ge L-2B.
$$
La misma cola es admisible para ambos por igualdad del corte con lado. La disjunción se mide por marcas en la banda, sin exigir diferencias exteriores. Se justifican así las dos inclusiones con sus respectivos presupuestos. Para $\iota=0$ basta una testigo sin requisito. Se tiene $1\le U\le w_M$ y $B/\sqrt U\le K\ell^{-\eta}$. [119, (1)] cuesta $K d/s_m$ veces la probabilidad de $Z$. [130, (1)] se aplica a $\mathcal P(2B)$ con altura $\lfloor m/2\rfloor\asymp m$ y exponente de margen menor. Aporta $(d/s_m)^4$ salvo polilogaritmos.

## 3. Copia privada y precio de omitir

Para la primera línea de (4) pongo $a=r$ y para la segunda de (5), $a=r_0$. Para duración $v=9a\lambda+O(Kw_a)$ los libres de la banda antigua y de una copia independiente están simultáneamente a distancia $\le K_1s_a$ entre sí. En efecto, $v\asymp a\ell$ y [113, §1] centra en $v+2\sqrt{9av}$ con escala $\sqrt v\,(9a)^{-1/6}\asymp s_a$. La derivada del centro es acotada. El redondeo interior y exterior a tiempos enteros, por monotonía del libre y unión polinómica, admite los extremos escogidos con los relojes y sus lados. En este rango de duraciones la transferencia de una cadena a la copia reoptimizando dentro cuesta $\le K_1s_a$ en peso. La transferencia inversa del óptimo de la copia da $L'\le L+K_1s_a$, y el incremento del déficit es $\le2K_1s_a$.

Para $a=r$, todas las cadenas a trasladar tienen presupuesto $\le K'd\le K_2s_a$ y [08, (2)] da esas duraciones, también para el óptimo inverso. La omisión sólo se exige en la caja antigua. Los dos cortes de esa cadena se mantienen en una cadena de la copia y las condiciones de $T_k,\mathcal P_\iota$ quedan fuera de la banda. Para $a=r_0$ esta misma verificación sirve para $T_k,\mathcal O_j$ a presupuesto $2D$ y para el óptimo inverso. En $\mathcal R$ se obtiene $\mathcal O_j(20b)$ completando el sufijo elegido con un prefijo libre. Por sustitución la restricción del sufijo es óptima para sus propios extremos.

En ambos ensayos se listan en la caja nueva las entradas relevantes a presupuesto $K_3s_a$, ancho $w_a\ell^\beta$, con $0<\beta<\delta/4$ suficientemente pequeño. El ancho no excede $w_M$ y el cociente de presupuesto y raíz del ancho es $\le\ell^{-\beta/3}$. Por [119, (3)] y Markov de orden alto hay $\le\ell^\beta$ celdas salvo fallo arbitrario. Subdividir a ancho $w_a$ y cubrir las salidas en la banda de duraciones da $\le K_4\ell^{2\beta}$ pares. Se trunca la lista, se quitan las regularidades conjuntas y se condiciona en la nueva caja. Los demás sucesos conservados y la lista se leen allí. La ley de la banda vieja es la de sus relojes independientes originales.

Dada la lista, [341, (2)] se aplica por par con $n=9a$, fila omitida interior, celdas de ancho $\le w_n$ y diferencia de centros $n\lambda+O(Kw_n)$. El déficit requerido es local en esa banda. A la izquierda vale $\le\ell^\zeta$ por definición de $\mathcal D_i$, con $\zeta<1/4$. A la derecha basta el umbral uno. En particular se permite una óptima que omita aunque otra óptima visite la fila. Con pérdida $\delta/3$ por par y $2\beta+\delta/3<\delta$, resultan respectivamente $\ell^{-1+\delta+4\zeta}$ y $\ell^{-1+\delta}$ salvo constantes. Una aplicación literal del ensayo canónico de [136, (3)] no cubriría estas dos condiciones.

## 4. Orden de las operaciones con omisión derecha

Antes de la copia pequeña se usa la comparación de [136, §5]. Aunque allí el enunciado global restringe más $b$, los cálculos de (6) sirven aquí. Para $n_0=\lceil\log^{12}(2+\ell)\rceil$ las filas después de $k$ caben antes de la banda pequeña. Las dos duraciones son de $n_0\lambda/2$ a $2n_0\lambda$ por [08, (2)] con $20b=o(D)$ y $n_0^{-1/3}\sqrt{\log(2+\ell)}=o(1)$. Para entrada en $[z,z+n_0\lambda)$ el tránsito queda dentro de $[z-n_0\lambda,z+4n_0\lambda]$. El otro tránsito queda enteramente fuera porque $U/(n_0\lambda)\to\infty$. Ambos cortes están en el corredor de la raíz.

Fijado el exterior del rectángulo, su cuenta tiene media $\mu=5n_0^2\lambda$. A lista de uniformes fija el óptimo de tránsito exterior es constante y el de entrada y duración restringidas es creciente en sentido débil. Ambos distan $\le20b$ entre sí en origen. Para cada cuenta central $n$ se selecciona el óptimo restringido con sus cortes usando sólo los primeros $n$ puntos. Cada uno de los $l=\lceil20n_0^3 b\rceil$ siguientes tiene probabilidad al menos $1/(10n_0)$ de caer en la fila activa durante el tránsito. Se agregan todos los aciertos a la vez. Su media es $\ge 2n_0^2 b$, así que Chernoff y unión polinómica dan un aumento $>40b$ simultáneamente, salvo fallo arbitrario. Quedan a lo sumo $l$ cuentas de origen por imagen. Para los $\lfloor D\rfloor$ aumentos siguientes desde $|n-\mu|\le\log(2+\ell)\sqrt\mu$ el costo logarítmico de razón de masas es
$$
 O\big(D\log(2+\ell)/\sqrt\mu+D^2/\mu\big)=o(1).
$$
El máximo crece a lo sumo $D$. Las cadenas y cortes siguen disponibles, con los dos ensayos privados intactos y los presupuestos $2D$ y $K_6d$ de (5). Tras retirar las listas se paga la multiplicidad en la imagen a déficit $2D$ por [119, (3)] en $k$ con ancho $\lambda\ell^\beta$. Cada celda grande intersecta $O(1+\ell^\beta/n_0)$ intervalos de entrada. El total tras truncar a $\ell^\beta$ celdas grandes y el factor $l/b$ caben en $\ell^\delta$. Las excepciones se suman con el número polinómico determinista de intervalos posibles.

Al copiar después la banda pequeña, $K_6d$ puede ser excesivo para [08, (2)] en $9r_0$ filas. Para $Q_i$ se guarda el prefijo hasta $f$ y se optimiza primero la continuación antigua. Por [08, (2)] en la raíz $|y-f\lambda|\le K w_M$, ya que $K_6d\ll s_M$. Entonces $\lambda_y=(M\lambda-y)/(M-f)$ cumple
$$
 |\lambda_y-\lambda|\le K\ell M^{-1/3},\qquad
 9r_0|\lambda_y-\lambda|\le K w_{r_0}(r_0/M)^{1/3}.
$$
Se aplica la estimación simultánea de duración con déficit cero en el sufijo y pendiente $\lambda_y$. Se obtiene el rango de §3 para esos sufijos y la pérdida $K s_{r_0}=o(d)$ cabe en $K_7d$. Éste es el paso que permite conservar $Q_i$ sin listar sus cortes en la banda pequeña.

## 5. Cierre y alcance

Sin omisión derecha se usa (3) con $20b$ y luego (4). Con ella se usa (5) antes de (3), ya en la ley restaurada, pues la redistribución de la cara posterior de $k$ podría destruir la omisión derecha. Tanto $20b/d\le 20\ell^{-2\eta}$ como $u_0/d\le K\ell^{\delta/3-\eta}$ permiten el umbral de (3). El segundo cálculo da por $i,j,k$ fijados, aparte de las excepciones,
$$
 K\ell^{-2+3\delta+4\zeta}
 \frac bD\frac{u_0}d\frac d{s_m}(d/s_m)^{4\iota}
 \le K'\ell^{-2+10\delta/3+4\zeta}\frac b{s_m}(d/s_m)^{4\iota}.
$$
La suma en $R$, a lo sumo $H$ y $K$ opciones da (2) con $4\delta+4\zeta<\epsilon$. La primera línea sólo pierde $\delta+4\zeta$ y polilogaritmos. Todos los errores arbitrarios son absorbibles porque las uniones tienen grado fijo y los términos principales están acotados inferiormente por una potencia inversa.

El resultado contempla los cortes escogidos en la caja determinista y los conjuntos de filas prefijados. Al aplicarlo a otros problemas debe verificarse por separado el pequeño déficit local de $\mathcal D_i$. El mero presupuesto global de orden $Kd$ no lo garantiza.
