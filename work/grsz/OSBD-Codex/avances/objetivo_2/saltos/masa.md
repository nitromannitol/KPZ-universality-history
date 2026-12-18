# Un salto recoge casi toda la masa visible en un intervalo corto

## 1. Formulación

Tomemos el equilibrio conjunto de [saltos §1](../paisaje/saltos.md) en un tiempo y sitio ordinarios con $\rho_0<\rho_1$ en un compacto interior, $\delta=\rho_1-\rho_0$ y $z=\delta\sqrt n$ para un bloque de $n\ge1$ gradientes. Se mantiene (CU). La masa de un intervalo de pendientes es el aumento del total de los gradientes en ese intervalo. Escribimos $Z$ para la masa completa en el bloque y $J$ para el mayor salto individual, cero si no hay saltos. Son cantidades enteras no negativas. Para $0<z\le1$,
$$
 \boxed{\qquad
        \mathbb P\{Z-J>2 z^{1/6}\sqrt n\}\le C z^{1+1/8}.
        \qquad}
 \tag{SaltoDominante}
$$
Se da una versión que incluye la cuenta de saltos grandes. Las constantes son uniformes en la pendiente y $n$, sin enviar previamente $n$ a infinito. El resultado no excluye varios saltos muy pequeños.

Considérese una partición finita determinista del intervalo. Sus subintervalos son los colores ordenados por pendiente creciente. Llamamos consulta a un punto interior $s$ de la partición para el que las masas agregadas a ambos lados superan $\theta\sqrt n$, con $\theta=z^{1/6}$. Si no hay tal consulta, el color que por primera vez deja una suma acumulada mayor que $\theta\sqrt n$, si existe, recoge todo menos a lo sumo $2\theta\sqrt n$. Esto vale también si es el último. Basta acotar la probabilidad de **alguna** consulta uniformemente en la partición y luego refinar por subdivisiones diádicas. En el límite sólo hay un número finito de saltos en la ventana y están ausentes en los puntos prefijados, casi seguramente.

## 2. Orígenes de todas las consultas

Supondremos $z$ suficientemente pequeño. Sea
$$
       R=\lceil n z^{-1/3}\rceil,\qquad
       t=R^{3/2},\qquad D=\lceil C_0 z^{-1/60}\rceil,\qquad
       w=\lceil D R\rceil .
$$
Observamos el bloque $(x,x+n]$ en tiempo cero y promediamos en $x=0,\ldots,R-1$. En el corte $-t$ tomamos la ventana $W$ de radio $w$ y centro entero próximo a $-c_0t$, $c_0=v'(\rho_0)$. Por (TuboLosa) de [losa](../tasas/losa.md), orden espacial y orden en pendiente, para todas las entradas de la partición y todos los destinos considerados, los orígenes de los óptimos inferiores están en $W$, salvo probabilidad $\le C\exp(-dD^3)$. En efecto, bastan las dos entradas extremas en los destinos extremos, $|v'(\rho_1)-c_0|t\le C\delta t\le CR$, y se admite $D/\sqrt R$ por el rango elegido. Se toma $C_0$ grande fijo. Se usan centros de ventanas con margen de al menos una fila y se incluyen en $W$ las dos filas extremas. Las cotas para el bloque no dependen de la traslación ni del instante fijo.

En el evento de localización, la masa positiva final requiere al menos un color activo entre los extremos de $W$ en el corte inicial por (Rastro) de [bloque](../bloque.md). Sea $N_W$ la cantidad de esos colores. Por (Corto),
$$
                        \mathbb E N_W\le C\delta\sqrt w .
$$
Las entradas restringidas a $W$ son a lo sumo $1+N_W$ listas distintas salvo constante. Un óptimo elegido con origen en $W$ queda elegido en la lista restringida. Averiguamos si existe una consulta tal que sus óptimos hacia $x,x+n$ en esa misma entrada tengan distinta posición al corte medio. Dado el pasado en $-t$, para cada lista restringida el costo esperado en número de $x$ es a lo sumo $C D n$ por (RamasD) de [bloque §2](../bloque.md) y orden en el destino. Cada cambio de grupo en la lista de destinos con acceso se puede atravesar a lo sumo en $n$ de las ventanas. La uniformidad en $D$ creciente se sigue como allí dividiendo en radios fijos, porque $D/\sqrt R\to0$ uniformemente al bajar $z$. En presencia de consultas y localización se tiene $1+N_W\le2N_W$. El costo promedio es a lo sumo
$$
             C(D n/R)\,\delta\sqrt w\le C z^{1+17/120}.
 \tag{CambiosDeGrupo}
$$
Se aplicó la cota condicional a todas las listas del pasado, sin condicionar en la localización ni en las consultas.

Para cualquier consulta restante los dos óptimos tienen el mismo origen $j$ por consistencia de los prefijos. Por (Rastro) para el grupo de colores de pendientes menores o iguales a $s$, entre $j$ y el origen de $\rho_0$ hacia $x+n$ hay más de $\theta\sqrt n$ unidades de ese grupo, estrictamente a la derecha de $j$. Por (Rastro) para el grupo superior hay más de $\theta\sqrt n$ unidades a la izquierda incluyendo $j$, desde el origen de $\rho_1$ hacia $x$. Se producen por ello más de $\theta^2 n$ inversiones en $W$, en el sentido de [saltos §3](../paisaje/saltos.md). Una inversión consiste en una unidad de color de pendiente mayor estrictamente a la izquierda de otra de color de pendiente menor. Se cuenta el total $I_W$ de pares de unidades en el corte $-t$ sin elegir de antemano el índice de la consulta.


## 3. Una escala ordinaria para activar el pago por inversiones

Usamos en tiempo $-t$ (OscilacionesJuntas) de [varias escalas](varias.md) en cada una de las dos pendientes extremas, con centro el de $W$, tamaño inicial $2w$, razón $b$ de esa prueba y
$$
         m=\left\lfloor\frac{\log(1/z)}{6\log b}\right\rfloor,
                  \qquad R_j=b^j w,\quad 0\le j\le m.
$$
Es admisible puesto que $w\ge n z^{-7/20}$. Para cualquier $p>0$, salvo probabilidad $\le C_p z^p$, hay al menos un $j$ común tal que en radio $4R_j$ las dos oscilaciones centradas cada una por su pendiente son $\le H\sqrt{R_j}$ con $H$ fijo según $p$. Basta ajustar el parámetro de fallo y usar que más de la mitad de los índices sirve para cada perfil. Sea $G_j$ esta condición de los dos extremos al índice $j$. Se tiene
$$
                    R_m\le C n z^{-31/60},\qquad
                    \delta\sqrt{R_m}\le C z^{89/120}.
$$
Denotemos por $W_j$ la ventana de radio $R_j$ dentro de la de radio $4R_j$. Contiene a $W$.

Por (Inversion) de [saltos §3](../paisaje/saltos.md) para radio relativo uno y altura fija $H$ se tiene
$$
                 \mathbb E[\mathbf1_{G_j} I_{W_j}]
                              \le C_H R_j^{5/2}\delta^3.
$$
Recordamos los puntos del argumento relevantes para la uniformidad. El tiempo de prueba es $R_j^{3/2}$ desde el corte $-t$. La deriva de los perfiles en $4R_j$ respecto de la primera pendiente cuesta a lo sumo $8\delta R_j\le 8\sqrt{R_j}$. Dados los perfiles en $G_j$, con probabilidad acotada inferiormente se eliminan todos los orígenes en $W_j$ en todas las entradas por las dos comparaciones estrictas en el destino central desde las filas a distancia $3R_j$. La probabilidad es uniforme por la convergencia a la sección inversa de Airy y soporte por la propiedad de Gibbs. En el éxito todas las inversiones de colores finos en $W_j$ se han adelantado por la desigualdad entre los orígenes en las pendientes intermedias. Por (Pago) el número esperado de adelantamientos de pares con la unidad de color mayor iniciada en $W_j$ es $\le C |W_j| R_j^{3/2}\delta^3$, sumando las tasas de los colores distintos. Se usa sólo esa esperanza incondicional. Las consultas de §2 pueden compartir relojes con este argumento.

Por tanto
$$
 \begin{aligned}
       \mathbb P\{I_W>\theta^2 n\}
          &\le C_p z^p+
             \frac{C_H\delta^3}{\theta^2 n}\sum_{j=0}^m R_j^{5/2}\\
          &\le C_p z^p+C_H' z^{11/8}.
 \end{aligned}
$$
Se usa la unión y no se condiciona por cuál es la primera escala buena. Con $p=4$ y (CambiosDeGrupo) se obtiene la cota de §1 al promediar en $x$ por estacionariedad, y se pasa al límite en la partición como se indicó.

## 4. Una estimación en esperanza

Sea $N_{\rm g}$ la cantidad de saltos individuales mayores que $\theta\sqrt n$. Entonces
$$
                \mathbb E (N_{\rm g}-1)^+\le C z^{1+1/8}.
 \tag{GrandesCerca}
$$
En efecto en cada partición se retienen los colores con esa masa en el bloque final. Si hay $l\ge2$, se hacen las $l-1$ consultas en la frontera derecha de los primeros $l-1$ colores retenidos. Para la primera consulta se agrupa a la izquierda hasta ella desde $\rho_0$ y a la derecha hasta la siguiente consulta o hasta $\rho_1$. Para cada consulta posterior se toman los dos grupos consecutivos entre fronteras de consulta, con los extremos globales como fronteras adicionales. Ambos grupos tienen masa superior al umbral. Como en [saltos §4](../paisaje/saltos.md) las listas de consulta restringidas son distintas módulo constantes por (Rastro) bajo localización. Esto justifica (CambiosDeGrupo) para la esperanza de la cuenta de las consultas con distintos orígenes al corte medio. Cuando hay un origen común, los pares de unidades obtenidos a partir de los dos grupos vecinos son distintos entre consultas, porque sus dos colores determinan la frontera en la lista reducida. En ese caso se mayora la cuenta por $I_W/(\theta^2 n)$ en los buenos eventos y se aplica el cálculo de §3. Esto se hace para cada $x$ por separado antes del promedio.

Fuera de la localización o en ausencia de escala buena se acota la cuenta por $Z/(\theta\sqrt n)$. Su segunda norma es $\le C\sqrt z/\theta$ por (MasaCorta) y el costo en esperanza es $\le C z^2\sqrt z/\theta$ por Cauchy–Schwarz. En el límite las cuentas para los colores grandes se estabilizan casi seguramente por finitud de los saltos. Fatou prueba (GrandesCerca). Para $z$ separado de cero hasta uno basta (Numero).
