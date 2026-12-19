# De horizontes estacionarios múltiples a una hoja en puntos prefijados

Dictamen y reconstrucción independiente del agente oponer_hueco, 15 de diciembre de 2026, para la línea de densidad fija. Se evalúa el último paso de la propuesta cuantitativa. La comparación conjunta de salidas desde el horizonte es un **insumo para las tasas**. La sección 8 audita de manera independiente la demostración cualitativa completa de N297, incluida esa comparación.

**Fallo.** El argumento impreso al final de §3 de Dauvergne y Zhang v3 necesita corrección. Las rampas propuestas con pendientes auxiliares $a_j=j/(n+1)$ sí concentran las entradas aun con abscisas repetidas o sin separación mínima. Verifiqué la comparación directa de trayectorias. Una cota de la densidad de Cameron–Martin en norma dos basta para pagar el cambio de ley si la comparación inicial admite pesos borelianos de la entrada. Una cota determinista de esa densidad sería falsa. Para el caso más débil de una comparación conjunta sólo contra tests acotados Lipschitz propongo en §6 otra reparación, por un peso Lipschitz de la entrada y colas gaussianas. Las extensiones cuantitativas se mantienen como candidatas hasta otra lectura.

## 1. Convenciones y datos que deben conservarse

En [Dauvergne y Zhang v3, §2.3, (16) y teorema 2.9](https://arxiv.org/pdf/2412.13032v3#page=15), para $1\le i\le n$, $t_i\le t_{i-1}\le\cdots\le t_1=x$, defino
$$
 L_f(t)= f_i(t_i)+\sum_{j=1}^{i-1}
           [f_j(t_j)-f_j(t_{j+1})],\qquad
 U_i(f,x)=\sup_{t_1=x}L_f(t),\qquad
 R_i(f,x)=U_i(f,x)-U_i(f,0).
$$
En los supremos se mantiene el orden de los tiempos. El camino discurre en sentido creciente de la coordenada horizontal y visita las filas en orden decreciente. Se trabaja con $B_j(x)=\sqrt2\,W_j(x)+a_j x$, con $W_j$ brownianos bilaterales estándar independientes anclados en cero. En esta sección $a_1<\cdots<a_n$. Escribo $R_i(x)=R_i(B,x)$.

La comparación exacta con [Busani, Seppäläinen y Sorensen v8, apéndice D, (D.1), definición D.1 y observación D.2](https://arxiv.org/pdf/2203.13242v8#page=63) requiere $\xi_j=a_j/2$. La varianza es **dos** por unidad y la deriva es $2\xi_j$. En efecto para $i\ge2$,
$$
 U_i(f,x)= f_1(x)+\sup_{z\le x}
       \{U_{i-1}((f_2,\ldots,f_i),z)-f_1(z)\}.
$$
La constante de reanclaje de $U_{i-1}$ desaparece al restar el valor en cero. Para entradas ancladas la fórmula restante es exactamente $\Phi$ de (D.1), con $f_1$ en primer lugar. La inducción da toda la lista en el orden de $\Phi^n$. En las muestras usadas aquí los máximos son finitos y continuos en $x$. Una verificación directa consiste en escribir
$$
 L_f(t)= f_1(x)+\sum_{j=2}^i(f_j-f_{j-1})(t_j).
$$
Cada diferencia adyacente tiende a $-\infty$ en el infinito izquierdo por la brecha positiva de derivas, incluso tras añadir las rampas acotadas a tamaño fijo. Sobre compactos de $x$ se excluyen uniformemente tiempos demasiado negativos usando como testigo la diagonal. Los supremos restantes son de funciones continuas sobre símplex compactos variables. También se leen mediante tiempos racionales y por continuidad en el extremo terminal.

Por la ley de la lista, cada $R_i$ es individualmente browniano bilateral de deriva $a_i$ y varianza dos. No se usa independencia entre los $R_i$. El [teorema 2.1 de BSS v8](https://arxiv.org/pdf/2203.13242v8#page=7) conserva la ley conjunta **después** de restar a cada salida su valor en cero si la entrada es independiente del paisaje futuro. Para la retirada de las entradas se requiere la comparación de [DZ v3, proposición 3.8, (22)](https://arxiv.org/html/2412.13032v3#S3), que guarda el horizonte de entrada y las salidas con **nivel absoluto**. La invariancia reanclada por sí sola pierde ese nivel. Sumar una constante al núcleo desplaza todas las salidas y la hoja sin alterar ninguna salida reanclada.

## 2. Dos defectos de las desigualdades finales

Contrasté [DZ v3, §3.4, pp. 23–24](https://arxiv.org/pdf/2412.13032v3#page=23) con [la versión HTML, prueba de la proposición 3.7, párrafo final](https://arxiv.org/html/2412.13032v3#S3.SS4). La cota para $x<x_i$ por $f_1(x)-f_1(x_i)$ es correcta por prolongación en la fila 1. Falla su aplicación a las rampas. Si $x_1<x_i-\varepsilon$ y $i>1$, la rampa de la primera fila tiene pendiente $-2W$ en todo $[x_i-\varepsilon,x_i]$. A la izquierda del ápice la cota puede costar $2W\varepsilon$ y crecer sin límite.

Para $y>x_i$, la suma de supremos escritos de **decrementos** $f_j(z)-f_j(z')$ con $z<z'$ tiene signo incorrecto. Basta $i=1$, $f_1(t)=t$, para que el lado izquierdo sea $y-x_1>0$ y dicha cota sea cero. La versión con incrementos $f_j(z')-f_j(z)$ y $x_i\le z\le z'\le y$ se demuestra cortando en $x_i$ y completando allí las filas inferiores con tramos de longitud cero. Sirve a la derecha. Para ambos lados uso a continuación un único argumento que evita la afirmación errónea de monotonicidad y controla explícitamente el tamaño de la lista. Los defectos localizados son reparables para (29) y (30). Este dictamen no considera reabierto por ello el teorema cualitativo.

## 3. Comparación de todas las trayectorias de la rampa

Supongamos $1\le n\le v$, $v$ grande, y $-v\le x_1\le\cdots\le x_n\le v$. Se ordenan las parejas por la abscisa inicial, sin ordenar las finales $y_j$ ni exigir que sean distintas. Tomemos
$$
 a_j=\frac{j}{n+1},\qquad \varepsilon=v^{-100},\qquad
 W=v^{200},\qquad D=W\varepsilon=v^{100}.
$$
A cada $B_j$ se suma la función continua $\phi_j$ anclada en cero con derivada $jW$ en $(x_j-\varepsilon,x_j)$, $-2jW$ en $(x_j,x_n+1)$ y cero fuera. Escribo $Q_i(x)=R_i(B+\phi,x)$ y $C_i=\phi_i(-\infty)$, constante finita que puede ser no nula.

**Cálculo determinista.** Para una lista $t$ denoto por $\lambda(s)$ la fila activa, igual a $i$ para $s<t_i$ y a $j$ entre $t_{j+1}$ y $t_j$. Los cambios instantáneos son irrelevantes para la integral. Entonces
$$
 L_\phi(t)= C_i+\int_{-\infty}^x\phi'_{\lambda(s)}(s)\,ds.
$$
Si $s<s'$ son dos instantes de derivada positiva, $\lambda(s)\ge\lambda(s')$. En consecuencia
$$
 s>x_{\lambda(s)}-\varepsilon,\qquad
 s'<x_{\lambda(s')}\le x_{\lambda(s)},\qquad s'-s<\varepsilon .
$$
El conjunto de tiempos de derivada positiva tiene diámetro y medida a lo sumo $\varepsilon$, aun si los intervalos positivos se solapan o coinciden. La contribución positiva máxima es $iD$, alcanzada sin pérdida negativa en la diagonal $t_i=\cdots=t_1=x_i$. Si $t_i\le x_i-\varepsilon$ la fila $i$ no aporta ninguna longitud positiva y el tope baja a $(i-1)D$. Si $t_1\ge x_i+\varepsilon$, en todo $(x_i,x_i+\varepsilon)$ la fila activa tiene pendiente a lo sumo $-2W$ porque su índice es $\le i$ y $\varepsilon\le1$. Así para cada lista,
$$
 L_\phi(t)-\phi_i(x_i)\le 0,\qquad
 L_\phi(t)-\phi_i(x_i)\le -D
 \quad\text{si }t_i\le x_i-\varepsilon
                   \ \text{o}\ t_1\ge x_i+\varepsilon .
 \tag{Rampa}
$$
Para $i=1$ se interpreta $t_i=t_1$. La cota para $t_1\le x_i-\varepsilon$ está incluida por el orden. La referencia diagonal para la suma es $B_i(x_i)+\phi_i(x_i)$, inferior o igual al supremo de esa suma en $x_i$. No es necesario seleccionar un maximizador.

**Controles uniformes de las curvas ordinarias.** Las afirmaciones de alta probabilidad en lo que sigue admiten una excepción $C_m v^{-m}$ para cada $m$ fijo. Para $\delta=1/(n+1)$,
$$
 0\le U_i(B,0)
   \le \sum_{j=2}^i\sup_{s\le0}(B_j(s)-B_{j-1}(s)).
$$
Cada sumando tiene cola $\exp(-\delta h/2)$ en $h>0$ porque en tiempo invertido el proceso es browniano de varianza cuatro y deriva $-\delta$. Para verlo se detiene la martingala $\exp((\delta/2)(B_j(-t)-B_{j-1}(-t)))$ al alcanzar $h$ o un tiempo determinista y se pasa al límite por dominación por $e^{\delta h/2}$, con límite cero si nunca se alcanza $h$. No se multiplican leyes de sumandos adyacentes. La unión para $h=v^3$ da $U_i(B,0)\le v^4$ para todo $i$ con alta probabilidad. También, simultáneamente,
$$
 \sup_{x\in\mathbb R}(R_i(x)-2|x|)\le v^3,\qquad
 |R_i(x_i)|+|B_i(x_i)|\le 2v^3 .
$$
La primera cota se prueba con la misma martingala en ambas ramas, ahora con varianza dos y deriva de módulo favorable al menos uno. La segunda es gaussiana. Por tanto para cualquier lista con extremo $x$,
$$
 L_B(t)-B_i(x_i)\le 2|x|+3v^4.
$$

En las $n^2$ ventanas formadas por cada curva $B_j$ y cada intervalo $[x_i-\varepsilon,x_i+\varepsilon]$, la oscilación es a lo sumo $v^{-45}$ simultáneamente con alta probabilidad, por reflexión gaussiana y $\varepsilon=v^{-100}$. Para toda lista que permanece en esa ventana se tiene $L_B(t)-B_i(x_i)\le i v^{-45}\le v^{-44}$. Si el extremo está en la ventana pero la lista no permanece allí, entonces $t_i\le x_i-\varepsilon$ y se aplica (Rampa) con la cota global de $L_B$. Restar la misma constante de reanclaje en los dos extremos da las dos desigualdades siguientes, simultáneas en $i$ y en todos los $x$ correspondientes,
$$
 \begin{aligned}
 Q_i(x)-Q_i(x_i)&\le 2|x|-D/2,
                           &&|x-x_i|\ge\varepsilon,\\
 0\le\sup_{|x-x_i|\le\varepsilon}
       (Q_i(x)-Q_i(x_i))&\le v^{-44}. &&
 \end{aligned}
 \tag{Puntas}
$$
La segunda cota es unilateral. La salida de una rampa puede caer macroscópicamente en la misma ventana. La primera cota contiene un peso lineal indispensable en el infinito. Las listas cercanas a ganar que quedan en la ventana son las que se comparan allí con la diagonal, o bien las que compiten en el problema con la penalización espacial del campo.

Para utilizar más abajo una ventana limitada también vale $|Q_i(x_i)|\le v^{204}$ con alta probabilidad. En efecto para toda lista y todo extremo $|L_\phi(t)|\le |C_i|+2nW(2v+2)\le C v^{202}$ por el intervalo común de actividad y $\phi_i(0)=0$. Esto acota $|U_i(B+\phi,x)-U_i(B,x)|$ uniformemente en $x$ y se resta el ancla.

**Alcance respecto de las pendientes.** En la prueba cualitativa de DZ se pueden dejar fijos $n,x_i$ y las derivas $a_i=i$, con $W=\varepsilon^{-2}$ y $\varepsilon\downarrow0$. El control global con $2n|x|$ da un residuo aleatorio finito independiente de $\varepsilon$, mientras que las oscilaciones se anulan por continuidad. Esto prueba (29) y (30) en ese caso. En nuestra versión cuantitativa el espaciamiento $1/(n+1)$ entre derivas auxiliares es crucial para el cálculo uniforme de $U_i(B,0)$.

Hay un contraejemplo a la uniformidad en **todas** las derivas estrictamente crecientes acotadas. Sean $n=2$, $x_1=0$, $x_2=1$, $a_1=1/2$, $a_2=1/2+e^{-v}$. En $s\le-\varepsilon$ las rampas son constantes. El supremo de $B_2-B_1$ en ese semieje, menos el valor en $-\varepsilon$, supera $v^{300}$ con probabilidad $\exp(-e^{-v}v^{300}/2)\to1$. En $[-\varepsilon,1]$ el supremo en módulo de las dos rampas es $O(v^{200})$ y el de los brownianos es ajustado. Así con probabilidad tendiente a uno el máximo corrido de $B_2+\phi_2-B_1-\phi_1$ es el mismo en cero y en uno, alcanzado antes de $-\varepsilon$. Por (D.1),
$$
 Q_2(1)-Q_2(0)=B_1(1)-2W
$$
en ese evento. Se pierde la segunda punta. La elección auxiliar $j/(n+1)$ evita este problema para cualquier separación de las **posiciones**.

## 4. De las puntas a los valores del núcleo

Sea $P$ la sección del paisaje de duración uno o el núcleo crudo $P=P_{T,r,\theta}$ de N288, líneas 7–20, con $T\ge v^{1200}$, en las unidades $\sigma,\tau$ de N156. Se usa $-\infty$ sin acceso. El parámetro de tamaño $v$ no designa aquí la velocidad del equilibrio, escrita $v(r)$ con argumento. Tomemos $|x_i|,|y_i|\le v$, precio en compacto interior y fase determinista arbitraria. Se necesitan tres controles de los campos, simultáneos en $i$, con excepción $C_m v^{-m}$ para todo $m>0$,
$$
 \begin{aligned}
 P(x;y_i)&\le v^4-4|x| \quad(x\in\mathbb R),\\
 P(x_i;y_i)&\ge-v^4,\\
 \sup_{|x-x_i|\le\varepsilon}|P(x;y_i)-P(x_i;y_i)|
                &\le v^{-20}.
 \end{aligned}
 \tag{Campo}
$$
Verifico su reducción a los estimados de compacidad. Para el paisaje se usan [DOV v7, proposición 10.5 y corolario 10.7](https://arxiv.org/pdf/1812.00309v7#page=57). En duración uno la cota global del residuo parabólico es $Z\log^2(C+|x|+|y|)$ con $Z$ de todos los momentos. Sobre $Z\le v$ basta absorber el crecimiento logarítmico en la parábola para $|x|\ge 2v+10$ y usar la cota directa en el resto. Para el módulo local se usa la proposición con caja de radio $2v+2$, duración al menos uno y distancia temporal cero. El módulo del residuo queda acotado por $C v\sqrt{\varepsilon\log((8v+8)/\varepsilon)}$ salvo costo rápido por la cola de la constante de esa proposición. La parábola añade $O(v\varepsilon)$.

En OSBD el mayorante global viene de (Tramo), N001, líneas 24–30, trasladando el eje para terminar en la fila de $y_i$ y eligiendo el descuento grande según las cotas de $\sigma,\tau$ y sus inversas. Se obtiene $P(x;y_i)\le Z_i-4|x-y_i|$ con normas de todo orden de $Z_i$ uniformes. Se absorben los redondeos en $Z_i$ y se hace unión sobre $i$.

**El tamaño de la ventana importa.** (Puente-E) de N001, líneas 97–117, ofrece uniformidad a radio **fijo**. Para las otras dos líneas de (Campo) centramos cada pareja por separado. Pongamos
$$
 c_i'=c+\tau T^{-1/3}(y_i-x_i),\qquad r_i'=(v')^{-1}(c_i').
$$
Son parámetros de un compacto interior ligeramente ampliado y $|r_i'-r|\le C v T^{-1/3}$ por la curvatura positiva. Con $k(x)=\lfloor\theta+\tau T^{2/3}x\rfloor$, $j_i=\lfloor\theta+cT+\tau T^{2/3}y_i\rfloor$, se tiene $j_i-k(x_i)=c_i'T+O(1)$. Tras trasladar las filas por $-k(x_i)$ el nuevo extremo inicial es de coordenada acotada, y de módulo $O(\varepsilon+T^{-2/3})$ en la ventana, mientras que el final se aparta de la característica en $O(1)$ filas. Para todos los $x$ de esa ventana se usa **el mismo** $r_i'$. El cambio de numerador, antes de dividir por $\sigma T^{1/3}$, es
$$
 (r-r_i')(j_i-k(x))-T(v(r)-v(r_i')).
$$
En $x_i$ cuesta $O(v^2)$ en unidades de altura por expansión en $r_i'$. Su oscilación corregida es $O(v(\varepsilon+T^{-2/3}))$. Los factores de escala y los inversos están uniformemente acotados.

A precio $r_i'$ se usa (Puente-E) en un compacto fijo trasladado y el acceso simultáneo de N001, líneas 185–189. Para el módulo de los valores con piso en ese compacto, N001, líneas 158–196, da en toda norma $p$ fija
$$
 C_p\big((\varepsilon+T^{-2/3})^{1/4}+T^{-1/40}\big)
$$
para la oscilación en la ventana indicada. En detalle, los máximos de incrementos entre vecinos diádicos a escala $2^{-k}$ cuestan $C_q2^{-k(1/3-4/q)}$ en norma $q\ge\max(p,48)$. Se suman desde el paso comparable al ancho de la ventana hasta la malla terminal y se agrega el error de interpolación. Si la ventana es más pequeña que el último paso se usa directamente ese paso. Esto vale también para las coordenadas que representan exactamente las filas redondeadas. Se recupera el valor sin piso en el evento de acceso. Como $\varepsilon^{1/4}=v^{-25}$ y $T^{-1/40}\le v^{-30}$, Markov con orden suficientemente alto y unión sobre $n\le v$ concluyen (Campo). Las uniformidades son exteriores sobre los parámetros deterministas.

**Consecuencia.** Para cualquier perfil múltiple $q=(q_i)$ que satisfaga las dos desigualdades de (Puntas) con $D/2$ reemplazado por $D/4$ y $v^{-44}$ por $v^{-20}$, se tiene en (Campo)
$$
 0\le (P q_i)(y_i)-q_i(x_i)-P(x_i;y_i)
 \le 2v^{-20}\qquad (1\le i\le n).
 \tag{Evaluación}
$$
En efecto el competidor $x_i$ es viable y los puntos exteriores a la ventana pierden al menos $D/4-2v^4>0$ frente a él. En la ventana se suman las dos cotas superiores de oscilación. La demostración usa supremos y admite celdas semiabiertas y abscisas repetidas. El control de coincidencia del valor crudo con el valor con piso en los puntos de evaluación permite emplear este último para tests reales aun cuando la falta de acceso tenga probabilidad positiva a $T$ finito.

## 5. Densidad de la entrada y tipo de comparación suficiente

Denotemos por $\mu$ la ley del horizonte ordinario $R$ y por $\mu_\phi$ la del horizonte $Q$ de §3. Se toma el campo independiente de la entrada en cada experimento. Con
$$
 E=\sum_{j=1}^n\int_{\mathbb R}(\phi'_j)^2
    =W^2\sum_{j=1}^n j^2(\varepsilon+4(x_n+1-x_j))
    \le C v^{404},
$$
la densidad de las curvas inclinadas respecto de las originales es
$$
 Z_\phi(B)=\exp\left(
   \tfrac12\sum_j\int\phi'_j\,d(B_j-a_j\,\mathrm{id})
                        -E/4\right),\qquad
 \|Z_\phi\|_2=e^{E/4}.
$$
Basta partir en los puntos de cambio de pendiente y en cero. Los incrementos son gaussianos independientes con varianza dos por unidad, los puentes no cambian y cada cociente de densidades normales aporta el término indicado. La varianza del término lineal del exponente es $E/2$. En particular, para $Z=d\mu_\phi/d\mu$, al condicionar $Z_\phi$ en $R$ se tiene $\|Z\|_2\le e^{E/4}$. **No hay cota puntual finita** ni siquiera en el horizonte. Si existiera, la densidad de la proyección a la primera curva estaría acotada por la misma constante y allí $R_1=B_1$, $Q_1=B_1+\phi_1$, con una densidad lognormal no acotada.

Para $P=A$ finito o $P=\mathcal L$ de referencia, escribamos
$$
 Y_P(q)=((Pq_i)(y_i))_{i=1}^n,\qquad
 b(q)=(q_i(x_i))_{i=1}^n.
$$
Un insumo suficiente es que para cada test $\psi$ acotado por uno y $1$-Lipschitz en norma máxima,
$$
 \int \big|\,\mathbb E_A\psi(Y_A(q)-b(q))
         -\mathbb E_{\mathcal L}\psi(Y_{\mathcal L}(q)-b(q))\,\big|\,d\mu(q)
 \le \rho .
 \tag{Condicional}
$$
Es equivalente a comparar esas medias ponderadas por cualquier función boreliana del horizonte de módulo a lo sumo uno. Se puede tomar el signo de la diferencia porque se integran las leyes independientes de los campos a $q$ fijo. Es indispensable que el peso, si se permite, pueda depender del horizonte **original**. En un telescopio por losas, una cota sólo promediada contra el perfil en el inicio de la losa intermedia no autoriza sustituir allí arbitrariamente un peso del perfil inicial.

La diferencia dentro de la integral está acotada en módulo por dos. Por Cauchy–Schwarz con $Z$ se obtiene un error a entrada inclinada de a lo sumo $e^{E/4}\sqrt{2\rho}$. Aplicando (Evaluación) en los dos experimentos independientes, con las excepciones de (Puntas) bajo $\mu_\phi$ y de (Campo) bajo las leyes de los campos, se obtiene
$$
 d_{\rm BL}\left(\mathcal L_{\rm ley}\big((A^{\rm fin}(x_i;y_i))_i\big),
                 \mathcal L_{\rm ley}\big((\mathcal L(x_i,0;y_i,1))_i\big)\right)
 \le C v^{-20}+e^{C v^{404}}\sqrt{\rho}.
 \tag{Hoja con pesos}
$$
Aquí $A^{\rm fin}$ significa que se usa $H^+$ en las evaluaciones finales, conservando el núcleo sin piso en la acción sobre la entrada. El mismo cálculo se hace con un valor real cualquiera en las fallas de acceso.

Si la comparación sólo admite tests suaves en la salida, se puede usar la convolución de $\psi$ por un producto de densidades suaves de soporte $[-v^{-21},v^{-21}]$ en cada coordenada, y después trasladar por $b(q)$. El error uniforme es $\le v^{-21}$ en norma máxima del argumento. Cada derivada de orden fijo $k$ queda acotada por $C_k v^{21k}$, también para coordenadas repetidas. Sumar derivadas a un orden fijo sólo cuesta potencias de $v$. Se quita la regularización **después** de cambiar a la probabilidad inclinada, donde cuesta $2v^{-21}$ en las dos leyes juntas. Pagar ese error de suavizado antes del cambio multiplicándolo por $e^{C v^{404}}$ destruiría la estimación.

## 6. Alternativa propuesta con pesos Lipschitz en una ventana

Una comparación conjunta acotada Lipschitz de $(R,Y_A(R))$ y $(R,Y_{\mathcal L}(R))$ no permite insertar directamente la densidad boreliana $Z$. Se puede condicionar de manera suave en un suceso observable de suficiente masa. Presento una versión que sólo lee un número polinómico de valores de la entrada.

Sean $L=v^{410}$ y $\gamma=v^{-21}$. Tomemos una lista finita $\mathcal D$ en $[-L,L]$ que contenga los extremos, todos los $x_i,x_i-\varepsilon,x_i+\varepsilon$ y una malla de paso a lo sumo $h=v^{-600}$. Basta una lista de $O(v^{1010}+v)$ posiciones. Para cada $q$ definimos tres funcionales,
$$
 \begin{aligned}
 U(q)&=\max_i |q_i(x_i)|,\\
 V(q)&=\max_{\substack{i,\,x\in\mathcal D\\ |x-x_i|\ge\varepsilon}}
           \{q_i(x)-q_i(x_i)-2|x|\},\\
 N(q)&=\max_{\substack{i,\,x\in\mathcal D\\ |x-x_i|\le\varepsilon}}
           \{q_i(x)-q_i(x_i)\}.
 \end{aligned}
$$
Son Lipschitz de constante a lo sumo dos en la norma máxima de los datos. Para $a<b$ sea $c_{a,b}$ igual a uno en $(-\infty,a]$, cero en $[b,\infty)$ y lineal entre ambos valores. Tomemos el peso
$$
 W_*(q)=c_{v^{204},2v^{204}}(U(q))\,
        c_{-D/2,-D/3}(V(q))\,
        c_{\gamma,2\gamma}(N(q)).
$$
Es de módulo a lo sumo uno y de constante Lipschitz $O(v^{21})$. Por §3, $\int W_*\,d\mu_\phi\ge1/2$ para $v$ grande. Entonces
$$
 p_*=\int W_*\,d\mu\ge
    \frac{(\int W_*\,d\mu_\phi)^2}{\|Z\|_2^2}
       \ge \tfrac14 e^{-E/2},
$$
usando $W_*^2\le W_*$. Es la única vez en esta variante en que se necesita el cambio de ley de las curvas.

Bajo $\mu$, cada curva tiene ley browniana de varianza dos y deriva en $(0,1)$. Salvo probabilidad $\le C e^{-c v^{410}}$ se cumplen simultáneamente dos controles.

1. En cada intervalo entre nodos consecutivos las oscilaciones de todas las curvas son a lo sumo $\gamma$. En efecto el error por curva e intervalo es $\le C\exp(-c\gamma^2/h)=C\exp(-c v^{558})$ por reflexión, absorbente de la cantidad polinómica de intervalos y curvas.
2. Para todo $i$ y $|x|\ge L$ se tiene $q_i(x)\le 3|x|/2$. Basta sumar en semianillos diádicos de radios $2^kL$ la cota de reflexión para el máximo centrado hasta radio $2^{k+1}L$ contra el umbral $2^kL/2$.

En ese evento, si $W_*(q)>0$, las tres condiciones de la malla se extienden al continuo. Dentro de la ventana de radio $\varepsilon$ la pérdida superior es a lo sumo $3\gamma\le v^{-20}$. Fuera, pero hasta $L$, queda $2|x|-D/3+\gamma+2h\le 2|x|-D/4$ y se puede usar un nodo del mismo lado de la frontera porque la malla contiene las fronteras. Más allá de $L$, $3|x|/2+2v^{204}\le2|x|-D/4$. Por tanto bajo la ley $W_*\,d\mu/p_*$ las hipótesis de (Evaluación) fallan con probabilidad $\le C e^{-c v^{410}}/p_*$, menor que cualquier potencia. El fallo de (Campo) se paga a su probabilidad **original**, sin dividir por $p_*$, porque el campo es independiente del horizonte y el peso depende sólo de éste.

Si la distancia acotada Lipschitz conjunta para $(R|_{\mathcal D},Y_P(R))$, en norma máxima, es $\le\rho$, el test
$$
 (q,z)\longmapsto W_*(q)\psi(z-b(q))
$$
cuesta $C v^{21}\rho$ por la regla del producto. Dividimos la comparación por la masa $p_*$, común a las dos leyes. Con (Evaluación) se obtiene así la alternativa
$$
 d_{\rm BL}(\text{hoja de OSBD en la lista},\text{paisaje en la lista})
 \le C v^{-20}+e^{C v^{404}}\rho .
 \tag{Hoja con ventana}
$$
Si se conoce la comparación conjunta con la entrada continua en norma uniforme sobre la ventana puede emplearse directamente la restricción a $\mathcal D$. Si el insumo es de tests suaves de la salida y Lipschitz en la entrada se puede regularizar sólo $\psi$ como en §5 y retirar el suavizado tras dividir por la masa común. Una comparación de las salidas marginales separadas, o sin la entrada conjunta, no es el insumo usado aquí.

## 7. Elección de las escalas y mejoras candidatas del costo

Supongamos que para algún $\alpha>0$ se ha probado el insumo de §5 o §6 con $\rho\le C l^{-\alpha}$ cuando $T\ge\exp(l^A)$ y $l$ es suficientemente grande. Se admite un factor polinómico en $v$ y las condiciones indicadas sobre los tests. Hace falta uniformidad para $n\le v$, $|x_i|,|y_i|\le v$, las pendientes $j/(n+1)$ y, si se usa §6, los tamaños polinómicos de su ventana y malla. En particular, la dependencia sin cuantificar en los datos de las constantes de [DZ, proposición 3.9 y §4](https://arxiv.org/pdf/2412.13032v3#page=24) no establece ese insumo.

Con $l=\exp(v^{405})$ ambos errores de comparación, incluida la raíz de §5, absorben $e^{C v^{404}}$ y cualquier potencia de $v$. Se puede tomar $T\ge\exp(\exp(v^{406}))$, que implica $T\ge\exp(l^A)$ para $v$ grande. Resulta $O(v^{-20})$ para la distancia de las listas de una sola hoja en esos parámetros. En particular $v=(\log\log T)^{1/406}$ es admisible para $T$ suficientemente grande. El paso al campo de tiempos múltiples requeriría además una discretización, composición y suma de errores. No se demuestra aquí una tasa del campo ni el insumo de horizonte múltiple.

### 7.1. Mantener ventanas estrechas y acortar el descenso

En §3 se puede usar pendiente $-2W$ en la fila $j$ sólo sobre la unión de los intervalos $[x_k,x_k+\varepsilon]$ para $k\ge j$, y cero en el resto a la derecha de $x_j$. Durante $(x_i,x_i+\varepsilon)$ toda fila activa de una lista que empieza en $i$ tiene índice $j\le i$, por lo que (Rampa) sigue siendo cierta. La pendiente se asigna una sola vez en la unión, aunque haya intervalos repetidos. Ahora
$$
 E\le W^2\varepsilon\sum_{j=1}^n(j^2+4(n-j+1))
       \le C W^2\varepsilon v^3.
$$
El exponente de la energía baja a 303 con $W=v^{200}$, o a 113 con $W=v^{105}$. En el segundo caso $D=v^5$ aún domina todos los errores $O(v^4)$ de las comparaciones. La tolerancia final de hoja se conserva.

### 7.2. Rampas de ancho uno y error de hoja de orden inverso

Si se busca sólo un error $O(v^{-1})$ en la lista, una variante reduce considerablemente la energía. Propongo usar
$$
 W=v^4,\qquad
 \phi'_j=jW\ \text{en }(x_j-1,x_j),\qquad
 \phi'_j=-2W\ \text{en }(x_j,x_n+1)
$$
con derivada nula en el resto y anclaje en cero. La energía es $O(v^{11})$. Definamos para cada lista con extremo $x=t_1$
$$
 r_*=\max\{(x_i-t_i)_+,(x-x_i)_+\}.
$$
La longitud total positiva es a lo sumo uno y la parte positiva en la fila $i$ a lo sumo $1-\min((x_i-t_i)_+,1)$. El resto se paga a precio a lo sumo $(i-1)W$. A la derecha de $x_i$ se pierde $2W\min((x-x_i)_+,1)$ como mínimo. Así
$$
 L_\phi(t)-\phi_i(x_i)\le -W\min(r_*,1).
$$
En §3 se puede bajar el umbral de cada supremo adyacente a $v^2$ y obtener $U_i(B,0)\le v^3$ con el mismo tipo de excepción. También en (Campo) se puede usar $v^3$ en las dos primeras líneas pues los cambios deterministas cuestan $O(v^2)$. Para $r_*\ge1$ la ventaja de una lista frente a la diagonal, incluyendo el campo, se acota por $-W+Cv^3-2|x|<0$.

Para $r_*\le1$ el camino entero que aporta incrementos, a partir de $t_i$, está en $[x_i-r_*,x_i+r_*]$. Con excepción de cualquier orden se tiene simultáneamente, para todo $i$ y toda lista en ese caso,
$$
 L_B(t)-B_i(x_i)\le C v^{1+1/20} r_*^{9/20}.
$$
Se usan las seminormas de Hölder de exponente $9/20$ de cada curva en las ventanas de radio uno. Sus normas de todo orden están acotadas, sumando en mallas diádicas las normas de orden $p>20$ de los máximos de incrementos multiplicadas por $2^{9k/20}$ a nivel $k$, y aumentando $p$ si se desea. Se exige a cada seminorma ser a lo sumo $v^{1/20}$ y se toma unión sobre $n^2$ elecciones. La suma de a lo sumo $n$ incrementos de la lista paga otro factor $v$.

En el mismo régimen de $T$, la demostración de §4 da con excepción rápida
$$
 P(x;y_i)-P(x_i;y_i)
 \le C v^{1/20}(|x-x_i|^{1/4}+T^{-1/40})
              + C v(|x-x_i|+T^{-2/3})
 \quad (|x-x_i|\le1).
$$
Para ver la simultaneidad, en OSBD se usa el eje de $r_i'$ y se suman los máximos de aristas diádicas multiplicados por $2^{k/4}$, en orden $p>48$. La razón de la serie es $2^{-(1/3-4/p-1/4)}<1$. El encadenamiento da la seminorma hasta el último nivel y el error uniforme $O_{L^p}(T^{-1/40})$ incluye pasos menores y la comparación con el campo crudo. La unión en $i$ y Markov permiten la tolerancia $v^{1/20}$. En el paisaje se usa la proposición 10.5 de DOV como antes, a umbral $v^{1/40}$, absorbiendo el logaritmo de la caja y del paso en $v^{1/20}|x-x_i|^{1/4}$. El término lineal cubre la parábola.

Se absorbe $C v r_*$ en $W r_*/4$ y se usa, para $0<\beta<1$,
$$
 \sup_{r\ge0}(b r^\beta-Wr/4)\le
              C_\beta b^{1/(1-\beta)}W^{-\beta/(1-\beta)}.
$$
La contribución browniana con $\beta=9/20$ es $O(v^{-15/11})$ y la del campo con $\beta=1/4$ es $O(v^{-19/15})$. Los errores de red son menores. Concluimos (Evaluación) para la entrada inclinada con costo $O(v^{-1})$ con alta probabilidad. En la comparación de §5 basta $e^{C v^{11}}\sqrt\rho$ como segundo término. Bajo su hipótesis de tasa uniforme se puede tomar $l=\exp(v^{12})$, $T\ge\exp(\exp(v^{13}))$.

También se puede implementar §6 con este costo de energía. En la comparación **sin campo**, para $|x-x_i|\le1$ y $r_*\le1$ se conserva $-W r_*/2$ tras absorber el término browniano, de modo que
$$
 Q_i(x)-Q_i(x_i)+(W/2)|x-x_i|\le C v^{-15/11}.
$$
Para $r_*\ge1$ y $|x-x_i|\le1$ el mismo límite superior vale por la pérdida $-W+O(v^3)$. Para $|x-x_i|\ge1$ se tiene $Q_i(x)-Q_i(x_i)-2|x|\le-W/2$. Además $|Q_i(x_i)|\le v^7$ con alta probabilidad por la integral de pendientes. En §6 se toma $L=v^{14}$, $h=v^{-24}$, $\gamma=v^{-1}$ y las fronteras $x_i\pm1$. Se cambia $v^{204}$ por $v^7$, $D$ por $W$, y $N(q)$ por el máximo dentro de esas fronteras de $q_i(x)-q_i(x_i)+(W/2)|x-x_i|$. En la extensión desde los nodos se añade $Wh/2\le\gamma$ a la oscilación browniana, y la probabilidad de fallo previo al peso es a lo sumo $C\exp(-c v^{14})$ porque $\gamma^2/h=v^{22}$. Para los perfiles aceptados, en la ventana de radio uno queda un incremento a lo sumo $4v^{-1}-(W/2)|x-x_i|$. Absorbiendo la variación del campo como antes se recupera un costo de evaluación $O(v^{-1})$. La malla tiene $O(v^{38})$ puntos y la comparación conjunta se multiplica por $e^{C v^{11}}$.

## 8. Segunda lectura de N297

Leí después la versión N297 de la prueba cualitativa de unicidad. El fallo de esta lectura es **favorable** bajo (Transición), las hipótesis geométricas de 70 y las propiedades de la referencia citadas allí. No detecté una objeción sustantiva al paso de las transiciones al campo en esa versión. Distingo este veredicto de las propuestas cuantitativas anteriores.

### 8.1. Concentración cualitativa, líneas 219–250

La rampa de N297 se anula a la izquierda y la estimación de §7.2 vale aquí sin la constante $C_i$. Para cada lista el valor de la rampa es la integral desde $-\infty$ de la pendiente de la fila activa, pues la primera contribución es $\phi_i(p_i)$. Los instantes de contribución positiva quedan todos en un intervalo de ancho uno por el orden inverso de las filas. Si la longitud positiva en la fila $i$ es $l_i$ y la total es $l$, su contribución es a lo sumo $W((i-1)l+l_i)$, con $l\le1$ y $l_i\le1-\min((x_i-p_i)_+,1)$. En $[x_i,x_i+1]$ toda fila con índice $\le i$ tiene pendiente $-2W$ salvo en extremos. La diagonal constante en $x_i$ recoge $iW$. Esto cubre también $i=1$, cambios simultáneos y todos los empates entre los $x_j$.

En una misma realización de $B$ y del núcleo se restan los dos supremos modificados, de extremos respectivos libres y fijos en $x_i$. El término $-U_i(B+\phi,0)$ de la definición de perfil utilizado en este dictamen, es decir, la constante de reanclaje, se cancela en la diferencia, al igual que $-iW$. En la notación de N297 la constante es $-(B+\phi)[i,0]$. Antes de la modificación ambos supremos están acotados superiormente por finitud de $B[i,0]$, crecimiento lineal de $U_i$ y (Global). La diagonal da siempre un piso finito independiente de $W$ tras sustraer $iW$. Fuera de $r_p<\epsilon$ se pierde al menos $W\min(\epsilon,1)$. Dentro, la parte original dista del valor diagonal a lo sumo por la suma de los módulos de las curvas en $[x_i-\epsilon,x_i+\epsilon]$ y, en el primer supremo, el módulo de la columna del núcleo. Esa suma se anula al enviar $\epsilon$ a cero con $k$ fijo. El orden de los límites es válido muestra por muestra. La convergencia alcanza las listas completas de alturas, no sólo una coordenada.

El cambio de ley de $B$ es legítimo porque (Acciones) incluye $B$ y, por consiguiente, se puede integrar cualquier test boreliano acotado de la pareja contra la densidad integrable de la primera variable. Se puede truncar la densidad antes de pasar al límite por convergencia dominada. Añadir una constante distinta a cada fila sólo agrega la de la fila inicial al valor de la lista. La constante se cancela al reanclar. Bajo la ley inclinada, la entrada sigue siendo independiente de la hoja y se puede restar su valor en $x_i$ al vector observado. Alcanzada la igualdad de leyes para cada $W$, basta una sucesión determinista $W\to\infty$. Esta prueba verifica la corrección cualitativa del defecto de §2 sin necesidad de tasas ni de brechas uniformes entre derivas.

### 8.2. Identificación de columnas y del horizonte, líneas 5–80

* La composición simultánea recupera cada consulta a tiempos no consecutivos a partir de la lista de hojas entre tiempos consecutivos. Sus leyes conjuntas son productos. Basta supremizar en posiciones intermedias racionales porque a tiempos fijos hay continuidad en las coordenadas espaciales. Al pasar a duración uno se cambia físicamente el marco de las dos leyes y se utiliza sólo la invariancia de escala de la referencia. La hipótesis (Par) se conserva en esas unidades.
* Una entrada continua linealmente acotada o continua en un intervalo compacto e inactiva fuera se recupera con listas crecientes de puntos densos en su dominio. A tiempos fijos, la supremización se restringe por la parábola y da una salida continua. La igualdad en la ley de la salida completa a entrada fija se puede aplicar al condicionar en los datos exteriores. La ley de columna a destino fijo se recupera probando que la salida de una lista de espigas de alturas $-b_j$ está por debajo de cero, lo que da la función de distribución conjunta de esa columna en los puntos de la lista.
* Comprobé el orden de variables de la columna en [DOV v7, definición 8.1](https://arxiv.org/pdf/1812.00309v7#page=40) y [definición 10.1 y lema 10.2](https://arxiv.org/pdf/1812.00309v7#page=54). La simetría de inversión da $(x,t;y,1)\mapsto(-y,-1;-x,-t)$, y la traslación horizontal da el argumento $(y-x)/w^{2/3}$. Para la curva parabólica $\mathfrak A$, la estacionariedad de $\mathfrak A(s)+s^2$ implica
$$
 \mathfrak A(b-t)-\mathfrak A(b)\ \stackrel{\rm ley}=
 \mathfrak A(1-t)-\mathfrak A(1)+2(b-1)t
$$
como perfiles en $[-1,1]$. Contrasté [Dauvergne v4, pp. 2–4, ecuación (1) y corolario 1.3](https://arxiv.org/pdf/2302.00097v4#page=3). Para una curva y tiempo dos el cociente de densidades está acotado respecto del browniano de varianza dos. La dominación es para la versión parabólica centrada en cero. Al aplicar la función medible que resta el valor en uno e invierte el intervalo, el proceso de referencia se vuelve bilateral anclado con ramas independientes. Añadir el término lineal da (Columna). Al deshacer la escala la deriva en módulo es a lo sumo $2w^{-1/3}+2|y-z|/w$.
* La ley de (Horizonte) y su reanclaje coinciden con §1. BSS caracteriza la misma familia de leyes finitas para toda elección de parámetros, por lo que al proyectar a dos índices, aunque no sean consecutivos, vale la representación con dos curvas independientes. Las constantes de las salidas de la primera hoja se mantienen para evaluar el test final. Sólo se las descarta en sucesos invariantes por constantes individuales.
* Los tests de (Acciones) verifican una igualdad de medidas conjuntas. Con cualquier peso boreliano acotado de $B$ se aplican en la salida las partes real e imaginaria de los exponenciales complejos, divididas por una constante que domina las derivadas requeridas. Se recupera la transformada característica de cada medida finita obtenida al restringir $B$ a un boreliano. Esto basta para identificar la pareja.

### 8.3. Losa y compatibilidad, líneas 83–156

La primera hoja, la última y las curvas $B$ forman el exterior. La losa de cada ley es independiente de ese exterior, incluso si se comparte un borde temporal, porque los interiores son disjuntos. Para los dos experimentos se conserva el mismo vector exterior $m$. A exterior fijo, por cada $i$ la ley de $P H_i$ coincide, por tanto también la de $V_i(P)$ por la supremización con $G_i$. Esta conclusión sólo es individual en esta etapa.

Con $\gamma$ fijo, los descuentos $(x-z)^2/d$ y $(z-y_i)^2/w$ dominan una forma cuadrática coerciva con constantes uniformes aparte de los términos fijos en los $y_i$. El crecimiento de los perfiles y los errores en (Global) tienen potencias menores que dos. De ahí proceden los momentos uniformes y, cuando $Z\le u$, el recorte espacial a radio $L=u^{10}$ con factor dos para $x$. En $|z|\le L$ el competidor $x=z$ evita usar el piso del máximo de la composición para recortar la optimización interior. Fuera de $|x|\le2L$ se tiene $|x-z|\ge |x|/2$, suficiente para vencer también $|H_i(z)|$ tras quitar $H_i(0)$.

La cuenta a distancia $b\ell$ cuesta en unidades $\sqrt\ell$ a lo sumo $(1+b)u+u-b^2$. Comparando con la diagonal, de valor al menos $-u$ en esas unidades, quedan excluidos $b\ge u^3$. El exceso es $O(u^2)$ y $\alpha=\sqrt\ell u^4$ absorbe los errores en ambos sentidos, lo que permite restringir los destinos intermedios a $E_i$. Los momentos de orden arbitrario contienen la unión polinómica sobre cajas para (Celda-corta).

La incompatibilidad sólo lee el exterior. Si la celda toca $[z-q,z+q]$ para $z\in E_i$, entonces $i$ está activo en ella, incluso por un extremo. A exterior compatible, cualquier elección de uno de los activos conserva los incrementos de los demás en esa celda. Enlazar en los bordes da la igualdad en todo $[z-q,z+q]$. La función $F$ es continua en el compacto de actividad y las celdas sin índices tienen incremento cero. En longitud $\ell<q$ intervienen como máximo dos piezas con interior, por lo que el control de los incrementos de $F$ cuesta a lo sumo el doble. El mismo descuento excluye maximizadores lejanos para $P F$ y para $P H_i$. El valor de (Dato-pegado) coincide con el solicitado en el evento bueno. Para comparar su ley se define en **todo** exterior y para ambas losas, con la convención de la línea 156, y se usa el mismo test de un solo perfil de salida. La restricción al evento bueno se elimina pagando la probabilidad de fallo, lo cual evita condicionar la igualdad de salida en un suceso que involucre la losa. La regla de celdas es medible por comparaciones de máximos sobre compactos y los umbrales abiertos aproximan el máximo restringido por compacidad.

### 8.4. Incompatibilidad y suma, líneas 158–216

Para una celda $[z-q,z]$ y $i<j$ retengo como condiciones necesarias la actividad de $i$ y un incremento estricto del máximo corrido de $C_2-C_1$. La primera usa sólo la curva de deriva menor y $G_i$, la segunda sólo la pareja dada por BSS. Ambas son invariantes por constantes. Las dos curvas se pueden tomar independientes entre sí y de la columna porque el horizonte reanclado es independiente de la hoja posterior. No se condiciona en la información completa de $B$ al evaluar esta probabilidad.

Por (Columna), en $[z-2q,z+q]$ el costo de la deriva máxima es $O_\gamma((1+L)q)$, de orden menor que $\alpha$, y $\alpha/\sqrt q=u^{5/2}$. El control de oscilaciones se obtiene por reflexión en ambas ramas salvo excepción rápida. La actividad da un punto de $E_i$ en ese intervalo y por ello el déficit al máximo del primer perfil más la columna en $z$ es $\le3\alpha$. El incremento estricto del máximo corrido obliga a que el máximo pasado hasta $z$ se alcance en la celda, de modo que el déficit de la diferencia de las curvas en $z$ es $\le2\alpha$. No se requiere que ambos contactos estén en la misma posición.

En $|x-z|\le u^{-28}$ se usan estas dos consecuencias tras descartar las demás exigencias. La dominación de la columna se aplica a las dos ramas **conjuntamente** antes de usar independencia de sus sustitutos brownianos. Al cambiar escala temporal por $u^{-28}$ y vertical por $u^{14}$, las derivas están acotadas por $C_\gamma(1+u^{10})u^{-14}$. Con $h=4\alpha u^{14}$, en la rama derecha se exige una diferencia de dos brownianos de varianza dos por debajo de $h$. A la izquierda deben permanecer ordenados $C_2^--h$, $C_1^-$ y $-G_i^-+h$. Los signos de las derivas se invierten al recorrer la rama izquierda, manteniendo su cota. Los umbrales estrictos se permiten por los márgenes entre 2, 3 y 4 en las constantes.

Rehice el determinante de llegada sin colisión a tiempo uno. La reflexión en la primera colisión preserva la ley sin deriva, intercambia los destinos y cancela los términos de signos opuestos. Para puntos iniciales $(j-1)h$ y llegadas ordenadas $b_i$, al extraer las gaussianas de filas y columnas de $[p(b_i-(j-1)h)]_{ij}$ quedan potencias $(e^{hb_i/2})^{j-1}$. El determinante da $n(n-1)/2$ diferencias, cada una acotada por $Ch(1+|b_i|+|b_j|)e^{|b_i|+|b_j|}$ para $h\le1$. Para derivas $\lambda_i$ con módulo acotado, la densidad sin colisión se multiplica por
$$
 \prod_i\exp\{\lambda_i(b_i-(i-1)h)/2-\lambda_i^2/4\}.
$$
El producto es integrable con el mayorante gaussiano precedente. Las cotas son $O_\gamma(h)$ y $O_\gamma(h^3)$. Las ramas son independientes en la ley dominante. La multiplicación y la unión sobre $O(\ell^{-1}u^7)$ celdas dan
$$
 C_\gamma\ell^{-1}u^7 h^4
       =O_\gamma(\ell u^{79})=O_\gamma(\ell^{0.921}).
$$
Se cuentan pares de una lista fija y las excepciones rápidas se pueden sumar. La desigualdad $O_\gamma(\ell^{0.9})$ queda verificada. La estimación no contiene una división por $a_j-a_i$.

Para la cancelación de primer orden se condiciona ahora sí en todo el exterior. La incompatibilidad y el peso boreliano de $B$ son medibles allí. La igualdad en ley individual de $V_i(P)$ hace idénticos los términos de órdenes cero y uno tras integrar las dos losas. El resto se acota por $C_k\max_i|V_i(P)-m_i|^2$, que en el evento bueno está dominado por $C_k\alpha^2$. En el complemento se usa la cuarta norma uniforme y Cauchy–Schwarz, sin dividir por la probabilidad exterior. Así $\ell^{0.9}\alpha^2=\ell^{1.892}$, y la cota anunciada $\ell^{1.89}$ es válida. Los $O(\ell^{-3/2})$ pasos dejan $O_\gamma(\ell^{0.39})$. En el intervalo final, de longitud $\gamma$, los incrementos de entrada en sus unidades son de deriva $a_i\gamma^{1/3}$ y varianza dos, y son independientes de esa losa. El control de la corriente por (Global) da error de primera norma $O(\gamma^{1/3})$ en unidades originales. Se envía primero el número de pasos a infinito y recién entonces $\gamma$ a cero.

## 9. Lema candidato para el traslado de la incompatibilidad a tiempo finito

Este refinamiento se refiere al uso cuantitativo de las líneas 166–184 de N297. Permite omitir la comparación de toda la columna de OSBD en norma uniforme. Usa sólo dos **medias de salidas desde perfiles individuales**. Supone disponibles las comparaciones individuales a las precisiones y en las ventanas requeridas. Este documento no establece ese insumo.

Fijemos la celda $I=[z-q,z]$, $i<j$ y un intervalo compacto $J$ que contenga $I+[-2q,2q]$, la ventana de prueba $[z-u^{-28},z+u^{-28}]$ y la diagonal $y_i$. Si se trabaja en otras unidades se trasladan esos tres requisitos. Sea $F=C_1-C_1(z)$ en $J$, inactiva fuera. Sea $\psi$ continua, $0\le\psi\le2\alpha$, igual a $2\alpha$ en $I+[-q,q]$, nula fuera de $I+[-2q,2q]$ y lineal entre esos tramos. Para una columna $G$ independiente de las curvas sea
$$
 V_G=\sup_{x\in J}\{F(x)+G(x)\},\qquad
 V_G'=\sup_{x\in J}\{F(x)+\psi(x)+G(x)\}.
$$
Supongamos primero finitos estos dos valores. Entonces
$$
 0\le V_G'-V_G\le2\alpha.
$$
Si $i$ está activo en la celda para el problema con columna $G$, el supremo sobre $I+[-q,q]$ queda a lo sumo $\alpha$ por debajo del máximo global, luego también a lo sumo $\alpha$ por debajo de $V_G$. Se sigue que $V_G'-V_G\ge\alpha$. Para una columna escalonada basta formular la actividad con el supremo sobre el engrosamiento. Incluso si se usa una distancia ínfima no alcanzada a la celda, se razona con testigos aproximados y la continuidad de $\psi$, manteniendo un margen de $J$.

Sea $\mathcal B$ el evento de incremento del máximo corrido de $C_2-C_1$ en $I$. Es independiente de cada columna, aunque puede depender de $F$. Para cada elección fija de las curvas, $V_G$ y $V_G'$ son salidas a $y_i$ de las dos entradas continuas en el compacto $J$. Si la comparación de sus medias con la referencia cuesta $\delta$ en cada una, en promedio del valor absoluto del error condicional a las curvas, resulta
$$
 \begin{aligned}
 \mathbb P_A\{i\text{ activo},\mathcal B\}
 &\le \alpha^{-1}\mathbb E_A[\mathbf1_\mathcal B(V_G'-V_G)]\\
 &\le 2\mathbb P_{\mathcal L}
       \{\mathcal B,\ V_G'>V_G\}+2\delta/\alpha.
 \end{aligned}
 \tag{Elevación}
$$
En la última probabilidad $G$ es la columna del paisaje. Para su suceso $V_G'>V_G$ basta considerar un punto de $I+[-2q,2q]$ cuyo valor original dista a lo sumo $2\alpha$ de $V_G$. La oscilación en $[z-3q,z+2q]$ de $C_1,C_2,G$ cuesta a lo sumo $\alpha$ por perfil salvo la misma excepción rápida, con una constante fija mayor en la longitud del intervalo. Así se obtiene el primer renglón de (Dos-máximos) con $4\alpha$ en lugar de $3\alpha$ para $x\in J$. Éste es el dominio suficiente para la comparación browniana. El segundo renglón sigue igual, y basta $h=5\alpha u^{14}$ en la cuenta de no colisión. El costo de esta sustitución por celda es $O(\delta/\alpha)$ más las excepciones. No se necesita controlar oscilaciones de la columna **prelimitante** para este cálculo.

Si las medias sólo se comparan tras truncar a $[-K,K]$, se usa la misma función creciente $1$-Lipschitz de truncamiento en los dos términos. Su diferencia sigue entre cero y $2\alpha$ y se anula cuando los valores coinciden, lo que conserva el mayorante en el paisaje. En el modelo finito se añade la probabilidad de que $V_G$ o $V_G'$ salgan del intervalo o no sean finitos. Se puede definir el truncamiento de $-\infty$ igual a $-K$. Para un tamaño polinómico de $J$, derivas acotadas, tiempo futuro y su inverso de tamaño polinómico y destinos de tamaño polinómico, el mayorante se obtiene por (Tramo) y el supremo browniano de $F$ en $J$. El piso se obtiene por el competidor diagonal $y_i$, (Puente-E) después de trasladar el eje y el control de acceso a esa pareja. El radio $K$ puede elegirse como potencia fija mayor que el crecimiento de esas normas y se toma el orden de momento después de fijar la precisión. El costo de comparar el test truncado se estima con su constante de Lipschitz y su cota $K$. Aquí las unidades del tiempo futuro se cambian antes de aplicar los controles. El horizonte físico de ese tramo debe ser suficientemente grande para ellos. Cuando la comparación individual exige un radio de Hölder de las entradas, la rampa $\psi$ tiene constante $2\alpha/q$ y se recorta la seminorma browniana de $F$ mediante las estimaciones de momentos de §7.2.

Una versión de lista finita se obtiene tomando $V=\max_{x\in\mathcal D}(F(x)+G(x))$, donde $z\in\mathcal D$ y $F(z)=0$. Escribamos $Z=G(z)$. Entonces, para $\alpha>0$ y cantidades finitas,
$$
 \mathbf1_{\{V-Z\le3\alpha\}}
 \le\frac{\max(V,Z+4\alpha)-V}{\alpha}
 \le4\mathbf1_{\{V-Z<4\alpha\}}.
$$
Basta subir una sola espiga en la segunda entrada. La variante continua de (Elevación) es preferible cuando se quiere evitar el paso de la columna finita del modelo entre puntos de malla.


## Fuentes locales y control de versiones

Fechas de modificación de Chile según VERSIONES.tsv. Se recalculó cada SHA-256 sobre los archivos leídos. Las fuentes primarias externas están enlazadas por versión y localizadores en las secciones 1, 2, 4 y 8.

| Fuente | Líneas | Fecha | SHA-256 |
|---|---|---|---|
| [N297 · prueba/72_unicidad.md](../prueba/72_unicidad.md) | 5–250 | 2026-12-15T03:47:20-03:00 | `6343eccc7c41dc280954790e4f6afa5ebb2972aa96a2fd17b30f70e369d669d0` |
| [N229 · prueba/70_interfaces.md](../prueba/70_interfaces.md) | 5–32, 44–58 | 2026-12-15T00:52:20-03:00 | `8ad3c73df092a9083c8d2be1cce48bbe658807dd9cd88d67559a8ff6b6d09801` |
| [N298 · revisadas/72_transicion_v2.md](../revisadas/72_transicion_v2.md) | 3–97 | 2026-12-15T00:52:20-03:00 | `d8bd38640c61e425c8567ec1b248142598342a37d9d1c20ab5f436d577f8e690` |
| [N001 · prueba/60_compacidad.md](../prueba/60_compacidad.md) | 5–30, 97–117, 121–196 | 2026-12-14T18:25:20-03:00 | `8d40c343c8410f87998bf1d767a26bf0d77da4c72598c377b90a919dd47831b4` |
| [N168 · prueba/61_conversion.md](../prueba/61_conversion.md) | 5–67 | 2026-12-14T23:02:18-03:00 | `82b19268d97219296e35220523af13fb37c6a93881bbe5490c27785c69b54761` |
| [N156 · prueba/74_osbd.md](../prueba/74_osbd.md) | 5–20, 38–43 | 2026-12-14T22:45:07-03:00 | `a6be33d5442d2f380d1f754d0d50f0b1a1c48eaa41fbf02003f7ce59263fba22` |
| [N288 · alternativas/finito_entrada.md](../alternativas/finito_entrada.md) | 7–28 | 2026-12-15T03:25:44-03:00 | `1c10fb64b78cdb49f81304dc97609b7608f7c2746dac0fd71ec6774e5160347b` |
