# Conteo de omisiones centrado por la duración canónica

**13 de diciembre de 2026.** Se conserva el término lineal de [05, (1)]. El objetivo es retirar la pérdida $q M^{-1/3}$ en el conteo. Se usan la descripción de saltos, la ley de fibras, la energía y las pruebas de regularidad de [05], con cuatro cambios que se precisan aquí.

## 1. Resultado y término lineal

Caja determinista de $M$ filas de Poisson independientes de tasa uno, duración $M\lambda$, $\lambda\asymp\ell$, $\ell^{1+c}\le M\le C\ell^6$ para $c>0$ y $C$ fijos. Se toma un intervalo determinista $J$, $|J|\ge M/2$ con márgenes $\ge c_0M$ para $c_0>0$ fijo. Sea $N_J$ la cuenta de filas omitidas en $J$ por la canónica libre inferior, $V_J$ la duración entre sus últimos cruces de los bordes de $J$, y
$$
 D=\sqrt\lambda,\qquad q=M/\lambda,\qquad
 p(\lambda)=(1+D)^{-2},\qquad \mu=1+D^{-1}.
$$
Con $K$ permitiendo polilogaritmos y las constantes de los compactos fijos, se tiene para cada $\epsilon>0$
$$
 \mathbb E\left|N_J-p(\lambda)|J|-p'(\lambda)(V_J-\lambda |J|)\right|
       \le C_\epsilon\ell^\epsilon\sqrt q .                       \tag{1}
$$
Aquí $p'(\lambda)=-p^2\mu$. La lectura de $V_J$ es en la misma canónica que la del conteo.

En [05, §1] se suman por predecesor $h\in J$ y desplazamiento $b\le n_0=\lceil\Lambda^{12}\rceil$ las recompensas
$$
 g_p(b)=(b-1)_+-2pb+p^2(b+1).
$$
Escribamos $Y_J$ para esa suma. Fuera de una excepción de potencia arbitraria la suma de $(b-1)_+$ da $N_J$ con error $\le K$ y la suma de $b$ da $|J|$ con el mismo error. La cantidad de saltos contados da el peso de la restricción a $J$ con error acotado. Por [08, §§1–2] en los cortes elegidos por la canónica,
$$
 \left|L_J-(\lambda+2D)|J|-\mu(V_J-\lambda |J|)\right|
 \le K s_M,\qquad s_M=D M^{1/3}.
$$
En efecto $\big|V_J-\lambda|J|\big|\le K\lambda M^{2/3}$ por duración, y el resto cuadrático de la forma libre es $\le K s_M$ por [08, (1)] y la cola inferior en pendientes comparables. Como $p^2(1+\lambda+2D)=p$ y $p^2s_M=O(\sqrt q)$, la diferencia entre la variable dentro del módulo en (1) y $Y_J$ tiene primera media $\le K\sqrt q$. Los fallos se pagan por momentos polinómicos. Basta acotar $\mathbb E|Y_J|$. En la cuenta anterior se ha retenido la corrección de primer orden en la pendiente, que deja de ser despreciable para $M\gg\ell^3$.

## 2. Escalas y costo energético

Se mantiene toda la notación de [05, §§2–5]. El estado marcado en tiempo inverso tiene perfil $y_i=A_i-A_{i-1}$ y etiqueta de la canónica. Para una inserción en tiempo $z$, la medida $d\nu_z$ suma en $h\in J$ la ley ordinaria en el evento pivote de predecesor $h$. La acción sobre un test $f$ después del traslado de aristas es
$$
 \int W f(T_h y,h)\,d\nu_z,\qquad
 W=\sum_{j=0}^{n_0}g_p(j)W_j,\quad
 W_j={\bf1}_{\{U_j=V_j=0\}}.
$$
Aquí $U_j=A_{h+j}-A_h$, $V_j=C_h-C_{h+j}$ en el corte temporal, distintos de la duración $V_J$ de §1. Se usan [05, (2)–(4)] sin cambio. La masa integrada de los pivotes es $\le C M\lambda$ por Mecke. El costo de la martingala y del traslado, en segundo momento o en norma dual cuadrática integrada respectivamente, es $\le K q$. En efecto la cota por fila de [08, §5] para las omisiones de las filas de $J$ y sus vecinas es uniforme en este rango y no depende de la nueva cuenta.

Las fibras de [05, (5)] se toman a tamaños $n=2^i n_0$ hasta el mayor $n_*\le\sqrt q$, de modo que
$$
 n_*\asymp\sqrt q,\qquad n_*\le C' M^{5/12}.                      \tag{2}
$$
La condición de extremo en el intervalo de índices se cumple por los márgenes. La suma de los gastos por escala podrá llevar un polilogaritmo.

**Reducir la multiplicidad de la proyección.** Sea $E=\{U_{n_0}\ge1\}$. Se usa también para las fibras de tamaño $2n$. En una fibra cualquiera de tamaño $n\ge n_0$ se puede restringir a $E$, si es no vacía. Se añade sólo un piso $U_{n_0}\ge1$, y en la fibra inicial lo decide el extremo. La prueba de [05, (7)] para dos caminos con barreras fijas sigue valiendo. La barrera adicional se incorpora al menor recorrido posible del camino inferior. Los giros dobles se mantienen y su descomposición en dos simples, primero en la curva libre, sigue respetando la nueva pared.

Para una familia exterior de fibras y un peso $b$ centrado bajo la ley condicional de cada fibra **restringida a $E$**, la densidad $\mathcal B$ de la acción de $\mathbf1_E b$ en esas fibras cumple
$$
 \|\mathcal B\|_{-1,z}^2
 \le C n_0\int_{\rm fibras}(3+n+X+Y')^2
                         \mathbb E_n({\bf1}_E b^2)\,d\nu_z,         \tag{3}
$$
donde $\mathbb E_n$ sigue indicando la media de la fibra entera y $X=U_n,\ Y'=V_n$. En efecto en la proyección a las aristas reales de [05, §3] basta indicar el primer índice $j_0>0$ con $U_{j_0}>0$ para invertir $T_h$. En la fibra restringida $j_0\le n_0$. El único cambio en el argumento es la multiplicidad, que ahora no excede $n_0$. La masa de cada arista de la fibra tras integrar se sigue dominando por la suma sobre originales que llevan a la arista verdadera de etiqueta $h$ y canal $h+i$. Al utilizar Poincaré en la fibra restringida se multiplica su ley normalizada por la masa original de $E$ en ella. Se obtiene la integral de (3), sin dividir por esa masa en el resultado. Es importante cambiar el dominio antes de Poincaré. Descartar gradientes a posteriori donde faltara $E$ no se justificaría para tests arbitrarios.
## 3. Fibras buenas

Los eventos exteriores $G_n$ son los de [05, (8)] con $a_n=\sqrt{n\Lambda}+\Lambda$. La comparación de pendientes [05, (10)] se mantiene hasta (2), incluido el índice $-1$. En el corredor de anchura $K\lambda M^{2/3}$, los errores por cambio de media divididos por $D$ son
$$
 O\big(n\sqrt\Lambda M^{-1/4}+n^2/M+n K M^{-1/3}\big)=O(a_n).
$$
Se usa $\sqrt n M^{-1/4}\le C M^{-1/24}$ y $\sqrt n K M^{-1/3}=o(1)$. Por tanto se mantienen las constantes de la prueba de [05, §4] y la herencia
$$
 \int_0^{M\lambda}\nu_z(G_{2n}\cap G_n^c)\,dz=O_A(\ell^{-A}).       \tag{4}
$$
Se sigue eligiendo el segundo umbral de tubo grande respecto del primero.

Sea $S_n=\mathbb E_n W$ y $S_n^E=\mathbb E_n(W\mid E)$ donde exista. En $G_n$ se tiene
$$
 |S_n|\le K p^2/n,\qquad
 \Pr_n(E^c)=O_A(\ell^{-A}),\qquad
 |S_n^E-S_n|=O_A(\ell^{-A}).                                     \tag{5}
$$
Se eligen los umbrales para la potencia de excepción que se requiera. Para la primera cota se mantienen **todos** los $0\le j\le n_0$ en la suma. Por [05, §5] se sacan las dos paredes a costo de potencia arbitraria, preservando el orden, de probabilidad $\ge1/n$. El evento de los $j$ ceros corresponde a $n-j$ en los conteos, a totales fijos. Cuando $n\ge n_0^3$, por la fórmula de $H_n$ y $n|H_n'|\le C H_n$ de esa nota y el cociente de factoriales,
$$
 \Pr_n(W_j=1)
   =v^j(1+O(K/n))+O_A(\ell^{-A}),\qquad
 v=\frac{n^2}{(n+X)(n+Y')},\quad |v-p|\le C p\sqrt{\Lambda/n}.
$$
En efecto la parte de una composición es $\prod_{l=1}^j(n-l)/(n+X-l)$, con error relativo $\le Cj^2/n$ frente a $(n/(n+X))^j$ cuando $j^2/n$ es pequeño. Si $n<n_0^3$ basta la cuenta de [05, (12)] porque $np=O(1)$ y $K$ puede absorber cualquier potencia fija de $n_0$. Al sumar se emplea
$$
 \sum_{j\ge0}g_p(j)v^j=\frac{(v-p)^2}{(1-v)^2},\qquad
 \sum_{j\ge0}|g_p(j)|v^j\le C p^2 .
$$
La cola después de $n_0$ cuesta menos que cualquier potencia. Esto evita el error $p^3$ de truncar después del índice dos. Para $E^c$ basta en la primera composición sin paredes la probabilidad de que las primeras $n_0$ entradas sean cero, a lo sumo $(C/D)^{n_0}$ si $n>n_0$, y cero si $n=n_0$ en $G_n$. Se paga un factor $n$ por el orden y el error arbitrario por las paredes. Dado $|W|\le K$ resulta (5).
## 4. Volumen de pivotes malos

Reforzamos la primera desigualdad de [05, (9)] a
$$
 p^2\int_0^{M\lambda}\nu_z(G_n^c)\,dz
       \le C_\alpha\ell^\alpha q\, n^{7/2} M^{-5/3}
             \qquad(\alpha>0).                                   \tag{6}
$$
Lo que se gana es un factor $n$. Se acota primero el volumen total de pivotes en tiempo a nivel $h$ fijo, sin restringir al mal tubo. Después se detecta su fallo en una malla temporal más gruesa.

Por [05, §§2 y 4], en un pivote $A_h(z)+C_h(z)\ge L-1$, y se puede exigir $|z-h\lambda|\le K\lambda M^{2/3}$ y [05, (10)] para $j=-1$ a escala $n_0$, también cuando se analiza un tubo más ancho. Así
$$
 A_{h-1}(z)+C_h(z)\ge L-KD .
$$
Las dos caras de esta última suma son independientes, en el corte de filas antes de $h$. Las celdas de longitud $\lambda$ del corredor que contienen algún punto de esta desigualdad tienen momentos polilogarítmicos de todos los órdenes. Es la prueba de [12, (7)] a tamaño de celda $\lambda$, con tolerancia $K D$. Se recuerda por qué sirve el tamaño. Se agrupan celdas hasta longitud $\lambda\lceil\Lambda^b\rceil\ll w_M$, se usa (MC3) en el perfil izquierdo y se lo sube en la celda gruesa en $\lceil 2KD\rceil+2$ mediante reparto de sus dos vecinas. El cociente binomial es acotado inferiormente tomando $b$ grande, y en las imágenes se recuperan las celdas elegidas a distancia de una unidad por la repetición sobre máximos de [01, §2]. Las dos vecinas caben por los márgenes. Subdividir de nuevo cuesta sólo un polilogaritmo. Se concluye por Markov que para cada $\alpha'>0$, simultáneamente en $h\in J$, el volumen en $z$ de estos pivotes regulares es $\le C_{\alpha'}\ell^{\alpha'}\lambda$ con excepción de potencia arbitraria. Las excepciones de (10) anteriores sólo se necesitan a corte fijo antes de integrar. Se puede retirar del cálculo su volumen esperado despreciable por Fubini.

Para un pivote en $G_n^c$ que pasa las pruebas de pendientes de [05, (10)], se conserva como en [05, §4] la existencia de un nivel $i$ entre $O(n)$ niveles, una brecha de las dos primeras líneas en una de las caras hasta o desde $i$ de tamaño $\le H_1=K D\sqrt n$, y el techo
$$
 Z_i(v)\le L\le Z_i(z)+H_1\qquad \text{en todo }v
$$
en el corte de las dos caras disjuntas apropiadas. Aquí $Z_i=A_i+C_{i+1}$ en el primer caso y $Z_i=A_{i-1}+C_i$ en el segundo. Se redondea $z$ en el corredor a paso $n\lambda$. Como $n\ll M^{2/3}$, en el nivel considerado se permanece en el corredor de [07, (MC3)]. En ambas caras las tasas de referencia se pueden tomar iguales a $\mu$ con error de tasa $O_{\log}(1/s_M)$, y los signos son opuestos. Así la brecha y el techo se conservan en el punto de malla tras aumentar $K$, por (MC3) en longitud $n\lambda$ y cancelación de tasas. Estas excepciones sí se quitan simultáneamente.

En cada punto y nivel deterministas de la malla, el precio conjunto de la brecha y el techo es $\le K(H_1/s_M)^7$ por la prueba de [05, §4] con [08, §4]. Se usa la brecha cúbica en la punta, y en cada semiventana característica el orden de tres líneas condicionado al orden del par, con costo $K(H_1/s_M)^2$. El techo se cobra después de retirar los pisos como allí. La razón $H_1/s_M\le K\sqrt n/M^{1/3}$ decrece como potencia en (2). Uniendo los niveles y los $\le K M^{2/3}/n$ puntos, la probabilidad de ese testigo para $h$ dado es
$$
 K n(M^{2/3}/n)(\sqrt n/M^{1/3})^7=K n^{7/2}M^{-5/3}.
$$
Se multiplica por la cota simultánea de volumen de pivotes en $h$, se suma sobre $h\in J$ y se usa $p^2 M\lambda\le C q$. Con $\alpha'<\alpha$ resulta (6). El cálculo no condiciona los perfiles al suceso pivote.
## 5. Suma de escalas

Si $M\le\ell^3$ basta [05, (N)] con la extensión verificada en [revisión de 11, §4](revision_11.md) y el tamaño $O_{\log}(q M^{-1/3})=O_{\log}(\sqrt q)$ de la corrección lineal por [08, (2)]. Para $M\ge\ell^3$ el término inicial en $G_{n_0}^c$ cuesta en primera media por (6) y $|W|\le K$ a lo sumo
$$
 C_\alpha\ell^\alpha K q\,\ell^2 M^{-5/3}\le C_\alpha\ell^\alpha K\sqrt q .
$$
En $G_{n_0}$ se usa como en [05, §5] la proyección de $W$ sobre el exterior y la primera curva pasada. La acción sobre el test queda igual y el segundo momento en la fibra es $\le Kp^3$ por la cuenta de $W_2$ condicionado al pasado. Allí $E$ ya se cumple. Se paga $\le K M\lambda^2 n_0^3 p^3\le K' q$ en norma dual cuadrática integrada por el cambio a $S_{n_0}$.

Se telescopan los pesos $\mathbf1_{G_n}\mathbf1_E S_n^E$, definiendo $S_n^E=0$ en fibras sin masa de $E$. El primero coincide con $\mathbf1_{G_{n_0}} S_{n_0}$. Bajo la medida de pivotes restringida a $E$, los exteriores siguen anidados y
$$
 \mathbb E_{2n}(S_n^E\mid E)=S_{2n}^E .
$$
Por tanto la parte $\mathbf1_{G_{2n}}\mathbf1_E(S_n^E-S_{2n}^E)$ se cobra por (3). En $G_n$ el cuadrado de la diferencia allí es $\le Kp^4/n^2$ por (5). Fuera de $G_n$ se usa (4) y la cota bruta $K$, pagando los factores polinómicos con las potencias de excepción. El costo integrado en norma dual cuadrática es
$$
 K M\lambda\cdot \lambda n^2 p^4/n^2+O_A(\ell^{-A})
    \le K' q/\ell .
$$
No aparece el factor $n$ de la proyección anterior. El cambio de indicadores de $G_n$ a $G_{2n}$ cuesta en primera media, por (4)–(6),
$$
 C_\alpha \ell^\alpha K q\,n^{5/2} M^{-5/3}+O_A(\ell^{-A})
       \le C_\alpha\ell^\alpha K\sqrt q .
$$
Para la última desigualdad se usó $\sqrt q n^{5/2} M^{-5/3}\lesssim M^{35/24-5/3}=M^{-5/24}$. En la última escala el peso restante cuesta $\le K M\lambda p^2/n_*\le K'\sqrt q$. Se aplica [05, (2)] a los términos centrados y se suman las raíces de sus costos, añadiendo los términos de primera media y la martingala. Elegir $\alpha$ pequeño según $\epsilon$ prueba (1).

**Alcance.** El resultado es una primera media en una caja determinista. El término $p'(\lambda)(V_J-\lambda |J|)$ es aleatorio. Para $J$ igual a toda la altura formalmente se anularía, pero los argumentos de pivote usaron márgenes. Para obtener un resultado simultáneo hace falta conservar esa duración en cada transferencia y verificar que la suma de las duraciones en las piezas efectivamente utilizadas no introduce términos en los bordes.
