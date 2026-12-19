# Alineación de ofertas y centrado por traslaciones

**Control favorable** a la combinación de [parejas simples v2](../../revisiones/parejas_simples.md) §§8 y 6.4 para (744)–(747). No hace falta (604), ni la construcción geométrica de §§6.1–6.3 de ese informe. A continuación se propone una redacción más corta. En el §4 incluyo dos variantes propias, una que adelanta este paso a los capítulos 01–06 y otra que evita incluso los desplazamientos largos del perfil antiguo.

15 de diciembre de 2026, Santiago de Chile, v1 para revisión. El argumento de escaleras de §8 y el centrado de §6.4 son del otro revisor, texto de huella be239708b30eb10f18ac5a5fa394dd9112e2d0b55fb4740f689576244166a3e7. Redacción y variantes aquí por el revisor de energía. Uso los capítulos [01](../capitulos/01_relojes.md) v2 §§1–3, [03](../capitulos/03_equilibrio.md) v2 §§1–3, [05](../capitulos/05_gradientes.md) v2 §§1–3 y [06](../capitulos/06_separacion.md) v1 §§1–4, [085](../../avances/085_exterior.md) v1 (559) para las oscilaciones en la versión breve, [092](../../avances/092_ramas.md) v1 §§3–4 (667) para la frecuencia de orígenes y [102](../../avances/102_respuesta.md) v1 §§1–3 para la notación. La parte que usa (667) admite el reemplazo por (5.6) del §4.1. La cuenta local de 06 incluye una idea anterior mía.

## 1. Alineación en la misma losa

En equilibrio minimizante de precio $r$ en un compacto interior, escribamos $H_i=h_i(-T)$ y $K_i(x)$ para el núcleo físico a $x$ a fecha cero. Los relojes unitarios de BD bilateral son independientes de la entrada y se reutilizan en los retornos. Sea $J$ un intervalo determinista de $m+1$ sitios. Para $z\ge0$, salvo probabilidad $\le C m(1+z)/L$, simultáneamente en $i\in\mathbb Z$ y $x,y\in J$,
$$
 H_i+K_i(x)\ge h_x(0)-z
 \quad\Longrightarrow\quad
 K_i(y)>-\infty,\qquad K_i(y)-K_i(x)=h_y(0)-h_x(0).
 \tag{AL1}
$$
Basta disponer para cada perturbación $H_i+\delta i$ con $|\delta|\le\delta_0$ de probabilidad $\le C/L^2$ de distintos orígenes mínimos en dos destinos vecinos. Se puede tomar $L=\lfloor T^{1/6}\rfloor$ por §4.1, o $L=\lfloor\inf_{r'}B_T(r')\rfloor$ como en (PS5), sobre un compacto ampliado con margen. En el segundo caso se aplica la prueba de (667) al precio $r'=r-\delta$, pues los incrementos centrados de la entrada son idénticos a los originales, independientes de la losa. Esto conserva (668), el piso por una misma fila en la ventana, el costo de la entrada en el tubo y la estacionariedad espacial de gradientes. (664) da así el número medio acotado de orígenes distintos en $1+\lfloor B_T(r')^2\rfloor$ destinos. Orden y traslación dan el costo por vecino. Sólo se invocan los argumentos de [092] anteriores a la identificación de la curvatura.

**Prueba.** Tomemos $a=\lceil z\rceil+2$ y supongamos $a/L\le\delta_0$, pues si no basta aumentar la constante. Comparamos en los mismos relojes, para cada signo, la entrada original con
$$
 H_i^*=H_i\pm ai/L,\qquad H_i^u=H_i\pm a\lfloor(i-u)/L\rfloor,\quad 0\le u<L
$$
para todas las fases enteras. Por orden y medias la distancia de los gradientes finales entre la inclinada y la original cuesta exactamente $a/L$ en primera media por arista. En efecto sus gradientes iniciales están ordenados y cada sistema preserva su media por traslación de los aumentos, integrables por (1.2) y el primer momento del gradiente.

La diferencia escalera menos inclinada a la salida queda en un intervalo de largo $a$ por comparación con la entrada. En un tramo de destinos donde la inclinada tiene un mismo origen mínimo $i$, esa diferencia es máximo de dos ramas, una no creciente y otra no decreciente. Para verlo se separan en la escalera las filas $k\le i$ y $k\ge i$, usando (1.4) en $K_k(x)-K_i(x)$, también si hay inaccesibilidad. La variación cuesta $\le2a$ en el tramo y $\le a$ al cambiar de tramo. En $M$ aristas su media es $\le 2a+CMa/L^2$. La suma en fases es estacionaria espacialmente en gradientes, pues la traslación permuta las fases salvo constantes. Sumando en $u$, dividiendo por $M$ y agotando, en una arista
$$
 \mathbb E\max_u|\eta^u-\eta|
 \le \mathbb E|\eta^*-\eta|+\sum_u\mathbb E|\eta^u-\eta^*|
 \le C a/L .
$$
Por integralidad de las escaleras y de la base, salvo probabilidad $Cma/L$ todas las escaleras conservan los gradientes finales en $J$, para ambos signos, y la base tiene un origen mínimo común $i_0$.

Sea $i>i_0$ una fila de (AL1). Póngase el salto creciente en $i$. En el sitio testigo la ganancia es al menos el valor del escalón en $i$ menos $z$, superior a la posible desde toda fila $<i$. La ganancia es constante en $J$. Por ello hay un ganador de la escalera hacia el mínimo de $J$ desde $i'\ge i$. Por cruce con $i_0$ se accede desde $i'$ a todos los destinos, y también desde $i$ por el intervalo de acceso retrospectivo. Respecto del destino mínimo la diferencia de núcleos es no decreciente con la fila. En $i_0$ es la diferencia de alturas finales y en $i'$ no la excede por optimalidad hacia el mínimo y constancia de la ganancia. En $i$ hay igualdad. Para $i<i_0$ se usa el descenso entre $i$ e $i+1$ y la referencia en el extremo derecho. Esto prueba (AL1).

## 2. Edad inicial en el cambio de separación

Tomemos dos grupos finitos no vacíos $A<B$ de destinos en $J=[-n^2,n^2]\cap\mathbb Z$, con premios físicos deterministas reales. En la notación de (743) sean $F,G$ los máximos de ambos, $G^+$ el del segundo grupo movido una columna hacia la derecha y $X=G-F,\ Y=G^+-F+r$. En un corte $u$ tomamos las ofertas $P_i,Q_i$ hacia los grupos incluyendo los premios. Para un precio relativo $z$ usamos el máximo $R(u,z)$ de (6.1) con $p_i=P_i,\ q_i=Q_i-z$ y la deriva $\Gamma$ de (6.3), sumada en la interfaz. La traslación del grupo conserva su ley interna y $\mathbb E Y=\mathbb E X$. Por (6.2),
$$
 \int_{-T}^0\mathbb E\Gamma(u,z)\,du
        =\mathbb E[F+(Y-z-r)^+-R(-T,z)] .
 \tag{AL2}
$$
El adjunto conmuta con los máximos sobre premios, y los conos de todas las etiquetas con sus vecinas dan integrabilidad a $n,T,z$ fijos como en 06. Podemos omitir la unión finita de traslaciones de $\mathbb Z$ que contienen todos los posibles empates entre grupos, tanto a nivel de fila como de salida.

Sea $F_j,G_j,X_j$ la misma lectura en el extremo final con entrada $H_{i+j}$ en $-T$ y el mismo futuro, $X_j=G_j-F_j$. Entonces $X_0=X$. Para $D_j=G_{j+1}-G_j$ y $V=1+\max_i|H_{i+1}-H_i|$ en las filas viables, se tiene
$$
 |R(-T,z)-F-(X-z)^+-D_0\mathbf1_{\{X>z\}}|
           \le 2V\mathbf1_{\{|X-z|\le 2V\}}.
 \tag{AL3}
$$
En efecto, en la banda el corrimiento cambia el máximo ordinario en a lo sumo $V$. Para $X>z+2V$ cada ganador de $G_1$ pertenece a la clase derecha y su oferta descontada supera $F$. Para $X<z-2V$ queda el ganador de $F$.

Si (AL1) vale hasta déficit $4V$, la izquierda se anula para todo $z\ne X$. Toda fila con oferta a distancia $\le 4V$ del máximo de un grupo tiene ese defecto a lo sumo en el destino que realiza la oferta. En ella se tiene $Q_i-P_i=X$ por (AL1). Para $X>z$ un ganador de $G_1$ pertenece a la clase derecha por su defecto $\le2V$ en $G$. Todo rival izquierdo que lo alcanzase tendría defecto $\le V$ en $F$, contradicción. Para $X<z$ se conserva el ganador de $F$ y todo rival derecho que lo alcanzase tendría defecto $\le V$ en $G$, imposible por el mismo motivo.

## 3. Centrado por una única media sobre traslaciones

Para $P=\lfloor T^{1/12}\rfloor$ denotemos en las mismas filas viables
$$
 U=\max_{i,\ 0\le j\le P}|H_{i+j}-H_i+rj|,\qquad
 V_* = 1+\max_{i,\ 0\le j<P}|H_{i+j+1}-H_{i+j}|.
$$
Por (559), (5.1) y el número medio polinómico de filas determinado por el futuro independiente, $\|U\|_4\le C\sqrt P\log T$, $\|V_*\|_4\le C\log T$ si $T\ge (2+n)^2$. El fallo de $4\max(U,V_*)\le P$ es menor que cualquier potencia inversa de $T$ por las mismas colas. Exigiendo además (AL1) al nivel $P$, con $L\ge c T^{1/6}$, el fallo total es $\le C n^2 T^{-1/12}$.

En el éxito se anula el error de (AL3) y $X_j=X$ para todo $j\le P$. En efecto para cada destino un origen ganador tras trasladar la entrada tenía defecto original $\le2U$. Por (AL1) la ganancia conseguida por esa fila se puede realizar en todos los otros destinos con la misma diferencia respecto de sus alturas iniciales de comparación. Al cambiar el destino de partida de este razonamiento, todos los incrementos son iguales.

Por traslación de los gradientes en $-T$ e independencia del futuro,
$$
 \mathbb E[(D_0+r)\mathbf1_{\{X>z\}}]
  =\frac1P\sum_{j<P}
        \mathbb E[(D_j+r)\mathbf1_{\{X_j>z\}}].
$$
Las sumas en $j<P$ empiezan en cero. Tras restar el número determinista $a_0=\max_{y\in B}(b_y-ry)-\max_{x\in A}(a_x-rx)$, cada $X_j$ tiene norma cuarta $\le C n$ por (559) al final. Sustituir todos los $X_j$ de la derecha por $X$ cuesta en $L^1(dz)$ a lo sumo
$$
 \frac1P\sum_{j<P}\mathbb E[(V_*+|r|)|X_j-X|\mathbf1_{\rm fallo}]
          \le C n^2(\log T)T^{-1/24}.
$$
La suma de los factores $D_j+r$ es $G_P-G+rP$, de media cero por estacionariedad y módulo $\le U$. Se puede restar al indicador restante el de $a_0>z$. De aquí un costo adicional $\le P^{-1}\mathbb E[U|X-a_0|]\le C n(\log T)T^{-1/24}$. El error de (AL3) integrado y promediado cuesta $\le8\mathbb E[V^2\mathbf1_{\rm fallo}]\le C n(\log T)^2 T^{-1/24}$.

Por (AL2), la integral creciente de la respuesta converge en $L^1(dz)$ y casi en todo precio a
$$
     \mathbb E[(Y-z-r)^+-(X-z)^+]+r\mathbb P(X>z),
$$
con error en esa norma $\le C n^2(\log T)^2 T^{-1/24}$. La expresión es integrable por igualdad de medias y segundos momentos finitos de $X,Y$, separando el triángulo que sigue. La monotonía identifica el error con la masa de edades mayores que $T$. Resultan (744) y (746). Al poner $t=z+r$ se quita el triángulo
$$
 (X-z-r)^+-(X-z)^++r\mathbf1_{\{X>z\}},
$$
no negativo, de área $r^2/2$ y con $|t-X|\le|r|$ en su soporte. Probar con $\phi(t/s)$ acotada Lipschitz da (747), incluido el caso constante por integración de las partes positivas con sustracción afín en $t<0$. Todas las cotas son uniformes en los premios deterministas. La identidad casi en todas partes en $z$ no se puede particularizar a un precio excepcional.

## 4. Dos variantes más elementales

### 4.1. Escaleras antes de la geometría adaptada

Para obtener (AL1) con $L=\lfloor T^{1/6}\rfloor$ basta esta observación sobre la proposición 9 del capítulo 05. (5.6) sigue valiendo desde $H_i+\delta i$ si $|\delta|\le\delta_0$ con $\delta_0$ suficientemente pequeño según el compacto. La lectura inclinada tiene gradientes estacionarios en el espacio a cada edad. Su distancia media por arista respecto de la base es $|\delta|$ por orden y conservación de medias. Se redondea con fase uniforme independiente como en 05, lo cual conserva estacionariedad en gradientes y cambia en a lo sumo uno cada gradiente de salida. Así el lado derecho de (5.7) está acotado uniformemente.

En la prueba de (5.6) sólo resta justificar la localización al corte elegido $0<u<T/2$. Conservamos los precios y las brechas estrictas usados para el precio original $r$ en 05 §3. A esa fecha y para todos los sitios de módulo $\le 2T+2$, los conos hasta la entrada quedan en $[-C_0T,C_0T]$ salvo fallo exponencial por (1.2). Por (1.3), en esos sitios el perfil inclinado redondeado difiere del de equilibrio en a lo sumo $C_0|\delta|T+1$ con ancla inicial común. Se fija $\delta_0$ para que el doble de ese costo sea eventualmente menor que la mitad de la tolerancia de localización, ya que la duración restante es $\ge T/2$. La otra mitad queda para (5.1) en la base. Las distancias mayores se excluyen por los alcances. La proyección, el signo, la distancia media uno entre los orígenes de dos vecinos, la unión en niveles y el retorno a la entrada real de 05 §3 usan sólo estos controles. Así la frecuencia en la inclinada es $\le CT^{-1/3}$. Esto demuestra la versión de (AL1) necesaria para los §§2–3 sin usar [092].

### 4.2. Centrado mediante variación en un bloque de salidas

Otra opción para sustituir el §3 usa el mismo argumento de dos ramas de §1. Esta variante y §4.1 juntas dan (744)–(747) **ya con los capítulos 01–06**, sin (559) ni (604).

En el pasado común de 03 §3 comparemos las rectas de precio $r$ de edades $T$ y $2T$ hacia cero. En un bloque de $M$ aristas, salvo fallo $CM T^{-1/3}$ por (5.6), la recta más joven tiene un único origen mínimo común. En ese evento la diferencia de las alturas de salida tiene variación a lo sumo el doble de su oscilación por las dos ramas de §1, aplicadas con las dos entradas efectivas en $-T$. La media de la oscilación cuesta $\le C\sqrt M\log(2+T)$ por (6.6) a orden cuatro y descomposición de cada prefijo en diádicos. En efecto al nivel $j$ hay $\le2^j$ posibles incrementos de longitud $\le2M2^{-j}$, cuyo máximo cuesta el techo individual por $2^{j/4}$. En el fallo basta Cauchy por arista con (5.1). Por traslación y dividiendo por $M$,
$$
 \mathbb E|\eta^{[T]}_0-\eta^{[2T]}_0|
       \le C M^{-1/2}\log(2+T)+C\sqrt M\, T^{-1/6}.
$$
Tomamos $M=\lceil T^{1/6}\rceil$ y sumamos sobre las edades diádicas. Por (3.3) la comparación de la última recta con el equilibrio en los mismos relojes tiende a cero. Obtenemos
$$
 \mathbb E|\eta^{[T]}_0-\eta^{\rm eq}_0|
                       \le C T^{-1/12}\log(2+T).
 \tag{AL4}
$$
Este razonamiento comparte con (515) de [081](../../avances/081_separacion.md) v1 §6 la suma en edades. Aquí se usa la oscilación al final y un único bloque de origen común.

Sea $\widehat X$ el contraste entre los dos grupos partiendo de la recta exacta en $-T$. Depende sólo de la losa. Condicionalmente en ésta, $\mathbb E[D_0+r\mid\mathrm{losa}]=0$, pues al sustituir $H_i-H_0$ por $H_{i+1}-H_1$ se preserva la ley y el cambio medio de ancla es $-r$. Se sustituye el indicador de $X>z$ por el de $\widehat X>z$, con costo integrado a lo sumo $\mathbb E[(V+|r|)|X-\widehat X|]$. La diferencia de contrastes se acota por la suma de discrepancias absolutas entre gradientes de ambas lecturas en $J$. Su norma uno es $\le C n^2 T^{-1/12}\log(2+T)$ por (AL4) y su norma dos $\le C n^2$ por (5.1). Al restringir $V\le C_1\log T$ con $C_1$ grande el costo es $\le C n^2 T^{-1/12}(\log T)^2$. En el resto se usa la cola de $V$ por (5.1), los conos y Cauchy, con costo $O(n^2 T^{-2})$ para $T\ge(2+n)^2$. Para (AL3) pedimos (AL1) a $4C_1\log T$ y usamos la misma partición según $V$. El costo integrado es $\le C n^2 T^{-1/6}(\log T)^3+O(T^{-2})$. Con esto se concluye como en el §3.

Si ya se tiene (559), basta una sola aplicación de la comparación por bloque, a dos equilibrios inicialmente independientes en $-T$ con el mismo futuro. La oscilación cuesta entonces $C\sqrt M$ en esperanza, el error por arista es $CT^{-1/12}$ y $\widehat X$ se toma de la segunda entrada. Se condiciona en esa entrada y la losa, y el resto es idéntico. Ésta es la sustitución más corta del §3 si se prefiere una prueba de centrado por independencia.
