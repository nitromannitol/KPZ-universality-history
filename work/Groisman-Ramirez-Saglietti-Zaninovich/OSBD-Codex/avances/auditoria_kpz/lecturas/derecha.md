# Segunda lectura independiente de N090 y N092

14 de diciembre de 2026, Santiago de Chile. Revisión adversarial interna por un agente distinto del autor. Reconstrucción hecha a partir de los capítulos anteriores, sin consultar otros dictámenes.

**Fallo.** Verificadas las implicaciones que llevan a (Subir), (Derecha), (Derecha-libre) y (Varianza-semilla), aceptando los lemas previos precisados abajo. Ninguna requiere (CU), (IB), presión ni identificación de un campo límite. La traducción a potencias exactas en 32, línea 77, es condicional a (CU). No encuentro ninguna brecha que obligue a reparar N090 o N092. Esta lectura no certifica de nuevo todas las demostraciones de los capítulos 01–30.

En las referencias, el primer número identifica el capítulo de la tabla de versiones. Tomo precios deterministas en un compacto interior $K$, $j=v(r)$, $c=v'(r)$, $B=B_T(r)$, $R=B^2$. Todas las losas tienen relojes de Poisson independientes de tasa uno en las filas, a tiempos de corte deterministas. Cuando interviene una entrada es la de equilibrio ordinaria $\mu_r$, independiente de la losa futura. El premio sin acceso es $-\infty$ y en los momentos se pone $H^+=0$ allí antes de centrar. Rigen 01, líneas 5–31, y 03, líneas 12–28 y 67.

## N090. De la negación uniforme al campo con techo

**31, líneas 3–18.** La negación da $r_a\in K$, $T_a\ge a$ tales que para **todo** entero $m$ en $|m-cT|\le aR$ la probabilidad de superar o igualar $B/a$ es menor que $1/a$. Para cada pareja racional fija el desplazamiento es $\lfloor cT+Ry\rfloor-\lfloor Rx\rfloor$. Cabe en esa ventana eventualmente. La traslación determinista preserva la ley. Pasando a una subsucesión se tiene $r_a\to r_*$ y por 06, líneas 198–204, $c_*\in(0,1)$, $j_*\ge1$. A partir de la duplicación de 21, líneas 3–7, y por 22, líneas 31–45, $B\to\infty$ y $R=o(T)$. Para el perfil interpolado, reemplazar $R$ por $n=\lfloor R\rfloor$ equivale a cambiar el argumento por $Rx/n$ y multiplicar por $\sqrt{n/R}$. El ajuste de 16, líneas 63–68, da el mismo límite. En 26, líneas 12–27 y 54–67, las épocas 0 y 1 son nodos de la malla diádica. La interpolación de esa sección tampoco consulta el pasado. Por tanto se extraen límites independientes $X,L$ y el crudo coincide asintóticamente en probabilidad con la interpolación en compactos, contando por separado el fallo de acceso. Para $\delta>0$, Portmanteau en $(\delta,\infty)$ da $\mathbb P(L(x,y)>\delta)=0$. Numerabilidad y continuidad dan el techo simultáneo.

**31, líneas 20–35.** Para una lista finita de parejas de filas $i,j'$ la inversión de 23, líneas 89–100, usa los mismos relojes reflejados. Tras la traslación entera, las filas de referencia son $\lfloor cT\rfloor-j'$ y $\lfloor cT\rfloor-i$. Difieren en $O(1)$ de las redondeadas para $(-y,-x)$. Para sustituir el máximo de vecinos por una coordenada basta (Cuatro) en 26, líneas 19–25, a radio $C/R$, y añadir $O(|r|/B)$ por centrar. El requisito $j'>i+1$ se cumple eventualmente. La traslación común se justifica en 26, línea 72.

Para las parejas fijas basta un recinto finito de filas entre sus extremos. Los premios con piso son crecientes al añadir marcas, aun si una pareja adquiere acceso por primera vez. Vale la asociación de 01, líneas 121–134, también para funciones acotadas crecientes por integración de sus niveles. En la ley límite se pasa primero con funciones continuas. Para los sucesos decrecientes se aproxima el indicador de máximo $\le u$ por funciones que valen 1 hasta $u$ y bajan linealmente a 0 en $u+1/m$. Así se incluyen posibles átomos. Conjuntos no acotados se tratan agotando una parte densa numerable. La asociación para intersecciones finitas se conserva por convergencia acotada.

Sea $\kappa$ el coeficiente de 25, líneas 3–9, y $a=|k-i|$. Para cada par fijo de celdas el redondeo deja a lo sumo tres celdas iniciales y oscilación de al menos $a-3$ en las unidades de 24, línea 3. Si $a$ es grande, superar $-\kappa a/4$ exige un exceso total $\ge\kappa a/4$. El supremo crudo en ese rectángulo converge en ley al del límite por la aproximación compacta y el acceso. Portmanteau en la desigualdad estricta da (Losa-lineal), con constantes independientes de las celdas. No hay que hacer converger los campos en todo el plano de una vez.

## N090. Invariancia y pérdida estricta

**31, líneas 39–60.** Se traslada el ancla por $\lfloor Rx\rfloor$ y se usa el módulo del perfil para el residuo. Así $X$ tiene incrementos estacionarios como proceso. En 16, líneas 3–9, se toma el máximo hasta $\lceil RD\rceil$ y para los sufijos se resta el extremo, lo que da tras el límite $\|\sup_{|u|\le D}|X(u)|\|_q\le C_q\sqrt D$ para cada $D>0$. En particular las medias pasan al límite. Para $l=\lfloor R|x|\rfloor$ la ley en el nodo es la de $-\operatorname{sgn}(x)(S_l-rl)/B$. El costo de sustituir la suma centrada por $J_0(l/c)-jl/c$ bajo tests Lipschitz tiende a cero por 13, líneas 57–63. Componer el test convexo con cualquiera de los dos signos conserva su convexidad. El orden de 03, líneas 133–138, y el límite normal de la Poisson centrada de varianza dividida por $B^2$ tendiente a $j_*|x|/c_*$ dan (Piso-límite). Los tests $(u-a)^+$ excluyen cualquier techo finito para $X(1)$.

Por (Losa-lineal), la suma de fallos sobre las celdas de inicio es finita para llegadas en cada compacto. Además, sobre anillos de radio $2^m$ la probabilidad de que $|X|$ supere $\delta 2^m$ es $O_{\delta,q}(2^{-mq/2})$. Así $X(x)+L(x,y)$ tiende a $-\infty$ cuando $|x|\to\infty$, localmente uniforme en $y$. Se obtiene máximo efectivo y continuidad. En tamaño finito, para cada llegada $k=\lfloor cT+Ry\rfloor$, la suma del perfil en $i/R$ y del campo crudo da exactamente el término del máximo de 01, líneas 17–22, centrado en la forma indicada en 31, líneas 55–59. Por 19, líneas 100–109, y 22, líneas 47–52, para una lista finita de llegadas, el costo de restringir los inicios a $|i|/R\le D$ tiende a cero al crecer $D$, uniformemente en $T$ grande. En cada compacto fijo converge el máximo sobre la malla densa. En $y=0$ la variable es el tránsito de 18, líneas 3–12, dividido por $B$, centrado y acotado en segunda norma. Restarlo da el perfil final reanclado por equilibrio, con hasta una fila de error en la malla. De aquí la identidad en ley de procesos continuos y $\mathbb E Y(0)=0$.

**31, líneas 64–83.** Si la pérdida estricta desde cero tuviera probabilidad nula, por techo y reflexión el máximo entrante en cero sería cero casi seguramente. El menor maximizador $x_*$ existe y es medible por restricción a compactos. En ese supuesto $\mathbb P(|x_*|>a)\le C e^{-da}$ por suma de (Losa-lineal), pues allí se exige un valor cero. Condicionando en $L$, $X(x_*)$ tiene media cero y primera norma condicional a lo sumo $C\sqrt{|x_*|}$. La variable no negativa $Y(0)-X(x_*)$ tiene media cero. Al probar con la opción $x_*+1$ se fuerza un techo finito, dado $L$, para un incremento de ley $X(1)$. Contradicción.

La misma suma de fallos con los papeles de las celdas intercambiados da continuidad de $x\mapsto\max_y L(x,y)$. Se eligen $h,r_0>0$ deterministas por una unión numerable. Una cobertura finita de la unidad, traslación común y asociación dan (Perder). El número de celdas relevantes en $[0,D]$ queda acotado por $k_h$ con probabilidad $\ge1/12$ por 30, líneas 3–13 y 120–122, con $N=D-1$. Dado $X$ esas celdas son deterministas y se puede multiplicar la cota inferior por asociación, obteniendo $\varepsilon^{k_h}$. El resto de las celdas pierde ya $h$ en $X$ y no recupera nada por el techo. Basta que la probabilidad sea uniforme en los enteros $D\ge2$ para la ley límite elegida. No se exige el mismo suceso para varios $D$.

## N090. ¿Pueden los inicios exteriores reponer la pérdida?

**31, líneas 87–89.** Para dos tests cilíndricos Lipschitz acotados a radio $A$ y anclas 0 y $m$, tómese $n=\lfloor R\rfloor$ y $l=\lfloor mn/2\rfloor$. Si $m>10(A+1)$, el primer soporte de gradientes está en $[-l/4,l/4]$ y el segundo en $|i|\ge l$ gracias al reanclaje. El primero usa $O_A(n)$ sitios con constante $O(n^{-1/2})$ en $\ell^1$. Por 28, líneas 27–33, la covarianza cuesta $O_A(m^{-1/2})$ también tras pasar al límite a $m$ fijo. Densidad en $L^2$ y la isometría de la traslación con reanclaje dan mezcla. La finitud del supremo en cada semieje es invariante, pues quitar un intervalo compacto y cambiar el ancla preservan finitud. Si su probabilidad fuera uno, $\mathbb P(X(\pm D)>d\sqrt D/2)$ tendería a cero. El piso de la media positiva y la segunda norma lo impiden. Por tanto $G_-\to\infty$ casi seguramente y $G_+\to\infty$ en probabilidad por la ley del máximo en $[-D,0]$. Para este último paso basta trasladar, sin invertir el perfil.

**31, líneas 91–105.** Para el borde izquierdo usamos las celdas de inicio $[-i-1,-i]$ y salida $[k,k+1]$, $i,k\ge0$. A separación $a=i+k+1$ hay $a$ pares. Para $A_i$ el supremo del módulo del perfil desde el borde en esa celda, $\|A_i\|_q\le C_q\sqrt a$. En el éxito de (Losa-lineal) el exceso positivo medio se acota por
$$
 \mathbb E(A_i-d_0a)^+\le (d_0a)^{1-q}\mathbb E A_i^q\le C_q a^{1-q/2}.
$$
En el fallo, el techo da la cota $C\sqrt a\,e^{-d_1a/2}$ por Cauchy–Schwarz. La suma con multiplicidades converge para $q>6$. El borde derecho usa las celdas opuestas con ancla $D$. Su ley es fija por independencia de $X,L$ y traslación. Para cada borde
$$
 \mathbb E(U+h-G)^+\le\mathbb E[(U+h)^+\mathbf1_{U+h>M}]+M\mathbb P(G<M).
$$
Primero $D\to\infty$ y luego $M\to\infty$ anulan el costo, sin independencia entre $G$ y $U$. A cada $D$ finito la igualdad $\mathbb E\max_{[0,D]} Y=\mathbb E M_D$ es legítima por integrabilidad y reanclaje. La pérdida fija $h\varepsilon^{k_h}/12$ contradice esa igualdad al aumentar $D$. Queda probado (Subir) con constantes locales uniformes por la negación inicial.

## N092. El reloj, el desvío total y los cortes

**32, líneas 3–21.** Para cada $K$ y $D\ge1$ fijo hay una misma elección de $a_0,d,C,T_0>0$ para todo $r\in K$, $T\ge T_0$, $|n-cT|\le D R_T$, $B_T\le x\le a_0T$. El mínimo de $h_0 w_{h_0}(r)$ en $K$ es positivo. En $[1/h_0,B_T]$ la función $b\mapsto T w_{1/b}/b$ es continua estrictamente decreciente y termina en $B_T$. Así $N_T=x/b=T/t_r(b)\ge1$. Para $\lambda x$ aún en el dominio y $\rho=b/b'\ge1$, por 22, líneas 5–11,
$$
 d\rho^{1+\alpha}\le\lambda\le C\rho^{1+\beta},
 \qquad \frac{N_T(\lambda x)}{N_T(x)}=\lambda\rho .
$$
Los índices son $1+1/(1+\beta)$ abajo y $2-\alpha/(1+\alpha)$ arriba. La elección común de $\omega$ es válida. No se prolonga la tasa fuera de su intervalo.

**32, líneas 25–49.** Fijar primero $\epsilon(A+1)\le\zeta/4$. Por 22, líneas 5–21, ambos lados de $r\pm\epsilon/B_s$ cubren velocidades a distancia al menos $d_3\epsilon^\beta w_{1/B_s}(r)$ de $c$. Escoger $L\ge1$ con $(A+1)/L\le d_3\epsilon^\beta$, después $q_0$ con
$$
 D C(1+L)^{2\Theta}q^{2\Theta-1}\le1\qquad(q\ge q_0),
$$
posible por 22, líneas 36–45. En los $q$ primeros intervalos de duración $s=T/((1+L)q)$ se prescribe el mismo avance determinista $m$ de (Subir). El último de duración $t=Lqs$ requiere $k=n-qm$, entero. Aun si los dos errores suman en vez de compensarse,
$$
 |k-ct|=|(n-cT)-q(m-cs)|
 \le D R_T+AqR_s\le (A+1)qR_s.
$$
Al dividir por $t$ resulta a lo sumo $(A+1)w_{1/B_s}/L$ para $s$ grande. Existe $z$ con $v'(z)=k/t$ y $|z-r|\le\epsilon/B_s$ en un compacto ampliado. El cálculo exacto, para una trayectoria con acceso, es
$$
 Z_r-Z_z=-(z-r)(k-ct)+t[v(z)-v(r)-c(z-r)]
 \ge-\epsilon(A+1)qB_s .
$$
Se paga el desvío completo. Omitir $n-cT$ en ese cálculo dejaría una deuda para las parejas de borde.

Por 23, líneas 53–60, aplicado con precio $z$ y desplazamiento exactamente característico, la primera norma del valor con piso es $\le C B_t(z)\le C'(Lq)^\Theta B_s(r)$. La comparación de centros de 22, línea 45, se usa a tiempo $s$, donde está justificada. El fallo de alcanzar $-(\zeta/4)qB_s$ para el crudo cuesta a lo sumo
$$
 (4C'/\zeta)L^\Theta q^{\Theta-1}+C e^{-dLqs}.
$$
Aumentar $q_0$ para el primer término y luego $s_0$ para el segundo permite un costo $\le1/2$. Todos los tiempos y filas de corte son deterministas. Se multiplican las probabilidades de las losas independientes con la convención $(a,b]$. La suma da $\zeta qB_s/2$ con probabilidad $\ge p^q/2$.

**32, líneas 51–55.** Con $q=\lceil C_*N_T(x)\rceil$, $C_*\ge q_0\ge1$, se tiene
$$
 \frac{t_r(b)}{2(1+L)C_*}\le s\le t_r(b),\qquad
 qB_s\ge d(1+L)^{-\Theta}(q/N_T)^{1-\Theta}x.
$$
La segunda cota es (Reloj) hacia atrás. Fijar $C_*$ para cubrir $x$, después $b_0$ con $\inf_K t_r(b_0)\ge 2(1+L)C_*s_0$, después $a_0<\min_K w_{1/b_0}/b_0$, y finalmente $T_0$ grande. Así $s\ge s_0$ incluso para $x=a_0T$, y $q\ge q_0$ incluso para $x=B_T$. De $q\le2C_*N_T$ resulta la exponencial inferior.

## N092. Simultaneidad y varianza

**32, líneas 59–64.** Sea $C'\ge\max(1,2C_0)$. Si $b'=C'b\le B_T$, entonces
$$
 C_0 T/t_r(b')\le C_0 N_T/(C')^2\le N_T/(2C')=x/(2b').
$$
Con $u=N_T/(2C')$ en 25, líneas 57–63, se domina el evento para cualquier trayectoria de duración completa que toque la celda prescrita, descartando la penalización no negativa. Si $b'>B_T$, entonces $N_T=(B_T/b)^2 w_{1/b}/w_{1/B_T}\le C(C')^{2+\beta}$ y basta el prefactor. La celda transversal es determinista, el instante de toque y las dos filas pueden ser aleatorios. Para la pareja prescrita se elige una celda que contiene la fila inicial a tiempo cero.

**32, líneas 66–76.** Con $W^{(n)}$ el máximo libre de destino $n$ y $F$ el fallo de acceso,
$$
 Y=H^+_{0,T}(0,n)+rn-jT
 \le W^{(n)}-jT+(rn)^+\mathbf1_F.
$$
En $F$ se usa $W^{(n)}\ge0$ por la vertical. Luego $\mathbb E Y\le C_DTe^{-d_DT}$ por 01, líneas 26–31, y 23, líneas 53–60. Además $\|Y\|_2\le C_DB_T$. Con $\delta=e^{-C}$ de la cota inferior a $x=B_T$, se tiene $\mathbb P(Y\ge B_T,F^c)\ge\delta$, y para $T$ grande
$$
 \delta B_T/2\le\mathbb E Y^-\le
 \delta B_T/4+C_DB_T\sqrt{\mathbb P(Y\le-\delta B_T/4)} .
$$
Restar $\mathbb P(F)$ deja aún una constante positiva $\eta$ de probabilidad de signo negativo con acceso. Para $1\le N_T\le M$ se usa $1-\eta\le\exp[-(-\log(1-\eta))N_T/M]$. Para $N_T\ge M$ se absorbe el prefactor tomando $M$ suficientemente grande. La exponencial sin prefactor queda probada para cada pareja determinista, uniformemente en la ventana, sin afirmar un suceso simultáneo en todas las parejas. El minorante por concatenación tiene el mismo alcance puntual uniforme.

Dos copias independientes de $Y$ tienen, en cualquiera de los dos órdenes opuestos, separación al menos $(1+\delta/4)B_T$ con probabilidad $\ge\delta\eta$ por orden. La identidad de varianza da el minorante $\delta\eta(1+\delta/4)^2 B_T^2$ para $H^+$, y la segunda norma el mayorante. El crudo con $-\infty$ no tiene esa varianza. Sólo en 32, línea 77, se introduce $w_{1/b}\asymp 1/b$ para obtener $B_T\asymp T^{1/3}$, $R_T\asymp T^{2/3}$ y $N_T\asymp x^{3/2}/\sqrt T$.

## Versiones consultadas

Archivos de prueba con fecha local de modificación, hora de Santiago (UTC−3), y SHA-256. La tabla distingue los dos textos revisados de las premisas y convenciones consultadas.

| Capítulo | Archivo | Modificación | SHA-256 |
|---|---|---|---|
| 31 | [31_positivos.md](../prueba/31_positivos.md) | 2026-12-14 21:16:09 | `655732728d093296a093e396145badc4f9f2683f93999b1d576c6581c9a46f96` |
| 32 | [32_derecha.md](../prueba/32_derecha.md) | 2026-12-14 21:18:07 | `cebbca950e542dcb7bff46ada2d2c78e7fc7d38ab105af7a4bbcf4b228744bb9` |
| 01 | [01_modelo.md](../prueba/01_modelo.md) | 2026-12-14 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| 03 | [03_equilibrio.md](../prueba/03_equilibrio.md) | 2026-12-14 18:43:54 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| 06 | [06_velocidad.md](../prueba/06_velocidad.md) | 2026-12-14 18:54:04 | `854da77aad4e8c0db2a4fd0667c81f957ff320fa7e63e6fe49118dcb74d82012` |
| 13 | [13_bandas.md](../prueba/13_bandas.md) | 2026-12-14 19:23:27 | `26876aafe01f85b2c213aad9f36cc0a3e846c865869b02d552165a794eed6c69` |
| 16 | [16_difusivo.md](../prueba/16_difusivo.md) | 2026-12-14 19:30:53 | `035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149` |
| 18 | [18_franja.md](../prueba/18_franja.md) | 2026-12-14 20:38:10 | `f982a5dbf48a4990db9b7932c41b16a29a7cd0d08f0c8de8d462949ffcc2fa1f` |
| 19 | [19_replicas.md](../prueba/19_replicas.md) | 2026-12-14 20:39:29 | `fc1d77cac1e6a6401a026dcd8a18631c65b9453bae65e8547c774881f892af60` |
| 21 | [21_duplicacion.md](../prueba/21_duplicacion.md) | 2026-12-14 20:45:24 | `c5bc3bcceeb6fc6052903e6e9397ee63d6c898f3e56ab23cc87fc09bdce648b8` |
| 22 | [22_escalas.md](../prueba/22_escalas.md) | 2026-12-14 20:46:50 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| 23 | [23_puentes.md](../prueba/23_puentes.md) | 2026-12-14 20:56:07 | `adf0a143f3460292679926aa96087ac66b82ee9a2b2c373d09bd5c74d8373099` |
| 24 | [24_tramos.md](../prueba/24_tramos.md) | 2026-12-14 20:50:43 | `8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a` |
| 25 | [25_excesos.md](../prueba/25_excesos.md) | 2026-12-14 20:56:08 | `4ef92aba93c3821ebfec5ea82c83b0ddfc8debb411e4820a6a09f583c663d2bb` |
| 26 | [26_cuatro.md](../prueba/26_cuatro.md) | 2026-12-14 20:54:22 | `cd5d885f26906a7bf1aa6659ee579f0eb629d1415311efb979aa13da627069a9` |
| 28 | [28_mezcla.md](../prueba/28_mezcla.md) | 2026-12-14 21:00:53 | `820a8767ba9f34c10ce692dc72b817eb2f07a5e945c97fd4a0cb5d28859f52e7` |
| 30 | [30_maximos.md](../prueba/30_maximos.md) | 2026-12-14 21:10:13 | `c5f724c9cb8bdaf29b4ea39b9f6e50ddb2dcaff6e47d8a98e837680a4815dae0` |
