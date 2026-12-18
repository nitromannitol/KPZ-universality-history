# Última fila accesible, ley superior y precio cero

Lectura adversarial del frente de Poisson para D07. 15 de diciembre de 2026, Santiago. Corte N251. Las líneas se refieren al archivo del cuadro final.

**Dictamen.** Sobreviven (Extremo), (Frente), (Cola), (Accesibles) y (Minorante) en sus dominios declarados. También sobrevive (Potencia-frente) bajo $r_*<\infty$. No deduzco el signo de $r_*$. En §§5–6 de esta lectura doy una mejora de la comparación de deudas y un criterio finito para cada desigualdad estricta $z<r_*$, que evita calcular los gradientes. El signo requiere todavía una desigualdad estricta verificada.

## 1. Entradas y construcción desde arriba

* N017, líneas 5–22, 26–51 y 55–99. Se cuentan las marcas en $(u,w]$, cobrando en la fila posterior, con $m=k-1$. Para máximos y composiciones se emplea siempre $H=-\infty$ sin acceso. La palabra de $j$ decisiones a destino fijo cuesta como máximo $(2t)^j/j!$ tras la unión. La forma inferior a dirección interior usa bloques de precio dual y un tramo con holgura para completar los avances. La superior para la recta usa la cuerda de la exponencial y la media superaditiva. En la revisión basta esta concentración a precio fijo y la submultiplicatividad para la suma de exponenciales. Ninguna estimación de curvatura uniforme al acercarse a velocidad uno.
* N018, línea 101, N019, líneas 10–28 y 48–67, y N173, líneas 3–9. Uso la ley de corte ordinario de media $r(c)$, con flujo $v(r(c))$, el orden en los mismos relojes del pasado y la descripción convexa del intervalo realizado. Las realizaciones para una sucesión cofinal determinista son compatibles por intersección numerable. La cola negativa exponencial adicional se obtiene de N031, líneas 82–92, en un único precio interior inferior. Ningún paso depende de (CU), de (IB) o de un segundo momento del extremo.

En N251, líneas 35–43, la marca de $i$ reemplaza el valor $x$ por $-1-x^-$ y suma $1+x^+$ al siguiente. Las dos operaciones son crecientes. Se puede pasar de la recta inicial de gradiente $a$ a $+\infty$ en cada cono finito sin enfrentar $\infty-\infty$. Si $F_{i,T}$ es el premio óptimo desde la fila inicial mínima $b_i$, para $a$ suficientemente grande el valor final en $i$ es $-ab_i+F_{i,T}$. El orden de las puntas da $b_{i-1}\le b_i$. Su igualdad deja el gradiente $F_{i-1,T}-F_{i,T}$ y la desigualdad estricta lo hace infinito. Esto fija también el signo en la línea 147.

La brecha de las puntas rápidas usa dos relojes distintos hasta tocar cero, tanto hacia atrás como hacia adelante. Cada nueva espera lee un tramo todavía no explorado. Por reflexión para la caminata simple y mezcla con $\mathrm{Pois}(2T)$ resulta la cota $C d/\sqrt T$ desde distancia $d$. Para $d=1$ y por monotonía en $T$ desaparece el infinito. El límite inferior queda asegurado por un equilibrio fijo del mismo pasado. A partir de cualquier tiempo determinista anterior, las entradas enteras estabilizan una por una en el cono finito que decide un número finito de salidas. Esto prueba la compatibilidad temporal y la estacionariedad del límite, sin pedir una simultaneidad sobre precios no numerables.

En las líneas 45–62, la compensación se hace a $a$ finito. Se usa $\mathbb E X_i^a=a$ y $\mathbb E D_t=t$. La parte negativa está acotada incluso por el número de marcas propias cuando $a\ge0$, y $0\le W_t(a)-aD_t\downarrow F_t$ está acotado por $M_t$. De allí (Última) y la convergencia de las medias a $b=1+\mathbb E U_0^-$. Al concatenar, la fila de ingreso en cada nueva losa está determinada por las losas ya leídas. Los premios de bloque son independientes por traslación y tienen la misma ley. La cota inferior en probabilidad, la no negatividad y la convergencia de medias dan $L^1$. Resulta $b\le\beta$. A su vez, $v(a)-a$ decrece y está acotada inferiormente por uno. La desigualdad de la línea 60 con $r(c)\ge r(1/2)$ para $c\ge 1/2$ da $G(1-)=\beta$.

## 2. Del ensayo en una celda al frente

En las líneas 64–82 el límite de (Celda) es $l\to\infty$ con $A,\epsilon$ fijos. Los barridos de duración $w$ cuestan $O_A(l e^{-d_A l})$ por Poisson. La punta $Z$ depende del ensayo. El costo de prolongar se integra **sin condicionar en su éxito**, usando $\mathbb E|Z-y|\le \sqrt{L+2w}+|L+2w-y|\le C_A l$ y la independencia de la nueva losa. La coalescencia certifica la igualdad del extremo de los dos problemas de maximización. Se pueden entonces concatenar un camino de la celda y un óptimo de la última losa. A $K$ fijo, la diferencia de los dos premios dividida por $L$ tiende a $b$ en probabilidad por sus límites marginales y $w/L\to0$. Sólo al final se envía $K\to\infty$. Se evita así exigir una tasa a la ley de grandes números.

Las líneas 86–121 controlan listas deterministas de celdas. El extremo derecho, aunque sea del borde de la celda, domina las posiciones por orden de las trayectorias más rápidas. Si $P\sim\mathrm{Pois}(L)$, entonces
$$
 \mathbb E e^{1+(P-L)^+/l}\le \mathrm e\{1+\exp[L(e^{1/l}-1-1/l)]\}.
$$
Para $qN\le V<(q+1)N$ hay a lo sumo $2^N\binom{(q+2)N}{N}$ listas. El final impone $V\le2\sum B_{j,k_j}+N+2$. La unión de la línea 100, sumable al tomar $q\ge Q$ grande, controla todas las listas realizables. Para las restantes, sólo $QN/A$ tramos pueden tener salto mayor que $A$ en módulo. Una variación menor o igual a $A$ coloca el final en la ventana $A+1$ por el redondeo del inicio.

El máximo sobre $l+1$ inicios admite la cola de la línea 106 al aumentar $C_0$ una vez. Para $\lambda$ fijo, integrar con $dL>2\lambda$ y aplicar Cauchy–Schwarz al indicador de fallo da $\mathbb E e^{\lambda Z_{j,k}}\to1$. Sólo se independizan losas de una lista fija, jamás la lista elegida por el óptimo. Se fijan $Q,A,\lambda$, después $l$ y $c\in[1-1/l,1)$, luego se hace crecer $N$. La semilla de N017 a destino trasladado tiene la ley requerida para ese desplazamiento. Al dejar $c\uparrow1$ se concluye $b=\beta$.

**Orientación directa, línea 123.** Hay un atajo para justificar además la integrabilidad a tiempos chicos. Toda trayectoria con al menos $j$ premios tiene un prefijo con exactamente $j$, que termina a distancia $\le j$ y se prolonga verticalmente hasta el tiempo final. La unión en esos destinos y (Palabras) dan
$$
 \mathbb P(M_t^{\to}\ge j)\le (j+1)(2t)^j/j!.
$$
Por tanto $\mathbb E M_t^{\to}=O(t)$ también cuando $t\downarrow0$. La composición de los alcances directos y la independencia de nuevas losas dan la existencia de $b'$ por superaditividad y bloques. Los ensayos y las listas dan $b'\ge\beta$. Para $b'\le\beta$ se acota el premio más $a$ veces el desplazamiento mediante la recta a precio $a$ con el destino correspondiente, uniendo por los destinos hasta $2t$ y cobrando la excepción de Poisson. El desplazamiento dividido por $t$ converge a uno. Esta comparación no identifica en ley los dos premios a duración finita.

En las líneas 125–135, $V\le U$ y $\mathbb E V^-=\mathbb E U^-$ por dominación y las identidades de flujo. En caso de extremo finito se usa aquí la afinidad de $v$ a la derecha. Si hubiese estricta desigualdad, se fijarían valores enteros con $U_i>V_i\ge0$ y ambos gradientes vecinos también fijos. Se hace sonar $i+1$ hasta acumular deuda superior a $1+U_i$, congelando $i-1,i$, y luego se hace sonar $i$ una vez. Las deudas finales son distintas con probabilidad positiva, en contradicción con su igualdad estacionaria. De esto, $V=U$ y $\mathbb E U_0=r_*$ en sentido extendido. La ergodicidad espacial del extremo es la del factor de los relojes. Toda ley invariante de primer momento finito está dominada coordenada a coordenada por comparación con la entrada superior en cada tiempo anterior.

## 3. Desvíos y ventana simultánea

En las líneas 137–162 basta un bloque fijo de media mayor que $\beta-\epsilon/2$ por unidad de duración. Se absorbe el resto acotado y se aplica Chernoff a la cola inferior. Para la superior se toma $a$ fijo con $v(a)-a\le\beta+\epsilon/3$ y se usan $W_t(a)$ y el alcance de Poisson sin exigir independencia entre ambos. En el sentido directo se paga además la unión sobre destinos. Si $U_i^s$ es finito y excede $x\ge s/K$, una de las dos últimas filas se desvía de $\beta s$ más de $s/(2K)$. La unión se hace antes de condicionar en la coincidencia de las filas iniciales. El evento de infinito cuesta $C/\sqrt s$, con $C$ independiente de $K$. Para el límite $U$ tomando $s=Kx$, se tiene $\limsup_{x\to\infty}\sqrt x\,\mathbb P(U_i>x)\le C/\sqrt K$ para todo $K$. Esto da los momentos positivos de orden $p<1/2$. El extremo $p=1/2$ queda fuera de esta deducción.

En las líneas 164–180 la prolongación exterior de ambos tiempos cuesta a lo sumo dos unidades de duración. Con el alcance acotado por $2T$ sólo se unen $O_A((1+T)^4)$ consultas enteras. El término $z\delta$ del exceso se paga después de fijar $z\ge0$. Para la cota inferior, las desviaciones de los dos desplazamientos suman a lo sumo $\delta dT$ con el costo exponencial indicado. Como $dT\le l$, la posición de la nueva punta queda a distancia a lo sumo $(1-2\delta)l$ de la original. El punto esencial es que esa punta es **la posición del camino más rápido original a la hora intermedia**. El óptimo que llega allí aprovecha la continuación rápida al destino último, frenando en $i+m$ y permaneciendo después. Esto es válido también cuando el tiempo de observación es una marca. La cota se aplica sin condicionar por acceso.

La cola de $M_t^{\to}$ anterior da integrabilidad uniforme para todas las potencias finitas de $H^+/t$ a $t\ge1$. El fallo corresponde a valor cero. Los desplazamientos $t+x\sqrt t+o(\sqrt t)$ para el mismo origen comparten el mismo alcance de Poisson y por ello el mismo normal límite. El primer acceso directo es suma de $m$ exponenciales independientes de tasa uno. Se puede evaluar la ventana simultánea con horizonte $2m$ y $d=1/4$ en ese tiempo aleatorio, salvo error exponencial.

## 4. Minorante, evaluación y fallo del recorte puntual

En las líneas 184–214, las tres filas aportan un Poisson de media $3s=n$ con letras uniformes. La palabra $1^{M+1}0$ cuesta $e^{-n}s^n/n!$. Cada marca propia incrementa la deuda en uno, incluso partiendo del infinito. Tras las $M+1$ marcas en uno las deudas alta y baja satisfacen $d_{\rm baja}\ge d_{\rm alta}\ge M+1$. Aplicar a ambas $d\mapsto(d-1-x^+)^+$ con sus respectivos envíos deja diferencia al menos $D$ de la línea 192. La conservación del orden fuera del ensayo permite usar las dos medias **incondicionales** al final. El error en probabilidad aprovecha que una diferencia estricta de deudas enteras vale al menos uno. Los límites del minorante se toman primero en $T$ a $M$ fijo y luego en $M$.

En las líneas 218–230 la submultiplicatividad de N017, líneas 85–89, funciona a todo $\theta>0$ fijo por los momentos exponenciales a duración fija. Jensen y el límite de las medias en múltiplos enteros de $u$ dan $B(u,a,\theta)\ge v(a)-a-1$. A $a$ fijo y $u\to\infty$, el parámetro efectivo para (Recta) es $(1+a)u^{-1/2}\le1$ eventualmente. El corte lineal y (Palabras) dejan $O_a(\log(2+u)/\sqrt u)$ de exceso. Se obtiene así $q=\inf B$.

El resto de la suma de exponenciales para $m>R$ está dominado por la serie de la línea 228 porque $m\le D_u\le M_u$ en cada alternativa accesible. Para computar las deudas en el recorte puede asignarse cero al evento de que la exploración rápida salga del recinto. El error es a lo sumo $\sqrt{(T+T^2)\mathbb P(\text{salida})}$ por las marcas propias. El mismo principio permite cortar el número de letras, usando para la suma exponencial el momento exponencial de orden doble. Con tiempos y precios racionales, estas estimaciones y la suma finita de palabras admiten intervalos de error racional tan pequeños como se quiera.

La palabra de la línea 325 efectivamente deja $U_0^T=1$. Con el prefijo adicional la entrada de las dos filas es $(-1,-3)$ y el sufijo produce sucesivamente $(-2,-2),(-2,-3),(-3,-2),(-4,-1)$. Que un gradiente sea finito a edad $T$ no asegura que haya estabilizado. La cota sobre la probabilidad del infinito por sí sola no permite el reemplazo descartado en las líneas 315–327.

## 5. Mejora por el balance de las deudas

Se puede evitar esperar la marca final de la palabra. En el mismo corte acoplado escribo $d_i^T=(U_i^T)^-$, $p_i^T=(U_i^T)^+$ y $d_i,p_i$ para el límite. Defino
$$
  \Delta_k(T)=\mathbb P(U_0^T\ge k)-\mathbb P(U_0\ge k),\qquad
  w_k(T)=3^{-k-1}\mathbb P(\mathrm{Pois}(3T)\ge k+1).
$$
Entonces para $T>0$
$$
 \boxed{\displaystyle
 \sum_{k\ge1}w_k(T)\Delta_k(T)
 \le q-q_T-q'_T\le q-q_T.}
 \tag{Balance}
$$
En efecto, la deuda en uno sube una unidad en una marca propia y baja $\min(d_1,1+p_0)$ en una de cero. Por compensación,
$$
 q'_T=1-\mathbb E\min(d_1^T,1+p_0^T),\qquad
 \mathbb E\min(d_1,1+p_0)=1.
$$
Para la primera identidad se evoluciona desde todo infinito a tiempo cero y se lee a edad $T$. La esperanza de la disminución es continua en el tiempo por ausencia de marcas deterministas, evolución local y dominación por el conteo propio en cada horizonte acotado. Para la segunda basta estacionariedad con deuda integrable. No se exige integrabilidad del envío. Por monotonía $q'_T\ge0$. En el acoplamiento, la ganancia de la mayor oferta con la misma deuda es
$$
 \begin{aligned}
 L_T&=\mathbb E[\min(d_1^T,1+p_0^T)-\min(d_1^T,1+p_0)]\\
 &=\mathbb E[\min(d_1,1+p_0)-\min(d_1^T,1+p_0)]-q'_T
 \le q-q_T-q'_T.
 \end{aligned}
$$
La capa $k$ de $L_T$ es la probabilidad de $d_1^T\ge k+1$ y $p_0^T\ge k>p_0$. En $(-T,0]$ considérese el sufijo de las últimas $k+1$ marcas de las filas $-1,0,1$ y pídase que sean todas de uno. Si la primera de ellas está a distancia $u$ del corte, justo antes de ella se tiene una copia del acoplamiento a edad $T-u$. El sufijo congela el valor en cero y garantiza $d_1^T\ge k+1$. Para precisar la independencia se integra en la primera marca por inserción en la fila uno. Después de ella se piden exactamente $k$ marcas en uno y ninguna en las otras dos filas, sin restricciones antes. La capa vale entonces al menos
$$
 \int_0^T e^{-3u}\frac{u^k}{k!}\Delta_k(T-u)\,du
 \ \ge\ \Delta_k(T)w_k(T).
$$
El último paso usa que $\Delta_k$ decrece y la expresión de la cola de Poisson. Al sumar se obtiene (Balance).

Como los pesos decrecen en $k$, se deduce el minorante adicional
$$
 r_*\ \ge\
 \mathbb E(p_0^T\wedge M)-q-
 \frac{q-q_T-q'_T}{w_M(T)} .
$$
El dato $q'_T$ se evalúa con la misma cota de truncamiento de las deudas, o se lo puede omitir. Para $T$ grande a $M$ fijo el peso tiende a $3^{-M-1}$, mayor que $p_M$ de N251. El numerador también cambia, de modo que conviene conservar la mejor de ambas cotas a cada pareja finita. El costo sigue siendo exponencial en $M$.

## 6. Otro certificado finito para el signo

Por N173, línea 9, y la convexidad de $v$, para cualquier precio finito $z$
$$
 z<r_*\quad\Longleftrightarrow\quad v(z)-z>\beta.
$$
En efecto $v(z)-z$ es no creciente. Alcanzar su ínfimo la haría constante a la derecha y daría subderivada uno, excluida en el interior. Si $r_*$ es finito, la afinidad a su derecha y la continuidad incluyen la igualdad en $r_*$.

Por N017, líneas 26–31, y el cálculo de $B$ de N251, para $z$ racional esto equivale a la existencia de **cuatro enteros** $t,a,h\ge1$, $R\ge1$, con la siguiente prueba finita. Primero se busca la separación
$$
 \frac{\mathbb E W_t(z)}{t}
    > z+1+B(h^2,a,1/h).
 \tag{Comparación}
$$
Basta recorrer tiempos enteros por la convergencia en media de la recta. En el otro miembro se toma $h\to\infty$ primero a $a$ entero fijo y luego $a\to\infty$. Si hay margen estricto para los límites hay una terna que lo conserva. Recíprocamente una separación así implica $z<r_*$. Para hacerla finita se truncan los dos cálculos en desplazamiento y en número total de letras. Se puede usar un único parámetro $R$ con radio $R$ y tope $R^2$ de letras, pues a duración fija el conteo del recinto es Poisson de media $O(R)$. Se redondea hacia abajo la media de la izquierda y hacia arriba el término derecho, con precisión aritmética adicional $1/R$ en cada valor. La suma omitida se controla como en §4 y la altura omitida por $0\le W_t(z)\le(1+|z|)M_t$. Al crecer $R$ ambos márgenes de error desaparecen. Así se puede enumerar la parte racional estrictamente inferior a $r_*$, sin pedir tasa de aproximación del estado superior.

En particular, un test positivo con $z=0$ resolvería D07. No he verificado una cuádrupla que lo cumpla. Un fallo para cualquier colección finita de cuádruplas tampoco demuestra $r_*\le0$. Sigue vigente la condición de N016, líneas 70–84, para el plano en la dirección crítica interior.

## 7. Tasa condicional de N251

**Travesía, líneas 243–266.** La condición $r_*<\infty$ permite elegir un precio $a\ge0$ fijo con $v(a)=a+\beta$. En el caso $r_*\le0$ sirve $a=0$. A un inicio fijo, (Recta) con centro superior $Lv(a)$ da el exponente $-d_a\min(u^2/L,u)$ sin prefactor creciente en $L$. La unión en $l+1$ inicios se integra a escala $B_L=\sqrt{L\log(\mathrm e+L)}$ uniformemente para $l$ grande. Chernoff a lista fija y unión sobre $C_Q^N$ listas justifican el presupuesto $C_2NB_L$.

A $l$ fijo, $cNL=(l^2-l)N$ es entero y la forma inferior a $c=1-1/l$ da un exceso total al menos $-C_3Nl$ porque $G(c)\ge\beta+r(1/2)/l$. Quedan a lo sumo $N/4$ saltos grandes y $N/4$ pérdidas grandes. En las losas restantes el desplazamiento difiere de $L$ en a lo sumo $(4Q+1)l$, y se absorbe el término de precio en $C_1B_L$. La ventana se puede tomar con $A=\lceil4Q+2\rceil$. La unión por listas y subconjuntos de losas cuesta a lo sumo $(2C_Q\sqrt{p_l})^N$. Como a $l$ fijo la existencia del buen camino tiene probabilidad tendiente a uno, se obtiene $p_l\ge(2C_Q)^{-2}$. No aparece ninguna uniformidad de la ley de la semilla en el borde.

**Récord y contradicción, líneas 268–313.** La negación de toda potencia da casi máximos crecientes de $A(t)/t^{1-1/n}$ con cociente al menos $n-1$. Se pueden imponer horizontes crecientes y error relativo $1/n$ por acotación en compactos. De allí $A(T)/B_T\to\infty$ y la cota de récord para todo $1\le s\le T$. Si $s/T\to\alpha>0$, usar la subaditividad en $T=s+(T-s)$ y la cota superior en el resto da $A(s)/A(T)\to\alpha$, incluso si $T-s<1$ por $A(u)\le\beta u$.

La independencia de las dos mitades en la concatenación es esencial. Con $R$ como en la línea 280, la saturación de $\mathbb E R^2\le4A(s/2)^2$ fuerza $\mathbb E D(s/2)/A(s/2)\to1$ por no negatividad. De ahí $R/A(s)\to1$ en $L^2$, y $(R-D(s))^2\le R^2-D(s)^2$ transfiere la concentración a $D(s)$. Con $K$ ya fijo según $p,A$, la discretización en $l$ cuesta $O_{K,A}(\sqrt T)$, y $B_L+w=o(A(T))$. Sobre un evento de probabilidad al menos $p/2$ la desigualdad de la línea 302 forzaría en el límite $1\le K/(K+1)$. Basta convergencia marginal en probabilidad a constantes. La contradicción prueba la potencia, y la identidad integral de (Última) da la tasa de $q-q_t$ por monotonía. Finalmente $M=\lfloor b\log T\rfloor$ con $b\log(3\mathrm e)<\gamma$ da el error de potencia en la parte de las deudas y la hipótesis de primer momento finito da $\mathbb P(U_0\ge M)=o(1/M)$. Todo este apartado es condicional. No determina si se alcanza la recta a precio cero.

## 8. Cortes comprobados

Fechas de modificación en Santiago según la tabla de versiones. SHA-256 contrastados directamente con los archivos. Revisión del 15 de diciembre de 2026, 01:48, UTC−3.

| Archivo | Fecha y huso | SHA-256 |
|---|---|---|
| [N016](../OTROS_DATOS.md) | 2026-12-14 18:28:59-03:00 | `95ff93862f95c0bb575715e0d5f4ae114348a3c4e44f1617dfe08d70f88aca7a` |
| [N017](../prueba/01_modelo.md) | 2026-12-14 18:43:33-03:00 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| [N018](../prueba/02_apoyo.md) | 2026-12-14 18:35:39-03:00 | `17a5597754487839154366b695384d7c5163c20d041ed35a1bdf6c6d89bf6914` |
| [N019](../prueba/03_equilibrio.md) | 2026-12-14 18:43:54-03:00 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| [N031](../prueba/07_encaje.md) | 2026-12-14 18:56:41-03:00 | `2bdf74abb1464766710f23e4d84746b4193f247d2a4529e364872ca897645854` |
| [N173](../prueba/06_velocidad.md) | 2026-12-14 23:10:56-03:00 | `965f6e6cf985d7514776d2af7f53c957455f964d7be8af33efec848c178861a9` |
| [N251](../alternativas/critica_colas.md) | 2026-12-15 01:37:38-03:00 | `525b9b25b9283aa3a10a59b898e6a2afeb500c1b231b0a5bf4531a6fb787bd49` |
