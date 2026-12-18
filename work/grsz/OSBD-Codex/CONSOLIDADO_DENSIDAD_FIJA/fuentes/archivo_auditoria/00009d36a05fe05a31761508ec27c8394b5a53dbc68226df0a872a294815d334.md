# El precio de la frontera por el borrado de un pulso

Primera redacción del 15 de diciembre de 2026. Resultado complementario de D07. Se emplean [01](../prueba/01_modelo.md), [03](../prueba/03_equilibrio.md), [06](../prueba/06_velocidad.md) y [el frente accesible](critica_colas.md) §§1–5. La evolución a tasa uno está en [cono inverso](../../cono_inverso.md) §1. La operación difiere de [frontera crítica](../../frontera_critica.md) §1, donde se olvida sin transferir. No se necesitan (CU) ni límites KPZ.

## 1. El pulso y la fórmula

En el semieje de gradientes enteros $x_j$, $j\ge1$, actúan relojes ordinarios de tasa uno. En una marca de $j$ se envía $f(x_j)=1+x_j^+$ al siguiente y queda $-d(x_j)$, con $d(x)=1+x^-$. Además, a tasa $\alpha$ independiente se realiza
$$
   Jx=(x_2+f(x_1),x_3,x_4,\ldots).
$$
Denotamos el semigrupo por $K^\alpha$. Se admite el valor superior $+\infty$ con $f(+\infty)=+\infty$, $d(+\infty)=1$. Sólo se opera con coordenadas finitas en las diferencias de configuraciones.

Fijamos $0<\alpha<1$. El dato de la recta es $\xi$ de ley $\mu_s$ para un precio interior $s$ o el estado superior $U$ de [frente accesible](critica_colas.md). El corte es ordinario, independiente de los relojes que siguen. Acoplamos dos versiones con las mismas marcas, la baja con la restricción de $\xi$ y la alta con esa restricción más
$$
                    P=f(\xi_0) \quad\text{en la coordenada uno}.
$$
El pulso depende de la muestra inicial a través del gradiente omitido. No se independiza de las entradas del semieje. Las versiones permanecen ordenadas. El exceso total se conserva en cada transferencia ordinaria. En cada $J$ disminuye en $d(x_1)-d(x'_1)$, donde $x,x'$ son los valores bajo y alto justo antes de $J$. Es consecuencia de $f(x)=x+d(x)$. Escribimos $E_t^\alpha$ para la masa borrada acumulada y $E_\infty^\alpha$ para su límite. Siempre $0\le E_t^\alpha\le P<\infty$ casi seguramente. En tiempo acotado la diferencia tiene soporte finito por el alcance hacia adelante y la cantidad finita de descartes.

Sean $b_s=v(s)-s$, $c_s=v'(s)$ para un precio interior. Para la entrada $U$ escribimos $b_U=\beta$ y $c_U=1$, aun cuando $r_*=\mathbb E U_0$ sea infinito. Entonces, con $\rho=s$ o $\rho=U$ según la entrada,
$$
 \boxed{\displaystyle
 \mathbb E_\rho E_\infty^\alpha
   =\frac{L_\rho(\alpha)-\alpha b_\rho}{1-\alpha},
 \qquad
 L_\rho(\alpha)=
 \begin{cases}
 v(s)-\alpha s,&\rho=s,\ c_s\le\alpha,\\
 G(\alpha),& c_\rho\ge\alpha .
 \end{cases}}
 \tag{Pulso}
$$
En la frontera común las expresiones coinciden. En particular la media borrada es finita para toda $\alpha<1$ aunque el pulso no sea integrable. En el estado superior
$$
 \mathbb E_U E_\infty^\alpha-\beta
   = \frac{G(\alpha)-\beta}{1-\alpha},\qquad
 \lim_{\alpha\uparrow1}\mathbb E_U E_\infty^\alpha
   =\beta+r_* .
 \tag{Precio-borrado}
$$
La primera expresión crece estrictamente en $\alpha$ por concavidad estricta. Así $r_*>0$ equivale a que el borrado medio exceda $\beta$ a alguna tasa subcrítica. No se afirma monotonía trayectoria por trayectoria.


## 2. La altura sobre una pared

Sea $N$ el proceso de tasa $\alpha$ de los descartes y usemos relojes físicos independientes de tasa uno en las filas enteras. En el tiempo $u$, la fila $N_u$ se mantiene quieta hasta el próximo descarte y se usan las marcas ordinarias de las filas superiores. Cada vez que salta $N$ se aplica una marca adicional en la nueva fila del borde, antes de considerarla quieta. Los gradientes a partir de $N_u+1$ siguen $K^\alpha$, como se ve condicionando en $N$. Cada salto de altura entre el borde anterior y el nuevo vale $d(x_1)$.

Anclamos la altura inicial en la fila cero en cero. Escribimos $Z_t$ para la altura en el borde final $N_t$. Para la entrada todo infinito sólo se inicia en cero, con alturas $-\infty$ en las filas positivas. La identificación con el semigrupo se entiende pasando al límite desde alturas $-aj$ cuando $a\to+\infty$ en el cono finito, incluida la suma de las variaciones $d(x_1)$. Siempre se puede seguir el borde. Para toda entrada,
$$
       Z_t=\sum_{u\le t:\,\Delta N_u=1}d(x_1(u-)),\qquad
       \mathbb E Z_t=\alpha\int_0^t\mathbb E d(x_1(u))\,du.
 \tag{Altura-pared}
$$
La compensación admite valores extendidos. En los casos estudiados la media es finita, como también se verá por las cotas siguientes.

**Comparación superior.** Recorremos el intervalo en sentido inverso, trasladando la fila final a cero. A edad $u$ la punta que avanza a cada oportunidad está en la fila $-(N_t-N_{t-u})$ con los convenios laterales correspondientes. Sus avances, a tasa $\alpha$, usan marcas de la fila que se abandona. Las filas estrictamente a su derecha tienen los relojes ordinarios, independientes dado el proceso de la punta. En efecto una vez que la exploración deja atrás una fila, al recorrerla hacia el pasado se usa sólo el tramo de ese reloj anterior a su llegada a ser borde en tiempo físico.

Hay un acoplamiento con un ambiente ordinario tal que todo camino de la pared conserva su posibilidad y gana al menos su premio. En cada fila nueva la primera espera desde la llegada a la punta usa un proceso de marcas de tasa uno con colores independientes de parámetro $\alpha$, y se toman para avanzar las primeras marcas aceptadas. Las rechazadas se restauran para el ambiente ordinario. El resto de la fila en el pasado de la aceptación es un proceso fresco. El instante de empezar en cada fila nueva se decidió con las filas anteriores de la exploración. Los tramos no visitados se completan independientemente. Esto da el producto ordinario, a la vez que las marcas guardadas tienen la ley de la pared, en coordenadas relativas al destino. No se supone independencia entre el alcance $N_t$ y el ambiente ordinario.


Para la entrada $s$ ponemos $p=\min(s,r(\alpha))$. Si el camino parte de $j\in[0,N_t]$ con desplazamiento $m=N_t-j$, su altura inicial es a lo sumo $-pj$ más el error máximo de la entrada respecto de la recta de precio $s$ en dicho intervalo. En consecuencia
$$
      Z_t\le W_t(p)-pN_t+\max_{0\le j\le N_t}|h_j(0)+sj|.
$$
El último término es $o(t)$ en media. Para largo determinista $n$ lo es por la ley de los grandes números ergódica y la integrabilidad uniforme de los promedios de los valores absolutos. Basta truncar esos valores a un nivel fijo, con error medio uniformemente pequeño al crecer el nivel. Se promedia después en $N_t$ independiente de la entrada. Para todo infinito vale la misma cota con $p=r(\alpha)$ y sin error porque sólo interviene $j=0$. Por (Forma) o la definición de $v$ se obtiene el límite superior $v(p)-p\alpha$ para $\mathbb E Z_t/t$.

**Comparación inferior.** Para la entrada $s$ con $c_s<\alpha$ se puede partir de $j=\lfloor(\alpha-c_s)t\rfloor$. A tiempo $(1-\epsilon)t$ buscamos estar en $N_t$. Para $\epsilon>0$ suficientemente pequeño la velocidad límite del tramo es $c_s/(1-\epsilon)<1$. Su recta está por encima de la pared por al menos una constante positiva por $t$ con probabilidad tendiente a uno. Basta usar la aproximación simultánea $N_u=\alpha u+o_{\mathbb P}(t)$ y las dos diferencias en los extremos, de orden $(\alpha-c_s)t$ y $\alpha\epsilon t$. En el resto se permanece en la fila final.

Para la entrada todo infinito se parte de cero y hasta el tiempo $\epsilon t$ se avanza lo más rápido posible. Se usa la primera marca ordinaria de la fila siguiente o la marca de la pared si llega allí antes. La posición $Y$ a tiempo $\epsilon t$ satisface
$$
                    Y/t\ \longrightarrow\ \epsilon
                       \quad\text{en probabilidad}.
$$
En efecto la distancia a la pared sube a tasa uno y baja a tasa $\alpha$ cuando es positiva. En cero los saltos de la pared incrementan la posición y no la distancia. Por los incrementos frescos de los relojes esta distancia tiene la representación como diferencia de dos procesos de Poisson independientes de tasas $1,\alpha$, reflejada en cero añadiendo el negativo de su mínimo hasta el instante actual. El mínimo es acotado en ley por la deriva positiva. Se trata la parte entre $\epsilon t$ y $(1-\epsilon)t$ de $Y$ a $N_t$, con velocidad límite $(\alpha-\epsilon)/(1-2\epsilon)$ interior para $\epsilon$ pequeño. Las diferencias de la recta con la pared en los extremos son ahora de orden $(1-\alpha)\epsilon t$ y $\alpha\epsilon t$.

En ambos argumentos usamos los relojes ordinarios de todas las filas en la losa central, independientes de $N$ y de las consultas anteriores. Partimos la recta entre los extremos señalados en un número fijo de tramos iguales, redondeando las filas internas al entero más cercano. Se elige ese número grande a $\alpha,s,\epsilon$ fijos para que la fila inicial de cada tramo quede estrictamente por encima de toda la pared hasta el final del tramo con probabilidad tendiente a uno. En tal caso todos los caminos con esos extremos se leen sin modificación. Por (Forma) para las velocidades en un compacto interior y unión finita hay acceso y se cobra al menos la suma de las formas de los tramos menos $o_{\mathbb P}(t)$. En la primera construcción se incluye $h_j(0)$ y en la segunda los demás premios son no negativos. También $Z_t\ge0$ fuera del ensayo. Al enviar $\epsilon\downarrow0$ se obtienen como límites inferiores en media respectivamente
$$
 G(c_s)-s(\alpha-c_s)=v(s)-\alpha s,\qquad G(\alpha).
$$
Para las restantes entradas, incluidas $U$ y la igualdad $c_s=\alpha$, la cota inferior de todo infinito y la cota superior de $\mu_{r(\alpha)}$ se transmiten por orden de los gradientes y decrecimiento de $d$. Hemos probado
$$
                   \lim_{t\to\infty}\mathbb E_\rho Z_t/t=L_\rho(\alpha)
 \tag{Velocidad-pared}
$$
y el mismo límite $G(\alpha)$ para la semilla todo infinito. Para esta última los argumentos dan también convergencia en probabilidad y en $L^1$, por la cota superior y (Palabras).


## 3. Identidad sin derivar una ley estacionaria

Escribimos $\pi_\rho$ para la ley de la entrada en el semieje. Vale
$$
 \begin{aligned}
 \pi_\rho K^1_t&=\pi_\rho,\\
 \pi_\rho (J-I)g&=\mathbb E_\rho[g(x')-g(x)]
 \end{aligned}
$$
donde $Jg=g\circ J$ y los argumentos de la segunda línea son las dos entradas iniciales de §1. La segunda igualdad se obtiene por traslación en la recta. Para la primera, al integrar el generador en un cilindro acotado el término de borde es por esa misma traslación la contribución de la marca de la fila cero. La suma con las marcas interiores es cero por invariancia en la recta. El paso al semigrupo vale también para $U$ sin segundo ni primer momento positivo. En efecto el generador aplicado a un cilindro de $n$ sitios aumenta el prefijo en a lo sumo uno y cuesta a lo sumo $2(n+1)$ en norma uniforme. Iterando la fórmula integral de compensación, el resto tras $l-1$ términos es a lo sumo $\binom{n+l}l(2t)^l\|g\|_\infty$, que desaparece para $t<1/2$. Se itera en tiempo.

Para un test acotado,
$$
 \pi_\rho K^\alpha_t g-\pi_\rho g
     =(\alpha-1)\int_0^t\pi_\rho(J-I)K^\alpha_u g\,du .
 \tag{Duhamel}
$$
Por ejemplo, se agrega al proceso de tasa $\alpha$ un reloj de tasa $1-\alpha$ en el prefijo temporal de largo $t-u$ y se diferencia en la longitud del prefijo. En el incremento sólo se distingue si hubo una marca suplementaria, con costo cuadrático por dos o más. Equivalentemente, en la serie de Poisson de ese reloj se integra la última marca distinguida, quitando su efecto en el segundo término. Se obtiene la fórmula con $\pi_\rho K^1_{t-u}$ antes de $J-I$, igual a $\pi_\rho$. El argumento de serie es absolutamente convergente en el intervalo finito, con derivación casi en todas partes por los extremos de las integrales.

Tomamos $g(x)=d(x_1)\wedge M$. Entonces $g(x(u))-g(x'(u))$ es no negativo y no decrece en $M$. Por convergencia monótona en ambos lados de la identidad escrita como suma y por compensación de los descartes,
$$
 \boxed{\displaystyle
 \alpha\mathbb E_\rho d(x_1(t))
       =\alpha b_\rho+(1-\alpha)\mathbb E_\rho E_t^\alpha .}
 \tag{Borrado-finito}
$$
Aquí $x(t)$ parte de la entrada baja. A tiempo finito $x_1(t)^-$ tiene media finita. Para una comprobación directa se parte del máximo de las partes negativas iniciales en el prefijo de largo $1+N_t$ y se le añade el conteo de marcas interiores del prefijo, ya que $J$ nunca incrementa la deuda de la coordenada que desplaza. Basta la integrabilidad de la parte negativa de la entrada. No se está restando masa positiva infinita en media.

El segundo miembro crece en $t$. Por (Altura-pared) y (Velocidad-pared) su promedio temporal tiende a $L_\rho(\alpha)$. El límite ordinario es el mismo. Esto prueba (Pulso). Para (Precio-borrado) se usa $G(1-)=\beta$ y $-G'(u)=r(u)\uparrow r_*$.


## 4. Umbral de supervivencia y uniformidad

Para el precio interior $s$ la masa media no borrada es exactamente
$$
 \mathbb E_s(P-E_\infty^\alpha)=
 \begin{cases}
 (v(s)-\alpha s-G(\alpha))/(1-\alpha),&0<\alpha<c_s,\\
 0,&c_s\le\alpha<1.
 \end{cases}
 \tag{Supervivencia}
$$
Es estrictamente positiva en el primer caso por la unicidad del precio de $\alpha$. En el segundo caso el pulso se extingue casi seguramente en tiempo finito por integralidad y descenso. En particular el valor crítico también da extinción. Por la construcción de 03 esto no necesita (CU). Una vez establecido el cierre de curvatura en 54–55 se puede expandir la primera línea,
$$
 \mathbb E_s(P-E_\infty^\alpha)
        \sim \frac{(c_s-\alpha)^2}{2(1-c_s)v''(s)}
                   \quad(\alpha\uparrow c_s).
$$
El equivalente es localmente uniforme en $s$ por continuidad y positividad de $v''$ y compacidad de las velocidades. Para la probabilidad de supervivencia da directamente sólo una cota superior. Por (Gradiente) y la parte de la esperanza en $P\le C\log(1/(c_s-\alpha))$, también da un piso de orden $(c_s-\alpha)^2/\log(1/(c_s-\alpha))$.

La convergencia de la media en (Borrado-finito) al límite es uniforme en compactos de $(s,\alpha)$ interiores. En efecto en el acoplamiento monótono de precios las entradas de un prefijo fijo convergen en media por la identidad de la diferencia de medias. Se acoplan los descartes por adelgazamiento y se recorta primero el largo del prefijo por el conteo de un reloj de tasa uno. A tiempo fijo las salidas en la primera coordenada convergen en probabilidad y sus partes negativas son uniformemente integrables por la cota posterior a (Borrado-finito), usando el menor precio del compacto. Para $U$ fijo vale el mismo argumento al variar $\alpha$. Las medias a tiempo entero son continuas y monótonas en el horizonte y el límite es continuo por las fórmulas. Se usa Dini y se interpola por el orden en tiempo. No se concluye uniformidad hasta $\alpha=1$.

Si $r_*$ es finito hay además
$$
 \mathbb E_U(P-E_\infty^\alpha)=
 r_*-\frac{G(\alpha)-\beta}{1-\alpha}
 =\frac{1}{1-\alpha}\int_\alpha^1(r_*-r(u))\,du .
$$
Con primer momento infinito la media residual es infinita para toda $\alpha<1$. No se intercambian los límites de tiempo y tasa en el borde. Sigue pendiente demostrar que el valor en (Precio-borrado) es positivo para alguna $\alpha$, o decidir su signo por otro método.

