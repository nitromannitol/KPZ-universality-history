# Presión y escalas locales de OSBD

**Segunda lectura independiente, 14 de diciembre de 2026, Santiago de Chile.** Reconstrucción desde las fuentes de las notas, sin usar dictámenes anteriores. Las referencias I y III con número son capítulos de los tomos, las letras entre corchetes son notas. Las líneas se refieren al Markdown individual, identificado al final. Escribo $j=v(r)$, $c=v'(r)$, $\eta_i=h_{i-1}-h_i$. En el equilibrio ordinario se observa una fila y una época deterministas, con gradientes iniciales de ley $\mu_r$ independientes de la losa futura. El premio del camino es el número de cobros, incluido el de llegada en cada salto, con los intervalos abiertos a la izquierda. El desplazamiento de la semilla es $n=k-1$. Sin acceso $H=-\infty$ y $e^{bH}=0$ para $b>0$. Se usa $H^+=0$ en ese fallo sólo para momentos ordinarios o interpolación. No hay muestreo de Palm en las presiones.

## 1. Dictamen y perímetro lógico

- **Verificado directamente.** La dualidad exacta de [A] y la supermultiplicatividad de la exponencial afín. No usan (CU) ni los operadores de transferencia.
- **Verificadas las implicaciones de III.86–94 a partir de sus insumos anteriores.** La cota a tiempo finito de III.87 da por sí sola la mitad superior de (PresionPropia). La inferior usa el argumento de los máximos de III.90–91. Las dos son de orden $b^2 w_b(r)$ antes de III.102. Revisé las conexiones con el tomo I, incluido el reemplazo de las hipótesis de (CU) en los pasos reutilizados. En §3 preciso los insumos que esta lectura toma como hipótesis.
- **Verificados bajo sus hipótesis.** [E] §§10.1–10.6, I.23 y la deducción de III.103 §2. El promedio local conduce a $\chi^2v''/24$ para ambas presiones. En la versión móvil hace falta uniformidad del límite browniano y del desarrollo de segundo orden. No alcanza el solo enunciado de (CU) para sustituir ese desarrollo en cada punto. El uso de III.101–102 aquí es como teoremas de entrada. El informe no certifica por sí solo su demostración.
- **Separación de la identificación.** III.103 §3 es una implicación del teorema adicional del tomo II. En la ruta III se puede prescindir de ambas presiones asintóticas y de [E] para la identificación, conservando las cotas de premios a tiempo finito. Sí se usa (DerechaLibre) antes de identificar la ley espacial, en particular en III.94 y III.95. Quitar la presión del grafo no autoriza a quitar esos premios altos.
- **Propuesta independiente, por revisar.** El §6 extiende el promedio a la normalización $b^2w_b(r)$ ya con III.101, sin usar III.102. No hace falta adoptar esta extensión para ninguno de los dictámenes anteriores.

## 2. Dualidad, incluidas las direcciones superiores a uno

Fuentes [A] 73–133, 1082–1121 y 1229–1275. Ver también I.23, `coeficiente.md` 7–24. Para un extremo final fijo, sean $D_t$ el máximo avance hacia atrás y $M_t$ el máximo número de cobros. Avanzar siempre maximiza el número de cambios de fila, de ley $\operatorname{Pois}(t)$, y se realiza cada desplazamiento entero de $0$ a $D_t$. Para cada palabra de decisiones, los tiempos entre sus marcas sucesivas en la exploración son exponenciales independientes de tasa uno. Unión sobre las palabras da $\mathbb P(M_t\ge l)\le(2t)^l/l!$. En particular, fijados $b>0,r$,
$$
  \mathbb E e^{bW_t(r)}\le \mathbb E e^{b(1+|r|)M_t}
        \le \exp(2te^{b(1+|r|)}).
$$
Se elige en la losa posterior un óptimo con desempate medible y se prolonga a ese origen en la anterior. Condicionalmente en la posterior el premio adicional tiene la ley afín usual por independencia y traslación. Así $\mathbb E W_t$ es superaditiva y $\mathbb E e^{bW_t}$ supermultiplicativa. Los límites divididos por tiempo de la media y del logaritmo respectivo son los supremos, por cortes en múltiplos de un tiempo fijo y resto de premio no negativo. Jensen da
$$
 0\le \Delta_b(r)=P(b,r)-bv(r),\qquad
 \log\mathbb E e^{b(W_t(r)-tv(r))}\le t\Delta_b(r).
 \tag{1}
$$
En particular no se invierte la desigualdad al concatenar. La cota $v_t(r)\ge1+r^+$ y el control Lipschitz por $\mathbb E D_t=t$ dan compactos comunes de minimizadores de $v_t(r)-cr$ para $c$ en compactos interiores. Para la forma de semilla, en un minimizador a duración $s$, las medias de los avances extremos de los ganadores encierran $cs$ por derivación lateral dominada por $D_s$. Sorteando los extremos en proporción fija se logra media $cs$ y media de cobros $s\min_z(v_s(z)-cz)$. Se concatenan estas parejas iid hasta $\lfloor(1-\epsilon)t/s\rfloor$ y se corrige el avance en el resto. A $s,\epsilon$ fijos el avance faltante dividido por la duración restante converge a $c$ cuando $n/t\to c\in(0,1)$, con error exponencial para una tolerancia fija. Hay acceso con probabilidad tendiente a uno y los cobros restantes son no negativos. Tomar $s$ grande y $\epsilon$ pequeño da el piso. El techo usa $H(t,n)\le W_t^n(r)-rn$ y la ley de grandes números de $W_t/t$, que sale del mismo argumento de concatenar y del límite de la media. Esto da $g(c)=\min_r(v(r)-cr)$, y el cono da el paso a momentos con $H^+$. Por compactación de las direcciones, la versión con centro $tg(n/t)$ es localmente uniforme.

Sea $F(t,n)=\mathbb E e^{bH(t,n)}$. Por concatenación fija,
$F(t+s,n+k)\ge F(t,n)F(s,k)$. Para $x>0$ la tasa en la recta exacta es por tanto
$$
 L_x(b)=\sup_{k\ge1}\frac{x}{k}\log F(k/x,k).
$$
Es finita por la cota de palabras y $F(w,l)\ge e^{-w}w^l/l!$ para $l\ge0$. Si $n/t\to x$, se compara con las rectas exactas a $\lfloor (1-\epsilon)xt\rfloor$ y $\lceil (1+\epsilon)xt\rceil$ pasos. El tramo complementario tiene tiempo $w\sim\epsilon t$, $l/w\to x$ y costo logarítmico como máximo $C_x w$ por la masa anterior. Así se obtiene el mismo límite aun para $x\ge1$ al enviar $\epsilon$ a cero. Concatenar tiempos $pt,(1-p)t$ con avances redondeados prueba concavidad en $x>0$. Se incluye $x=0$ usando exactamente la vertical, de tasa $e^b-1$, en una de las dos partes. No hace falta continuidad en cero.

En el mismo ambiente con extremo final común el máximo domina cada peso $e^{brn}e^{bH_t(n)}$ y está dominado por la suma. Para $n\le Dt$ cada media ponderada está acotada por $\exp\{t\sup_{x\ge0}(L_x(b)+brx)\}$ por la recta exacta. Para $n>Dt$, la suma de esas medias se acota por
$$
 e^{-Dt}\mathbb E[(M_t+1)e^{(1+b+b|r|)M_t}]
        \le e^{(C_{b,r}-D)t}.
$$
Basta elegir $D$ grande. Queda $P(b,r)=\sup_{x\ge0}(L_x(b)+brx)$ y, por una recta de soporte de la cóncava en $c>0$ con pendiente $-br$,
$$
 L_c(b)=\min_r\{P(b,r)-brc\},\qquad
 0\le L_c(b)-bg(c)\le\Delta_b(r)\quad(c=v'(r)\in(0,1)).
 \tag{2}
$$
La no negatividad también sigue de la ley de grandes números con acceso. Sería insuficiente restringir el primer supremo a velocidades menores que uno. Los eventos de acceso raros cuentan en transformadas. Esta prueba trata $b$ fijo en el límite de tiempo, sin identificar una ley de ventana crítica.

## 3. Las unidades anteriores a (CU)

En este tramo tomo como insumos de III.53–85 la existencia y el orden de los equilibrios ordinarios enteros, densidad determinista, flujo $j$, $0<c<1$ con $v'$ continua estrictamente creciente en el intervalo interior, las cotas y comparaciones siguientes. Esta lista fija la frontera de la segunda lectura.

| Insumo | Ubicación en `avances/objetivo_2/forma/` | Uso concreto |
|---|---|---|
| (FormaEstricta), (GradExp), (ConvexoColas) | `concavidad.md` inicio, `encaje.md` en torno a 82, `limite_colas.md` 53–71 | Regularidad de primer orden, colas locales, comparación convexa |
| (Asignar), (ExtincionLibre), (Crudo) y variación espacial | `densidad.md` 15–23, 96–104, `dos_bloques.md` 47–52 y 75–79 | Retirar el horizonte de las inserciones |
| Conteo de niveles, (PruebaPeso), (AristaLibre), (ContactoLibre) | `momentos_tiempo.md` 107–137, `testigos.md` 7–28, `aristas.md` 3–20 y 139–149 | Peso de una pareja de destinos, pruebas exteriores y palabra |
| (DifusivoLibre), (CompararCorriente), soporte de los incrementos | `difusivo.md` 3–19 y 63–91 | Oscilaciones de todas las normas fijas, comparación convexa de incrementos límite con una normal no degenerada |
| (EscalaPropia), (Duplicacion), (CeldaPrevia) | `inmovilidad.md` 10–29, `duplicacion.md` 3–25, `escalas.md` 7–63 | Tránsito y confinamiento de todos los óptimos a destino fijo, colas de celda, reloj |

Todas las constantes son uniformes para $r$ en un compacto interior $K$ y se trabaja en una ampliación fija. Escribo $w_h=v'(r+h)-v'(r-h)$, $t_r(B)=B^2/w_{1/B}$, $B_s=t_r^{-1}(s)$, $R_s=B_s^2$, con la extensión acotada en tiempos cortos. La masa de $dv'$ en intervalos adyacentes de igual longitud es comparable ampliando por cuatro. Por eso $w_{2h}\ge(1+d)w_h$ y por iteración hay $0<\alpha<1<\beta$ con
$$
 d(H/h)^\alpha\le w_H/w_h\le C(H/h)^\beta,\quad
 v(r\pm h)-v(r)\mp ch\asymp h w_h,\quad
 d(t/s)^\theta\le B_t/B_s\le C(t/s)^\Theta
 \tag{3}
$$
para $0<h\le H\le h_0$, $1\le s\le t$, $\theta=(2+\beta)^{-1}$ y $\Theta=(2+\alpha)^{-1}<1/2$. La desigualdad del medio se obtiene integrando la mitad exterior. Si $|z-r|\le A h$ con $A$ fijo, $w_h(z)\asymp_A w_h(r)$ por inclusiones. No se reemplaza $w_h$ por $h$. Escribo $Z=H+r\Delta i-js$ para el precio de un camino de duración $s$ y $D$ para la oscilación de su posición menos $cu$, en unidades $R_T$ de la losa de referencia.

## 4. Recálculo de III.86–94

### 4.1. Puentes, excesos y Bernstein

**III.86, `puentes.md` 3–63.** Para ventanas de radio $D_0 R_T$, elegir $a\ge a_0(D_0)$ hasta $B_T^\delta$, $0<\delta<1/2$. Poner $B=B_T$, $R=B^2$, $A=w_{a/B}/w_{1/B}$ y $z_\pm=r\pm a/B$. Por (3), $A\ge d a^\alpha$, los centros se desplazan $\asymp AR$ y
$$
 B_T(z_\pm)^2\le C(1+A a^{-\alpha})B^2\le C' a^{-\alpha} AR.
$$
En efecto $w_{1/B}(z_\pm)\le C a^{-\alpha}w_{a/B}(r)$ y basta evaluar el reloj en la raíz del miembro derecho aumentado. En cada signo el desplazamiento es al menos $d a^\alpha$ veces el nuevo radio. Por el orden de los orígenes basta verificar confinamiento para las dos salidas extremas. El tránsito en una de ellas y los máximos espaciales de las dos entradas y salidas en radio $C AR$ cuestan $O_q(\sqrt A B)$, donde $O_q$ denota una cota en norma $q$. Al volver al precio $r$ basta restar $C a A B$ por la tangente de $v$ en $r$. Salvo costo $C_q a^{-q}$, todos los caminos necesarios tienen precio al menos $-C a^{3+\beta}B$.

Con el signo menos los orígenes quedan a la derecha de toda la entrada. Para la familia con entradas prescritas se toma signo más en los relojes de tiempo invertido y filas negadas. La lista de cobros empieza en la fila inicial o la siguiente y termina en la final si el avance es positivo. Invirtiendo y negando, es admisible desde la fila opuesta a la final, con destino opuesto al inicio o una fila antes, completando cobros verticales. Esto pierde a lo sumo $|r|$. La identidad exacta para el máximo de **dos** destinos vecinos está en I.5, `presion.md` 34–40, y III, `oscilacion.md` 53–57. Al cruzar las dos familias se intercambian sufijos y se resta el premio del par auxiliar. Su techo vale simultáneamente por $O(A+1)$ celdas, sin condicionar en los extremos elegidos. De aquí el piso pedido a cada par. Integrar hasta $a=B^\delta$ y usar el piso crudo $-C(1+T)$ para $H^+$ en la cola restante da todas las normas a escala $B$, por $B\ge d T^\theta$. Para las ventanas a tiempos fijos la unión sobre $O((1+R)^2)$ pares cuesta $C e^{-dT}$ por el margen en $(0,1)$.

Para $y_1<y_2$, el intercambio acota el incremento del premio centrado desde cada origen entre los incrementos de las alturas finales corregidas por $r y$, con $z_+$ abajo y $z_-$ arriba. A distancia $\epsilon R$, el costo propio es $a\epsilon$ y el de las oscilaciones a tolerancia $\lambda$ cuesta en probabilidad $C_q\lambda^{-q}\epsilon^{q/2-1}$ en límite superior. El módulo en la entrada usa el máximo de vecinos y el de salida en las dos realizaciones. El precio de una fila es $O(B^{-1})$ en unidades de altura. Así se obtiene el ajuste espacial sin (CU).

**III.87, `premio_superior.md` 3–94.** En una pieza diádica de duración $s=T2^{-l}$ a partir de la unidad, (CeldaPrevia) y el puente característico dan el (Paso) con costo aleatorio
$W 2^{l\theta/16}(1+|a|)^\xi$ y descuento $k_0|a-a'|$, para $0<\xi<\theta/8$. Se reduce $k_0$ para sumar los destinos. La unión en las $2^l$ piezas y los índices $a$ converge a órdenes $p$ con $p\theta/16>1$, $p\xi>1$. Todo orden menor se recupera de uno mayor. Para el piso se usa la vertical si falla algún acceso, con costo polinómico y fallo exponencial. En los fragmentos finales de longitud a lo sumo dos se extiende verticalmente para el techo y se toma la vertical para el piso.

Sean $\delta=(1+\text{duración consultada})/T$ y $D_*$ la suma de los desplazamientos absolutos transversales de las piezas en unidades de $R_T$. Para el techo se parte también en los dos extremos de la oscilación, de modo que $D_*\ge D$. Reescalar el término positivo por $B_s/B$ da la potencia $\theta(1-2\xi)-\theta/16>5\theta/6$, pues $\theta<1/3$. Los descuentos tienen factor $(B_s/B)(R/R_s)=B/B_s\ge d(T/s)^\theta$. Hay sólo un número acotado de piezas por nivel. El redondeo de índices vale a lo sumo uno por pieza antes del reescalado. Al absorber $D_*^\xi$ con la mitad del descuento queda
$$
 Z/B\le V\delta^{3\theta/4}(1+|x|)^\xi-k\delta^{-\theta}D
$$
para todos los tramos, con $V$ acotada en todas las normas fijas. Para la construcción de piso basta el cálculo sobre $D_*$ sin partir en extremos de oscilación. Aplicar después el techo al mismo camino controla su $D$ y da (TramosInf) reduciendo $k$. Estos son enunciados simultáneos en los cortes y en las dos caras de una marca.

A precio $z=r$ o $r\pm b_0/B$ para $b_0>0$ pequeño fijo, las unidades son comparables y $T|v'(z)-c|=O(R)$. Se traslada la recta de referencia por el centro de la celda prescrita. La suma en las celdas posibles de salida de la probabilidad de un éxito $Z_z\ge l_0 B$ en algún subintervalo es como máximo $1/2$ eligiendo $l_0$ grande, por el techo con $V$ de todos los momentos. Se parte en los primeros cruces sucesivos de ese umbral. El exceso en cada cruce es $\le 1+|z|$, también cortando hacia atrás antes de la marca y asignándola al tramo posterior. Con $m$ éxitos se tienen certificados disjuntos y la suma de probabilidades es $\le 2^{-m}$ por (Disjuntos), justificado abajo. Al cortar un camino en el primer punto elegido a distancia transversal $\ge D/2$ de la punta prescrita, el cambio de precio en ese tramo resta $b_0D/2-O(1)$ en unidades de $B$ por (3). Para $q\le D<q+1$ se gastan $O(1+q)$ celdas del otro tramo. La suma da (ExcesoTotal), con $k<b_0/4$.

En $m$ losas de duración $s$ se conserva parte del descuento de oscilación para pagar $|a-a'|-1$. La media de la exponencial de un máximo de $Z/B_s+kD_s$ entre celdas tiene techo $Ce^{-d|a-a'|}$ a parámetro pequeño. Se multiplican los momentos por independencia y se suman los cambios de índice, a costo $C^m$. Para la visita intermedia a la ventana, se elige una de $m$ losas y se guarda otra fracción de la penalización para pagar la distancia del índice inicial a la ventana tocada. El número de celdas a cubrir es $O(1+m^{2\Theta})$. Todas estas pérdidas caben en el término lineal $C_0m$. Con altura auxiliar $a\ge h_0^{-1}$ y $t_r(a)\le T$, usar $m=\lfloor T/t_r(a)\rfloor$ deja $1\le Q=B_{T/m}/a\le C$. Dividir el umbral por $Q$ y reducir $k$ por $C$ funciona incluso si $Z<0$. Queda, para $u\ge0$,
$$
 \mathbb P\{\exists\pi:\ Z/a+k\, \operatorname{osc}(i(s)-cs)/a^2
       \ge C_0 T/t_r(a)+u\}\le C e^{-d(T/t_r(a)+u)} .
 \tag{4}
$$
Se exige duración $T$ completa y una celda móvil determinista de ancho $R_T$ para una punta o un toque. No se exige un origen fijo al estimar un máximo hacia una salida.

**III.88, `bernstein.md` 3–112.** Por el puente y la vertical en el fallo se tiene $\mathbb ED_s\le CB_s$ para $D_s=(sj-W_s)^+$. Por concatenación hacia atrás $D_s$ se domina por la suma de $m$ déficits iid de duración $s/m$. Fijar $m$ de modo que $B_s/B_{s/m}\ge2$ para $s\ge m$. Si el momento a parámetro $d_1/B_{s/m}$ es $\le2$, el del déficit padre a parámetro doble del deseado es $\le2^m$. Se corta en $D_s/B_s=A$, obteniendo $e^{d_1A}+2^{m/2}\sqrt{C/A}\le2$ al elegir primero $A$ y luego $d_1$ también apto para $1\le s\le m$. Esta inducción no requiere independencia entre elecciones dentro de una losa.

Para $N=s a^2w_a(r)$, $s\le T\le Ls$, $|z-r|\le a$, elegir altura $M/a$ da $d NM^{-2-\beta}\le T/t_z(M/a)\le C L NM^{-2-\alpha}$. Por (4) y la cota de déficit iterada, precio y radio de todos los óptimos de entrada afín quedan respectivamente en $C L M^{-1-\alpha}sa w_a$ y $C L M^{-\alpha}s w_a$, con excepción $C_{M,L}e^{-d_{M,L}N}$. Fijar $M$ según $L$ y la precisión. Para $N$ acotado basta agrandar la constante. Si $a_k=2^{-k}a$ y $s_k=L^k s$, duplicación permite fijar $L$ para duplicar $N_k$ a cada paso. Los centros a pendientes consecutivas difieren al menos $d s_k w_{a_k}$. La trayectoria de mayor pendiente hacia $n$ está a la izquierda de la otra hacia cero en el corte común si $n\le d s w_a/4$. El intercambio da el orden de las dos diferencias $Y^z=h_0-h_n$. El error de las comparaciones es sumable. Al final se compara con el equilibrio ordinario verdadero porque $R_{s_k}/(s_k w_{a_k})\le C N_k^{2\Theta-1}\to0$. No se pasa al límite afirmando convergencia del equilibrio a horizonte afín fijo.

Con $a=\min(a_0,x/(4n))$, $s=C_3x/(a w_a)$ y precisión $1/(4C_3)$ en cada punta, el desvío total es $\le x/4+x/2$ y $N=C_3 xa\asymp\min(x^2/n,x)$. Esto da la cola espacial y, por Taylor centrado en $|u|\sqrt n$ chico y completando el cuadrado en el resto para $|u|$ pequeño,
$$
 \log\mathbb E_{\mu_r} e^{u(h_i-h_l+r(i-l))}\le C |i-l|u^2 .
 \tag{5}
$$
Se deduce el máximo de prefijos con norma $p$ de orden $\sqrt{mp}+p$. Si $p\ge\log(2+m)$ basta unión, en otro caso se suman los máximos diádicos a órdenes $p+l$ y $\log^2(2+m)=O(\sqrt m)$. La cola temporal a escala $\sqrt t$ sale para el techo afín por el mayorante cuadrático anterior o por (4) y (1) como en §4.3, pues $w_b\le1$. Para el piso se divide en $\lfloor\epsilon x^2/t\rfloor$ losas si $x^2/t$ es grande y $x\le t\sup_K j$, usando el momento anterior y $B_s\le C\sqrt s$. El cono hasta $4(t+x)$ y el máximo de prefijos completan el cambio de la recta al equilibrio. En el vacío ordinario coinciden las sumas o los incrementos de corriente. Las diferencias de medias son $n\delta$ o al menos $n\delta\inf v'$, lo que prueba las colas del vacío con $\exp(-d n\delta^2)$ sin invocar [I] (Vacio).

### 4.2. Mezcla y contactos

**III.89, `mezcla.md` 3–69.** Para dos entradas con marginal $\mu_r$, de acoplamiento cualquiera independiente de la losa común, los comparadores ordenados a $z_\pm$ son independientes de las dos entradas y se propagan en los mismos relojes. Los orígenes extremos de III.86 y los dos confinamientos del equilibrio a $r$ dan, para todos los gradientes de un bloque de longitud $R_T+1$, el encaje entre los comparadores salvo $C_q a^{-q}$. En el éxito la suma de diferencias absolutas se acota por la diferencia de sumas de los comparadores, de norma $p$ a lo sumo $C_p(1+a)B_T$. Se usa el primer éxito diádico, Hölder con orden doble en el fallo previo y norma cruda $O_p(R_T+1)$ en el último fallo. Basta $q$ grande según $p,\delta$. Por traslación conjunta el costo medio de un sitio es $O(1/B_T)$.

Para la mezcla con el exterior de distancia $l$ se elige la mayor duración diádica con $R_T\le l/32$. Se aproxima el interior por una entrada independiente a esa edad y se telescopa $s,s/2$. En la diferencia hay que usar el **mismo** exterior y el mismo cambio de relojes para los dos interiores. Se conservan los relojes verdaderos dentro de $|i-cu|\le l/2$ para los interiores y fuera para el exterior, con auxiliares independientes. La independencia se da tras este cambio. Para todas las traslaciones entre cero y $\lfloor R_s\rfloor$ el fallo cuesta $C_q(R_s/l)^{2q}$ verificando las dos puntas interiores y las dos exteriores más próximas en ambos ambientes. El orden extiende el control a los semiejes y el acuerdo de un óptimo de cada ambiente en la región conservada fuerza igualdad de los máximos. Si $F$ tiene constante Lipschitz $L$ en la norma suma de $m$ gradientes, la segunda norma de la suma en traslaciones de las diferencias interiores es $\le C Lm B_s$, al usar la comparación anterior en la losa común de duración $s/2$. Dividiendo por el número de traslaciones, cada paso cuesta $C_q Lm B_s^{-1}(R_s/l)^q$. Por (3) la suma para $q=2$ es $O(Lm/\sqrt l)$. Se incluye el último paso con entrada independiente de tiempo cero y momentos locales.

Para la actividad a distancia $d$, $B=d^{1/2-\gamma}$ y $a=B^\gamma$, los mismos comparadores dan $\|\mathbb E[f_i-j\mid\mathcal F_{\rm entrada}]\|_2\le C_\gamma a/B$. Se usa la media exacta de los dos comparadores independientes de esa entrada, no su valor condicionado a haber logrado el encaje. El fallo se paga por Hölder y las cuartas normas. Tras conservar dos tubos disjuntos de radio $d/4$ las actividades son independientes condicionalmente en la entrada. El error cuesta cualquier potencia de $1/d$ pues $d/R=d^{2\gamma}$. La covarianza es $O(d^{-1+3\gamma})$ ya que $(a/B)^2=d^{-1+3\gamma-2\gamma^2}$. Sumando a $\gamma$ arbitrariamente pequeño se obtiene la segunda línea de (MezclaLibre).

**III.90, `contactos.md` de forma 3–83.** Los siguientes números de línea del tomo I remiten a I.3, `avances/objetivo_2/contactos.md`. Se consideran $i,l=i+1$ al tiempo $u<0$. Con $H=h^{li}$, $X=H-h^l$, $U=H-h^i$, $d=h^{il}-H$, $W=X+d$, la ganancia estricta a un destino derecho $b$ respecto de $a<b$ usa
$$
 R=(d_b-d_a)^+,\quad
 I_{ab}=\int_0^R\min(X_a,X_b+s)\,ds
       =D_{ab}+\tfrac12 B_{ab},\quad
 B_{ab}=\min(R,(X_a-X_b)^+).
$$
El factor $1/2$ viene de integrar cada tramo de pendiente uno desde el extremo entero izquierdo, que es el sumando de $D_{ab}$. Si $d_a>d_b$, $X_b=0$ por intercambio de caminos cruzados. Si $U_k>0$, $d_k$ tiene la ganancia máxima posible de dos marcas sucesivas. Para $a<b<e$ con $I_{ae}>0$ se compara el origen ganador de $h_b^l$ a izquierda de la arista o a derecha. Sale $X_b\ge X_a$ o $W_b\ge W_e$, respectivamente. En el primer caso $be$ cubre el comienzo de la suma de $ae$ y $ab$ el resto a altura $X_a$. En el segundo, con $s=d_b-d_a$ y $R=d_e-d_a$, $X_b\ge X_e+R-s$. Si $0\le s\le R$ se corta la suma en $R-s$, y si $s<0$ o $s>R$ basta $be$ o la cola de $ab$. Da la desigualdad triangular para $D$ y para $I$, sin suponerla para $B$ (I 28–61).

Al deslizar la marca, Mecke y la condición sobre $U$ dejan la diferencia de las rutas $X$ seguido de $d$ y $X+d$. Al comparar a la misma altura $H_a+z$, $-X_a<z<d_a$, el área dirigida de la coordenada $k$ es $\operatorname{sgn}(a-k) I_{ka}^\circ$. Para $d_k>d_a$ se integra en $z<0$ la diferencia de los dos máximos, con longitud $\min(X_a,X_k+s)$ por $0<s<d_k-d_a$. Para $d_k<d_a$ las longitudes en $z<0$ y $z>0$ suman $\min(X_k,X_a+s)$ por $0<s<d_a-d_k$. El resto al evaluar la derivada de una prueba en el ambiente sin inserción es proporcional al área y a $m_i=f_i+f_l$, por el segmento entre ambas rutas (I 63–114). Para la componente de $b$ con $a$ inactiva y $d_b\ge d_a$, la diferencia integrada de longitudes es
$$
 (X_b-X_a)^++R-(X_b+R-X_a)^+=B_{ab}.
$$
Si $d_b<d_a$ ambas longitudes son cero. El costo absoluto en los desacuerdos queda bajo $2m_i\mathbf1_{\{X_a>0,d_b>d_a\}}$. Así se conserva el signo y la normalización de (UnidadTest) de I 131–146.

En el corte remoto se integra $L_a=\sum_i(h_a^i-h_a)$ sobre la entrada verdadera dados los relojes posteriores y las entradas auxiliares independientes. Su media condicional es **exactamente** $j$ por (Asignar). Al encajar una lista fija de gradientes entre dos comparadores con $a=B_T^\gamma$, $0<\gamma<\delta$, el fallo de encaje se paga incluso con $L_a$ por su segunda norma cruda $O(1+T)$. El desacuerdo de comparadores en la lista tiene probabilidad $O(B_T^{\gamma-1})$ por orden e integralidad y con el peso sólo se multiplica por $j$. Esto prueba (Retirar) para pruebas acotadas a lista fija. Al restar la componente común de respuesta, la divergencia de dos respuestas enteras se paga por su diferencia absoluta. Truncar amplitudes en el cono a $C\log(2+T)$ cuesta cualquier potencia prefijada usando (GradExp) y (Crudo), y la variación telescópica cuesta $O(|a-b|\log(2+T)(1+T)^{-1/12})$. Se retira **antes** de aumentar la lista. Con (ContactoLibre) se integran los restos y se truncan pruebas no acotadas. Contra la constante se obtiene
$$
 \int B_{ab}\,d\lambda=j,\qquad j/2\le M_{b-a}=\int I_{ab}\,d\lambda\le C,
 \qquad d\lambda=d\mathbb P\,du\,\#(di).
$$
Aquí la entrada y los relojes son ordinarios. La medida de probabilidad marcada lleva densidad $I_{ab}/M_{b-a}$ respecto de $\lambda$. No se deduce aún la factorización para $I$ de la conseguida para $B$.

Para (PerfilDirecto) y (ExteriorDirecto) se usa III.69, `momentos_tiempo.md` 117–137 y `dos_bloques.md` 37–45. A $m_i+k_i\le l$ la contracción de las antecesoras en la unidad preserva el orden entre vecinos y filas iguales, es recuperable y cuesta $((l+1)/l)^l\le e$. La primera letra se pone en el hueco a costo $l+1$ y la segunda en la fila siguiente al instante de prueba. En la realización transformada, el máximo del lado estricto calculado con sus propios dos valores terminales es no decreciente. La segunda letra lo eleva al menos $X_a$ niveles dentro de sus últimos $2l+1$. Sólo la última marca anterior de $i$ puede ser primera. Como $I_{ab}\le l X_a$, Mecke cuesta como máximo $e\,l(l+1)(2l+1)$ **por realización**. Los cambios están dentro de la unidad y radio $l+2$ en los relojes y mueven el perfil reanclado a lo sumo $4l/\sqrt n$ en la métrica acotada. Se puede cobrar la prueba del perfil transformado o un único indicador de la unión exterior correspondiente. Lo descartado con $m_i+k_i>l$ cuesta $Ce^{-dl}$ por (ContactoLibre).

Para la primitiva de $X(A)-cY(A)$, bloques de longitud $l$, se reutiliza sólo I.1, `varianza.md` 133–147. La compensación cuesta $O(l)$, los tránsitos $O(l B_l)$ tanto en la suma de corrientes como en la integral de los dos bordes y el paso fraccionario $O(\sqrt l)$. La segunda norma es $O(l^{1+\Theta})$. La regla de producto contra una prueba invariante de medias de bloques a escala $\sqrt n$, tras dividir por $l$, da
$$
 C\left(l^\Theta\|\phi\|_\infty
 + l^{\Theta+1/2+\epsilon}C_1/\sqrt n +l^\Theta C_2/n\right).
$$
La parte común $j$ se cancela en el generador, se usa (MezclaLibre) para el resto lineal y la cuarta norma local para el cuadrático. Es $o(\sqrt n)$ con $l=\lfloor\delta n\rfloor$, $\delta>0$ fija, $\epsilon<1/2-\Theta$. En (Area) para muchos sitios se suman las segundas derivadas según su **fila** de índice $k$, con costo $O(1/(ln))$ por par y por ende $O(1/n)$ por fila de pago para un número fijo de bloques, como en I 242. Se anula la contribución interna al bloque por antisimetría.

Con I 180–275 la extracción de la medida de perfiles con peso $I$ sobre dos posiciones es válida. La cota límite de secciones $\nu_{x,y}(E)\le C l^3\mathbb P_*(E)+Ce^{-dl}$ se obtiene primero en una familia numerable de abiertos y luego por regularidad. Implica densidad conjunta $\mathcal K$ con momentos de todos los órdenes acotados esencialmente en las posiciones. La del peso $B$ es $j$ por (UnidadTest). La triangular para $D$ integrada da $\mathcal K(x,y)+\mathcal K(y,z)-\mathcal K(x,z)\ge j/2$ para casi toda terna ordenada y perfil. Al mover una media un sitio, el cambio lleva **menos** la suma de gradientes centrados, por lo que el área cambia a $\operatorname{sgn}(k-a)$. El límite para un ancho $\delta$ usa promedios rectangulares de $A(s,t)=\operatorname{sgn}(t-s)\mathcal K(s,t)$. Las fronteras son nulas para la medida de posiciones. Se obtiene (CampoSuave) a puntos fijos, incluso repetidos, y (Derivar) en distribuciones al quitar el ancho por continuidad de traslaciones en primera norma. No se evalúa un representante arbitrario del núcleo a posiciones prescritas.

**III.90 §4, `contactos.md` de forma 86–94 e I.4, `maximos.md` 16–96.** El límite del perfil $X$ tiene seminorma Hölder $1/3$ de todas las normas fijas en compactos, por sumar los máximos diádicos en orden $q>6$ arbitrario. El mismo control $H$ vale para sus promedios $Q$ y para $F(x)=\alpha_0^{-1}\log\int_0^1e^{\alpha_0 Q(x+s)}ds$. Una densidad proporcional a $e^{a f}$ en intervalo de largo fijo con $[f]_{1/3}\le H$ está acotada por $C_a(1+H)^3$ integrando en radio $(1+aH)^{-3}$ del máximo. Para la cuadratura se incluye al menos el nodo máximo. Esto reemplaza el uso de (BEu) en I 46 y 65, aun cuando (5) también está disponible por III.88.

Con $w_x$ la densidad interior de $F$, $p_x\propto e^{\beta_0 F(x)}$ sobre $[0,N]$, $g(t)=\max(-1,\min(1,t/d))$, $d>1$, $V_x=\int g(x-y)p_y\,dy$, la derivada de $p_xV_x$ en $Q(t)$ es
$$
 \beta_0 p_x\big[V_x w_x(t)+\int p_y(g(x-y)-2V_x)w_y(t)\,dy\big].
$$
La derivada del peso interior y el primer término se anulan por antisimetría al aplicar (CampoSuave). Integrando por partes el término $c\int p_xV_xF'(x)$, el borde es no negativo y la integral restante vale $-cP_2/(\beta_0 d)$ en media, con $P_2$ la probabilidad promediada de dos centros a distancia menor que $d$. La simetrización cíclica del otro lado da $\beta_0/3$ veces el producto de las sumas cíclicas de $g$ y del núcleo antisimétrico promediado con los $w$. Se quita $\delta$ con temperaturas fijas por la cota de densidades y convergencia en segunda norma de los promedios de $A$.

Para $x<y<z$, el ciclo de $g$ vale cero si $z-x\le d$, es no positivo siempre y vale $-1$ si las dos brechas son $\ge d$. Cuando $z-x>d$, los soportes extremos de $w_x,w_z$ son disjuntos. Al ordenar las tres muestras, el ciclo del núcleo es la integral del ciclo de $A$ contra el determinante de las tres densidades. Su signo es el de los tres indicadores de intervalos. Salvo columna o fila nula, una fila extrema tiene un único uno en el extremo correspondiente y el menor restante no es negativo por el orden de los intervalos. Cuando las ventanas están separadas, el ciclo promediado es $\ge j/2$. Así, con $P_3$ la probabilidad de tres centros separados dos a dos por $d$,
$$
 -cP_2/(\beta_0 d)\le-\beta_0 jP_3/6,
 \qquad P_2\ge [3+6c/(j\beta_0^2d)]^{-1}.
$$
Al tomar $\alpha_0\to\infty$, $\beta_0=1,d=2$, queda $P_2\ge1/6$. La probabilidad condicional es $\le\min(1,4/Z_N)$ en la notación de I 3–12, de donde $\mathbb P_*(Z_N\le48)\ge1/12$. Una celda interior con punto a distancia de altura $h$ del máximo aporta una familia de centros de longitud uno, peso $\ge e^{-h}$ y superposición a lo sumo tres. Esto da (Pocos) con probabilidad positiva uniforme en $N$. No se usa una cota de su esperanza.

### 4.3. Del premio alto a la tasa de las presiones

**III.91, `derecha.md` 25–47.** Para negar (SubirLibre) se toma $s\to\infty$, pendientes móviles, $\delta=p\downarrow0$ y $A\uparrow\infty$ de modo que ningún desplazamiento determinista en la ventana tenga el éxito. Se extraen el perfil $X$ a longitud $R_s$, altura $B_s$, y el campo de premios $L$ independiente de él. El acceso simultáneo, la reflexión de vecinos y la asociación pasan por III.86. Para cada punto racional la marginal de $L$ es no positiva por traslación, la negación supuesta y Portmanteau, luego lo es el campo. La penalización lineal de (ExcesoTotal) da cola exponencial para que una celda $i,k$ supere $-d_0|k-i|$, con reducción de $d_0$. No se reutiliza la parábola de I.5, `presion.md` 20–26. La localización y la media del tránsito de (EscalaPropia), con redondeo $O(B_s^{-1})$, dan
$$
 Y(y)=\max_x(X(x)+L(x,y)),\qquad
 \mathbb E Y(0)=0,\quad Y-Y(0)\stackrel{\rm ley}=X .
$$
La localización del límite en compactos usa el crecimiento sublineal de $X$ por sus momentos y el descuento lineal en las celdas.

Si $\sup_yL(0,y)=0$ casi seguramente, la reflexión da un máximo cero en $x$ con salida cero. El primer punto $x_*$ así elegido tiene momentos por la penalización lineal. Como $\mathbb E X(x_*)=0$ por independencia, se tendría $Y(0)=X(x_*)$, y el incremento en $[x_*,x_*+1]$ estaría acotado por $-L(x_*+1,0)$ condicionando en $L$. Esto contradice el soporte superior no acotado de los incrementos de $X$, por III.79 y traslación. Queda probabilidad positiva de pérdida $h>0$ en una vecindad de cero, uniformemente en la salida. Trasladar y usar asociación de exigencias decrecientes da probabilidad $\epsilon>0$ de esa pérdida en cada celda unitaria. Por (Pocos), dada la entrada, con probabilidad promediada $\ge\pi\epsilon^{k_h}$ se pierde $h$ en todas las $\le k_h$ celdas cercanas al máximo $M_l$ de la entrada en $[0,l]$. En los demás casos los orígenes interiores dan máximo a lo sumo $M_l$.

La corrección por los dos semiejes exteriores es $o(1)$ en media. En efecto, para incrementos en compactos a distancia entera $k$ el test interior de III.89 tiene constante $O(B_s^{-1})$ en $O(R_s)$ gradientes y separación de orden $kR_s$, de donde covarianza $O(k^{-1/2})$ para pruebas cilíndricas acotadas Lipschitz. Esto pasa al límite y da mezcla por densidad. La finitud del supremo en cada semieje es invariante bajo traslación entera con reanclaje, y es imposible casi seguramente por el piso de primera norma de la parte positiva a distancia $l$, de orden $\sqrt l$, y la cota de segunda norma. En efecto, si fuera finito casi seguramente, $X(\pm l)^+/\sqrt l$ tendería a cero en probabilidad y en primera norma. Por tanto $M_l-X(0)$ y $M_l-X(l)$ divergen en probabilidad. A distancia $k$ hay $O(1+k)$ pares exteriores de celdas de cada borde, la parte espacial tiene norma $q$ de orden $\sqrt{1+k}$ y la pérdida lineal falla con probabilidad exponencial. El costo positivo, aun sumando $h$, fuera de esos fallos es sumable en $k$ por $\sum_k O(k^{2-q/2})$ a $q>6$ y en el fallo por Hölder. Los mayorantes referidos a cada borde, tomando todas las llegadas en su semieje interior, tienen ley fija e integrable. Restar las dos distancias divergentes fuerza $o(1)$ sin independencia. Se contradice $\mathbb E\max_{[0,l]}Y=\mathbb E M_l$. Esto prueba (SubirLibre) a desplazamiento determinista, sin (IB).

**III.91, líneas 3–23 y 50–77.** Definir $a$ por $x=T w_{1/a}/a$, $N_T(x)=T/t_r(a)=x/a$, para $B_T\le x\le c_0T$ con $c_0$ pequeño fijo. Existe solución única por crecimiento estricto en $1/a$. Por (3) la razón de tasas al multiplicar $x$ por $\lambda\ge1$ queda entre $d\lambda^{1+\omega}$ y $C\lambda^{2-\omega}$, con $\omega\le\min(1/(1+\beta),\alpha/(1+\alpha))$. Se concatenan $q$ éxitos a duración $s=T/((1+L)q)$ y luego se corrige el desplazamiento en $Lqs$. La diferencia respecto de su avance central es $\le AqR_s+D_0 R_T\le(A+1)qR_s$ para $q$ grande a $L,D_0$ fijos, porque $2\Theta<1$. Para $\epsilon(A+1)<\delta/4$, elegir $L$ con $d\epsilon^\beta\ge(A+1)/L$ permite centrar la corrección en $|z-r|\le\epsilon/B_s$. Al volver a $r$ se pierde a lo sumo $\epsilon(A+1)q B_s$ por la tangente en $r$. El déficit del puente tiene primera norma $\le C(Lq)^\Theta B_s$, pues $B_s(z)\asymp B_s(r)$. Descontando el acceso, la probabilidad de corrección con pérdida total $\le\delta qB_s/2$ es $\ge1/2$ para $q$ grande. Con $q=\lceil C_*N_T(x)\rceil$, se tiene $qB_s\ge d C_*^{1-\Theta}(1+L)^{-\Theta}x$. Elegir $C_*$ grande y después reducir $c_0$ garantiza tanto el umbral como la duración mínima. El costo $p^q/2$ da el lado inferior de (DerechaLibre). Para el techo se aplica (4) a $a'=C'a$ pues $T/t_r(a')\le N_T(x)/(C')^2$ y se puede tomar $u=x/(2a')$. Si $a'>B_T$, $N_T(x)$ está acotado por (3). La ruta a III.95, `relleno.md` 5–59, necesita esa comparación de tasas y el control del toque, no el límite en presión.

**III.91, líneas 80–97.** Tomar $a=d_*/b$, $0<d_*<d$ de (4), e integrar el techo a una salida fija para $T\ge t_r(a)$. Se obtiene $\mathbb E e^{b(W_T-Tj)}\le C e^{C T/t_r(a)}$ y
$\Delta_b(r)\le C b^2 w_b(r)$ por (3). Para el piso tomar $T=n/c$, $n=\lceil c\,t_r(M/b)\rceil$ y $x=B_T\ge M/b$. El éxito tiene probabilidad $\ge e^{-C_1}$ por (DerechaLibre), así que la recta exacta de §2 da $(M-C_1)/T$ como piso de la tasa centrada. Fijar $M>C_1+1$ y usar (3). Se concluye
$$
 d b^2 w_b(r)\le L_c(b)-b g(c)\le\Delta_b(r)\le C b^2 w_b(r).
 \tag{6}
$$
Además en $r\pm A b$ el costo afín centrado es $\ge d b^2 A w_{Ab}(r)$, que supera el de cero desplazamiento para $A$ grande. Convexidad global confina los minimizadores de (2). La prueba del extremo superior y este confinamiento no usan la primera desigualdad. No interviene aquí la fórmula del promedio.

### 4.4. Ramas, tiempo real y estabilidad

**III.92, `ramas.md` 5–53.** Para dos celdas estrechas, si están lejos (ExcesoTotal) da el momento exponencial contraído al preservar parte de la penalización. Cerca, si sus anchos relativos tienden a cero, cada límite del máximo es $L(0,w)$ por III.86 y las correcciones de una fila. La media es estrictamente negativa porque $Y(w)$ es centrada, domina $L(0,w)$ y la igualdad forzaría $X(1)\le L(0,w)-L(1,w)$, contradicción por independencia. La compacidad en $w$ y la integrabilidad uniforme del déficit con $H^+$ en este régimen separan la media de cero. Aquí el premio con piso en falta de acceso tendría corrección $r\Delta i-js=-s g(c)+O(R_s)<0$ para $s$ grande. Taylor, usando además el momento positivo de (ExcesoTotal), da $\mathbb E\exp\{\lambda\max\mathcal H_s/B_s\}\le e^{-\kappa}$ a parámetros fijos. Esto usa la evolución de §4.3, sin necesitar (SubirLibre).

En $m$ pasos se enumeran $k$ índices **ordenados** en cada uno de los $m+1$ cortes. Hay $N_m\le C(1+D m^{2\Theta})$ celdas y a lo sumo $\binom{k+N_m}{N_m}^{m+1}$ listas. Para cada itinerario se multiplica el momento por independencia de los pasos. Entre itinerarios se usa ocurrencia disjunta, pues basta certificar cada tramo y no se exige una misma elección de fila para celdas consecutivas al mayorar. La cota por lista es $\exp\{k(\lambda A B_T/B_s-\kappa m)\}$, $s=T/m$. Para $A,D=O(k^{1/4})$ y $m=\lceil\sqrt k\rceil$, $N_m\log(2+k)=o(k)$ y $A m^\Theta=o(m)$ por $1/4+\Theta<1$ y $1/4+\Theta/2<1/2$. Aplicar sólo con $k\le C(1+R_T)$ garantiza $s$ grande. La definición de familia de I.8, `coalescencia.md` 32–45, permite certificados vacíos. La estimación se usa en árboles sin coincidencias posteriores al corte para ramas distintas.

Con precios arbitrarios independientes de la losa se resta su máximo y se compara desde un sitio ganador fijo hacia todas las salidas. El piso de III.86 y el techo de prefijos y sufijos de III.87 dan el piso en todos los subtramos. De (Tramos), con $V\le L$ y confinamiento $C L R_T$, sale la oscilación $C L^2 R_T((1+s)/T)^\theta$. Elegir $L=k^{1/4}$ da todos los momentos del número de posiciones, también si se conserva sólo un árbol elegido con una restricción anterior y control fijo posterior. Para la entrada ordinaria se reemplaza el precio máximo fijo por confinamiento en las dos salidas extremas, un tránsito de referencia y las oscilaciones de los perfiles. Por traslación el número medio de orígenes de $l$ destinos es $1+(l-1)\mathbb P(I_0\ne I_1)$. La asignación a cada origen usado de su primer destino, bien definido por el cono, tiene esta misma intensidad de cambios. El control de ramas y una unión dan el techo de $\mathbb P(I_0\ne I_n)$. En distancia $C R_T$ los orígenes son distintos con probabilidad al menos $1/2$ por confinamiento. Subdividir y usar orden da el piso del mismo orden $\min(1,n/R_T)$. El argumento vale también con la regla extrema derecha aplicada consistentemente.

**III.92, líneas 56–74 e I.9, `palabra_marcada.md` 11–33.** Bajo $I_{0n}>0$ se tiene $X_0>0$, $d_n>d_0$. Escribir $h_i'=1+\max(h_{i-1},h_i)$. Entonces $h_i'>h_{i+1}$ por la mejora estricta de la segunda marca. En el hueco de cuatro filas se introduce $i,i+1$ y después $d_0$ veces $i$. La primera salida prefiere $i$, admitiendo sólo empate con $i+1$, porque el incremento de $d_0$ en $i$ cubre exactamente el eventual exceso del paso por $i+1$. La segunda prefiere estrictamente $i+1$ pues $d_n>d_0$. Las letras suplementarias de $i$ se quedan en esa fila. El desempate **inferior** hace que la separación sea en la segunda marca. Ésta fija $i$ y deja un intervalo para $u$ de largo $\tau$. Para cada longitud $b'\le l+2$ se borra a lo sumo una lista, pues debe ser la totalidad de las marcas de las cuatro filas en el hueco. El costo de la densidad de tiempos es $b'!/\tau^{b'}$. Con $I\le l^2$ y el piso de $M_n$, la suma en longitudes cuesta $C(1+l)^3((l+2)/\tau)^{l+2}$. El término de error por ausencia de hueco usa (PruebaPeso) a longitud uno sobre déficit $\le l$ y probabilidad condicional $\le4\tau$, con costo $e^{C\log^{100}(2+l)}\sqrt\tau$. El truncamiento cuesta $Ce^{-dl}$. Se obtiene (PalabraLibre). Si se requiere la construcción por el pasado, se puede usar directamente III.89 con dos entradas independientes en el corte. La media de la varianza condicional de cada indicador de gradiente dados los últimos relojes tiende a cero por la comparación en un sitio e integralidad. Por proyección creciente el gradiente es función del pasado. Se extiende desde tiempos racionales por la evolución local.

Para $T_n=t_r(\sqrt n)$ la cola larga ordinaria cuesta $O(n^{-2\theta\epsilon})$ por (OrigenesLibres). La corta requiere origen común a edad $2n^{-\epsilon}T_n$ pese a radio propio $O(n^{1-2\theta\epsilon})$, de costo arbitrariamente polinómico. Se usa $\epsilon$ pequeño fijo. El radio de la ventana larga es $O(n^{1+2\Theta\epsilon})=o(n^{1+\epsilon})$. Con $l=\lceil(\log n)^{1/3}\rceil$ y $\tau=\exp(-(\log n)^{1/3})$ se paga $n^{o(1)}$ sobre errores polinómicos y los otros dos términos son menores que toda potencia inversa de $\log n$. La transferencia requiere la implicación tras insertar la palabra. No vale para un evento arbitrario del ambiente original sin esa comprobación.

**III.93, `regularidad.md` 3–30.** Para tiempos deterministas separados, tomar $a'=\lambda^{-1/4}$ en III.86. La deriva da $O(\lambda^{3/4})$ y a tolerancia $\lambda^{1/4}$ las excepciones cuestan $O_q(\lambda^{q/4-1})$ en límite superior. Para comparar dos consultas de cuatro coordenadas se toman dos fechas comunes interiores de una malla $\lambda$ dejando un paso adicional hacia dentro. Los cuatro huecos miden a lo sumo $3\lambda T$. En el evento $V\le\lambda^{-\theta/8}$, los caminos de borde construidos pierden $O(\lambda^{5\theta/8})$ y desplazan $O(\lambda^{13\theta/8})$ en las unidades de la caja. El acceso interior en la malla da un piso $-C\lambda^{-\theta/8}$ para el óptimo y para cada uno de sus bordes al acotar por arriba el complemento desde la otra punta. Así los bordes óptimos desplazan $O(\lambda^{7\theta/8})$. Las posiciones interiores quedan mutuamente a distancia $\le\lambda^{\theta/2}$, con costo de módulo $O(\lambda^{\theta/8})$ por lado. Se une sobre $O(\lambda^{-2})$ pares deterministas, a órdenes arbitrarios. Esto controla el fallo de acceso y el módulo simultáneamente para ambas caras de los tiempos, primero $T\to\infty$, después $\lambda\downarrow0$. No es una afirmación de continuidad de los premios crudos a $T$ fijo.

**III.94, `estabilidad.md` 3–58.** Se conservan las cuantificaciones de I.10, `estabilidad.md` 7–26, con los cortes en compactos separados. Se condiciona en las dos listas conjuntamente independientes de la losa. Para el primer control, con $U$ el máximo del paso a escala propia y $V=(U+2k|a-b|)^+$, (ExcesoTotal) da momento uniforme de $V$ a parámetro pequeño. Chernoff sobre listas con penalización $k|a-b|$ y número polinómico de celdas iniciales da $\sum(V-k|a-b|)\le C_0m$ salvo $Ce^{-dm}$. Un camino de precio $\ge-mB_s$ fuerza $\sum k|a-b|\le(C_0+1)m$ y $\sum V\le(2C_0+1)m$. Luego al menos la mitad de los pasos son moderados para $J$ fijo. Por (DerechaLibre) cada punto de cualquier límite tiene soporte superior no acotado, usando la cota inferior a un umbral fijo mayor y Portmanteau en un cerrado. Por continuidad, subcubierta finita y asociación se obtiene éxito en todas las parejas vecinas a nivel $J+1$ con probabilidad positiva uniforme. El confinamiento simultáneo de III.86 permite restringir el evento a una caja de radio $D_0R_s$. Es creciente.

En cada paso se sortea una clase de celdas módulo $b_0>2D_0+4$ y en la clase se intenta independientemente con probabilidad $1/m$ acoplar por inclusión al éxito. Para una franja de ancho $D R_T$ y tiempo $\zeta T$, el número de cajas es $O_{D,\zeta}(m^{1+2\Theta})$. La segunda norma al cuadrado de la densidad condicionada en las clases es $\le\exp(Cm^{-1+2\Theta})$, de donde variación $O(m^{-1/2+\Theta})$. Un testigo fijado en el ambiente inicial tiene probabilidad de mejora $\ge1-(1-1/(b_0m))^{m/2}$ en al menos un paso moderado, sin perder otros premios. El indicador de que el máximo interior supera el umbral fijado por el exterior sólo puede aumentar. Por tanto el costo de tener testigo a menos de $B_s$ por debajo del umbral y máximo por debajo del mismo se acota por la variación dividida por esa probabilidad. Con $m=\lfloor c_* b^{-1/\Theta}\rfloor$ y $c_*$ pequeño se tiene $B_s>bB_T$ y $m B_s/B_T\ge d_\zeta m^{1-\Theta}$.

La comparación contra un rival cercano usa I.10, `estabilidad.md` 42–58. Al fijar por Mecke una lista completa de cobros y decisiones, que sea la elegida es decreciente en el fondo. Un rival mejor o un empate inferior previo seguiría disponible y si se agrega un cobro vertical accesible sobre la lista ésta ya no es completa. Tras elegirla, que sea el primer destino de su clase se comprueba exclusivamente a su izquierda y sobre ella, por orden de los caminos elegidos, incluyendo destinos sin acceso. Se conserva este indicador, se fija ese lado y sólo se aplica Harris a la condición decreciente de elección frente al rival creciente **estrictamente a la derecha** sin sus cobros. Al otro lado se toma el último destino. Para un tramo fijo $\zeta T$, dividir en $m$ partes, después reducir el radio $r_0$ y por último aumentar $T$ permite usar (PasoLibre), pues $2r_0R_T+2\le\delta R_s$. El costo fresco es $\exp(C_\zeta A m^\Theta-\kappa m)$ y la suma de costos de las listas es la esperanza del número de ramas. Esto da la exclusión en límites sucesivos. No se traslada el exponente $3/2$ de la cota cuantitativa de I 57–58.

Para dos entradas se fija la geometría antes de la tolerancia de altura. Si los dos elegidos de la segunda entrada tienen posiciones distintas en el corte anterior, permanecen disjuntos después. Por la exclusión recién probada se separan en una ventana interior y por el módulo uno de ellos queda aislado en el tercio central de una franja de una malla finita, evitada por el otro y por la referencia de la primera entrada. Se enumeran las posiciones $y$ de la referencia restringida a evitarla, consultando sólo el exterior y filtrando por tubo y premio posteriores. Su cantidad media es acotada por (GrupoLibre), sin suponer acceso al problema restringido. El módulo de III.86 permite redirigir los dos finales a $y$ desde un corte posterior a la franja, con pérdida $\le\lambda' B_T$ en el tramo y en el valor irrestricto. Se paga ese fallo **antes** de condicionar. Así el máximo interior queda $\le M_0(y)+2\lambda' B_T$ y existe testigo de precio $\ge M_0(y)-2\lambda' B_T$, con $M_0$ exterior finito. Tomar $b=4\lambda'$, descontar el fallo del itinerario y usar la variación condicional por cada $y$ da un error que tiende a cero tras fijar la geometría. Después se reduce $r_0$ y se deja crecer $T$. Los argumentos de prefijos se leen en la orientación elegida, pero las pruebas de cobros y los intervalos de Poisson se hacen en tiempo físico. No se supone simetría exacta de un par de premios.

### 4.5. Justificación autónoma de las desigualdades de Poisson utilizadas

Para precisar las versiones, se pueden eliminar estas referencias externas del tramo.

1. Para bits independientes con parámetros $p\le1/2$, dos sucesos crecientes $A,B$ con certificados disjuntos de unos tienen probabilidad conjunta de ocurrencia disjunta a lo sumo $\mathbb P(A)\mathbb P(B)$. Al separar un bit se acota por $(1-2p)P(A_0\Box B_0)+pP(A_1\Box B_0)+pP(A_0\Box B_1)$ porque en la sección uno las dos alternativas contienen $A_0\Box B_0$ en su intersección. Tras la inducción sobra $p^2(P(A_1)-P(A_0))(P(B_1)-P(B_0))\ge0$. Se itera para listas de sucesos crecientes. Es I.8, `coalescencia.md` 25–30. Para Harris, la identidad de covarianza condicionando en el último bit suma a las covarianzas condicionadas el producto de las diferencias de medias por $p(1-p)$. Da asociación, e invirtiendo un signo la comparación creciente contra decreciente.
2. En un dominio de volumen finito $V$, tomar un Poisson de intensidad $m$ y retener cada punto con probabilidad $1/m$, $m\ge2$. Dada la lista se aplican las dos desigualdades anteriores. Las probabilidades condicionales de cada suceso convergen en segunda media a las ordinarias porque dos retenciones independientes dadas las marcas comparten un Poisson de intensidad $1/m$ y el resto son Poisson independientes de intensidad $1-1/m$. Sustituir la parte común por dos copias independientes cuesta $\le 3V/m$. Esto permite multiplicar las probabilidades al pasar al límite. Es III, `diferenciabilidad.md` 14–24. Los certificados de subintervalos de III.87 sólo precisan las marcas cobradas, aunque el corte dependa de ellas. Para las leyes límite la asociación pasa primero en pruebas continuas cilíndricas crecientes y luego en pruebas de supremo o ínfimo por aproximación y listas densas.
3. Mecke multivariado para $k$ inserciones distintas se obtiene expandiendo en $n$ puntos en la caja con densidad $e^{-V}/n!$ respecto de la medida producto y eligiendo la lista ordenada de $k$ entre ellos, de $n!/(n-k)!$ maneras. Queda la densidad de la configuración de fondo y la integral producto de las inserciones. La restricción por orden temporal va en el integrando. Se agotan cajas por Tonelli para términos no negativos y por las cotas de cono y momentos para diferencias a horizonte fijo.
4. En una caja, Harris implica que la ley condicionada a un evento creciente de probabilidad positiva domina a la ordinaria en cada vector de conteos truncados en particiones finitas. Para esos vectores finitos el transporte por relaciones de orden existe porque la masa original de cada conjunto es a lo sumo la de su clausura superior bajo la ley condicionada. En efecto, un flujo máximo entre las dos copias del espacio finito, con capacidades de las respectivas masas en extremos y aristas de orden de capacidad dos, no puede dejar masa libre en la fuente. Si lo hiciera, los vértices alcanzables por caminos de capacidad residual positiva no incluirían el sumidero por maximalidad. Toda la demanda en las columnas vecinas de las filas alcanzables estaría cubierta desde esas filas y quedaría oferta sin usar en ellas. Eso contradice la desigualdad para su clausura superior. Se completan las configuraciones por sus leyes dadas las cuentas y se extrae un límite de acoplamientos por tensión de ambas marginales. En particiones encajadas de malla decreciente y truncación creciente, las fronteras fijas son nulas bajo ambas leyes. Se conserva el orden de todas las cuentas fijas, lo cual implica inclusión de medidas puntuales. Es el paso de I.6, `anticoncentracion.md` 67–82, sin condicionar en la ubicación aleatoria del testigo.

## 5. El coeficiente de [E] y su uso en III.103

### 5.1. Hipótesis y recorte antes de inclinar

[E] 1351–1411 exige en una pendiente $r$ contacto superior cuadrático (CS), equilibrio de flujo $v(r)$, (BE) de la forma (5), la cota dinámica local
$$
 0\le\Delta_a(z)\le C(a^3+a^2|z-r|)
 \quad (0<a<a_0,\ |z-r|<h_0)
 \tag{7}
$$
y el límite browniano bilateral (IB) a malla $b^2$ con coeficiente de varianza $\chi$. En la aplicación a III.103, `aplicacion.md` 13–36, se usa (5) de III.88, (IB) de III.101, `browniano.md` 3–29, y la cota superior de (6) junto con $w_a\le C a$ de III.102, `curvatura.md` 3–17 y 86–118. No se usa el piso de (6). Al pasar de $n=\lfloor b^{-2}\rfloor$ a la malla requerida se multiplica por $b\sqrt n$ y se evalúa en $y/(nb^2)$, lo cual preserva la convergencia en compactos. El piso $\chi\ge j/c>0$ basta, aun sin la mejora estricta de I.21. En la ruta alternativa bajo (CU), I.23, `coeficiente.md` 26–36, toma (PresionFinal) de `avances/prueba_objetivo.md` 1187–1194 y [F] 667–693, 818–820. Ésas son otras dependencias para obtener las hipótesis de [E]. No certifico esa ruta anterior a partir de esta segunda lectura.

**Ventanas.** [E] 1413–1474 e I.23 55–73. Escribir $Z_i=h_i-h_0+ri$ y $Y_s^x=h_x(s)-h_{x-\lfloor cs\rfloor}(0)+r\lfloor cs\rfloor-sj$. La media de $Y$ es cero. La cota (5) y la descomposición de prefijos dan $\mathbb P(\max_{|i|\le m}|Z_i|>y)\le C e^{-k\min(y^2/m,y)}$. En coronas desde radio $\lceil y/a\rceil$ se deduce costo $Ce^{-kay}$ para $\sup_i(|Z_i|-a|i|)>y$, $0<a\le1$, trivial si $ay<1$. En el máximo de equilibrio, al centrar en el ancla característica, los precios $r\pm a$ pagan el término $a$ por distancia salvo $Csa^2+a$. Tomar $a=\epsilon\min(1,\sqrt{y/s})$ y aplicar (1), (7) a parámetro proporcional a $a$ da para el exceso de $Y$ el exponente $k\min(y^{3/2}/\sqrt s,y)$, pues $sa^3\le\epsilon^2 a y$. Para $m$ salidas consecutivas se agrega al mínimo $y^2/m$ por diferencias espaciales a los dos tiempos. El máximo afín centrado en la misma pendiente se domina por la esperanza condicional del máximo de los $Y$ dados los relojes. La transferencia de cola usa la función convexa $(\cdot-y/2)^+$ y su integral de cola, sin unir sobre las filas.

En la versión puntual de [E], para una pendiente vecina $z$ no se presupone (BE) en $z$. Por media cero y la cola de $Y$ su parte negativa tiene media $O(s^{1/3})$ con $s\ge1$. La inclinación $a=\epsilon s^{-1/3}$ y la penalización espacial a $a/2$ localizan al ganador en radio $C s^{2/3}$ con probabilidad arbitrariamente alta y dan $W_s^x(r)\ge sj-C s^{1/3}$ con probabilidad $\ge3/4$. Para $y\ge\max(1,s|z-r|^2,8C s^{1/3})$ partir en $O(1+|z-r|m/y)$ subintervalos con costo de deriva $\le y/8$. La diferencia $W_s^x(z)-W_s^x(r)-(z-r)x$ es no creciente en $x$ si $z>r$ por el orden de gradientes y tiene monotonía contraria si $z<r$. Se elige la punta izquierda o derecha, respectivamente. Por Harris se puede exigir allí el piso del máximo a $r$ a costo multiplicativo $4/3$ en la estimación del evento creciente de excedencia a $z$. O bien el exceso a $z$ en la punta o el de la ventana a $r$ excede $y/4$. Se usa Chernoff a parámetro $\epsilon\min(1,\sqrt{y/s})$ en el primero y la cota anterior en el segundo. En el rango omitido $y<8C s^{1/3}$ basta agrandar la constante. Da (VecB) con ese factor de conteo. Con familia uniforme de equilibrios, I.23 evita el factor usando la ventana directamente a $z$.

**Recorte.** [E] 1476–1547 e I.23 75–98. Tomar $T\ge1$, $A$ grande **fijos**,
$$
 t=Tb^{-3},\quad n=\lfloor ct\rfloor,\quad N=\lceil b^{-2}\rceil,\quad
 D=\lceil ATN\rceil,\quad M=8D,\quad K_0=\epsilon_0 A^2T.
$$
Sea $X_j=b Y_t^{j+n}$, usando aquí $j$ como índice de fila. La versión $\widehat X_j$ exige que el camino permanezca en el tubo de radio $D$ y eje $j+cs$, y trunca el resultado a $[-K_0,K_0]$ con piso también en vacío. En un primer nivel diádico fallido, para $u=t2^{-l}$ y $d_l=\alpha_0 D 2^{-l/4}$, $\sum d_l<D/8$, se escoge una celda con incremento transversal $|\Delta|>d_l$ y extremo derecho a distancia $\le D/2$ del eje, eligiendo la mitad derecha si falla. Se detiene en $8\le d_l/u\le16$ y la última duración es comparable con $A^{4/3}T b^{-5/3}$ a $A,T$ fijos. En ausencia de fallo, la suma desde la punta derecha y la monotonía en la última malla contienen el camino entero.

En la celda mala, con $a=\gamma d_l/u$, la comparación de precio da $ad_l/16-a|\Delta|$ además del máximo afín centrado. El prefijo es a lo sumo el tránsito de equilibrio hasta el ancla más su ruido espacial a ese tiempo. Éste es $\le ad_l/16+a|\Delta|/4$ usando el máximo a radio $D$ y penalización desde los dos extremos. Con umbral $ad_l/16$ para la corriente, el máximo de la celda sobre las salidas en ventana y el máximo del sufijo, resulta una suma $\le5ad_l/16-3a|\Delta|/4<-ad_l/4$. Se cumple $ad_l/16\ge u a^2$ si $\gamma\le1/16$. Cada uno de $(ad_l)^2/D$, $(ad_l)^{3/2}/\sqrt t$, $a^2d_l$, $ad_l$ domina $k A^3 T2^{l/2}$ para $b$ suficientemente chico, porque $ad_l\asymp A^2T b^{-1}2^{l/2}$. La suma sobre $2^l$ celdas con el factor adicional $O(2^{l/4})$ de (VecB) es $O(e^{-k'A^3T})$. Con $\epsilon_0$ pequeño esto excluye escapes de altura $\ge-K_0$.

Para el piso se compara con el tubo de centro $8D$ usando ahí una copia independiente de la entrada. Con probabilidad $\ge1/2$ su máximo restringido es $\ge-K_0/8$ por el control anterior y $\mathbb E X^-\le C T^{1/3}$. Es independiente del primer máximo restringido. Al volver a la entrada original se pierde $\le K_0/8$ salvo las dos excepciones de oscilación. Si el primer máximo restringido era $<-K_0$, se da un escape alto o una diferencia $X_{8D}-X_0>K_0/2$. En el mismo ambiente esta diferencia sólo usa ruido espacial en dos tiempos, de costo $Ce^{-kA^3T}$ porque $K_0^2/(b^2D)\asymp A^3T$. El exceso positivo se paga por la cola de $Y$. Queda
$$
 \limsup_{b\downarrow0}\mathbb P\{X_j\ne\widehat X_j\}\le Ce^{-kA^3T}.
 \tag{8}
$$
La independencia del auxiliar sólo se usa antes de restituir la entrada original.

### 5.2. Tres fronteras y comparación por bloques

[E] 1549–1631 e I.23 100–167. Para $|u|,|w|\le U$, $D_{u,w}$ es la densidad inicial proporcional a $\exp(-u B_b(-Mb^2)+w B_b(Mb^2))$, $B_b(ib^2)=b(h_i-h_0+ri)$. Por (5) y Jensen en el denominador, $\|D_{u,w}\|_p\le e^{C_{U,p}AT}$ para cada $p$ fijo y $b$ chico. Al anclar al final en $n$,
$$
 B_{b,t}(jb^2)=B_b(jb^2)+X_j-X_0,
 \qquad
 \mathbb E_{u,w}e^{-uX_{-M}+(u-w)X_0+wX_M}=1.
$$
La segunda identidad expresa que la densidad inicial por **toda** la exponencial es la densidad final, con igual normalización por estacionariedad. En el fallo de los recortes se usa la segunda norma de la densidad final. Para el recortado basta la inicial y el factor $e^{4UK_0}$. Ambas pérdidas se absorben en (8) después de Cauchy–Schwarz al elegir $A$ grande según $U$.

Para $A,T$ fijos los perfiles en el compacto consultado se aproximan en ley por $\sqrt\chi B$, con las densidades uniformemente integrables por (5). Para justificar funciones dependientes de $b$ se puede truncar el exponencial de la densidad a un tope fijo y usar distancia acotada Lipschitz. El máximo recortado, incluyendo el ancla, es $2$-Lipschitz en la entrada reescalada para todos los relojes y constante en vacío. Luego se quita el tope. La inclinación gaussiana da derivas $\chi u$ en la rama izquierda y $\chi w$ en la derecha. En los tres tubos los incrementos y relojes son independientes y las parejas de parámetros son $(0,u),(u,w),(w,0)$. Llamando $M_b(u,w)$ al momento browniano recortado del centro a parámetro $u-w$ y $F_b=\log M_b$, el producto difiere de uno en $O(e^{-kA^3T})$ en límite superior. Restando el logaritmo del caso $w=0$ se obtiene
$$
 F_b(u,w)-F_b(u,0)+F_b(w,0)=O(e^{-kA^3T})+o_b(1).
 \tag{9}
$$
El control es de productos, no se estiman momentos negativos sin recorte por separado.

Sean $d=u-w>0$ **fijo**, $m=(u+w)/2$, $z=r-\chi mb$ y $Q_b(s)=[v(r-\chi bs)-v(r)+c\chi bs]/b^2$. Por (CS) y convexidad, $Q_b$ es equi-Lipschitz en compactos. Para $y<0$, el logaritmo del momento de $d$ por el ruido inclinado es $d\chi u y+d^2\chi |y|/2=d\chi m y$. Para $y>0$ se usa $w$ y se llega a la misma expresión. En el perfil ordinario inclinado la igualdad tiene error relativo $o_b(1)$ uniformemente en $|i|\le M$, $y=i b^2$, por (5), (IB) y compacidad a $T,A$ fijos. El cambio de precio exacto es
$$
 b[H(i,n+x)+r(n+x-i)-tv(r)]+\chi m b^2 i
 = b[H(i,n+x)+z(n+x-i)-tv(z)]
     +TQ_b(m)+\chi m b^2(n+x-ct).
 \tag{10}
$$
En cada bloque de $N$ inicios de un mismo lado, el máximo del ruido browniano exponenciado tras restar $\chi m y$ tiene media $\le C_U$ por la igualdad de momentos en el extremo cercano a cero y los incrementos hacia afuera en longitud $\le2$. El máximo browniano tiene momentos exponenciales en longitud acotada por la desigualdad maximal de la exponencial compensada. El máximo afín irrestricto es independiente de estos incrementos. Se deduce por (1)
$$
 M_b(u,w)\le e^{-dK_0}+C_U(1+AT)e^{dTQ_b(m)+O_U(b^2)+t\Delta_{db}(z)}.
 \tag{11}
$$
Para la comparación contraria, (8), Hölder con la densidad y $\mathbb E e^{q X_0}\le C_q e^{C_q T}$ por la cola positiva del tránsito dan $|M_b-\mathbb E_{u,w}e^{dX_0}|\le Ce^{-kA^3T}+o_b(1)$. Se puede pasar a logaritmos porque $M_b\ge e^{-dK_0}$.

[E] 1633–1712 e I.23 169–212. Para $I_l=[lN,(l+1)N)\cap\mathbb Z$ sea $Z_l^*$ el máximo de la exponencial del precio a $z$ entre $i\in I_l$ y $n+x$, $x\in I_0$, a parámetro $db$. Al componer $k$ losas, desplazar las celdas en $n$ por losa y fijar un destino final, cada trayectoria está cubierta por un itinerario. Tras Tonelli e independencia, su máximo exponenciado en media es a lo sumo $(\sum_l\mathbb E Z_l^*)^k$. Con raíz $k$ y límite queda
$$
 e^{t\Delta_{db}(z)}\le\sum_l\mathbb E Z_l^* .
 \tag{12}
$$
En $|l|>2AT$ cambiar a $z'=z-b\operatorname{sgn}l$ cuesta, en el exponente dividido por $d$, $b^2\operatorname{sgn}(l)(n+x-i)+bt(v(z')-v(z))\le-|l|+C_U(T+1)$. Se cancelan los términos lineales de $ct$ por (CS), y $b^2N\ge1$. Por la ventana en $z'$ el momento de $b\max_x(W_t^{n+x}(z')-tv(z'))$ a parámetro $d$ es $\le C_U e^{C_U d T}$, integrando desde $C_U T$ para que la cola tenga tasa $>2U+1$. La suma lejana cuesta $C_{d,U} e^{(C_U-2A)dT}$, menor que $1/2$ para $T$ grande a $d$ fijo, con $A$ independiente de $d$. El prefactor no es uniforme cuando $d\downarrow0$.

Para $|l|\le2AT$ elegir $i,x$ ganadores sólo por los relojes. Integrar entonces el perfil real inclinado con (10) y evaluar la salida en $n+x$. Como $b^2|n+x-ct|=O(1)$,
$$
 \mathbb E Z_l^*\le(1+o_b(1))e^{-dTQ_b(m)+C_U}
       \mathbb E_{u,w}e^{dX_0+dV_b},
 \qquad V_b=b\max_{x\in I_0}|h_{n+x}(t)-h_n(t)+rx|.
$$
El error relativo se usa sólo en $[-M,M]$ y hay $O(1+AT)$ bloques. No se suman $N$ posiciones. Por Hölder con pesos $1-\delta,\delta/2,\delta/2$ sobre $e^{dX_0},e^{2dX_0},e^{2dV_b/\delta}$, el logaritmo del último momento conjunto es
$$
 \le(1-\delta)\log\mathbb E_{u,w}e^{dX_0}+C_U\delta AT+C_{\delta,U}.
$$
Para $V_b$ se usa la ley ordinaria a tiempo final y Cauchy–Schwarz con la densidad inicial. Por (5) el costo del máximo en longitud $N$ es uniforme en $T$ a parámetro fijo para $b$ chico según $\delta$. Con $|F_b|\le dK_0$, (11) y (12), resulta
$$
 \limsup_{b\downarrow0}\left|\frac{F_b(u,w)}T-dQ_b(m)-\frac{\Delta_{db}(z)}{b^3}\right|
 \le C_U\delta(A+A^2)+C_U\frac{\log(2+AT)+C_{\delta,U}}T+C_U e^{-k'A^3T}
$$
para $T$ suficientemente grande según $d$. Se toma primero $T\to\infty$ y después $\delta\downarrow0$ a $A$ fijo.

### 5.3. Suma y mínimo

[E] 1714–1730, I.23 214–245, III.103 22–36. Dividir $[w,u]$ en $p$ partes **antes** de los límites, $p$ fijo. El error de (9) es $O((p+1)e^{-kA^3T})$ en límite superior. Por (7), la suma de presiones residuales normalizadas de las partes es $O_U(d^3/p^2+d^2/p)$, sin el segundo término en la aplicación uniforme. Las sumas de puntos medios de $Q_b$ pierden $O_U(d^2/p)$. A $p$ fijo el argumento anterior vale para cada $d/p$ con el mismo $A$. Una vez tomados los límites superiores en $b$, luego en $T$ y enviada $\delta$ a cero, los términos principales ya no dependen de $T$. Se toma $p\to\infty$ y resulta
$$
 \Delta_{db}(r-\chi mb)/b^3+dQ_b(m)=\int_w^u Q_b(s)ds+o(1).
$$
Con $d=1$, $m=-\theta/\chi$, es
$$
 P(b,r+b\theta)= b\int_{-1/2}^{1/2}v(r+b\theta+\chi by)dy+o(b^3).
 \tag{13}
$$
En la aplicación local uniforme, $U$ de los parámetros se elige mayor que $\sup|\theta|/\inf_K\chi+1/2$. Todo el razonamiento admite una sucesión de pendientes en $K$ y parámetros acotados con $d$ fijo. La convergencia (IB) bajo traslaciones de malla se aplica siempre en compactos **fijos**. En la versión puntual de [E] con $\chi=0$ sólo se deduce (13) en $\theta=0$, suficiente para (2) con coeficiente nulo.

Al restar $bv(r)+b^2c\theta$ y dividir por $b^3$, el promedio converge a $v''(r)(\theta^2+\chi^2/12)/2$ porque $\int_{-1/2}^{1/2}y^2dy=1/12$. El resto es localmente uniforme por continuidad de $v''$ en la ampliación. Para la presión afín se resta además el término $v''(r)\theta^2/2$. Para la semilla se minimiza en $\theta$ por (2). En cero la expresión es acotada por (7) y en $\pm R$ vale al menos $\kappa R^2/2$ por $P\ge bv$ e integración de $v''\ge\kappa$. Fijar $R$ grande antes del límite confina todos los minimizadores por convexidad. Así
$$
 \frac{\Delta_b(r+b\theta)}{b^3},\quad
 \frac{L_c(b)-bg(c)}{b^3}
 \longrightarrow \frac{\chi(r)^2 v''(r)}{24}
    =\frac{\sigma(r)^3}{12}.
$$
El coeficiente es localmente uniforme en $r$ y en $\theta$ acotado. Para la versión puntual con desarrollo cuadrático de coeficiente cero, (2) alcanza. La interfaz a tiempo crítico de [E] 1732–1910 es posterior a este cálculo y no se invoca aquí. Tampoco intervienen las desviaciones moderadas de [E] §11.

## 6. Propuesta separada para el promedio antes de III.102

**Candidata de esta lectura.** Supónganse (3), (4), (5), (1), los equilibrios de flujo $v$ y la convergencia espacial (IB) localmente uniforme con $\chi$ continua positiva. Estas son entradas disponibles al nivel de III.101 si sus antecedentes se validan. Afirmo que, localmente en $r$ y para $\theta$ acotado,
$$
 P(b,r+b\theta)
   = b\int_{-1/2}^{1/2}v(r+b\theta+\chi(r)b y)dy
     +o_K(b^2 w_b(r)).
 \tag{14}
$$
No hace falta el coeficiente puntual de $v$ ni la cota inferior de (6). La superior procede de (4). En lo que sigue $w_b=w_b(r)$ y $t=T/(b^2w_b)$, $T\ge1$. Mantenemos $n,N,D,M$ de §5.1 con este $t$. Para evitar conflictos de letras, $v(r)$ denota el flujo y $j$ es un centro de tubo.

**Recorte con dos parámetros.** Elegir $q\ge1$ grande pero fijo. Por (4) con altura $1/(qb)$,
$$
 \mathbb P\{\exists\pi\text{ hacia }j+n:\quad
 bZ(\pi)+kq b^2 O(\pi)>C_q T+y\}\le C e^{-\gamma q y},\qquad y\ge0,
 \tag{15}
$$
donde $O(\pi)=\operatorname{osc}(i(s)-cs)$ en filas físicas. En efecto $t/t_r(1/(qb))=T q^2 w_{qb}/w_b\in[Tq^2,CTq^{2+\beta}]$. Se toma $u=qy$ en (4) y $C_q=C' q^{1+\beta}$. Los coeficientes $k,\gamma,C$ son independientes de $q$ al tomar $b$ suficientemente chico según $q$.

El desvío del origen $i$ respecto de $j$ es $\le O(\pi)+1$. El máximo penalizado del ruido de entrada, usando (5) con penalización $kqb/2$, tiene costo $Ce^{-\gamma' q y}$ a nivel $y/b$ según §5.1. Se conserva por ello (15) para la altura del camino con esa entrada reanclada en $j$, en unidades de $b$, reduciendo $k,\gamma$ y aumentando $C_q$ para absorber $O(qb^2)$. Su máximo es $X_j=b[h_{j+n}(t)-h_j(0)+rn-tv(r)]$. En particular $\mathbb E X_j^-=\mathbb E X_j^+\le C_q T$ y $\mathbb E e^{sX_j}\le C e^{C_q s T}$ para $0\le s\le \gamma q/2$.

Tomar $K_0=\epsilon q A T$ con $\epsilon<k/8$ para el nuevo $k$. A $A$ suficientemente grande según $q$, $C_q\le\epsilon q A/4$. Si el ganador sale del tubo tiene $O\ge D-1$. En $X_j\ge-K_0$ eso obliga a un exceso de orden $qAT$ en (15). Lo mismo vale para $X_j>K_0$. Ambos errores son $\le Ce^{-d_1q^2 AT}$. El piso se prueba con el tubo auxiliar de §5.1, independiente antes de restituir el perfil, aumentando $A$ para que el éxito de altura $-K_0/8$ tenga probabilidad $\ge1/2$ por Markov. Los errores espaciales para el retorno y la comparación entre centros se pagan por (5), con
$$
 \min\{K_0^2/(b^2D),K_0/b\}\ge d_2 q^2AT
$$
para $b$ pequeño según $q$. Se concluye
$$
 \limsup_{b\downarrow0}\sup_{r\in K}
 \mathbb P(\widehat X_j\ne X_j)\le Ce^{-d_3q^2AT}.
 \tag{16}
$$
Aquí $d_3>0$ es independiente de $q,A,T$ tras esas elecciones. Frente a las inclinaciones con $|u|,|w|\le U$, el costo de densidad sigue siendo $e^{C_U AT}$. El de truncar los factores es $e^{4U\epsilon qAT}$. Primero se fija $q$ para que $d_3q^2$ absorba tras Hölder todos los exponentes constantes y lineales en $q$, incluido $2UK_0$ para volver a los logaritmos. Se exige también $\gamma q/2>8U+1$ para la tasa de (15). Después se fija $A$ para absorber $C_{q,U}T$ de los momentos ordinarios. Así (9) y la comparación del momento positivo browniano recortado con el real sin recorte valen con $Ce^{-d_4 q^2 A T}$ en límite superior. No se necesita crecimiento cúbico en $A$ si se mantiene este orden de elecciones.

**Bloques y subdivisión.** Ahora $d=u-w>0$, $z=r-\chi mb$ y
$$
 Q_b(s)=\frac{v(r-\chi bs)-v(r)+c\chi bs}{b w_b}.
$$
Estas funciones son equi-Lipschitz en compactos por (3). La identidad (10) es exacta con este reloj porque $bt\,b w_b=T$. Las desigualdades (11) y (12) se mantienen. En los bloques lejanos el costo de volver desde $z'=z-b\operatorname{sgn}l$ sigue siendo $\le-|l|+C_U(T+1)$ porque el error de tangencia de ambos precios en $r$ es $O_U(b w_b)$. Para las ventanas de $N$ destinos se aplica (15) sin perfil a precio $z'$. Se aumenta $q$ desde el inicio para que $[z'-qb,z'+qb]$ contenga $[r-b,r+b]$. Entonces $t/t_{z'}(1/(qb))$ está entre $Tq^2$ y $C_{U,q}T$, luego $R_t(z')\ge(qb)^{-2}$ y bastan $O(q^2)$ celdas. Se obtiene el momento $\le C_{U,q}e^{C_{U,q}dT}$. De nuevo $A$ puede fijarse antes de $d$. Los bloques cercanos se tratan sin cambio por (5), (10) y la sustitución browniana a $A,T$ fijos. El término de Hölder dividido por $T$ cuesta $C_{U,q}\delta(1+A)+C_{\delta,U,q}/T$. Resulta
$$
 \lim_{T\to\infty}\limsup_{b\downarrow0}
 \left|F_b(u,w)/T-dQ_b(m)-\Delta_{db}(z)/(b^2 w_b)\right|=0
$$
con la misma uniformidad de §5.2. Para las partes $d/p$, en cualquiera de los centros $z_l$ a distancia $O_U(b)$ de $r$, la cota superior de (6) y (3) dan
$$
 \sum_{l=1}^p\frac{\Delta_{db/p}(z_l)}{b^2w_b}
 \le C\frac{d^2}{p^2}\sum_{l=1}^p\frac{w_{db/p}(z_l)}{w_b}
 \le C_U d^2/p .
$$
La suma de Riemann cuesta $O_U(d^2/p)$ como antes. Tomando $p\to\infty$ al final y $d=1$, $m=-\theta/\chi$, se obtiene (14). La minimización conserva el error $o_K(b^2 w_b)$ por el confinamiento demostrado tras (6). Sólo una vez probado que $w_b\sim2b v''(r)$ uniformemente y que $v''$ es positiva continua se obtiene de aquí el coeficiente a escala cúbica en todo el compacto. En particular esta variante no adelanta la demostración de (CU) ni la usa como insumo oculto.

## 7. Qué necesita la identificación y qué puede quitarse

III.103, `aplicacion.md` 3–11 y 38–53, usa que $v'$ y $-g'$ son homeomorfismos inversos entre el intervalo de pendientes interiores y $(0,1)$, por III.60. Al integrar $v''$ sobre el casco convexo de cada compacto interior se obtiene exactamente la condición de secantes de [I] 54–59. En particular
$$
 w_b(r)\sim 2b v''(r),\quad
 B_T(r)\sim(2v''(r)T)^{1/3},\quad R_T(r)=B_T(r)^2
$$
uniformemente. Basta comparabilidad de unidades para sustituir estimaciones. La normalización del campo se fija por
$$
 \chi\tau/\sigma^2=2,\qquad \tau^2/(2\sigma v'')=1
 \quad\Longleftrightarrow\quad
 \sigma^3=\chi^2v''/2,\qquad \tau=2\sigma^2/\chi .
$$
La primera identidad fija la varianza de la entrada y la segunda el costo parabólico. El cociente $\sigma^3/12$ en §5 es una comprobación adicional.

En `avances/objetivo_2/paisaje/osbd.md` las menciones a la presión tienen los reemplazos concretos siguientes, una vez establecidos III.101–102.

1. **Líneas 3–33.** La referencia de la línea 9 al coeficiente es informativa. En 31, III.93 da el ajuste y la aproximación por interpolaciones continuas en compactos de $s<t$. Por ejemplo se interpola multilinealmente en una malla determinista de las cuatro variables cuyo paso tiende a cero, restringiendo a compactos con separación positiva para que todos los vértices sean admisibles. En cualquier compacto interior se puede agrandar el compacto una cantidad fija y aplicar el módulo a todos los nodos vecinos. Se usa $H^+$ sólo ahí. Para la composición verdadera hay que usar $-\infty$ sin acceso. Por III.93 los premios completos sobre extremos en un compacto tienen un piso ajustado uniforme. Por (Tramos) en una caja temporal que lo contenga, cada camino de ese piso tiene oscilación transversal ajustada uniformemente, pues el inicio permanece en un compacto. Esto localiza los puntos intermedios de todos los óptimos, incluso a cortes reales arbitrarios. Para precisar el paso al límite, fijar un compacto de quíntuplas con tiempos separados y un intervalo intermedio $[-L,L]$. Con probabilidad $\ge1-\epsilon$ para $L$ grande el máximo discreto se realiza ahí, admitiendo un margen de una fila. En ese intervalo hay acceso simultáneo con alta probabilidad. El módulo uniforme y el paso de la malla permiten tomar el máximo continuo restringido. En el límite la igualdad restringida tiene probabilidad al menos $1-\epsilon$ por cierre de la condición de error nulo. Para cada $L$ se tiene la desigualdad del premio completo contra el supremo restringido casi seguramente por la concatenación discreta. La unión creciente de igualdades restringidas da máximos alcanzados simultáneamente, y una exhaustión numerable completa el argumento. Las losas con interiores disjuntos son independientes en sus valores crudos a tiempos deterministas y la aproximación conserva las leyes conjuntas. El redondeo bajo traslaciones se absorbe por el mismo módulo.
2. **Líneas 35–52.** Para un cuadrado trasladado de diferencia $m$ fija, $v'(r_*)=c+\tau mS^{-1/3}$ da $d=r_*-r=\tau mS^{-1/3}/v''(r)+o(S^{-1/3})$, usando aquí $r_*$ sólo para la nueva pendiente. La diferencia de centrados en unidades $\sigma S^{1/3}$ es $-m^2-2m(y_0-x_0)+o(1)$. Se usa III.86 en las nuevas ventanas trasladadas, de radio fijo independiente de $m$, y se pasa a los momentos del límite por truncación. El término $(x-y)^2$ deja $(y_0-x_0)^2$. Se fija $m$ **antes** de tomar $S\to\infty$.
3. **Líneas 54–95.** Para $r'=r-2u\sigma/(\tau S^{1/3})$, $|u|\le1$, III.101 da la entrada $\sqrt2 B+2u\,\mathrm{id}$. El desvío del destino respecto de $Sv'(r')$ es $O(S^{2/3})$ en compactos. Los momentos de la corriente normalizada salen de (EscalaPropia) y (DifusivoLibre), con corrección determinista acotada por Taylor. Para la maximización con semieje libre, el confinamiento del **óptimo estacionario** de (EscalaPropia) a $r'$ localiza directamente en $|i|\le L S^{2/3}$ para cada lista fija de salidas con error $C_p L^{-p}$. Si se prefiere conservar la penalización de 76–82 sobre todos los orígenes exteriores, basta (ExcesoTotal) a $r\pm C S^{-1/3}$ con salida fija en vez de (PresionFinal), y la oscilación de (DifusivoLibre) en coronas para el perfil. La media en cero es $[S(v(r')-v(r))-(r'-r)\lfloor cS\rfloor]/(\sigma S^{1/3})=2\sigma v''u^2/\tau^2+o(1)=u^2+o(1)$. No usa la transformada exponencial del equilibrio.
4. **Líneas 97–110.** Para el remuestreo de tubos se aplica III.86, línea 63, **en las dos nuevas direcciones exactas** de los caminos extremos. Los orígenes $\lfloor\tau S^{2/3}(y\pm D/4)\rfloor$ quedan en las respectivas características hacia el destino común. Sus ejes están a distancia $\le D\tau S^{2/3}/4+1$ del eje nominal. Se admite radio adicional $D\tau S^{2/3}/3$ con fallo $C_pD^{-p}$ por comparabilidad uniforme de unidades a $D$ fijo y después $S$ grande. El ordenamiento de tres trayectorias conserva cobros totales en cada marca y da una mediana óptima para cada origen intermedio. Ello prueba la igualdad de secciones en el tubo en ambos ambientes. Las leyes de las copias a separación $>2D$ son independientes por construcción y pasan al límite por ajuste marginal en la lista finita. Este paso no depende de la expansión de presión.

Esta sustitución sólo controla las entradas del argumento de identificación. No sustituye el teorema de transición del tomo II, su verificación para la referencia ni el paso a igualdad de leyes. Tampoco elimina el uso anterior de cotas de premios a tiempo finito para obtener (IB). La ruta anterior bajo (CU) sí usa (PresionFinal), el mayorante cúbico, para deducir varias de esas cotas. Ninguna de las dos rutas requiere **el coeficiente** de (13) para identificar el paisaje.

**Semilla puntual.** Si el tomo II identifica la ley del campo, en $c=(k-1)/T$ exacto el argumento $(0,0;0,1)$ da precisamente
$$
 \frac{H^+(T,k-1)-Tg(c)}{\sigma(r)T^{1/3}}.
$$
La [versión 7 de Dauvergne, Ortmann y Virág, de 12 de octubre de 2022](https://arxiv.org/abs/1812.00309v7) tiene en la [definición 10.1(I), pp. 53–54](https://arxiv.org/pdf/1812.00309v7#page=53) la hoja de Airy de escala uno a duración uno. Su [definición 1.2(ii), p. 3](https://arxiv.org/pdf/1812.00309v7#page=3) acopla la sección $S(0,\cdot)$ con la línea parabólica superior. El [teorema 2.3, p. 15](https://arxiv.org/pdf/1812.00309v7#page=15) da Tracy–Widom GUE para esa línea más el cuadrado de la coordenada. En cero no hay corrección. Ver también `paisaje/consecuencias.md` 19–32. El fallo de acceso tiene probabilidad $\mathbb P(\operatorname{Pois}(T)<k-1)\le C e^{-dT}$ en compactos interiores y desaparece también al condicionar al acceso. III.86 da integrabilidad uniforme de cualquier potencia fija, por una norma mayor, para el convenio $H^+$. En ningún paso la presión puntual con $T\to\infty$ a $b$ fijo implica por sí misma la convergencia a escala $T^{1/3}$.

## 8. Fuentes y versiones

Versiones locales leídas el 14 de diciembre de 2026. Las rutas son relativas a la raíz del proyecto. En los manuscritos reunidos se usaron los índices para enlazar capítulos y originales. En los insumos de §3 y las consecuencias externas al tramo se consultaron los enunciados y pasajes citados. La verificación de las desigualdades de Poisson que se necesitan figura en §4.5. La versión externa de la ley puntual es la de arXiv indicada en §7.

| Archivo | Última modificación local | SHA-256 |
|---|---|---|
| `notas/A/OSBD_integrabilidad_bulk.md` | 2026-12-12 18:36:08 -0300 | `0ee03802ef56c913eb9dccceeb131bc878d53747e5b022954ef9f3be946dd197` |
| `notas/E/OSBD_limite_singular.md` | 2026-12-12 18:36:08 -0300 | `4ca3ab3cba04105914b4d2846bbec112d28b2ccf34dc0d623fdaabf14187848e` |
| `notas/F/OSBD_Bernstein_apertura.md` | 2026-12-12 18:36:08 -0300 | `f9f0033dcfd40ca4e2480600b81e59afe80a9ef5c6e2cd7884f4a2cb77160ecb` |
| `notas/I/OSBD_varias_lineas.md` | 2026-12-12 18:36:08 -0300 | `24dc17c62c30bcaa47017d0d31f9ed21138b93e5e0d47743a8d171ed42de4b70` |
| `avances/prueba_objetivo.md` | 2026-12-13 16:11:21 -0300 | `7aee037f6303ef625d33f477aef0583e097a15064e3c36035fb7d0b648c66991` |
| `avances/objetivo_2/manuscrito_equilibrio.md` | 2026-12-13 21:15:04 -0300 | `2e10e3e000ea06dfbbd84f6004c7f8ead76f64eb476fc7dcba08e04548a8fe08` |
| `avances/objetivo_2/manuscrito_forma.md` | 2026-12-13 23:42:17 -0300 | `1c082de9ff1a19bb011ab1efa2c56108ce753ea5415acd5c0c62106c65533c25` |
| `avances/objetivo_2/varianza.md` | 2026-12-13 16:41:47 -0300 | `58c822c68ea19fe469ca784dbf17554ddb04b48bc911ccc5740b5b271f16bead` |
| `avances/objetivo_2/contactos.md` | 2026-12-13 17:13:15 -0300 | `c276975949f18464f802f0ef25b7f60dabb817973ef171552666779e276a03ef` |
| `avances/objetivo_2/maximos.md` | 2026-12-13 17:14:01 -0300 | `36872d33e0aa5e1caf6da2a4be50f10a49a3c83855a47f7c0959069bab17e10b` |
| `avances/objetivo_2/presion.md` | 2026-12-13 17:22:03 -0300 | `efa282d28b9351096c0f1876dc5e67e9f335c05ed733ae641cc7ae28b832b9fa` |
| `avances/objetivo_2/anticoncentracion.md` | 2026-12-13 21:08:04 -0300 | `58f2933b423c6d1c17bf0eeb16e83f94405b75bcd56a36d20a6903e904711ba6` |
| `avances/objetivo_2/coalescencia.md` | 2026-12-13 17:51:49 -0300 | `ac834cc15cdfcb10ec8a0f3b5bb040213bcfa8f755574729e61d9af975c4644c` |
| `avances/objetivo_2/palabra_marcada.md` | 2026-12-13 18:14:55 -0300 | `af3225e8304f70d6c41e2135546529ac3f1c36e9e7112617f5e98d95a18007b4` |
| `avances/objetivo_2/estabilidad.md` | 2026-12-13 18:17:43 -0300 | `35d6bba2b043e06408a6b5fc590326d4cfa1149f1110e50f8a10a9159b3eeae0` |
| `avances/objetivo_2/estricta.md` | 2026-12-13 19:10:18 -0300 | `a628c4f0516250670ff92f48e061e1f7d6b5b76bb168b08629170c4018395df4` |
| `avances/objetivo_2/coeficiente.md` | 2026-12-13 19:03:44 -0300 | `3903108a253703b4ca21a4501f26f4431192377c2934869818e2c95e3718b222` |
| `avances/objetivo_2/forma/diferenciabilidad.md` | 2026-12-13 21:19:55 -0300 | `66bcc67313d20644df5ca3674427c072beaacad854f818c77a7078b350725d75` |
| `avances/objetivo_2/forma/limite_colas.md` | 2026-12-13 21:30:53 -0300 | `e0074de208a575f187541ca9c281b07faec482e9d14d45867b2c9268817abcbb` |
| `avances/objetivo_2/forma/concavidad.md` | 2026-12-13 21:35:25 -0300 | `7b5e62a65e7d22d60dff61b10090cb2f044010bd18132c456eb951b4440e53fa` |
| `avances/objetivo_2/forma/encaje.md` | 2026-12-13 21:46:53 -0300 | `4bc97e36d6e365bb1bf5bb04a7de0496d63acd34a09d672db325e6b142075ed9` |
| `avances/objetivo_2/forma/densidad.md` | 2026-12-13 21:51:06 -0300 | `ecdaedf2562a14000b33e0d1a9a1253470ae46a12dee2161b6487cfbec7e9124` |
| `avances/objetivo_2/forma/dos_bloques.md` | 2026-12-13 23:31:07 -0300 | `9b14d01745efaf160e316900a519a95332824ce62c3bc7beb650952fcd9577d5` |
| `avances/objetivo_2/forma/momentos_tiempo.md` | 2026-12-13 22:01:27 -0300 | `2c96e1099ba387f0c46b1798f8830d39836314a72f6396530c3970c7e9bb1d37` |
| `avances/objetivo_2/forma/oscilacion.md` | 2026-12-13 23:40:06 -0300 | `c702a48ce313680973ab22f3015a99b6e36dacc84375eaf49370244e21234610` |
| `avances/objetivo_2/forma/testigos.md` | 2026-12-13 22:33:09 -0300 | `b446e9e3d39d2012491280be639caa6d2f20b9c3c616066a11960cbba2efc035` |
| `avances/objetivo_2/forma/aristas.md` | 2026-12-13 23:32:23 -0300 | `383984825e5ca43d3e5ca4da5d3762e22b114afa64cd098cc52a5dd89a4aecfd` |
| `avances/objetivo_2/forma/difusivo.md` | 2026-12-13 22:41:07 -0300 | `028a437bd4957c861413b60c2eaac9fac04aceb9a63b2465d9a9bf82b46c0bff` |
| `avances/objetivo_2/forma/inmovilidad.md` | 2026-12-13 22:51:55 -0300 | `d9eb4e8520842e303bfc252b1388734eafbe1e9fe75d877deb9e0e3e0d0aee14` |
| `avances/objetivo_2/forma/duplicacion.md` | 2026-12-13 22:54:34 -0300 | `2c7b97dfb999043d877f12d29fce679ff15aea1611e9f758a37e0c8a4d87ef15` |
| `avances/objetivo_2/forma/escalas.md` | 2026-12-13 22:55:34 -0300 | `f3f338a66790d4be63cc30ea566f0068fe909527ae7b410b98ca7f784c8aa356` |
| `avances/objetivo_2/forma/puentes.md` | 2026-12-13 22:58:28 -0300 | `5f9dfeabdcec5947a89ffda3f49d4a5aa8d4f94e59130e20f28bbc79a9133d7d` |
| `avances/objetivo_2/forma/premio_superior.md` | 2026-12-13 23:32:23 -0300 | `e7eca20501f64d39d60d8b25d2adcf79202d1ad70f765077ac6c7db8fd9ecd9b` |
| `avances/objetivo_2/forma/bernstein.md` | 2026-12-13 23:40:06 -0300 | `16cecc16e81c0d035cce3884f475e154b74d306c99b8ace4cd2235aab3646ba6` |
| `avances/objetivo_2/forma/mezcla.md` | 2026-12-13 23:01:10 -0300 | `77e5c985894014df7da86d0a8b330e031b075978bf389a7f05cae547d3aa6e74` |
| `avances/objetivo_2/forma/contactos.md` | 2026-12-13 23:05:29 -0300 | `e6c88bf2828441a9333095afe8407c50adb503435c9761bcdb6daf315d0506ca` |
| `avances/objetivo_2/forma/derecha.md` | 2026-12-13 23:06:55 -0300 | `7852e109a0713973ef3368d3710199cd2c4ec17db7795a31a776f1bb36cf2413` |
| `avances/objetivo_2/forma/ramas.md` | 2026-12-13 23:11:15 -0300 | `de201c171f1935e4ff0f5ea01648ca61c6d51deac0ea758dd39324b548cff1cc` |
| `avances/objetivo_2/forma/regularidad.md` | 2026-12-13 23:11:15 -0300 | `e8a63cedd7f0c0884f79b014629d3a63d6bf26533ccb5fa84d8035ded8cd4898` |
| `avances/objetivo_2/forma/estabilidad.md` | 2026-12-13 23:11:16 -0300 | `f2d1c22681fb823746474240fba531150041a9b29c2c3df501785eeae2611010` |
| `avances/objetivo_2/forma/relleno.md` | 2026-12-13 23:17:24 -0300 | `35a538d88fdc4ae93e57544c523271a227594da367cb53df29647c9d7f6a3a9e` |
| `avances/objetivo_2/forma/cambio.md` | 2026-12-13 23:42:17 -0300 | `715ea81cce729e5f52511ee7f9b7f073b924f23b0523cf87e569d6d1253f854e` |
| `avances/objetivo_2/forma/datos.md` | 2026-12-13 23:18:14 -0300 | `65c9dce21ba3c3c408cc331a5bda09c38c0f8649fefaadab363462e49cf644f8` |
| `avances/objetivo_2/forma/comparacion.md` | 2026-12-13 23:23:29 -0300 | `0ef91ae336d78161ce57132a31b0f0ca0580d2c19e9633b40ce7e85134f1f061` |
| `avances/objetivo_2/forma/browniano.md` | 2026-12-13 23:32:23 -0300 | `344ed0f16f3154e187ba072526a048b940792a816bf4791feeb130a16e19d938` |
| `avances/objetivo_2/forma/curvatura.md` | 2026-12-13 23:24:27 -0300 | `f7f9ac3e17f6d61c5be8480ff657fe8035b879c54885b2560581c6f06ca13349` |
| `avances/objetivo_2/forma/aplicacion.md` | 2026-12-13 23:30:06 -0300 | `c70b74bfc9a3b6aadc5f674c4184d14bedd9a37948e8de3715cb05085b3dc111` |
| `avances/objetivo_2/paisaje/osbd.md` | 2026-12-13 19:39:59 -0300 | `92861a41734da09948beb118d640d1a336ac294f84bd6d05f0b85a6458c01789` |
| `avances/objetivo_2/paisaje/consecuencias.md` | 2026-12-13 21:14:46 -0300 | `75e925175f94d20005dd43ad8160bb9174692acdfb6a5b15545bde225f2922f3` |
