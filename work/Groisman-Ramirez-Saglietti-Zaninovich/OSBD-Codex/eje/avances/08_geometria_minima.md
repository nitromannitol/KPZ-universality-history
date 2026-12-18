# Geometría suficiente desde las colas escalares

**13 de diciembre de 2026.** Esta nota precisa una cadena de prueba de los insumos geométricos de [01]–[06]. Se acotan los rangos a los efectivamente usados. Se sustituyen las rutas por pesos exponenciales de enlaces y por convergencia de campos de rango múltiple. Las referencias a [34] identifican los resultados sustituidos.

## 1. Escalas y cola a un punto

Como en [02, §1], las filas son relojes independientes de Poisson de tasa uno en una ventana polinómica en $\ell$, $D=\sqrt\ell$, $s_r=D r^{1/3}$, $w_r=s_r^2$, $\Lambda=\log(2+\ell^{2P+4})$. La pendiente temporal de referencia está en $[c\ell,C\ell]$ y se amplía el compacto por factores fijos cuando haga falta. Las expresiones $K$ permiten potencias fijas de $\Lambda$. En cada evento simultáneo el fallo se exige $\le C_A\ell^{-A}$ para $A$ arbitrario, permitiendo ajustar constantes. Se admite incluir los límites laterales en ambos tiempos de corte. El libre $L$ de $r$ filas de duración $v$ tiene forma $g(v,r)=v+2\sqrt{vr}$.

La entrada escalar es la tensión uniforme de $(L-g)/(\sqrt v\,r^{-1/6})$ cuando $r\to\infty$, $v\ge r$. Basta [M, (3.1)] por extracción de subsucesiones. La cola exponencial [M, Lema 14.13] sigue de la logconcavidad de la masa de la primera partícula y la tensión. Para ver la logconcavidad con [M, (E3)], en la representación de [07, §3] con **todos** los factores de Vandermonde, se mantienen $v_1$ y el parámetro de traslación $b$ y se suman las demás coordenadas. La marginal es TP$_2$ y es una función de $v_1-b$, luego esa función es logcóncava. La suma en semirrectas también es logcóncava por el mismo argumento con un indicador de orden. Dos cuantiles a distancia $O(\sqrt v\,r^{-1/6})$ y la concavidad de los logaritmos dan la cola exponencial en ambas direcciones. La ley de partículas, con masa proporcional a $\Delta(x)^2\prod\pi_v(x_i)$, se obtiene por RSK y las dos fórmulas de dimensiones de [M, §4]. Para (MC), dos y tres líneas, y las repulsiones puntuales se usa [07, §§1,3,6]. La ley condicional de puentes con pisos se precisa en §4.

## 2. Duración por la curvatura exacta

Para $\theta\asymp\ell$ sea
$$
 T_\theta(v,r)=(1+\theta^{-1/2})v+\sqrt\theta\,r,\qquad
 d=\sqrt v-\sqrt{\theta r}.
$$
La identidad $g=T_\theta-d^2/\sqrt\theta$ da simultáneamente, para $r\ge r_0$ fijo suficientemente grande y **toda** duración,
$$
 L\le T_\theta-\frac{d^2}{2\sqrt\theta}
       +C_A(\Lambda s_r+\Lambda^2 D r^{-1/3}).                   \tag{1}
$$
En efecto para $v\ge r$ se encierra por tiempos enteros y se usa la cola superior anterior. El error es $\le C_A(1+\Lambda\sqrt v\,r^{-1/6})$. Se sustituye $\sqrt v=\sqrt{\theta r}+d$ y se absorbe la parte en $|d|$ por la mitad del cuadrado y el último sumando. Para $v<r$ se encierra en una duración entre $r$ y $r+2$. Su cota $O_A(r+\Lambda r^{1/3})$ es menor que $\sqrt\theta\,r/2$ para $\ell$ grande. Para $1\le r<r_0$ se omite el cuadrado. Por Chernoff simultáneo por filas el exceso sobre cualquier duración $u$ es $\le C_A(\sqrt{u\Lambda}+\Lambda)$. Al restar $u/\sqrt\theta$ y sumar se obtiene $C_A\Lambda D$. Sólo se usaron uniones polinómicas antes de insertar $\theta$. Para alturas $r$ crecientes como potencia, (1) implica en particular [02, (G3)] para pendientes fuera de $[\theta/2,2\theta]$ por el cuadrado.

Para una cadena de déficit $b$ en $H$ filas y pendiente $\theta$, sea $v$ la duración de cualquier subfranja de $h\ge c_0\Lambda^{12}$ filas. Cuando $h\le H\le 2h$, la cola inferior simultánea por redondeo interior da peso $\ge T_\theta(H\theta,H)-C_A\Lambda s_H-b$. Se aplica (1) a la subfranja y sus dos complementos, con error agregado $\le C_A'\Lambda s_h$ por $h^{1/3}\gg\Lambda$. Luego
$$
 |d|\le C_A D h^{1/6}\sqrt{\Lambda+b/s_h},\qquad
 |v-h\theta|\le C_A w_h\sqrt{\Lambda+b/s_h}                       \tag{2}
$$
cuando $h^{-1/3}\sqrt{\Lambda+b/s_h}$ es suficientemente pequeño. En $H>2h$ se encaja el segmento en otros de alturas que se duplican, truncando al llegar a $H$. Cada uno hereda déficit $\le b$. De arriba hacia abajo se suman los errores relativos, dominados por las dos progresiones $\sqrt\Lambda\,r^{-1/3}$ y $\sqrt{b/D}\,r^{-1/2}$. Si $h^{-1/3}\sqrt{\Lambda+b/s_h}=o(1)$, se permanece en el compacto ampliado y vale (2) con constante mayor. Así se recuperan (Dur) y [02, (D)] en los tamaños usados. La variante con $\sqrt\Lambda$ para $b\le s_h$ permite la cuenta siguiente. Los $c_0$ fijos toman en cuenta las fracciones de una banda de tamaño polilogarítmico.
## 3. Separación (Sep) para alturas de potencia

En toda franja de altura $h\ge\ell^\gamma$, $\gamma>0$ fijo, de manera simultánea, dos cadenas disjuntas en marcas con déficit $\le s_h/\Lambda$ cada una, de las cuales la primera tiene pendiente comparable, pasan a distancia $\ge w_h/\Lambda^3$ en alguno de los cortes de una malla determinista con $O(\Lambda)$ cortes. Se puede multiplicar el umbral por cualquier constante fija. La malla incluye los dos extremos. Para pedir cortes internos se usa una subfranja central con la tolerancia reducida por una constante fija. Todas las aplicaciones de [01], [02], [04] tienen esta altura mínima y permiten las constantes de fracción. No se precisa (Sep) en alturas polilogarítmicas.

**Ventanas pequeñas.** Sea $r$ de orden al menos potencia y $\delta=\Lambda^{-6/5}$. Fijemos dos intervalos deterministas de longitudes $\le C\delta w_r$ con pendiente entre sus centros comparable. En esas filas, la probabilidad de dos cadenas disjuntas en marcas con los extremos respectivos en los intervalos y déficits $\le C\sqrt\delta\,s_r$ es
$$
 \le C'(\log\Lambda)^{C'}\delta^{3/2}.                             \tag{3}
$$
Usamos la prueba de [34, (Vent)] con $r$ de potencia y $\delta$ variable. La versión de dos cadenas de [07, §2] desde origen común y hasta $s\le t$ da
$$
 P_2(s,t)=X_1(s)+X_1(t)-\min_{[s,t]}(X_1-X_2)
$$
para longitudes sin escalera. Se obtiene con un único bloque artificial, restando su longitud de la suma de las dos primeras. La misma comparación cuadrangular e inversión traslada los extremos al par de centros. El error de cada libre escalar y del máximo doble, tras restar la tangente de la pendiente de los centros, es a lo sumo una constante por el módulo centrado de las dos líneas de las anclas sobre ventanas de longitud $C\delta w_r$, más $O(1)$. Se compara la suma de los dos libres **de los pares originales** y el máximo de pares disjuntos, y los centros se cancelan.

Para este módulo se necesitan sólo potencias de $\log\Lambda$. Damos el argumento de [R, (MF2)] en este caso. En una ventana determinista de longitud $l=C\delta w_r$, ensáyense los $2^j$ intervalos diádicos de longitud $l2^{-j}$ hasta longitud entre $1/2$ y uno. Use el parámetro de cola $C_1(\log\Lambda+j)$, con $C_1$ suficientemente grande. La suma de fallos es $\le \Lambda^{-10}$, pues por intervalo se paga a lo sumo
$C(1+\log(w_r/l)+j)\exp(-c C_1(\log\Lambda+j))$. Por (MF2) y resta, el incremento centrado en cada intervalo cuesta a lo sumo
$$
 C\left(\sqrt{l2^{-j}(\log\Lambda+j)}+(\log\Lambda+j)
        +l2^{-j}(\log\Lambda+j)/s_r\right).
$$
El corredor de la secante es de radio constante en $w_r$ porque la pendiente se adapta a los centros verdaderos de las ventanas. Una cadena de intervalos diádicos y el último resto por monotonía suman a lo sumo $C\sqrt l\,(\log\Lambda)^C+C\Lambda^2\le C'\sqrt l\,(\log\Lambda)^{C'}$. Se usaron sólo un número acotado de anclas. Así en el par de centros la primera brecha estricta es $\le C\sqrt\delta\,s_r(\log\Lambda)^C$ por Greene si existen las dos cadenas, salvo el fallo anterior. La repulsión cúbica da (3).

**Itinerarios.** Dividimos $h$ en $N=\lceil\Lambda\rceil$ tramos equilibrados de alturas $r_i\asymp r=h/N$. Sea $b=s_h/\Lambda$. Para cada tramo $b/s_{r_i}=O(\Lambda^{-2/3})=o(\sqrt\delta)$. Por (2) aplicado a la primera cadena, la duración del tramo es $r_i\lambda+O_A(\sqrt\Lambda w_r)$ si $\lambda$ es su pendiente global. Aproximamos $\lambda$ por una malla de paso $\ell r^{-1/3}$, agregando $O(w_r)$. En cada frontera se indica la celda de tiempo de longitud $\delta w_r$ de la primera cadena. Para celda previa y pendiente de malla fijas sólo hay $C_A\sqrt\Lambda/\delta$ opciones de celda siguiente. Si falla la separación, la segunda cadena cae en las celdas ampliadas una unidad a cada lado, pues $\delta w_r\asymp w_h\Lambda^{-6/5-2/3}\gg w_h/\Lambda^3$. Para cada itinerario candidato la pendiente de cada pareja de celdas es comparable. Cada restricción sigue teniendo su propio déficit $\le b$ por sustitución. Los ensayos (3) tienen filas disjuntas y son independientes al fijar el itinerario determinista, sin exigir (2) dentro de la probabilidad. Por franja, celda inicial y pendiente de malla, se obtiene la cota
$$
 \left(C_A\sqrt\Lambda\,(\log\Lambda)^{C'}\delta^{1/2}\right)^N
 =\left(C_A\Lambda^{-1/10}(\log\Lambda)^{C'}\right)^N.
$$
Es menor que cualquier potencia requerida, incluso sumando el número polinómico de opciones iniciales. Sólo se agrega el fallo común de (2). Esto evita la hipótesis (S1) de enlaces con momentos exponenciales. En las demás notas se puede usar esta malla en lugar de la de $O(\Lambda^2)$ cortes.
## 4. Gibbs, techos y anticoncentración

**Puentes.** Dado el terminal de forma, el tableau de registro estándar es uniforme, y los tiempos de salto de la forma completa, fijado su número, son estadísticos de orden de uniformes independientes. Se sigue directamente de la biyección RSK para la palabra de marcas de filas equiprobables, sin fijar las multiplicidades por letra. Las trayectorias de las longitudes RSK son por tanto puentes independientes de Poisson con orden débil entre líneas, o estricto para las partículas con escalera. En particular, dadas las puntas en varias ventanas, las líneas inferiores completas y el exterior de las líneas retenidas, la ley es el producto de puentes en esas ventanas con su orden y sus pisos. Aclárese que el terminal de forma se puede incluir al fijar el exterior. Esta afirmación tiene el mismo sentido bajo la inversión temporal y de filas. En [04, §3] se conserva información adicional sobre las filas originales y se usa allí una inversión más precisa.

Quitar un piso aumenta la probabilidad de un techo decreciente en las alturas físicas. Se puede probar en malla temporal, con incrementos Poisson, usando MTP$_2$ de la ley con orden. Cada factor de transición es una diferencia logcóncava y cada indicador de orden es MTP$_2$. La ley asociada condicionada al piso, suceso creciente, eleva las esperanzas crecientes. Se pasa a mallas densas anidadas con puntas fijas. Por finitud de saltos, y ausencia casi segura de saltos simultáneos, el orden y las restricciones internas se detectan en la unión de las mallas. Para los techos usados en [04, §2] y [05, §4] se preserva el orden del primer par, y la cara opuesta se refleja contra el techo sólo después de retirar pisos.

**Cociente de tres puentes.** Para recordar [R, (2)], sean tres puentes crecientes de longitud $U$, con comienzos $0,a,a+b$ y finales $y_1<y_2<y_3$, incrementos cruzados comparables con $U$. Si los dos inferiores están condicionados a orden estricto, la probabilidad de orden total es a lo sumo $C(D_0D_1/U)^2$ con $D_0=a+b$, $D_1=y_3-y_1$. Por reflexión al primer encuentro se divide el determinante triple por el del par y la transición del tercero. Sacando horizontales y factoriales comunes queda, con $f(y)=(y)_{\underline a}$, $g(y)=(y)_{\underline{a+b}}$, $\Delta_{ij}f=f(y_j)-f(y_i)$,
$$
 \frac{\Delta_{23}g-\Delta_{23}f\,\Delta_{12}g/\Delta_{12}f}{g(y_3)}.
$$
El cociente de diferencias unitarias $\nabla g/\nabla f=(a+b)(y-a+1)_{\underline b}/a$ es creciente. Estimando la diferencia de sus medias por $D_1$ veces su máxima diferencia unitaria, y multiplicando por $D_1\max\nabla f$, el numerador es a lo sumo $D_1^2 b(a+b)(y_3)_{\underline{a+b-2}}$. Esto da la cota. Si el par condicionado es el superior se invierten tiempo y signo. Añadir una unidad al techo para pasar de desigualdad débil a estricta cuesta una constante en los diámetros usados.

**Anticoncentración en un corte.** Dada una caja determinista de pendiente comparable, consideramos un corte fijo $f$ con al menos $c h$ filas a cada lado, $h\ge\ell^\gamma$. Sea $b\ge0$ con $(b+1)/s_h\le\ell^{-\gamma'}$, $\gamma'>0$. Para una separación $\ge c_1 w_h/\Lambda^3$ en el corte,
$$
 \Pr\{\text{dos cadenas de déficit }\le b\text{ separadas}\}
                 \le K(b+1)/s_h+O_A(\ell^{-A}).
$$
Si una es la canónica y $W$ es un costo no negativo de su restricción y los relojes de una sola cara del corte, acotado por un polinomio, vale
$$
 \mathbb E[W\,{\bf1}_{\{\text{rival separada de déficit }\le b\}}]
       \le K(b+1)\mathbb E W/s_h+O_A(\ell^{-A}).                   \tag{4}
$$
Son los usos de [34, (AC1)] en [01]–[06]. En la primera cota se elige cualquier portadora y en la segunda se elige la canónica. La cara cobrada se conserva. En la versión de peso uno se elige cualquiera para conservar.

En efecto en el corte el libre es $\sup(A+C)$ con las dos caras independientes. Para mover la otra cara se usan celdas de longitud $l=c_1w_h/(8\Lambda^3)$ con sus dos vecinas. Por (2) la posición de una portadora de déficit $\le b$ está en el corredor de ambos perfiles de radio $K w_r$ alrededor del tiempo característico respectivo en cada cara de $r$ filas. Las tres celdas caben. Por (MC3) en la primera línea de la cara a mover, el número $n$ de saltos en las vecinas es comparable con $l$ y la diferencia de cuentas de las vecinas es $\le K\sqrt l$. Si $l$ supera $w_r$ por un factor fijo, basta subdividir un número acotado de veces.

Se fijan las puntas del puente sobre las tres celdas, los saltos de la central (sus tiempos y cantidad, sin su altura de base), el exterior y el piso. En las vecinas se usan dos listas de $n$ tiempos independientes uniformes y un reparto $j,n-j$ binomial de parámetro $1/2$, con el indicador de piso en el peso. La ley se entiende en la orientación creciente de esa cara. Sólo se usa el prefijo de cada lista de la longitud asignada. Aumentar $j$ en $d$ eleva la curva exactamente en $d$ en la celda central y entre cero y $d$ en las otras dos. Conserva el piso. Los máximos en la central y fuera de las tres celdas debían distar a lo sumo $b$. Son respectivamente afín de pendiente uno y constante, dando $\le 2b+3$ índices posibles. Con los datos regulares hay $\gtrsim\sqrt l/K$ imágenes de peso comparable por índice, con incrementos enteros $d>b+1$, por el cociente de las masas binomiales en el rango $|j-n/2|\le K\sqrt l$. La potencia de $K$ en el número de imágenes se elige después de la del desequilibrio. En cada imagen todos los óptimos cruzan en las tres celdas. Para peso uno esto basta. En (4) se mantiene el cruce extremo de la canónica y su restricción en la cara fija. En efecto el máximo sube exactamente en $d$ y el conjunto de cruces óptimos se reduce conservando el último, con sus límites laterales. La restricción es la canónica hasta o desde ese punto. Así el costo se conoce sin reconstruir los relojes internos de la otra cara y se conserva en las imágenes. Se suma con multiplicidad inversa $\le2b+3$ y luego en las celdas usando solapamiento tres en la imagen. Las excepciones se descuentan sólo en la fuente con la cota de los pesos. Se obtiene (4). El mismo reparto y la misma regla de cortes justifican el mecanismo común de [01, §2] y [04, (R1)] con los cambios de escala allí detallados.
## 5. Dispersión de omisiones sin hipótesis sobre los bordes

Para la canónica inferior libre simultáneamente en todas las cajas de pendiente comparable y todos los intervalos $I$ de filas se tiene, para $\varepsilon>0$,
$$
 N_\pi(I)\le C_{A,\varepsilon}\ell^\varepsilon(1+|I|/\ell).          \tag{5}
$$
Damos los eslabones usados en [34, (SP)] comprobando el redondeo de los anchos.

**Una fila a extremos fijos.** Para cualquier caja de $H\ge\ell^\gamma$ filas, $\gamma>0$ fijo, y una fila $r$ a distancia $\ge\alpha H$ de los bordes, $\Pr(O_r)\le K/\ell$. Se puede usar el argumento de [revisión de 05, §5](revision_05.md) que verificamos para este rango. Los hechos de [05] que se usan son las identidades de pivote por Mecke, la descripción de patrones y paredes de [05, §3, (5)] y las cotas de la fibra en $n_0=\lceil\Lambda^{12}\rceil$, **sin usar** (3), (6), (N) ni el cierre en media. En efecto, la posición del pivote en el corredor de radio $K w_H$ sigue de (2) y sus incrementos de [05, (10)] usan sólo $n_0\le H^{1/3}$, $H$ interior creciente como potencia y la comparación estacionaria a tiempo comparable con $H\ell$. En el centro de pendientes de [05, (10)] se conserva $D_\lambda=\sqrt\lambda$ para la pendiente verdadera, aunque en cotas multiplicativas se use $D=\sqrt\ell$. Las cuentas de dos ceros en [05, (11)–(12)] valen en esta sola escala. Con $p=(1+\sqrt\lambda)^{-2}$, para cada $h$ en el radio $n_0$ de $r$ el costo de $W_2$ en la fibra buena es $\le Cp^2$ por unidad de masa de pivote. Su masa integrada es la esperanza del número de marcas recogidas en $h$ con desplazamiento cero, $\le K\ell$ por (2) en un tramo de $n_0$ filas y la cota por fila en toda duración $K\ell$. En la mala, la estimación del último párrafo de [05, §4] cuesta $Kp^2/H$ por tiempo en el corredor de longitud $K\ell H^{2/3}$, al retirar el pivote. Sólo usa repulsión cúbica, entrelazamiento y pendientes en $n_0$ filas. Toda omisión de $r$ implica un salto de predecesor $h\in[r-n_0,r-1]$ y desplazamiento entre dos y $n_0$ por (2), salvo el fallo regular. Sumamos en $h$ y en esos desplazamientos usando $W_b\le W_2$ en la identidad de pivote. Esto da $K/\ell$ sin exigir $H>\ell$.

**Extremos en celdas.** También aquí se requiere $H\ge\ell^\gamma$ con $\gamma>0$ fijo, pudiendo disminuirlo tras los recortes. Para un subintervalo $J$ interior con márgenes de proporción fija, y dos celdas temporales de largo $\le C w_H$ con diferencia de centros $H\lambda+O_{\log}(w_H)$, vale
$$
 \Pr(\text{alguna canónica entre esas celdas omite una fila de }J)
       \le K|J|/\ell+O_A(\ell^{-A}).                              \tag{6}
$$
Es [34, (OC)] usando [07, (B3)]. La función del test es el indicador de alguna omisión en $J$. Basta la recursión de [02, §2] en su versión de puntaje canónico, con $h_0=\lfloor\alpha H/(8\lceil\Lambda\rceil)\rfloor$ filas en el borde a recortar y con $J$ fijo. Los márgenes quedan por encima de $\alpha H/2$. En caso de éxito el test pasa a una de las esquinas, por orden de las canónicas y herencia entre los encuentros. En fallo de un lado el test se conserva en la restricción restante, y los tres caminos sin encuentro del borde sólo leen filas de ese borde después de ampliar la salida a su ventana determinista por (2). En cada recorte se olvida el evento de duración antes de usar independencia. Como $h_0$ crece como potencia, el costo por [07] después de unir las celdas de un único extremo es $\le K\delta^{1/8}$ con $\delta=\Lambda^{-B}$ en la escala $w_{h_0}$. Los desplazamientos de los centros en los recortes y los radios de las cubiertas se acotan por $K w_H$ como en [02, §2] con potencia independiente de $B$. Se elige $B$ para contraer por $\Lambda^{-2}$ en cada paso, a lo sumo $\lceil\Lambda\rceil$ pasos, con costo de vértices polilogarítmico. La cota del párrafo anterior y la unión sobre $J$ valen en cada vértice, lo que da (6).

**Árbol de intervalos.** Para (5) basta $|I|\le\ell$ y podemos tomar $0<\varepsilon<1/2$. Sea $\delta_0=\varepsilon/10$. Cortamos en $\le C\ell^{4\delta_0}$ trozos de longitud $\le \ell^{1-4\delta_0}$. Si un nodo de largo $R$ supera $\ell^{3\delta_0}$ se divide en $b=\lceil\ell^{\delta_0}\rceil$ hijos equilibrados de largos $r_i$ distintos a lo sumo en uno. La profundidad es acotada en función de $\delta_0$. Los primeros y últimos cuatro hijos pueden estar ocupados (tener una omisión) sin prueba. Para los demás usamos la ampliación de $r_i$ filas a cada lado del hijo, contenida en el padre y separada de su entrada por $\gtrsim r_i$ filas, con $r_i\gtrsim\ell^{2\delta_0}$.

Redondeamos por defecto el tiempo de entrada al padre a un entero $u$ y la pendiente temporal de la caja a una malla de paso $\ell^{-P-2}$, tomando una ventana de grado $P$ ampliado si hace falta. Dadas estas elecciones, por (2) el tiempo de entrada en cada ampliación se localiza en una ventana determinista de radio $K w_R$, y su duración difiere de $3r_i$ veces la pendiente redondeada en $\le K w_{r_i}$. Para cada posible celda de entrada de ancho $w_{3r_i}$ hay $K$ celdas de salida, manteniendo el redondeo del **verdadero** tamaño de ese hijo. Así por (6) la existencia de tal canónica en la ampliación con una omisión en el hijo cuesta
$$
 K(R/r_i)^{2/3} r_i/\ell+O_A(\ell^{-A})
        \le K\ell^{-4\delta_0}.
$$
Es una condición necesaria por restricción, en el evento de (2). Para un padre, entero $u$ y pendiente de malla fijos, los ensayos correspondientes a una clase módulo cinco leen filas disjuntas, pues las diferencias de ancho son de a lo sumo una fila. Por unión sobre $L$ hijos de una clase, la probabilidad de $L$ éxitos es $\le\ell^{-2\delta_0 L}$ para $L$ fijo y $\ell$ grande. Se escoge $L$ suficientemente grande frente al número polinómico de elecciones y a la potencia de excepción requerida. Cada padre tiene a lo sumo $8+5L$ hijos ocupados en el evento resultante. La profundidad acotada deja $O_{A,\varepsilon}(1)$ hojas ocupadas por trozo, cada una de tamaño $\le\ell^{3\delta_0}$. Esto prueba (5) con exponente $7\delta_0<\varepsilon$, incluso cuando $I$ toca un borde. Para $|I|>\ell$ se concatena.

## 6. Dependencias y orden de uso

Se parte de RSK, la entrada de tensión escalar, [M, (E3)] y Gibbs. [07] se prueba sin (5), sin la inducción de defectos y sin comparar con OSBD. Después §2 da duración y §3 da separación, §4 da la anticoncentración y el cociente usado para los tubos. [05, §§1–5] en el cálculo de los dos ceros sólo requiere estas cotas de duración, las pendientes estacionarias y la repulsión de una punta. En particular las cotas de $W_2$ a escala inicial son anteriores a la isometría en el orden lógico. Ahora §5 da (5). Esto completa los lemas de geometría usados en [01]–[06]. [D, (Par1)–(Par2)] para los ensayos de gradientes usa la ley estacionaria de [M, Lema 5.2] y Chernoff, con reinicio acoplado monótono, como se detalla en [01, §2] y [revisión de 01, §1]. No entra una estimación de las visitas simultáneas en ninguno de estos pasos.
