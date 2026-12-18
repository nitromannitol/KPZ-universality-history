# Masas conjuntas hasta la distancia de una fila

## 1. Escalas diferentes

Fijamos bajo (CU) un compacto interior con margen, $m,L$ fijos, $T\ge1$, $B=T^{1/3}$, y $m$ consultas
$$
        N_a=H^+_{0,T}(i_a,j_a),\qquad
        |j_a-i_a-cT|\le L B^2 .
$$
Los destinos son distintos y su diámetro es $\le L B^2$. Sea $j_{(1)}<\cdots<j_{(m)}$ su lista ordenada. Escribimos
$$
          \mathcal W=\frac1B\prod_{a=2}^m
                     \frac1{\sqrt{j_{(a)}-j_{(a-1)}}}.
$$
En los relojes ordinarios de Poisson, uniformemente en los enteros $\boldsymbol k$,
$$
               \boxed{\displaystyle
                \mathbb P\{N_a=k_a\ \forall a\}\le C\mathcal W .}
 \tag{MasaCercana}
$$
Se permiten orígenes diferentes. También se permite que cada observación use un ambiente tomado de una lista finita de copias independientes, eligiendo el índice por una función determinista medible de la fila y del tiempo, que puede variar con la observación. Por consiguiente, para regiones espacio-temporales disjuntas las colecciones de todos los ambientes en ellas son independientes. Cada ambiente por separado tiene la ley original.

Damos la versión que se necesitará para errores localizados. Sean $U\ge U_0$ suficientemente grande y $B\ge U^2$. Puede pedirse además un evento $E_U$ contenido en $\bigcup_{k=0}^{M(U)}F_{U,k}$, cada $F_{U,k}$ medible en los relojes del **único** intervalo $I_k$ de [anillos](anillos.md) con $M=M(U)$. Se permiten además copias auxiliares de relojes independientes entre sí y de las fuentes, restringidas al mismo intervalo. Basta que $\sum_{k=0}^{M(U)}\mathbb P(F_{U,k})\le C e^{-d U^3}$. Entonces
$$
       \mathbb P\{N_a=k_a\ \forall a,\ E_U\}
                         \le C' e^{-d' U^3}\mathcal W .
 \tag{MasaExcepcion}
$$
Este costo se aplica en particular a los fallos de (Anillos) con los parámetros de (AnillosElegidos), en cualquiera de los ambientes. Es esencial que el control no cueste una potencia de la menor separación macroscópica.

## 2. Dos intervalos reservados por consulta

Pasamos al orden siguiente, conservando todos los datos de cada consulta. Elegimos un primer destino cualquiera. Agregamos en cada paso el destino cuya distancia al conjunto elegido sea mayor entre los restantes, con un desempate determinista. Tomamos
$$
   h_1=B,\qquad h_a=\min\left(B,\sqrt{\min_{l<a}|j_a-j_l|}\right)
                                               \quad (a\ge2).
$$
Así $h_a$ es no creciente y $\prod_a h_a^{-1}\le C_{L,m}\mathcal W$. En efecto al insertar un punto intermedio en un hueco de longitud $u+v$, el producto de longitudes se multiplica por $uv/(u+v)$, entre $\min(u,v)/2$ y $\min(u,v)$. Al agregar un extremo se multiplica por su distancia al más cercano. El truncamiento por $B^2$ cambia la comparación a lo sumo por un factor fijo en cada paso.

Para $V$ grande tomamos
$$
          q_a=8^{-a}h_a V^{-2}.
$$
Conservamos como activas las consultas con $q_a\ge4V^2$ y omitimos para esta cota las demás. Cada omisión pierde como máximo $4\cdot8^m V^4$ en el factor de precisión. Si no queda ninguna, declaramos éxito automático para lo que sigue. En otro caso $B\ge V^2$, y para toda consulta activa definimos
$$
         l_a=\max\{l\ge0:b_l\ge q_a\},\qquad
                   \mathcal J_a=\{l_a,l_a+1\},
$$
con la notación de [anillos](anillos.md). Son dos índices estrictamente menores que $M(V)$. Los pares de índices siguen el orden creciente de las consultas y no se tocan, pues $q_{a+1}\le q_a/8$. Para $l\in\mathcal J_a$, $b_l\asymp q_a$.

En la partición de $M(V)$ pedimos el éxito de (AnillosElegidos) con todos esos índices y $M(V)$ para las trayectorias de las consultas activas. Aplicamos la prueba por separado a cada uno de los destinos. En particular en cada $I_l$ reservado, todo ganador de cualquier consulta activa $a'$ está a distancia $\le C_1 V b_l^2$ de su recta de llegada. En ese intervalo reservamos para $a$ el tubo
$$
           \mathcal D_{a,l}
           =\{(z,u):u\in I_l,\ |z-j_a+c(T-u)|\le C_2 V b_l^2\}.
$$
Aquí $C_2$ es fijo, suficientemente mayor que $C_1$. Si $a'<a$, el ganador que termina en $j_{a'}$ lo evita con margen de al menos dos filas, porque $|j_a-j_{a'}|\ge h_a^2$ y $V b_l^2\le C V^{-3}h_a^2$. Se aumenta $U_0$ después de fijar los radios. Esto explica por qué la condición requerida para una llegada es la distancia a las anteriores.


## 3. Las completaciones forman parte del éxito

Para cada reserva se prepara una muestra del intervalo completo usando los relojes de $a$ en $\mathcal D_{a,l}$ y una copia auxiliar independiente en el resto. Usamos copias propias para las distintas reservas y valores de $V$ requeridos. Además de lo anterior pedimos que en esa muestra entre todas las filas de las dos caras de radio $C_1 V b_l^2$ respecto de la recta de $a$ haya acceso y todos los óptimos queden dentro de $\mathcal D_{a,l}$ con margen de dos filas. Esto cuesta a lo sumo $C e^{-d V^3}$ por reserva. En efecto (PisoCaja) a parámetro $V$ en [techos](../cuantitativo/techos.md) da el piso $-C V^2 b_l$ en el centrado a $c$, usando $b_l\ge V^2$. Por (AnilloSuperior) de [anillos §2](anillos.md) para esta velocidad y $D_l=V$, o su prueba en el intervalo aislado, todo camino que termine en la cara prescrita y alcance ese piso tiene oscilación $\le C V b_l^2$. Se toma $C_2$ según esta cota, que no depende de $C_2$ porque la completación es marginalmente ordinaria.

Denotemos el éxito simultáneo por $G(V)$. Su complemento se cubre por fallos de intervalos individuales con suma de probabilidades $\le C e^{-d V^3}$. No se necesita monotonicidad de $G(V)$. Incluir las comprobaciones de las copias en su definición evita condicionar el éxito de una copia en un valor raro.

## 4. Cobrar el precio de todos los destinos salvo una pérdida polinómica

Supongamos primero que $F$ es un evento medible en un intervalo de la partición de $M(V/2)$ incluyendo relojes auxiliares allí, con $B\ge (V/2)^2$. También podemos tomar $F$ todo el espacio. Afirmamos que
$$
     \mathbb P\{N_a=k_a\ \forall a,\ G(V),\ F\}
                         \le C V^{4m}\mathcal W\,\mathbb P(F).
 \tag{Reserva}
$$
Si no queda consulta activa es la cota trivial con las pérdidas de §2. En otro caso $M(V/2)>M(V)$ y los intervalos reservados completos de la partición de $M(V)$ son también intervalos individuales de la de $M(V/2)$. Podemos escoger para cada $a$ activo uno de sus dos intervalos, denotado $I_{n_a}$, que no se cruce en su interior con el intervalo de $F$. Se usan elecciones deterministas. Para $F$ todo el espacio se puede siempre escoger el primero.

En los relojes de la consulta $a$ calculamos los valores de entrada a la primera cara de $I_{n_a}$ desde su semilla y los valores de salida desde la segunda cara hasta su destino. En esa última optimización **prohibimos** la entrada en todos los tubos escogidos de consultas posteriores en todo instante, con sus dos lecturas, para que no intervengan sus relojes. Se conservan sólo las filas de las caras en el radio $C_1 V b_{n_a}^2$. En caso de inaccesibilidad se elimina la fila. Entre las caras se usa el máximo sin restricción en la muestra completada de §3. Sea $M_a$ el máximo con esos dos precios y el cobro del tramo, todo en las unidades enteras sin centrar, o $-\infty$ si no se puede formar camino.

En $G(V)$ se tiene $M_a=N_a$ para todas las activas. El ganador original es admisible en el problema que define $M_a$ y su tramo medio no cambia. A la inversa, el óptimo sin restricción del tramo medio en la completación se puede realizar con los relojes originales gracias a §3. Los trozos restantes son válidos en el ambiente original. Estas dos comparaciones no requieren que los distintos ambientes estén acoplados por los mismos relojes. La exclusión de los tubos en los sufijos es una restricción espacial determinista.

En la probabilidad de (Reserva) reemplazamos los valores activos por los $M_a$ y quitamos el requisito de éxito y las igualdades inactivas. Integramos en orden inverso. Para la última activa dejamos libres los relojes de todas las copias fuente en su tubo y los de la copia auxiliar de su completación fuera del tubo en su intervalo. Al condicionar en todos los demás relojes, $F$ y los $M_{a'}$ anteriores están fijos, y los precios de las dos caras lo están también. Los caminos prohibidos se definieron de modo que, incluso en el modelo de relojes compartidos, una decisión de paso o de cobro de los anteriores no dependa de los relojes ahora libres. La muestra de la franja completa tiene condicionalmente la ley ordinaria. Repetimos con la activa anterior después de eliminar la última de la esperanza.

En cada paso el costo condicional de $M_a=k_a$ es a lo sumo
$$
              C V^2/b_{n_a}\le C_m V^4/h_a .
$$
En efecto, dividimos las ventanas de las caras en $O(V)$ celdas de ancho $b_{n_a}^2$ cada una. Si hay un máximo de valor $k_a$ hay una pareja de celdas cuyo máximo es $k_a$. Para esa pareja se usa su dirección propia entre centros, que dista de $c$ a lo sumo $C V/b_{n_a}$ y es interior. En su pendiente $\rho'$ ajustamos los precios de las dos caras sumando $\rho' i$ en la entrada y $-\rho' j+|I_{n_a}|v(\rho')$ en la salida, de modo que el valor centrado con estos precios sea el entero original. Son precios de ventanas de radio fijo en las unidades de la losa y tienen residuo común. Se aplica (MasaRegular) de [bandas §5](bandas.md). La unión sobre las parejas da el costo afirmado, también si algunas listas están vacías. Se concluye (Reserva) por el producto y la comparación de §2.


## 5. Suma de las escalas

Para (MasaCercana) partimos de $V=U_0$ con $F$ todo el espacio. Las demás posibilidades se cubren por $G(V)\cap G(V/2)^c$ para los dobles sucesivos. En efecto para $V$ suficientemente grande todas las consultas son inactivas y el éxito es automático. Cada fallo a $V/2$ se cubre por la unión de §3 en los intervalos de la partición de $M(V/2)$, que existe siempre que el fallo sea posible. Por (Reserva), sumando las probabilidades, el costo es
$$
          C\mathcal W\left(U_0^{4m}+
             \sum_{V=2U_0,4U_0,\ldots} V^{4m} e^{-d(V/2)^3}\right).
$$
Para (MasaExcepcion) empezamos en $V=2U$ con la unión de eventos que cubre $E_U$ en la partición de $M(U)$. A partir del siguiente doble se vuelve a usar el fallo de $G(V/2)$, olvidando $E_U$. Así toda la suma cuesta $\le C\mathcal W e^{-d' U^3}$. Para el primer paso se permite que el evento externo use cualquier conjunto de copias en su intervalo. Al introducir las nuevas completaciones se toman copias independientes de esos relojes auxiliares.

La prueba no usa convergencia de las densidades en puntos próximos. La cota es para cada vector de enteros sobre la red original, hasta huecos de una sola fila.

