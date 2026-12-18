# Auditoría independiente de la geometría para la varianza del plano

**Dictamen favorable a la cadena geométrica de 008 v1 §1.** Reconstruí los pasos (8)–(25) de 002 v2, 003 v1 y 004 v1 desde las reglas y los relojes. No encontré una brecha que invalide la cota. En particular, (25) permite selección por el ambiente y no exige independencia a lo largo de un camino. La prueba necesita distinguir los sucesos locales de los gradientes reales de edad arbitraria. Detallo la construcción en §4.

2026-12-15 00:21:20 -0300 (America/Santiago). Auditoría interna realizada desde cero, sin tomar dictámenes anteriores como hipótesis. En las adendas propongo demostraciones más breves para el artículo de varianza. Son propuestas separadas y requieren revisión independiente.

## 1. Alcance y dependencias

Trabajamos en $\mathbb Z$ con relojes de Poisson independientes de tasa uno. Una marca en $i$ reemplaza $h_i$ por $\max(h_i+1,h_{i-1},h_{i+1})$. El salto ocurre en la marca del destino y no cobra. La permanencia en marca propia cobra uno y se puede omitir cualquier marca. Se conservan los mismos relojes al volver a un sitio. Una marca de corte se atribuye al primer tramo. La entrada final de interés es el plano cero, el tiempo $T$ real determinista y $B_T=h_0(T)$ centrado en su esperanza. En las comparaciones se usan la recta $h_i(0)=-ri$ y el premio $H_{0,t}(x,y)$ con semilla de valor cero en $x$ y $-\infty$ fuera, conservando $-\infty$ si no hay acceso. La dirección es $(y-x)/t$. Todas las probabilidades ordinarias se toman antes de elegir un camino.

Usé las siguientes fuentes, todas en `avances/`.

| Archivo | Versión y secciones | Dependencia comprobada |
|---|---|---|
| `001_insercion.md` | v2 §§1,4 | Cono, fronteras marginales, actividad y orden de gradientes |
| `002_afin.md` | v2 §§1–4 | Forma, (8), (9), (10) y su inducción |
| `003_coronas.md` | v1 §§1–6 | (13), con sus coeficientes originales |
| `004_gradientes.md` | v1 §§1–4 | Árbol, pendientes separadas, comparación y localidad |
| `005_influencias.md` | v2 §§1–3 | Interfaz de (24)–(25) con la selección de caminos y el promedio espacial |
| `006_constante.md` | v2 §§1–4 | Requisitos geométricos de la otra rama y posible cambio de exponentes |
| `008_disyuncion.md` | v1 §1 | Orden lógico de la cota superior |

Huellas SHA-256 de los tres textos centrales, en orden.

~~~
5157999baea632b478ececb184f11994d6dd8538089fe5af3c63f03c2f6998ab  002_afin.md
c51ffdfb78be9f1e63b4420b4f7a9b0cd0f76b3f94b71ce56637de3ab23dc457  003_coronas.md
28b4934d435970daa11b35868ddb63c1b8ebd41a141e75d2453bf0225e14219c  004_gradientes.md
~~~

**003b es prescindible.** Para la cota superior basta (13) con la corona de masa mayor que $\rho^{1/4}$. El árbol acepta átomos y la construcción de (23) usa una diferencia de valores de $v$, sin evaluar una derivada en una pendiente elegida. `003b_diferenciabilidad.md` v2 §2, `007_equilibrio.md` v2 y 008 §§2–4 intervienen en resultados adicionales. `009_frente.md` v2 §§1–5 excluye la forma constante usando, entre otros insumos, 006 §§2–3 y el control próximo al frente de (11). Reemplazar la rama de 006 por 009 alarga esta prueba e impide el atajo de la adenda A. No uso esos resultados adicionales ni una fuente externa para las inferencias revisadas.

La cadena de la cota superior necesita de 001 §§1,4 las estimaciones de cono y momentos de la actividad. La identidad de dos futuros es una interpretación válida de la varianza si se establece 001 §3. No hace falta usar la dispersión de esos dos futuros como hipótesis para (25). Este dictamen se concentra en la geometría y en la interfaz con 005 y 006, sin sustituir las revisiones detalladas de Clark–Ocone, la codificación en bits o la segunda rama.

## 2. Revisión de la forma y de (8)–(12)

### 2.1. La forma está definida sin equilibrio

Para un destino fijo y tiempo $t$, la cota $3^{n-1}t^n/n!$ sobre listas de al menos $n$ marcas, incluyendo saltos, se obtiene leyendo las últimas $n$ en orden inverso. El momento factorial en sitios repetidos cuenta tiempos distintos. El máximo $L_t$ de esas longitudes controla desplazamientos y cobros. En particular $\mathbb E L_t\le Ct$ también para $t\le1$ por suma directa. Cada frontera retrospectiva avanza con esperas exponenciales de tasa uno empezando por la marca del propio destino. Es suficiente la ley de cada margen. Los dos márgenes comparten su primera espera.

Sea $W_t(r;y)$ la altura desde la recta, sumándole $ry$, y $m_r(t)=\mathbb E W_t(r;0)$. Tomar primero un óptimo en la última losa y condicionar en ella deja una continuación anterior independiente de media $m_r$ en el sitio elegido. Así $m_r$ es superaditiva y $0\le m_r(t)\le C(1+|r|)t$. Dividir un horizonte arbitrario en losas de una duración fija más un resto prueba $v(r)=\sup_{t>0}m_r(t)/t=\lim m_r(t)/t$. La convexidad y paridad se conservan. El máximo de los alcances marginales dividido por $t$ converge a uno en primera media. Da la cota Lipschitz de $v$, y la frontera del signo favorable da $v(r)\ge |r|$. La permanencia da $v(r)\ge1$. La cola factorial a partir de $(3\mathrm e+\delta)t$ da $v(0)\le3\mathrm e$. La dual $g(c)=\inf_r(v(r)-rc)$ es finita en $[-1,1]$, continua y cóncava allí por concavidad y semicontinuidad superior, y vale $-\infty$ fuera. Para $|c|\le1-\delta$ la coercividad $\delta|r|$ acota uniformemente todos los minimizadores. El apoyo de $v$ en $r$ recupera $v(r)=\max_c(g(c)+rc)$.

### 2.2. El cambio de tiempo vale para ambos signos

El mapa de gradientes de 001 §4 es creciente por coordenadas y conserva la suma del par. En consecuencia, acoplando dos entradas conjuntamente invariantes en espacio, compensar los dos relojes que afectan una coordenada da la contracción de la primera norma media. Los momentos locales finitos en tiempos acotados siguen del cono. En el plano $\mathbb E|\eta_0(t)|\le2\mathbb E a_0(t)$ por $\mathbb E\eta_0(t)=0$ y $a_0\ge\eta_0^+$. Como la integral de la actividad hasta $b$ es $\mathbb E B_b\le Cb$, para cada $t$ se puede elegir $u$ en $[0,1+t]$ con la suma de las primeras normas en $u$ y $u+t$ acotada uniformemente. La contracción al comparar el plano con la entrada a edad $u$ da la cota uniforme en $t$. Otro acoplamiento con la recta da $\mathbb E a_0^r(t)\le C(1+|r|)$.

Para $a=(1+|r|)^{-1}$, $m=a m_r$, las marcas del soporte de la lista inversa $A$ son las únicas que pueden cambiar $V_s(A)=\mathbb E\max_i(A_i+a h_i^r(s))$. Retroceder una marca en $i$ envía a los dos vecinos el valor **previo** $A_i$, y a $i$ el valor $A_i+a$. Aplicar esa misma marca en el perfil del extremo de la evolución directa da
$$
   0\le V_s(R_iA)-V_s(A)=p_i\le m'(s),\qquad
   \partial_s V_s(A)=\sum_i p_i .
$$
La derivada es continua por compensación en soporte finito, ausencia de marcas en tiempos deterministas y dominación en intervalos acotados por el cono. La cuerda entre cero y $m'(s)$ del mapa $x\mapsto e^{\theta x}$ da $e^{\theta p_i}-1\le\theta c_s p_i$ igualmente cuando $\theta<0$. Así la deriva se cancela por arriba con $s'(u)=-c_{s(u)}$. El soporte aumenta a lo sumo en dos por marca efectiva y todos los valores alcanzados tras una cantidad fija de marcas están acotados. Se puede detener, integrar y aplicar Fatou al quitar la parada porque el número de marcas efectivas es finito en cada duración por el cono. Finalmente $a\le m'\le C$ y $|c_s-1|\le C|\theta|$ para $|\theta|\le1$. Esto prueba (8), incluyendo el carácter absoluto de las constantes.

### 2.3. El sesgo y la inducción de puntos fijos

La suma de las exponenciales a desplazamiento fijo de 002 §3 es submultiplicativa porque al componer se mayora el máximo de exponenciales por su suma y las dos losas son independientes. La falta de acceso aporta cero a esa suma. El máximo afín a duración $kt$ da por Jensen el límite inferior $Z(t)\ge e^{\theta a t v(r)}$. Fuera de $|n|\le Dt$ la suma se acota usando $(1+2L_t)e^{\theta L_t}\mathbf1_{\{L_t>Dt\}}$. En efecto $a(H+rn)\le L_t$. Dentro hay $O(1+t)$ términos dominados por el máximo. Usar (8) y $\theta$ proporcional a $\sqrt{\log(\mathrm e+t)/t}$ prueba el sesgo en (9). El exceso positivo no necesita prefactor porque $m_r(t)\le tv(r)$. Este detalle es relevante para comparar réplicas en 006 §1.

Verifiqué también la versión fuerte (10). El inicio de la inducción tiene $1.089C_0^2L^2<t\le1.10C_0^2L^2$. Entonces $0<t-C_0L\sqrt t<0.047t$ y el objetivo finito vale menos de $0.43t$. El acceso monótono hasta $t/4$ seguido de cobros en la parte restante cubre el objetivo salvo probabilidad exponencialmente pequeña. En la inducción, normalizar por $1+|r|$ transforma cada candidato en $(1-|\lambda|)H+\lambda q$, con $\lambda=r/(1+|r|)$. La constante Lipschitz por candidato es a lo sumo $2L_\tau$, y en el límite normalizado de las medias queda una constante absoluta. La malla de paso $O(T^{-2})$ cubre toda la recta incluso al acercarse a ambos infinitos. Hay polinomialmente muchas pruebas y la elección sucesiva de $K,C_0$ y luego del coeficiente $b$ en $u\le bT$ permite absorberlas.

En un paso no inicial, $h=.99t$, $\tau=.01t$, $e=KL\sqrt\tau$, $A=\tau+e$ y $B=h-C_0 L\sqrt h$ cumplen $A\le B\le100A$. En efecto $h>1.089 C_0^2L^2$ y $e\le\tau/100$. Además $C_0(1-\sqrt{.99})\ge 201 K/10$ para $C_0\ge5000K$. De ahí
$$
 A+B-|y-x_0|\ge2e(1+B/A)
$$
si el objetivo es finito. Así $q_*=A(y-x_0)/(A+B)$ cae en $[-\tau+e,\tau-e]$, que está en la envolvente de desplazamientos disponibles por los límites de (12) a pendientes infinitas. Minimizar $W(r)-rq_*$ da dos ganadores que encierran a $q_*$ porque es una función poliédrica convexa acotada por abajo. Se permite un único ganador con desplazamiento exacto. Con el ganador más cercano $q$, el punto $z_*=q_*+(A/B)(q_*-q)$ queda entre los mismos dos. Cada ganador está por debajo de $G(A,\cdot)$ usando la desigualdad superior de (12) a **toda** pendiente. Por concavidad $G(A,z_*)\ge W(r)-rz_*$. Como $z_*=(A/B)(y-x_0-q)$, existe la conexión anterior con término $(B/A)G(A,z_*)$. La suma satisface la cota de (11) por $(1+B/A)(\tau-e)=\tau+B-(1+2B/A)e$. La pérdida en un compacto interior es $O_J(L\sqrt T)$ por el control de los minimizadores en un compacto ampliado. Es legítimo traducir el resultado a (10) para $z\le T$ reduciendo el coeficiente del parámetro de cola y usando la cota uno cuando el parámetro queda negativo. No hay una afirmación de momentos para el valor $-\infty$.

## 3. Auditoría de 003 v1

### 3.1. Apoyos y cruces a extremos fijos

Por dualidad $[R(c-),R(c)]$ es el intervalo de minimizadores con $R=-g'_+$. Para $d_0=\rho^{1000}$, $r_-=R((c-d_0)-)$ y $r_+=R(c+d_0)$ se incluye la masa de los dos extremos en $r_+-r_-$. La convexidad permite verificar (14) sólo en esos extremos por Lipschitz en el compacto ampliado. En sentido positivo la derivada a integrar para la pérdida está dominada por $r_++\rho^{1/4}$ y en sentido negativo está acotada inferiormente por $r_--\rho^{1/4}$ en la variable de pendientes $R$. Se obtiene (15) con los dos signos, aun con átomos. La corrección del tramo es
$$
 Z_r=W-(g(c)+rc)(b-a)+r(X(b)-X(a)).
$$
Es aditiva con los cortes indicados.

En (16), $M=\lceil\rho^{-1/10}\rceil$ copias del tubo central se pueden trasladar por enteros a posiciones transversales a distancia menor o igual que uno de $\xi 30ks$. La disjunción es en espacio y tiempo, lo cual conserva independencia aunque se reutilicen columnas en otras épocas. Una ruta que permanece en un tubo queda certificada por marcas interiores en sus posiciones de llegada. El destino final situado después de todos los tubos en el sentido $\xi$ garantiza que **ambos** desplazamientos transversales tengan signo $\xi$, incluso con radio $8s$ y redondeos. Para $d=\rho^{-2}s$ su módulo relativo es $\le C M s/d<\rho$. La pérdida de forma $C\rho^{1/4}Ms=o(ms)$, con $m=\rho^{1/10000}$. La potencia del exponente de (10) se verifica por
$$
   \frac{m^2s^2}{d}\ge \rho^{-4+2/10000}.
$$
La unión sobre todas las posibles parejas, de cardinal polinómico en $\rho^{-1}$, permite luego la selección del tubo. El fallo conjunto de los cruces es a lo sumo $\exp(-\rho^{-1/20})$ bajo la hipótesis opuesta a (16). El error de apoyo $C\rho^{1000}(n+2d)=o(ms)$ es uniforme en el rango. En un fallo se usa la lectura afín con origen libre, que admite la permanencia en el destino fijo. La pérdida $O(n+2d)$ veces la probabilidad de fallo es $o(ms)$, mientras el éxito da ganancia al menos de orden $ms$. Se contradice la cota de media de esa lectura. No hace falta una cota inferior de la esperanza de un premio con inaccesibilidad.

### 3.2. La escala se elige antes de enviar el horizonte a infinito

Sea $P_s(n)$ el cruce de radio $3s$ a precio $r_0=(r_++r_-)/2$ con $Z_{r_0}\ge-\sigma s$, $\sigma=(r_+-r_-)/2\ge m/2$. Para $n\le c_1 ms$ basta la permanencia por acotación del coste horario. Para $c_1ms<n\le s$ se llega al entero más próximo a $cn$ por (10), con error $c_2 mn$ y coste adicional acotado de redondeo. El exponente $m^2 n$ domina los logaritmos uniformemente. El alcance desde cero hasta duración $s$ es a lo sumo $2s$ salvo pérdida exponencial. Esto asegura el confinamiento incluso de caminos que regresan.

En duración $s^3$, el volumen del tubo es a lo sumo $(6s+2)s^3$. La densidad de sumar tasa $(\sigma+2)/s^2$ tiene segundo momento acotado uniformemente por la serie de Poisson. Dada una ruta elegida en el ambiente inicial, las marcas nuevas en sus posiciones tienen media $(\sigma+2)s$ y todas se pueden cobrar como permanencias. Por Cauchy y (16) se obtiene $P_s(s^3)\le C\rho^{1/40}/(1-o(1))$. En particular existe el primer entero $N(s)$ de probabilidad $\le q_0$ y el argumento no presupone monotonía de $P_s$. En el ancho diádico máximo, $N(s)/s^4\le2\rho^{80}$. El minimizador da $s\ge2^{-1/4}\rho^{-20}$ y $N(2^{-j}s)\ge2^{-4j}N(s)$ para todos los subanchos considerados.

### 3.3. Edades libres, mallas y certificados

Con $n=N(s)$ y $2^h$ en $[3n,6n)$, la malla de paso $l_j=2^{h-5j}$ tiene $O(2^{5j})$ intervalos en la región. Los centros de paso $\min(2^{-j}s,\zeta l_j)$ son también $O(2^{5j})$ porque $n>s$. Para $J=\lceil10^{-3}\log_2(1/\rho)\rceil$ y $j_*$ dado por $l_{j_*}\ge s^{9/10}>l_{j_*+1}$, se tiene $j_*>J$ y $2^{j_*}\le C s^{21/50}$ por $s<n\le s^3$. Queda $s_{j_*}\ge c s^{29/50}>\rho^{-6}$. El largo $l_j$ es entero y menor que $N(s_j)$ para $J\le j\le j_*$.

En (20) la duración corta cuesta a lo sumo $O((j+1)s_j)$ y los extremos tienen velocidad en el compacto ampliado. En el caso largo se usan $M_j$ copias independientes en la parte central de longitud entera anterior al primer cruce raro. Un cruce exitoso a $r_0$ pierde al pasar a cualquiera de los otros dos precios a lo sumo $6\sigma s_j$ además de su pérdida inicial. Elegir el multiplicador de $\lambda_j$ tras el de $M_j$ deja margen de acceso para todos los conectores. La unión de sus fallos sigue siendo despreciable por sus longitudes y el número polinómico de parejas. El fracaso de todas las copias de una prueba cuesta a lo sumo $(1-q_0)^{M_j}$ y se puede sumar desde $J\to\infty$ contra $C2^{10j}$. Al prolongar un extremo real se espera menos de una unidad y se hacen conexiones entre enteros de duración entre $l_{j_*}$ y $2l_{j_*}$ antes de usar la jerarquía. Los centros elegidos en las mallas contienen las filas redondeadas porque los pasos transversales divergen. Cada escala usa a lo sumo 31 intervalos. La pérdida total es $O(s^{9/10}+s(J+1)2^{-J})=o(ms)$. Los tiempos añadidos son $o(n)$ y la probabilidad después de unir los pares de tiempos es $O(2^{10J}\rho^{1/20})=o(1)$. Los criterios de existencia se deciden enumerando listas finitas en cada caja y utilizando restricciones lineales en los tiempos de corte. Esto valida (19).

La demostración de §5 es válida para las ocurrencias crecientes usadas. En la inducción para bits, el factor de $a_0 b_0$ es $1-2p\ge0$, por lo que se puede sustituir la probabilidad de la sección de ocurrencia disjunta por la cota inductiva. La diferencia respecto del producto deseado es $p^2(a_1-a_0)(b_1-b_0)\ge0$. En el adelgazamiento de Poisson las dos retenciones comparten un proceso de intensidad $1/l$ en un volumen fijo y el resto se separa en partes independientes. Así la convergencia en segunda media de la probabilidad condicional permite pasar al producto de cualquier lista finita. La lista y la región se fijan antes del límite en $l$.

### 3.4. Etapas con retornos

El centro transversal $z=\lfloor c(k+1)n+bs\rfloor-c(k+1)n$ hace que el cruce central sea un traslado **entero** del usado en $P_s(n)$. El inicio dista a lo sumo $s+1$ de $z$ y el desplazamiento de la etapa o resto no supera $s+1$ incluyendo una salida por salto. Todo cabe en $2s+2<3s$. En una salida lateral el exceso certificado se deduce de $\max_\xi Z_{r_\xi}=Z_{r_0}+\sigma|\Delta y|$. En la salida temporal el tramo abarca el intervalo central completo. Si éste pierde más de $4h_*$ y el tramo pierde menos de $2h_*$, un lado excede $h_*$, donde $h_*=\sigma s/4$.

El coste horario $g(c)+r_0 c\ge1-Cd_0$ es positivo. Cada reinicio que cruza $h_*$ lo hace en una marca con sobrepaso menor que $h_*$. Si hay $d\ge1$ reinicios, $(2d+1)h_*\le(-2+5d)h_*$. Si no hay reinicios, el certificado adicional de etapa se usa sólo al superar $-2h_*$ en una etapa completa. Así nunca se utiliza dos veces una misma marca, aunque se repitan cajas y sitios. La variación de la trayectoria es finita en el cono a tiempo fijo, de modo que hay finitas etapas.

Las transiciones de celdas ofrecen a lo sumo $3\cdot5$ posibilidades por etapa, pues se avanza a lo sumo $2n$ y se cambia la coordenada transversal a lo sumo en $s+1$. Una ruta con $M$ etapas completas y premio corregido mayor que $-Mh_*$ requiere más de $(M-1)/5$ certificados. Para $l=\lfloor M/10\rfloor$ bastan $2^{M+l}$ distribuciones en las celdas ordenadas. Por tanto se suma $15^M2^{M+l}(2q_0)^l$ sobre $M\ge T/(2n)-1$. Primero se fija $q_0$ con $30(4q_0)^{1/10}<1$, luego $\rho$ suficientemente pequeño, después se manda $T$ a infinito con $s,n,h_*$ fijos. El destino más próximo a $cT$ de (10) contradice la pérdida lineal de todos los caminos. No se necesita que la tolerancia de (10) sea uniforme al acercar $\rho$ a cero en ese límite final. Queda verificado (13).

## 4. Testigos locales de 004 v1

### 4.1. La bifurcación tolera átomos

Supongamos que $g$ no es constante. Si $\mu=d(-g'_+)$ se anulara en todo compacto de $(0,1)$, por simetría se anularía también a la izquierda de cero. La no constancia obligaría entonces a que su única masa interior fuese un átomo positivo en cero, con una vecindad perforada sin masa. Esto contradice (13). Sería injustificado deducir de (13) la ausencia de todo átomo. Aquí sólo se descarta el caso indicado.

Elijamos $K\subset(0,1)$ intervalo compacto con masa positiva en su interior. Con $\alpha=1/10000$, $\rho_{k+1}=\rho_k^{10000}$, la raíz cumple (21) para $\rho_0$ pequeño. En el núcleo $I^-$ del padre de masa $\ge4\rho^\alpha$, una mediana $x$ deja al menos media masa en cada semirrecta cerrada que empieza en $x$. Si alguna cola a distancia $h/2=\rho^{1000}/2$ alcanza $\beta=4\rho$, se conserva esa cola y la mitad opuesta. Si ninguna alcanza, el centro $I^-\cap B(x,h/2)$ conserva al menos $\rho^\alpha$, y por (13) uno de los dos lados entre $h$ y $\rho$ contiene al menos $\rho^{1/4}/2\ge4\rho$. En ambos casos los núcleos son cerrados, separados por $h/2$ o más y distan al menos $\rho$ de la frontera del padre. Ampliar cada uno por $2\rho^{10000}$ a ambos lados preserva una separación de al menos $h/4$ y da (21) en cada hijo.

En un nodo $[a,b]$ el intervalo $[R(a-),R(b)]$ tiene longitud al menos $4\rho_k^\alpha$. Para cualquier pendiente estrictamente interior, todas sus direcciones de apoyo están en $[a,b]$ por monotonía de la correspondencia dual. Usar el hermano derecho de la rama izquierda a profundidad $k$ y descender $\lceil\log_2 k\rceil$ niveles entrega $k$ intervalos dentro de él. Ordenados de derecha a izquierda y concatenados según $k$, son disjuntos y estrictamente decrecientes en posición. Sus precios medios $r_j$ son positivos, estrictamente decrecientes y acotados, incluso si los intervalos de pendientes comparten un extremo. Para dos consecutivos, con $l$ la profundidad mayor, las direcciones de apoyo en las dos zonas centrales distan al menos $\rho_l/4$ por el primer ancestro que los separa. Integrar las dos derivadas casi en todas partes en la fórmula de §2 sobre los primeros $\rho_l^\alpha/2$ da
$$
 a_j=v(r_j)+v(r_{j+1})-2v((r_j+r_{j+1})/2)
             \ge \rho_l^{1+\alpha}/8 .
$$
El resto de la integral es no negativo. Las $1+\cdots+k$ elecciones acumuladas aseguran $l=O(\sqrt{j+1})$, suficiente para (22). No se exige $\inf_j r_j>0$ para el plano.

### 4.2. El sentido del cruce y la caja que decide el fallo

Escribamos $Y_s^r=h^r_{i-1}-h^r_i$ a un tiempo de lectura $u$, con recta reiniciada en $u-s$. Para $q=r_{j+1}<p=r_j$ usemos un óptimo de $q$ de duración $S$ a $i-1$ y otro de $p$ de duración $s$ a $i$, con $1\le s\le S$. Sean $w_q,k_q$ y $w_p,k_p$ los premios y desplazamientos de sus sufijos de duración $s$. Al pedir el premio afín total a $q$ por encima de $Sv(q)-e$ y el de todos los prefijos posibles por debajo de $(S-s)v(q)+e$, se obtiene $w_q+qk_q\ge sv(q)-2e$. Se exige $w_p+pk_p\ge sv(p)-e$ y las dos cotas superiores a $(p+q)/2$ en la losa de duración $s$, todas a tolerancia $e=sa_j/10$. El radio $4S+3$ para los sitios del corte basta salvo excepción exponencial por las fronteras retrospectivas. Para duraciones menores que uno basta la cola del cono, también si $S=s$. Como $a_j$ es acotado, $\min(e^2/S,e)\ge c s^2 a_j^2/S$. Por (9) y unión el fallo cuesta lo anunciado en (23).

Se sigue $(p-q)(k_p-k_q)/2\ge s a_j/2$, luego $k_p-k_q>1$ si $sa_j$ es suficientemente grande. Las posiciones en el corte obedecen $i-1-k_q>i-k_p$ mientras los destinos están en el orden opuesto. Los saltos de una unidad hacia el único sitio que suena impiden cruzarse sin encuentro. El intercambio tras la marca de encuentro conserva los dos premios acumulados hasta esa marca y las entradas originales. Por tanto $h_{i-1}^q+h_i^p\le h_i^q+h_{i-1}^p$, que es $Y_S^q\le Y_s^p$. Se pueden usar cualesquiera ganadores, incluidos empates.

Para decidir el fallo en los relojes locales se usan las lecturas restringidas a la caja espacial de radio $\lceil5S\rceil+5$ alrededor de $i$, con bordes cerrados y sin vecinos exteriores. Se declara fallo si las dos lecturas dan $Y_S^q>Y_s^p$ **o** si la exploración retrospectiva de alguno de los dos destinos toca el borde antes de la edad $S$ o a esa edad. Esta exploración ignora los premios y sólo sigue accesos, por lo que el primer contacto es decidible desde dentro. Sin contacto las dos pruebas coinciden con las de la recta, con contacto la probabilidad adicional es $Ce^{-dS}$. Tener que conocer el perfil real en el borde invalidaría la localidad. El reinicio determinista de las rectas y la declaración de fallo en el primer contacto evitan ese problema.

### 4.3. Construcción explícita de (25)

Para cada entero $n\ge1$, $b_j=(3/2)^j$ y $s_j=nA^{b_j}$, fijemos $A$ grande. La cota (22) permite $a_j\ge A^{-b_j/16}$ simultáneamente porque $\exp(C\sqrt{j+1})/b_j$ es acotado. Para $s_j\le S\le s_{j+1}$ se tiene
$$
        s_j^2a_j^2/S\ge n A^{(2-1/8-3/2)b_j}
                         = n A^{3b_j/8}.
$$
Se absorbe cualquier prefactor fijo en $1+S$ y el fallo local de la comparación cuesta $\le C\exp(-d n A^{b_j/3})$, uniforme en ese intervalo.

Para una arista y un tiempo de lectura $u$ se hacen las siguientes pruebas sólo con marcas anteriores a $u$.

1. Si $u<s_0$, en una caja de radio $C n$ con $C$ grande según $A$ se comprueba que el gradiente del plano de edad $u$ esté acotado en módulo por $C_0 n$. Si $u\ge s_0$, se comprueba la misma desigualdad para el gradiente de la recta $r_0$ en la última losa de duración $s_0$. En ambos casos se incluye el contacto con el borde por cualquiera de los destinos. La probabilidad de fallo es $\le Ce^{-dn}$ por las colas de las listas y las fronteras. El gradiente entre las dos alturas es a lo sumo en módulo $r_0$ más la suma de dos longitudes máximas multiplicadas por $1+r_0$.
2. Para todo $j$ con $s_j\le u$, se compara en la caja anterior de §4.2 con $s=s_j$ y $S=\min(u,s_{j+1})$. Sólo la última de estas comparaciones puede truncarse por $u$. Si $s_k\le u<s_{k+1}$, el gradiente plano está dominado por $Y_u^{r_{k+1}}$ por el orden de gradientes y la entrada plana. Cuando pasan las pruebas se lo acota sucesivamente por $Y_{s_k}^{r_k},\ldots,Y_{s_0}^{r_0}$. No se consulta el plano antiguo para decidir ninguna comparación.
3. Se repite con la reflexión que intercambia los extremos de la arista, lo cual controla la cola opuesta. Para la celda $z=(i,k)$ se consideran las dos aristas correspondientes a $\eta_i,\eta_{i+1}$.

Sumar las probabilidades en $j$ cuesta $\le Ce^{-dn}$ y da (24) a tiempos deterministas. Para (25) se toman sólo $n$ diádicos. Se asigna la prueba inicial al menor diádico $R\ge s_0$ y cada comparación al menor diádico $R\ge s_{j+1}$, aun si quedó truncada. Sea $F_R(i,u)$ la unión de fallos así asignados para las dos aristas y ambas reflexiones. Su información está en el intervalo $[\max(0,u-R),u)$ y a distancia espacial $C R$ del sitio $i$. Hay a lo sumo $O((1+\log(2+R))^2)$ pares $(n,j)$, y
$$
      n\ge R/(2A)\quad\text{en la prueba inicial},\qquad
      n A^{b_j/3}\ge (R/2)^{2/9}\quad\text{en la comparación}.
$$
La segunda relación sigue de $R/2<s_{j+1}=n A^{3b_j/2}$ y $n\ge1$. Así $\mathbb P(F_R(i,u))\le Ce^{-d R^{1/5}}$ uniformemente en $u$.

Definamos $E_R(z)$ por la existencia de **una marca real de $i$** en $[k,k+1)$ cuyo pasado estricto satisface $F_R(i,u)$. Su determinación sólo añade el reloj de $i$ de esa celda. El suceso es medible porque en la caja finita cada lectura usa comparaciones de tiempos y listas finitas. Por la fórmula de adición de un punto, verificable separando una marca en la serie de Poisson en esa caja,
$$
 \mathbb P(E_R(z))
 \le \mathbb E\sum_{u\in N_i\cap[k,k+1)}
                \mathbf1_{F_R(i,u)}
 =\int_k^{k+1}\mathbb P(F_R(i,u))\,du
 \le C e^{-d R^{1/5}} .
$$
La igualdad requiere el pasado estricto, inalterado por añadir la marca de prueba. No se une sobre todos los tiempos reales. Las comparaciones son implicaciones deterministas de los relojes disponibles, válidas simultáneamente al inspeccionar la lista de marcas. Si $U_z>C_0$, la marca de máximo existe y para el mayor diádico $n$ con $C_0 n<U_z$ tiene que fallar alguna de las pruebas. Su clase $R$ cumple $R\ge n$ y $U_z\le2C_0 n\le2C_0R$. En vacío o si $U_z\le C_0$ basta la constante. Esto da (25) casi seguramente a la vez para las celdas numerables, para cualquier $p\ge1$ con el mismo sistema de sucesos.

### 4.4. Qué consume la prueba de influencias

Para un $R$ fijo, celdas deterministas a separación estrictamente superior a $2C R$ en norma supremo tienen eventos independientes, aumentando $C$ para la banda de altura uno. Esto basta para 005 v2 §1. La trayectoria elegida se elimina antes de multiplicar probabilidades, por unión sobre sublistas deterministas de celdas y conteo de la variación. La probabilidad de una sublista fija con eventos en sus $m$ posiciones separadas es $\le q_R^m$ con $q_R$ superpolinómicamente pequeño. Se puede exigir también el buen evento del cono al hacer la inclusión, y después descartarlo al estimar cada probabilidad. No se condiciona en la trayectoria ni en el cono. El cálculo sólo usa (25) con colas más rápidas que potencias y radio $O(R)$. Para el coste de comparar el promedio espacial con $B_T$ basta la cota de segunda norma de (24). La inclusión de auxiliares de codificación locales no introduce dependencia entre cajas disjuntas.

---

## Adenda A · Una conexión más débil suficiente para toda la cota de varianza

**Propuesta independiente de la prueba original de (10).** Permite omitir 002 §4 si el objetivo es sólo 008 §1. Se utilizan 001 v2 §1 y 002 v2 §§1–3, con los cambios numéricos de A.2 en 003 y 006.

### A.1. Estimación con losas independientes

Para todo compacto $J\subset(-1,1)$ y $c=n/t\in J$ con $n$ entero, existen $C_J,b_J>0$ tales que para $t$ grande
$$
 \mathbb P\{H_{0,t}(0,n)< t g(c)-C_J t^{4/5}\}
                  \le C_J e^{-b_J t^{1/10}} .
 \tag{A}
$$
La falta de acceso se incluye en el fallo. Para el lado superior basta (9) con cualquier pendiente de apoyo en $c$. El exponente $4/5$ se elige por comodidad.

Sea $\ell=\sqrt t$. Minimicemos la función convexa determinista $m_r(\ell)-r c\ell$ en $r$. El alcance de Poisson de media $\ell$ da $m_r(\ell)\ge |r|\ell$ y $m_0(\ell)\le C\ell$. Así existe minimizador $r$ y está acotado uniformemente en $c\in J$. En una losa de duración $\ell$ hacia un destino fijo, sean $D^-$ y $D^+$ los desplazamientos menor y mayor entre ganadores de $W_\ell(r)$ a ese precio. Para cada ambiente son las derivadas laterales de un máximo de finitas funciones afines. Los cocientes de diferencias están dominados por $L_\ell$ integrable. Por tanto
$$
       \mathbb E D^-\le c\ell\le\mathbb E D^+ .
$$
La desigualdad se debe a la minimización de la media. Con una moneda independiente de parámetro determinista se elige uno de los dos extremos de modo que el desplazamiento $D$ tenga media $c\ell$, incluyendo el caso de igualdad de las dos medias. Un ganador de ese desplazamiento tiene premio sin corrección $W-rD$, con $W=W_\ell(r)$.

Dejemos al inicio una duración
$$
       b=t-k\ell,\qquad k=\left\lfloor(t-t^{4/5})/\ell\right\rfloor ,
       \qquad t^{4/5}\le b<t^{4/5}+\ell .
$$
Desde el destino $n$ recorramos las $k$ losas finales hacia atrás, eligiendo en cada una el ganador anterior con una moneda fresca. Dado lo ya explorado, el destino en la losa siguiente está fijado y sus relojes siguen ordinarios. Por traslación, las parejas $(D_i,W_i)$ son independientes e idénticamente distribuidas, aunque los dos componentes de una pareja puedan ser dependientes.

Para precisar el error, $|D_i|+|W_i|\le C_J L_\ell$ en cada losa, con $L_\ell$ correspondiente a su destino. La cola factorial da $\mathbb E e^{c_J L_\ell/\ell}\le C_J$ uniformemente para $\ell\ge1$, separando en un múltiplo grande de $\ell$. Para $V=D_i-\mathbb E D_i$ o $V=W_i-\mathbb E W_i$, Taylor con resto da $\log\mathbb E e^{\theta V/\ell}\le C_J\theta^2$ para $|\theta|\le c'_J$. Así la probabilidad de que cualquiera de las dos sumas se aparte de su media más de $\delta b$ es
$$
 \le 4\exp\left[-c_{J,\delta}\min\left\{
                   \frac{b^2}{k\ell^2},\frac b\ell\right\}\right]
 \le 4e^{-c_{J,\delta} t^{1/10}}
$$
para cada $\delta>0$ fijo. Por (9),
$$
 k\,\mathbb E(W-rD)
   \ge k\ell\big(v(r)-rc\big)-C_J k\sqrt{\ell\log(\mathrm e+\ell)}
   \ge (t-b)g(c)-C_J t^{3/4}\sqrt{\log t}.
$$
No hace falta que el minimizador de la media finita lo sea de la forma límite. En el buen evento, $x=n-\sum_i D_i$ satisface $|x-cb|\le\delta b$. Tomando $|c|+\delta\le1-\delta$ en $J$, el recorrido monótono de cero a $x$ durante el intervalo inicial fresco tiene acceso salvo fallo $e^{-c_\delta b}$ por la frontera de Poisson. Basta su premio no negativo. El coste de ignorar la forma en ese tramo es $O_J(b)$ y la concatenación prueba (A). Si no existe la ruta deseada en un ambiente fallan todas las elecciones de monedas. Por ello el mayorante bajo la ley ampliada lo es también bajo la ley original.

### A.2. Sustituciones necesarias

* En 003 v1 §2 se puede dejar sólo el conector **final**. Trasladar el tubo a $[0,n]$ y centrar las $M$ copias cerca de $-\xi 30 k s$ en coordenada transversal. Poner $d=\rho^{-5/4}s$ y fijar el destino entero más próximo a $c(n+d)$. Cada conector desde una salida al destino tiene desplazamiento transversal $b$ con $0<\xi b\le CMs$ y $|b|/d\le C\rho^{23/20}<\rho$. A la pérdida de (15) se suma la de (A), que satisface
$$
      \frac{d^{4/5}}{ms}=\frac{\rho^{-1}}{m s^{1/5}}
               \le \rho^{1/5-1/10000}\longrightarrow0 .
$$
  Los fallos son menores que cualquier potencia de $\rho$ tras unir todos los extremos. El origen libre ya está permitido en la esperanza afín del destino. La contradicción de (16) queda intacta. También se pueden conservar ambos conectores con el mismo $d$.
* En 003 §3, para $c_1ms<n\le s$, el error $C n^{4/5}+O(1)$ es $o(ms)$ uniformemente porque $s\ge\rho^{-6}$ y $m=\rho^{1/10000}$. La alternativa B.1 permite incluso omitir este uso. En 003 §6 el error de (A) es $o(T)$ a parámetros fijados. El árbol y los testigos de 004 usan sólo (13) y (9).
* En 006 v2 §§1–4 se sustituyen a la vez
$$
     w=L^{11/20},\qquad d=L^{3/5},\qquad
     \mu=L^{-12/25},\qquad \epsilon=L^{-1/1000}.
$$
  Siguen valiendo $w=o(d)$, $d=o(L)$ y $d/w=L^{1/20}$. La pérdida $C d^{4/5}=C L^{12/25}$ es $o(\epsilon^3\sqrt L)$, por lo cual (A) cubre tanto (33) como los tres conectores de regreso. Las direcciones de esos conectores están en $[-1/2,1/2]$. Para (34), con $L$ fijo, la dirección $e(1-\mu/10)$ permanece en el interior y basta $N\to\infty$ con (A). Además $\mu^2L=L^{1/25}\gg\log L$. En el recuento de centros $r=\mu L/w=L^{-3/100}$ cumple $r\log L=o(\epsilon^2)$. El resto de (32)–(36) conserva sus exponentes, definiendo en §4 el nuevo $L$ por $2L+3L^{3/5}=T$.

Esta variante prueba sólo lo necesario para la cota de varianza. La estimación (A) no reemplaza el control cerca del borde de 002 §4 en investigaciones posteriores.

## Adenda B · Dos paradas en vez de la jerarquía de mallas y la desigualdad de ocurrencia disjunta

**Propuesta para simplificar 003 §§3–6**, compatible con la prueba original de (16) o con la adenda A. Conserva el uso de los apoyos de la corona. Aquí sólo se necesitan las probabilidades a tiempos fijos de (16), el primer cruce raro y su elección de escala.

### B.1. Una sola subescala y prolongación desde un sitio dado

Elijamos $s$ minimizando $N(s)/s^4$, $n=N(s)$, igual que en 003 §3. Basta $1\le N(s)\le s^3$, de modo que se puede omitir la prueba de $s<N(s)$. Se conservan $s\ge2^{-1/4}\rho^{-20}$ y (18). Tomemos un subancho diádico $s'$ tal que
$$
    \frac{ms}{2K}<s'\le \frac{ms}{K},\qquad
    a=\frac18 n(s'/s)^4\le N(s')/8 ,
$$
con $K$ una constante grande a fijar. Para $\rho$ suficientemente pequeño $s'\ge\rho^{-6}$ y $s'\to\infty$. Los intervalos de largo máximo $a$ pueden tener extremos reales y $a$ puede ser menor que uno.

En un intervalo fresco de duración $0\le l\le a$, dado un sitio en uno de los extremos temporales, se puede prolongar desde allí hasta el otro tiempo con probabilidad al menos $q_0/2$, manteniendo el otro sitio libre. La trayectoria tiene variación respecto a la línea de velocidad $c$ por ese extremo acotada por $C_1 s'$ en todo instante y
$$
                \min_{\xi=\pm1} Z_{r_\xi}\ge-C_1s'.
 \tag{B}
$$
Los premios se computan siempre en sentido cronológico. Las constantes sólo dependen del compacto de direcciones y de las cotas de precios.

En efecto, elijamos $B$ fijo grande con $\sup|c|+4/B<1$ sobre el compacto. Si $l<Bs'+1$, basta esperar en el sitio dado, con el coste de (B). En otro caso se usa una losa de largo entero $r=\lfloor l-Bs'\rfloor$ del lado del extremo libre y se deja la duración restante $b\in[Bs',Bs'+1)$ junto al extremo fijado. En la losa de largo $1\le r<N(s')$ se pide un cruce de $P_{s'}(r)$, trasladando por un entero para que el centro transversal quede a distancia menor o igual que uno del de la línea dada. Su probabilidad supera $q_0$ y ambos precios pierden a lo sumo $7\sigma s'$. Elegido un cruce, se une su extremo cercano con el sitio fijado mediante recorrido monótono en la otra losa. El desplazamiento cronológico difiere de $cb$ en módulo a lo sumo $3s'+1$. La probabilidad condicional de fallo es exponencialmente pequeña en $s'$, por independencia y la frontera de Poisson. El recorrido de unión tiene coste y desviación $O(b)$. Cuando se prolonga hacia el pasado, la losa de cruce precede a la de unión, que llega al sitio fijado. No se invierte la regla de BD. Esto prueba (B).

### B.2. Fijar los dos tiempos de un exceso

En una caja de duración $3n$, partamos el tiempo en $O(1+n/a)=O(m^{-4})$ tramos de largo $\le a$. Fijemos uno para el comienzo, otro para el final, en orden y permitiendo que coincidan. Denotemos por $A$ el extremo inferior del primero y por $B'$ el superior del segundo. Fijemos también un signo $\xi$. Para evitar cuestiones de paradas a tiempos reales trabajemos primero en una malla finita dentro de los tramos que incluya sus extremos. Supongamos que existe una ruta de radio transversal $4s$ respecto del centro de la caja, con extremos temporales en la malla y el par de tramos indicado, de premio corregido $Z_{r_\xi}>\sigma s/4$.

Explorando desde $A$ hacia adelante en la **ley ordinaria**, paramos en el primer final admisible de tal ruta, eligiendo mediblemente una ruta y su sitio final. La prueba hasta ese final sólo usa el pasado expuesto. Por (B) se puede prolongar hasta $B'$ con probabilidad condicional $\ge q_0/2$. Así la probabilidad del evento original multiplicada por $q_0/2$ no supera la probabilidad de que haya una ruta de comienzo libre en la primera malla y final fijo $B'$, de radio $5s$ y premio mayor que $\sigma s/4-C_1s'$.

Ahora estimamos este segundo evento **de nuevo en la ley ordinaria**, sin condicionar en el éxito anterior ni conservar la selección. Leemos desde $B'$ hacia atrás y paramos en el último comienzo admisible, es decir, el primero que se descubre en esta exploración. La prueba sólo usa las marcas entre ese comienzo y $B'$. Elegimos un sitio inicial y aplicamos (B) en el intervalo anterior todavía fresco hasta $A$. Se gana otro factor de probabilidad $q_0/2$. El resultado es un cruce entre $A,B'$ con sitios libres, de radio a lo sumo $6s$, y premio mayor que $\sigma s/4-2C_1s'$. La frescura en ambas paradas se prueba sumando sobre los tiempos deterministas de la malla. Elegir $K$ grande asegura $C_1s'\le s$ y
$$
                 \sigma s/4-2C_1s'>ms/1000
$$
por $\sigma\ge m/2$. Como $B'-A\le3n\le3s^3$, por (16) la probabilidad original del par y signo es a lo sumo $(2/q_0)^2\rho^{1/20}$. La unión sobre los pares y los dos signos cuesta
$$
              C q_0^{-2}m^{-8}\rho^{1/20}=o(1).
$$

Tomemos mallas crecientes densas en cada tramo. Todo exceso estricto de radio $3s$ con tiempos reales induce uno de radio $4s$ en alguna malla. Se puede esperar por ambos lados sin cobro, redondeando el comienzo hacia abajo y el final hacia arriba dentro de los mismos tramos. La pérdida tiende a cero, los movimientos originales se conservan y se incluyen las fronteras de los tramos en la malla. La continuidad de probabilidades por unión creciente da (19). Así se omite (20) por completo.

### B.3. Certificados ordenados por el tiempo

Los certificados requeridos en 003 §6 se pueden tomar en intervalos ordenados, sin solapamientos salvo extremos. Cada uno consiste en un cruce en el intervalo central de su caja o en un exceso en un subintervalo de ella. Para una lista determinista de cajas en ese orden, repeticiones permitidas, consideremos primero estos eventos en una malla diádica finita que contenga todos los tiempos centrales, enteros por $n=N(s)$. En cada caja el evento de existencia de un testigo cuesta a lo sumo $2q_0$ por (19) y la definición de $N(s)$. El testigo de un intervalo fijo $(a,b]$ se decide con sus propias marcas.

Para una lista de $l$ eventos, la probabilidad de que existan tales intervalos ordenados es a lo sumo $(2q_0)^l$. Se prueba por inducción. Paramos en el final más temprano de cualquier testigo de la primera caja, o declaramos fracaso. Si había una realización ordenada, los demás testigos pueden empezar a ese tiempo o después. Condicionalmente a haber parado en un instante de malla, sólo se necesitan las marcas estrictamente posteriores para buscarlos. La probabilidad de la lista restante con comienzos restringidos por esa cota temporal es a lo sumo la probabilidad de la lista restante sin esa restricción bajo la ley ordinaria. En efecto, se puede reponer el pasado con relojes frescos y ampliar el conjunto de intervalos admisibles. La inducción y la cota de la primera caja dan el producto. Esta prueba no exige que las cajas sean disjuntas.

Al volver a los certificados concretos de §6, cada intervalo de exceso está dentro de radio $2s+2<3s$ y su umbral se supera estrictamente. Redondear **ambos extremos hacia arriba** en la misma malla fina mantiene el orden temporal entre todos los intervalos. No se pasa del extremo superior de una caja porque es entero. Para cada familia finita de testigos basta tomar la malla tan fina que no se pierda ninguna marca usada tras cada comienzo abierto. En el final prolongado se espera sin cobrar. El margen transversal y el exceso estricto se conservan. Los cruces centrales con umbral débil no se tocan, pues tienen extremos enteros. La unión creciente de mallas conserva la cota producto. Así se obtiene exactamente el factor $(2q_0)^l$ que usa el recuento de §6 sin una desigualdad general de ocurrencia disjunta.

## Adenda C · Qué falta para suprimir la geometría de coronas

Estas simplificaciones reducen la prueba de (13), pero no la eliminan. Para usar la cadena de 004 basta una sucesión positiva estrictamente decreciente de precios, acotada, con $a_j>0$ y $\log^+(1/a_j)\le C(3/2)^j$. La no constancia y la convexidad abstractas no bastan. Por ejemplo, la candidata dual $g(c)=2-|c|$ en $[-1,1]$ tiene $v(r)=2+(|r|-1)^+$, que cumple paridad, convexidad y las cotas elementales de 002 §1. En cualquier sucesión decreciente de precios positivos sólo un intervalo consecutivo puede atravesar el único quiebre positivo. Los otros tienen $a_j=0$. Esta candidata no se postula como forma del BD.

Tampoco se obtiene un testigo de radio $O(n)$ sólo de una cola marginal uniforme de los gradientes. La consulta del gradiente real a edad $u$ puede remontarse hasta tiempo cero. El cálculo de 005 necesita sucesos decidibles con información acotada alrededor de cada celda para multiplicar probabilidades en sublistas separadas. La primera estimación que faltaría para otra vía es una reparación local de las amplitudes en las trayectorias elegidas, o una comparación entre horizontes con fallos sumables en las escalas de (25). No encontré un argumento que reemplace ese paso sin una restricción cuantitativa adicional. El ejemplo anterior sólo limita el método de los precios consecutivos.

