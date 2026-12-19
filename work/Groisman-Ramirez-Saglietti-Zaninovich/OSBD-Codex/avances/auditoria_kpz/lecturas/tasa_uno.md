# Borrado en la pared a tasa uno y premios desde orígenes vecinos

Lectura independiente de N256 para D07. Santiago, 15 de diciembre de 2026. Los números de línea sin prefijo pertenecen a N256.

**Dictamen.** Se sostienen (Punta), (Franja-punta) y (Fuga) para la ley y el acoplamiento declarados. También se sostiene (No-integrable) si $r_*<\infty$. El argumento no presupone (CU) ni curvatura en el borde. En §§4–8 construyo el dual de la pared y pruebo (No-integrable) **sin hipótesis sobre el precio extremo**. Esta mejora se refiere a la integral de las medias. La fuga casi segura para $U$ de primer momento positivo infinito no se deduce de ella. No obtuve el signo de $r_*$.

## 1. Corte ordinario y balance de masa

N017, líneas 5–22 y 65–69, fija la composición por premios, las permanencias y la marca inversa. Uso $H=-\infty$ sin acceso y cuento las marcas de $(u,w]$ en la fila posterior. N019, líneas 10–28 y 48–67, da el flujo y los acoplamientos de las leyes interiores. Para el extremo, N251, líneas 125–135, da la realización como función del pasado y, **si se supone** $r_*<\infty$, la densidad determinista y el primer momento absoluto. En el resto del argumento de N256 basta la hipótesis abstracta de la línea 7.

En la pared, N255, líneas 7–17 y 43–53, congelamos la fila $C_u$ hasta el salto siguiente y conservamos los relojes físicos independientes de todas las filas por encima de ella. Al saltar, la marca en la nueva fila de borde cambia la altura respecto del borde anterior en $d(x_1)=1+x_1^-$. El primer gradiente desaparece tras enviar $f(x_1)=1+x_1^+$ al segundo. Con dos entradas acopladas $x'\ge x$, una transferencia ordinaria conserva la suma del exceso y un descarte la reduce en $d(x_1)-d(x'_1)$ por $f(x)=x+d(x)$. El alcance desde un sitio en tiempo finito y la cantidad finita de descartes aseguran que el exceso inicial localizado sólo viva en un conjunto finito a cada horizonte.

En las líneas 24–30, subir exclusivamente la altura de cero en $P$ altera el primer gradiente en $P$. Por composición, el nuevo valor de la pared es $\max(Z_t,Z_t^\circ+P)$. Al restarle el anterior aparece $(P-D_t)^+$, que por telescopado coincide con la masa superviviente $P-E_t^1$. En la comparación con semilla, sus gradientes se obtienen por límite desde arriba en cada cono finito. Así el orden en las dos sumas de $d$ da $D_t\uparrow D_\infty$, partiendo de cero. La identidad de respuesta vale simultáneamente en el tamaño $P\ge0$ aun cuando se lo elija después de ver la realización.

**Verificación del corte en (Punta), líneas 32–46.** A tiempo final determinista, se inspeccionan sucesivamente filas distintas hacia el pasado desde $a$. En cada fila la espera hasta el próximo salto es exponencial fresca de tasa uno. La última espera se censura al alcanzar el tiempo inicial. Lo conocido en cada fila es la ausencia de marcas en el intervalo en que fue borde y la marca de salida hacia el pasado, si la hubo. La porción anterior a esa marca está libre y es independiente de las demás porciones libres dado el recorrido. En sentido físico, las marcas de salida se convierten en las de llegada del borde, y los tramos libres son precisamente los que estuvieron por encima de él. No queda ningún sesgo de inspección en dichos tramos. La reflexión temporal de los instantes de salto en la duración fija y la traslación en $-B^a(t)$ dan el reloj de descartes de tasa uno y los relojes interiores requeridos.

El índice $B^a(t)$ se obtuvo sólo de los relojes de la duración observada. La entrada ordinaria independiente, trasladada por ese índice, conserva su ley por invariancia espacial. Reanclar las alturas no altera la diferencia de máximos. La operación inversa $R_{B^a(t)}$ equivale a incrementar únicamente esa altura inicial en $f(\xi_{B^a(t)})$. Por tanto se obtiene exactamente $\mathbb E p_{B^a(t)}(A^a(t))=\mathbb E(P-D_t)^+$ y también $Z_t^\circ\stackrel{\rm ley}=F_t$. Es indispensable mantener la dependencia de $P$ respecto del perfil y usar sólo una igualdad en ley por duración al volver a la recta.

## 2. Las dos martingalas

La prueba de N029, líneas 5–34, usa para (Masa) que con lista fija la esperanza del máximo evolucionado aumenta en $jt$ sin reanclar, por la corriente media en cero y estacionariedad de los gradientes. Sólo las filas del soporte lo modifican directamente, cada incremento es no negativo y está acotado por el envío de la propia fila. La compensación da $\sum_i p_i(A)=j$, con $p_i=0$ fuera del soporte. No hay suma de alturas sin primer momento.

De aquí las líneas 57–71. El inicial es $V(A^a(0))=-ra$. En la filtración retrógrada común, $M^a$ se escribe como integral de los $p_i$ de la lista inmediatamente anterior a la marca contra los relojes compensados. El soporte es finito a horizonte fijo y la suma de cuadrados está acotada por $j^2$. En la diferencia de dos integrales sólo se suman cuadrados de **diferencias** por usar el mismo reloj en cada fila. La cuerda de $e^{\theta x}-1-\theta x$ en $[0,j]$ vale para ambos signos. Con $\theta=\pm t^{-1/2}$ se obtiene incluso un momento exponencial uniforme del módulo normalizado para $t\ge1$ y $j$ acotado.

Para $n=a'>0$, $M^0(t)-M^n(t)$ es la esperanza, condicionada por los relojes, de $h_0(t)-h_n(t)-rn$ con la misma entrada. Por invariancia a ese tiempo su primera norma es a lo sumo $\mathbb E|\sum_{i=1}^n(\xi_i-r)|=o(n)$. La ley ergódica en primera norma sigue de truncar los sumandos y de la densidad determinista. Con $n=\lceil R\sqrt t\rceil$, primero se fija $R$ y se interpola mediante la cuarta norma. Así $t^{-1}\mathbb E(M^0-M^n)^2\to0$. Si las dos puntas están separadas en el orden correcto por más de $L\sqrt t$, el segundo integrando se anula en toda la franja del primero. La excepción exige uno de dos desvíos de tamaño $(R-L)\sqrt t/2$ en conteos Poisson de media $u\le t$. La unión cuesta a lo sumo $8/(R-L)^2$ sin independencia. La isometría y luego $R\to\infty$ dan (Franja-punta).

Para $L=0$ se puede conservar una desigualdad finita. Escribamos $S_n=\sum_{i=1}^n(\xi_i-r)$, $e(t)=\mathbb E(P-D_t)^+$. Para $t\ge1$ y entero $n\ge1$, por Jensen, monotonía, isometría, interpolación y Chernoff en las dos puntas,
$$
 e(t)^2\ \le\
 C_j\left(\frac{\mathbb E|S_n|}{\sqrt t}\right)^{2/3}
 + 2j^2\exp\{-c\min(n^2/t,n)\}.
 \tag{Dos-puntas}
$$
En efecto $\|X\|_2^2\le\|X\|_1^{2/3}\|X\|_4^{4/3}$ para $X=(M^0-M^n)/\sqrt t$, y la excepción de orden de las puntas exige un desvío de al menos $n/2$. Esta desigualdad no contiene una tasa implícita de ergodicidad para el extremo.

En las líneas 89 y 102, la convergencia de los promedios espaciales centrados en primera norma es uniforme en un compacto ordenado. Para dos precios la distancia entre promedios centrados en primera norma es a lo sumo dos veces la distancia de precios por orden y diferencia de medias. Una red finita basta, también al agregar $U$ si tiene primer momento. El flujo queda acotado. El valor $e(t)$ decrece con $t$ y su cuadrado está acotado por el promedio temporal de la energía en la punta. Por tanto el residuo de la inserción verdadera converge a cero en media y casi seguramente. Para gradientes enteros esto implica extinción en tiempo finito.

## 3. Toda cantidad y condición de divergencia

La construcción de las líneas 94–102 es válida incluso si el suceso $D_\infty\le m$ usa todo el futuro de la pared. Se fija una realización de un corte ordinario mediante una unidad de evolución anterior y se conservan independientes los relojes posteriores. Al crecer $l$, el control inferior del gradiente en cero y la ausencia de marcas en las filas $-1,0$ durante la última $1/l$ de esa unidad se cumplen eventualmente casi seguramente. Se elige un $l$ determinista de intersección positiva. Insertar un número fijo de puntos uniformes en el tramo de la fila $-1$ produce una ley absolutamente continua respecto de la original. Para un intervalo de longitud $b$ e inserción de $k$ puntos la densidad es $(N)_k/b^k$, con factorial descendente del conteo final. La misma conclusión vale al restringir la ley de partida a un suceso de probabilidad positiva. En la intersección elegida no hay envíos antiguos de $-1$ que puedan reducirse ni marcas de cero que propaguen el cambio a la derecha. El gradiente omitido aumenta al menos $l+m+1$ y el déficit no cambia. Esto contradice la extinción de $P$ en la ley original.

Se obtiene (Fuga) y, por la identidad de respuesta, extinción simultánea para todos los tamaños finitos. La comparación de $D_t$ en precio es decreciente ya que, con la misma ancla, las alturas iniciales a la derecha decrecen al aumentar el precio. N255, líneas 89–96, conserva la ley del semieje a tasa uno por compensación en cilindros e iteración local. Por tanto $\mathbb E Z_t=bt$. Para $U$ de primer momento, (Última) de N251 implica
$$
 \mathbb E D_t=\int_0^t(q-q_u)\,du\ \uparrow\ \infty.
$$
En particular **si se demostrara** $\int_0^\infty(q-q_u)\,du<\infty$, resultaría $r_*=+\infty$. La tasa condicional de N251, líneas 232–313, con exponente menor que $1/2$, no da esa integrabilidad. La divergencia de la integral tampoco bastaría para deducir primer momento finito. En §8 se obtiene la divergencia en ambos casos.

## 4. Una ventaja finita desde cada origen fijo

Para una tasa $0<\alpha\le1$ escribo $C_t$ para el contador de pared y pongo $G(1)=\beta$, $r(1)=r_*$ en sentido extendido. En el mismo ambiente físico de N255 para todas las duraciones, denoto por $A_k(t)$ el premio desde la fila inicial $k\ge0$ hasta la pared en $t$, con valor $-\infty$ si $k>C_t$. Así $A_0(t)=Z_t^\circ$. Escribo
$$
 B_k(t)=A_k(t)-A_0(t),\qquad B_0(t)=0.
$$
Esta $B$ es una diferencia de premios y se distingue del índice $B^a$ de N256.

**Proposición.** Para cada $k$, $B_k(t)$ crece en sentido débil y se estabiliza en un entero finito $B_k$ casi seguramente.

En efecto, para $s<t$ con $C_s\ge k$, un óptimo desde $k$ al borde en $s$ se encuentra con un óptimo desde cero al borde en $t$ a más tardar en $s$, pues éste ya está a la altura del borde o más adelante en $s$. Intercambiar las colas da $B_k(t)\ge B_k(s)$. Si el encuentro es en una marca, se atribuye al tramo que termina allí.

Para la cota superior, sigamos las posiciones máximas accesibles $Y_0(u),Y_k(u)$ desde los dos sitios. En cada caso se avanza a la primera marca ordinaria de la fila siguiente o en el salto de pared si se está en el borde. Hasta que se tocan, las marcas ordinarias que las hacen avanzar son de filas distintas y tasa uno cada una. Los saltos adicionales de la pared sólo pueden reducir la brecha, cuando $Y_0=C$. Esta descripción en la filtración física usa incrementos futuros frescos en cada fila. Se puede realizar la brecha hasta el primer cero con dos relojes de tasa uno para los movimientos ordinarios y el de la pared para los descensos adicionales. Comparando con la caminata sin estos últimos, el tiempo de encuentro $\tau$ satisface $\mathbb P(\tau>u)\le Ck/\sqrt u$ para $u\ge1$, por la reflexión de N251, línea 43.

A tiempo $\tau$ todos los sitios viables desde $k$ están entre $C_\tau$ y $Y_0(\tau)$. Cada uno es viable desde cero. Para alcanzar una fila en ese intervalo se sigue la punta rápida hasta ella y luego se permanece, pues la pared nunca la sobrepasa antes de $\tau$. Así un prefijo desde $k$ hasta $\tau$ puede sustituirse por uno desde cero al mismo sitio, pagando a lo sumo el máximo premio desde $k$ hasta $\tau$. Este máximo es finito casi seguramente por la finitud del horizonte aleatorio, del alcance y del número de saltos añadidos en todo intervalo acotado. La cota vale para cualquier continuación. La monotonía e integralidad dan estabilización después de que el borde alcance $k$.

**Aplicación.** Para alturas iniciales finitas $h_k$, $h_0=0$, en la misma pared
$$
 D_t=\max_{0\le k\le C_t}\{h_k+B_k(t)\},\qquad
 D_\infty=\sup_{k\ge0}(h_k+B_k).
 \tag{Orígenes}
$$
En (Fuga) todos los orígenes ganadores tienden por tanto a infinito casi seguramente. Cada conjunto inicial finito aporta una cantidad acotada a todas las duraciones. Esto precisa la extinción sin dar una tasa de alejamiento.

## 5. Pendiente de los premios relativos

Se tiene casi seguramente
$$
 \lim_{k\to\infty}\frac{B_k}{k}=r(\alpha)\quad(0<\alpha<1),\qquad
 \liminf_{k\to\infty}\frac{B_k}{k}\ge r_*\quad(\alpha=1).
 \tag{Pendiente}
$$
La segunda cota incluye el caso extendido.

**Cota inferior común.** Fijemos $0<c<\alpha$, $t_k=k/(\alpha-c)$. Para $\epsilon>0$ suficientemente pequeño la recta de $(k,0)$ a $(C_{t_k},(1-\epsilon)t_k)$ tiene velocidad tendiente a $c/(1-\epsilon)\in(0,1)$ y queda sobre la pared con holgura lineal. En efecto, en los extremos las separaciones respecto de la línea $\alpha u$ son $(\alpha-c)t_k$ y $\alpha\epsilon t_k+o(t_k)$. Los desvíos lineales del reloj de la pared son exponencialmente improbables por malla entera y Chernoff. Dividimos la recta en un número fijo de tramos tan grande que los rectángulos de cada tramo queden estrictamente sobre la pared, redondeando las filas intermedias. Condicionalmente al reloj de la pared, (Forma) de N017, líneas 41–51, da la cota inferior en cada tramo para cualquier tolerancia fija, con error exponencial por compacidad local. Se prolonga por permanencia en la fila final. Por sumabilidad y luego $\epsilon\downarrow0$,
$$
 \liminf_k A_k(t_k)/t_k\ge G(c).
$$
Para $A_0(t_k)$ basta la comparación superior de N255, líneas 55–64, con $p=r(\alpha)$ si $\alpha<1$. El acoplamiento puede hacerse por horizonte, porque la cola superior de la recta y la desviación lineal de $C_{t_k}$ son sumables en la propia ley de la pared. Para $\alpha=1$ se usa (Frente) de N251, líneas 139–145. En ambos casos $\limsup A_0(t_k)/t_k\le G(\alpha)$. Por monotonía
$$
 \liminf_k B_k/k\ge [G(c)-G(\alpha)]/(\alpha-c).
$$
Haciendo $c\uparrow\alpha$ por una sucesión determinista resulta la cota por $G'=-r$ en el interior (N018, línea 101), las inversas de N173, líneas 198–204, y la continuidad unilateral de $G$ en uno.

**Cota superior subcrítica.** El límite superior de $B_k/k$ es determinista. Fijemos un entero $s>0$ y usemos primas para el mismo problema en los relojes posteriores a $s$, renumerando la fila $C_s$ como cero. Los $B'_j$ son finitos simultáneamente. Por composición, para todo $t\ge s$
$$
 A_0(s)\le A_0(t)-A'_0(t-s)
 \le M_0(s)+\max_{0\le j\le Y_0(s)-C_s} B'_j=:L_s ,
$$
donde $M_i(s)$ es el premio máximo a destino libre desde $i$ en esa duración de pared. Para $k>C_s$, por permanencia primero y por composición,
$$
 B'_{k-C_s}-L_s
 \ \le\ B_k\ \le\
 M_k(s)-A_0(s)+\max_{k\le j\le Y_k(s)}B'_{j-C_s}.
$$
Para tales $k$ sólo intervienen relojes ordinarios hasta $s$ desde ese origen. Así $0\le Y_k(s)-k\le M_k(s)=o(k)$ casi seguramente por la unión sobre los $l+1$ destinos del prefijo de $l$ premios y la cota $(l+1)(2s)^l/l!$ de N017 por lectura inversa. Los dos límites superiores, con y sin primas, coinciden en sentido extendido. Para cada $s$ la variable con primas es independiente de los relojes hasta $s$, por independencia de los incrementos y traslación al origen aleatorio. La variable común es por tanto independiente de toda la realización y constante casi seguramente.

Para $s$ ahora precio interior estrictamente mayor que $r(\alpha)$, su velocidad $c_s$ supera $\alpha$. N255, líneas 118–133, da masa superviviente estrictamente positiva en media. La identidad de respuesta del §1, válida a esa tasa, implica $\mathbb P_s(D_\infty<\infty)>0$. Por (Orígenes) y $h_k/k\to-s$ el límite superior de $B_k/k$ es a lo sumo $s$ en un evento de probabilidad positiva. La constancia y $s\downarrow r(\alpha)$ concluyen. Esta última deducción usa (Supervivencia) de N255 y no interviene en la prueba de N256.

## 6. Lista inversa y dual en alturas

### 6.1. Regla y ley estacionaria de los premios relativos

Fijemos una duración y volvamos al sentido inverso desde la pared terminal, renumerando en cada edad las filas a partir del borde de ese momento. La lista sin anclar se denota por $a=(a_i)_{i\ge0}$. Inicia en $(0,-\infty,-\infty,\ldots)$. Las marcas ordinarias son relojes de tasa uno en $i\ge1$ y operan por
$$
 a_i\gets a_i+1,\qquad a_{i-1}\gets\max(a_{i-1},a_i+1)
$$
con valores anteriores a la derecha. En un salto de pared a tasa $\alpha$ se obtiene
$$
 (a'_0,a'_1,a'_2,\ldots)=(a_0+1,a_0+1,a_1,a_2,\ldots).
$$
En efecto, la marca se cobra tanto desde la fila anterior como por permanencia en la que se abandona al retroceder. La nueva entrada a la izquierda carecía de valor. Al condicionar por los tiempos del borde, los intervalos de relojes interiores son independientes y de tasa uno. La reflexión temporal del reloj de pared a duración fija conserva su ley. Así a cada edad $t$ la ley conjunta de $a$ es la de $(A_k(t))_{k\ge0}$ de §4. La lectura física del §4 acopla las duraciones para la monotonía. La lectura inversa de este apartado da un proceso de Markov, sin suponer la misma monotonía en sus trayectorias.

Restar $a_0$ después de cada operación da una evolución autónoma. Por §4 su ley converge en cilindros a la de $(B_i)_{i\ge0}$. Esta última es invariante. Para continuar un tiempo fijo, de un prefijo de la salida sólo se necesita un prefijo de longitud aleatoria finita de la entrada. En sentido retrógrado, la consulta en el extremo derecho sólo se amplía en uno por una marca ordinaria de la fila siguiente, de tasa uno, y los descartes no la amplían. Se puede truncar por una cola Poisson, usar convergencia en el prefijo finito y retirar el corte. Esto prueba invariancia por el semigrupo, incluida la compatibilidad de los anclajes.

### 6.2. Primeros momentos y valor del vecino inmediato

Hasta el primer salto de pared $a_1=-\infty$. En ese salto $a_1=a_0$. Desde entonces $a_1-a_0$ nunca es negativo. Cada salto de pared lo lleva a cero, una marca de uno lo lleva a $\min(0,a_1+1-a_0)=0$ y una de dos sólo puede aumentarlo. El crecimiento de $a_0$ se debe a los saltos de pared de tamaño uno y a las marcas de uno de tamaño $(1+a_1-a_0)^+$. Por compensación y la identificación de las leyes a edad fija,
$$
 \mathbb E A_0(t)=\alpha t+
       \int_0^t\mathbb E(1+B_1(u))^+\,du.
$$
A tiempo finito la integrabilidad sigue, por ejemplo, de la comparación de N255, líneas 55–57, con los relojes ordinarios de N017. El integrando es no decreciente por §4. La velocidad en media es $G(\alpha)$ por N255, líneas 68–84, o por N251 a tasa uno. Así el límite del integrando es $G(\alpha)-\alpha$. Por convergencia monótona,
$$
 \boxed{\mathbb E B_1=G(\alpha)-\alpha-1,\qquad
          \mathbb E B_1\big|_{\alpha=1}=\beta-2.}
 \tag{Vecino}
$$
A tasa uno, (Última) da además $\mathbb E(1+B_1(t))^+=q_t$ para todo $t$. Las dos funciones de tiempo son continuas por ausencia de marcas deterministas y dominación local de los conteos en el cono. También $\mathbb E[B_1(t)\mathbf 1_{\{C_t\ge1\}}]=q_t-1+e^{-t}$, asignando cero fuera del evento. La media límite es estrictamente positiva. Por ejemplo, dos descartes consecutivos en el prefijo relevante, seguidos por dos marcas de dos sin interferencias, dan $a_1>a_0$. Basta esa lista de cuatro letras en el reloj de pared y los de las filas uno a tres, sin otras marcas en esos cuatro relojes durante una unidad. Tiene probabilidad positiva.

Para cada $k$ también $B_k$ es integrable. La parte negativa se domina por $A_0(T_k)$, con $T_k$ el tiempo físico del descarte $k$, pues entonces $A_k(T_k)\ge0$ y la diferencia sólo aumenta. Para $u$ grande se paga $\mathbb P(T_k>u/C)+\mathbb P(A_0(u/C)>u)$, exponencialmente pequeño a $k$ fijo por la ley gamma, monotonía de la altura de semilla y comparación superior con (Palabras), tomando $C$ grande.

Para la parte positiva, si $\mathbb E B_k^+<\infty$ usemos $L_k(a)=\max(a_0,a_k)$, $k\ge1$. En la lista inversa las actualizaciones ordinarias no lo disminuyen. Una marca de $k+1$ lo incrementa al menos en $(a_{k+1}-a_0)^+-(a_k-a_0)^+$ y un descarte lo disminuye a lo sumo en $(a_k-a_0)^+$. Por compensación en un horizonte finito,
$$
 \int_0^t \mathbb E B_{k+1}(u)^+\,du
 \le \mathbb E A_0(t)+\mathbb E B_k(t)^+
            +(1+\alpha)\int_0^t\mathbb E B_k(u)^+\,du .
$$
Los valores positivos de la lista en todo horizonte fijo tienen momentos finitos por comparación con el máximo ordinario al destino común. Dividir por $t$ y usar la monotonía en la lectura física da por inducción $\mathbb E B_{k+1}^+\le G(\alpha)+(1+\alpha)\mathbb E B_k^+$.

### 6.3. Alturas que producen la lista

El dual que sigue es una evolución hacia la izquierda en el índice $i$. Tras el primer descarte, se puede escribir la lista en función de alturas $X_i$, $i\ge1$, con
$$
 a_0=X_1,\qquad a_i=\max(X_i,X_{i+1})\quad(i\ge1).
 \tag{Imagen}
$$
En el primer descarte se pone $X_1=1$ y $X_i=-\infty$ para $i\ge2$. Una marca ordinaria de $i$ escribe $X_i\gets1+\max(X_i,X_{i+1})=1+a_i$, sin cambiar las otras alturas. Los únicos máximos afectados son los de $i-1,i$, exactamente como en §6.1. En un descarte se inserta a la izquierda $X'_1=X_1+1$ y $X'_{i+1}=X_i$ para $i\ge1$. Produce los dos valores $a_0+1$ y la traslación de la cola de la lista. Estas verificaciones también valen con alturas inaccesibles en las coordenadas lejanas. La relación con un gradiente ordinario se expresa en la orientación invertida
$$
 g_i=X_{i+1}-X_i,\quad i\ge1.
$$
Cada marca en $i$ retiene $-1-g_i^-$ y envía $1+g_i^+$ a $i-1$, perdiendo el envío si $i=1$. Cada descarte inserta el gradiente $-1$ al comienzo y envía el resto un lugar a la derecha.

Para obtener una ley estacionaria en gradientes hay que justificar (Imagen) para la lista límite, pues los máximos no identifican por sí solos dos alturas adyacentes. Tomemos una realización bilateral estacionaria de la lista relativa de §6.1 con sus relojes, construida por consistencia de las evoluciones desde cualquier tiempo pasado a partir de la ley invariante. Reinstalamos $a_0$ mediante su proceso de incrementos, fijando $a_0(0)=0$. En un intervalo finito las marcas de uno y de pared son finitas y los incrementos son finitos. Para cada índice actual $i$, se sigue su fila física hacia atrás hasta el descarte que la creó, el $i$-ésimo más reciente. Al nacer se le asigna la nueva altura $a_0$. Después se lee la última escritura en su fila, con valor $1+a_j$ inmediatamente anterior a la escritura, siendo $j$ su índice de entonces. Si no hubo escritura se conserva el valor del nacimiento. Las diferencias resultantes son funciones del pasado independientes de los relojes futuros.

Para comprobar (Imagen) basta notar que en cada nacimiento o escritura de una altura, las dos entradas de la lista que la contienen quedan al menos a su valor. Después esas entradas no disminuyen mientras se siguen las mismas filas físicas, pues un descarte traslada los valores previos y, en el borde, los aumenta. Así $X_i\le a_{i-1},a_i$ desde su última asignación, sin imponer todavía la igualdad de cada máximo. La primera altura coincide con $a_0$ durante toda su vida como primera, pues cada marca de uno escribe $a_1+1\ge a_0+1$ por la no negatividad de $a_1-a_0$. Cada pareja nació en una inserción con máximo igual a la altura recién insertada. Una escritura posterior en la izquierda reemplaza el máximo por el antiguo máximo más uno. Una escritura en la derecha tiene valor superior al de esa componente por las dos desigualdades anteriores y por tanto transforma el máximo de la pareja exactamente como la entrada de la lista. En la vida de la pareja hay sólo finitas escrituras de sus dos componentes. Esto demuestra (Imagen) para todos los índices. Por invariancia temporal de la construcción, las diferencias tienen ley estacionaria para la evolución descrita.

A cada $i$ fijo la parte negativa $g_i^-$ es integrable. Desde el nacimiento de la pareja se inicia en uno, sólo crece por marcas propias y se reduce o se conserva por envíos de la derecha. El tiempo desde ese nacimiento es gamma de parámetros $i,\alpha$ y, dados los descartes, el conteo ordinario propio es Poisson de esa duración. La parte positiva es integrable por
$$
 g_1^+=B_1,\qquad g_i^+=B_i-B_{i-1}+g_{i-1}^-\quad(i\ge2)
$$
en la lista estacionaria. Estas relaciones resultan de (Imagen) al restar las alturas $X_i$. No hay aquí una cota de primer momento positiva uniforme en $i$ a tasa uno.

## 7. Límite espacial del dual de la pared

Escribamos $m_i=\mathbb E g_i$, $j_i=1+\mathbb E g_i^+$ y $m_0=-1$ para el valor insertado. Compensación en la ley estacionaria de §6.3 da
$$
 0=j_{i+1}-j_i+\alpha(m_{i-1}-m_i),\qquad
 j_{i+1}-\alpha m_i=j_1+\alpha=G(\alpha).
 \tag{Corriente}
$$
La última igualdad emplea (Vecino). En particular $m_i\ge(1-G(\alpha))/\alpha$ para todo $i$. Para $\mathcal C_\alpha(x)=1+(1-\alpha)x^++\alpha x^-$ resulta
$$
 \frac1n\sum_{i=1}^n\mathbb E\mathcal C_\alpha(g_i)
   =G(\alpha)-\frac{\alpha(1+m_n)}n\ \le G(\alpha)+O_\alpha(n^{-1}).
 \tag{Costo-dual}
$$

**Proposición.** Mirando desde un índice uniforme entre $1$ y $n$, con orientación invertida para volver a OSBD, el perfil de gradientes converge en cilindros a $\mu_{r(\alpha)}$ si $\alpha<1$, y a $U$ si $\alpha=1$. En el primer caso convergen también los primeros momentos absolutos. A tasa uno convergen los primeros momentos de las partes negativas y $m_n/n\to0$. No se requiere que $r_*$ sea finito.

En efecto, se completa el semieje por ceros en los índices no positivos. La traslación de un número fijo de sitios en la ley promediada cuesta $O(1/n)$ en variación total. Para $\alpha<1$ hay ajuste por (Costo-dual). Para $\alpha=1$ la misma fórmula controla las deudas. Para ajustar la parte positiva, fijemos una duración $T$ e iniciemos la evolución estacionaria a tiempo $-T$. Si el número de inserciones hasta cero es menor que $i$, el sitio $i$ y toda su dependencia hacia la derecha proceden de sitios ya presentes a tiempo $-T$. Condicionados los descartes, en las filas físicas que intervinieron sólo se usaron relojes ordinarios de tasa uno. Por comparación con todo infinito,
$$
 \mathbb P(g_i>x)\le
    \mathbb P(U_0^T>x)+\mathbb P(\mathrm{Pois}(T)\ge i).
$$
La segunda contribución promediada es a lo sumo $T/n$. Se toma primero $n\to\infty$, después $x\to\infty$ y finalmente $T\to\infty$. El átomo infinito de $U_0^T$ desaparece por N251, línea 43. Esto prueba ajuste coordenada a coordenada y por tanto en el producto numerable.

Todo límite es invariante por traslación y por la evolución ordinaria en la recta. Para esta última, sobre un perfil completado se pueden usar la dinámica en la recta y las traslaciones globales a derecha en cada inserción. A horizonte fijo y en ventana fija este reemplazo sólo puede fallar si el número de inserciones alcanza la distancia inicial al borde de la ventana, de probabilidad media $o(1)$. La dependencia del sitio bajo la dinámica interior sólo consulta el mismo índice y los mayores. Se pasa al límite por el cono finito, truncando también las traslaciones. Las traslaciones independientes conmutan en ley con la evolución ordinaria, luego se eliminan en la ley límite invariante por traslación.

A tasa menor que uno, por Fatou y (Costo) de N019, líneas 12–18, el costo del límite es exactamente $G(\alpha)$. La igualdad y la unicidad en N019, líneas 18–28, identifican $\mu_{r(\alpha)}$. La convergencia de los costos y su coercividad implican integrabilidad uniforme en el índice uniforme. También $m_i$ queda acotado en $i$ para esta tasa, pues $m_i\le j_i-1=G(\alpha)-1+\alpha m_{i-1}$.

A tasa uno, por Fatou la deuda media de cada límite es a lo sumo $q=\beta-1$. La comparación ordinaria desde todo infinito domina ese límite por $U$, de modo que hay igualdad de deudas medias. Se puede realizar el orden en una pareja temporalmente invariante aun sin momento positivo. En un proceso estacionario bilateral del límite, con futuro independiente a cada corte, se forma $U$ a partir de los mismos relojes del pasado. La comparación en cada horizonte y la intersección numerable dan el orden. La igualdad de las deudas coordenada a coordenada y la palabra de N251, línea 133, fuerzan la igualdad de los dos perfiles. Por (Costo-dual) y Fatou la media de las deudas en el índice uniforme converge a $q$, y la misma fórmula da $m_n/n\to0$.

Se deduce en particular
$$
 \frac{\mathbb E B_n}{n}
  =\frac1n\sum_{i=1}^{n-1}m_i+\frac{\mathbb E g_n^+}{n},
 \qquad
 \begin{cases}
  \lim_n\mathbb E B_n/n=r(\alpha),&\alpha<1,\\
  \liminf_n\mathbb E B_n/n\ge r_*,&\alpha=1.
 \end{cases}
$$
La identidad es (Imagen) telescopada. El último sumando es $o(1)$ por (Corriente), y en la cota inferior basta Fatou para los positivos. A tasa menor que uno hay también convergencia en primera norma en (Pendiente). En efecto $B_n^-\le A_0(T_n)$, y para $x$ grande la cola de $A_0(T_n)/n$ queda acotada por $C_\alpha e^{-d_\alpha nx}$ mediante el mismo corte de §6.2. La convergencia casi segura y de medias da entonces la de primera norma.

## 8. La integral del déficit de deuda diverge sin condición

Definamos
$$
 \mathcal D(t)=\int_0^t (q-q_u)\,du=\beta t-\mathbb E F_t.
$$
Es creciente y cóncava por (Última) de N251. Se obtiene la siguiente cota con las medias del dual de §7,
$$
 \boxed{\quad
 \alpha(1+m_n)+(1-\alpha)\sum_{i=1}^n m_i
  \ \le\ n[G(\alpha)-\beta]+\alpha\mathcal D(n/\alpha).
 \quad}
 \tag{Edades}
$$

En el proceso estacionario de §6.3 sea $T_i$ la edad del $i$-ésimo descarte más reciente. Es la edad de la pareja de alturas que determina $g_i$. Desde su nacimiento los descartes desplazan esa pareja y todas las que tiene a la derecha sin modificar sus gradientes. Las inserciones posteriores ocurren a su izquierda, y las transferencias ordinarias van hacia índices menores. Por tanto en las coordenadas físicas de la pareja y de todas las anteriores a ella en el orden de nacimiento se aplica sólo la evolución ordinaria desde la entrada al nacer, sin ninguna nueva condición de borde. El gradiente de la pareja al nacer es $-1$. Condicionados los tiempos de los descartes, las marcas ordinarias de esa región tienen ley producto de tasa uno en la duración $T_i$ por renumeración determinista en cada tramo. Comparando en esa región con todo infinito en el instante del nacimiento se obtiene
$$
 \mathbb E(g_i^-\mid\text{tiempos de los descartes})\ge q_{T_i}.
$$
Para esta comparación basta la dominación trayectoria a trayectoria en cada cono y la ley de los relojes que producen el comparador.

La suma de las densidades gamma de $T_1,\ldots,T_n$ en $u$ vale $\alpha\,\mathbb P(\mathrm{Pois}(\alpha u)<n)=\alpha\,\mathbb P(T_n>u)$. Por Tonelli y Jensen,
$$
 \sum_{i=1}^n(q-\mathbb E g_i^-)
 \le \alpha\mathbb E\mathcal D(T_n)
 \le \alpha\mathcal D(n/\alpha).
$$
Al sustituir $\mathcal C_\alpha(g_i)=1+g_i^-+(1-\alpha)g_i$ en (Costo-dual) queda (Edades).

**En particular a tasa uno**
$$
 1+m_n\le \mathcal D(n),\qquad
 \int_0^\infty(q-q_u)\,du=+\infty .
 \tag{No-integrable sin condición}
$$
En efecto, cuando $r_*<\infty$ la divergencia está demostrada en §3 a partir de N256. Cuando $r_*=+\infty$, los promedios $n^{-1}\sum_{i=1}^n m_i$ tienden a infinito por el límite espacial de §7, Fatou en las partes positivas y la convergencia de las medias negativas. La cota creciente $\mathcal D(n)$ debe entonces divergir. Nada en este segundo argumento requiere que el déficit de la pared con entrada $U$ tienda casi seguramente a infinito.

En sentido contrario, si se supone $r_*<\infty$, (Potencia-frente) de N251, líneas 234–306, implica $1+m_n\le C n^{1-\gamma}$ para algún $\gamma>0$. Por (Corriente) se tiene $\sum_{i=1}^n\mathbb E g_i^+=O(n^{2-\gamma})$. Como $B_n\le\sum_{i=1}^n g_i^+$ en la representación conjunta de §6.3, resulta $B_n^+=O(n^{2-\gamma/2})$ casi seguramente aplicando Markov a la suma positiva hasta $2^l$ y sumando en $l$. Así un crecimiento de los $m_n$ que excluya toda potencia estrictamente sublineal, o de los $B_n^+$ que excluya toda potencia estrictamente subcuadrática, bastaría para probar $r_*=+\infty$. No he probado tal crecimiento.

## 9. Consecuencias y límites para el signo

Por (Vecino), en la pared a tasa uno la primera corrección al precio medio es positiva, lo que da $\beta>2$. Para la comparación de precios de dos paredes se obtiene
$$
 r_*>0
 \quad\Longleftrightarrow\quad
 \exists\,\alpha\in(0,1)\ \
 \mathbb E B_1^\alpha-\mathbb E B_1^1>1-\alpha .
$$
En efecto la desigualdad es $G(\alpha)>G(1)$, y la equivalencia se sigue de la concavidad y $-G'=r$. El superíndice indica la tasa. Para $r_*=+\infty$ las razones de la diferencia de esas medias sobre $1-\alpha$ han de tender a infinito, y esto también es suficiente. Es una comparación de una sola coordenada integrable de la lista inversa por tasa, aun si $U$ no tiene media positiva finita.

Además, a tasa uno el argumento del §7 prueba por sí mismo la siguiente equivalencia con valores truncados del dual. Para $M$ entero positivo,
$$
 \lim_{n\to\infty}\frac1n\sum_{i=1}^n\mathbb E(g_i\wedge M)
          =\mathbb E(U_0\wedge M).
$$
Por tanto $r_*>0$ si y sólo si alguno de esos límites es positivo. Si los límites no están acotados al aumentar $M$ se tiene $r_*=+\infty$, y recíprocamente. La cota inferior para $\mathbb E B_n/n$ de §7 tiene la orientación que impide sustituir este último criterio por el crecimiento sin truncar de las medias. El costo de (Costo-dual) en $\alpha=1$ sólo controla las deudas. Tampoco la positividad de $\beta-2$ controla la derivada unilateral en la tasa. No encontré una separación rigurosa suficiente para resolver D07.

## 10. Cortes comprobados

Revisión del 15 de diciembre de 2026, Santiago. Fechas de modificación locales según la tabla de versiones y SHA-256 contrastados directamente con los archivos.

| Archivo | Fecha y huso | SHA-256 |
|---|---|---|
| [N017](../prueba/01_modelo.md) | 2026-12-14 18:43:33-03:00 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| [N018](../prueba/02_apoyo.md) | 2026-12-14 18:35:39-03:00 | `17a5597754487839154366b695384d7c5163c20d041ed35a1bdf6c6d89bf6914` |
| [N019](../prueba/03_equilibrio.md) | 2026-12-14 18:43:54-03:00 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| [N029](../prueba/04_listas.md) | 2026-12-14 18:50:29-03:00 | `8498e4198f10e151bcafb624a87c404afacc072d8f365c456a45f5baee257812` |
| [N173](../prueba/06_velocidad.md) | 2026-12-14 23:10:56-03:00 | `965f6e6cf985d7514776d2af7f53c957455f964d7be8af33efec848c178861a9` |
| [N251](../alternativas/critica_colas.md) | 2026-12-15 01:37:38-03:00 | `525b9b25b9283aa3a10a59b898e6a2afeb500c1b231b0a5bf4531a6fb787bd49` |
| [N255](../alternativas/pulso.md) | 2026-12-15 01:49:24-03:00 | `00009d36a05fe05a31761508ec27c8394b5a53dbc68226df0a872a294815d334` |
| [N256](../alternativas/tasa_uno.md) | 2026-12-15 01:55:19-03:00 | `2322ab6cc3a5aa54e2db3c41428f7702f7af8c6549e577586ff97513cd3bad3d` |
