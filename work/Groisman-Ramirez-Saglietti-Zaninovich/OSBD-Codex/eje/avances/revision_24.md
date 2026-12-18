# Revisión adversarial de la iteración con duración

**13 de diciembre de 2026.** Revisé [24](24_iteracion_afin.md), SHA-256 539a994f7e0c8ec38c419667a68675d0ef7750edb7306a33dcb9e2467fdffcff. Las fórmulas sin prefijo remiten a esa versión. Usé [22](22_visitas_afines.md) y [23](23_jerarquia_afin.md) con prefijos de SHA-256 4ca7ad5cab8a y 06abc5cdc98b.

**Dictamen favorable a (2) para todo $3\le P<6$ fijo y $P<Y<2+2P/3$.** Bajo los insumos declarados, se recupera la primera media con pérdida arbitraria en una altura ya controlada, el empalme de (6) conserva la duración cargada y la siguiente banda usa sólo estimaciones disponibles. La iteración alcanza cada $Y<6$ fijo. No encontré una implicación inválida en esta etapa. En §3 doy un argumento directo con los tiempos de cruce para la parte de la transferencia donde mover un corte de $J$ podría cambiar el signo del exceso.

El alcance es bilateral para el **déficit de visitas completas**. El control de visitas parciales que se usa en el paso de altura corresponde a la minimización de [22, (1)], con la duración de cada rival. El centro $v_R$ se elige al fijar $P$. Esta nota no identifica por sí sola un centro para todas las etapas ni prueba una afirmación de campo o el extremo $Y=6$.

## 1. Insumos y orden de uso

Las filas son relojes independientes de Poisson de tasa uno, con ambos límites laterales en los tiempos y canónica libre inferior de últimos cruces. La pendiente $\lambda$ es tiempo por fila, con $\lambda/\ell$ en compactos de $(0,\infty)$. Las simultaneidades tienen excepción de potencia arbitraria en cualquier ventana de grado polinómico prefijado. Las medias de (3) y (6) se toman para cajas o pares de celdas deterministas. Escribo $K$ para factores polilogarítmicos variables.

Fijado $P$, el bloque tiene $R=2^{\lfloor P\log_2\ell\rfloor}$ filas, con $\ell^P/2<R\le\ell^P$. Se importa de [15, (1)](15_centro_canonicidad.md) la **definición** de $v_R$. Su uso más allá de $\ell^3$ viene de [23]. Se divide por $R$ la esperanza del costo completo entre cruces de la canónica en el bloque central de la raíz auxiliar de $\lceil\ell^{120}\rceil$ filas, con recorte en $\ell^{10}$. La regla es independiente de los exponentes de pérdida y excepción. Condicionando en el total de marcas, la palabra ordenada de etiquetas tiene ley independiente de la duración. Determina los cruces como lados de letras o extremos físicos y el costo truncado. La mezcla de Poisson da incluso continuidad del centro en $\lambda$ para $\ell,R$ fijos.

* En $P=3$, [16, (1)](16_dos_etapas.md) da el arranque para intervalos hasta $R$, pues $q_hh^{-1/3}/\sqrt{q_h}=h^{1/6}/\sqrt\ell\le1$ allí. La rama de arranque de [23, §§1–3] usa [14, (7)] y el módulo débil de [15, (3)]. La regularidad afín (A) se obtiene al terminar [23, (3)].
* Después se usa [23, §1] con (A) del centro previo y el control bilateral de visitas completas hasta el nuevo $R$ con toda pérdida positiva. En [23, §2] las aplicaciones de [22, (6), (8)] sólo requieren (D) hasta las alturas de los padres, $\le R$, aunque estén en una raíz de $9h$ filas o mayor. Esos padres tienen altura $\ge 2r\ge\ell^{1+\delta_0}$ para un $\delta_0>0$ fijo de aquella jerarquía. Queda respetada la restricción sustancial de [22, §4] sobre la altura mínima, discutida en la [revisión de 22, §1](revision_22.md).
* En ambas ramas, [23, (2)–(5)] entrega (A) del nuevo centro con $d=\kappa p'<0$, los dos signos hasta $R$, el signo alto del costo hasta $\ell^6$ y la comparación en una tira de bloques completos de longitud total $\le\ell^6$ con márgenes de $R$ filas. La precisión heredada hasta $R$ se conserva por $q_h/\sqrt{q_R}\le\sqrt{q_h}$ para $h\le R$.

En [24] se aplica ahora [22] con **ese nuevo centro**. Sean $\sigma_1=1-Y/6$ y $\sigma_2=1+P/3-Y/2$. Ambas constantes son positivas. La elección de $\eta$ da $\eta<\min(1/100,\sigma_1/20)$, como requiere [22] con $\theta=\eta$ hasta $H_0$. A altura $\le R$ se puede usar una pérdida arbitrariamente pequeña. Es esencial reservar esa segunda posibilidad para las hojas de §2.

## 2. Signo y precio de los cortes en (3)–(5)

Para todo intervalo $I$ y toda duración $V\ge0$ se cumple
$$
 C_\tau(I,V)=|I|(v_R(\tau)-\tau d(\tau))+d(\tau)V
             \le C|I|/\ell .
$$
Como el déficit es no negativo, $(-T_J^\tau)_+\le Cq_M$, también con la convención de cero en inviabilidad. Para $M\le R$ la cota (3) resulta de [22, (2)] con pérdida pequeña y $q_{|J|}\rho(\Delta)\le K B_M$ por [22, (3)] cuando $\Delta=|\lambda-\tau|/\ell\le K M^{-1/3}$. Esta misma cota determinista del exceso paga el evento excepcional en el resto de la prueba.

Para $M>R$ todas las hojas tienen entre $R/3$ y $R$ filas, incluidos los dos trozos del último grupo cuando hay resto. Al partir $k\ge2$ hojas, el menor hijo tiene al menos $k/3$ hojas y por tanto al menos $1/9$ de la altura del padre. Sólo hay a lo sumo dos hojas parciales de $J$, dos de tamaño irregular y una cantidad acotada sin los márgenes físicos. En ellas [08, (2)] da proximidad relativa a $\tau$ de orden $K R^{-1/3}$ y [22, (2)] está disponible con pérdida arbitraria. Las hojas restantes con exigencia forman una única tira de bloques completos, posiblemente vacía.

Para esa tira de longitud $u$ y duración $V$, el cambio de referencia en la **suma** sustraída es exactamente
$$
 C_\lambda-C_\tau
 =u[v_R(\lambda)-v_R(\tau)-d(\tau)(\lambda-\tau)]
   +(d(\lambda)-d(\tau))(V-\lambda u).
$$
Por (A), $|d'|\le C\ell^{-3}$ y $|V-\lambda u|\le K\ell u^{2/3}$ de [08, (2)], cuesta a lo sumo
$$
 C_\beta\ell^\beta q_u\rho(\Delta)+CK q_u\Delta u^{-1/3}
 \le C_\beta'K'\ell^\beta B_u ,
$$
ya que $\Delta\le K u^{-1/3}$ y $u\le\ell^Y$. Así [23, (4)] da (4) con cualquier pérdida, usando la tira entre los cruces de **una misma** canónica. Pagar en módulo el cambio de pendiente bloque a bloque perdería la cancelación.

En el evento simultáneo, los nodos son viables por (D) y la localización de sus pendientes. Con $U$ suma de $T$ de hojas, la aditividad del libre en los cruces canónicos y la de las sustracciones a referencia fija dan
$$
 X^\tau=T_{\rm izq}^\tau+T_{\rm der}^\tau-T_{\rm padre}^\tau\ge0,
 \qquad U-T_J^\tau=\sum X^\tau,\qquad
 (-T_J^\tau)_+\le |U|+\sum X^\tau .
$$
Los incrementos de [22, (7)] se toman con su convención de cero en inviabilidad, sin integrar diferencias indefinidas. El padre y sus hijos están fijados en filas dentro de una raíz determinista. Sus tiempos son los seleccionados por la canónica de esa raíz, precisamente la ley de [22, §4]. Cada altura de padre $H\ge 2R/3$ supera $\ell^2$ para $\ell$ grande. Incluso los padres del borde admiten [22, (7)]. Basta la versión con término constante, pues
$$
 q_H/s_H=H^{2/3}\ell^{-3/2}\gtrsim \ell^{2P/3-3/2}\ge\ell^{1/2}.
$$
Con $\theta=\eta$ y pérdida adicional $\eta$ en (7) de esa nota, por generación se paga $C_\eta\ell^{3\eta}q_M/s_R$. En las $O(\log M)$ generaciones, en unidades de $B_M$, queda
$$
 C_\eta K\ell^{3\eta}\frac{\sqrt{q_M}}{s_R}
 \le C_\eta'K\ell^{3\eta-\sigma_2}=o(1).
$$
La potencia fija sólo intervino aquí. En (4) se puede tomar la pérdida menor que la $\alpha$ solicitada en (3). Esto acredita la recuperación de la primera media.

## 3. Transferencia en (6) sin variar la duración cobrada

Se adapta la segunda transferencia de [02, §2](02_induccion_cajas.md) usando [07, (B3)](07_tres_brazos.md). Se dejan fijos $J$ y $\tau$ en todo el árbol. Con $d_0=\lceil\Lambda\rceil$ y $h=\lfloor v_bM/(8d_0)\rfloor$, aun después de $d_0$ recortes quedan márgenes mayores que $v_bM/2$. Los bordes ensayados de altura $h$ quedan estrictamente fuera de $J$. Aquí $M\ge\ell^2$, así que $h$ crece como potencia. En la testigo que cobra el exceso se reoptimizan libremente los bordes entre sus cortes originales.

**Encuentros.** Para dos piezas temporales de la subdivisión, tomo las dos canónicas de flanco que usan los dos extremos izquierdos y los dos derechos respectivamente. En cada fila $k$ considero el intervalo cerrado entre los cortes $t_{k-1},t_k$ en el orden con lados de marcas desdoblados. Un punto común de los intervalos de dos caminos permite un empalme en esa fila. Se puede refinar la rejilla con los cortes efectivos de la testigo, aun si están en huecos. Los pesos se suman con la convención semiabierta.

Si la testigo toca el flanco izquierdo en el primer borde y el derecho en el último, uso la esquina que empieza a la izquierda y termina a la derecha. Por orden de las canónicas, sus cortes están entre los de los flancos. Escribamos $b_k$ para sus cortes y $t_k$ para los de la testigo. Si no se tocaran en el primer borde, $b_0\le t_0$ y la disjunción de los intervalos en cada fila darían por inducción $b_k<t_{k-1}$ en todas esas filas. El flanco izquierdo termina cada fila a lo sumo en $b_k$, contradicción. Desde el otro extremo se usa el mismo argumento en orden inverso. La combinación opuesta se trata invirtiendo las desigualdades. Si el flanco tocado es el mismo en ambos bordes, basta él.

Entre los dos encuentros se injerta en la canónica de vértices el tramo exacto de la testigo. Se preservan todos los cruces de $J$, incluidos entrada y salida, sus visitas y $V_J$. El costo del injerto es el déficit del tramo frente al libre entre encuentros, por optimalidad de la canónica allí. Es a lo sumo el déficit de la testigo por sustitución en ésta. En consecuencia $(-T_J^\tau)_+$ de la esquina domina el exceso ensayado. No se usó herencia canónica para la testigo de visitas.

**Sin encuentro en un borde.** En ese borde la testigo queda estrictamente entre los dos flancos fila por fila. Los tres caminos son libres entre sus cortes y disjuntos en marcas. Se admite la reflexión del último borde con los dos límites laterales. Aun ajustando cada extremo en una marca el error agregado es $\le6$, dentro de (B3). Se elimina el borde conservando íntegros $J$ y sus cortes. El déficit de la restricción tampoco aumenta.

Para precisar la independencia, sea $M'$ la altura actual y $E_j$ la diferencia entre la separación de los centros y $M'\tau$. Para cada pieza del solo borde ensayado, la salida de los flancos cae en un intervalo determinista de radio $K w_h$ por [08, (2)]. Variar el extremo opuesto sobre la celda entera añade $O((h/M')w_M)=O(w_h)$. Se cubre la salida con un número polilogarítmico de celdas y se mantiene entera la celda opuesta. Se obtiene
$$
 |E_{j+1}|\le (1-h/M')|E_j|+C(w_M+K w_h).
$$
Así $|E_j|\le K'w_M$ hasta profundidad $d_0$. En cualquier vértice $M/2\le M'\le M\le H_0$ y la pendiente verdadera difiere de $\tau$ en $\le K''\ell M^{-1/3}$, de modo que (3) es aplicable directamente. No se paga un cambio de centro de orden $q_M M^{-1/3}$.

El suceso ampliado de tres caminos sólo pide su existencia en las filas retiradas con esos intervalos deterministas. El supremo residual sólo usa las demás filas. Antes de multiplicar probabilidad y media se olvidan la elección de la testigo y la regularidad. Para piezas de ancho $\le \zeta w_h$, $\zeta=\Lambda^{-B}$, [07, (B3)] cuesta $K\zeta^{9/8}$ más excepción arbitraria, ampliando $\zeta$ por una constante según el compacto al usar $W=\lambda h^{2/3}$. Se suman $O(\Lambda^{2/3}\zeta^{-1})$ piezas de **un solo borde** en ese término. El costo de pares de piezas sólo aparece en el término de vértices. Con $F_j$ el supremo de las medias a profundidad $j$ y $0<\alpha'<\alpha/2$,
$$
 F_j\le C_{\alpha'}K_B\ell^{\alpha'}B_M
            +K\zeta^{1/8}F_{j+1}+O_A(\ell^{-A}).
$$
El exponente de $K$ en la contracción se fija antes que $B$. Se puede imponer $K\zeta^{1/8}\le\Lambda^{-2}$, y $F_{d_0}\le Cq_M$. Esto prueba (6). Para la medibilidad se puede tomar directamente el supremo conjunto sobre los extremos y la testigo. En cada celda de orden de las marcas con lados, el libre y los pesos son constantes y el término de duración es afín en los cortes. Los extremos y los cortes obedecen restricciones lineales en un número finito de casos en cada ventana finita.

## 4. Localización de los cortes de la testigo

Sean $\delta<\eta/100$ y $\alpha<\delta/10$ positivos. Los $N=\lceil2\ell^\delta\rceil$ primeros bloques cumplen $\lceil H/N\rceil\le H_0$ para $\ell$ grande. Si $v_b=2^{-8}$, la profundidad elegida cumple
$$
 v_b\ell^{-4\delta}\le v_b^{J_*}\le\ell^{-4\delta},
 \qquad 2^{J_*}\le 2\ell^{\delta/2}.
$$
Los redondeos de altura añaden a lo sumo un error acotado por la serie geométrica en $v_b$. Los nodos de nivel $j$ tienen altura $\asymp H\ell^{-\delta}v_b^j$. Las piezas finas son los centros internos y las hojas, en total $O(\ell^{3\delta/2})$, de alturas $u\in[L,H_0]$ con $L=c H\ell^{-5\delta}$. Como $H>R>\ell^P/2$, $L\gg\ell^2$.

Sólo interesa una testigo de visitas completas con déficit $b<Hv_R(\lambda)\le Cq_H$. Para cada pieza,
$$
 u^{-1/3}\sqrt{\Lambda+b/s_u}
 \le K L^{-1/3}+C\ell^{-3/4+5\delta/2}=o(1).
$$
Esto autoriza [08, (2)](08_geometria_minima.md) incluso si $b>s_L$. Las pendientes son comparables en todas las piezas. Preservando cada corte de la partición fina, se gana al menos $u v_R(\mu)-C\ell^\eta B_u$ al liberar una pieza de pendiente $\mu$. Aquí se usa (2) hasta $H_0$, simultánea antes de elegir los cortes. La suma de los lineales de (A) es exactamente $d(\lambda)\sum u(\mu-\lambda)=0$ por cobertura de todas las filas. Para la nueva cadena de déficit $0\le b'\le b$ la misma cota de duración sigue siendo aplicable. Da (7) para la **misma** $\Delta$, pues las duraciones de las piezas no variaron.

Verifiqué las tres absorciones de (7). Por [22, (3)] se tiene $q_H\rho(K L^{-1/3})\le K'\ell^{10\delta/3} B_H$. El cuadrado de la parte que contiene $b'$ se paga con $C_\alpha\ell^{\alpha-3/2+5\delta} b'$. Para la parte lineal,
$$
 C_\alpha\ell^{\alpha-1/2} q_H\sqrt{b'/(\sqrt\ell L)}
 \le b'/4+C_\alpha'\ell^{2\alpha+5\delta}q_H\ell^{-5/2}
 \le b'/4+C_\alpha''\ell^{2\alpha+5\delta}B_H .
$$
Se usó $\sqrt{q_H}\le\ell^{5/2}$ en el último paso. Queda $b'\le C'\ell^{\eta+8\delta}B_H$ y en particular
$$
 b'/s_L\le C''\ell^{\eta+(29/3)\delta-\sigma_1}.
$$
El exponente es estrictamente negativo. En esta cadena se vuelve a aplicar [08, (2)] a los nodos, centros, hojas y prefijos no vacíos que delimitan esas piezas. Todos tienen altura al menos $L$. Se obtienen errores $K w_M$ en duración de un nodo de $M$ filas y $K w_H$ en posición. Los mismos errores valen en los tiempos de la testigo que interesan para seleccionar celdas. No se hizo una afirmación de proximidad en cada corte interior de las piezas.

## 5. Signo en (10), celdas e independencia

Se redondean los dos tiempos extremos de la raíz a enteros. Para su pendiente $\tau$ se tiene $|\tau-\lambda|/\ell\le 2/(\ell H)$, y (A) da (9) por [22, (3)]. Se usa la misma $\tau$ en todos los nodos de esos datos redondeados.

Al liberar los dos bordes de $U$ entre sus tiempos sobre la testigo, el déficit frente al libre de $U$ disminuye exactamente en la suma de los déficits locales de los bordes. La cadena resultante es admisible para las exigencias del centro y tiene el mismo $V_{J_U}$. Restando $C_\tau(J_U,V_{J_U})$ se obtiene una cantidad **mayor o igual** que $T_{J_U}^{\tau,U}$. La aditividad de los otros dos términos afines da (10), con el sentido requerido para el signo bajo. En los primeros $N$ bloques basta que la suma de déficits sea a lo sumo $b$.

Por §4 la pendiente de cada nodo dista de $\tau$ en $\le K\ell M^{-1/3}$. En las hojas se usa (2) anterior para las visitas completas y (A) para comparar con $C_\tau$. En los nodos internos se usa [22, (2)] para su centro. En ambos casos el término $C_\alpha\ell^\alpha q_M\rho(KM^{-1/3})$ se absorbe en $C'\ell^\eta B_M$ por [22, (3)] y $\alpha<\eta$. Como $M\gg\ell$, $B_M/B_H\lesssim\sqrt{M/H}$. El costo total de las hojas en unidades de $\ell^\eta B_H$ es
$$
 O(\ell^{\delta+\delta/2-5\delta/2})=O(\ell^{-\delta}).
$$

Para cada nodo interno, dadas las filas y los datos redondeados, las entradas tienen un corredor determinista de radio $K w_H$. Una vez fijada la celda de entrada de ancho $w_M$, bastan $K'$ celdas de salida por la duración $M\tau+O_{\log}(w_M)$. Se obtienen $\le K''(H/M)^{2/3}\le K'''\ell^{10\delta/3}$ pares deterministas, todos en el rango de (6). El máximo de los supremos de (6), truncado en $C_1\ell^\eta B_M$, domina la contribución real en el evento simultáneo por el tope anterior. La variable truncada se define para todos los entornos y sólo usa los relojes del nodo. Multiplicarla por el indicador de regularidad de la raíz impediría el argumento de independencia.

El cálculo de media para los nodos interiores da
$$
 \sum_{j<J_*}\sum_{U\ {\rm de\ nivel}\ j}\mathbb E X_U
 \le C_\alpha K\ell^{\alpha+23\delta/6} B_H
               \sum_{j\ge0}(2\sqrt{v_b})^j
 =o(\ell^\eta B_H/J_*).
$$
Aquí $2\sqrt{v_b}=1/8$ y $\alpha+23\delta/6<\eta$. En una misma generación hay independencia por filas y tope común $A_*=C_2\ell^{\eta-\delta/2} B_H$. Para $t_*=\ell^\eta B_H/(3J_*)$, la desigualdad de [13, §3](13_sumas_canonicas.md) se lee
$$
 \Pr\!\left(\sum_U X_U>t_*\right)
 \le\exp\!\left(\frac{-t_*+(e-1)\sum_U\mathbb E X_U}{A_*}\right)
 \le \exp(-c\ell^{\delta/2}/J_*).
$$
La unión sobre franjas, generaciones y tiempos enteros es polinómica. Sólo después se agregan los fallos de los eventos comunes. Sumando (10), el error de los centros es a lo sumo $\ell^\eta B_H/3$. Los de las hojas y (9) son $o(\ell^\eta B_H)$. Por tanto $b\ge H v_R(\lambda)-\ell^\eta B_H$ para todas las testigos de la banda nueva. El signo alto de [23, (5)] asegura también la viabilidad.

## 6. Las dos inducciones y sus límites

Para $P,Y$ fijos se eligen $\eta,\delta,\alpha$ en ese orden. Subir por factores al menos $\ell^{\delta/2}$ salvo en el último paso cuesta un número acotado de etapas para $\delta$ fijo. La inducción se enuncia en cada altura para todo compacto positivo y grado de ventana, y al invocar la etapa anterior se pide el compacto ampliado y la ventana suficiente. Las pendientes efectivas en cada uso son comparables por duración, por las celdas o por el redondeo ya controlados. Las elecciones de exponentes de excepción admiten las uniones requeridas y el pago de cantidades polinómicas. El centro físico se conserva cuando varían esos exponentes. Al terminar se obtiene la afirmación para cada pérdida $\epsilon>0$.

Para la inducción exterior se tiene
$$
 6-P_i=3(5/6)^i,\qquad
 P_{i+1}-P_i=2+2P_i/3-P_{i+1}=(6-P_i)/6>0.
$$
Se puede aplicar la etapa $i$ con $Y=P_{i+1}$. Antes de construir el centro siguiente quedan disponibles el control simultáneo con cualquier pérdida hasta $R_{P_{i+1}}$ y (A) del centro saliente, incluso en las ventanas de la auxiliar con tiempos de orden $\ell^{121}$. Para un $P>3$ intermedio se elige $i$ con $P_i<P\le P_{i+1}$ y se usa esa misma salida como entrada de [23] en $P$. Así se evita toda circularidad en la elección de alturas y centros.

Los dos márgenes que utiliza la prueba son $\sigma_2-3\eta$ en el precio de los cortes y $\sigma_1-\eta-29\delta/3$ en la localización, además de la separación pedida por [22]. Ninguno exige uniformidad al hacer variar el número de etapas. Tampoco queda justificado tomar ese número creciente con $\ell$. En $H\asymp\ell^6$ el cociente $\sqrt{q_H}/s_H$ ya es de orden uno.

El dictamen verifica el encadenamiento de [24]. Toma como resultados previos [22, (2), (7)], [23, (2)–(5)] con su hipótesis o arranque, [08, (2)] y [07, (B3)]. No vuelve a probar los lemas de separación ni las leyes que construyen las medias auxiliares.
