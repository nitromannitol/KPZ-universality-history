# Listas inversas y sucesos exteriores · Impugnación de N374 y N368

15 de diciembre de 2026. Examiné [04_listas, N374](../prueba/04_listas.md) y el corte anterior [N366 archivado como N373](../revisadas/04_listas_v2.md) desde el modelo de 01 y la ley ordinaria de 03, y [17_contactos, N368, líneas 115–133](../prueba/17_contactos.md) desde el cambio de tiempos de 09 y la estimación de 15. Los cortes están identificados al final.

**Dictamen interno favorable en el alcance de ambas notas.** La simplificación de N366, reforzada en N374, es válida para listas deterministas finitas de diámetro arbitrario y después de las paradas indicadas. El enunciado de N368 basta para la aplicación directa en 49. Para los fallos de las hijas y los ensayos de 51 se necesita su variante (Niveles-evento), que verifico en §§5–6. En §2 compruebo la constante $2j_z$ de N374 para $0\le m\le b$, sin exigir que $b$ sea grande.

Esta lectura controla las deducciones desde los insumos indicados y sus usos. Toma como premisas la existencia del equilibrio de 03 al precio realizado, (Contacto) de 15 y las estimaciones geométricas o de momentos que cada aplicación invoca por separado. No es una nueva revisión completa de esas demostraciones.

## 1. Masa, martingala y techo

Por [01, líneas 5–29](../prueba/01_modelo.md) se cobran las permanencias en $(a,b]$, se compone con $H=-\infty$ sin acceso y $v(z)\ge1+z^+$. Por [02, conclusión](../prueba/02_apoyo.md) basta tomar $z=r(c)$ en cualquier dirección interior. De [03, líneas 5–28 y 48–70](../prueba/03_equilibrio.md) uso gradientes $\eta_i=h_{i-1}-h_i$ de ley invariante por traslación espacial y evolución, independientes del futuro al corte ordinario, de media $z$ y flujo $j_z=1+\mathbb E\eta_i^+=v(z)$. Así $\mathbb E h_i=-zi$ anclando $h_0=0$, y $\mathbb E|\eta_i|=2(j_z-1)-z$. Las constantes que siguen son uniformes en precios realizados acotados, pues $v$ es finita y 1-Lipschitz. No se usa una estimación de curvatura, la diferenciabilidad de $v$ ni una cola de equilibrio.

Escribo $D_A(h)=\max_{i\in S}(A_i+h_i)$ para el soporte finito no vacío $S$ y $T_i$ para el salto de altura. El nuevo candidato en $i$ es $\max(1+A_i+h_i,1+A_i+h_{i-1})$, lo cual verifica $D_A(T_i h)=D_{R_iA}(h)$ con los valores previos de N374. La diferencia $\delta_i=D_A(T_i h)-D_A(h)$ es invariante al sumar una constante a las alturas, no negativa, nula fuera de $S$ y acotada por $1+\eta_i^+$. Por estacionariedad de los gradientes $\mathbb E\delta_i=p_i(A)$ a cada tiempo fijo. La esperanza de $D_A(h(t))-D_A(h(0))$ es $j_z t$ por reanclaje, aun cuando la altura del ancla y el perfil final sean dependientes. La compensación en $S$ da $\sum_i p_i(A)=j_z$ para cada lista.

A horizonte fijo hay casi seguramente sólo un número finito de marcas activas en la lectura inversa desde $S$. Basta unir los conos de alcance de sus elementos, sin exigir una probabilidad de alcance uniforme en $|S|$. En la filtración inversa, con la versión por derecha, se tiene
$$
 M_s=\sum_i\int_0^s p_i(A_{u-})\,(d\widehat N_i(u)-du),\qquad
 \langle M\rangle_s=\int_0^s\sum_i p_i(A_{u-})^2\,du\le j_z^2 s .
$$
Aquí $\widehat N$ son los relojes de lectura. La localización por número de marcas activas deja segundos momentos acotados, suficiente para quitarla. Los saltos de $M$ son no negativos y no superan $j_z$. Para $g_\theta(u)=e^{\theta u}-1-\theta u$, la convexidad y $g_\theta(0)=0$ dan $g_\theta(p_i)\le p_i g_\theta(j_z)/j_z$ para ambos signos de $\theta$. La exponencial con tiempo descontado $e^{\theta M_s-s g_\theta(j_z)}$ es supermartingala tras localizar y por Fatou
$$
                 \mathbb E e^{\theta M_s}\le e^{s g_\theta(j_z)}
                         \quad(\theta\in\mathbb R).
 \tag{L}
$$

Para la lista de un solo cero en fila $y$ a tiempo final $t$, Jensen en la entrada independiente da, en la realización de esa lectura,
$$
 M_s\ge \max_x\{ H_{t-s,t}(x,y)+z(y-x)\}-j_zs .
$$
El lado derecho tiene en cada $s$ determinista la ley de $W_s(z)-j_zs$. Ésta es la convención de N374, línea 30, para (Techo). Al tomar el supremo en $s$ se conserva el **mismo destino y tiempo final**. Para la otra orientación, con tiempo y fila iniciales fijos y el destino libre, se usa la inversión de §3. Sólo para $\theta\ge0$ se transmite (L) por esa desigualdad a $W_s$. En particular para $s\ge1,x>0$,
$$
  \mathbb P(W_s(z)-j_zs\ge x\sqrt s)
       \le e^{-d\min(x^2,x\sqrt{s})} .
 \tag{T}
$$
Basta $\theta=\epsilon\min(x/\sqrt{s},1)$ con $\epsilon$ pequeño fijo y $g_\theta(j_z)\le C\theta^2$. El prefactor es uno.

## 2. Pérdida a plazo fijo desde cualquier lista

En las líneas 39–62 de N374, $\xi$ es el perfil de alturas anclado cuyos **gradientes** siguen $\mu_z$. A relojes fijos, el promedio sobre $\xi$ de $Q_b$ es $V_z(A_b)$ por adjunción. Sea $F_q=\max_i(A_i+\xi_{i-q})$. El reanclaje de $\xi_{\cdot-q}$ resta $\xi_{-q}$, cuya media es $zq$. Así $\mathbb E F_q=V_z(A)+zq$. Además $F_{q+1}-F_q$ tiene la ley de $F_1-F_0$. No se pide independencia entre esos incrementos.

Si $i$ gana en $F_1$, al actualizar $i$ sin reanclar queda $F_0^{[i]}\ge 1+F_1$. Si $j$ gana en $F_0$, su actualización da $F_0^{[j]}\ge1+F_0$. Los incrementos son no negativos, por lo que
$$
 \sum_k(F_0^{[k]}-F_0)\ge\max(1,1+F_1-F_0)=1+(F_1-F_0)^+ .
$$
Se usa un máximo incluso si $i=j$, así que no se cuenta dos veces ni se requiere unicidad. Con $m=0$ se puede definir $F_1$ auxiliarmente. Por (Masa), traslación de los gradientes y subaditividad de la parte positiva obtenemos
$$
 \mathbb E(F_m-F_0)^+\le m(j_z-1).
$$
N366 sólo requería $mj_z$, que se obtiene con la contribución del ganador de $F_1$ solo. En ambos casos se evita controlar el gradiente en una fila ganadora elegida con sesgo.

Pongo $a=bj_z-zm$, $\Delta=\mathbb E(a-H^+_{0,b}(0,m))^+$ y $\gamma=\mathbb P(H_{0,b}(0,m)=-\infty)$. Elijo por la entrada sola una fila ganadora $x$ de $F_m$, por ejemplo la menor. Dada la entrada, $(H_{0,b}(x-m,x),\mathbf1_{\rm fallo})$ tiene la ley a fila fija, por independencia y traslación. En acceso, $Q_b\ge F_m+H_{0,b}(x-m,x)$. En fallo, las verticales dan simultáneamente $Q_b\ge F_0$, pues quedarse es viable aun sin marcas. El piso $H^+$ sólo se introduce después de separar esos eventos. Como $\mathbb E_\xi(Q_b-F_m-a)=M_b$ a relojes fijos, Jensen a relojes fijos y la estimación del fallo a entrada fija dan
$$
 \begin{aligned}
 \mathbb E M_b^-
 &\le \int_{\rm acceso}(a-H_{0,b}(0,m))^+\,d\mathbb P
          +\gamma\mathbb E(a+F_m-F_0)^+\\
 &\le \Delta+\gamma\,\mathbb E(F_m-F_0)^+
 \le \Delta+\gamma m(j_z-1) .
 \end{aligned}
$$
La segunda línea ya aprovecha el término $\gamma a^+$ incluido en $\Delta$. Como $\mathbb E M_b=0$, basta multiplicar por dos. En el régimen declarado en N366 la cota de Poisson para $\gamma$ prueba el enunciado.

**Mejora de N374.** Para todo $b>0$ y todo entero $0\le m\le b$, $a\ge b$ por $j_z\ge1+z^+$. Así $\gamma m\le\gamma a\le\Delta$, lo que da
$$
               \mathbb E|M_b|\le2j_z\Delta .
 \tag{P}
$$
Se admite $m=0$ y, si $b$ es entero, $m=b$. El precio sigue requiriendo el equilibrio del §1. Cerca del borde $\Delta$ puede ser grande. No se deduce aquí un déficit sublineal en ese régimen. Para (Oscilación) basta $B_1\ge1+\Delta$ en todo este rango.

## 3. Reinicios y orientación de los caminos

En una parada acotada $\sigma$ de la lectura inversa, la lista $A_\sigma$ tiene soporte viable finito no vacío, y $M_{\sigma+s}-M_\sigma$ es la martingala que parte de ella en relojes nuevos. Se justifica la propiedad fuerte de Markov en el producto numerable aproximando $\sigma$ por exceso con tiempos diádicos y usando pruebas cilíndricas en un número finito de filas. La aleatoriedad de la lista no altera la cota condicional $C_0 B_1$ a plazo $b$, porque la constante de (P) es común a todas las listas. Prolongar los relojes por detrás del horizonte no cambia los sucesos hasta dicho horizonte.

En un tramo de longitud $\le b$ iniciamos una nueva cuenta cuando el módulo de la diferencia desde el último reinicio alcanza $a_0=2C_0B_1$. Doob débil para el módulo, condicionado al reinicio y aplicado hasta el plazo completo $b$, da probabilidad $\le1/2$ de otra llegada en lo que resta del tramo. Por inducción $k$ llegadas cuestan a lo sumo $2^{-k}$. Cada diferencia al terminar tiene módulo $\le a_0+j_z$, incluido el cruce continuo hacia abajo. Entre llegadas el módulo relativo es $\le a_0$. Resulta una cola condicional $Ce^{-d x}$ para el supremo del incremento en unidades de $B_1$, ya que $B_1\ge1$. Se pueden usar umbrales estrictos en el supremo para incluir también límites laterales. La escala adicional uno es pertinente a tiempos pequeños. Para $m=0$, $b\downarrow0$, $\Delta\le bj_z$ y desde una sola fila hay probabilidad de orden $b$ de un primer salto de tamaño $j_z$.

Para el incremento $U$ de un tramo entre tiempos deterministas y $\mathcal F$ al comienzo, $\mathbb E(U\mid\mathcal F)=0$ y $\mathbb E(U^2 e^{d|U|/(2B_1)}\mid\mathcal F)\le C B_1^2$. Taylor y la torre en $n=\lceil L/b\rceil$ tramos dan
$$
 \mathbb E e^{\theta M_L}\le e^{C n\theta^2 B_1^2},\qquad |\theta|B_1\le d/2 .
$$
Las dos exponenciales sin descuento son submartingalas en tiempo continuo por Jensen y (L). Doob en todo $[0,L]$ da para la probabilidad de N374, línea 69, el mayorante
$$
 2\exp(C n q^2-qx\sqrt n),\qquad
         q=\min(d/2,x/(2C\sqrt n)).
$$
En la rama saturada $Cnq^2\le qx\sqrt n/2$ y en la otra queda $-x^2/(4C)$ en el exponente. Esto prueba (Oscilación), incluso si $L<b$, y la forma exponencial simple ajustando el prefactor para $x<1$.

**Intento de refutación por inversión.** Invertir una trayectoria como función de posición podría pedir un salto en el reloj de la fila equivocada. Se invierte su lista de cobros. Si se sale de $i$ y se llega a $y$, la primera marca cobrada está en $i$ o $i+1$, la última en $y$, y dos cobros consecutivos difieren en cero o uno. En la imagen $(j,t)\mapsto(-j,-t)$ se realiza la lista invertida desde $-y$, permaneciendo en el primer cobro e ingresando por la marca de destino en cada avance posterior. Se permiten cobros adicionales por permanencia. Se termina en $-i$ o $-i-1$, de modo que el premio corregido disminuye a lo sumo $|z|$. La lista vacía es vertical. Si el último cobro original es el tiempo final variable, en la imagen se empieza un poco antes para incluirlo, con pérdida temporal que tiende a cero. En el borde extremo determinista hay probabilidad cero de una marca en cualquier fila. A horizonte acotado hay sólo finitas marcas relevantes desde una punta fija, por el alcance en su orientación. Los cortes se recuperan por tiempos densos y aproximaciones laterales. El cambio de una fila y los dos destinos cuestan una constante en (Oscilación) ya que $B_1\sqrt n\ge1$. Esto justifica la línea 79.

## 4. Aplicaciones del techo y la oscilación

**[06, líneas 59–90](../prueba/06_velocidad.md).** Con $A$ fijo, $\tau=T/A$, $m$ próximo a $c_0\tau$, se tiene $|m-c_0\tau|\le1$ y $m/\tau\in K$ a partir de cierto índice, pues $w\tau\to\infty$. De (Descuento) y (Ventana) se obtiene
$$
 \begin{aligned}
 \Delta_z&\le U A^{-1/2+\nu}
        +\big[\tau(v(z)-j-(z-r)c_0)\big]^++|z-r|\\
         &\le U A^{-1/2+\nu}+2U+|z-r|.
 \end{aligned}
$$
Como $U\to\infty$, $B_1=CU$ sirve con $C$ independiente de $A$ después de tomar el índice suficientemente grande según $A$. Para el horizonte $2T$ hay $2A$ tramos. A punta fija ya se tiene la cola en escala $\sqrt A\,U$. La ventana se cubre por $O(A)$ de radio $w\tau/100$. La conexión de duración $\tau$ de cada una con una punta fija usa $|\Delta i-c_0\tau|\le w\tau/100+1\le w\tau/32$. El costo adicional al cambiar de precio es $\le2U+\theta(w\tau/100+1)\le C U$. El abanico a precio $r$ cuesta $C U A^{-1/2+\nu}$ con probabilidad al menos $1/2$. Dada la losa original, la prolongación en la losa nueva tiene esa misma probabilidad de éxito. En la ley conjunta se mayoran los excesos prolongados por el supremo a punta fija, con duración $\le2T$. Se absorbe el costo aditivo, se unen las $O(A)$ ventanas y se integra a parámetro menor que el de la cola. Así resultan ambas cotas de (Caja-relativa).

Para el precio no realizado por encima del extremo de velocidad uno se usa $Z_z-Z_r=\theta(\Delta i-\Delta t)$ y el alcance máximo desde una punta, proceso de Poisson de tasa uno por sucesivas esperas en filas nuevas. Al umbral $x\sqrt A U/\theta=xwT/\sqrt A$ la exponencial compensada y la unión en $O(1+T)$ filas dan la línea 88. Se absorbe el prefactor para $x\ge1$, $w$ fijo y $T$ grande según $A$. Esta rama no requiere un equilibrio al precio auxiliar.

**[06, líneas 94–141](../prueba/06_velocidad.md).** En (Tira-relativa), $A=1$ y el momento exponencial a menor parámetro da la integrabilidad uniforme. El tope estrictamente menor que uno en escala $U$ se obtiene por centrado superior en media y segunda norma de la parte negativa, como en línea 102. Usar allí sólo (T) sería insuficiente cuando $U/\sqrt T$ sea pequeño. En (Corte-extremo) los cuatro máximos por losa comparten relojes. Hölder con exponente cuatro preserva $C A$ a un cuarto del parámetro. Pueden restringirse a su losa porque en (Caja-relativa) las prolongaciones sólo sirvieron para probar una cota marginal. La independencia entre losas para una lista fija sí se conserva. El costo de Chernoff es exponencial en $-\sqrt A N\max(\mu,q-1)$, que absorbe el conteo $[C A(q+2)]^N$ eligiendo $A$ primero.

**[08, líneas 64–77](../prueba/08_umbral.md) y [17, línea 42](../prueba/17_contactos.md).** A relojes posteriores fijos la lista de premios hacia un destino tiene soporte viable finito. La suma de respuestas medias en la entrada es $j_z$ por (Masa). Añadir dos perfiles de comparación independientes conjuntamente de esa entrada y de la losa no cambia la identidad al fijarlos también. La ley de la entrada original es ordinaria. No se condiciona al ganador.

**[18, líneas 30–56](../prueba/18_franja.md) y [20, líneas 62–79](../prueba/20_inmovilidad.md).** Para una lista de diámetro $D$, la comparación con la entrada trasladada en $\lfloor c_zs\rfloor$ y la desigualdad de diferencias de máximos acotan $\mathbb E|M_s|$ por $\mathbb E|X_z(s)|+C\sqrt{D+1}$ usando [16, (Difusivo)](../prueba/16_difusivo.md) a ambas épocas. En 18 la lista recortada puede extinguirse. En ese caso se detiene la prueba de subidas. Mientras subsiste, queda dominada desde cada reinicio por la propagación sin recortes y los saltos positivos cuestan a lo sumo $j_z$. La inversión de cobros desvía la trayectoria reflejada en a lo sumo una fila entre cobros y en las puntas, absorbida por el radio adicional. En 20 el diámetro $o(B^2)$ deja costo $o(B)$ y se usa Doob sólo con la primera norma al plazo $T$, sin intercambiar un supremo de tiempos y el límite de (Inmovilidad).

**[27, líneas 93–108](../prueba/27_bernstein.md).** Al umbral absoluto $x$, (T) da $e^{-d\min(x^2/t,x)}$ para el techo del máximo libre. El piso se obtiene por concatenación y (Piso-libre). Para $x\le jt$, $m'=\lfloor\epsilon x^2/t\rfloor$ en la rama $m'\ge2$ permite trozos de duración $\ge1$ y deja exponente $\le(\epsilon\log2-d_1\sqrt{\epsilon/2})x^2/t$. Al pasar a la corriente, $m=\lceil4(t+x)\rceil$ y (Bernstein-máximo) dan la escala requerida porque $x^2/m\gtrsim\min(x^2/t,x)$ para $t\ge1$.

**Otros usos.** [04_caras, líneas 28–63](../prueba/04_caras.md) toma la consecuencia de (T) con prefactor uno para $x>0$ fijo, válida aunque sea pequeño. En [previas, §2](../alternativas/previas.md) la cuarta y la sexta norma de $F=M_L$ se deducen de (L) para ambos signos integrando la cola. La fórmula unilateral rotulada (Techo) sola no las daría. [Escala extrema, línea 133](../alternativas/escala_extrema.md) y [compacto del frente, líneas 134–147](../alternativas/compacto_frente.md) usan la martingala promediada bajo su hipótesis de equilibrio integrable con el flujo correcto. La demostración del §1 necesita sólo esas propiedades. En el último caso el máximo de los módulos de un número finito de martingalas en la filtración común es submartingala y Doob se aplica con la norma del máximo al plazo final.

## 5. Qué preserva el cambio de tiempos de N368

Vuelvo a la notación $a<b$ de filas terminales, en equilibrio ordinario a precio $r$, y a $\lambda$ como producto de ambiente **sin las inserciones**, conteo de la fila $i$ y Lebesgue en $u<0$. Por [09, líneas 51–57](../prueba/09_intercambio.md), $I_{ab}\le m_i^2$ y su positividad fuerza $X_a>0$, $d_b>d_a$. Por [15, (Contacto)](../prueba/15_aristas.md), $\int I_{ab}\mathbf1_{\{m_i+K_i>l\}}\,d\lambda\le Ce^{-d l}$, reduciendo el exponente para absorción del polinomio. Es importante que ese costo se cobra una vez en toda la integral.

A horizonte finito anclo las alturas antes de la unidad más antigua. Cuando $K_i\le l$, cada antecesora se une a $(i,u)$ por a lo sumo $l$ pasos de fila de módulo $\le1$. Está a distancia $\le l$. Para $\varepsilon=1/(l+1)$ se mueven los tiempos desde $u-1$ por el factor $1-\varepsilon$ en las antecesoras de esa unidad. Ningún par de filas iguales o vecinas invierte su orden. Una marca anterior que pudiera ser cruzada por una vecina trasladada también sería antecesora. Las demás inversiones son entre actualizaciones conmutativas. El conjunto de antecesoras se recupera porque los órdenes relevantes se conservan. La operación es inyectiva, preserva el estado en $u$ y su costo de densidad es a lo sumo $(1-\varepsilon)^{-l}\le\mathrm e$ al fijar los conteos. Por la cota de distancia sólo se modifican relojes de la región exigida en N368.

Todas las marcas previas en $i-1,i,i+1$ dejan el hueco de longitud $\varepsilon$ anterior a $u$. Se inserta una en $i$ a tiempo uniforme de ese hueco y otra en $i+1$ en $u$. La primera puede conmutarse hasta inmediatamente antes de la segunda. El costo adicional de integrar ambas épocas es $l+1$. Las dos siguen dentro de la región determinista, que incluye la cara superior $u$. Así el suceso $E_{Q(i,u)}$ fijado por la **restricción de los relojes al exterior** conserva su valor en la configuración de llegada. Si los sucesos están en sigma álgebras completadas se pueden fijar representantes medibles en las restricciones para todas las celdas de la familia numerable. Para la variante de [17, (Perfil-directo)](../prueba/17_contactos.md), el cambio de alturas por las inserciones es acotado por $2l$ y al reanclar e interpolar en [16, (Perfil)](../prueba/16_difusivo.md) se paga a lo sumo $4l/\sqrt n$ en la distancia de perfiles.

**Cuenta de niveles.** En el ambiente de llegada las alturas terminales son $h'_a,h'_b$. El máximo de [09, (Máximo-estricto)](../prueba/09_intercambio.md) sigue los puntajes hasta $a$ que en el corte no admiten hacia $b$ una continuación con diferencia de premios $\ge h'_b-h'_a$. Es creciente al avanzar el corte por prolongación óptima. Ante la segunda marca, en la fila $i$ los dos puntajes ya coinciden con $h'_a,h'_b$ usando esa marca si conviene, por $X_a>0$ y $d_b>d_a$. Ese índice no califica. Tras la segunda marca, el candidato desde $i$ hacia $a$ tiene valor $h'_a-d_a$, mientras que hacia $b$ vale a lo sumo $h'_b-d_b$, luego califica. La fila $i+1$ no califica porque alcanza $h'_b$ o, leída antes de la marca, tiene la misma diferencia de premios futuros. Las demás filas inmediatamente antes de la segunda marca puntúan hacia $a$ a lo sumo $h_a$ de partida, pues la primera inserción sólo cambió la fila $i$ en el corte. El salto llega por tanto al menos a $h'_a-d_a\ge h_a+X_a$. Como $d_a,X_a\le l$, atraviesa al menos $X_a$ niveles enteros en $[h'_a-2l,h'_a]$. Integramos $I_{ab}\le l X_a$.

Se aplica [01, (Inserción)](../prueba/01_modelo.md) a los dos puntos conservando que el primero es la última marca previa de $i$ antes de la segunda. Cada segunda marca real determina así a lo sumo una primera y el nivel atravesado no puede volver a cruzarse en otro salto. Hay a lo sumo $2l+1$ niveles, **en total** para todas las filas y épocas, pues las alturas terminales están en la misma realización de llegada con ancla común. Antes de retirar las restricciones se sustituye la indicadora original por la de $\bigcup_Q E_Q$ evaluada en esa realización. Los tres factores de costo dejan
$$
 \int I_{ab}\mathbf1_{E_{Q(i,u)}}\,d\lambda
       \le \mathrm e\,l(l+1)(2l+1)\,
                 \mathbb P\left(\bigcup_Q E_Q\right)+C e^{-dl}.
$$
El agotamiento temporal usa monotonía de integrales no negativas. No hay factor por número de celdas ni una hipótesis de independencia entre el contacto y su exterior.

La misma prueba da [49, (Niveles-evento)](../prueba/49_masas.md) si un suceso de partida sobre $\{I_{ab}>0,m_i+K_i\le l\}$ implica un único suceso ordinario $A$ en la llegada, para casi toda selección de la primera época. Basta usar $\mathbf1_A$ en la suma final. Un suceso meramente condicionado en la celda marcada no cumpliría por sí solo esa hipótesis.

## 6. Comprobación de las aplicaciones de N368

**Masa excesiva.** Para un índice fijo de [44, líneas 3–14](../prueba/44_datos.md) las celdas semiabiertas determinan una partición medible numerable de $(i,u)$ por $(u,i-cu)$. Si $(i,u)$ está en $C$, $v\in[u-1,u]$ y $|i'-i|\le l+2$, entonces
$$
 \frac{|v-t_C|}{S}\le\frac12+\frac1S,\qquad
 \frac{|i'-cv-x_C|}{R}\le\frac{w}{2}+\frac{l+2+c}{R}.
$$
Para $l$ de cualquier orden polinómico prefijado en $N=\log_2 n$, $S\ge n^{1/4}$ y $R=B_S^2\ge d n^{\theta/2}$ por [22, (Reloj)](../prueba/22_escalas.md). Así la región exigida está dentro de $U_C$ incluso para las celdas que tocan el tiempo cero. La variable $m_C$ de [49, líneas 16–33](../prueba/49_masas.md) se obtiene por integración en el recinto y se puede escoger como función medible del registro exterior ordinario. Luego $A_C=\{m_C>t\}$ satisface la condición exacta de (Exterior-directo).

Poniendo $p=\nu_n(A_{C_j})$ se tiene por Tonelli y la definición de $m_C$
$$
 t\,\mathbb P(\bigcup_C A_C)\le\sum_C\mathbb E[m_C\mathbf1_{A_C}]=M_n p .
$$
La conclusión de §5 con esos mismos $A_C$ implica $M_n p\le C l^3 M_n p/t+C e^{-d l}$. Con $l=\lfloor\alpha t^{1/3}\rfloor\ge2$, $\alpha$ fijo tal que $C\alpha^3\le1/2$, y $M_n\ge j/2\ge1/2$ por (Masas), se obtiene la línea 39 de 49. Aquí $t$ llega hasta cualquier potencia fija de $N$ para $n$ suficientemente grande, con uniformidad local en el precio.

**Fallos de una hija.** El fallo original en [49, líneas 53–94](../prueba/49_masas.md) puede depender del interior. Se usa la variante posterior con $l=k$, $q=2^{-k}$. El suceso común $A$ es que falle alguna prueba reforzada en alguna hija de una madre con $m_C\ge b_0$. Para cada madre la condición sobre su masa es exterior y se conserva por el margen recién comprobado. Su prueba reforzada se lee en $U_C$, y por las [cotas de 24](../prueba/24_tramos.md) a duraciones redondeadas $\le Cq$, en el evento $V\le q^{-\theta/4}$, el error es $O(q^{\theta/2})$ y la oscilación de un enlace $O(q^{3\theta/2})$. Son menores que las tolerancias reforzadas de [45](../prueba/45_sustitucion.md) a $q$ pequeño. En la ley ordinaria la unión cuesta $C_h q^{h-1-2\Theta}M_n/b_0$ por (Hijas) y $\sum_C\mathbb E m_C=M_n$.

La unidad alterada cabe en la losa temporal de la hija por el margen $3qS/2$ desde la celda hasta el borde de la losa, con $qS$ grande. En un camino original los cobros consecutivos se hacen en la misma fila o vecinas, así que al adelantar marcas se conserva su orden. Se puede anticipar el comienzo a lo sumo una unidad, quedándose dentro de la losa. El techo reforzado en radio tres da el habitual en radio dos porque el error es
$$
              v(r)/B+2k_2 c q^{-\theta}/R\le C q^\theta .
$$
La desigualdad usa $qS\ge1$, $B\gtrsim S^\theta$, $R=B^2$. Para el enlace se usa permanencia en la unidad afectada entre dos conexiones de los subintervalos exteriores. El sitio intermedio para la segunda conexión en la lectura inversa queda dentro de radio $1/2+q^{\theta/2}/10+c/R<1$. El costo de premio es a lo sumo $q^{\theta/4}/5+v(r)/B$ y el de oscilación $q^{\theta/2}/5+c/R$. Los cortes laterales excluyen las inserciones de los dos subintervalos conservados. De este modo pasar el refuerzo en la llegada implica pasar ambas pruebas originales. La contraposición autoriza (Niveles-evento). Se recupera $C_{b_0}k^3 2^{-k(h-1-2\Theta)}+Ce^{-dk}$ tras normalizar. El margen también admite $l=\lceil C_p k\rceil$ para cada orden fijo.

**Test exterior de [51, líneas 12–27](../prueba/51_factorizar.md).** En la lista determinista de celdas se toma $l=\lceil N\rceil$. En la celda del ensayo, la unidad modificada queda estrictamente entre los cortes inferior y superior por el margen temporal. El cono desde el presente hasta el superior depende sólo de relojes posteriores. En el inferior las alturas siguen iguales y en el superior no disminuyen, pues se preserva el estado por contracción y las dos inserciones aumentan débilmente las alturas. Por tanto el exceso de radio de un cono o de incremento sin centrar en una fila se conserva en la llegada. Tomar la unión de esos fallos en la lista da el suceso ordinario común, de probabilidad $\le C_p n^{-p}$ para cada $p>0$ por los momentos ordinarios indicados allí. El factor $O(N^3)$ y la cola $Ce^{-dN}$ dejan una exponencial en $N$. Los errores de localización anteriores se pagan por separado.

**Usos complementarios de la variante.** En [continuar, §3](../alternativas/continuar.md), para una madre determinista y un suceso de su exterior, se preserva ese suceso y se puede imponer en la llegada además de la unión de fallos interiores. La probabilidad ordinaria se factoriza por independencia de los relojes de regiones disjuntas. La cola en la masa sin normalizar se cobra por $Ce^{-dl/2}w_C$ a exterior fijo por la propia definición de $w_C$, lo que permite la comparación puntual casi segura al variar el indicador. En [reciente, líneas 88 y 115](../alternativas/reciente.md), descartada la edad pequeña indicada allí, la operación termina antes del corte de entrada de la observación. Las alturas de un mismo anclaje cambian a lo sumo $l$ por contracción del máximo después de las inserciones con $m_i\le l$. Un óptimo original deja así un candidato de déficit a lo sumo $2l$ en la llegada con los mismos relojes de la observación. La existencia de tal candidato con origen exterior es un único suceso ordinario para toda la familia de puntas. Estos usos dependen de la cuenta previa a la retirada de restricciones de §5. La desigualdad para sucesos exteriores por sí sola no permite condicionar libremente en el interior.

## 7. Fuentes y versiones

Huellas SHA-256 calculadas sobre los archivos locales completos. El corte N366 previo a N374 coincide byte a byte con la copia N373 identificada abajo. La inclusión de una fuente de aplicación registra el uso inspeccionado en §§4–6 y no extiende el dictamen a todas sus conclusiones.

| Fuente | Modificación en Santiago (−03) | SHA-256 |
|---|---|---|
| [N017 · 01_modelo](../prueba/01_modelo.md) | 2026-12-14 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| [N018 · 02_apoyo](../prueba/02_apoyo.md) | 2026-12-14 18:35:39 | `17a5597754487839154366b695384d7c5163c20d041ed35a1bdf6c6d89bf6914` |
| [N019 · 03_equilibrio](../prueba/03_equilibrio.md) | 2026-12-14 18:43:54 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| [N374 · 04_listas](../prueba/04_listas.md) | 2026-12-15 06:00:59 | `0689bc59dc62076d1b7b212712f8e073a30f0b0f0535510cb43739edbe864cf4` |
| [N020 · 04_caras](../prueba/04_caras.md) | 2026-12-14 18:43:54 | `7416358187f62448f4a8082bf45cd72c5e6349969970d68748cfa85c671bebeb` |
| [N173 · 06_velocidad](../prueba/06_velocidad.md) | 2026-12-14 23:10:56 | `965f6e6cf985d7514776d2af7f53c957455f964d7be8af33efec848c178861a9` |
| [N033 · 08_umbral](../prueba/08_umbral.md) | 2026-12-14 19:01:49 | `9b95059957277a425ac265e4c5ca046486538a09b0df3f8a8e0d1900ec8fa359` |
| [N036 · 09_intercambio](../prueba/09_intercambio.md) | 2026-12-14 19:04:10 | `e22f03afb8a2c04720e9b05b14263d66b934dfde61a589748eb083ff403178eb` |
| [N058 · 15_aristas](../prueba/15_aristas.md) | 2026-12-14 19:32:24 | `83f93389ec01586be202be1e94de3cba6dbed970474711f2c130f1582b714676` |
| [N055 · 16_difusivo](../prueba/16_difusivo.md) | 2026-12-14 19:30:53 | `035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149` |
| [N368 · 17_contactos](../prueba/17_contactos.md) | 2026-12-15 05:55:55 | `e8d20c948f4d7a67baa0ac094dbd4757cca5ee94173e255b33f4884e312144ef` |
| [N062 · 18_franja](../prueba/18_franja.md) | 2026-12-14 20:38:10 | `f982a5dbf48a4990db9b7932c41b16a29a7cd0d08f0c8de8d462949ffcc2fa1f` |
| [N066 · 20_inmovilidad](../prueba/20_inmovilidad.md) | 2026-12-14 20:42:53 | `66f91f32d30bd314517935d7e616684939586aa220e09c4dc0e4689b02138665` |
| [N068 · 22_escalas](../prueba/22_escalas.md) | 2026-12-14 20:46:50 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| [N071 · 24_tramos](../prueba/24_tramos.md) | 2026-12-14 20:50:43 | `8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a` |
| [N079 · 27_bernstein](../prueba/27_bernstein.md) | 2026-12-14 20:57:47 | `07c7c1335c95de365106d8ba51db3cef6a6fa14880ee295b2138dd02aa5ea60b` |
| [N129 · 44_datos](../prueba/44_datos.md) | 2026-12-14 22:08:29 | `c91e178c0ed9616e529f684cc056022407d3905c5e1a9c9f12fa89366daa4607` |
| [N131 · 45_sustitucion](../prueba/45_sustitucion.md) | 2026-12-14 22:12:13 | `e0e49d39dfbf6225bfeb841b8e96361457dcbf1054512730a22b3dce9be2fe6d` |
| [N199 · 49_masas](../prueba/49_masas.md) | 2026-12-15 00:08:28 | `cdde76311dd53ed211c062c50a3ca3278118e1f70a868d8f5d4877a747e8aa16` |
| [N143 · 51_factorizar](../prueba/51_factorizar.md) | 2026-12-14 22:26:10 | `f89b4836e4b2742a46b23006268fffa1c1f0915b05d5ab1b6e7d0deebc1fd90b` |
| [N373 · 04_listas_v2](../revisadas/04_listas_v2.md) | 2026-12-15 05:55:48 | `097ed0a304ff529fcdbc370acea080a43ad853ea43855ca0e46ee5d08c25db0f` |
| [N043 · previas](../alternativas/previas.md) | 2026-12-14 19:17:37 | `bcc60d014400ef8f65dd2f5cf83ccf0a17511df6aa778bef2c4335e336d880a1` |
| [N201 · continuar](../alternativas/continuar.md) | 2026-12-15 00:19:14 | `607b10837aba39d60bf7f2ee356d5eeec47b9c3082759296db4bcc10953a80d5` |
| [N218 · reciente](../alternativas/reciente.md) | 2026-12-15 00:54:14 | `66c0ee66fc4d732300d86bded91d6a22867f986f97744649aa9ba6513ae91a69` |
| [N259 · escala_extrema](../alternativas/escala_extrema.md) | 2026-12-15 02:09:53 | `e4f6f24350e868b4e5d7df3865291b09a366706496853f671d613b2674d5ae88` |
| [N279 · compacto_frente](../alternativas/compacto_frente.md) | 2026-12-15 02:51:18 | `edef45eb1c13611b77ad2f2e8996f4e07d957ba1b9fa376209c95aaee63cfb6b` |
