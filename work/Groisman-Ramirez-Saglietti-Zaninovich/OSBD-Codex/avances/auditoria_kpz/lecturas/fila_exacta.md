# Premio en la punta, lista dual y promedios de gradientes

Lectura adversarial de N266 y N261. Santiago, 15 de diciembre de 2026. Las fórmulas con precio extremo $r=r_*$ y flujo $v=\beta+r$ presuponen $r_*<\infty$ salvo mención expresa. Los cortes son ordinarios. En máximos y composiciones se conserva $H=-\infty$ sin acceso. Se cobra en la fila física inmediatamente posterior a la marca, incluyendo las permanencias.

**Dictamen.** Se sostiene (Fila-exacta) con la hipótesis de precio extremo finito. No encontré un fallo en la monotonía de los mapas, la selección en la segunda losa ni la contracción de momentos. N261 resiste con una corrección de cita en la línea 148, donde hace falta además la cota inferior de la recta. Al realimentar N261 §8 con (Fila-exacta) obtengo la convergencia de Cesàro de las medias y el límite en primera norma de $B_j/j$ y de los promedios espaciales detrás de la punta. Estas últimas mejoras son también condicionales. En §8 demuestro una extensión a contactos y la derivada por la derecha de la velocidad del muro en la tasa uno bajo la misma hipótesis de extremo finito. El signo de $r_*$ queda pendiente.

## 1. N266, premisas y orden del mapa

Las líneas 5–25 emplean $x$ igual al opuesto de la fila física, en el sentido inverso. $M_t$ es el alcance, con ley $\mathrm{Pois}(t)$, y $F_t$ el premio máximo desde ese origen inicial mínimo al destino físico cero. Así
$$
 Z_t(0,M_t)=F_t-\beta t+r(M_t-t).
$$
La igualdad en la velocidad a precio $r$ y su afinidad a la derecha usan N173, línea 9, y N251, líneas 17–26 y 125–135. La prueba requiere de N259 el máximo de los módulos sobre una ventana completa de radio fijo por $\sqrt t$, y un solo camino desde cero con pérdida $o_{\mathbb P}(\sqrt t)$ y desviación máxima $O_{\mathbb P}(\sqrt t)$. Esto último sale de las líneas 159–179 de N259 y N263 §4 con precios que descienden a $r$ suficientemente despacio. Ninguno de los dos datos requiere conocer el premio en la propia punta a precisión difusiva.

En las líneas 29–42 sea $x<x'$ y supongamos $y=Q_t(x)>Q_t(x')$. Si $y'$ es un óptimo desde $x'$, entonces $y'\le Q_t(x')<y$. Todo par de trayectorias con esos extremos se encuentra, por orden invertido y saltos unitarios. En la marca de contacto se mantiene el cobro asignado al mismo tramo al cortar los dos recorridos. Después del intercambio, los dos premios ajustados cumplen
$$
 Z_t(x',y)+Z_t(x,y')\ \ge\ Z_t(x,y)+Z_t(x',y').
$$
Las opciones de la izquierda son viables. Como $Z_t(x,y')\le L_t(x)$ y $Z_t(x',y')=L_t(x')$, se obtiene $Z_t(x',y)\ge L_t(x')-\epsilon\sqrt t$. Esto contradice la maximalidad de $Q_t(x')$. El argumento compara con el máximo del propio origen y funciona en presencia de empates. Un umbral absoluto de premio no permitiría esa resta. El orden de $P_t$ es el de las puntas rápidas, por lo que el máximo de los dos mapas en la línea 40 conserva el orden. Aunque el tope se active, nunca se necesita interpretar el incremento resultante como una conexión de baja pérdida.

## 2. Retraso en una losa y contracción sin tasa

**Líneas 44–71.** A $n,\epsilon$ fijos, la posición antes de aplicar el mapa truncado en una losa es medible respecto de las precedentes. La ley condicional de su incremento es la de $Q_t^\natural(0)$ por traslación entera e independencia de losas. Así los incrementos son independientes entre sí y de ley común. El segundo momento respecto de $t$ es a lo sumo $2t+2\lceil\sqrt t\rceil^2\le10t$ para $t\ge1$. En particular la constante de la varianza es independiente de $n,\epsilon$.

En duración $nt$ el ajuste de todo el camino permite elegir $A$ antes de $n,\epsilon$ para conservar probabilidad mayor que $3/4$ al combinarlo con el control de pérdida. El umbral requerido para la pérdida en unidades de $\sqrt{nt}$ es $\epsilon/(2\sqrt n)$, fijo en el límite $t\to\infty$. Luego se unen las $n$ ventanas de máximos libres de N259, trasladando a $\lfloor jt\rfloor$ en la losa $j$. Es lícito usar un radio $A\sqrt n+1$ en unidades de $\sqrt t$ porque $n$ sigue fijo. No se condiciona en los inicios elegidos por el camino largo. Para sus premios de tramos $z_j$, la intersección da
$$
 0\le L_t^{(j)}(x_j)-z_j,\qquad
 \sum_{j<n}(L_t^{(j)}(x_j)-z_j)\le\epsilon\sqrt t.
$$
Así $x_{j+1}\le Q_t^{(j)}(x_j)$ en cada losa y el orden da $x_n\le X_n$. La observación se usa sólo como inclusión de eventos. No altera la ley de los incrementos de $X_n$ en el cálculo de su varianza.

Si $\sqrt n\, b_t>A$, la probabilidad de $X_n\ge nt-A\sqrt{nt}$ es a lo sumo $C/(\sqrt n\,b_t-A)^2$. El piso $1/2$ y el caso contrario dan la línea 69. Se manda primero $t\to\infty$ para cada $n$ y sólo entonces $n\to\infty$. Se obtiene $b_t\to0$. Como $b_t$ es la media del retraso normalizado truncado en $\lceil\sqrt t\rceil/\sqrt t\ge1$, la probabilidad de retraso mayor que $\eta\sqrt t$ está acotada por $b_t/\min(1,\eta)$. No se concluye aquí una cota de primer momento sin truncar.

**Líneas 75–101.** La diagonal se toma en la tolerancia mediante umbrales válidos para todos los tiempos reales siguientes. Condicionada la primera losa, las puntas desde $Q_t$ y $M_t$ son rápidas en la segunda, saltan con relojes independientes distintos hasta tocarse y después coinciden. La cota de reflexión de N251, línea 43, da $e_t=o(1)$ por la convergencia en probabilidad y la acotación del integrando de la línea 78. Si ya coinciden, la probabilidad de fallo es cero.

En todas las realizaciones la punta global es $P'_t(M_t)$ por composición de alcances. En el éxito también es $P'_t(Q_t)$. En cualquiera de las concatenaciones se puede escoger un óptimo entre las filas indicadas en la segunda losa. El ajuste por $r$ telescopa exactamente en la fila de unión. En (Cota-doble), $D'_t(M_t)$ es independiente de la primera losa y tiene la ley de $D_t$. La misma afirmación vale por separado para $D'_t(Q_t)$. No se independizan esas dos variables entre sí, ni se presupone que alguna conserve su ley al condicionar por el éxito. Para la media se usa la esperanza completa de $D'_t(Q_t)$ y, en el fallo, la norma de $D_t+D'_t(M_t)$ multiplicada por $e_t^{1-1/p}$. Tras dividir por $\sqrt{2t}$ los coeficientes son $1/\sqrt2$ y $\sqrt2 e_t^{1-1/p}$, como en (Media-doble).

**Líneas 103–120.** Sea $p>2$ entero. Entre los $p+1$ términos binomiales al elevar (Cota-doble) a $p$, los dos puros producen el factor $2^{1-p/2}$. Para $1\le k<p$ la independencia anterior y la interpolación dan
$$
 t^{-p/2}\,\mathbb E D_t^k\,\mathbb E D_t^{p-k}
 \le a_t^{p/(p-1)}(b'_t)^{p(p-2)/(p-1)} .
$$
Por Young con exponentes $p-1$ y $(p-1)/(p-2)$ se puede dejar un coeficiente arbitrariamente pequeño en $(b'_t)^p$, a cambio de una constante en $a_t^p$. Queda una contracción estricta en $b'_t$ tras la raíz. El orden de los parámetros de la línea 115 permite fijar un $\rho'<1$ independiente de $t$. En particular, para $H(t)=a_t+\lambda b'_t$ y todo $\eta>0$ existe $T_\eta$ tal que $H(2t)\le\rho'H(t)+\eta$ para $t\ge T_\eta$. Si $t=2^k s$, $T_\eta\le s<2T_\eta$,
$$
 H(t)\le (\rho')^k\sup_{T_\eta\le u\le2T_\eta}H(u)+\eta/(1-\rho').
$$
La cota de base es finita por $D_t\le |v|t+|r|M_t$. Se manda $t\to\infty$ antes de $\eta\downarrow0$. Esto justifica todas las duraciones reales y no usa tasa en $e_t$ ni en el error de la recta. La otra parte del exceso se acota por $L_t(0)^+$. Las normas no enteras y los momentos mixtos se siguen tomando un entero mayor y usando los momentos normalizados del Poisson. En particular la afirmación degenerada si $r=0$ queda incluida.

## 3. N261 §§1–4, contacto y dualidad

**Líneas 7–28.** Para el muro de tasa $0<\alpha\le1$, antes del contacto de la punta directa desde $j$ con el muro se usan relojes distintos para el aumento de la distancia y su disminución. La caminata tiene tasas $1,\alpha$. Para $\alpha<1$ detener $\alpha^{D}$ entre cero y $L$ da probabilidad $(\alpha^j-\alpha^L)/(1-\alpha^L)$ antes de salir por $L$. Para $\alpha=1$ se aplica reflexión. Al tocarse, todas las rutas viables desde $0,\ldots,j$ hasta cualquier continuación admitida pasan por la fila del contacto, porque ninguna puede adelantar a esa punta ni quedar por debajo del muro en la dinámica de la pared. Se puede permanecer en cada fila hasta la llegada del muro y seguirlo, por lo que todos esos inicios tienen acceso. La marca de llegada se cuenta una vez, en el prefijo. Esto da (Fijación) y explica por qué reunir dos puntas por encima de la pared sólo bastaría para acotar las ventajas, no para fijarlas exactamente.

En el adelgazamiento, dado el experimento de tasa uno se aceptan las $K$ marcas de muro hasta $T_j$ con probabilidad $\alpha^K$. Ese suceso da también contacto para el experimento adelgazado y por tanto coincidencia futura de todas las ventajas del prefijo. Para bajar un nivel en la caminata simétrica el primer paso descendente consume un factor $\alpha$ y el ascendente requiere luego dos descensos de nivel por etapas independientes. Esto da la raíz $1-\sqrt{1-\alpha}$ y la potencia $j$ de la línea 26. La comparación se limita a variación total en el prefijo.

**Líneas 30–67.** En la lista inversa, antes de la primera inserción las marcas ordinarias en $i\ge1$ actúan sobre entradas inviables y no cambian nada. Después de esa inserción la lista es $(1,1,-\infty,\ldots)$. Restando uno, es la imagen de la semilla $(Y_1,Y_2,\ldots)=(0,-\infty,\ldots)$ por $a_0=Y_1$, $a_i=\max(Y_i,Y_{i+1})$. Escribir $Y_i\gets1+a_i$ reproduce en la lista $a_i\gets1+a_i$ y $a_{i-1}\gets\max(a_{i-1},1+a_i)$, pues la componente escrita sólo aumenta. Insertar $Y_1+1$ reproduce los dos nuevos primeros valores $a_0+1$ y el corrimiento. Los intervalos de relojes interiores son frescos al renumerar por las activaciones y el número de inserciones posterior a la primera es precisamente $R_{t-S}$. Esto prueba (Dos-frentes) conjuntamente con el contador, a cada duración determinista. La convolución de medias a tasa uno da $m'=1+\mathbb E F_t^\to-m=1+q_t$. Las medias son continuas por dominación local de las marcas en el cono y del conteo propio para la deuda. La espera inicial no puede omitirse.

**Líneas 69–107.** La codificación $-\infty$ de gradientes todavía no escritos permite la evolución monótona. Si las dos alturas involucradas son inviables, el envío formal de una unidad al índice anterior no cambia su valor $-\infty$. Si sólo es inviable la de atrás, el sitio alcanzado se incrementa en uno y el gradiente sigue en $-\infty$. Las inserciones escriben $-1$. La construcción desde un corte cada vez más antiguo es creciente porque parte del estado mínimo. Cada coordenada sale de $-\infty$ luego de suficientes inserciones.

El máximo relativo $L_i$ de N261 es creciente en todas las coordenadas por la fórmula de la línea 83, con suma vacía cero. En (Dos-frentes) a tiempo $t+1$, restringirse a $S\le1$ deja una duración al menos $t$ en un proceso independiente. De allí la cota de la línea 87. La integrabilidad de $B_i^+$ se puede verificar directamente por el ensayo de N257, líneas 217–222, que transmite $A_i$ hasta $A_1$ manteniendo $A_0$ sin cambios. La integrabilidad de $B_1$ se obtiene antes por la compensación de N257, líneas 204–215. Estas pruebas no recurren al equilibrio detrás de la punta. Para evitar operar con posibles infinitos de signos opuestos en el límite, se usa primero la cota uniforme de la parte negativa desde el nacimiento de cada coordenada, con edad gamma y conteo propio. Luego se pasa al límite en $Z_i(t)^+\le L_i(t)^++\sum_{k<i}Z_k(t)^-$ una vez ocurridas al menos $i$ inserciones. Quedan finitud e integrabilidad local. Los conos y la estabilización entera dan la estacionariedad y el límite de prefijos. Al retirar $S$ en (Dos-frentes) sólo hace falta convergencia en ley de esos prefijos para obtener (Ventajas-directas).

El evento de la línea 98 fuerza $Z_1\ge1$ con probabilidad positiva y da $\beta>2$. El balance de cada sitio bajo la ley estacionaria da $0=\mathbb E Z_{i+1}^+-\mathbb E Z_i^++m_{i-1}-m_i$, con $m_0=-1$. La constante se fija con $\mathbb E Z_1^+=\beta-2=q-1$. Se obtiene (Balance-punta) sin primer momento positivo del estado superior en la recta.

**Líneas 109–126.** El acoplamiento de listas de máximos por sí solo no recuperaría las alturas. La primera marca activa en la fila física $i$ de la pared es la última escritura de la altura seguida hacia atrás en el cálculo de la lista. Si fue ordinaria se escribe $1+A_k$ con $k=i-N_{\sigma_i}$. Si fue una inserción en el borde se escribe $1+A_0$. Esto equivale a exigir permanencia al cobrar esa primera marca y continuar libremente. En $T_{l+1}\le t$ cada fila $i\le l+1$ tiene ya su primera marca y la opción impuesta permite llegar al contacto, permaneciendo hasta que pase el muro y siguiéndolo después. El término de continuación es común a las $l+1$ alturas, incluso si el contacto es justo la primera marca de una de ellas. Así todos los primeros $l$ gradientes coinciden. La condición de contacto es una condición de los relojes, uniforme sobre las entradas. La representación temporal inversa a duración fija y (Contacto) dan la cota y la unicidad en el dominio declarado.

## 4. N261 §§5–6, interior del frente y selección del sitio

En este apartado llamo $z<p<s$ a los tres precios interiores de las líneas 142–156 para distinguir el inferior del precio extremo. Fijemos $K$ con $1-1/K>v'(s)$. A $t=Ki$, $k=R_t-i+1$ cumple las desigualdades de la banda de la línea 144 salvo probabilidad $Ce^{-di}$, por desvíos lineales de Poisson y $l$ fijo. La coordenada $Z_{i+a}(t)$ de la semilla es el gradiente físico en $k-a$ porque $Y_{i+a}$ está allí y $Y_{i+a+1}$ una fila antes. Se acopla por orden bajo la copia estacionaria, usando los incrementos libres después de la primera activación de cada fila de la semilla y un completamiento independiente para los sitios aún no usados.

**Precisión sobre la línea 148.** Para acotar $W_t(s')-W_t(s)$ desde arriba hace falta una cola inferior de $W_t(s)$ además de la superior de $W_t(s')$. La referencia suficiente es (Afín) de N017, líneas 85–99, a dos precios fijos, con umbral lineal. También sirve la concatenación de bloques con media cercana y Chernoff para la inferior. (Forma) en su segundo renglón aislado sólo da una cola superior. Se toma $s'>s$ con secante estrictamente menor que la velocidad inferior de la banda y se absorbe la fila de diferencia para la observación en $b-1$. El origen de cualquier óptimo afín hacia $b-1$ es entonces no negativo. Su cruce con el camino de semilla hasta $b$ y el intercambio de colas dan
$$
 H_{0,t}(0,b-1)-H_{0,t}(0,b)\ \ge\
     h^{s}_{b-1}(t)-h^{s}_{b}(t).
$$
Esto sólo se aplica cuando la semilla llega a $b$, como sucede en las filas seleccionadas.

Con $u=i/4$, el uso de N031, líneas 30–42, es $Y_u^p(1)\le Y_t^s(1)$ en cada fila determinista relevante. A separación fija hay $u^2/t=i/(16K)$ y el factor polinomial se absorbe en el error exponencial, incluso después de la unión sobre toda la banda. El paso a la fila aleatoria se hace después de esta unión.

Para el acoplamiento del piso y del techo en la ventana final, se revela el pasado hasta $t-u$ y la exploración posterior de la punta, que sólo emplea filas mayores que $R_{t-u}$. El evento $R_t-R_{t-u}\le i/2$ queda decidido con esa información. Para $i$ grande implica $k\le R_{t-u}$. Condicionalmente, los incrementos de las filas hasta $k$ en la última ventana son relojes ordinarios independientes. La traslación por $k$ y el completamiento independiente producen una ley ordinaria. En el fallo se usa el ambiente auxiliar de la nota. No se condiciona por los éxitos previos de las comparaciones. Esto permite aplicar (Encaje) de N031, líneas 46–78, a $z$ con $\delta=v'(p)-v'(z)$ pequeño y fijo, duración $u$ y largo espacial uno en cada consulta. Es importante usar la **primera** cota de (Local), con $P$ fijo. Su suma es exponencial en $i$.

La comparación superior con todo infinito en el mismo ambiente sólo depende de las filas hasta $k$, existentes ya a tiempo $t-u$ en la copia estacionaria en coordenadas móviles. Las nuevas activaciones a la derecha no modifican esa evolución. Se obtiene (Encierro-punta). Al comparar sus dos extremos se manda primero $i\to\infty$ y después $z\uparrow r_*$. La estabilización de las entradas enteras de N251 y el orden de sus versiones del pasado prueban convergencia en variación total para todo prefijo fijo, incluso con media extrema infinita. Para el momento negativo uniforme, en el fallo se usa sin condicionar el conteo propio mezclado en la edad gamma. Su momento en $2\lambda$ es $(2-e^{2\lambda})^{-i}$, multiplicado por $e^{2\lambda}$ por la unidad de inserción. Se elige $-\log(2-e^{2\lambda})<d$ y se aplica Cauchy–Schwarz. En el éxito basta (Gradiente) de N031, líneas 82–92.

De ahí se siguen las líneas 176–199 por truncamiento y Fatou en las partes positivas. Para el costo de excepción de la línea 190 se usa el segundo momento de $U_0^-$ dominado por un equilibrio interior. En particular $m_i-m_{i-1}\le q-q_{i/4}+Ce^{-di}$. Bajo extremo finito la nueva estimación de N266 lo mejora a una cota superior $o(i^{-1/2})$ para el incremento. No se ha probado esa tasa para su módulo.

Para las líneas 201–220 la entrada $U$ se toma independiente del futuro de la pared. El aporte desde $j$ por encima de la semilla vale $B_j(t)-\sum_{a=1}^j U_a$ y no excede la ganancia total. Esta última tiene media $D(t)$ por la invariancia de N255 a tasa uno y (Última) de N251. En $t=Kj^2$ se paga $C/\sqrt K$ por no tener el contacto y luego Markov en la ganancia sin condicionar por ese contacto. Se usa $D(Kj^2)=o(j)$ sólo a $K$ fijo. El piso casi seguro se obtiene de N257, líneas 224–229, por un camino desde $j$ en la dirección interior $c<1$ y horizonte $j/(1-c)$, dejando $c\uparrow1$ después de $j\to\infty$. En (Ventajas-directas), si $S_j=\sum_{i=1}^j Z_i$, se tiene $B_j\stackrel{\rm ley}=S_j+Z_j^-$. La cola negativa uniforme permite el último paso a los promedios. En §7 de esta lectura obtengo también convergencia en primera norma.

## 5. N261 §§7–8, comparación de los orígenes admisibles

En las líneas 224–238, para un rival desde $-j$ la condición $L_t\ge j$ equivale a que su propia punta rápida a tiempo $t$ sea la misma que desde cero. Una vez reunidas no se separan. La distancia hasta tocar cero tiene las mismas tasas que en (Contacto) a tasa uno, aunque los dos experimentos no se identifican trayectoria por trayectoria.

Para el corte $s=B\sqrt t$ de las líneas 240–252 se separan tres restricciones. La primera es $j\le A\sqrt t$. La segunda es $k\ge s-A\sqrt t$ para la posición en el corte de cualquier competidor. En ambos casos la violación fuerza que una punta rápida determinista llegue a $R_t$ partiendo con un déficit de orden $A\sqrt t$ en la media. Basta unión de las colas marginales de Poisson con $R_t\ge t-A\sqrt t/3$. No se requiere independencia de las puntas. La tercera es $k\le s+\eta\sqrt t$ con error $o(1)$ a $\eta$ fijo. La punta desde cero en duración $s$ domina a todas las iniciadas a la izquierda. Como $B>2A$, las filas que sobreviven al recorte son positivas y por tanto accesibles desde cero. Esta última precisión excluye la aplicación del argumento a cortes en posiciones negativas.

En esa ventana el techo del rival usa el máximo afín hacia $k$ y la cola superior de N017. Como $B$ es fijo cada tolerancia $\epsilon\sqrt t$ es lineal en $s$. Para el piso de la semilla se usa $G(c)=\beta+r(1-c)+o(1-c)$ por integración de $G'=-r(c)$ a extremo finito. A $A,\epsilon$ fijos se toma primero $B$ grande y después $\delta,\eta$ pequeños. En $[1-A/B,1-\delta]$ el error de la tangente y el de (Forma) cuestan cada uno a lo sumo $\epsilon\sqrt t$. En la zona restante de acceso se usa (Accesibles) de N251, líneas 164–173, con horizonte $s$, y $|r|\max(\delta B,\eta)\le\epsilon$. La comparación es común a todos los candidatos y mantiene su mismo sufijo. Así se obtiene convergencia en probabilidad sin tasa interior al aproximarse a uno.

Para las líneas 254–263, si se visita cero después de $x\sqrt t$, desde cero a esa hora se puede esperar y seguir el mismo sufijo. El alcance en la duración restante debe llegar a $R_t$. Esto y la prueba desde $-\lfloor x\sqrt t\rfloor$ para el ancho dan la cola conjunta por separación de medias y unión de desvíos de Poisson. Cuando $x\sqrt t>t$ se omite el ensayo del tiempo de visita. El máximo de prefijo hasta cero se controla por los $O(1+x\sqrt t)$ orígenes y la cola de (Palabras) para destino libre, prolongando verticalmente si hace falta. De ahí la cola exponencial uniforme de $A_t/\sqrt t$, con la corrección del precio de módulo a lo sumo $|r|x\sqrt t$. El paso al perfil $U$ a la izquierda usa su ley ergódica en primera norma y el ancho independiente de la entrada. Es una afirmación sólo de primera norma con esa entrada.

El argumento de (Media-pérdida), líneas 265–296, parte de la entrada $S_j$ con ley estacionaria del proceso móvil, independiente del futuro. No modifica el alcance desde cero porque las nuevas filas están a la izquierda. El crecimiento medio de la altura en la punta es $1+\mathbb E f(Z_1)=\beta$ contando activaciones y marcas en la fila actual. La compensación es válida por integrabilidad local. Con (Media-directa) queda la identidad de la línea 282. La sustitución del máximo por el último índice cuesta
$$
 \mathbb E\max_{j\le n}\{r(n-j)-(S_n-S_j)\}=o(n).
$$
Para verificarla se divide en bloques de largo $b$ fijo. Todo sufijo contiene bloques enteros y a lo sumo dos trozos de largo menor que $b$. En éstos basta $2b(|r|+\max_{i\le n}Z_i^-)$, de media $O_b(\log(n+1))$. En cada bloque entero se paga sólo la parte positiva de su defecto. La convergencia local de N261 §5 permite pasar a la media límite de ese defecto por las colas negativas uniformes. Se toma primero $n\to\infty$ por Cesàro y luego $b\to\infty$ por la ley ergódica de $U$. El índice aleatorio $L_t$ es independiente de la entrada y tiene primera norma $O(\sqrt t)$, por lo que el costo promediado es $o(\sqrt t)$. La suma de (Media-pérdida) es absolutamente convergente a $t$ fijo por el crecimiento a lo sumo lineal de los $m_i$ y la cola del ancho. Se verifican así las dos condiciones suficientes de la nota como implicaciones.

## 6. N266, consecuencias y dependencia lógica

En las líneas 124–130 se usa $D(t)=\beta t-\mathbb E F_t$, distinto de la variable aleatoria $D_t$ de la contracción. Se tiene $0\le D(t)\le\mathbb E|Z_t(0,M_t)|$ y $q-q_t\le D(t)/t$ por (Última). La divergencia bajo la hipótesis presente se obtiene por N256, líneas 94–102. N258, líneas 213–250, da además la divergencia sin hipótesis. La equivalencia por excursiones de N263, líneas 136–159, identifica el límite cero de $b(t)$ y la integral impropia de valor $-q$. La cota no trata la variación absoluta de esa integral. El uso de la comparación de N261 §6 para $B_j/j$ se hace después de establecer (Fila-exacta).

En las líneas 131–134, para $S\le t$ el error inverso en (Dos-frentes) se escribe en ley como
$$
 \big[F_{t-S}^{\to}-\beta(t-S)+r(R_{t-S}-(t-S))\big]+1+r-vS.
$$
Para integrar sólo $S\in[0,1]$ se usa la potencia absoluta, no negativa, y se paga una constante por el último término. Se obtienen los momentos promediados de los errores directos tanto en $t-S$ como en $t+1-S$ usando horizontes inversos $t$ y $t+1$. En un mismo proceso directo $F^\to$ es no decreciente, pues se puede prolongar un óptimo siguiendo la punta. Lo mismo vale para $R$. En cada $S\in[0,1]$ se acota el módulo del error en $t$ por la suma de los dos módulos desplazados más $\beta+|r|(1+R_{t+1}-R_{t-1})$. El conteo adicional tiene ley $\mathrm{Pois}(2)$. Integrar con el peso $e^{-S}$ de masa estrictamente positiva da la afirmación para todo $p$.

Por último, para las líneas 135–140, a cada realización el exceso a precio $r+\delta$ menos $\delta(M_t-t)$ queda entre $Z_t(0,M_t)$ y $L_t(0)$ para **todo** $\delta\ge0$. Se usa la afinidad $v(r+\delta)=v+\delta$. Además cualquier óptimo satisface
$$
 \delta(M_t-m_t(r+\delta))\le L_t(0)-Z_t(0,M_t).
$$
Para $\delta\ge\delta_0>0$ se puede tomar el supremo simultáneo antes de la norma. No se divide por $\delta$ en el extremo exacto.

La cadena es N259 y N263 §4, luego N266 §§2–3, después (Dos-frentes) para transferir el resultado al sentido directo. (Dos-frentes) no usa el control exacto ni el límite de los promedios de gradientes. (Media-pérdida) no figura como premisa para obtener la pérdida subdifusiva. Así se puede volver a la identidad que precede a esa cota sin circularidad.

## 7. Mejora por el competidor en su propia punta

Bajo $r_*<\infty$ se verifica de hecho la segunda condición suficiente de N261 §8 y se puede elevar (Pendiente-punta) a primera norma,
$$
 \boxed{\displaystyle
  \frac1j\sum_{i=1}^j m_i\longrightarrow r,\qquad
  \frac{S_j}{j}\longrightarrow r\quad\text{en }L^1,\qquad
  \frac{B_j}{j}\longrightarrow r\quad\text{en }L^1.}
 \tag{Media detrás de la punta}
$$

Para un entero $j\ge1$ tomemos $t=j^2$. En los mismos relojes físicos sean $R_t^{(-j)}$ la posición absoluta de la última fila desde $-j$, $F_t^{(-j)}$ su premio y
$$
 E_t^{(-j)}=F_t^{(-j)}-\beta t+r(R_t^{(-j)}+j-t).
$$
Escribimos $E_t^{(0)}$ para la misma expresión desde cero. La versión directa ya probada da
$\mathbb E|E_t^{(-j)}|+\mathbb E|E_t^{(0)}|=o(j)$ por traslación en los orígenes **deterministas**. En el suceso $I=\{L_t\ge j\}$ se tiene $R_t^{(-j)}=R_t$. Por tanto en ese evento
$$
 H_{0,t}(-j,R_t)-F_t^\to+rj=E_t^{(-j)}-E_t^{(0)}.
$$
La probabilidad de $I$ está acotada inferiormente por una constante positiva para $j$ grande. Por (Contacto) es la probabilidad de tocar cero antes de $j^2$ para una caminata simétrica de tasa total dos iniciada en $j$. Basta que la caminata sin absorber acabe en un sitio no positivo, de probabilidad límite $\Phi(-1/\sqrt2)>0$.

En la identidad de N261, líneas 279–285, el origen cero siempre da valor cero. Se puede elegir $j$ en $I$ y cero en el complemento. Como $S_j$ es independiente de $I$,
$$
 \begin{aligned}
 0\le D(t)-q_t
 &\ge\mathbb P(I)\left(\sum_{i=1}^j m_i-rj\right)
          -\mathbb E|E_t^{(-j)}|-\mathbb E|E_t^{(0)}|.
 \end{aligned}
$$
Los dos errores se pagan sin condicionar por el encuentro. La ganancia $D(t)-q_t$ es $o(j)$ por N266 y $q_t\le q$. Así $\limsup j^{-1}\sum_{i=1}^j m_i\le r$. El piso sale de $\liminf m_i\ge r$ de N261, línea 183. Por (Sufijos) con el sufijo completo, $\mathbb E(rj-S_j)^+=o(j)$. Junto con la convergencia de medias implica $S_j/j\to r$ en primera norma. La identidad en ley $B_j\stackrel{\rm ley}=S_j+Z_j^-$ y la acotación uniforme de las deudas completan la prueba.

Como $Z_i^-$ tiene media convergente a $q$ y la ley local converge a $U$, también hay integrabilidad uniforme de las partes positivas **al muestrear el índice uniformemente entre $1$ y $j$**. En efecto la media de la parte positiva en esa mezcla converge a $r+q=\mathbb E U_0^+$. Esto no da integrabilidad uniforme para todos los índices deterministas.

Una consecuencia puntual más débil sí se obtiene. Por N261, línea 190, y N266, línea 127, el crecimiento de $m_i$ de un índice al siguiente es a lo sumo $o(i^{-1/2})$. Además, por el piso $\liminf m_i\ge r$ y la convergencia de Cesàro recién probada, $\sum_{i\le j}|m_i-r|=o(j)$. En los últimos $\lfloor j^{3/4}\rfloor$ índices antes de $j$ hay uno con $|m_i-r|=o(j^{1/4})$. Al sumar el control de los incrementos hasta $j$ se obtiene $m_j=o(j^{1/4})$.

## 8. Una extensión al contacto y a tasas mayores que uno

Las siguientes comparaciones son adicionales. Su propósito es expresar el signo por el comportamiento de la pared también desde el lado en que los retornos tienen media finita. En esta sección $N_t$ es el contador de saltos de la pared de N255, $A_t$ su premio desde la semilla sola y $R_t$ la distancia de la punta rápida física desde la semilla a esa pared. Esta $R_t$ ya no denota la posición de la punta ordinaria de N261. La definición física tiene sentido para toda tasa $\alpha>0$. El par de contadores que gobierna la distancia consta de avances ordinarios de tasa uno y saltos de pared de tasa $\alpha$. En cero los saltos de pared mantienen la distancia en cero. Al tocar cero se puede reiniciar desde la semilla sola en el borde, tras reanclar la altura. Las alturas de todas las filas estrictamente por encima son inviables en ese instante.

### 8.1. Premio en un contacto a tasa uno

Si $r_*<\infty$, a tasa uno y para cualquier $p$ finito,
$$
  \left(\mathbb E_1\big[|A_t+rN_t-vt|^p\mid R_t=0\big]\right)^{1/p}
      =o(\sqrt t).
 \tag{Contacto exacto}
$$
En el acoplamiento inverso de N256, el contacto significa que el origen mínimo para el destino físico cero no puede llegar a la fila uno. En efecto su punta física rápida permanece encima de la pared o en ella por inducción en los saltos. El contacto equivale a que las dos puntas retrógradas desde los destinos cero y uno todavía estén separadas a edad $t$. Denotemos ese suceso por $I_t$. En la exploración inversa es decreciente en la duración y $\mathbb P(I_t)=p_0(t)\sim1/\sqrt{\pi t}$ por reflexión. El premio $A_t$ y el contador $N_t$ se identifican con $F_t,M_t$ en este mismo acoplamiento. Se usa una identidad de ley por cada horizonte.

Para la parte positiva del exceso basta $L_t(0)^+$ y la transferencia a contactos de N263, líneas 97–127. En esa transferencia, el número de parejas vecinas aún sin reunir en una ventana de $\lceil\sqrt t\rceil$ destinos tiene segunda norma acotada. Para dos brechas, las martingalas de sus probabilidades de supervivencia sólo tienen saltos comunes de signos opuestos por el orden de las puntas. Por tanto la probabilidad conjunta es a lo sumo $p_0(t)^2$. La suma en la ventana y Cauchy–Schwarz permiten usar (Recta-extrema) en orden $2p$.

Para la parte negativa usemos $D_t$ de N266, línea 82, y $p>1$. Sean
$$
 c_p(t)=\left(\frac{\mathbb E[D_t^p\mathbf1_{I_t}]}
                         {t^{p/2}p_0(t)}\right)^{1/p},
 \qquad f_p(t)=\|D_t\|_p/\sqrt t.
$$
Por (Cota-doble), $I_{2t}\subset I_t$ y la independencia de $D'_t(M_t)$ respecto de la primera losa,
$$
 c_p(2t)\le 2^{-1/2}
       \big(p_0(t)/p_0(2t)\big)^{1/p}\,[c_p(t)+f_p(t)].
$$
El coeficiente tiende a $2^{-1/2+1/(2p)}<1$ y $f_p(t)\to0$ por N266. La misma iteración real de §2 da $c_p(t)\to0$, y el orden uno se obtiene por Jensen. La mera división de (Fila-exacta) por la probabilidad del contacto no habría dado este resultado.

### 8.2. Velocidad de una pared más rápida

Para $\alpha>1$ sea $G_+(\alpha)=\lim_{t\to\infty}\mathbb E_\alpha A_t/t$. Este límite existe. En efecto, entre retornos a distancia cero, la distancia $R$ evoluciona como caminata de tasas $1,\alpha$ con deriva hacia cero. Para precisar los tiempos de renovación, pongamos $\delta=\alpha-1$ y hagamos sonar un reloj auxiliar independiente de tasa $\delta$, aceptando sus anillos sólo con $R=0$. Denotemos por $\tau$ el primer anillo aceptado. Por la propiedad fuerte de Markov y el reinicio de la semilla en los contactos, los intervalos sucesivos entre aceptaciones y sus premios son pares independientes de ley común. El tiempo de retorno desde uno tiene cola exponencial para $\alpha>1$ fijo, pues la ausencia de retorno hasta $t$ exige que la diferencia de los dos conteos Poisson aún no haya bajado un nivel. Su media es $1/(\alpha-1)$ por compensación y parada, usando la cola para retirar el corte. En cero, hasta una salida o una aceptación transcurre una exponencial de tasa $1+\delta$. Los saltos de pared mientras se permanece en cero no cambian esa competencia. El número de salidas anteriores a la aceptación es geométrico con media $1/\delta$. Así
$$
 \mathbb E_\alpha\tau=\frac1\delta+\frac1{\delta(\alpha-1)}
          =\frac{\alpha}{\delta^2},\qquad
 \mathbb E_\alpha N_\tau=\alpha\,\mathbb E_\alpha\tau.
$$

El tiempo $\tau$ tiene cola exponencial a tasa fija por la suma geométrica de esperas y excursiones. Para la integrabilidad de los premios se puede realizar el reloj del muro con relojes auxiliares independientes de tasa $\alpha$ por fila, usando en la fila siguiente sólo su primer anillo posterior a la entrada del muro en la actual. Restaurando todos los anillos auxiliares y ordinarios se domina el premio por el máximo directo a destino libre desde cero en un producto de tasa $1+\alpha$. La cota de palabras, con unión sobre las $l+1$ filas posibles tras $l$ premios, da momentos de orden $p$ en norma $O_{\alpha,p}(1+t)$. A tiempo $\tau$ basta separar por intervalos enteros y usar Cauchy–Schwarz y la cola de $\tau$. La ley de grandes números en las aceptaciones y el encierro por las dos aceptaciones adyacentes, dado que $A_t$ es no decreciente, dan el límite casi seguro del cociente. Los momentos a tiempo determinista permiten pasar a la media. Así $G_+(\alpha)=\mathbb E_\alpha A_\tau/\mathbb E_\alpha\tau$.

**Afirmación condicional.** Si $r_*<\infty$, entonces
$$
 G_+(1+\delta)=\beta-r_*\delta+o(\delta),\qquad \delta\downarrow0 .
 \tag{Derivada por la derecha}
$$
En particular las velocidades de ambos lados tienen la misma derivada al empalmar en uno. Para probarlo escribamos $\ell_t=\int_0^t\mathbf1_{\{R_u=0\}}\,du$ y $X_t=A_t+rN_t-vt$. Condicionado el sistema físico, la densidad temporal de la primera aceptación es $\delta e^{-\delta\ell_t}\mathbf1_{\{R_t=0\}}$. Cambiar la tasa de las marcas de pared en la duración fija, sin modificar los relojes interiores, da
$$
 \mathbb E_\alpha |X_\tau|=
 \delta\int_0^\infty
 \mathbb E_1\big[ |X_t|\mathbf1_{\{R_t=0\}}
        \alpha^{N_t}e^{-\delta t-\delta\ell_t}\big]\,dt .
$$
Tomemos $p>2$, $s=p/(p-1)\in(1,2)$ y $\lambda=\alpha^s$. Por Hölder, el primer factor del integrando es $\sqrt t\,\epsilon(t)p_0(t)^{1/p}$ para $t\ge1$ con $\epsilon(t)\to0$, por (Contacto exacto). La potencia $s$ del segundo factor es
$$
 e^{(\lambda-1-s\delta)t}
       \mathbb E_\lambda[\mathbf1_{\{R_t=0\}}e^{-s\delta\ell_t}].
$$

La última esperanza sólo depende de la distancia reflejada, en la que se pueden omitir los saltos del muro en cero que no modifican la distancia. Comparemos sus trayectorias de cero a cero con las de la caminata reflejada de tasas simétricas $\sqrt\lambda,\sqrt\lambda$. En cada una hay tantos saltos ascendentes como descendentes. El producto de cocientes de las tasas de salto es uno. Los factores de espera dan exactamente
$$
 \exp\{-(\sqrt\lambda-1)^2t+(\lambda-\sqrt\lambda)\ell_t\},
$$
pues la tasa de salida en el interior es $1+\lambda$ contra $2\sqrt\lambda$ y en cero es $1$ contra $\sqrt\lambda$. Para $\delta$ pequeño, $\lambda-\sqrt\lambda=s\delta/2+O_s(\delta^2)\le s\delta$. Al incluir el peso $e^{-s\delta\ell_t}$ queda la cota
$$
 \mathbb E_\lambda[\mathbf1_{\{R_t=0\}}e^{-s\delta\ell_t}]
 \le e^{-(\sqrt\lambda-1)^2t}p_0(\sqrt\lambda\,t).
$$
El exponente total de la potencia $s$ es a lo sumo $-c_s\delta^2 t$, ya que
$$
 \lambda-1-s\delta-(\sqrt\lambda-1)^2
      =2((1+\delta)^{s/2}-1)-s\delta
      =-\frac{s(2-s)}4\delta^2+O_s(\delta^3).
$$
Usando $p_0(t)\le C/\sqrt t$ para $t\ge1$ y la cota local de momentos para $t\le1$,
$$
 \mathbb E_\alpha|X_\tau|
     \le C\delta+C\delta\int_1^\infty
           \epsilon(t)e^{-c'_s\delta^2t}\,dt=o(1/\delta).
$$
Se parte en un intervalo inicial fijo y la cola con $\epsilon$ arbitrariamente pequeño. Por las dos fórmulas de medias en $\tau$ queda $|G_+(\alpha)+r\alpha-v|=o(\delta)$, como se quería.

Esta vía permite probar $r_*>0$ si se encuentra una sucesión $\delta\downarrow0$ en la que $(\beta-G_+(1+\delta))/\delta$ sea al menos una constante positiva fija. En efecto, si el extremo fuese infinito ya sería positivo, y en el caso finito rige la derivada demostrada. La misma lógica daría $r_*=+\infty$ si los cocientes fuesen no acotados. El cálculo usa un retorno de media finita para cada tasa mayor que uno y no requiere la derivada de una ley estacionaria. No he establecido la separación pedida. Una comparación estricta a una sola tasa mayor que uno no bastaría sin control adicional de la forma de $G_+$.

## 9. Cortes verificados

Fechas de modificación en Santiago según la tabla de versiones. SHA-256 contrastados con los archivos. Revisión del 15 de diciembre de 2026.

| Archivo | Fecha y huso | SHA-256 |
|---|---|---|
| [N017](../prueba/01_modelo.md) | 2026-12-14 18:43:33-03:00 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| [N019](../prueba/03_equilibrio.md) | 2026-12-14 18:43:54-03:00 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| [N031](../prueba/07_encaje.md) | 2026-12-14 18:56:41-03:00 | `2bdf74abb1464766710f23e4d84746b4193f247d2a4529e364872ca897645854` |
| [N173](../prueba/06_velocidad.md) | 2026-12-14 23:10:56-03:00 | `965f6e6cf985d7514776d2af7f53c957455f964d7be8af33efec848c178861a9` |
| [N251](../alternativas/critica_colas.md) | 2026-12-15 01:37:38-03:00 | `525b9b25b9283aa3a10a59b898e6a2afeb500c1b231b0a5bf4531a6fb787bd49` |
| [N255](../alternativas/pulso.md) | 2026-12-15 01:49:24-03:00 | `00009d36a05fe05a31761508ec27c8394b5a53dbc68226df0a872a294815d334` |
| [N256](../alternativas/tasa_uno.md) | 2026-12-15 01:55:19-03:00 | `2322ab6cc3a5aa54e2db3c41428f7702f7af8c6549e577586ff97513cd3bad3d` |
| [N257](../lecturas/pulso.md) | 2026-12-15 02:01:05-03:00 | `a83ee1c8db3a1b86ce4cbb80a193881482eab272dc78868bb22037f7ca651291` |
| [N258](../lecturas/tasa_uno.md) | 2026-12-15 02:08:39-03:00 | `d9ceeed4388b4ba8f11b49f49d79d3604b1fa3342d3816da88e11c7f4673cd67` |
| [N259](../alternativas/escala_extrema.md) | 2026-12-15 02:09:53-03:00 | `e4f6f24350e868b4e5d7df3865291b09a366706496853f671d613b2674d5ae88` |
| [N261](../lecturas/pulso_dos.md) | 2026-12-15 02:19:25-03:00 | `f9c3934f2033574d4ae4698ffc31af04bd6c815b5913195f24fe536731241618` |
| [N263](../lecturas/escala_extrema.md) | 2026-12-15 02:20:42-03:00 | `da0a63afcdc0ec29a14713647560a9b955a5e49f969e844a11555b73a4dcb584` |
| [N266](../alternativas/fila_exacta.md) | 2026-12-15 02:26:17-03:00 | `643a03b4eee12f400ac0e07d8d3e322f0bd42f91aadb818833a607d1d49c325d` |
