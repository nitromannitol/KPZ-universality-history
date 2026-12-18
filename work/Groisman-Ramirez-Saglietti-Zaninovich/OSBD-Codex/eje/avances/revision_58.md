# Revisión independiente del campo de visitas obligatorias

**13 de diciembre de 2026. Dictamen favorable a [58, (1)–(8)](58_campo_de_visitas.md)**, versión SHA-256 f7c333c22a9025e01bc090485e7176d9c0731787a670ba91b952dbeed6649205. Verifiqué las hipótesis y las normalizaciones en las fuentes públicas. El paso a la ley conjunta se justifica con [DZ, Teo. 1.3]. La desigualdad de composición y los momentos de franjas bastan para el encierro. No encontré una implicación inválida. Los §§6–7 de este dictamen añaden versiones con convergencia casi segura en otro acoplamiento, momentos locales de los campos finitos y estabilidad ante cambios de puntas.

Uso las visitas a todas las filas, en el orden de [44, §2], con relojes de Poisson independientes de tasa uno en toda la recta y sin condicionar en la viabilidad. Las entradas internas son [44, (2), (4)], [55, §1] y [57, (1)–(2)] para la forma de [56, (1)–(2)]. El acoplamiento final conserva la ley conjunta de los relojes en cada índice de la sucesión. La transferencia a un modelo con opciones adicionales a las visitas requiere controlar esas opciones por separado.

## 1. Verificación de las fuentes y las escalas

Consulté las versiones arXiv 1812.00309v7 y 2412.13032v3.

* [Dauvergne, Ortmann y Virág, Teorema 1.3, pp. 3–4](https://arxiv.org/pdf/1812.00309v7#page=3) da una aproximación a la hoja de Airy $\mathcal S$ con error de norma en compactos que tiende a cero en todos los momentos fijos. La definición de la hoja escalada y la [Definición 1.4, p. 5](https://arxiv.org/pdf/1812.00309v7#page=5) identifican su escala para cada intervalo de tiempo. La [Proposición 10.6, p. 58](https://arxiv.org/pdf/1812.00309v7#page=58) controla el paisaje **después de agregar** $(x-y)^2/(t-s)$. Para la hoja en una caja fija se puede restar esa parábola a costo acotado. La [consecuencia global 10.7, p. 59](https://arxiv.org/pdf/1812.00309v7#page=59) permite además controlar los perfiles al infinito.
* En [Dauvergne y Zhang, (2), p. 2](https://arxiv.org/pdf/2412.13032v3#page=2), $\mathrm{UC}_0$ exige semicontinuidad superior, algún valor finito y $\limsup_{|x|\to\infty}f(x)/x^2\le0$. Su [fórmula (6), p. 4](https://arxiv.org/pdf/2412.13032v3#page=4) da la ley del punto fijo con la entrada en la primera coordenada espacial del paisaje. El [Teorema 1.3 y la Observación 1.4, p. 5](https://arxiv.org/pdf/2412.13032v3#page=5) requieren la marginal de salida a **un tiempo por vez** por cada entrada de $\mathrm{NW}$, junto con independencia de incrementos, monotonía entre tiempos y conmutación con traslaciones verticales racionales. La caracterización produce una representación simultánea. El [Teorema 1.1, p. 4](https://arxiv.org/pdf/2412.13032v3#page=4) exigiría de entrada marginales a varios tiempos con una misma fuente puntual.

Para comprobar la normalización, se enumeran las $d$ filas brownianas en orden de recorrido con etiquetas $d,\ldots,1$. Reetiquetar así preserva su ley conjunta. Se retira la deriva $V$ y se divide el tiempo físico por $d\ell$. Los extremos, con el origen de la franja descontado, quedan en $2x d^{-1/3}$ y $1+2y d^{-1/3}$. La parte de la tangente de referencia que queda al retirar la deriva es
$$
 2d\sqrt\ell+2\sqrt\ell\,d^{2/3}(y-x).
$$
Dividida por $\sqrt{d\ell}$ da $2\sqrt d+2d^{1/6}(y-x)$, y $\sqrt{d\ell}/s_d=d^{1/6}$. Resulta exactamente [28, (1)], en la orientación de [DOV, Teo. 1.3].

Para los índices $i,j$ de [58, (1)] se traslada el origen por $i\ell$, con $d=j-i$. Se tiene
$$
 \left|\frac dK-(t-s)\right|\le K^{-1},\qquad
 \frac{w_K}{w_d}=(d/K)^{-2/3},\qquad \frac{s_d}{s_K}=(d/K)^{1/3}.
$$
Esto prueba (4) en cualquier compacto espacial fijo de la franja para $K$ suficientemente grande y explica la escala $(t-s)^{1/3}$ en el límite. El centro real es exactamente $d g(\ell)+b_\ell(V-d\ell)$, aditivo también con las partes enteras de los índices. Los cambios de escala y origen en (4) dan identidades marginales por franja. Las identidades entre franjas que se solapan se estudiarán en los relojes originales.

## 2. Momentos y comparación antes de seleccionar las puntas

En cualquier rectángulo fijo de parámetros y en los enlaces de §4 de [58], se puede tomar por ejemplo el exponente $\nu+1$ en [57] y por tanto $\nu+4$ en [55]. Ello cubre todos los múltiplos fijos de $K\le\ell^\nu$ para $\ell$ grande. Con $b_\ell$ determinista, la modificación del centro normalizado en una ventana de diámetro $R$ cuesta por [57, (1)] a lo sumo
$$
 C(\widetilde e_d+R\sqrt{\widetilde e_d})=o(1)
$$
para $R$ fijo. La cota incluye $d<m_0$ con los centros de referencia en esas alturas. Para $d\ge m_0$ esto y [55, §1, partes 1 y 3] dan (3) y la comparación (B).

Para $d<m_0$, basta $d$ mayor que un umbral fijo según $R$ para que $V\ge d\ell/2$ y la ventana física mida $O(d\ell)$. Si $t_h$ son los cortes de un óptimo libre y $L=C_A\log\ell$, reemplazarlos por
$$
 (1-2L/\ell)t_h+(2L/\ell)(u+hV/d)
$$
conserva las puntas, da al menos $L$ en cada fila y mueve cada corte a lo sumo $C dL$. Las cotas de vacío y exceso de Poisson sobre intervalos de extremos enteros, redondeando hacia dentro y hacia fuera respectivamente, son simultáneas en esta ventana. Aplican por ello a los cortes seleccionados por el óptimo. La pérdida por visitas y el error del acoplamiento por filas de [44, §3], después de dividir por $s_d$, cuestan respectivamente
$$
 O_A(d^{5/3}\ell^{-1/2}\log\ell),\qquad O(d^{2/3}\ell^{-19/100}).
$$
Ambos son $o(1)$ con margen de potencia hasta $m_0$. El piso polinómico, las cuentas y los supremos brownianos absorben las excepciones por Cauchy–Schwarz aumentando la potencia de fallo. Así se obtiene la comparación en norma con momentos en la parte baja del rango. Las cotas de la referencia usadas en §1 son uniformes para $d$ suficientemente grande según el compacto y el momento. Esta verificación cubre incluso $K\to\infty$ más lento que toda potencia positiva de $\ell$.

## 3. Paso del vector racional al operador

El producto $\mathbb R^{U\cap\mathbb Q^4}$ es polaco. Para cada coordenada se tiene tensión por (3)–(4) y el reemplazo por cero de los valores no finitos. Los índices iniciales de la sucesión son finitos en número para cada coordenada y se pueden incluir al agrandar el intervalo compacto respectivo. Una elección de errores sumables da tensión en el producto. En toda lista finita de coordenadas la ley con piso y la del vector modificado se pueden acoplar con igualdad salvo probabilidad $o(1)$ por [44, §2]. Para un límite subsucesional $M$ comprobé los siguientes pasos.

La clase $\mathrm{NW}$ consta de entradas con soporte finito no vacío en $\mathbb Q$, alturas racionales allí y valor $-\infty$ fuera del soporte.

**Marginal de salida.** Para $f\in\mathrm{NW}$, $s<t$ racionales, $y_1,\ldots,y_j$ racionales distintos y $a_1,\ldots,a_j$ reales, el escalar
$$
 \max_{x\in\operatorname{supp} f,\ 1\le h\le j}
              \big(f(x)+M(x,s;y_h,t)-a_h\big)
$$
es una función continua de una lista finita del vector. En la comparación antes del límite se trasladan los soportes mediante el factor $\tau^{-2/3}$ de (4) y se dividen alturas y umbral por $\tau^{1/3}$. El costo de (B) se multiplica por $\tau^{1/3}$ al volver. Las posiciones propias pueden ser irracionales y variables, lo que permite §2. El error de prueba $d_n$ tiende a cero y [29, (4)] con margen $\sqrt{d_n}+1/n$ transfiere la distribución del escalar en los puntos de continuidad de ambas leyes límite. La referencia converge por §1, incluyendo los argumentos móviles en un compacto. Esto identifica la ley escalar completa. Su función de distribución en cero da la probabilidad conjunta de que cada salida sea $\le a_h$, aun si hubiese un átomo en cero.

Se recupera así la ley de un perfil en $\mathbb Q$ para cada $f$, coincidente con la de una función continua del espacio $\mathrm{UC}_0$. Para la condición al infinito basta que el soporte de $f$ sea finito y que para $s<t$ fijos el error de la parábola del paisaje sea de crecimiento polilogarítmico en la salida, como en [DOV, Cor. 10.7]. La restricción de $C(\mathbb R)$ a las coordenadas racionales es una inyección continua entre espacios polacos, con imagen boreliana e inversa medible en la imagen. La condición al infinito en funciones continuas se detecta también con salidas racionales. La extensión de (5) puede por tanto construirse como función medible del vector de esa franja. Hay sólo una cantidad numerable de $f,s,t$. El perfil vacío está fuera de $\mathrm{NW}$ por [DZ, (2)]. Para $s=t$ la identidad sobre $\mathrm{NW}$ da la marginal inicial.

**Independencia.** A cada intervalo $(s,t]$ le corresponden las filas $(\lfloor Ks\rfloor,\lfloor Kt\rfloor]$. Intervalos de interiores disjuntos usan conjuntos disjuntos de filas, aun cuando se toque una punta. La independencia pasa al límite probando productos de funciones continuas acotadas de listas finitas y luego generando las sigma-álgebras. Vale incluso para el campo racional entero hasta un tiempo $r$ frente al campo entero desde $r$, permitiendo solapamientos dentro de cada familia. Esta versión cubre directamente el condicionamiento en el pasado de la [demostración de DZ, pp. 29–30, (31)–(32)](https://arxiv.org/pdf/2412.13032v3#page=29). El paso a los operadores conserva dicha independencia porque cada extensión usa sólo su propia franja.

**Orden y traslación.** Para cada terna racional con tiempos estrictamente crecientes, la concatenación emplea el mismo corte físico en ambos tramos. Casi seguramente no coinciden tiempos de marcas de filas distintas, simultáneamente en todas las filas. En el evento de viabilidad de la terna vale (6) sin error por [44, (2)] y la aditividad del centro. El conjunto de triples de valores que satisfacen la desigualdad es cerrado, así que tiene probabilidad uno en el límite. Se intersecta sobre todas las ternas racionales. Para $s<r<t$, si $g_0\le\mathcal K_{s,r}f$, entonces para cada $u$ de su soporte y $y$ racional
$$
 g_0(u)+M(u,r;y,t)
 \le\max_x\{f(x)+M(x,s;u,r)+M(u,r;y,t)\}
 \le\mathcal K_{s,t}f(y).
$$
Se maximiza en $u$ y se extiende por continuidad. Para $s=r$ basta el orden de entradas en el máximo. La conmutación con traslaciones verticales racionales es una identidad en el mismo vector $M$ por la definición de (5). La sola igualdad de leyes de los perfiles desplazados sería insuficiente.

Esto verifica las cuatro hipótesis de [DZ, Teo. 1.3]. En su representación simultánea, la entrada de altura cero en $x\in\mathbb Q$ y $-\infty$ en el resto devuelve $M(x,s;y,t)$ en cada $y\in\mathbb Q$. Por tanto el límite del vector tiene la **ley conjunta** de la restricción del paisaje. La identificación vale para toda subsucesión. Hasta aplicar el teorema externo sólo se había identificado por comparación la ley marginal de cada perfil de salida.

## 4. Controles entre los puntos de malla

Escribamos $s_{l+1}=s_l+j\delta_l/8$ con $0\le j\le7$ entero. Esto vale también en tiempos negativos por la convención de parte entera. Los incrementos de los dos enlaces internos de [58, §4] son $(7+j)\delta_l/8$ y $(14-j)\delta_l/8$, y los de los finales están entre $\delta_L$ y $2\delta_L$. El desplazamiento espacial es a lo sumo $a_l$. Los redondeos cambian el número de filas en menos de una respecto de la duración multiplicada por $K$. Como $K\delta_l\ge\sqrt K$, resultan
$$
 K\delta_l/2\le d\le3K\delta_l,\quad
 (K/d)^{2/3}a_l\le2^{2/3},\quad
 \left|\frac{V}{d\ell}-1\right|\le C d^{-1/3}.
$$
La ventana física total y la lista de filas caben en intervalos polinómicos. La viabilidad de todos estos pares se garantiza con un único evento de [44, §2] de fallo $O_A(\ell^{-A})$ para cada $A$ fijo.

La malla de nivel $l$ tiene $O_{M_0}(\delta_l^{-5/3})$ puntos. Incluso contando el producto de dos mallas consecutivas hay $O_{M_0}(\delta_l^{-10/3})$ posibilidades, de las que se ensayan sólo los enlaces permitidos. En el nivel final $K<64\delta_L^{-2}$, así que al multiplicar la cardinalidad de esa malla por $O_{M_0}(K)$ filas quedan $O_{M_0}(\delta_L^{-11/3})$ opciones. Fijados la celda y el índice entero de la punta, todos los tiempos del paisaje que dan ese índice requieren la misma prueba en un único intervalo de tamaño propio acotado. Basta tomar la celda espacial cerrada para incluir sus posibles valores. La traslación de la ventana es determinista para cada prueba.

En unidades de $s_K$ cada norma tiene cota en $L^k$ de orden $\delta_l^{1/3}$ por (3). Con la cota común de $C_{M_0}\delta_l^{-4}$ pruebas, el fallo al nivel $\delta_l^{1/4}$ es $\le C_{k,M_0}\delta_l^{k/12-4}$. Para $k=72$ la suma sobre $l_0\le l\le L$ es $O_{M_0}(\delta_{l_0}^2)$. La concatenación se usa únicamente tras recuperar los pesos viables y cuesta en cada dirección a lo sumo $\sum_{l\ge l_0}\delta_l^{1/4}$. Esto justifica (7) sin inferir una cota para extremos aleatorios a partir de una cota puntual.

## 5. Acoplamiento, encierro y topología

La representación de Skorohod del vector racional modificado se puede levantar a los relojes. El espacio de medidas puntuales localmente finitas de la recta, repetido en todas las filas de $\mathbb Z$, es boreliano estándar. Para cada índice se usa la distribución condicional del ambiente completo dado su vector. Esa distribución está concentrada en la fibra correcta para casi todo vector, por medibilidad de éste. Basta tomar el producto de estos núcleos condicionales dado el acoplamiento de vectores. La extensión continua del límite en $U$ es medible por el mismo argumento de restricción que en §3. En una lista racional finita se recupera convergencia **en probabilidad** para los valores crudos. En esta construcción no se presupone sumabilidad de las probabilidades de inviabilidad a lo largo de una sucesión arbitrariamente lenta.

Para un compacto no vacío $\mathcal C\subset U$ sea $\gamma=\min_{\mathcal C}(t-s)>0$. Con $4\delta_l<\gamma/2$ todos los pares interiores y exteriores de (8) quedan en un compacto fijo $\mathcal C'$ de separación temporal al menos $\gamma/2$, válido para todos esos niveles. Para el lado inferior de (8) se concatenan los enlaces $p\to p_l^+$ y $q_l^-\to q$ con el óptimo interior. Esto asegura también viabilidad de $(p;q)$. Para el superior se prolonga el óptimo de $(p;q)$ en los dos extremos. Las dos desigualdades siguen de la misma superaditividad y del límite inferior de (7) en ambos lados.

Si $E_{n,l}$ es el máximo de las discrepancias crudas sobre los pares racionales de (8) al índice $n$, para $l$ fijo se tiene $E_{n,l}\to0$ en probabilidad. Fuera de los fallos de (7) y de viabilidad,
$$
 \sup_{\mathcal C}|\mathcal H_{\ell,K}-\mathcal L|
 \le E_{n,l}+2C\delta_l^{1/4}
                   +\omega_{\mathcal L,\mathcal C'}(C a_l).
$$
Se toma primero el límite superior en $n$ y después $l\to\infty$. El fallo residual $O_{M_0}(\delta_l^2)$ y el módulo de continuidad desaparecen. Sólo el último nivel de los enlaces dependía de $K$. El nivel que usa la convergencia del vector racional permanece fijo durante el primer límite.

Para un compacto dado, los sucesos de que el supremo de la discrepancia exceda un umbral son proyecciones de borelianos sobre un espacio boreliano estándar, por tanto universalmente medibles. Se pueden tomar los espacios completados. La interpolación multilineal global de [58, §5] es una función aleatoria de $C(U)$ por sus evaluaciones, con la topología uniforme en compactos. En cada compacto sólo necesita vértices de una ampliación fija dentro de $U$ para índices suficientemente grandes. Los pesos de la interpolación son no negativos y de suma uno. Esto justifica el paso al límite allí. Una sucesión creciente de compactos que contienen finalmente a cada compacto de $U$ da la convergencia en probabilidad de las interpolaciones en la métrica local bajo el acoplamiento y, en particular, la convergencia en ley afirmada en [58, §5].

## 6. Dos refuerzos de (2)

**Convergencia casi segura en un nuevo acoplamiento.** Tomemos $C_j=[-j,j]^4\cap\{t-s\ge1/j\}$, $j\ge1$. Sean $F_n$ las interpolaciones y
$$
 Z_{n,j}=\min\left(1,\sup_{C_j}|\mathcal H_{\ell,K}-F_n|\right).
$$
Por §5 se tiene $Z_{n,j}\to0$ en probabilidad para cada $j$. Se pueden escoger versiones borelianas de estos escalares en el espacio original de los relojes, pues son medibles en la compleción de su ley. Por tanto
$$
 (F_n,(Z_{n,j})_{j\ge1})\ \Longrightarrow
                 (\mathcal L,0)
     \quad\text{en } C(U)\times[0,1]^{\mathbb N}.
$$
Aplicamos Skorohod en este espacio polaco y recuperamos los ambientes completos por desintegración dado el par, como en §5. La igualdad con los supremos verdaderos vale casi seguramente para todos los $n,j$ por numerabilidad. Así en este segundo acoplamiento los campos crudos convergen casi seguramente de manera uniforme en **todo compacto** de $U$. En particular en cada compacto los pesos son finalmente viables casi seguramente. Esta conclusión usa la libertad de acoplar los distintos índices de la sucesión.

**Momentos de las versiones finitas.** Sustituyamos el peso crudo en (1) por el de piso de [55] o por $K^0$, con el mismo centro. En cada compacto fijo la norma del campo resultante tiene momentos uniformes de todos los órdenes fijos para $n$ grande. En efecto, fijemos un nivel inicial $l_0$ como en §5. Sea $B_{n,l}$ el máximo de las normas de los enlaces de nivel $l$ con piso, en unidades de $s_K$. La cuenta de §4 da
$$
 \|B_{n,l}\|_{L^k}\le C_{k,M_0}\delta_l^{1/3-4/k}.
$$
Para $k>12$ esta cota es sumable. En el evento de viabilidad simultánea, (8) con el costo aleatorio $2\sum_{l=l_0}^{L}B_{n,l}$ en lugar de $2C\delta_{l_0}^{1/4}$ acota la norma por ese costo más la mayor norma de la lista racional fija de nivel $l_0$. Esta última tiene momentos por (3)–(4). En el complemento basta sumar las marcas de la ventana abarcadora y acotar los centros y el piso por polinomios de $\ell$ usando [57, (2)]. Se absorbe el fallo de potencia arbitraria por Cauchy–Schwarz. Al aumentar $k$ se obtienen todos los órdenes pedidos. El paisaje tiene todos esos momentos en el compacto por [DOV, Prop. 10.6]. Por integrabilidad uniforme, (2) vale también en $L^p$ de la norma de la diferencia para estas versiones finitas, $1\le p<\infty$. La afirmación de momentos excluye el peso con valor $-\infty$.

## 7. Estabilidad respecto de puntas y filas

En el acoplamiento de (2) se pueden abrir una o ambas puntas del intervalo físico conservando el mismo paisaje. Para todo par de la ventana, el peso con cualquier convención intermedia está entre los de los intervalos cerrados $[u+1,v-1]$ y $[u,v]$. En el inferior el cambio de argumentos espaciales es $(1/w_K,-1/w_K)$ y el costo de ajustar el centro es a lo sumo $2|b_\ell|/s_K=o(1)$. Ambos campos se controlan en una ampliación compacta fija. La continuidad del paisaje da el resultado uniforme aun cuando se elijan las puntas según los relojes. Esta comparación evita estimar la pérdida de visitas por el número de marcas que se excluyen.

También se pueden usar filas inicial y final $i',j'$ que difieran de $i,j$ en un número acotado, **conservando los tiempos físicos**. Basta evaluar (1) en los argumentos
$$
 \left(x+\frac{(i-i')\ell}{w_K},\,\frac{i'+1/2}{K}\,;\,
       y+\frac{(j-j')\ell}{w_K},\,\frac{j'+1/2}{K}\right).
$$
El cambio espacial es $O(K^{-2/3})$ y el temporal $O(K^{-1})$. Incluso si se retiene el centro de los índices viejos el costo adicional es $O(|c_\ell|/s_K)=O(K^{-1/3})$ por [57, (2)]. Esta conclusión se refiere al máximo que visita todas las filas del nuevo intervalo. Una alteración de los tiempos físicos de orden $\ell$ exigiría revisar también el término $b_\ell(v-u)$.
