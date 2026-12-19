# Amplificación por bloques y ahorro colectivo

**13 de diciembre de 2026.** Esta nota prueba una implicación a partir de insumos locales explícitos. Separa las visitas simultáneas del cálculo de Palm. El orden lógico no utiliza (Hip), (Caja), (Sub), (Glob+) ni sus extensiones de [E15]. En particular no supone una estimación a extremos móviles para el defecto de visitar toda una caja.

## 1. Teorema de comparación e insumos

Relojes de Poisson independientes de tasa uno en una ventana de altura y duración a lo sumo $\ell^P$, con $P$ fijo. Las estimaciones simultáneas incluyen franjas consecutivas y ambos extremos temporales, con la convención $(x,y]$ y límites laterales. Se puede ampliar la ventana en un factor fijo. En una caja de $H$ filas, duración $H\lambda$, $\lambda/\ell$ en un compacto de $(0,\infty)$, ponemos
$$
 q_H=H/\ell,\quad s_H=\sqrt\ell H^{1/3},\quad w_H=s_H^2,
 \qquad v(\lambda)=\kappa/\lambda-b_P/\lambda^{3/2}.
$$
Las tres escalas se miden con $\ell$ para todas las subcajas. El centro se calcula en la pendiente verdadera. Basta $|v|\le C/\ell$, $v\ge0$ y $|v'|\le C/\ell^2$ en los rangos usados. $K$ permite factores polilogarítmicos con exponentes fijos. Escribimos «simultáneamente» si la probabilidad de excepción es $O_A(\ell^{-A})$ para cada $A>0$, ajustando constantes. Las medias se refieren a cajas o celdas deterministas y son uniformes en los parámetros indicados.

$L$ es el libre. En cada caja $c_r$ es la pérdida individual por visitar la fila $r$, cero en fila vacía, $S_I=\sum_{r\in I}c_r$ y $D_I$ es la pérdida de imponer todas las visitas a $I$, infinita si es inviable. Un superíndice de caja indica que se calculan los objetos en ella. $I$ es un intervalo de filas, incluso vacío. Para un tramo de una cadena escribimos $\operatorname{def}$ para la pérdida contra el libre entre sus propios cortes. La suma de las pérdidas de restricciones a franjas disjuntas es a lo sumo la pérdida global por sustitución simultánea.

Fijemos $0<\xi\le 5/6$ y $1<Y<1+2\xi$. Utilizamos los siguientes insumos.

1. [34, (Dur), (Sep), (SP), (AC1)], con (AC1) sólo para costo uno o costo canónico en una cara, y las cotas libres de la prueba de (Dur). Usamos [34, (TRm)] para puntajes locales canónicos y el empalme de [4, §4.1] con [T, (B)] para un intervalo interior de visitas.
2. **Costo a extremos fijos.** Para cada $\zeta>0$, $\epsilon>0$, $\ell^{1+\zeta}\le H\le\ell^Y$, intervalo $J$ con márgenes de proporción fija y $|J|\ge H/2$,
$$
 \mathbb E|S_J-|J|v(\lambda)|\le C_{\epsilon,\zeta}\ell^\epsilon\sqrt{q_H}.        \tag{I}
$$
Sólo se pide la primera media. Su verificación se separa de la inducción. También se usa $\Pr\{\pi\text{ omite }r\}\le K/\ell$ en el interior, como en [01, §5], para la canónica inferior de último cruce.
3. **Arcos cortos.** Con la descomposición (Arc) de [E15, §8], para los mismos $H,J$,
$$
 \mathbb E\sum_{e:\,j-i\le2\ell}(S_e-d_e)_+
 \le C_{\epsilon,\zeta} q_H\ell^{-\xi+\epsilon}.                  \tag{A}
$$
Se toma cero en caso inviable. [01, (5)] da el insumo con $\xi=5/6$. La versión con $\xi=3/4$ procede de [E15, (ChP)] a alturas $\ge\ell^{9/5}$. Para alturas menores basta la misma prueba cuando los márgenes superan $20\ell$, lo que sucede aquí.

**Teorema.** Bajo estos insumos, para todo $\epsilon>0$, simultáneamente para $\ell\le H\le\ell^Y$, todas las cajas de pendiente comparable y todos los intervalos $I$,
$$
 \boxed{\quad S_I-|I|v(\lambda)\le \ell^\epsilon\sqrt{q_H},
 \qquad |I|v(\lambda)-D_I\le \ell^\epsilon\sqrt{q_H}.\quad}          \tag{U}
$$
Para una caja determinista de altura entre $\ell^{1+\zeta}$ y $\ell^Y$ y $J$ interior como arriba, el ahorro de arcos de longitud mayor que $2\ell$ satisface
$$
 \mathbb E\sum_{e:\,j-i>2\ell}(S_e-d_e)_+
       \le C_{\epsilon,\zeta} q_H\ell^{-5/6+\epsilon}.             \tag{L}
$$
La inducción prueba primero una forma de (L) con holgura según $Y$. El parámetro $\epsilon$ podrá hacerse arbitrariamente pequeño.
## 2. Medias en celdas interiores

Sea $v_0=2^{-8}$ y $J$ el centro de un bloque de $M$ filas obtenido dejando $\lfloor v_0 M\rfloor$ filas de cada lado. Consideramos un par determinista de celdas de longitud $\le w_M$ con diferencia de centros $M\lambda+O_{\log}(w_M)$. En este apartado supongamos disponibles (I) y
$$
 \mathbb E (S_J-D_J)_+ \le C_\alpha\ell^\alpha\sqrt{q_M}                 \tag{H}
$$
en cajas deterministas, también en los recortes con altura $M'\in[M/2,M]$ y márgenes de al menos $v_0M/4$. Bastan $\ell^{1+\zeta}$ filas después del recorte. Entonces
$$
\begin{split}
 \mathbb E\sup_{a,b}(S_J(a,b)-|J|v(\lambda))_+ &\le C_\alpha'\ell^\alpha\sqrt{q_M},\\
 \mathbb E\sup_{a,b}(|J|v(\lambda)-D_J(a,b))_+ &\le C_\alpha'\ell^\alpha\sqrt{q_M}.       \tag{C}
\end{split}
$$
Al aplicar este paso se toman los exponentes de entrada estrictamente menores que el de salida para absorber logaritmos. Los supremos son en las dos celdas. En todos los recortes $\lambda'/\lambda=1+O_{\log}(M^{-1/3})$, luego el cambio de centro cuesta $K q_M M^{-1/3}\le K\sqrt{q_M}$ por $Y<3$.

**Primer signo.** En la canónica de la caja usamos para $r\in J$ el mínimo costo del injerto entre dos marcas canónicas que encierren a $r$ a distancia de a lo sumo $d=\lfloor\ell/100\rfloor$ filas a cada lado, manteniendo ambas. Se trunca a un polilogaritmo $K_*$, se usa ese truncamiento si no hay candidatos y se usa cero si la fila es visitada. Se elige $K_*$ para dominar simultáneamente los costos globales fuera de una excepción de potencia arbitraria por la prueba de [01, §5]. El puntaje así definido $\widehat c_r$ domina $c_r$ en ese evento y se lee en la canónica y los relojes de $J$ ampliado en $d$ filas. En cada recorte determinista,
$$
 \sum_{r\in J}\mathbb E|\widehat c_r-c_r|\le K q_M/s_{\lfloor\ell\rfloor}.
$$
En efecto, un óptimo que visita $r$ con pérdida $c_r$ da un arco aislado con esa misma pérdida. Si no se puede usar en el mínimo local, hay una banda de longitud comparable con $\ell$ sin marcas comunes a distancia comparable con $\ell$ de $r$, a uno de sus lados. (Dur) y (Sep) en un bloque determinista allí dan un corte separado y (AC1) con portadora canónica y peso la omisión de $r$ da costo $\le K\Pr(O_r)/s_{\lfloor\ell\rfloor}$ como en [E15, (Ret1)]. El error es $\le K\sqrt{q_M}$ porque $Y<8/3$. Se aplica (TRm) al exceso positivo de $\sum\widehat c_r$ con centro fijo, usando (I). Los sucesos excepcionales para el supremo de $S_J$ se pagan por momentos de las marcas.

**Segundo signo.** En cada caja determinista se usa
$$
 (|J|v(\lambda)-D_J)_+\le(|J|v(\lambda)-S_J)_+ +(S_J-D_J)_+.
$$
El paso al supremo usa la recursión de [4, §4.1] directamente en primera media. Damos los detalles para fijar la independencia. Sea $d_0=\lceil\Lambda\rceil$, $h=\lfloor v_0M/(8d_0)\rfloor$, $\Lambda=\log(2+\ell^{2P+4})$, $\delta=\Lambda^{-B}$. Se permiten hasta $d_0$ recortes de $h$ filas en cualquiera de los extremos, dejando $J$ intacto. Se conservan el centro original $|J|v(\lambda)$ y las celdas de tamaño a lo sumo $w_M$. A cada paso se subdividen las celdas en piezas de longitud $\le\delta w_h$. Se consideran los óptimos libres canónicos desde los vértices de la rejilla. Sus salidas del borde de $h$ filas están en ventanas deterministas de radio $K w_h$ por (Dur), con la pendiente de los centros de la caja actual. El opuesto puede variar en su celda entera, lo que agrega $O((h/M)w_M)=O(w_h)$. El desvío de duración previo se multiplica por $1-h/M'$ y se añade $O(w_M+K w_h)$, conservando una potencia fija del logaritmo.

Para una cadena testigo se optimizan libremente los dos tramos de borde. Si en cada uno encuentra a un flanco de la pareja de piezas, hay una geodésica de vértices que la encuentra en ambos. En el caso mixto se usa la esquina con el extremo inicial del primer flanco y el extremo final del segundo. El orden de las geodésicas y la planaridad fuerzan los dos encuentros, como en [T, (RG1)]. Se toman encuentros en vértices de la rejilla dirigida. El tramo intermedio conserva todas las visitas, y su déficit es a lo sumo el de la testigo por sustitución. Así el exceso del testigo se mayora por el del vértice. Si falta un encuentro en un borde, hay tres óptimos disjuntos en marcas en ese borde. El central termina entre los flancos. Olvidando el extremo opuesto se pide sólo su existencia entre la pieza y la ventana determinista de salida. [T, (B)] cuesta $\le K\delta^{1+\theta_0}$ con $0<\theta_0<1/2$, pues el déficit es cero y $\delta^{3/2}h$ crece como potencia. Se corta ese borde. La restricción aún visita $J$ y tiene déficit no mayor, luego el exceso inicial queda dominado por el residual. Se cubre la salida con $K$ celdas y se mantiene íntegra la celda opuesta. Este supremo residual sólo usa las filas restantes y es independiente del suceso ampliado de tres brazos. La localización se retiró antes de promediar.

Sumando los excesos no negativos sobre vértices y sobre las piezas de un solo borde en el fallo, el supremo de medias $F_j$ tras $j$ recortes satisface
$$
 F_j\le K_B\sup_{\rm det}\mathbb E(|J|v(\lambda)-D_J)_+
         + K\delta^{\theta_0}F_{j+1}+O_A(\ell^{-A}).
$$
El segundo $K$ es independiente de $B$ porque sólo se suman $O(\Lambda^{2/3}\delta^{-1})$ piezas por borde, y las cubiertas de salida son independientes de la subdivisión. Se elige $B$ grande y se itera con $F_{d_0}\le Cq_M$. No hay necesidad de un segundo momento del conteo.
## 3. Conservar cortes y localizar dos veces

Usamos la forma de [E15, (Dur+)]
$$
 |V_l-l\lambda|\le K w_l(1+b/s_l)                                      \tag{D}
$$
para la duración de una subfranja de $l$ filas de una cadena de déficit $\le b$ en la caja de pendiente $\lambda$. Se exige $l\ge\ell^c$, $l^{-1/3}(1+b/s_l)\le\ell^{-c}$ con algún $c>0$. La prueba de [34, (Dur)] para alturas comparables usa la tangente al libre, una cota inferior $-K s_H-b$ para la cadena y la penalización superior $-c' s_l |V_l-l\lambda|/w_l$ en el subtramo. En tamaños no comparables se encajan tramos de alturas que se duplican. Cada déficit es $\le b$ por sustitución y se suman las dos progresiones de errores relativos $K r^{-1/3}$ y $K b/(\sqrt\ell\,r^{2/3})$. La hipótesis mantiene la pendiente en un compacto ampliado. Esta prueba permite simultaneidad sobre las pendientes de la ventana polinómica, redondeando la pendiente como en [34]. Para (SP) con pendiente variable se puede asimismo cubrir el compacto por una malla relativa de paso $\ell^{-P-2}$ y usar las cotas de duración con holgura en la constante. Las uniones son polinómicas.

Fijamos una potencia $\varepsilon_0>0$ pequeña y un paso $d>0$ con
$$
 \varepsilon_0<\min(1/100,(5/6-(Y-1)/2)/10),
 \quad 0<d<\min(\varepsilon_0/100,(3-Y)/100,(Y-1)/100).
                                                               \tag{P}
$$
Partamos una caja de altura $\ell\le H\le\ell^Y$ en piezas de altura al menos $L\gtrsim H\ell^{-5d}$, con $L\ge\ell$ de momento. Sea $\gamma$ una cadena que visita $I$ y tiene déficit
$$
 b\le |I|v(\lambda)+C \ell^{\varepsilon_0}\sqrt{q_H}.
$$
Se tiene $b\le C'\ell^{\varepsilon_0} q_H$ pues $q_H\ge1$. (D) da para la pendiente $\mu$ de cada pieza
$$
 |\mu/\lambda-1|\le K\big(L^{-1/3}+\ell^{\varepsilon_0} q_H/(\sqrt\ell L^{2/3})\big)=o(1).
$$
En efecto, el segundo sumando es a lo sumo $C H^{1/3}\ell^{-3/2+\varepsilon_0+10d/3}$. Supongamos disponible la cota inferior de (U) con $\varepsilon_0$ en las piezas. Reemplazarlas simultáneamente por óptimos libres con sus cortes da una cadena de déficit a lo sumo
$$
 b-|I|v(\lambda)+K q_H\big(L^{-1/3}+\ell^{\varepsilon_0} q_H/(\sqrt\ell L^{2/3})\big)
            + C'\ell^{\varepsilon_0}\sqrt{q_H}\sqrt{H/L}.             \tag{D1}
$$
Se usó la derivada de $v$ para las filas visitadas de $I$ y Cauchy–Schwarz en la suma de las raíces. Los términos de error son $o(s_L)$ con margen. Después de dividir por $s_L$, los tres cocientes, salvo factores constantes o logarítmicos, están acotados por
$$
 H^{1/3}\ell^{-3/2+10d/3},\qquad
 H\ell^{-3+\varepsilon_0+5d},\qquad H^{1/6}\ell^{-1+\varepsilon_0+25d/6}.
$$
Los exponentes son estrictamente negativos por (P) y $Y<8/3$. Ahora (Dur) da **en los cortes originales** duración $l\lambda+O_{\log}(w_l)$ para toda unión consecutiva de piezas de altura $l$. Cada frontera está a distancia $K w_H$ de la recta de la caja, usando el mayor de los lados complementarios. Al volver a estimar las ganancias de los mismos reemplazos queda el error mejorado
$$
 K q_H L^{-1/3}+C'\ell^{\varepsilon_0}\sqrt{q_H}\sqrt{H/L}.          \tag{D2}
$$
Las visitas se siguen evaluando en la cadena original. Si $L\asymp H$ pero $L<\ell$ y $H\asymp\ell$, sólo se necesita la cota trivial $D_I\ge0$ en esas piezas. Su centro total es $O(1)$, absorbible en (D1) y (D2).

## 4. De (C) y (U) a menor altura a (U) en la altura siguiente

Se probará (U) con umbral exacto $\ell^{\varepsilon_0}\sqrt{q_H}$, simultáneo. En la base $\ell\le H\le\ell^{1+20d}$, $D_I\ge0$ y $H v(\lambda)\le Cq_H$ bastan para un signo. Para el otro, (SP) y la cota simultánea de $c_r$ de [01, §5] dan $S_I\le K\ell^{\varepsilon_0/4}(1+q_H)$, suficiente por (P).

Supongamos probados (U) y (C) hasta la altura $\ell^p$, $p\ge1+20d$, usando (C) para tamaños $\ge\ell^{1+10d}$ con pérdida a lo sumo $\ell^{\varepsilon_0/4}$ y constante fija. Tratamos $\ell^p<H\le\min(\ell^{p+d/2},\ell^Y)$. Dividimos la caja en $N=\lceil\ell^d\rceil$ bloques equilibrados de altura $\asymp H\ell^{-d}$. En cada bloque repetimos la partición en centro y dos bordes de §2, descendiendo sólo por los bordes durante
$$
 J_*=\lceil 4d\log\ell/\log(1/v_0)\rceil
$$
generaciones. En la generación $j$, incluidas las hojas $j=J_*$, hay $N2^j$ nodos de alturas
$$
 M\asymp H\ell^{-d}v_0^j,\quad M\gtrsim H\ell^{-5d},
 \qquad 2^{J_*}=O(\ell^{d/2}).
$$
Los redondeos de las alturas sólo añaden un error geométricamente acotado. Todos los nodos están en el rango anterior para $\ell$ grande, incluso en la primera banda de inducción. Se toma la partición **fina** que incluye todos los centros y las hojas.

En el signo de $D_I$, sólo requiere prueba una cadena con déficit $<|I|v(\lambda)$ que visite $I$. Usamos §3 en la partición fina, pues (U) anterior vale para sus piezas entre los cortes de la testigo, con el intervalo $I$ intersecado con cada una. Se obtienen localizaciones precisas de los nodos. En el signo de $S_I$ se usan los cortes de $\pi$, ya localizados por (Dur).
A lo sumo dos bloques iniciales cortan parcialmente $I$. Para ellos usamos directamente (U) anterior en el intervalo parcial entre sus cortes. Consideremos los bloques iniciales contenidos en $I$. En cada nodo interno $U$ de uno de éstos, con centro $J_U$ y bordes $U_1,U_2$, vale
$$
 \operatorname{def}(\gamma|_U)\ge D^U_{J_U}
            +\operatorname{def}(\gamma|_{U_1})+\operatorname{def}(\gamma|_{U_2}).
$$
En efecto se liberan los bordes sin tocar las visitas al centro. En el signo de $S_I$, para $r\in J_U$, $c_r$ global se mayora por $c_r^U$ calculado entre los cortes de $\pi$ por optimalidad de la restricción y sustitución. Simultáneamente todas las filas de todas las cajas que se usan contienen marcas por la cota de huecos, pues las duraciones son de orden al menos $\ell$ y la ventana es polinómica. En las hojas de ambos signos se usa (U) anterior. Así se paga el exceso de cada nodo interno sólo para su **centro** y los errores de las hojas y parciales. La masa de estos últimos en unidades de $\ell^{\varepsilon_0}\sqrt{q_H}$ es a lo sumo
$$
 C\ell^{-d/2}+C\ell^{d+d/2-5d/2}=o(1).
$$

**Control de los nodos internos.** Fijemos los dos tiempos raíz en una malla unitaria con error a lo sumo uno y denotemos su pendiente por $\lambda_0$. Las posiciones de cada nodo se localizan a $K w_H$ y las duraciones a $K w_M$. Para un nodo de altura $M$ bastan por tanto
$$
 K(H/M)^{2/3}\le K\ell^{10d/3}                                   \tag{N}
$$
pares de celdas deterministas de ancho $\le w_M$, pues elegida la entrada sólo hay $K$ opciones de salida. Usamos en los nodos el centro $|J_U|v(\lambda_0)$. El costo agregado de cambiar pendientes en parciales, hojas y centros es a lo sumo $K q_H (H\ell^{-5d})^{-1/3}=o(\sqrt{q_H})$ por (P). En efecto $H^{1/6}\ell^{-1/2+5d/3}\to0$. Las filas de estos términos se cuentan sin multiplicidad.

Para cada signo por separado, formamos la variable $X_U$ igual al máximo de los supremos positivos de (C) en los pares de (N), **truncado** en $3\ell^{\varepsilon_0}\sqrt{q_M}$. La truncación domina el valor requerido en los cortes reales en el evento simultáneo anterior. Esto se debe a (U) al nivel del nodo para su propio centro y $Kq_M M^{-1/3}=o(\sqrt{q_M})$. El truncamiento se hace en la variable que depende sólo de los relojes del nodo. No se la multiplica por un indicador de regularidad global. Para cada generación las variables son independientes por disjunción de filas y construcción determinista. Con (C) anterior,
$$
 \sum_{j<J_*}\sum_{U\ {\rm de\ nivel}\ j}\mathbb E X_U
 \le K\ell^{\varepsilon_0/4+10d/3+d/2}\sqrt{q_H}
                \sum_{j\ge0}(2\sqrt{v_0})^j
 =o(\ell^{\varepsilon_0}\sqrt{q_H}/\log\ell).
$$
En cada generación el tope común es $R=C\ell^{\varepsilon_0-d/2}\sqrt{q_H}$. La desigualdad $\mathbb E e^{X_U/R}\le1+(e-1)\mathbb E X_U/R$ y Markov dan para la suma de la generación al umbral $\ell^{\varepsilon_0}\sqrt{q_H}/(4J_*)$ probabilidad a lo sumo $\exp(-c\ell^{d/2}/J_*)$. Se suman niveles, signos, alturas, posiciones en filas y malla temporal raíz, un número polinómico de posibilidades. El costo sigue siendo de potencia arbitraria. Con los términos despreciables anteriores esto da (U) en la nueva banda. Todos los pasos se aplicaron a los cortes aleatorios mediante eventos simultáneos.

La inducción se hace para cualquier compacto de pendientes. En cada uso de la banda inferior se pide el resultado en un compacto más amplio. Sólo hay un número finito de bandas para $d$ fijo.
## 5. De (U) a (H) en la misma altura

Supongamos (U) con exponente $\varepsilon_0$ hasta cierta altura $\ell^p$, $1+20d\le p\le Y$. Consideremos una caja determinista de $M\le\ell^p$ filas y pendiente $\lambda$, con $M\ge\ell^{1+5d}$ para garantizar los márgenes de (A). Sean $J$ como en §1 y $\pi'$ un óptimo que visita $J$. Se descomponen $\pi$ y $\pi'$ entre marcas comunes consecutivas, incluyendo los extremos ficticios. Para el arco $e$ de filas extremas $i,j$ ponemos $I_e=J\cap(i,j)$, $S_e=S_{I_e}$ y $d_e$ la pérdida de su injerto aislado $\gamma_e$ en la canónica. Por optimalidad libre $d_e\ge0$, y suman $D_J$. Cada $c_r$ no nulo en $J$ está asignado una sola vez, pues no hay marca canónica en esa fila. Así
$$
 (S_J-D_J)_+\le\sum_e(S_e-d_e)_+ .
$$

**Ahorro y déficit tras conservar un corte.** Tomemos $S_e>d_e$ y $h\le j-i<2h$ con $h\ge2\ell$, admitiendo subdividir los intervalos extremos. Sea $P_e$ la franja de filas de $\max(i,1)$ a $\min(j,M)$ entre los cortes canónicos exteriores inmediatos a esas filas. Su altura $H$ es comparable con $h$, está entre $\ell$ y $M$ y la pendiente $\mu$ satisface $\mu/\lambda=1+O_{\log}(H^{-1/3})$ por (Dur). Los cortes exteriores se conservan para $\gamma_e$, pues el injerto mantiene las dos marcas extremas reales que existan. La pérdida en $P_e$ es exactamente $d_e$. Por sustitución en $\pi$,
$$
 d_e<S_e\le S^{P_e}_{I_e}\le |I_e| v(\mu)+\ell^{\varepsilon_0}\sqrt{q_H}.
$$
No se cobra ninguna fila ficticia. Sea $f$ cualquier corte entre las fracciones $1/4$ y $3/4$ del arco. Partimos $P_e$ en dos piezas en $f$. Aplicamos §3 con $L\asymp H$ y (U) en ambas piezas, al intervalo de visitas que corresponda en cada una. Por (D2), la ganancia de reoptimizar las dos piezas entre sus cortes es al menos
$$
 |I_e|v(\mu)-K q_H H^{-1/3}-C\ell^{\varepsilon_0}\sqrt{q_H}.
$$
El primer error es $o(\sqrt{q_H})$. La ganancia nunca supera $d_e$. Usando las dos desigualdades, para $B_h=C_1\ell^{\varepsilon_0}\sqrt{q_h}$ con $C_1$ fijo suficientemente grande se tiene
$$
 S_e-d_e\le B_h,\qquad
 \text{hay una cadena de déficit global }\le B_h
 \text{ con el cruce original de }\gamma_e\text{ en } f.             \tag{R}
$$
Esta cadena puede ser distinta para cada $f$. La disjunción de marcas que se usará para localizar cortes se exige a la cadena original, antes de las sustituciones.

**Cuántos cortes se pueden cobrar.** Tomemos $m=\lfloor\min(h/100,\ell^{7/4})\rfloor$. Dentro de la mitad central del arco hay $\gtrsim h/m$ bloques completos de una malla determinista de $m$ filas. La suma de sus déficits locales para $\gamma_e$ es $\le d_e\le C\ell^{\varepsilon_0}q_h$. Por tanto la fracción de los bloques con déficit $>s_m/(2\Lambda)$ es a lo sumo
$$
 K\ell^{\varepsilon_0}q_m/s_m
      \le K\ell^{\varepsilon_0-1/3}=o(1).
$$
En cada bloque restante los tramos de $\pi,\gamma_e$ son disjuntos en marcas. La duración de $\pi$ es comparable con $m\ell$. (Sep) produce un corte de la malla interna en que los tiempos distan al menos $w_m/\Lambda^3$. Podemos usar una misma familia de mallas por escala. Las fronteras entre bloques se cuentan a lo sumo dos veces. Hay $\gtrsim h/m$ cortes separados distintos del arco y en total $O_{\log}(M/m)$ candidatos. Cada uno está a distancia $\gtrsim h$ de los extremos de la caja y pertenece al interior de a lo sumo un arco de la descomposición.

En un corte fijo $f$ sea $T_f$ la existencia de dos cadenas de déficit $\le B_h$ que allí difieren en al menos $w_m/\Lambda^3$. La canónica y el testigo de (R) sirven. Tenemos $B_h/s_m$ pequeño con margen de potencia. Si $m\asymp h$, el cociente es $\lesssim \ell^{\varepsilon_0-1}h^{1/6}$. Si $m\asymp\ell^{7/4}$ se usa $B_h\lesssim\ell^{\varepsilon_0+(Y-1)/2}$ y $s_m\asymp\ell^{13/12}$. Por (AC1) con costo uno, $\Pr(T_f)\le K B_h/s_m$. En el evento regular se cumple punto a punto
$$
 \sum_{e\ {\rm en\ la\ escala}}(S_e-d_e)_+
   \le C B_h\,\frac m h\sum_{f\ {\rm candidato}}{\bf1}_{T_f}.
$$
Esta desigualdad evita tener que condicionar la ley de un bloque por su inclusión en la rival. Pasando a la media y pagando los complementos por momentos se obtiene por escala
$$
 K\frac M h\,\frac{B_h^2}{s_m}
 \le K q_M\ell^{2\varepsilon_0-5/6}.                            \tag{S}
$$
Se usó $m\gtrsim\ell$. La misma cuenta vale para todas las escalas de arcos mayores que $2\ell$, con suma logarítmica. La conclusión (L) se obtiene tomando $2\varepsilon_0<\epsilon$ y absorbiendo logaritmos.

**Cierre lógico.** Para cualquier $\ell^{1+5d}\le M\le\ell^p$ el lado derecho de (S) es $o(\sqrt{q_M})$ con margen por (P). El de (A) también lo es tomando el exponente auxiliar menor que $\xi-(Y-1)/2$. Resulta (H), incluso sin pérdida de potencia. Por §2, con (I) a exponente menor que $\varepsilon_0/4$, resulta (C) para alturas entre $\ell^{1+10d}$ y $\ell^p$, pues los recortes tienen más de $\ell^{1+5d}$ filas. Por tanto se puede empezar con (U) de la base de §4, deducir (H) y (C) a esa misma altura, después pasar sólo (U) a la banda siguiente por §4 y repetir. No se usa la cota de media para los centros de una altura antes de tener la cota simultánea a esa altura. Tras un número finito de pasos se alcanza $Y$. Para (L) con un $\zeta$ prescrito basta además tomar $5d<\zeta$. Esto termina la prueba del teorema.
## 6. Paso global sin híbrido ni reserva de franjas

En $k=\ell^{\nu+o(1)}$, $\nu\ge3$ fijo, $t=k\ell$, $Q=k/\ell$, $\sigma=\sqrt\ell\,k^{1/3}$, tomemos $\xi\le5/6$ como en §1. Supongamos los insumos para cada $Y<1+2\xi$. Para cada $\epsilon>0$,
$$
 \boxed{\quad \mathbb E(S_k-kv(\ell))_+
      +\mathbb E(kv(\ell)-E_k)_+
       \le C_\epsilon Q\ell^{-\xi+\epsilon}.\quad}             \tag{G}
$$
Aquí $E_k=L-h_F$ en los relojes reflejados de [M, §2]. La suma $S_k$ se calcula en la caja global. No es necesario suponer (B) de [E15].

Elijamos $1<Y<1+2\xi$ tan próximo al extremo que $(Y-1)/2>\xi-\epsilon/4$. Dividimos todas las filas en bloques equilibrados de tamaños $m_i\asymp m=\ell^Y$, $m_i\le\ell^Y$, por ejemplo usando $\lceil 2k/\ell^Y\rceil$ bloques. Consideremos primero la canónica global. En cada bloque tiene pendiente $\mu_i/\ell=1+O_{\log}(m^{-1/3})$ por (Dur). Cada costo individual se acota desde arriba por el de su bloque entre estos cortes, por sustitución y la ausencia de filas vacías en las cajas utilizadas. Aplicando (U) simultáneamente con exponente $\epsilon/4$ se obtiene
$$
 S_k\le k v(\ell)+K Qm^{-1/3}
       +C\ell^{\epsilon/4}\frac k m\sqrt{q_m}.                  \tag{G1}
$$
El segundo error relativo es $O(\ell^{\epsilon/4-(Y-1)/2})$ y $Y/3>(Y-1)/2$ por $Y<3$.

Para el plano basta trabajar si $E_k\le k v(\ell)$. Sea $\gamma$ un óptimo admisible de [M, (2.8)] con fila terminal $j$ y tiempos finales iguales a $t$ después de ella. Visita todas las filas $1,\ldots,j-1$. Como $L\ge g-K\sigma$ y $h_F\ge L-CQ$, se tiene
$$
 k-j+1\le 1+C(Q+K\sigma)/\sqrt\ell .                           \tag{G2}
$$
En efecto $h_F$ no supera el libre de las primeras $j$ filas. Primero se excluye $j\le k/2$ por la cota superior de una punta a $\lceil k/2\rceil$ y la diferencia de formas. Después se unen las cotas superiores a todas las alturas $j\ge k/2$ y se usa $2\sqrt t(\sqrt k-\sqrt j)\ge\sqrt\ell(k-j)$. Así el costo relativo de las filas posiblemente faltantes es $O_{\log}(k^{-1}+\ell^{-3/2}+k^{-2/3})$.

Sea $V_i=m_i\mu_i$ la duración del bloque a lo largo de $\gamma$. Ahora se admiten $\mu_i=0$. Una cota simultánea por tangentes da, con $T_\ell(V,r)=(1+1/\sqrt\ell)V+\sqrt\ell\,r$,
$$
 L_i\le T_\ell(V_i,m_i)+K s_m
       -c\sqrt\ell\,m_i\,{\bf1}_{\{\mu_i\notin[\ell/2,2\ell]\}} .          \tag{G3}
$$
Aquí $L_i$ es el libre entre los cortes reales. Basta la cota superior de tangente de [34, prueba de (Dur)] para todas las duraciones, tomando las pendientes $\ell,3\ell/4,5\ell/4$. En la zona corta la segunda tangente mejora la primera por una constante por $\sqrt\ell\,m_i$, y en la larga lo hace la tercera. La suma de $T_\ell$ es $g=t+2\sqrt{tk}$. Como $h_F\le\sum L_i$, el número de filas $B$ en bloques no comparables satisface
$$
 B/k\le K\left(\ell^{-3/2}+k^{-2/3}+m^{-2/3}\right).              \tag{G4}
$$

En un bloque comparable se aplica (U) al intervalo de filas $<j$ que contiene. Sumando los déficits locales que $E_k$ domina por sustitución libre se obtiene
$$
 E_k\ge \sum_{i:\,\mu_i\in[\ell/2,2\ell]} m_i v(\mu_i)
        -C(k-j+1)/\ell-C\ell^{\epsilon/4}\frac k m\sqrt{q_m}.
$$
La función $v$ es convexa en ese intervalo para $\ell$ grande y $v'(\ell)<0$. Su tangente en $\ell$, escrita $T_v(u)=v(\ell)+(u-\ell)v'(\ell)$, está acotada superiormente por $C/\ell$ en todo $u\ge0$. Por $\sum_i m_i\mu_i=t$ la primera suma es al menos
$$
 \sum_i m_i T_v(\mu_i)-C B/\ell=k v(\ell)-C B/\ell .
$$
Esto evita pagar los cambios de pendiente en valor absoluto. (G2), (G4) y la elección de $Y$ dan el segundo signo de (G). En los dos signos las excepciones se pagan por momentos polinómicos del total de marcas.

## 7. Consecuencias e insumos restantes

Con [01, (6)] se tiene $(E_k-kv(\ell))_+\le(E_k-S_k)_++(S_k-kv(\ell))_+$. Luego, tomando $\xi=5/6$ y $\nu\ge3$ fijo,
$$
 \mathbb E |E_k-\kappa Q+b_PR|+\mathbb E|E_k-S_k|
          \le C_\epsilon Q\ell^{-5/6+\epsilon}.                 \tag{F}
$$
Para la segunda suma se usa $(S_k-E_k)_+\le(S_k-kv(\ell))_++(kv(\ell)-E_k)_+$. El término de borde $\ell^{1+\epsilon}$ de [01] se absorbe con margen. Con los insumos de [E15, §12] a potencia $3/4$ la misma demostración da (F) con $3/4$ en vez de $5/6$. En particular hay una ruta a $\nu<27/8$ que no requiere la mejora de [01] y otra a $\nu<7/2$ con esa mejora. Para la ley puntual se usa que $Q\ell^{-5/6}/\sigma=k^{2/3}\ell^{-7/3}$ y después la comparación de perfiles. El campo requiere justificar la transferencia de [K]. El resultado se entiende bajo (I), (A) y los insumos geométricos enumerados. La precisión (F) por sí sola no da una expansión al orden $Q/\ell$.
