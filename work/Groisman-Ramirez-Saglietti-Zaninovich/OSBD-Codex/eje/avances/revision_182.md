# Revisión adversarial de [182] · Promedios de campos

**13 de diciembre de 2026. Dictamen favorable.** Revisé [182](182_promedios_de_campos_y_compactos_fuera_del_origen.md), versión df345ed1063f. Tomé [181](181_estabilidad_media_de_todas_las_cajas.md), versión 062106855c96, §1 como entrada para el compacto general. La prueba del compacto separado de cero se sostiene independientemente de [181], usando la propiedad de las restricciones disjuntas de [180, §1]. Verifiqué ambas condiciones suficientes y la transferencia casi segura. No encontré una brecha.

## 1. Compacto general

Para $S=\lceil K^{2/3}\rceil$ cada clase tiene $J\ge\lfloor L/S\rfloor\ge L/(4K^{2/3})$ en los dos regímenes para $n$ grande. La separación es admisible en [181, §1]. Aplicando esa entrada con $2B$ y conservando exactamente la región indicada, la comparación a precisión $\xi$ cubre todos los vértices necesarios para interpolar en $\mathcal D_B$, salvo a lo sumo $\xi J$ índices. La interpolación es una combinación convexa con pesos idénticos para las dos versiones. El costo de comparar promedios es a lo sumo $\xi+2\xi$, usando $|F|\le1$ en cada índice exceptuado.

En una fila común, $|r|>\delta K$ da separación de centros al menos $\delta\ell |k-k'|/4$ y la suma de radios es a lo sumo $4M\ell K^{2/3}\Lambda^{1/3}$. Sirve por tanto $C_2>16M/\delta$ en la separación de rangos de [182, §2]. Con los complementos privados hay independencia de los sistemas completos dentro de cada subclase. Las pruebas de las copias tienen las mismas medias que en los campos canónicos por igualdad de ley marginal, incluida la convención de cero en vértices inválidos. Esto se aplica antes de imponer el éxito de [181].

Si $J\ge C_1\Lambda^2$, las subclases tienen cardinal $h\ge c J/\Lambda^{1/3}$. En [171, (5)] usamos $M=2$, $v=4$ para las pruebas centradas por sus propias medias y $x=C_3\Lambda$. Para $C_3$ fijo grande el error es $O(\Lambda^{-1/3})<\xi$ eventualmente y el fallo es $\le2e^{-C_3\Lambda}$. Se ponderan las subclases por $h/J$ y las clases por $J/L$. La cota de sesgo de [172, (5)] es puntual y no requiere la condición de longitud de esa nota. El error acumulado hasta los promedios canónicos es $\le4\xi+o(1)$.

## 2. Filas y evento local lejos de cero

Cada vértice vecino de un punto de $\mathcal D_{B,\rho}$ dista a lo sumo $1/k$ por coordenada, por lo que queda en $\mathcal D_{2B,\rho/2}$ para $k$ grande. En este último dominio,
$$
 \frac{k}{4B}\le j-i\le4Bk+1,\qquad |i|,|j|\le 2Bk+1.
$$
En el componente negativo, $r\le j\le-\rho k/2$. En el positivo, $r\ge i+1>\rho k/2$. Esto justifica el margen $\rho k/3$ de [182, (4)] para ambos componentes a la vez. Son las filas de las visitas canónicas. El cambio a OSBD se hace al final por comparación.

Denoto por $T_k(R)$ la región de (4). Para la medibilidad del evento malo basta enumerar los pares $(i,j)$ posibles, que son deterministas y finitos. Para cada par, en el cuadrado espacial se separan los puntos de cambio de admisibilidad de las marcas de $T_k(R)$ y los intervalos abiertos entre ellos, como en [176, §1]. Los puntos de cambio son $(t_*-i\ell_k)/w_k$ en $x$ y $(t_*-j\ell_k)/w_k$ en $y$. En cada celda se comprueba la viabilidad y, si hay cadenas, se compara la longitud máxima con la máxima entre las que usan una marca exterior al radio $R/2$. Una igualdad de máximos viables basta para declarar el fallo. Esto incluye los empates y las puntas cerradas. Se obtiene medibilidad en la propia restricción.

## 3. Cota de salida y nivel superior

Para las cajas consultadas la pendiente efectiva es $\ell_k(1+O_B(k^{-1/3}))$. Por [167, (1)] y [168, (4)] con déficit cero, la viabilidad y la desviación temporal de todo corte respecto de la recta por las puntas se controlan simultáneamente, la última por $C_{A'}\ell(\Lambda^{1/3}k^{2/3}+\Lambda)$. Para marcas se usan los cortes adyacentes con el costo de un paso de fila. La recta tiene posición de módulo $\le2B$. Así se fija el coeficiente $C_{A'}$ del radio superior **antes** de estimar (5), para los originales y para cada sistema copiado por su ley marginal.

El último radio diádico es a lo sumo $2C_{A'}\Lambda^{1/3}$ eventualmente para todo $R_0$ fijo. En particular $R^3\le C\log k$ con $C$ independiente de $R_0$, pues $k\ge n^a$. La comparación de [87, (1)] con tamaño $k$ y pendiente $\ell_k$ cubre el dominio ampliado de [182, §3] con fallo $O(k^{-\alpha})\le C'e^{-cR^3}$. Para el residuo del paisaje se puede usar [87, (13)] con radio diádico comparable a un múltiplo grande de $R$, paso comparable a $R^{-12}$ y $M\le R^2$. La condición de separación temporal se cumple pues el producto del radio por la raíz cúbica del paso es $O(R^{-3})$. El error es $O(R^{-2}\log^{2/3} R)$. Las duraciones de la red permanecen en $[1/(8B),4B+6]$ y hay $O_B(R^{52})$ puntos. Las colas puntuales a nivel $\varepsilon R^2/4$ y la de $M$ en [87, §6] permiten absorber esta unión en $C'e^{-c'R^3}$. Así se justifica el uso de [176, (4)] con las constantes ampliadas.

En el primer cruce de radio $R/2$ se toma el corte de [176, §3] con $i\le p_+\le p_-\le j$ y $p_--p_+\in\{0,1\}$. Las posiciones de corte tienen módulos entre $R/2-1$ y $R/2+1$. Las cajas extendidas van de $i-k$ a $p_-$ y de $p_+$ a $j+k$, con duraciones normalizadas entre uno y $4B+2$. Se usa la evaluación del campo en los niveles enteros divididos por $k$. Como el tiempo físico se parte sin solapamiento, el centro extra por la eventual fila compartida es $(p_--p_+)c_{\ell_k}$, de orden $k^{-1/3}$ tras normalizar por [57, (2)].

Para $R\ge4(1+2B)$ la penalización combinada es al menos $R^2/[8(4B+5)]$. El óptimo original es al menos $-64B^3-\varepsilon R^2$ por la separación temporal y el diámetro espacial. Basta $5\varepsilon<1/[8(4B+5)]$ y luego $R_0$ suficientemente grande para excluir del óptimo cualquier cadena que salga del radio mitad. El máximo restringido coincide entonces con el global y todos sus realizadores son óptimos globales. Esto demuestra (5). Los enlaces pueden cruzar la fila cero, pero sólo se utilizaron en la cota marginal de probabilidad. El evento ensayado sigue siendo el de §2 de esta revisión.

## 4. Independencia, recuento y descenso de radios

En cada fila común a $T_k(R)$ y $T_{k'}(R)$ la separación de centros es al menos
$$
 \frac{|r|\ell |k-k'|}{4K}\ge\frac{\rho\ell |k-k'|}{12},
 \qquad R(w_k+w_{k'})\le4R\ell K^{2/3}.
$$
Así $N_R=\lceil C_\rho R\rceil$ con $C_\rho>48/\rho$ garantiza disjunción para rangos congruentes. Esto vale en filas negativas por el módulo. Se usa un sistema por $k$ en todos los radios. Para las copias se conserva exactamente $T_k(R_0)$ y se completa una vez con un sistema privado. A nivel $R$ las restricciones a tubos disjuntos siguen siendo independientes por [180, §1]. No se requiere que las clases de rangos estén anidadas.

Sea $I_{k,R}$ el indicador malo. En una subclase $\mathcal B$, con fallo a lo sumo $e^{-x}$, el producto de los momentos exponenciales de [182, §4] da
$$
 \sum_{k\in\mathcal B} I_{k,R}
 \le\frac{2}{cR^3}\left(C'e^{-cR^3/2}|\mathcal B|+x\right).
$$
Se toma $x=C_3\Lambda$ y se suman los topes de las $N_R$ subclases. La parte con $x$ cuesta $O(\Lambda/R^2)$ por nivel. Al sumar sobre la lista geométrica la proporción con algún fallo es a lo sumo
$$
 C'\sum_{l\ge0}e^{-c(2^lR_0)^3/2}
                   +C''\Lambda/(JR_0^2).
$$
Se puede aumentar $R_0$ según la precisión y el exponente de fallo ya fijados, y después pedir $J\ge C'''\Lambda$. Esto da proporción $\le\xi$ en cada sistema. No se condiciona en el acierto superior ni se usa independencia entre radios.

En el acierto superior un óptimo original es óptimo en el mayor tubo. Para los índices sin fallo en ningún nivel, dicho óptimo cabe en el siguiente tubo y sigue siendo óptimo allí. La iteración en cada sistema da igualdad con su máximo en $T_k(R_0)$. Es el mismo máximo en ambos por la coincidencia de las restricciones. Se pierden a lo sumo $2\xi J$ índices, con costo $4\xi$ en los promedios. Las copias completas son independientes por rangos módulo $N_{R_0}$ fijo. En [171, (5)] ahora basta hacer grande la constante de $J\ge C'''\Lambda$ para obtener error $\xi$ con $x=C_3\Lambda$. La cota de sesgo [172, (5)] se aplica componiendo $F$ con la restricción desde $\mathcal D_B$. Queda un costo $5\xi+o(1)$.

## 5. Simultaneidad y límite

Las uniones sobre escalas, orígenes enteros, intervalos, clases y subclases son polinómicas. Se pueden contar de antemano hasta $K$ radios y $K$ subclases, y aumentar el exponente para las aplicaciones marginales a los sistemas copiados. Fijados $\xi<\eta/6$ y los exponentes, se elige la constante de longitud al final. Los eventos que controlan los promedios canónicos son medibles en los relojes originales y contienen, al levantar a la extensión, los aciertos conjuntos usados para deducirlos. Luego [170, (4)] en el compacto ampliado da costo $o(1)$ simultáneo en los vértices para las elecciones permitidas según los relojes.

Los interiores de los $\mathcal D_{B,1/B}$ agotan el dominio abierto de [182, §1] separado de la fila cero en cada compacto. La prueba de [172, §4] se aplica también allí mediante las pruebas numerables, precisiones que decrecen a cero y Borel–Cantelli. Se conserva la cota para interpolar con la malla y unidades cuantitativas por [172, (4)] y [170, (4)], independientes de la longitud de la muestra. Para las extensiones cualitativas basta la tensión de las medidas canónicas y la equicontinuidad de los compactos de funciones en cada dominio ampliado, como en [172, §4]. La constante en el resultado con un solo logaritmo puede depender de la separación fija $\rho$.
