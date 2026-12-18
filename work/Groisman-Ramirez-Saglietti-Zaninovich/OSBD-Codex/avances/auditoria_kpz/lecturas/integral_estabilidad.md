# Lectura integral de 35–39 · Estabilidad, borrado y premios

**Dictamen interno.** Verifiqué las implicaciones de N108, N115, N116, N119 y N125 concediendo los enunciados anteriores del núcleo en el alcance indicado abajo. No encontré una brecha que invalide (Estabilidad), (Separación-interior), (Ganador-relleno) o (Premios). En N108 L40 conviene decir «colección determinista finita», como ya hace Y14. En N115 L45 se puede escribir $A^+$ al mayorar el exponente si se admite un $A$ de signo arbitrario. Ambas precisiones quedan justificadas aquí. En §4 doy la densidad exacta de la ley después del borrado y en §7 explicito cuántas opciones se pagan al elegir un premio real después de mirar el exterior. Son deducciones de esta lectura, prescindibles para el dictamen.

El control es localmente uniforme en $r$ en compactos interiores, con $c=v'(r)$ y $j=v(r)$. Las cotas uniformes admiten sucesiones deterministas de precios, fechas, traslaciones y datos en sus dominios. La simultaneidad para elecciones aleatorias dentro del mismo ambiente se prueba en cada paso. No supuse (CU), (IB), identificación del paisaje ni estimaciones posteriores a 39. La verificación termina en los cinco capítulos indicados.

## 1. Hipótesis de lectura y costos por ley

Uso N017 L5–22, 113–134. El premio de una trayectoria es $Z_r=W+r\Delta i-j\Delta t$ en tiempo físico, aun cuando se la elige leyendo hacia atrás. Cada marca se cobra según la fila posterior física, incluso en una permanencia. Se prueban las restricciones de posición en ambas caras de cada salto. Los máximos sin acceso valen $-\infty$ y las respectivas exponenciales de parámetro positivo valen cero. $H^+$ sólo entra en normas cuando también se paga la falta de acceso. La monotonicidad de la fila física entre extremos acotados reduce esas consultas a recintos finitos. Para posiciones libres se agotan recintos o se usan directamente las cotas simultáneas correspondientes.

De N068 L31–45 empleo únicamente
$$
 R_u=B_u^2,\qquad d(u/s)^\theta\le B_u/B_s\le C(u/s)^\Theta
 \quad (1\le s\le u),\qquad 0<\theta<1/3<\Theta<1/2 .
$$
Los parámetros pueden depender del compacto. N076 L53–60, 74–84 da puentes para ventanas deterministas a distancia transversal acotada en unidades propias, fallo de acceso exponencial y módulo al mover cualquiera de las dos filas. N071 L3–19 y N078 L3–9, 57–63 controlan los tramos y la oscilación. N092 L3–21, 57–64 da las probabilidades de exceso en una pareja o con toque de celda. De N107 L5–14, 30–64 empleo el paso negativo para intervalos deterministas arbitrariamente situados, las elecciones extremas y las cuentas de ramas, incluida la versión filtrada por el tramo final.

| Paso | Información que se fija | Ley bajo la que se paga |
|---|---|---|
| N108 L7–26 | Celdas iniciales deterministas | Poisson ordinario de toda la losa, con unión en itinerarios |
| N108 L40–75 | Franja determinista y exterior, incluido el umbral | Poisson ordinario dentro de la franja |
| N115 L26–47 | Lista de integración completa y sector opuesto | Asociación en el sector libre, costo de un rival en un Poisson completado, luego esperanza ordinaria del número de clases |
| N115 L52–77 | Pareja de datos independiente de toda la losa | Preparación en la ley ordinaria, casi empate con lista exterior, tamaño medio ordinario de esa lista |
| N116 L26–37 | Una arista y un tiempo de prueba | Mecke ordinario en la fila superior. El fondo de la integral está sin la marca |
| N119 L62–76 | Nivel elegido por las leyes y región determinista | BK ordinario, Markov en el exterior, asociación en el núcleo |
| N125 L54–87 | Elecciones por ley de representantes y componentes | Producto de regiones disjuntas para $E$, dos comparaciones de densidad diferentes para $G$ dado $E$ |
| N125 L118 | Opciones prefijadas, cada exterior o el par de exteriores | Markov en las marginales exteriores y sorteo interior de ley ordinaria dado todo lo revelado |

## 2. N108 · Ganancia en una franja

**L3–26.** Sea $k_0$ el descuento de N078 L7. Con $d_j=|a_j-a_{j-1}|$, $D_j\ge d_j-1$ en unidades del paso. Para $2k\le k_0$, si $V_j>u>0$, algún camino satisface $Z_r/B_s+k_0D_j>u-k_0$. La integración de la cola da $\mathbb E\exp(\lambda V_j)\le C$ uniforme para $\lambda>0$ pequeño. Los $V_j$ de un itinerario fijo se consultan en intervalos temporales disjuntos. Al sumar las cotas exponenciales en los incrementos, el costo de fallo es
$$
 N\left(C e^{-\lambda C_0}\sum_{q\in\mathbb Z}e^{-\lambda k |q|}\right)^m .
$$
Elijo $C_0$ para tener base menor que uno. Sobre el éxito simultáneo, para una trayectoria de premio al menos $-mB_s$ vale
$$
 -m\le\sum_j Z_r(\pi_j)/B_s
 \le \sum_j(V_j-2k d_j)\le C_0m-\sum_j k d_j .
$$
Por tanto $\sum_j(d_j+V_j)\le [(C_0+1)/k+2C_0+1]m$. Tomar $J$ mayor que el doble del corchete asegura al menos $m/2$ pasos moderados. Esto permite elegir al testigo mirando todos los relojes y sólo retener la cota de su premio efectivo.

**L28–35.** A la escala $s/3$ los dos conjuntos de puntas y las dos filas redondeadas caben en ventanas ampliadas por un factor fijo según $J$. En los tercios primero y último, N076 con acceso deja simultáneamente los dos pisos $-K B_s$ con probabilidad conjunta al menos $1/2$. En el tercio independiente del medio el desajuste del avance es a lo sumo una fila. El nivel $x=(J+1+2K)B_s$ cumple $B_{s/3}\le x\le a_0s/3$ para $s$ grande y $x/B_{s/3}$ está acotado. N092 da un piso de probabilidad $p_1>0$. De la intersección se descuenta una sola vez la posibilidad de **algún** escape con premio al menos $(J+1)B_s$. Su oscilación es al menos $D_0-1$ en unidades $R_s$ y N078 permite pagar menos que $p_1/4$. Queda $p\ge p_1/4$. El evento obtenido por existencia de conexiones confinadas es local y creciente. Las marcas nuevas sólo pueden añadir cobros a la trayectoria fija.

**L38–55.** Fijo el exterior de la región y, para cada $Q$, todo salvo $Q$. Bajo esta segunda ley condicional $P_Q$, el reemplazo independiente da
$$
 P_Q(A_Q)\,P_Q(E_Q\cap F^c)=0 .
$$
Si el primer factor es positivo, $E_Q$ fuerza $F$, y $E_Q$ tiene probabilidad $p_Q\ge p$. Se obtiene $E_{P_Q}[\mathbf1_F W_Q]=P_Q(F^c)\ge P_Q(A_Q)$. Si es nulo, la asociación dentro de $Q$ da el mismo mayorante de $P_Q(A_Q)$. Tras reintegrar, en la primera ley condicional $\mathbb E W_Q=0$ y $\mathbb E W_Q^2=p_Q^{-1}-1$. Cada caja se solapa sólo con un número acotado de cajas del mismo paso. Las restantes son independientes por regiones disjuntas, con los bordes temporales deterministas nulos. La varianza de la suma es $\le C\#\mathcal B$ y Cauchy–Schwarz con el indicador centrado da (Covarianza-cajas).

La finitud en este argumento importa. A $s$ fijo grande pueden tomarse infinitas cajas disjuntas en el mismo paso. El vacío de cada una tiene probabilidad uniformemente positiva porque sus medidas son acotadas y en vacío no se pueden enlazar todos los avances pedidos. Por independencia, $W_Q=-1$ infinitas veces casi seguramente. La serie sin truncar ni siquiera tendría términos tendiendo a cero. Basta enunciar la cota para toda familia finita, que cubre exactamente el uso en L73.

**L58–84.** Los $O(m(1+DR_T/R_s))$ pares de paso y celda son deterministas y sus cajas caben en la franja por $R_s/R_T\le C(\zeta/m)^{2\theta}$. En $F=\{M_1>z\}$, $z$ y los precios fuera de la franja están dados. El testigo original tiene valor estrictamente mayor que $z-B_s$. Se descarta su paso entero y se vuelven a unir sus dos filas por la caja, incluso si el paso original salía de ella. La mejora $\ge B_s$ fuerza $F$. El resto del testigo está en otros pasos. El nuevo trayecto sólo debe permanecer en la franja. Hay al menos $m/2$ cajas con este testigo. Al dividir la cota de covarianza por $m/2$ queda
$$
 C\sqrt{(1+DR_T/R_s)/m}\le C_{D,\zeta}m^{\Theta-1/2}.
$$
Para $m=\lfloor c_* b^{-1/\Theta}\rfloor$, $B_s/B_T\ge C^{-1}(\zeta/m)^\Theta\ge C^{-1}(\zeta/c_*)^\Theta b$. Si $bB_T\ge1$ entonces $m\le c_* C'T$. Se fija $c_*$ chico para obtener $B_s>bB_T$ y $s\ge s_0$, y después $b$ chico para que $m$ sea grande. También $m B_s/B_T\ge d_\zeta m^{1-\Theta}$. Para $b$ fijo basta aumentar $T$.

## 3. N115 · De dos listas al casi empate

**L3–35.** Trabajo primero con $f,g$ fijas. Pueden tener dependencia mutua arbitraria si el par es independiente de los relojes. La fracción se mide en el sentido de lectura. A una salida $z$ accesible le corresponde una única trayectoria inferior, incluida su lista completa de marcas pagadas. Para una lista de integración $\pi$ escribo $D_\pi$ para el evento de que, al añadir la lista al fondo, sea exactamente la elegida. Para todo ensayo de caminos $A$,
$$
 \mathbb P(z\text{ accesible},A)
 =\sum_{k,\ \text{filas y decisiones}}
 \int_{0<t_1<\cdots<t_k<T}
 \mathbb E[\mathbf1_{D_\pi}\mathbf1_{A(\omega+\pi)}]\,d\mathbf t.
$$
Incluyo la fila física inicial y los saltos o permanencias en las decisiones. La lista vacía aporta su término. El orden físico de tiempos elige una sola tupla de Mecke y las marcas verticales que el fondo pudiera añadir sobre $\pi$ impiden $D_\pi$. La integral cuenta una vez cada resultado accesible. Al retirar puntos del fondo en $D_\pi$, el valor elegido se conserva. Una alternativa que aún existe ya era posible antes con valor al menos igual. Todo empate que queda era previo y no puede quedar más abajo que la inferior. Así $D_\pi$ es decreciente en el fondo.

Para un rival a la derecha fijo el fondo $L$ en las filas $i\le\pi(t)$ en tiempo físico y dejo el sector $R^+$ de filas mayores con su Poisson independiente. La posición posterior define la frontera, sin coincidencias de tiempos del fondo con la lista salvo nulos. En $D_\pi$, por N107 L50, el inferior $\pi_{z'}$ de cada salida menor accesible satisface $\pi_{z'}\le\pi$ en cada corte. Al restringir a tales trayectorias, se mantienen tanto los accesos como esos inferiores. El test $C_L$ de que ninguna de esas salidas use la fila de $\pi$ en $\gamma$ se calcula por esta restricción sólo con $L$ y la lista. Por ello el evento de elección y primera salida de clase es $D_\pi\cap C_L$, decreciente en $R^+$ dado $L$. El rival estricto en ambas caras no cobra la lista y lo decide el sector $R^+$ con frontera prefijada. Su existencia $A_+$ es creciente, de modo que
$$
 \mathbb P(D_\pi,C_L,A_+\mid L)
 \le\mathbb P(D_\pi,C_L\mid L)\,\mathbb P_{R^+}(A_+).
$$
A la izquierda se fijan el lado derecho y la propia frontera. Los inferiores para destinos mayores son $\ge\pi$, de modo que allí se verifica la **última** salida de clase. La dirección física del lado manda en ambas lecturas. Un representante de la clase retiene el rival porque los prefijos son idénticos hasta $\gamma$.

**L37–47.** En el segundo factor completo con relojes ordinarios fuera del sector libre, sin la lista. El rival queda disponible. Sólo retengo el piso y la proximidad en una malla de $m$ pasos del tramo $h=\gamma-\alpha$. Si $\rho R<1$ no hay rival. En otro caso $T\ge d\rho^{-1/(2\Theta)}$ y con $m=\lfloor c_0\rho^{-1/(2\Theta)}\rfloor$,
$$
 s=hT/m\ge d h/c_0,\qquad
 (2\rho R+2)/R_s\le C\rho(m/h)^{2\Theta}\le C(c_0/h)^{2\Theta}.
$$
Elijo $c_0$ para entrar en (Paso-negativo). Los intervalos de la malla son deterministas para cada $\pi$. Al soltar el acuerdo de las filas en los cortes y multiplicar las exponenciales por independencia temporal se paga
$$
 \exp\{\lambda A B_T/B_s-\kappa m\}
 \le \exp\{C_h A^+m^\Theta-\kappa m\}
 \le C e^{-d\rho^{-1/(2\Theta)}} .
$$
El signo en L45 justifica usar $A^+$ si $A<0$, o directamente incluir ese caso en $A=0$. En las aplicaciones $A$ es un costo positivo. Volver por Mecke y sumar las salidas en el primer factor da exactamente $\mathbb E N_\gamma$ por lado, acotado por N107 L59–64. En particular el precio de la trayectoria elegida nunca se estima bajo una supuesta independencia del rival dado el ganador.

**L50–60.** Fijada una tolerancia $\epsilon$, N107 L52–57 y N076 dan un compacto determinista para los $p_z(f)$ y sus vecinos de radio $R$, y luego, en duración $\beta T$, los mismos controles para $g$ hacia ese compacto. Se incluyen el acceso, el piso $-LB$ para cada subtramo y su módulo. Si difieren las filas en $\beta'$, los dos inferiores de $g$ permanecen separados en ambas caras desde allí por prefijos. Con (Rival) para $g$ en el tercio medio de $(\beta',\beta)$, convirtiendo tiempos y unidades a $\beta T$, fuera de otro error $\epsilon$ en algún instante se separan más de $dR$. Uno queda también a más de $dR/2$ del de $f$. Por el módulo se fija una malla temporal de paso $\zeta T$ con variaciones $<dR/100$ y margen hasta $\beta',\beta$. En la malla espacial de paso $dR/100$ el error al centro más próximo es $\le dR/200$. Su suma cabe en el tercio central de radio $dR/30$. Los otros dos caminos evitan el radio $dR/10$. Se ha prefijado un número finito de franjas.

Para una franja $K$ calculo **primero** los inferiores de $f$ evitando $K$ en ambas caras y durante las permanencias. Ésta es una función del exterior $\mathcal O_K$ con los datos dados. Las operaciones de mínimo, máximo y sustitución preservan la restricción. **Después** filtro las salidas por el piso y confinamiento en el tramo final desde $\beta$. La lista $\mathcal Y_K$ de filas en $\beta$ queda en $\mathcal O_K$. Filas diferentes tienen tramos finales ordenados y sin cobros comunes. N107 L64 para $(1-\beta)T$ da $\mathbb E|\mathcal Y_K|\le C_\epsilon$ en la ley ordinaria, aun si la restricción anterior resulta muy rara. Todo elegido irrestricto que evita $K$ se conserva, y en el éxito anterior su fila entra en la lista.

**L62–77.** Para $y$ de esa lista, $M_0(y)$ es exterior. En la duración completa hasta $\beta$ y desde un corte auxiliar posterior a $K$ hasta $\beta$ se aplica N076 L76–84 con ventanas deterministas y duraciones comparables a $T$. A $\eta$ fija, $\rho$ suficientemente chica y después $T$ grande, la pérdida por mover $w$ o $w'$ a $y$ es $\le\eta B$ salvo error prefijado, también para la lectura inversa cambiando la fila inicial física. Una pérdida compara los dos máximos y otra cambia la última parte, óptima entre sus extremos. Resultan un camino evitante y uno central con valores $\ge M(y)-2\eta B$, donde $M$ es el máximo irrestricto. En particular
$$
 M_0(y)>-\infty,\quad M_1(y)\le M(y)\le z_y=M_0(y)+2\eta B,\quad
 V_{\rm central}\ge z_y-4\eta B>z_y-B_s
$$
con (Pasos) para $b=4\eta$. El piso $-LB\ge-m B_s$ se cumple para $\eta$ pequeña. Los índices físicos iniciales de la franja son a lo sumo $C_\epsilon(1+m^{2\Theta})$. (Moderado) se exige una vez por franja en la ley ordinaria.

Para el evento malo $A_\rho$, sea $G_0$ la preparación anterior. En $C_{K,y}$ retengo sólo $M_1\le z_y$ y la existencia de un testigo central con suficientes pasos moderados y valor $>z_y-B_s$. No exijo reconocer la trayectoria original. Entonces
$$
 \mathbb P(A_\rho)\le
 \mathbb P(G_0^c)+
 \sum_K \mathbb E\sum_{y\in\mathcal Y_K}
 \mathbf1_{\{M_0(y)>-\infty\}}\,
 \mathbb P(C_{K,y}\mid\mathcal O_K).
$$
La última probabilidad es $\le C_\epsilon m^{\Theta-1/2}$. En particular el límite superior en $T$ y luego en $\rho\downarrow0$ está acotado por
$$
 C\epsilon+C_\epsilon\left[
 (1+\eta^{-2})e^{-d_\epsilon\eta^{-1/\Theta}}
 +\eta^{(1/2-\Theta)/\Theta}
 \right].
$$
Las constantes de geometría se fijaron antes de $\eta$. Se hacen tender a cero primero $\eta$ y luego $\epsilon$. Esto demuestra la estabilidad en los límites declarados, sin postular tasas para los controles previos en compactos crecientes.

## 4. N116 · Ley de la separación borrada

**L3–24.** Las alturas son enteras en la escala original y la elección es la inferior. Escribo $l=i+1$, $f=1+(h_{i-1}-h_i)^+$. El avance elegido desde $i$ exige $h_i\ge h_l$. El valor de la rama que permanece en $i$ es $F'=h_i+P_i$ y el otro es $G'=1+h_i+Q_l$. Las alternativas por el otro lado dan $P_i\ge 1+P_l$ y $Q_i<1+Q_l$. Una igualdad en la última dejaría a la fila inferior también óptima en el corte posterior e impediría la separación. En el ambiente borrado la marca simple de $l$ restaura ambos valores. Según N036 L19–33, el vector $H$ de (Datos-arista) tiene coordenadas $F'+f$ y $G'+X_b$ con
$$
 X_a=f,\qquad X_b=(f+Q_i-1-Q_l)^+\le f-1.
$$
Todavía vale con $P_l$ o $Q_i$ igual a $-\infty$. Al insertar $i,l$ el aporte de $l$ hacia $a$ no excede $F'+f$ y hacia $b$ da $G'+f$. Así $d_a=0$, $d_b=f-X_b$. N036 L53–57 y N059 L3–18 dan
$$
 B_{ab}=f-X_b\ge1,\qquad
 I_{ab}=\int_0^{f-X_b}(X_b+s)\,ds=(f^2-X_b^2)/2\ge1/2.
$$
En particular el cociente de N116 L6 es $1/(f+X_b)$.

**L26–37.** Sea $S(i,u,\omega)$ el indicador de separación precisamente en la marca añadida $(i+1,u)$ al fondo $\omega$. Con los datos anteriores fijados, Mecke en la fila superior sustituye el primer miembro de L27–34 exactamente por $\int_{\mathcal C}S U\,d\lambda$. Se cumple $S\le B_{ab}\le 2I_{ab}$. En una región determinista que contiene las marcas posibles se puede fijar el exterior, y el ensayo en la suma se lee tras borrar. Es esencial la fila $i+1$. Por ejemplo, si el ensayo inspeccionara directamente la presencia de una marca en $(i+1,u)$ **antes** de suprimirla, el sumando valdría uno por separación y la integral de ese ensayo en el fondo sería cero.

En la versión estacionaria N111 L3–19 permite agotar por horizontes con entrada causal y la misma separación donde ya ocurrió. Los integrandos no negativos dan el paso al límite. Más precisamente, si $\widehat\eta$ es la ley conjunta del punto de separación y del ambiente de relojes tras borrarla, con la evolución recalculada desde el pasado conservado, trasladando $a$ a cero y escribiendo $n=b-a$,
$$
 d\widehat\eta=S\,d\lambda,\qquad
 \frac{d\widehat\eta}{d\nu_n}
 =\mathbf1_{\{I>0\}}\frac{M_n S}{I}
 =\frac{2M_n}{f^2-X_b^2}\quad\text{en }\{S=1\}.
$$
El cociente se define cero cuando $S=0$. En efecto $S=1$ obliga a $I>0$ y $d\nu_n=I\,d\lambda/M_n$. Por $S\le B_{ab}$ la densidad queda acotada por $2M_n Z_*\le2M_n$ bajo $\nu_n$. Ésta es una manera de ver la dominación de L37 y su alcance para ensayos exteriores. La unicidad de la separación implica además $\int S\,d\lambda=1$. La identidad no presupone que todo punto de contacto se vuelva separación por una sola inserción.

## 5. N119 · Probabilidades de relleno y perfiles

**L3–45.** Para $t=\sigma S$, $X_l=B/b_l$ y una lista finita de niveles positivos, primero se fija $\sigma$ pequeña y después $S$ grande. Se tiene $lB/B_t\ge d l\sigma^{-\theta}$ y $lB/t\le C l S^{\Theta-1}/\sigma$. N092 L9–21 se aplica con $N_t(B_t)=1$ y da
$$
 d_l\sigma^{-\theta(1+\omega)}\le N_l=lX_l
 \le C_l\sigma^{-\Theta(2-\omega)}.
$$
Para cocientes $N_{l'}/N_l$ las constantes de N092 son independientes de los niveles dentro del dominio. En N078 L57–63 la oscilación en escala $t$ es $D R/R_t$. Al usar $b=b_l$ el lado izquierdo vale al menos
$$
 kD X_l^2-C_0(1+D)X_l
 \ge (k/2)D X_l^2\ge C_*N_l+(k/4)\delta X_l^2
$$
si $D\ge\delta$ y $\sigma$ es suficientemente pequeña. El número de celdas de toque es $O_{C_0}(1+\sigma^{-2\Theta})$. Se absorbe, junto con cualquier $\exp(MN_l)$ a $M$ fijo, por la potencia cuadrática de $X_l$. Esto justifica (Excursión-breve) incluso para un premio negativo proporcional a $D$.

Para $p_l$, N092 en una pareja de filas más próximas al centro da el piso. Escapar implica $D\ge r_0/2$ para $S$ grande, con costo absorbible en ese piso. Para $q_l$ uso N092 L59–64 en las celdas de salida. En la comparación $q_l\le C_1p_l$ hace falta una unión de tamaño absoluto. Pago primero $D\ge r_0/4$ por excursión. Luego bastan 40 intervalos iniciales de longitud $r_0/2$. Desde cada uno el resto de caminos está a distancia a lo sumo $r_0/2$ de su centro y cabe en una traslación entera de la banda de radio $r_0$ al costo de redondear $\le1/R$. El umbral de escalas sí puede depender de la lista y de $r_0$.

**L47–76.** Con $N=N_{\lambda_0}$ y $x_l=-\log p_l$, fallar en todos los pares consecutivos el control de $q_J^2$ implicaría
$$
 x_{\gamma^m\lambda_0}>
 2^m x_{\lambda_0}-(2^m-1)(d'N+2\log C_1).
$$
El paréntesis es $\le dN/2$ para $d'<d/4$ y $\sigma$ pequeña. El techo $C'\gamma^{m(2-\omega)}N$ contradice esto para un $m$ fijo pues $\gamma^2<2$. Fijado $C_2$, el cociente inferior de tasas permite elegir $C_3$ con $dN_{C_3\lambda_0}\ge C N_{\gamma C_2\lambda_0}+d'N$ para pagar $q_{C_3\lambda_0}$. Los números de ensayos y los factores se fijan antes de reducir $\sigma$. Se puede elegir el primer $J$ válido según las leyes, aun si varía con $S$.

Escribo $p_0=p_{\gamma J}$ y $A_i$ para los cinco éxitos. La existencia de una trayectoria alta entre puntas de $K_1$ tiene certificado creciente formado por sus cobros, que incluyen los avances. BK en el ambiente ordinario da $\mathbb P(A_2^c)\le q_J^2$. Además $\mathbb P(A_4^c)\le q_M$. Fallar $A_3$ exige $D\ge9r_0$, $|x|,|y|\le D+r_0$ y $U\ge-C'(1+D)$. Por (Excursión-breve) y el piso de $p_0$,
$$
 \mathbb P(A_2^c\cup A_3^c\cup A_4^c)
 \le C e^{-d'N}p_0 .
$$
Dado el exterior, Markov permite exigir costo condicional $\le p_0/4$ salvo probabilidad exterior $\le4C e^{-d'N}$. Para $A_5$ se redondea la entrada hacia el interior con error de avance de a lo sumo una fila. Por N076 aplicado a ventanas ampliadas propias por celda de salida, a orden $h$ fijo,
$$
 \mathbb P(A_5^c)\le C_h(1+\sigma^{-2\Theta})
 \big(M^{-h}\sigma^{h\theta}+e^{-d\sigma S}\big).
$$
Tomo $h\theta>a+2\Theta$ y $S$ grande después de $\sigma$. Markov al umbral $1/4$ deja un segundo costo exterior. La suma de ambas excepciones es $\le\sigma^a$. En los exteriores retenidos $A_1$ tiene probabilidad $p_0$ y, por asociación de $A_1,A_5$ en el núcleo, la intersección tiene probabilidad $\ge3p_0/4$. Descontar las otras tres fallas deja $p_0/2$, positivo uniformemente en $S$ a $\sigma$ fija. Restar de $p_0$ directamente el fallo ordinario de $A_5$ perdería el control. Las condiciones 3 y 4 exigidas además en un ambiente original se estiman en su marginal ordinaria.

**L79–104.** La salida $h_+$ debe ser la propagación original de $h_-$ con la misma ancla y unidades. En los dos radios $w$ está acotado por $2^{3/4}$ y $11^{3/4}$ respectivamente. Para cualquier lista posterior admisible el candidato de $A_1$ garantiza al menos $F+\gamma J-1-C(1+2\cdot2^{3/4})$. Un camino que evita el núcleo conserva sus cobros y llega a lo sumo a $F+1$ con entrada perturbada. Visitarlo con punta exterior pierde al menos $9C(w(x)+w(y))$ frente a ese techo. Con ambas puntas en $K_1$ se obtiene el techo $F+1+14C+U$. Así cualquier ganador requiere $U\ge\gamma J-19C-2\ge J$, pues $(\gamma-1)J\ge20(C+1)$. El argumento es determinista para todas las listas que pasen (Salida-cercana) y todos los ganadores alcanzados. El cobro común de dos se deduce de $A_2$.

Con la entrada intacta, para el aumento bastan 3 y 4 nuevos. Para la disminución a una salida exterior basta 3 original, porque su ganador tuvo que evitar el núcleo. Para una salida interior basta 5 nuevo, con pérdida $\le M+14C$. Esto da (Cambio-perfil) y muestra que 4 original es dispensable en este cálculo. En una sucesión de sustituciones se intercala en cada paso la evolución nueva desde la entrada original. La contracción del máximo más suma paga el error anterior en norma supremo y la comparación recién probada añade $(M+14C)B$ con el $B$ de ese paso.

## 6. N125 · Encuentro y niveles prescritos

**L3–24.** Con $q=B_{aS}/B$, N071 a la duración completa $aS\ge1$ tiene parámetro $(1+aS)/(aS)\in[1,2]$. En la misma recta de referencia da
$$
 U\le CV q(1+|x|/q^2)^\xi-kD/q
 \le C'V a^{\theta(1-2\xi)}(1+|x|)^\xi-k'a^{-\theta}D .
$$
Las normas de $V$ son uniformes para cada trozo determinista. En los dos tramos exteriores de longitudes $\ge S/3$ las ventanas propias necesarias son acotadas. Por N076 y N078 se obtienen los puentes y el techo $C-k|x|$ con probabilidad conjunta $\ge3/4$ uniforme. Para la losa central el techo $1+k|x|$ en los caminos que evitan el núcleo se decide por el exterior. El fallo cuesta $o_\sigma(1)$ porque $(1+|x|)^\xi\le1+|x|$. Se lo descuenta junto con la mala condición exterior de N119 antes del sorteo del núcleo.

En el éxito, desde cualquier pareja de extremos se gana $\ge\gamma J-2C$. Evitar el núcleo da $\le2C+1$ por cancelación del término $k|x|$, y visitarlo con alguna punta fuera de $K_1$ da $\le2C$. La tolerancia uno exige en el centro $U\ge\gamma J-4C-1\ge J$. Por N119 todo par de esos caminos cobra una marca común. Para un único punto compartido por todos los óptimos exactos, tomo el inferior entre las dos puntas mínimas y el superior entre las máximas. El mínimo y máximo punto a punto de un óptimo intermedio con cualquiera de los dos conserva la suma de cobros y las parejas ordenadas, luego produce óptimos. La extremalidad encierra al intermedio. La fila posterior en una marca común de los dos extremos es entonces la misma para todos. La afirmación de los casi óptimos sigue siendo por pares.

**L26–71.** Para cada centro y componente, el éxito de núcleo de nivel $\gamma J_i$ tiene probabilidad $p_i$. Se excluyen el techo excesivo y las dos listas de cobros disjuntas sólo en la banda de control, para mantener la localidad. El costo ordinario por BK y (Niveles-breves) es $o_\delta(1)p_i$. Partiendo el intervalo de valores de $V_*$ se obtiene una condición $E_i$ que exige ese éxito de núcleo, con
$$
 \mathbb P(E_i)\ge c_i p_i,\qquad
 c_i=\big[2(1+\lceil C_3\lambda_0/\lambda\rceil)\big]^{-1}.
$$
Los representantes se eligen por las probabilidades de los intervalos, con prioridad fija. Así $v_1\in[J_1+4,20 C_3]$ y los demás $v_i$ están en $[\gamma l_*,\varepsilon/100]$. Con $H_0>20C_3+2$ y $(m-1)\gamma l_*>H_{\max}$, el primer prefijo que cruza cada pedido existe, con excedente $\le\varepsilon/100$.

Se eligen $m$, $d=2m-1$, $\lambda$, $e$ y $L'$ antes de $\sigma$. Después $b$, $\delta$ y al final $S$. Para los conectores $a\in[\sigma/(2m),\sigma]$ se tiene $bR/R_{aS}\le C$ y $B_{aS}/B\le C\sigma^\theta$. N076 da el piso $-\lambda$ y acceso entre todas las parejas de la banda. Una salida del radio $r_0$ exige $D\ge r_0/2$, absorbible por excursión. Estas cotas son uniformes para ese rango de $a$ porque su mínimo es positivo a $\sigma$ fija. En los componentes omitidos se pide una sola pareja redondeada y se excluye el escape de oscilación $\ge b/2$ a $\delta$ pequeña según $b$. Cada requisito de conector u omitido tiene probabilidad al menos $1/2$. Las condiciones efectivas son existencias confinadas, medibles en sus respectivos radios. Las regiones de centros distintos son disjuntas y también lo son los trozos en tiempo. El producto de estos pisos y los $c_i p_i$ queda separado de cero uniformemente en $S$ para los parámetros fijados. En $E$ la concatenación alcanza $H_i-d\lambda$ en cada centro.

**L74–87.** Para un componente con centros designados $I$ y $o$ omitidos, completo sus núcleos designados con muestras nuevas independientes. Para todo ensayo no negativo $\phi$ del campo completado $N'$,
$$
 \mathbb E[\phi(N')\mid E]\le
 \frac{\mathbb E[\phi(N')\prod_{i\in I}\mathbf1_{\{\text{éxito del núcleo viejo }i\}}]}
 {2^{-o}\prod_{i\in I}c_i p_i}
 =2^o\prod_{i\in I}c_i^{-1}\,\mathbb E_{\rm ord}\phi .
$$
La igualdad usa independencia de los núcleos viejos frente a todo el campo completado. Los otros trozos se cancelan por independencia temporal. Un conector cuesta a lo sumo cuatro. Todo camino que evita los núcleos conserva su premio. Para él basta (Trozo-breve) bajo la densidad anterior haciendo el término positivo $\le e(1+|x|)^\xi$ y el descuento $\ge L'D$. El costo condicional de fallo se reduce tanto como se desee con $\sigma$ en los conectores y con $\delta$ en los componentes.

Para visitas con $D\ge b/2$ el reemplazo provisional podría destruir el testigo. Aquí se divide por toda la probabilidad del componente. Tomo $l=20C_3$ en la escala $\delta S$. Todos los niveles retenidos son $\le l$ y la pérdida al condicionar, aun para dos centros, es $\le C e^{2C' N_l}$. El fallo requiere $U\ge-L'D$ y el toque de una banda. Se paga por (Excursión-breve) con $M>2C'$ y $b$ ya fijado. La unión se hace en los $d$ trozos fijos. De este modo se alcanza $\mathbb P(G^c\mid E)\le\pi$.

**L89–116.** Con visita a un núcleo y $D<b/2$, el trayecto del componente está en radio $b/10+b/2<b$. Un ganador de $V_*$ tiene esa propiedad, pues en caso contrario (Fondo) lo limitaría por $e(3+A)^\xi<\gamma l_*$. En un activo se pueden sumar cobros localizados sólo de su centro. Su techo es
$$
 H_i+\varepsilon/100+d\lambda+de(3+A)^\xi\le H_i+3\varepsilon/100 .
$$
Para llegar a $H_i-1$ debe cobrar en el primer componente con nivel $\ge J_1$, pues su representante supera ese nivel en al menos cuatro. El cobro común queda decidido en la banda de control del primer componente, también entre dos ambientes que compartan esa región y esas decisiones y cumplan los éxitos requeridos.

Para un camino sin cobros localizados, la suma $D_b$ de oscilaciones de trozos de fondo satisface $D_b\ge D$. Para uno inactivo que sí cobra localmente, $D\ge r_0-b$ y $D_b\ge D-mb\ge3D/4$. En este segundo caso $M_0$ cubre incluso la suma de ambos centros. Desde cualquiera de las puntas de referencia, cada punta intermedia tiene módulo $\le|x|+D$. Así los términos positivos del fondo suman a lo sumo $de[(1+|x|)^\xi+1+D]$. En ambos casos $2de\le\varepsilon$, y en el segundo $(3L'/4-L-de)D\ge M_0$ por L93–99. Resulta (Inactivo) con el mismo eje transversal para todos los trozos.

## 7. Qué se puede seleccionar después de observar el exterior

N125 L118. Sea $\mathcal O$ el exterior de una región determinista que contiene los radios. Para cada opción prefijada $j$ la probabilidad de $E_j$ dada $\mathcal O$ es su probabilidad ordinaria. Defino $q_j(\mathcal O)=\mathbb P(G_j^c\mid E_j,\mathcal O)$. Entonces $\mathbb E q_j\le\pi$. Para $N$ opciones y $\lambda'>0$ se obtiene
$$
 \mathbb P\{\max_{1\le j\le N}q_j(\mathcal O)>\lambda'\}
 \le N\pi/\lambda'.
$$
El caso $\lambda'=\sqrt\pi$ recupera la cota del texto. Fuera de la excepción se puede elegir por el exterior cualquier índice de esa lista. Dado un par de exteriores de marginales ordinarias, con una muestra interior común ordinaria condicionalmente en el par, se pierden a lo sumo $2N\pi/\lambda'$ de exteriores. Sobre el resto y con la misma opción local, un sorteo conjunto logra $E_j\cap G^{(1)}_j\cap G^{(2)}_j$ con probabilidad $\ge p(1-2\lambda')$. Basta sumar los dos errores condicionados en el mismo $E_j$. Esta deducción no requiere independencia entre los exteriores.

**Deducción adicional para pedidos reales.** Fijados los centros, los parámetros comunes y las leyes, los representantes de todos los componentes pueden fijarse antes de saber $H_i$, según N125 L54–71. Para cada centro, $H_i$ sólo determina el índice final del prefijo. Quedan a lo sumo $m$ opciones por centro y por tanto $N\le m^2$ incluso para dos pedidos reales que dependan conjuntamente del exterior. Cada pareja de prefijos que se use se puede representar por un solo par de pedidos deterministas que la produzca. Para cada realización de los relojes, la definición de $E$ y $G$ de L71–87 es la misma para todos los pedidos de esa clase y las desigualdades de L89–116 se verifican para cada uno de ellos. Así el costo exterior es $\le m^2\pi/\lambda'$ en un ambiente. Como $m$ sólo necesita depender de $H_{\max}$, $\varepsilon$ y las constantes del compacto, puede fijarse antes de reducir $\pi$ y elegir $\sigma$. No se toma una unión sobre un continuo de sucesos. Para dos ambientes sigue haciendo falta la coincidencia de la condición local elegida y la ley interior dado el par de exteriores.

**Ensayos adversariales.** Si se elige entre opciones sin cobrar la unión, un exterior uniforme en $N$ valores y el fallo de la opción $j$ igual a «exterior $j$» da error $1/N$ por opción y uno para la opción adaptada. Omitir la información conjunta también es peligroso. Para dos vectores exteriores uniformes independientes de cuatro bits, su suma módulo dos tiene ley uniforme dada cada marginal y es determinista dado el par. El evento de vector nulo tiene probabilidad $1/16$ dadas las marginales y uno sobre la diagonal dado el par. Esto concuerda con O59. En N125 L118 se exige ya el sorteo correcto.

## 8. Contraste efectuado después de la reconstrucción

Los resultados coinciden con N117 L7–41, N118 L5–74 y 92–106, y N123 L7–57 y 67–110. Reexaminé los puntos de O56–O59. Dar a $z$ acceso al interior permitiría tomar $z=M_1$ en el acceso y destruir el ahorro de (Casi-empate). En el ejemplo de N118 L34, retirar la marca de fila cero cambia el primer destino sin cambiar la lista elegida hacia uno. Por eso se congela el sector opuesto. En N118 L104, con el desempate superior la palabra $l,i,l$ permite $Q_i=1+Q_l$ y anula el área. En N125 L118 ya se exige frescura conjunta. Estas cuatro objeciones delimitan los usos legítimos. El control de un esquema posterior que obtenga los datos mediante otra selección requiere verificar sus propias independencias o pagar la selección.

## Versiones

Fechas de los archivos en Santiago, UTC−03. Leí las pruebas antes de consultar las revisiones N117, N118 y N123. Revisión interna del 14 de diciembre de 2026. Las huellas siguientes se calcularon sobre los archivos y se contrastaron con VERSIONES.tsv.

| ID | Archivo | Modificación local | SHA-256 |
|---|---|---|---|
| N108 | [35_franja.md](../prueba/35_franja.md) | 2026-12-14 21:41:44 | `ee89d1bd3f7bf51390dc00fb683408615c600777072f5ba78edac04cfefb083b` |
| N115 | [36_estabilidad.md](../prueba/36_estabilidad.md) | 2026-12-14 21:45:19 | `966a54cbd5451d8fbc0c1e48dcfc9bd526369afb0262758180b806489deabd2a` |
| N116 | [37_borrar.md](../prueba/37_borrar.md) | 2026-12-14 21:46:18 | `f55a19d6ebc8a32fa7ce63dd97b7ac150c0a7d42195993a2a5c8e98f26e5c94b` |
| N119 | [38_relleno.md](../prueba/38_relleno.md) | 2026-12-14 21:52:10 | `6e75dfbf408a2af266dc81706338544a992492363928588d3bb0f439a7f325dc` |
| N125 | [39_premios.md](../prueba/39_premios.md) | 2026-12-14 21:58:39 | `9fd6dc7502382f2aef056436c35d594eb9e71b94fb06e3d3294b36aac0695862` |
| N017 | [01_modelo.md](../prueba/01_modelo.md) | 2026-12-14 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N036 | [09_intercambio.md](../prueba/09_intercambio.md) | 2026-12-14 19:04:10 | `e22f03afb8a2c04720e9b05b14263d66b934dfde61a589748eb083ff403178eb` |
| N059 | [17_contactos.md](../prueba/17_contactos.md) | 2026-12-14 20:30:07 | `054ba929901b8b99ba560fffbe71605fc5541855076bca62d39083f1ab1e61c6` |
| N068 | [22_escalas.md](../prueba/22_escalas.md) | 2026-12-14 20:46:50 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| N076 | [23_puentes.md](../prueba/23_puentes.md) | 2026-12-14 20:56:07 | `adf0a143f3460292679926aa96087ac66b82ee9a2b2c373d09bd5c74d8373099` |
| N071 | [24_tramos.md](../prueba/24_tramos.md) | 2026-12-14 20:50:43 | `8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a` |
| N078 | [25_excesos.md](../prueba/25_excesos.md) | 2026-12-14 20:56:08 | `4ef92aba93c3821ebfec5ea82c83b0ddfc8debb411e4820a6a09f583c663d2bb` |
| N092 | [32_derecha.md](../prueba/32_derecha.md) | 2026-12-14 21:18:07 | `cebbca950e542dcb7bff46ada2d2c78e7fc7d38ab105af7a4bbcf4b228744bb9` |
| N107 | [33_ramas.md](../prueba/33_ramas.md) | 2026-12-14 21:39:00 | `bfcd774af48f57022c083c67be240efe2fa77ec712ac2f236663142af36511d3` |
| N111 | [34_palabra.md](../prueba/34_palabra.md) | 2026-12-14 21:41:55 | `ae3358b0a97c75edf0c7a815fdba0e7e4ac4c8f4e7148f9770f6d8bb6cf92db6` |
| N117 | [covarianza.md](../lecturas/covarianza.md) | 2026-12-14 21:47:51 | `f49d843d9751a4e150114b3685c72b63c42d58831841b178be68e1640fb6b4eb` |
| N118 | [estabilidad.md](../lecturas/estabilidad.md) | 2026-12-14 21:50:37 | `97d9a32b3a6ae2d190aac3a1c0342f9d28879ce29a68202e23ac7ed651527865` |
| N123 | [relleno.md](../lecturas/relleno.md) | 2026-12-14 21:58:03 | `f547c0d274156aeb78318220ec0f2e41d3a3779d4a616e53d0e7325ef2036084` |
