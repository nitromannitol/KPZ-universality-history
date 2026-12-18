# OSBD a densidad fija

Dos réplicas y una mejora polinómica de la concentración

**Nota de trabajo · 12 de diciembre de 2026**

**Pregunta.** ¿Se puede controlar la diferencia de dos sumas espaciales independientes de equilibrio en la escala $\sqrt n$ para el modelo de deposición balística unilateral?

**Resultado principal.** Supongamos curvatura bilateral uniforme (CU) de la función de forma dual $v$ en un intervalo de pendientes con velocidades interiores. Para cada compacto interior existe un exponente $p>2$, que podemos tomar menor que tres, tal que, uniformemente en el compacto,

$$
\boxed{\begin{aligned}
0\le P(b,r)-b v(r)&\le C b^p,\\
\|W_t(r)-t v(r)\|_q&\le C_q t^{1/p},\\
\|H^+(t,n)-t g(n/t)\|_q&\le C_q t^{1/p}
&& (n/t=v'(r)),\\
\|S_n-S_n'\|_q+\|S_n-rn\|_q&\le C_q n^{2/(p+1)} .
\end{aligned}}                                                 \tag{Pol}
$$

Aquí $q\ge1$ es fijo, $b>0$ pequeño, $t,n\ge1$ y $S_n'$ es una copia independiente de $S_n$. La tercera cota se refiere a la semilla a velocidad fija, $k-1=n$. En particular su varianza es $O(t^{1-\epsilon})$ para algún $\epsilon>0$, también condicionando al acceso. El exponente obtenido por contradicción no es explícito. No se supone una estimación previa sobre dos réplicas ni un límite espacial browniano.

**Cómo aparece la ganancia.** Si fallaran todas las potencias superiores a dos, habría escalas en las cuales coexistirían fluctuaciones no degeneradas y un control uniforme de tipo raíz cuadrada del tiempo en cada subdivisión fija. Mostramos su incompatibilidad. La regularidad de los premios permite aproximar una celda macroscópica por un número finito de bits. Un conteo sobre las losas en que se cometen errores controla el costo de esta aproximación incluso para una trayectoria elegida después de mirar el ambiente.

**En una dirección fija.** Para la mejora de potencia basta un desarrollo de segundo orden de $v$ en la pendiente estudiada, con coeficiente cuadrático positivo y velocidad interior. La sección 6 prueba esta versión puntual.

**El criterio crítico en una sola pendiente.** Con contacto cuadrático bilateral en $r$, la sección 8 demuestra que el ajuste de $(S_n-S_n')/\sqrt n$ en esa pendiente a lo largo de una sucesión de razón acotada implica la estimación de Bernstein allí. Si además hay desarrollo de segundo orden y un límite browniano espacial de varianza $\chi>0$, se obtiene $\Delta_b(r)\sim v''(r)\chi^2 b^3/24$ usando [F]. La prueba borra una losa y controla la pérdida en los intervalos diádicos que la contienen.

**Qué falta para el exponente tres.** La escala de las sumas baja estrictamente de $n^{2/3}$. Para llegar a $\sqrt n$ bajo (CU) se prueba que basta un cuantil de dos réplicas en una sola longitud por corona. También basta un valor de la función característica por escala. Siguen abiertas estas cotas difusivas y la verificación de las hipótesis de forma para OSBD.

**Guía de lectura.** Las secciones 2 a 5 contienen la primera demostración de la ganancia de potencia. La sección 6 adapta la selección de escalas y los puentes a una dirección aislada. En las secciones 7 y 8 se estudia qué información de equilibrio basta para llegar al exponente tres. Las secciones 9 a 13 dan otras formulaciones mediante martingalas, corrientes y predicción. La última sección trata el campo de cuatro coordenadas y termina con una prueba del orden de la varianza aportada por los relojes futuros bajo una hipótesis de rugosidad.

## 1. Modelo y resultados de partida

Cada fila $i\in\mathbb{Z}$ tiene un reloj de Poisson independiente de tasa uno. En una marca de $i$ se actualiza la altura $h_i$ a $1+\max(h_i,h_{i-1})$. Sean $\eta_i=h_{i-1}-h_i$, $f(a)=1+a^+$ y $S_n=\sum_{i=1}^n\eta_i$. En el proceso de gradientes la fila $i$ envía $f(\eta_i)$ a $i+1$ al sonar su reloj. Un equilibrio $\mu_r$ significa aquí una ley estacionaria en espacio y tiempo, de densidad espacial determinista $r$ y primer momento finito. Para la semilla el perfil inicial vale cero en una fila y $-\infty$ fuera. El premio $H_{u,w}(i,x)$ es la altura en $x$ desde la semilla en $i$ entre los tiempos $u$ y $w$. Se escribe $H(t,n)=H_{0,t}(0,n)$ y el superíndice $+$ sustituye $-\infty$ por cero en caso de falta de acceso. En exponenciales de parámetro positivo la contribución sin acceso es cero, antes de esa sustitución.

Un camino leído hacia atrás cobra uno en cada marca de la fila activa y allí puede quedarse o retroceder una fila. Las trayectorias tienen saltos unitarios y se pueden concatenar. El desplazamiento máximo hacia el pasado tiene ley de Poisson de media igual a la duración. Escribimos

$$
\begin{aligned}
W_t^x(r)&=\max_i\{H_{0,t}(i,x)+r(x-i)\},\qquad W_t(r)=W_t^0(r),\\
v(r)&=\lim_{t\to\infty}t^{-1}\mathbb{E} W_t(r),\qquad
g(c)=\min_r\{v(r)-cr\},\\
P(b,r)&=\lim_{t\to\infty} t^{-1}\log \mathbb{E} e^{b W_t(r)},\qquad
\Delta_b(r)=P(b,r)-b v(r).
\end{aligned}
$$

El $W_t^x$ es la altura con entrada lineal $-ri$ corregida sumando $rx$. La función $v$ es convexa y $1$-Lipschitz. La función $g$ es la forma de la semilla para $0<c<1$.

**Hipótesis de forma.** Se trabaja en un intervalo abierto donde $v$ es diferenciable, $0<v'<1$ y en cada compacto interior

$$
0<k\le\frac{v'(r')-v'(r)}{r'-r}\le K<\infty
\quad(r\ne r').                \tag{CU}
$$

Por dualidad $g'(v'(r))=-r$ y la pérdida respecto de su tangente es comparable al cuadrado de la desviación de velocidad en intervalos interiores. La versión puntual, cuando se mencione, es

$$
\kappa h^2\le v(\rho+h)-v(\rho)-ch\le K h^2
\quad (|h|\le h_0),\qquad \kappa>0,\quad 0<c<1.           \tag{Q}
$$

En particular $\rho$ es el único minimizador de $v(x)-cx$, por lo que existe $\mu_\rho$.

**Dependencias de las notas del proyecto.** Las letras conservan la convención de la nota anterior. Los resultados que se usan como lemas de partida son los siguientes.

[A] *OSBD a densidad fija*. Dualidad de caminos, existencia y unicidad de los equilibrios en las pendientes indicadas, representación como función de los relojes del pasado y flujo $v(r)=\mathbb{E}_{\mu_r} f(\eta_0)$.

[B] *OSBD y la expansión cúbica de la presión a densidad fija*. La martingala inversa y la cota $0\le\Delta_b(r)\le C b^2$ en compactos. Por concatenación $\mathbb{E} e^{bW_t(r)}\le e^{tP(b,r)}$ y $\mathbb{E} W_t(r)\le t v(r)$.

[C] *De los cumulantes a las covarianzas de intervalos*. Se usan la concentración elemental de la semilla en compactos interiores y la reversión de caminos mediante nacimiento obligatorio. [D] *Por qué falla la cota uniforme de covarianzas* y [E] *El límite singular de la presión dinámica* contienen antecedentes de las comparaciones de mezcla, presión y martingalas. No se suponen (C1) ni (CPo).

[F] *Bernstein en equilibrio y apertura de la interfaz*. Usamos principalmente el teorema de puentes de su sección 2, y para las consecuencias sus secciones 3 a 8 y los lemas citados más adelante. Precisamos a continuación los enunciados necesarios para la mejora de potencia.

**Puentes, ventanas y tubos de [F].** Si en un subintervalo $I$ de un compacto interior, para $M\ge1$ y $0<b_*\le a\le a_0$, vale

$$
\Delta_a(x)\le M a^3,\qquad x\in I ,
$$

entonces para $1\le u\le1/(M b_*^3)$, con $A=(Mu)^{1/3}$, a velocidades de $v'(I)$ con distancia al borde al menos $u^{-1/1000}$, se dispone de

$$
\begin{aligned}
\|(ug(n/u)-H^+(u,n))^+\|_q&\le C_q A ,\\
\|(uv(x)-W_u(x))^+\|_q&\le C_q A ,\\
\mathbb{P}\{\max_{y\in F}(W_u^y(x)-uv(x))>z A\}
&\le C \exp\{-d\min(z^{3/2},A z)\},\qquad z\ge1 .
\end{aligned}                                                     \tag{Pue}
$$

La velocidad es $n/u$ o $v'(x)$, respectivamente, y $F$ tiene longitud a lo sumo un múltiplo fijo de $\sqrt{uA}$. Para $D\ge1$ fijo y $u$ suficientemente grande según $D$, la probabilidad de que algún ganador de $W_u^y(x)$ salga del tubo de radio $D\sqrt{uA}$ alrededor de la recta de velocidad $v'(x)$ que termina en $y$ es a lo sumo $C_qD^{-q}$, para todo $q$ fijo. Son [F, (Pu), (PuL), (VenReg), (TubPu)]. Sus constantes pueden depender del compacto original y de las cotas de (CU).

**De la presión al equilibrio.** Para $2\le p\le3$ usamos (Pr) para designar $\Delta_b(r)\le C b^p$ localmente. Si (Pr) vale, poniendo $\alpha=2/(p+1)$ se tiene [F, (EspP)]

$$
\mu_r\{|S_n-rn|>z\}\le
C\exp\{-d\min((z/n^\alpha)^{(p+1)/(p-1)},z)\}.                 \tag{Esp}
$$

La ajustabilidad localmente uniforme a escala $n^\alpha$ basta a su vez para (Pr) por [F, (Aj)]. Para $p=3$ esto equivale a la estimación de Bernstein (BEu), $\log\mathbb{E}_{\mu_r} e^{\lambda(S_n-rn)}\le Cn\lambda^2$ para $|\lambda|\le\lambda_0$. Llamamos (IB) al límite en distribuciones finito-dimensionales de las sumas espaciales centradas con interpolación bilateral a escala $\sqrt n$ hacia $\sqrt\chi$ por un browniano bilateral estándar. Cuando se usan leyes con varianza positiva se especifica $\chi>0$.

**Contexto del método.** Una referencia para la cuestión de mejorar la potencia de la varianza es R. Basu, V. Sidoravicius y A. Sly, *Rotationally invariant first passage percolation. Breaking the $n/\log n$ variance barrier*, arXiv 2604.01214. Allí se trata percolación de primer paso riemanniana con invariancia por rotaciones y se analiza el solapamiento tras remuestreo. Aquí se trabaja en un modelo dirigido, bajo (CU), mediante aproximación finita de premios de losas independientes y la desigualdad de hipercontractividad del cubo. No usamos un teorema de transferencia desde el modelo riemanniano.

## 2. La escala que habría que descartar

### 2.1. Selección con exponente variable

Supongamos por contradicción que hay un compacto en el que falla toda cota (Pr) con $p>2$. Lo encerramos en el interior de un intervalo compacto $I$ contenido en la región de (CU). Para $p_j=2+1/j$, $j\ge2$, elegimos $\beta_j\downarrow0$ de modo que el máximo de

$$
d(x)^{4000}\frac{\Delta_a(x)}{a^{p_j}},\qquad
d(x)=\min(1,\operatorname{dist}(x,\partial I)),
\qquad x\in I,\quad \beta_j\le a\le a_0,
$$

sea al menos $j$. Existe por continuidad. Omitimos el índice de sucesión, llamamos $b,r$ al parámetro y la pendiente elegidos, y ponemos

$$
p=p_j,\quad m=\Delta_b(r)/b^p,\quad t=\Delta_b(r)^{-1},
\quad H=1/b,\quad R=\sqrt{tH},\quad c=v'(r).
$$

Llamaremos a ésta la sucesión de récords. Por [B] se tiene $m\to\infty$, $b\to0$, $m\le C b^{2-p}$, $c_0 b^{-2}\le t\le b^{-3}$ y $d(r)\ge c_1 b^{1/4000}$. Para $I_*=[r-d(r)/10^4,r+d(r)/10^4]$ la comparación con el máximo y la convexidad en $a$ dan, para $r'\in I_*$,

$$
\Delta_a(r')\le
\begin{cases}
2m a^p & b\le a\le a_0,\\
2m b^{p-1}a & 0<a<b .
\end{cases}                                                     \tag{RecP}
$$

Esto es la selección de [F, (Esc)] con $p$ variable. Para cada $A_0\ge1$ fijo se puede aplicar (Pue) hasta tiempo $2A_0t$ con $b_*=b/(4A_0)$ y $M=2(4A_0)^2m b^{p-3}$. En efecto $2A_0tM b_*^3=1$. El margen para las velocidades $c+O(R/t)$ es suficiente a tiempos proporcionales a $t$, pues $R/t=O(\sqrt b)$ y (CU) transforma el margen en pendientes en uno comparable en velocidades.

### 2.2. Una fluctuación que debe sobrevivir

Escribamos $\psi(z)=\max(-1,\min(1,z))$. Hay $\tau\ge1$ fijo tal que

$$
X=\frac{W_{\tau t}(r)-\tau t v(r)}H,\qquad
\liminf\mathbb{P}\{X>1/2\}>0,\qquad
\liminf\operatorname{Var}\psi(X)>0 .                       \tag{Exc}
$$

Damos los detalles de la parte de [F, (UniQ)] que produce esta excursión, pues importa que los números elegidos sean uniformes cuando $p\downarrow2$.

Fijamos $A\ge1$, $s=At$, $N=\lceil R\rceil$, $I_j=[jN,(j+1)N)\cap\mathbb{Z}$ y $n=\lfloor cs\rfloor$. Para $r'=r,r\pm R/t$ tenemos

$$
\mathbb{E}\exp\{2b\max_{y\in n+I_0}(W_s^y(r')-s v(r'))\}\le C e^{CA}.
$$

En efecto desde un extremo ganador prolongamos por tiempo $t$ hasta un sitio fijo próximo al centro de la ventana más $t v'(r')$. La probabilidad condicional de acceso con déficit inclinado a lo sumo $CH$ es al menos $1/2$, por (Pue) con $A_0=1$ y la pérdida de forma $O(R^2/t)$. A tiempo $(A+1)t$ el momento para ese extremo fijo está acotado por $\exp\{(A+1)t\Delta_{2b}(r')\}\le e^{C(A+1)}$ por (RecP). Las constantes son independientes de $A$ para índices suficientemente avanzados según $A$.

Para

$$
Z_j=\max_{i\in I_j,\ x\in I_0}
\exp\{b[H_{0,s}(i,n+x)+r(n+x-i)-sv(r)]\}
$$

la composición de losas independientes da $e^A\le\sum_j\mathbb{E} Z_j$. En detalle, en cada corte trasladamos la partición $n$ sitios por losa. Se mayoriza la exponencial del máximo por la suma sobre las listas de bloques que terminan en un bloque fijo, con el producto de las exponenciales de los máximos entre bloques sucesivos. Se toma esperanza, raíz de orden igual al número de losas y se pasa al límite por la definición de presión.

Se tiene $\mathbb{E} Z_j^2\le C e^{CA}$ y, para $|j|>2$, $\mathbb{E} Z_j\le C e^{C'A-|j|}$. Para la segunda usamos la pendiente $r'=r-(R/t)\operatorname{sgn}(j)$. Volver a $r$ cuesta en el exponente a lo sumo $-|j|+C(1+A)$, por (CU) y $b R^2/t=1$. Eligiendo $A$ grande fijo, la contribución para $|j|>(C'+2)A+3$ es a lo sumo uno y en el resto algún $\mathbb{E} Z_j$ es al menos $2e$. Por Cauchy–Schwarz, $\mathbb{P}\{Z_j>e\}$ está acotada inferiormente por una constante positiva.

Así, con probabilidad uniformemente positiva el máximo de salida centrado a pendiente $r$ supera $H$. Dividimos la ventana en subintervalos de longitud a lo sumo $\lceil\epsilon^{2/3}R\rceil$. Desde el ganador de cada uno podemos prolongar por tiempo $\epsilon t$ a un extremo determinista, próximo al centro más $c\epsilon t$, con costo a lo sumo

$$
C\epsilon^{1/3}H+C(1+\epsilon^{2/3}R)^2/(\epsilon t)
\le C'\epsilon^{1/3}H
$$

con probabilidad condicional al menos $1/2$. Aplicamos (Pue) con $A_0=1$, para $\epsilon$ fijo antes de pasar al límite. Tomamos $\epsilon$ pequeño de modo que el costo sea menor que $H/2$. Una unión sobre un número fijo de extremos e invariancia espacial dan la primera cota en (Exc) con $\tau=A+\epsilon$. Puede además exigirse que la trayectoria permanezca en un tubo de radio $D R$ con $D$ fijo grande, por [F, (TubPu)].

Por otra parte $\mathbb{E} X\le0$ y $\|X^-\|_2\le C_\tau$ por (Pue). De $\mathbb{E} X^-\ge\mathbb{E} X^+$ y Cauchy–Schwarz resulta $\liminf\mathbb{P}\{X<0\}>0$. Los dos eventos separados prueban la afirmación de varianza.

**Orden de límites.** En los lemas siguientes trabajamos primero a tiempo $t$. El paso al múltiplo $\tau t$ se explicita al cerrar la prueba. Cada límite superior en $b$ se toma sobre la sucesión seleccionada, manteniendo fijo el número $L$ de losas. Sólo después haremos $L\to\infty$. La identidad $L^{p/2-1}\to1$ para cada $L$ fijo es esencial.

### 2.3. Puentes simultáneos entre dos bloques

En la sucesión de récords con $p\to2$ desde arriba y $m=\Delta_b(r)/b^p\to\infty$, fijamos $L\ge1$ y ponemos

$$
s=t/L,\qquad H_s=H/\sqrt L,\qquad R_s=\sqrt{sH_s}.
$$

Sean $I,F$ dos intervalos enteros de diámetro a lo sumo $C_0R_s$ que contienen respectivamente $i_0,x_0$ y satisfacen $|x_0-i_0-cs|\le J R_s$, con $c=v'(r)$, $C_0$ fijo y $J$ arbitrario fijo. Sea $H_{0,s}(i,x)$ el premio de $i$ a $x$ en la losa, con valor $-\infty$ sin acceso, y $H_{0,s}^+(i,x)$ el que sustituye ese valor por cero. Escribimos $\mathcal{B}$ para el fallo de acceso de algún par de $I\times F$. Para todo $q\ge1$,

$$
\begin{gathered}
\mathbb{P}(\mathcal{B})\le C e^{-d\sqrt{s}},\\
\left\|\max_{i\in I,\ x\in F}
\big(sg((x-i)/s)-H_{0,s}^+(i,x)\big)^+\right\|_q
\le C_q H_s .              \end{gathered}\tag{Todos}
$$

Las constantes pueden depender de $C_0$, de $q$ y del compacto inicial de (CU). Son independientes de $L,J$ para índices suficientemente avanzados según esos dos parámetros.

**Uniformidad para duraciones menores.** Sea $I_*$ el intervalo de pendientes de la selección de [F, (Esc)]. Para $a\ge b$ en el rango de la selección se tiene $\Delta_a(r')\le2m a^p$ para $r'\in I_*$. Para $0<a<b$, por convexidad se tiene $\Delta_a(r')\le2m b^{p-1}a$. Usamos [F, (Pu)] con parámetro mínimo $\widehat b=\epsilon/H_s$, para cierta constante absoluta pequeña $\epsilon$, y

$$
M=2m \widehat b^{\,p-3}\max\{1,(b/\widehat b)^{p-1}\}.
$$

Esta elección da el mayorante $Ma^3$ en todo el intervalo $\widehat b\le a\le a_0$. Si $L\ge1$, $M\widehat b^3s=2\epsilon^p L^{p/2-1}\max\{1,(\epsilon\sqrt L)^{1-p}\}\le4\epsilon$ eventualmente, ya que primero se fija $L$. Para el rango $0<L<1$ la misma argumentación da una constante que puede depender de una cota inferior positiva para $L$, reduciendo $\epsilon$ según ella. Así podemos usar (Pu) para $u\le s$ con $(Mu)^{1/3}\le C H_s(u/s)^{1/3}$. En particular, para $\sqrt{s}$ multiplicada por una constante positiva fija como cota inferior sobre $u$ y para velocidades a distancia $O_{C_0,J}(R_s/s)$ de $c$, el margen está garantizado. En efecto, $s\gtrsim_L b^{-2}$ por la cota cuadrática de presión, $R_s/s=O_L(\sqrt b)$ y el margen disponible en velocidades es al menos una constante por $b^{1/4000}$ por la selección de [F]. Por tanto la cota de [F, (Pu)] es uniforme para todos los puentes de abajo. La probabilidad de falta de acceso de cada uno es a lo sumo $C e^{-du}$ por el cono de Poisson.

**Árboles de conexión.** Pongamos $v_*=(x_0-i_0)/s$ y elijamos $r_*$ con $v'(r_*)=v_*$. La tangente a $g$ en $v_*$ vale $v(r_*)-r_* v$ en la velocidad $v$. Para un puente de duración $u$ y desplazamiento $z$ en el rango anterior el costo de usar esta tangente en vez del valor de forma es a lo sumo

$$
0\le u v(r_*)-r_* z-u g(z/u)
\le C(z-v_*u)^2/u .                    \tag{ParTodos}
$$

Partimos cada intervalo en mitades sucesivas, difiriendo los dos cardinales en a lo sumo uno y conservando los unitarios. Al nivel $m_*=\lceil\log_2\max\{|I|,|F|,2\}\rceil$ todas las celdas son unitarias. En cada celda elegimos un representante, con $i_0,x_0$ en las raíces. Entre los niveles $j$ y $j-1$ usamos una duración

$$
u_j=\gamma s\,2^{-j/2},\qquad 1\le j\le m_*,
\qquad\sum_{j\ge1}\gamma 2^{-j/2}=1/4 .
$$

Para $I$ ponemos las hojas en tiempo cero y cada padre $u_j$ más tarde que sus hijos. Para $F$ ponemos las hojas en tiempo $s$ y cada padre $u_j$ antes que sus hijos. A tiempo $w$ la posición de un nodo es su representante trasladado por $\lfloor v_* w\rfloor$ en el primer árbol y por $\lfloor v_*(w-s)\rfloor$ en el segundo. Unimos finalmente ambas raíces con un puente de duración al menos $s/2$.

En el nivel $j$ hay a lo sumo $2^{j+1}$ puentes y $|z-v_*u_j|\le C(1+R_s2^{-j})\le C'R_s2^{-j}$. El puente entre las raíces tiene error de desplazamiento a lo sumo dos. Aquí $2^{m_*}\le C R_s$ y $R_s\le s$ eventualmente, luego $u_j\ge c_1\sqrt s$. Todas las velocidades son admisibles. La unión de las excepciones de acceso sobre ambos árboles y el puente central cuesta $C e^{-d'\sqrt{s}}$.

Para $Q>\max(q,6)$, la norma $L^Q$ del mayor déficit positivo del nivel $j$ respecto de la tangente, con el convenio de sustituir la altura por cero al faltar acceso, es por (Pu) y (ParTodos) a lo sumo

$$
C_Q H_s\big(2^{j/Q-j/6}+2^{-3j/2}\big).
$$

Para el puente central es $O_Q(H_s)$. En el evento de todos los accesos concatenamos para cada par los dos ramales y el puente central. Los centrados tangentes se suman exactamente, y dominan la forma entre los dos extremos por concavidad. La suma de los máximos de déficit de todos los niveles tiene norma $L^Q$ a lo sumo $C'_Q H_s$ por la serie geométrica. En la excepción de acceso de los árboles se usa el tope determinista $Cs$ para el déficit positivo calculado con $H_{0,s}^+$. Esto prueba (Todos).

**Cota superior y margen para el confinamiento.** En las mismas condiciones se tiene

$$
\left\|\max_{i\in I,\ x\in F}
\big(H_{0,s}^+(i,x)-s g((x-i)/s)\big)^+\right\|_q
\le C_q H_s.              \tag{SupTodos}
$$

En efecto, a la pendiente $r_*$ se puede liberar el origen. El costo de reemplazar la forma por la tangente es $O(H_s)$ por (ParTodos), puesto que $|x-i-v_*s|\le 2 C_0 R_s$. Ponemos $A=(Ms)^{1/3}$. Se cumple $A\asymp H_s$ uniformemente para $L\ge1$ fijo en el límite de la sucesión, pues

$$
(A/H_s)^3=2\epsilon^{p-3}L^{p/2-1}
\max\{1,(\epsilon\sqrt L)^{1-p}\}.
$$

Se aplica [F, (VenReg)] con esa escala en un número acotado de ventanas de longitud $\sqrt{sA}$. Integrar su cola da (SupTodos). La sustitución por cero al faltar acceso no aumenta el exceso positivo porque la forma es no negativa en velocidades interiores.

En particular el margen para [F, (TubPu)] en el horizonte $s$ y la pendiente $r_*$ es al menos una constante por $b^{1/4000}$, mayor que $s^{-1/1000}$ para $b$ suficientemente pequeño a $L,J$ fijos. La misma verificación sirve a tiempo $t$ para $r$, con $\widehat b=\epsilon/H$. Así los dos radios $\sqrt{sA}$ y $R_s$ son comparables en las aplicaciones de esa cota a parámetros fijos. La estimación (TubPu) es para un extremo prescrito con origen libre. El confinamiento simultáneo para pares de extremos necesita su propio argumento.

### 2.4. Módulo de continuidad en una losa

Conservamos $s=t/L$, $B=H_s$, $W=R_s$, $c=v'(r)$ y (CU). Escribimos

$$
X_s(x)=\frac{W_s^x(r)-sv(r)}{B},\qquad
F_s(i,x)=\frac{H_{0,s}^+(i,x)+r(x-i)-sv(r)}{B}.
$$

Para $D\ge1$ fijo y $i_0$ arbitrario consideramos $|i-i_0|\le DW$ y $|x-i_0-cs|\le DW$. El módulo $\omega_\delta$ toma el máximo de las diferencias absolutas en esta caja entre puntos a distancia supremo a lo sumo $\delta W$, usando sólo la coordenada final para $X_s$. Para todo $q\ge1$,

$$
\boxed{\begin{aligned}
\limsup_{b\to0}\big(\|\sup|X_s|\|_q+\|\sup|F_s|\|_q\big)&\le C_{D,q},\\
\limsup_{b\to0}
\big(\|\omega_\delta X_s\|_q+\|\omega_\delta F_s\|_q\big)
&\le C_{D,q}\delta^{1/3}
\qquad (0<\delta<1/2).
\end{aligned}}                                                   \tag{Mod}
$$

Los límites superiores son en la sucesión de récords. Las constantes son independientes de $L\ge1$ fijo y también sirven para $L$ acotado inferiormente por cualquier constante positiva, permitiendo dependencia de esa cota inferior. No se intercambian los límites en $L$ y $b$.

**Cotas de ventanas.** Si $w=\lambda s$ con $0<\lambda\le1$ fija, ponemos $B_w=\sqrt\lambda B$, $W_w=\lambda^{3/4}W$. Para $|z-r|\le K_0 W/s$ con $K_0$ fijo arbitrario y un intervalo $J$ de diámetro a lo sumo $2W_w$ se tiene

$$
\left\|\max_{x\in J}|W_w^x(z)-wv(z)|\right\|_q
\le C_q B_w .     \tag{LinV}
$$

Las constantes son independientes de $K_0,\lambda$ a partir de un índice que puede depender de ellos. Para el mayorante se usa [F, (VenReg)] con el parámetro de la prueba de (Todos), ahora para $w$ en lugar de $s$, de modo que $(Mw)^{1/3}\asymp B_w$. Para el minorante se elige un origen fijo próximo al centro de $J$ menos $w v'(z)$, y se aplican (Todos) y el costo de tangencia $O(W_w^2/w)=O(B_w)$. En el fallo de acceso basta $W_w^x(z)\ge0$. Para $F_s$ el minorante es (Todos) con costo de tangencia $O_D(B)$ y el mayorante se deduce del perfil lineal. La excepción de acceso tiene costo despreciable en cualquier momento pues la sustitución por cero da entonces un valor centrado de módulo $O_D(s)$. Esto prueba la primera línea de (Mod).

**Comparación en la última fracción de la losa.** Consideremos también $G_{0,s}(i,x)$, el premio con nacimiento obligatorio en la primera marca de la fila $i$, como en [C, (Rev)]. Es el premio de una lista temporalmente ordenada y espacialmente no decreciente de marcas que visita cada fila de $i$ a $x$ y ninguna otra. Obtenemos el minorante anterior para $G$ reservando al principio $\sqrt{B}$ unidades de tiempo. Excepto con probabilidad a lo sumo $(2DW+2)e^{-\sqrt{B}}$ nace cada una de las semillas. Desde cada sitio natal se puede esperar al corte y usar la altura $H$ de la losa restante, por monotonía de las alturas. Aplicamos (Todos) allí. En efecto el nuevo tiempo es equivalente a $s$, el desplazamiento cambia respecto de su centro en $O(\sqrt B)=o(W)$ y el costo determinista es $O_D(B)$. Las cotas anteriores admiten factores temporales en compactos positivos por la misma elección de parámetros. Las excepciones son despreciables a todo orden, pues $W$ y $s$ crecen a lo sumo polinómicamente en $B$ para $L$ fijo. Para el mayorante basta $G\le H$ cuando hay acceso.

Sea $u=\delta s$, y definamos

$$
a=\delta^{-2/3} W/s,\qquad a u=\delta^{1/3} W,\qquad
a^2u=\delta^{-1/3}B.
$$

Todos los parámetros de pendiente que siguen están en el intervalo de la selección para $b$ suficientemente pequeño a $\delta$ fijo. En la última losa de duración $u$ consideramos los dos perfiles lineales de pendientes $r\pm a$. Si $m$ es el desplazamiento de un ganador de pendiente $r+\sigma a$ hasta $x$, $\sigma=\pm1$, entonces

$$
\sigma(m-cu)\ge\kappa au/2                   \tag{Lej}
$$

simultáneamente en toda la ventana final, salvo probabilidad de límite superior a lo sumo $C_{D,Q}\delta^Q$ para cualquier $Q>0$. Aquí $\kappa>0$ es una constante de contacto inferior uniforme. Basta comparar los premios lineales a pendientes $r+\sigma a$ y $r$. El incremento de los centros, descontando $\sigma acu$, es al menos $\kappa u a^2$. Los errores son menores que $\kappa ua^2/4$ para cada perfil con la probabilidad pedida por (LinV), usando momentos suficientemente altos en $O_D(\delta^{-3/4})$ ventanas, pues $B_u/(ua^2)=\delta^{5/6}$.

Por otro lado, salvo una excepción con la misma cota, todos los óptimos hasta los extremos indicados de duración total $s$, ya sean de $H$, de $G$ o del premio lineal a pendiente $r$, tienen desplazamiento $m$ durante las últimas $u$ unidades con

$$
|m-cu|\le\kappa au/4 .                \tag{CerM}
$$

Para verlo, en la losa anterior usamos el premio lineal a pendiente $r$ que termina en $x-m$, y en la última el premio lineal a pendiente $r+\sigma\theta a$ con $\sigma$ el signo de $m-cu$. Las tres clases de premios, inclinados por $r$ y centrados por $sv(r)$, se acotan superiormente para ese candidato por

$$
\begin{aligned}
&\widetilde W_{s-u}^{x-m}(r)-(s-u)v(r)
+W_u^x(r+\sigma\theta a)-u v(r+\sigma\theta a)\\
&\hspace{42mm}+K u\theta^2a^2-\theta a|m-cu|.
\end{aligned}
$$

Elegimos $\theta>0$ pequeña de modo que bajo el fallo de (CerM) el costo $K u\theta^2a^2$ sea a lo sumo $\theta a|m-cu|/4$. Los premios globales tienen minorante $-\epsilon ua^2$ por la primera parte, y el error en la última losa es a lo sumo $\epsilon ua^2$ por (LinV), salvo los fallos admitidos. Para la primera losa usamos simultáneamente

$$
\widetilde W_{s-u}^{x-m}(r)-(s-u)v(r)
\le\epsilon ua^2+(\theta a/4)|m-cu|.
$$

En la corona $jW\le|m-cu|<(j+1)W$ se necesitan $O_D(1)$ ventanas y la cota de fallo por (LinV) y Markov es a lo sumo $C_{D,q,\epsilon}(\delta^{-1/3}+j\delta^{-2/3})^{-q}$. Se suma desde $j=0$ con $q$ grande. Así el fallo de (CerM) resulta imposible para $\epsilon$ suficientemente pequeña. La comparación para $G$ usa además el nacimiento anterior al corte, ya garantizado.

**Oscilación y reflexión.** Si $x<y$ y $y-x\le\delta W$, por (Lej) y (CerM) el origen en el corte del comparador positivo hasta $y$ queda a la izquierda del origen en ese corte del ganador largo hasta $x$. Para el comparador negativo hasta $x$ se invierte el orden con el ganador largo hasta $y$. Esto vale para $\delta$ suficientemente pequeño pues $\delta W=o_\delta(au)$. El intercambio de los tramos al encontrarse da, para cualquiera de los tres premios largos sin centrar $U(x)$ con el mismo dato inicial,

$$
W_u^y(r+a)-W_u^x(r+a)-a(y-x)
\le U(y)-U(x)+r(y-x)
\le W_u^y(r-a)-W_u^x(r-a)+a(y-x).
$$

Para el perfil lineal se usa $U(x)=W_s^x(r)-rx$. Se tiene $a\delta W=\delta^{1/3}B$. A su vez las oscilaciones de los dos premios cortos $W_u$ en toda la ventana son a lo sumo $2\delta^{1/3}B$, salvo probabilidad de límite superior $C_{D,Q}\delta^Q$ para cualquier $Q$, por (LinV) y $B_u=\sqrt\delta B$. Esto controla la coordenada final uniformemente en la inicial.

Para la coordenada inicial y $i<x$ se usa [C, (Rev)] en los relojes reflejados en espacio y tiempo,

$$
H_{0,s}(i,x)=\max\{G'_{0,s}(-x,-i),G'_{0,s}(-x,-i-1)\}.
$$

La lista de marcas de un camino comienza en $i$ o $i+1$ y al invertirla se obtienen precisamente los dos términos. Cada uno admite el control anterior en una caja ligeramente ampliada, pues el desplazamiento cambia a lo sumo en uno y la corrección afín adicional es constante en cada término. Todos los accesos requeridos se han garantizado con probabilidad tendiente a uno. Sumando los dos módulos por coordenadas y usando Hölder con la primera línea de (Mod) en las excepciones resulta la segunda línea.

### 2.5. Localización uniforme entre dos bloques

Sean $I,F,i_0,x_0,C_0,J$ los de (Todos) y $v_*=(x_0-i_0)/s$. Sea $D_{I,F}$ el supremo de

$$
|y(w)-i_0-v_* w|/W,\qquad 0\le w\le s,
$$

sobre todos los sitios recorridos por todos los caminos óptimos entre pares accesibles de $I\times F$, con supremo cero en el conjunto vacío. Para todo $Q\ge1$ y $l\ge1$ fijo,

$$
\limsup_{b\to0}\mathbb{P}\{D_{I,F}>l\}
\le C_{Q,C_0}l^{-Q}.                         \tag{LocBl}
$$

Las constantes son independientes de $L,J,l$ para los límites superiores indicados. Se puede agregar al evento de fallo la falta de acceso de cualquier par de los bloques.

En efecto, tomemos $r_*$ con $v'(r_*)=v_*$ y $A\ge1$ grande. Si $k,K$ son las cotas de (CU), fijemos dos destinos estrictamente exteriores a $F$, a izquierda y derecha y a distancia a lo sumo $(C_0+2)W$ de $x_0$. Para el izquierdo usamos el perfil lineal de pendiente $r_*+AW/s$ y para el derecho el de pendiente $r_*-AW/s$. Ambos parámetros están en el margen requerido para $b$ pequeño después de fijar $L,J,A$. Por [F, (TubPu)] con los parámetros de (Todos), todos los caminos óptimos de cada uno de estos dos perfiles permanecen dentro de un tubo de radio $k A W/4$ alrededor de su propia recta característica trazada desde su destino, salvo probabilidad de límite superior a lo sumo $C_Q A^{-Q}$. En efecto el radio de referencia de (TubPu) es comparable con $W$ con constantes uniformes. Las velocidades de los dos comparadores tienen diferencia con $v_*$ respectivamente positiva y negativa, de módulo entre $kAW/s$ y $KAW/s$. En consecuencia todos sus orígenes quedan estrictamente a izquierda y derecha de $I$ respectivamente para $A$ grande según $C_0$, y los dos tubos enteros están a distancia a lo sumo $(C_0+2+(K+k/4)A)W$ de la recta central.

Fijemos un óptimo de cada comparador. Si algún óptimo puntual entre los bloques se colocase estrictamente a la izquierda del primero, tendría que encontrarlo antes y después de la excursión, por el orden de los extremos y porque los saltos son unitarios. Los segmentos entre los dos encuentros tienen el mismo premio por optimalidad. El intercambio produciría entonces otro óptimo del comparador izquierdo, que pasa por el sitio de la excursión. Se aplica la misma observación al lado derecho. Así, aunque haya empates, ningún óptimo puntual puede salir de la región comprendida entre los bordes exteriores de los dos tubos. En la representación por marcas los segmentos se intercambian en sitios comunes, asignando la marca de llegada al segmento que llega, de modo que no hay doble conteo. Eligiendo $A$ proporcional a $l$ para $l$ grande y aumentando constantes en el resto se obtiene (LocBl).

### 2.6. Variación de los caminos sobre la malla de losas

Fijemos un entero $L\ge1$, $s=t/L$, $N=\lceil R_s\rceil$. En los tiempos $js$, $0\le j\le L$, asignamos a la fila $y$ la etiqueta

$$
k_j(y)=\left\lfloor\frac{y-x_*+c(t-js)}N\right\rfloor
$$

con $x_*$ determinista. Se permite trasladar toda la malla por cualquier cantidad fija. Para una trayectoria $\pi$ ponemos

$$
V_L(\pi)=\sum_{j=1}^L
\big|k_j(\pi(js))-k_{j-1}(\pi((j-1)s))\big|^2 .
$$

Sean $\mathcal{G}$ todos los ganadores de $W_t^x(r)$ para un sitio fijo $x$, pudiendo restringir los orígenes a un conjunto que contiene $x-\lfloor ct\rfloor$. Si no hay acceso a ninguno de los orígenes autorizados, el máximo sobre $\mathcal{G}$ vale cero por convenio. Para $q\ge1$ se tiene

$$
\boxed{\displaystyle
\limsup\left\|\frac1L\max_{\pi\in\mathcal{G}} V_L(\pi)
\right\|_q\le C_q.}                       \tag{VarMalla}
$$

El límite superior es en la sucesión de récords y $C_q$ es independiente de $L,x,x_*$. La variación total sin cuadrados dividida por $L$ admite la misma conclusión por Cauchy–Schwarz. El resultado se aplica también cuando el único origen impuesto está a distancia a lo sumo $KR$ de $x-ct$ con $K$ fijo, añadiendo $C K^2/\sqrt L$ al lado derecho.

Para una losa dada, denotemos por $F_{i,j}$ el máximo del premio inclinado por $r$ y centrado por $s v(r)$ entre las etiquetas $i,j$ de sus dos cortes, con valor $-\infty$ sin acceso. Escribimos $u=j-i$ y $\delta$ para el radio en pendientes de $I_*$ alrededor de $r$ usado en [F, (Esc)]. Sea

$$
T_s=\frac{\delta s}{2R_s},\qquad
\Psi_s(u)=\min\{u^2,T_s|u|\}.
$$

Tenemos $T_s\to\infty$ a $L$ fijo. Con constantes independientes de $i,j,L$ para índices suficientemente avanzados en función de $L$,

$$
\mathbb{E} e^{F_{i,j}/H_s}\le C e^{-d\Psi_s(u)}.             \tag{ParMalla}
$$

En efecto, con $a=\lambda(R_s/s)\min\{|u|,T_s\}\operatorname{sgn}(u)$, $\lambda>0$ pequeña, la pendiente $r'=r+a$ conserva al menos la mitad del margen. Para cada candidato de desplazamiento $z$, $|z-cs-uN|\le N$, el cambio de centrado y pendiente al volver desde $r'$ es

$$
s[v(r')-v(r)-ca]-a(z-cs)
\le C H_s-d H_s\Psi_s(u).
$$

Aquí se usan (CU), $N\ge R_s$ y $R_s^2=s H_s$. A pendiente $r'$ se liberan los orígenes. El máximo sobre los destinos del bloque satisface

$$
\mathbb{E}\exp\!\left\{\max_y(W_s^y(r')-s v(r'))/H_s\right\}\le C .
$$

Para verlo prolongamos desde un ganador por una losa independiente de duración $s$ hasta el sitio más cercano al centro del bloque más $s v'(r')$. Como en (Todos), [F, (Pu)] con $\widehat b=\epsilon/H_s$ da acceso con costo $C H_s$ en ese centrado con probabilidad condicional al menos $1/2$. El margen en velocidades sigue siendo suficiente. El momento a un extremo fijo prolongado es a lo sumo $\exp\{2s\Delta_{1/H_s}(r')\}\le C$, pues $1/H_s\ge b$ y $s m H_s^{-p}=L^{p/2-1}\to1$. Esto prueba (ParMalla).

Sea $Z$ el supremo sobre todas las trayectorias que terminan en $x$, con origen libre, de su premio inclinado y centrado dividido por $H_s$, más $(d/2)\sum_j\Psi_s(u_j)$, donde $u_j$ son sus incrementos de etiqueta. Para una lista de etiquetas fija los máximos de las losas son independientes. El bloque final está prefijado. Sumando sobre todas las listas hacia atrás, por (ParMalla) se obtiene

$$
\mathbb{E} e^Z\le
\left(C\sum_{u\in\mathbb{Z}} e^{-d\Psi_s(u)/2}\right)^L
\le e^{C' L},\qquad \|Z^+\|_q\le C_q L .
$$

En el evento de acceso al origen prescrito $x-\lfloor ct\rfloor$, el premio centrado del ganador es al menos $-D$, donde $D$ es el déficit positivo de ese puente respecto del centrado lineal, con altura sustituida por cero en caso de falta de acceso. Por [F, (Pu)] a duración $t$ y el redondeo, $\|D\|_q\le C_q H$. Para el origen desplazado se agrega $C K^2 H$ por la parábola de la forma. Así para todos los ganadores simultáneamente

$$
\sum_j\Psi_s(u_j)
\le (2/d)(Z^++D/H_s)=:B .
$$

Como $u^2\le\Psi_s(u)+\Psi_s(u)^2/T_s^2$, resulta $V_L\le B+B^2/T_s^2$. El segundo término tiende a cero en $L^q$ para $L,K$ fijos, por el control a exponente $2q$. El primero dividido por $L$ tiene norma a lo sumo $C_q+C K^2/\sqrt L$ porque $H/H_s=\sqrt L$. En la excepción de acceso se usa $V_L\le C L(1+t+P_t)^2$, con $P_t$ el desplazamiento máximo desde el extremo final de ley Poisson de media $t$, y probabilidad de la excepción a lo sumo $C e^{-dt}$. Esto demuestra (VarMalla).

## 3. Cómo sumar los costos a lo largo de un óptimo

Recordemos que $s=t/L$, $B=H_s=H/\sqrt L$, $W=R_s=R/L^{3/4}$ y $N=\lceil W\rceil$. Usamos la malla de (VarMalla) con $x_*=0$, también entre cortes. Se llama bloque $a$ al conjunto de sitios cuya etiqueta a tiempo $u$ es

$$
\left\lfloor(y+c(t-u))/N\right\rfloor=a .
$$

A lo largo de toda la prueba $\limsup_b$ significa el límite superior en la sucesión de récords, a $L$ fijo. Todas las elecciones de enteros que siguen se hacen antes de este límite. Las constantes de las estimaciones para los caminos serán independientes de $L$.

### 3.1. Una estimación para listas de bloques

En cada losa $j=1,\dots,L$ sea $Z_j(a,d)$ un campo no negativo para pares de etiquetas enteras. Se admiten campos dependientes de parámetros auxiliares. Se supone que los campos de losas diferentes son independientes y que, para cada orden entero $q\ge1$,

$$
\limsup_b\mathbb{E} Z_j(a,d)^q\le C_q                \tag{Mar}
$$

uniformemente en el sentido de que $C_q$ es independiente de los índices y parámetros fijos. Dentro de cada losa la dependencia puede ser arbitraria. Exigimos que el campo valga cero fuera de $[-2L^3,2L^3]^2$, truncándolo en esa caja si hace falta. Sea $k_0,\ldots,k_L$ una lista aleatoria, posiblemente dependiente de todos los campos, con $|k_L|\le 2L$ y

$$
\limsup_b\mathbb{E}\left(\frac1L\sum_j |k_j-k_{j-1}|^2\right)^q
\le C_q
$$

para todo $q$. Entonces

$$
\limsup_b\frac1L\sum_{j=1}^L
\mathbb{E} Z_j(k_{j-1},k_j)^q\le C'_q.                   \tag{Sel}
$$

Si son indicadores y su probabilidad individual tiene límite superior a lo sumo $\alpha$, el promedio es a lo sumo $C\alpha^\gamma$ en límite superior, con $\gamma>0$ absoluto.

**Demostración.** Contemos las visitas a un campo de indicadores con probabilidad individual a lo sumo $p$ en la caja finita, con $p$ ligeramente superior a $\alpha$. Basta considerar $\alpha<1$. En listas de variación total a lo sumo $A L$, $A\ge1$, la existencia de $k$ visitas tiene probabilidad a lo sumo

$$
\binom Lk 2^{2k}\binom{\lceil(A+2)L\rceil+2k}{2k}p^k
\le \left(C(A+2)^2p(L/k)^3\right)^k.
$$

En efecto, se eligen los tiempos de visita y se leen los $2k$ índices de los pares en orden inverso, partiendo de cero. La suma de los módulos de los incrementos de esa lista es a lo sumo $(A+2)L$, aun si hay dos visitas consecutivas. Se usan sólo $k$ losas distintas. La esperanza del máximo número de visitas dividida por $L$ queda acotada por $C(A+2)^{2/3}p^{1/3}$. Para verlo, si $h=(C(A+2)^2p)^{1/3}L\ge1/2$ se suma trivialmente hasta $2h$ y geométricamente después. Para $h<1/2$ la suma es $O(h^3)$. La excepción de variación mayor que $AL$ cuesta $O(A^{-2})$ por Cauchy–Schwarz y la hipótesis. Tomamos $A=p^{-1/8}$ y obtenemos el resultado con $\gamma=1/4$ al hacer $p\downarrow\alpha$. Aplicamos ahora esta cota a los niveles $Z_j>2^l$ usando (Mar) a orden $Q>4q$. A $L$ fijo se puede usar una cota uniforme $2C_Q$ para todas las variables de la caja a partir de un mismo índice. Se suma la serie en $l$ y se obtiene (Sel).

**Campos utilizados.** Entre los bloques $a,d$ al principio y al final de una losa sea

$$
Y_j(a,d)=\frac1B\max_{i,x}
\left|H_{(j-1)s,js}^+(i,x)-s g((x-i)/s)\right|.
$$

Ponemos el campo a cero fuera de la caja anterior. Todas las velocidades de la caja son interiores eventualmente para $L$ fijo. Por (Todos) y (SupTodos) vale (Mar). Además, para el radio de (LocBl) en ese par en unidades de $W$, truncado en $10L^4$ y denotado por $D_j(a,d)$, se tiene (Mar) por integración de la cota en el intervalo acotado antes de pasar a $L\to\infty$. Aquí se eligen como centros los sitios más cercanos al centro de cada bloque. La probabilidad de que falte algún acceso en la caja tiende a cero.

Para cada $x$ entero, $0\le x\le R$, elegimos un óptimo de $W_t^x(r)$ con una regla covariante por traslación, por ejemplo el más a la izquierda. Usamos su lista de etiquetas, que cumple las condiciones de (Sel) por (VarMalla). Denotamos por $\mathcal{G}_x$ el evento de que el camino entero esté en los bloques de índices entre $-L^3$ y $L^3$. Por [F, (TubPu)] a tiempo $t$, para todo $q$,

$$
\limsup_b\mathbb{P}(\mathcal{G}_x^c)\le C_q L^{-q}.       \tag{Caja}
$$

En efecto el radio disponible en unidades de $R$ es al menos de orden $L^{9/4}$ para $L$ grande. Todas estas cotas valen uniformemente en los $x$ indicados. En $\mathcal{G}_x$, dentro de cada losa el recorrido en unidades de $N$ alrededor de la característica desde su fila de entrada está acotado por

$$
C(1+|k_j-k_{j-1}|+D_j(k_{j-1},k_j)).
\tag{Rec}
$$

Esto sigue de la recta entre centros y de que un subcamino es óptimo entre sus extremos. Incluso si el radio que considera todos los óptimos supera el truncamiento, éste alcanza para el camino elegido en $\mathcal{G}_x$.

### 3.2. Cambio de una losa y costo de tocar celdas

Sea $\psi$ una función no decreciente $1$-Lipschitz con $|\psi|\le1$. Ponemos

$$
F_x=\psi\big((W_t^x(r)-tv(r))/H\big),\qquad
F=\frac{1}{m_0}\sum_{x=0}^{m_0-1} F_x,\qquad
m_0=1+\lfloor\delta R\rfloor,\quad 0<\delta\le1 .
$$

Agrupamos en cada losa $M$ bloques consecutivos en una celda espacio-temporal, con una fase entera fija para la partición, idéntica para todos los tiempos. Aquí $M$ es un entero, sin relación con el parámetro de los puentes. El ambiente se descompone en variables independientes por celdas. Sólo distinguiremos las celdas que cortan los índices $[-L^3,L^3]$, en número a lo sumo $C L^4$ en el conjunto de las losas. Las demás se conservarán como aleatoriedad auxiliar.

Al reemplazar una losa por otra con su misma ley, si $F_x$ disminuye, evaluamos el nuevo premio en el camino antiguo hasta y después de esa losa. En la losa modificada usamos el mejor camino nuevo entre los mismos extremos. Si hay acceso y $\mathcal{G}_x$ se cumple, resulta

$$
(F_x-F_x')^+\le
L^{-1/2}\big(Y_j(k_{j-1},k_j)+Y'_j(k_{j-1},k_j)\big).     \tag{Cost}
$$

El valor de forma es el mismo en los dos ambientes. La estimación no exige independencia de la lista de bloques respecto de la losa nueva.

Si sólo cambia la celda $e$ de la losa, la disminución requiere además que el camino antiguo la toque. Sea $E_e^x$ este último suceso. Escribimos $F^{(e)}$ para el resultado de remuestrear independientemente toda la celda. Afirmamos que, con sumas sobre las celdas distinguidas,

$$
\begin{aligned}
\limsup_b\sum_e\mathbb{E}(F-F^{(e)})^2&\le C,\\
\limsup_b\sum_e(\mathbb{E}|F-F^{(e)}|)^2&\le C_{M,\delta} L^{-1/4}.
\end{aligned}                                                     \tag{Inf}
$$

**Energía.** Acoplamos un remuestreo independiente por cada celda. Para un par $a,d$ de la caja llamamos $Y_j^{(e)}(a,d)$ al costo del ambiente que reemplaza sólo $e$. Si $\ell_e$ es la etiqueta de la celda en la partición de su losa y $\ell(a)$ la de la celda que contiene al bloque $a$, se tiene para $\beta=1/16$ que

$$
Z_j(a,d)=\sup_{e\text{ de la losa }j}
\frac{Y_j^{(e)}(a,d)}{(1+|\ell_e-\ell(a)|)^\beta}
$$

cumple (Mar). Basta sumar los momentos a orden mayor que $1/\beta$ y usar que cada ambiente modificado tiene la ley original. Se conserva la independencia entre losas.

En $\mathcal{G}_x$ escribimos $U_j=C(1+|k_j-k_{j-1}|+D_j(k_{j-1},k_j))$. Por (Rec) el camino toca a lo sumo $U_j$ celdas de la losa, todas a distancia a lo sumo $U_j$ de la celda de entrada en etiquetas de celda. Por (Cost), abreviando las evaluaciones en los pares elegidos, la suma en esa losa de los cuadrados de las disminuciones queda acotada por

$$
\frac C L U_j^{1+2\beta}(Y_j^2+Z_j^2).
$$

Se omiten las faltas de acceso de los ambientes modificados, de costo $o_b(1)$ a $L,M$ fijos por (Todos), y el complemento de $\mathcal{G}_x$, de costo total en límite superior $O_q(L^{4-q})$ por el recorte y (Caja). El promedio esperado de $U_j^2$ está acotado por (VarMalla) y (Sel). Por Hölder con exponentes $2/(1+2\beta)$ y $2/(1-2\beta)$, y por (Sel) para $Y,Z$, la suma esperada sobre todas las losas está acotada. Por simetría del remuestreo se obtiene la primera cota de (Inf) para cada $F_x$, y por Jensen para $F$.

**Costo medio de cada celda.** Por traslación, para cada $e$ y cada losa, la probabilidad media de toque al variar $x$ queda acotada por la longitud esperada del intervalo de traslaciones que produce un toque, dividida por $m_0$. En la realización con extremo en cero, por (Rec) esta longitud es a lo sumo $C N(M+U_j)$ en $\mathcal{G}_0$. El complemento se cobra por su probabilidad. Como $\limsup_b\mathbb{E} U_j\le C\sqrt L$ incluso para una losa prescrita,

$$
\limsup_b\max_e\frac1{m_0}\sum_x\mathbb{P}(E_e^x)
\le C_{M,\delta} L^{-1/4}.
$$

Aquí $N/R\to L^{-3/4}$. Por simetría, la media del módulo de una diferencia es dos veces la de la disminución. Aplicamos Cauchy–Schwarz conjuntamente en la traslación y los relojes a la disminución de $F_x$ con el indicador $E_e^x$. Al sumar sobre $e$, la primera cota ya demostrada en promedio sobre $x$ prueba la segunda de (Inf).

## 4. Aproximación finita y exclusión del exponente difusivo

### 4.1. Lo que se conserva en cada celda

Mostraremos que para cada $\varepsilon>0$ podemos elegir enteros $M,h$ fijos y, para cada $L$ suficientemente grande y cada $b$ suficientemente avanzado según $L$, una fase y $h$ bits justos independientes por cada celda distinguida, independientes también entre celdas, de manera que con $\mathcal{D}$ la información de esos bits

$$
\limsup_{L\to\infty}\limsup_b
\mathbb{E}\big(F-\mathbb{E}[F\mid\mathcal{D}]\big)^2
\le\varepsilon .            \tag{Aprox}
$$

Se permite ampliar cada espacio de probabilidad por aleatoriedad privada. Cada ambiente de celda será función de sus bits y su aleatoriedad privada. Los parámetros $M,h$ pueden ser muy grandes, pero no dependen de $L$. La fase se elegirá determinísticamente por promediación.

Fijemos un error de premio $\zeta>0$, un umbral $K\ge10$ entero y $M>20K$. En cada celda consideremos los pares de bloques de entrada y salida a distancia al menos $3K$ bloques de sus dos bordes, con $|d-a|\le K$. Para cada par queremos describir el campo de premios entre todos sus sitios, restringiendo los caminos a permanecer en la celda. Se incluye la posición de salida de cada salto y la inmediatamente anterior. Esta restricción es medible en los relojes interiores, pues toda marca cobrada está en la fila activa del camino. El campo se centra con $r(x-i)-sv(r)$ y se divide por $B$ como en (Mod).

Dado $\lambda>0$, podemos usar por par un número finito de descripciones, dependiendo de $K,\zeta,\lambda$ pero uniforme en $L$ en los límites que usamos. Cada descripción garantiza acceso y determina el campo con error uniforme a lo sumo $\zeta$, salvo una etiqueta especial de fallo. La probabilidad de fallo de cada par tiene límite superior a lo sumo

$$
\lambda+C_q K^{-q}                       \tag{Cod}
$$

para todo $q$ fijo, con $C_q$ independiente de $K,M$. En efecto el campo sin restricción tiene con probabilidad de límite inferior al menos $1-\lambda$ un supremo acotado y oscilación menor que $\zeta/2$ en celdas de una malla suficientemente fina, por (Mod). Basta redondear en esa malla con error menor que $\zeta/2$. Consideramos esta familia determinista de aproximantes y elegimos el primero que sirve para el campo restringido, o la etiqueta de fallo si ninguno sirve o falta acceso. La discretización espacial usa coordenadas relativas al bloque y un número fijo de subdivisiones. Por (LocBl), salvo el segundo término de (Cod), todos los óptimos entre esos bloques permanecen en la celda. Lo importante es que la etiqueta se calcula únicamente con el campo restringido.

El vector de todas las etiquetas de una celda toma a lo sumo $J=J(K,M,\zeta,\lambda)$ valores. Dividimos $[0,1)$ en intervalos con sus probabilidades respectivas. A partir de $h$ bits justos obtenemos un intervalo diádico de longitud $2^{-h}$, y con aleatoriedad privada un uniforme dentro de él. Muestreamos el ambiente según su ley condicionada en la etiqueta que corresponde a ese uniforme. El ambiente tiene su ley original. Si el intervalo diádico corta alguna frontera entre etiquetas declaramos fallo en todos los pares de la celda. Se elige $h$ para que $J2^{-h}\le\lambda$. Así, en ausencia de fallo los bits garantizan que dos muestras de la celda con esos mismos bits tienen premios restringidos a distancia a lo sumo $2\zeta B$ en el par considerado. No se supone una desigualdad de hipercontractividad para el espacio de los procesos de Poisson.

### 4.2. Control de la parte descartada

Condicionalmente a $\mathcal{D}$, las losas temporales completas son independientes. Sea $F^{[j]}$ el resultado de sustituir la losa $j$ por una copia condicional independiente conservando los bits. Por la desigualdad de Efron–Stein condicional, Jensen en $x$ y simetría,

$$
\mathbb{E}\big(F-\mathbb{E}[F\mid\mathcal{D}]\big)^2
\le \frac1{m_0}\sum_x\sum_{j=1}^L \mathbb{E}[((F_x-F_x^{[j]})^+)^2].
$$

Para cada $x$ usamos la trayectoria de la muestra antigua. Si en la losa elegida ésta permanece en una celda distinguida y el par correspondiente tiene una descripción válida, la disminución es a lo sumo $2\zeta/\sqrt L$. Se conserva el trayecto antes y después de la losa, conectando exactamente los dos sitios con el candidato nuevo en la celda.

Para estimar la fracción de excepciones, promediamos también sobre una fase uniforme en $\{0,\ldots,M-1\}$, independiente del ambiente original. Esto es legítimo porque la ley marginal de los relojes es la misma para cada fase. Salvo (Caja), son suficientes las siguientes condiciones en la losa.

1. El salto entre las dos etiquetas de bloque tiene módulo a lo sumo $K$ y el radio $D_j$ del par es a lo sumo $K$.

2. Los dos bloques distan al menos $3K$ bloques de los bordes de una misma celda.

3. Los bits especifican una descripción válida para el par.

En efecto, el segmento entre centros queda dentro del margen y el camino no puede salir de la celda. Para $L$ suficientemente grande según $K$, el truncamiento de $D_j$ no afecta esta afirmación.

La fracción esperada de fallos de la primera condición es a lo sumo $C/K^2$ en límite superior por (VarMalla) y (Sel). En la segunda, si el salto tiene módulo a lo sumo $K$, basta evitar que el bloque de entrada quede a menos de $4K+1$ de algún borde. El costo al promediar en la fase es $C K/M$, ya que la trayectoria original se elige sin usar la fase. Para la tercera aplicamos (Sel) a los indicadores de fallo, puestos a cero para pares no considerados, a fase fija. Por (Cod) y la construcción diádica el costo es a lo sumo $C(2\lambda+C_q K^{-q})^{1/4}$. Estas cotas se refieren al promedio sobre los $L$ tiempos, aun cuando se elijan los pares mirando todas las losas.

En los fallos usamos (Cost). Para el campo $Y_j'$ de la losa remuestreada se conserva (Mar), pues la ley marginal es la original y las parejas de losas antes y después son independientes de una losa a otra para cada fase. Por (Sel) el promedio de los cuartos momentos de $Y_j+Y_j'$ sobre la lista elegida está acotado en límite superior. Las faltas de acceso cuestan $o_b(1)$ a $L$ fijo y (Caja) cuesta $O_q(L^{1-q})$, usando $|\psi|\le1$. Por Cauchy–Schwarz, el límite superior iterado del error cuadrático promediado en la fase es a lo sumo

$$
4\zeta^2+C\big(K^{-2}+K/M+(2\lambda+C_q K^{-q})^{1/4}\big)^{1/2}.
$$

Fijamos $\zeta$ pequeña, $K$ grande, $M$ grande y $\lambda$ pequeña, y después el número de bits. Para cada $L,b$ hay una fase cuyo error es a lo sumo el promedio. Queda demostrado (Aprox).

### 4.3. Separación de grados en el cubo de bits

Sea $G=\mathbb{E}[F\mid\mathcal{D}]$. Para cada bit $i$ escribimos $\partial_i G$ para $G$ menos su media en ese bit con los restantes fijos. Si pertenece a la celda $e$, para $p=1,2$,

$$
\|\partial_i G\|_p\le 2\|F-F^{(e)}\|_p .
$$

En efecto, la media condicional de $F^{(e)}$ en los bits originales no depende de los bits de $e$. Se resta esa función antes de aplicar la diferencia. Por (Inf), para $M,h,\delta$ fijos,

$$
\limsup_b\sum_i\|\partial_i G\|_2^2\le C h,\qquad
\limsup_b\sum_i\|\partial_i G\|_1^2\le C_{M,\delta}h L^{-1/4}.
$$

Por la separación de grados usada en [E, sección 4], para cualquier entero $k\ge1$,

$$
\operatorname{Var}G
\le\frac1k\sum_i\|\partial_i G\|_2^2+
3^k\left(\sum_i\|\partial_i G\|_1^2\right)^{1/2}
\left(\sum_i\|\partial_i G\|_2^2\right)^{1/2}.
$$

En detalle, los coeficientes de Walsh de grado mayor que $k$ se cuentan al menos $k$ veces en la energía. Para los restantes grados positivos se suma sobre los bits la norma cuadrada de la proyección de $\partial_iG$ sobre grados hasta $k$. Por hipercontractividad a parámetro $1/\sqrt3$ y Hölder se acota cada término por $3^k\|\partial_iG\|_{4/3}^2\le 3^k\|\partial_iG\|_1\|\partial_iG\|_2$.

Tomando primero el límite superior en los récords, después $L\to\infty$ y finalmente $k\to\infty$, la varianza de $G$ desaparece. Como $F$ no depende de la partición ni del entero $L$, por ortogonalidad y (Aprox) queda

$$
\limsup_b\operatorname{Var} F\le\varepsilon .
$$

Se hace $\varepsilon\downarrow0$ a $\delta$ fijo. Por (Mod) en el horizonte completo, la norma $L^2$ de $F-F_0$ tiene límite superior a lo sumo $C\delta^{1/3}$. Al enviar $\delta\downarrow0$ obtenemos

$$
\boxed{\limsup_b\operatorname{Var}F_0=0.}        \tag{Cero}
$$

Esta conclusión vale para todo recorte no decreciente, $1$-Lipschitz y acotado por uno. Para compararla con (Exc) falta aplicarla al múltiplo de tiempo allí elegido.

### 4.4. El múltiplo de tiempo y la contradicción

Aplicamos el argumento de (Cero) con horizonte y unidades

$$
\widetilde t=\tau t,\qquad \widetilde H=\sqrt\tau H,\qquad
\widetilde R=\tau^{3/4}R .
$$

Precisamos el cambio para que el orden de los límites no oculte una constante que dependa de $L$. En una losa de duración $\widetilde t/L$ sus unidades son justamente $H/\sqrt{L/\tau}$ y $R/(L/\tau)^{3/4}$. En la prueba de (Todos) y (SupTodos) se sustituye $L$ por $L/\tau$ en las fórmulas de escala. Se admite $L/\tau\ge1/\tau$, reduciendo la constante $\epsilon$ una vez por todas. Se conservan los márgenes y (Mod), (LocBl) con constantes que pueden depender de $\tau$. Para (ParMalla), si $L\ge\tau$, el parámetro $1/H_s$ sigue siendo al menos $b$ y la cuenta $s m H_s^{-p}=(L/\tau)^{p/2-1}\to1$ sigue siendo válida. A tiempo completo se usa (Pue) con $A_0=\tau$. Las razones entre las unidades de losa y las del horizonte siguen siendo exactamente $L^{-1/2}$ y $L^{-3/4}$. Por eso (VarMalla), (Sel), (Inf) y (Aprox) se aplican con el mismo número entero $L$ de losas.

Se sigue que $\operatorname{Var}\psi(X/\sqrt\tau)\to0$. En cambio, por la prueba de (Exc), los sucesos $X<0$ y $X>1/2$ tienen ambos probabilidad acotada inferiormente y sus imágenes están separadas por al menos $1/(2\sqrt\tau)$. La fórmula de varianza con dos copias independientes da la contradicción. Se ha demostrado que, en cada compacto, existe algún $p>2$ para el cual vale (Pr). Si hace falta se disminuye $p$ para tener $p<3$.

## 5. Consecuencias de la mejora de potencia

### 5.1. Altura de la semilla y sumas de equilibrio

Dado el compacto de interés aplicamos lo recién demostrado en uno algo mayor. Para $u$ grande tomamos $b_*=\epsilon u^{-1/p}$ y $M=C b_*^{p-3}$ con $C\ge1$ suficiente para dominar la presión en $[b_*,a_0]$ y $\epsilon$ tal que $C\epsilon^p\le1$. Así $u M b_*^3\le1$ y $(Mu)^{1/3}\asymp u^{1/p}$. Por (Pue) siguen las cotas de la parte negativa para la semilla y el perfil lineal. Para la positiva usamos

$$
\mathbb{E} e^{b_* (W_u(r)-uv(r))}\le e^{Cu b_*^p},\qquad
H(u,n)+rn\le W_u^n(r).
$$

Cuando $n/u=v'(r)$ el centrado es exacto. En el caso sin acceso la sustitución por cero no crea exceso positivo. La probabilidad de acceso tiende a uno exponencialmente y está acotada inferiormente en el rango considerado. En tiempos acotados bastan los momentos de los premios lineales y el cono de Poisson. Integrando (Esp) y usando la desigualdad triangular se completa (Pol).

En particular para $c$ fijo en el intervalo de velocidades y $n=\lfloor ct\rfloor$, con $k=n+1$,

$$
\operatorname{Var} H^+(t,n)
+\operatorname{Var}(H(t,n)\mid\text{acceso})\le C t^{2/p}.
$$

El mismo orden vale para la esperanza del cuadrado del error respecto de $t g(c)$, pues el redondeo cuesta $O(1)$. Esta afirmación se refiere a la altura de semilla con la convención de acceso indicada al principio.

### 5.2. Una cota bilateral para la presión y la apertura

La siguiente consecuencia sirve también para cualquier mejora futura de $p$ hasta tres. Supongamos (CU) y (Pr) localmente para $2<p\le3$. Escribimos $L_c(b)=\inf_x(P(b,x)-bcx)$, la presión a velocidad fija de [A]. En la notación de [E], $u_+(b,r)$ y $u_-(b,r)$ son las diferencias positivas entre la pendiente central $r$ y las dos densidades asintóticas de la interfaz inclinada, $r+u_+$ y $r-u_-$. Con $\nu=4p/(p-1)$ obtenemos en compactos interiores

$$
\boxed{\begin{aligned}
k_0 b^\nu&\le L_c(b)-b g(c)\le \Delta_b(r)\le C b^p,\\
k_0 b^{\nu-1}&\le u_+(b,r)u_-(b,r)\le C b^{p-1},\\
\min(u_+,u_-)&\ge k_0 b^{(p+3)/(p-1)},\qquad c=v'(r).
\end{aligned}}                                                   \tag{IntP}
$$

Son cotas uniformes. Para casi toda pendiente el minorante de presión de [F, (CinAE)] puede ser más fuerte.

Verifiquemos las hipótesis del argumento de perturbación de [F, (PInf)]. Ponemos $t=A b^{-\nu}$, $B=t^{1/p}$, $R=\sqrt{t B}$, $a=B/R$. Para $r'=r\pm a$, $s\le t$ y cualquier bloque $J$ con a lo sumo $2R$ sitios,

$$
\mathbb{E}\exp\big\{\max_{y\in J}(W_s^y(r')-sv(r'))/B\big\}\le C .
$$

En efecto prolongamos por tiempo $t$ desde un ganador hasta un único sitio situado cerca del centro de $J$ más $t v'(r')$. Por la cota de semilla y (CU) el costo en el centrado inclinado es a lo sumo $CB$ con probabilidad condicional al menos $1/2$, ya que $R^2/t=B$. El momento prolongado se acota por $\exp\{2t\Delta_{1/B}(r')\}\le C'$. Esto prueba [F, (VInf)] con constante independiente de $A$.

Ahora $b B\to\infty$ y $t b^2/R=A^{(p-1)/(2p)}$. Elegimos $A$ grande fijo. Por [F, (PInf), (AInf)], para $|x-r|\le a/4$ se tiene $P(b,x)-2P(b/2,x)\ge2/t$, y en $r$ se obtiene $\min(u_+,u_-)\ge k_1/(bR)$. Como $2P(b/2,x)\ge b v(x)$ tenemos el minorante requerido en la ventana. Fuera de ella (CU) y convexidad implican una pérdida de al menos $k_2 b a^2=k_2 b B/t$ respecto de $b g(c)$. Al minimizar se obtiene la primera línea. La segunda se deduce de [F, (Ape)], que acota el producto entre múltiplos de $\Delta_b(r)/b$ y $\Delta_{2b}(r)/b$. Se verifican así todos los exponentes de (IntP).

**Alcance del argumento.** La prueba excluye una sucesión con $p\downarrow2$. En la escala $H_s=H L^{-1/p}$ correspondiente a un exponente fijo mayor que dos, la suma de los cuadrados de los costos de las $L$ losas tiene una cota de orden $L^{1-2/p}$ y ya no se deduce (Cero). Éste es el paso que impide iterar la misma contradicción hasta $p=3$.

## 6. Mejora polinómica a partir de un desarrollo de segundo orden puntual

Podemos prescindir de la curvatura uniforme si sólo buscamos las conclusiones en una pendiente dada. Suponemos que, en $\rho$,

$$
v(\rho+h)=v(\rho)+c_0 h+\tfrac12 K h^2+o(h^2),
\qquad 0<c_0<1,\quad 0<K<\infty .               \tag{Taylor}
$$

No se pide diferenciabilidad en otras pendientes. Afirmamos que existe $2<p<3$ tal que, para cada $\epsilon>0$, en un entorno de $\rho$ y para $a>0$ suficientemente pequeño,

$$
\boxed{\Delta_a(x)\le C_\epsilon a^p+\epsilon a(x-\rho)^2 .}    \tag{PolP}
$$

En particular vale [F, (PotE)] con exponente estrictamente mayor que dos. En el equilibrio de pendiente $\rho$, [F, sección 7] da las colas de [F, (EspP)] y los momentos $O_q(n^{2/(p+1)})$ de $S_n-\rho n$. La semilla en $|n-c_0 T|\le1$ y $W_T(\rho)$ tienen momentos de las fluctuaciones de orden $O_q(T^{1/p})$ alrededor de sus centrados de forma, sustituyendo por cero el premio inaccesible de la semilla. Para la semilla esto se sigue de [F, (PuC)] en la cola inferior y de Chernoff con (PolP) en la superior. En (PuC) se puede usar cualquier potencia fija suficientemente alta, como se verifica abajo. Para el perfil lineal se usa [F, (CenC)]. La probabilidad de falta de acceso de la semilla es exponencialmente pequeña, de modo que también se tiene la cota condicionando al acceso.

### 6.1. Selección y recentrado

Supongamos que (PolP) falla para $p=p_j\downarrow2$, $2<p_j<3$. Tomamos $\epsilon_j\downarrow0$ con fallo para el par $p_j,\epsilon_j$. Maximizamos en un intervalo compacto fijo de pendientes alrededor de $\rho$, para $a\in[\beta_j,a_0]$, la cantidad

$$
\big(\Delta_a(x)-\epsilon_j a(x-\rho)^2\big)/a^p .
$$

Al reducir $\beta_j$ se puede hacer el máximo arbitrariamente grande. En un par maximizante $b,r$ usamos

$$
m=\Delta_b(r)/b^p,\quad t=(m b^p)^{-1},\quad H=1/b,\quad
R=\sqrt{Ht},\qquad d=R/t=\sqrt{m b^{p-1}}.
$$

Tenemos $m\to\infty$, $|r-\rho|\le d/\sqrt{\epsilon_j}$ y $d\le C\sqrt b$ por la cota cuadrática de presión. Reduciendo $\beta_j$ después de fijar $p_j,\epsilon_j$, podemos suponer que en $|h|\le j d/\sqrt{\epsilon_j}$ el resto de (Taylor) tiene módulo a lo sumo $(\epsilon_j/j^3)h^2$, pues $b$ tiende a cero al divergir el máximo. Por (Taylor) fuera de esa ventana y dentro de un entorno suficientemente pequeño, obtenemos para toda sucesión $z=r+O(d)$, poniendo $c_z=c_0+K(z-\rho)$,

$$
v(z+w)-v(z)-c_z w = \tfrac12 K w^2+o(w^2+d^2)
\qquad (w\to0,\ j\to\infty).                \tag{TayR}
$$

En efecto, dentro de la ventana ambos restos son $o(d^2)$, y cuando $z+w$ está fuera se cumple $|w|\gg d/\sqrt{\epsilon_j}$. En adelante se usa $c=c_r$ en todas las mallas. No se presupone que $c_z$ sea una subderivada.

Para $w$ en un entorno fijo de cero y $j$ grande se deduce la cota bilateral por $\kappa w^2-o(d^2)$ y $K_1 w^2+o(d^2)$, con $0<\kappa<K/2<K_1$. Esto resulta directamente de la prueba de (TayR) eligiendo el entorno según $\kappa,K_1$. Por dualidad se sigue, en una ventana fija alrededor de $c_0$,

$$
0\le v(z)-z x-g(x)\le C(x-c_z)^2+o(d^2).              \tag{DualR}
$$

En efecto los minimizadores en la dualidad para $g(x)$ están cerca de $\rho$ al acercarse $x$ a $c_0$, por unicidad en $c_0$ y coercividad uniforme. Basta maximizar $(x-c_z)w-\kappa w^2+o(d^2)$ en ese entorno.

La maximalidad implica para $z=r+O(d)$

$$
\Delta_a(z+w)\le C m a^p+2\epsilon_j a w^2
\quad (b\le a\le a_0,\ |w|\text{ pequeño}).       \tag{RecPolP}
$$

Se usó $\epsilon_j|z-\rho|^2\le (1+o(1))d^2$ y $d^2=m b^{p-1}$. Para $0<a<b$ vale el mismo enunciado cambiando $m a^p$ por $a d^2$, por convexidad en $a$. Las constantes en (TayR), (DualR) y (RecPolP) se pueden tomar uniformes en todo intervalo $|z-r|\le J_j d$ con $J_j\to\infty$ suficientemente despacio. Por ejemplo se impone $J_j\le\epsilon_j^{-1/2}$ y se aumenta el factor absoluto en (RecPolP). En las aplicaciones basta un $J_j$ que diverja arbitrariamente despacio.

### 6.2. Puentes en las pendientes recentradas

Para $u>0$ pongamos $B_u=(m u)^{1/p}$ y $W_u^*=\sqrt{uB_u}$. En particular $B_t=H$ y $W_t^*=R$. Para cada $C_2,C_3$ fijos y $1\le u\le C_2t$ afirmamos

$$
\left\|\big(u v(z)-z n-H^+(u,n)\big)^+\right\|_q
\le C_q B_u,\qquad |n-c_z u|\le C_3 W_u^*,  \tag{PteR}
$$

si $n/u$ está en la ventana interior de (DualR). Aquí $q$ es cualquier número fijo finito y las constantes pueden depender de $C_2,C_3$. Se trabaja con $z=r+O(d)$, uniformemente en el sentido anterior. La ventaja de la formulación es que $u d^2/B_u=(u/t)^{1-1/p}$ está acotado para todas las duraciones utilizadas.

Detallamos la adaptación de [F, sección 7, (IndC)]. Fijamos $Q>\max(12,q)$ y $\delta>0$ pequeño. Para alguna constante $A\ge1$ y $D_z(u,n)=(u v(z)-z n-H^+(u,n))^+$ se verifica

$$
\mathbb{P}\{D_z(u,n)>y A B_u\}\le y^{-Q}\quad (y\ge1),
\qquad |n-c_z u|\le\delta\sqrt{A}\, W_u^*.                \tag{IndR}
$$

Se mantienen las restricciones sobre $u,n/u$. El enunciado vale para cada $A$ fijo suficientemente grande y todo $j$ suficientemente avanzado según $A$. Así podemos asegurar que $\delta\sqrt A\ge C_3$. En efecto, en caso contrario habría una sucesión de fallos con $A\to\infty$. Elegimos la duración $u$ de fallo menor que $10/9$ del ínfimo de las duraciones de fallo para los datos fijados. Así (IndR) está disponible hasta $9u/10$. Con $B=A B_u$ se tiene $u\to\infty$ y $yB\le C\sqrt{u\log(e+u)}\le u^{3/5}$ eventualmente. Para esto usamos $D_z\le Cu$, (DualR) con costo a lo sumo $C\delta^2 B+o(B)$, y la cota puntual [C, (Pto)], exactamente como al comienzo de [F, (IndC)].

Trabajamos con $B_*$ entre $B$ e $yB$. Ponemos

$$
h=\sqrt{B_*/u},\qquad R_*=\sqrt{uB_*},\qquad
q'=\frac p{p-1},\quad \beta=2q',\qquad
U_*=(B_*/B_u)^{q'}\to\infty .
$$

Se tiene $h/d\to\infty$ y, uniformemente en compactos de $\eta$, por (TayR)

$$
\frac{v(z+\eta h)-v(z)-c_z\eta h}{h^2}
\longrightarrow \tfrac12 K\eta^2 .        \tag{LimR}
$$

En [F, (VenC)] se usa ahora el parámetro

$$
a=\gamma (h^2/m)^{1/(p-1)},\qquad aB_*=\gamma U_* .
$$

Para cada $\gamma>0$ fijo, $a/b=\gamma (h/d)^{2/(p-1)}\to\infty$ y $a\to0$. En una losa de duración $l\in[\sqrt u/4,u]$ y pendiente $z'$ con $l(z'-z)^2\le C B_*$ y $z'-z=o(1)$, (RecPolP) da

$$
l\Delta_a(z')\le C(\gamma^p+\epsilon_j\gamma)U_* .
$$

Al prolongar por una losa de duración $\theta l$ a un destino prefijado se usa (IndR) con $y=2$ en subintervalos de longitud $\xi\sqrt{A l B_l}$. El costo es a lo sumo

$$
2A B_{\theta l}+C(\theta+\xi) B_*+o(B_*),
$$

pues $l d^2=O(B_u)$ y (TayR) acota el cambio de pendiente. Se elige primero $\theta<1/2$ pequeño y después $\xi$ suficientemente pequeño para que los desplazamientos del conector sean admisibles. La desviación relativa por esa malla es $o(1)$ pues $A m^{1/p}\le C u^{1/2-1/p}\sqrt{\log(e+u)}$. Para un umbral inferior fijo $y_0>0$ se hace el costo menor que $y_0B_*/2$ y después se reduce $\gamma$. Como en [F, (VenC)] obtenemos para todo intervalo $I$ de longitud $R_*$ y todo $y_1\ge y_0$,

$$
\mathbb{P}\{\max_{x\in I}(W_l^x(z')-l v(z'))>y_1 B_*\}
\le C\big(1+\sqrt{B_*/B}\,(u/l)^{1-1/\beta}\big)e^{-c_1 y_1 U_*}.
\tag{VenR}
$$

La parte de tubos de [F, sección 7] utiliza (VenR) y la tangencia de la forma límite. Precisamos por qué conserva sus constantes. Para una duración $S$ comparable con $u$, pendiente $z+\eta h$ y velocidad $c_z+K\eta h$, en el nivel diádico $l$ se toman los umbrales $\zeta_0 R_*2^{-l/4}$ y las inclinaciones $\lambda h 2^{l/3}$ de [F, (TanC)] hasta duraciones de orden $\sqrt u$. En los niveles fijos vale (TanC) por (LimR) eligiendo $\lambda$ pequeño. En los niveles grandes, para justificar la cota de secantes, con $F(w)=v(z+w)-v(z)-c_z w$ se tiene $|F(w)|\le C w^2+o(d^2)$. Por convexidad, comparando con los extremos del intervalo de radio $2(|\eta|h+\lambda h2^{l/3}+h)$, las derivadas laterales en el intervalo interior tienen módulo a lo sumo $C_\eta(h+\lambda h2^{l/3})$. El cociente del costo de centrado por la penalización de desplazamiento es así a lo sumo $C_\eta\zeta_0^{-1}(2^{-3l/4}+\lambda 2^{-5l/12})$. Además $\lambda h2^{l/3}=o(1)$ por $B_*\le u^{3/5}$. El argumento de las tres losas en [F] sólo requiere ahora (VenR) y da la misma serie de errores

$$
C\sum_{l\ge0}2^{2l}(1+\sqrt{B_*/B})
\exp\{-c_2 2^{l/12}U_*\}\le C'e^{-c_3 U_*}.
$$

En particular se confinan los trayectos de déficit menor que una constante pequeña por $B_*$ en un tubo de radio relativo arbitrario. La prueba de existencia en un tubo de [F, sección 7] se aplica sin modificación al utilizar (LimR) y (VenR). En concreto, se usan [F, (BloPu)] a parámetro $D/B_*$ y pendientes de comparación $z+\eta h\pm\lambda h$, y se fija $D$ grande para reducir la contribución de los bloques exteriores. La integral de (VenR) a ese parámetro hace despreciable la parte del peso por encima de uno. Así en cada tubo hay, con probabilidad al menos $1/5$, un candidato de déficit menor que cualquier múltiplo positivo fijo de $B_*$. Esta aplicación de (BloPu) sólo usa que el exceso de presión es no negativo, incluso si $D/B_*<b$.

Para $y$ acotado, usamos $B_*=B$ y las dos velocidades $c_z\pm4\delta h$ con $\eta=\pm4\delta/K$ en las dos losas principales de [F, prueba de (IndC)]. Las duraciones se eligen allí para absorber exactamente $n-c_z u$, dejando tres puentes de duración $\theta u$ a velocidad nominal $c_z$. Por independencia de tantos tubos estrechos como se desee se tienen ambos trayectos principales con probabilidad tendiente a uno. La pérdida al volver a $z$ es $O(\delta^2 B)+o(B)$ si el radio de la ventana de tubos es a lo sumo $\delta R_*$, por (LimR). Se fija $\delta$ pequeña y después se reduce ese radio para que los puentes entren en (IndR). Cuestan a lo sumo $B/6$ cada uno salvo probabilidad total a lo sumo $3(6\theta^{1/p})^Q+o(1)$. Al reducir $\theta$ esto contradice el fallo supuesto.

Para $y\to\infty$ usamos $B_*=yB$. En la losa central de duración $4u/5$ el fallo simultáneo en dos tubos independientes de velocidad $c_z$ con extremos prescritos cuesta a lo sumo

$$
(C y^{-Q}+C e^{-c_4 u}+C e^{-c_4 U_*})^2=o(y^{-Q})
$$

por (IndR) a ese horizonte y el confinamiento. Para cada uno de los dos puentes de duración $u/10$, subdividimos como en [F] en $m'=\lceil\gamma_0 y^{q'}\rceil$ partes. La constante $\gamma_0>0$ se toma pequeña y después se elige pequeño el radio relativo de la ventana de tubos. Las desviaciones por parte entran en (IndR) por $q'/\beta=1/2$, con $m'=O(u^{2/5})$. Al truncar los déficits normalizados de las partes en $(m')^{9/10}$ el error es $O((m')^{1-9Q/10})=o(y^{-Q})$ porque $q'\ge3/2$ y $Q>12$. La misma cota de Bernstein para la suma de variables independientes truncadas de [F] da costo total a lo sumo $C(m')^{1/q'}B\le yB/4$ por puente, salvo probabilidad $o(y^{-Q})$. El factor $m^{1/p}$ de nuestras unidades aparece a ambos lados y se cancela. La contradicción prueba (IndR), que se integra para obtener (PteR). Para el caso de presión ya acotada en (PolP), el aumento de la potencia de [F, (PuC)] a cualquier $Q>12$ sigue del mismo cálculo de truncación con $m=1$ y la última subdivisión de esa prueba.

### 6.3. Ventanas y tubos con dirección aproximada

Para $u\le C_2t$, $u\to\infty$, $B_u/u\to0$ y $|\xi|\le C_4\sqrt{B_u/u}$, en un intervalo $I$ de diámetro a lo sumo $C_4 W_u^*$ se tiene

$$
\mathbb{E}\exp\!\left\{\frac1{B_u}\max_{x\in I}
[W_u^x(z+\xi)-u(v(z)+c_z\xi)]\right\}\le C.              \tag{WinP}
$$

También se admite un múltiplo positivo fijo de $1/B_u$ en la exponencial. Se prolonga al ganador durante $u$ hacia un sitio prefijado en la dirección $c_z$, con probabilidad al menos $1/2$ de pagar a lo sumo $C B_u$ por (PteR), pues $|\xi|W_u^*=O(B_u)$. En el extremo prolongado se usa (TayR) y (RecPolP), con $u m B_u^{-p}=1$ y $u d^2\le C B_u$. Esto prueba (WinP). Para $s=t/L$, $L$ fijo, $B_s/(H/\sqrt L)\to1$. Las pruebas de (Todos) y (SupTodos) siguen válidas. Para los centros de velocidad $v_*=(x_0-i_0)/s$ usamos $z=r+(v_*-c)/K$ de modo que $c_z=v_*$. El minorante respecto del centrado lineal resulta de (PteR) en el árbol, ya que para cada arista $|n-c_z u|\le C W_u^*$ y $B_u/B_s=(u/s)^{1/p}\le(u/s)^{1/3}$. El mayorante usa (WinP) y (DualR) con error adicional $o(s d^2)=o(B_s)$ a $L$ fijo. Esto da también (LinV), usando la dirección $c_z$ en vez de $v'(z)$.

Para reemplazar [F, (TubPu)] mostramos que, para cada extremo determinista y pendiente $z$ anterior, todos los óptimos lineales permanecen a distancia a lo sumo $D W_s^*$ de la recta con velocidad $c_z$, salvo probabilidad de límite superior $C_qD^{-q}$. Aquí $D\ge1$ es fijo y las constantes son independientes de $L\ge1$. En el nivel $l$ de duración $u=s2^{-l}$ tomamos

$$
d_l=D W_s^*2^{-l/8},\qquad a_l=\sqrt{B_u/u},
\qquad a_l d_l\ge D B_s 2^{l/8}.
$$

Llegamos hasta la primera duración $u\le s^{3/5}$. Se tiene $B_u/u=o(1)$ en todo el rango. En efecto $m\le C b^{2-p}$, $s\gtrsim_L b^{-2}$ y $(B_u/u)^p=m/u^{p-1}=O_L(b^{(p+4)/5})$. En la primera celda con fallo de desplazamiento, el extremo derecho está en una ventana de radio $C D W_s^*$ por el argumento binario de [F, (FuPu)]. El premio centrado se acota por tres premios lineales en las losas anterior, central y posterior, con penalización $-a_l|e|$ en la central para el exceso de desplazamiento $e$. En esta losa usamos (WinP) con $\xi=\pm a_l$ y en las otras con $\xi=0$, omitiendo las duraciones nulas. Para cada una de duración $u'\ge u$ basta un umbral $a_l d_l/8$ y, en la primera, se permite sumar $a_l/4$ por unidad de distancia a la ventana. Esa suma adicional no excede $a_l|e|/4$. El número de ventanas interiores de longitud $W_{u'}^*$ es $O(1+D2^l)$ y en las exteriores el incremento del exponente por ventana es al menos $a_l W_{u'}^*/(4B_{u'})\ge1/4$. El error queda acotado por

$$
C\sum_{l\ge0}2^l(1+D2^l)e^{-c_5 D2^{l/8}}\le C'e^{-c_6 D}.
$$

En esas condiciones un fallo obligaría a un déficit de al menos $D B_s/4$, cuya probabilidad se acota por $C_q D^{-q}$ según (PteR) en el desplazamiento central y el cono de acceso. La interpolación entre nodos usa monotonía y $s^{3/5}=o(W_s^*)$, pues $W_s^*\ge s^{2/3}$ para $p\le3$. Un cambio absoluto en $D$ da el aserto.

### 6.4. Cierre de la contradicción puntual

Comprobamos los usos restantes de la curvatura uniforme en la prueba por losas. En todas las estimaciones $L$ se mantiene fijo durante el límite en la sucesión.

**Variación de la trayectoria.** En (ParMalla) usamos el corte $T_s=J_j d\,s/R_s$ donde $j$ es el índice de sucesión y $J_j\to\infty$ se elige como en (RecPolP), con $\epsilon_j J_j^2$ acotado. Este corte tiende a infinito porque $R_s/s=L^{1/4}d$. La inclinación auxiliar $z$ está en $|z-r|\le J_j d$. Por (TayR) el costo de centrarla es a lo sumo $K_1 s|z-r|^2+o(s d^2)$, con el último término $o(H_s)$ para $L$ fijo. La cota (WinP) en esa pendiente con $\xi=0$ proporciona el momento del máximo de salida. El resto de (ParMalla) no cambia. El déficit del ganador respecto de la forma lineal se controla por (PteR) con redondeo. Queda probada (VarMalla) para $W_t^x(r)$ libre, el caso utilizado en (Sel). Para un origen prescrito a distancia $O(R)$ también se puede recentrar a la velocidad correspondiente y usar (TayR) para el costo adicional.

**Regularidad y celdas.** Para (Mod) se usa (LinV) ya obtenida. En (Lej) y (CerM) las inclinaciones son múltiplos fijos de $d$ a $L,\delta$ fijos, por lo que (TayR) da las cotas requeridas, con cualquier constante inferior estrictamente menor que $K/2$ y superior estrictamente mayor. El error $o(d^2)$ se absorbe antes de hacer $\delta\downarrow0$. La comparación por intercambio de los dos extremos y la reflexión no dependen de derivadas. En (LocBl) elegimos $z$ con $c_z=v_*$ y las direcciones auxiliares $c_{z\pm A R_s/s}=v_*\pm K A R_s/s$. La cota de tubo recién probada sustituye a [F, (TubPu)] en estas dos pendientes y en (Caja). Así se obtiene (LocBl) con las mismas uniformidades. Las estimaciones (Mar), (Sel), el procedimiento de codificación, el remuestreo y la prueba de (Cero) sólo usan los controles de bloques ya verificados.

**Fluctuación positiva.** Para obtener (Exc) se conserva el argumento de composición de bloques. A duración $A t$ con $A\ge1$ fijo y en $z=r,r\pm d$ prolongamos por tiempo $t$ en la dirección $c_z$. El costo es $O(H)$ con probabilidad al menos $1/2$ por (PteR) a tiempo $t$, con constantes independientes de $A$. Por (RecPolP), $(A+1)t\Delta_{2b}(z)\le C(A+1)$. Para los bloques lejanos el costo al volver a $r$ se acota por (TayR) con $w=\pm d$. Así las cotas sobre $\mathbb{E} Z_j^2$ y $\mathbb{E} Z_j$ en la prueba de (Exc) se mantienen. Tras elegir $A$ grande, en la última prolongación de duración $\epsilon t$ se subdivide la ventana en tramos de longitud a lo sumo $\lceil\epsilon R\rceil$, de modo que sus desplazamientos estén en el rango de (PteR) con $C_3$ absoluto. El costo es $O(\epsilon^{1/p} H)$ con probabilidad al menos $1/2$, pues $B_{\epsilon t}=\epsilon^{1/p}H$. La parte negativa a horizonte $\tau t$ se controla por (PteR) con $C_2=\tau$. Esto prueba (Exc). Todos los argumentos de (Cero) funcionan a ese múltiplo fijo del tiempo, pues a $L$ fijo se tiene $B_{\tau t/L}/(H\sqrt{\tau/L})\to1$ y se usan las unidades $\sqrt\tau H,\tau^{3/4}R$ ya especificadas. El factor $\tau$ sólo cambia las constantes de los controles de losas. Se contradice así (Exc). Queda probado (PolP).

**Versión puntual de (IntP).** También (IntP) vale bajo (Taylor) en la pendiente elegida, con $p$ de (PolP). En la verificación de [F, (VInf)] ahora se prolonga el ganador en la dirección $c_0$, incluso para $r'=\rho\pm a$. En la pendiente central, la cota [F, (PuC)] con (PolP) da acceso con costo $O(B)$ con probabilidad al menos $1/2$ para las desviaciones de desplazamiento de hasta $2R+2$, aumentando la constante en el umbral de (PuC). Al cambiar a $r'$ se pierde a lo sumo $C(ta^2+aR+a)=O(B)$. El momento del extremo prolongado queda acotado por (PolP) con $\epsilon=1$, pues $t B^{-p}=t a^2/B=1$. El resto de (IntP) sólo usa el contacto bilateral en $\rho$.

**Traducción a la velocidad.** Equivalentemente, si $0<c_0<1$ y la forma de la semilla admite en $c_0$ un desarrollo de segundo orden con derivada $-\rho$ y segunda derivada $-\gamma<0$, entonces (Taylor) vale con $K=1/\gamma$. En efecto por dualidad todo maximizador de $g(x)+\rho x$ coincide con $c_0$, pues un segundo maximizador daría un segmento afín adyacente. Para $\rho+h$ los maximizadores están cerca de $c_0$ y, comparando con $c_0$, a distancia $O(|h|)$ por el desarrollo de $g$. Maximizar $h(x-c_0)-\gamma(x-c_0)^2/2+o(h^2)$ da el valor $h^2/(2\gamma)+o(h^2)$. Así la hipótesis puntual se puede formular enteramente en la dirección física de interés.

## 7. Para dos réplicas basta una longitud por escala

Usamos (CU) en un intervalo abierto de pendientes. Fijamos $2\le p\le3$ y $\alpha=2/(p+1)$. Denotamos por $S'_n$ una copia independiente de $S_n$ en el mismo equilibrio. En cada compacto interior se puede fijar un $\delta_*>0$ pequeño, independiente de la razón $B_0>1$ que aparece a continuación. Para concluir $\Delta_b(r)\le C b^p$ localmente en el interior de ese compacto basta que existan $B_0,D<\infty$ tales que, para toda pendiente $r$ del compacto y todo diádico $N$ suficientemente grande con umbral uniforme, haya al menos un $n\in[N,B_0 N]$ con

$$
\mathbb{P}\{|S_n-S'_n|>D n^\alpha\}\le\delta_* .                \tag{Una}
$$

Se puede pedir en su lugar $\mu_r\{|S_n-a_{r,n}|>D n^\alpha\}\le\delta_*$ para algún centro real arbitrario. Las dos versiones son necesarias, admitiendo aumentar $D$, por [F, (EspP)]. Para $p=3$ son por tanto equivalentes a (BEu) al formular las condiciones en cada compacto interior. En [F, (RepQ)] hacía falta una fracción positiva de las longitudes de la corona.

**El enunciado a la escala de una violación.** Tomemos una sucesión de récords de [F, (Esc)] para un presunto fallo de la cota de presión. Usamos sus parámetros $b,r,m,t,H,R,c$, con $m=\Delta_b(r)/b^p\to\infty$, $t=1/\Delta_b(r)$, $H=1/b$ y $R=\sqrt{Ht}$. Mostraremos que existen $A,d>0$ fijos tales que, para todo índice suficientemente avanzado,

$$
\boxed{\displaystyle
\inf_{n\ge A R}\ \inf_{a\in\mathbb{R}}
\mu_r\{|S_n-a|>d H\}\ge d .}                          \tag{Anti}
$$

En particular se puede promediar con $a=S'_n$. La cota es simultánea en las longitudes y no exige un límite superior para $n$. El radio $d H$ sí queda fijado por el récord.

### 7.1. Del tubo a dos extremos prescritos

Por la primera parte de la demostración de [F, (UniQ)], anterior al uso de ningún cuantil, hay $\tau,z,\pi>0$ y $D_0\ge1$ fijos tales que en una losa de duración $s=\tau t$, con probabilidad al menos $\pi$, existe una trayectoria que termina en $x=\lfloor cs\rfloor$, se mantiene en el tubo de radio $D_0R$ alrededor de la recta de velocidad $c$ que acaba en $x$ y tiene premio inclinado por $r$ mayor que $s v(r)+zH$. En ese evento elegimos una trayectoria usando sólo los relojes del tubo. Su origen $i$ satisface $|i|\le D_0R+1$.

Anteponemos una losa de duración $w=\epsilon t$ con $\epsilon>0$ pequeño fijo. Partimos los posibles orígenes en intervalos deterministas de longitud a lo sumo $1+\epsilon^{2/3}R$. En algún intervalo de centro entero $i_*$ la probabilidad del éxito con origen allí es al menos $\pi_\epsilon>0$, uniforme en la sucesión, aunque el intervalo elegido puede depender de sus parámetros deterministas. Sea

$$
a_*=i_*-\lfloor cw\rfloor,\qquad
U=s+w,\qquad n_*=x-a_* .
$$

En la losa antepuesta queremos conectar $a_*$ con el origen ganador $i$. Condicionalmente a todos los relojes de la segunda losa, para cada uno de esos $i$, el déficit positivo del conector respecto de la tangente en $c$ tiene primera media a lo sumo

$$
C\epsilon^{1/3}H+
C\frac{(2+\epsilon^{2/3}R)^2}{\epsilon t}
\le C'\epsilon^{1/3}H .
$$

Se usa [F, (Pu), (ParPu)] con el convenio de sustituir por cero la altura sin acceso. Para tiempos $w\le t$ el múltiplo de $m b^{p-3}$ en [F, (SupPu)] se fija independiente de $\epsilon$, reduciendo el parámetro mínimo por un factor fijo como en [F, (Esc)]. El margen basta para cada $\epsilon$ fijo. La probabilidad de falta de acceso es exponencialmente pequeña en $w$.

Fijamos $\epsilon$ de manera que el conector cueste a lo sumo $zH/2$ con probabilidad condicional al menos $1-\gamma$, donde $\gamma>0$ se especifica abajo. Es importante que no se precise independencia de los conectores correspondientes a distintos tubos.

### 7.2. Cancelación de un centro arbitrario

Sea $n\ge A R$ con $A=4D_0+10$. Trasladamos toda la construcción por $j n$ para $0\le j<l$. Las $l$ pruebas en la segunda losa, incluyendo la condición sobre el origen, son independientes por disjunción de los tubos. En caso de que haya al menos un éxito, elegimos el primero según esos relojes y pedimos sólo su conector en la losa antepuesta. Así, salvo probabilidad a lo sumo

$$
(1-\pi_\epsilon)^l+\gamma ,
$$

para algún $0\le j<l$ el premio entre $a_*+jn$ y $x+jn$, inclinado por $r$ y centrado por $U v(r)$, supera $zH/2$.

Iniciamos en tiempo cero un perfil de equilibrio de ley $\mu_r$ independiente de ambas losas y definimos

$$
Y_j=h_{x+jn}(U)-h_{a_*+jn}(0)+r n_*-U v(r).
$$

Estos observables tienen media cero. Por comparación con el puente directo, para cualquier suceso $E$,

$$
\mathbb{E}[(Y_0/H)^-{\bf1}_E]\le C_1\sqrt{\mathbb{P}(E)}+o(1).             \tag{NegUna}
$$

En efecto $|n_*-cU|\le (D_0+3)R$, $U/t\in[\tau,\tau+1]$. Se aplican [F, (Pu), (ParPu)] a exponente dos, con la excepción de acceso tratada por el camino vertical y el primer momento del equilibrio como en [F, (NegQ)]. La constante $C_1$ es independiente de $\epsilon,l,n$ y del centro $i_*$. Por eso podemos elegir primero $\gamma$, luego $\epsilon$ y por último $l$.

Si $a$ es un real arbitrario, supongamos que están a distancia a lo sumo $hH$ de $a$ todas las $2(l-1)$ sumas de longitud $n$ entre anclas sucesivas, tanto en el perfil inicial como en el final. Entonces $|Y_j-Y_0|\le 2lh H$ para todo $j$, pues en cada diferencia $Y_{j+1}-Y_j$ aparecen dos sumas de longitud $n$ con signos opuestos. El centro $a$ se cancela exactamente. Tomando $h=z/(8l)$,

$$
q_*:=\mathbb{P}\{Y_0\le zH/4\}\le
(1-\pi_\epsilon)^l+\gamma+2l\,\mu_r\{|S_n-a|>hH\}.
$$

Por media cero y (NegUna), $(z/4)(1-q_*)\le C_1\sqrt{q_*}+o(1)$, de donde $q_*\ge q_0>0$ uniformemente. Fijamos $\gamma<q_0/4$ y elegimos $\epsilon$ como arriba. Con $l$ grande tal que $(1-\pi_\epsilon)^l<q_0/4$ queda probado (Anti) tomando $d\le\min(h,q_0/(4l))$. No se ha condicionado la ley del perfil final a ningún éxito de los tubos.

Tomando ahora el primer diádico $N\ge A R$, para $n\in[N,B_0N]$ se tiene

$$
\frac{n^\alpha}{H}\le(2AB_0)^\alpha m^{-1/(p+1)}\to0.
$$

Con $\delta_*<d$ se contradice (Una). Lo mismo prueba la versión con centros deterministas.

### 7.3. Longitudes espaciadas y pendientes no uniformes

La prueba sólo requiere que al primer diádico $N\ge A R$ le corresponda algún $n\ge N$ con radio de concentración a lo sumo $D N^\alpha$. Por tanto, si hay una sucesión de longitudes $n_j$ con un cuantil de radio $D n_j^\beta$ y saltos $n_{j+1}\le C n_j^\theta$, $\theta\ge1$, basta que $\theta\beta\le2/(p+1)$. Aquí $D,C$ y el umbral son uniformes, y las sucesiones pueden depender de la pendiente siempre que se pueda tomar su primer término uniformemente acotado. En particular, con $\beta=1/2$ y $1\le\theta\le4/3$ se obtiene

$$
\Delta_b(r)\le C' b^{4/\theta-1}.             \tag{Salto}
$$

Para saltos de razón acotada se recupera la cota cúbica.

La extensión a puntos de densidad [F, (Den)] se mantiene con (Una) en vez de (UniQ). En su prueba se escoge una pendiente buena $r_*$ con $|r_*-r|=o(R/t)$ y se usan [F, (PuR)] y la versión con resto de sus tubos. El gasto adicional en la losa antepuesta es a lo sumo $C(2+\epsilon^{2/3}R)^2/(\epsilon t)$ y en el puente directo es $O(H)$, uniformemente en $l,n$. El cambio del centrado inclinado entre las dos pendientes, en los extremos prescritos, es

$$
\big|(r_*-r)n_*-U(v(r_*)-v(r))\big|
\le C R|r_*-r|+CU |r_*-r|^2=o(H).
$$

La longitud $n$ de traslación no aparece aquí. En ambas capas se toman sumas en la misma pendiente $r_*$, con idéntica cancelación del centro. Así se obtiene (Anti) en la pendiente buena, reduciendo $z$ en un factor fijo. Por descomposición en conjuntos de constantes comunes, si el criterio vale sólo punto a punto en un conjunto medible, se obtiene [F, (PotE)] para casi toda pendiente de ese conjunto. Para $p=3$ se deduce (BE) en esas pendientes.

### 7.4. Una sola frecuencia en lugar de dos réplicas

La cancelación de los dos centros también funciona en el círculo. Con $\varphi_{r,n}(\lambda)=\mathbb{E}_{\mu_r}e^{\mathrm{i}\lambda S_n}$, fijemos $B_1>1$. Existe $\delta_{B_1}>0$ pequeño tal que para concluir $\Delta_b(r)=O(b^p)$ es suficiente la condición siguiente. Para algún $c_1>0$ y todo diádico $N$ suficientemente grande, uniformemente en las pendientes del compacto, existen $n\ge N$ y $\lambda$ tales que

$$
c_1 N^{-\alpha}\le|\lambda|\le B_1 c_1 N^{-\alpha},
\qquad |\varphi_{r,n}(\lambda)|\ge1-\delta_{B_1}.   \tag{UnF}
$$

En particular para $p=3$ alcanza un $n\in[N,2N)$ con $|\varphi_{r,n}(c_1/\sqrt n)|$ suficientemente próximo a uno. Si se permite escoger $c_1>0$, estas condiciones son también necesarias por [F, (EspP)] y $1-\cos x\le x^2/2$, que dan

$$
1-|\varphi_{r,n}(\lambda)|
\le \lambda^2\operatorname{Var}_{\mu_r}(S_n)/2
\le C\lambda^2 n^{2\alpha}.
$$

La suficiencia no usa ningún momento de orden superior de $S_n$.

En efecto, volvamos a la prueba de (Anti), con $l,z,q_0$ ya fijados. Por (NegUna) y la media cero, $\mathbb{E} |Y_j|\le C H$ uniformemente. Fijemos $K$ tan grande que $\max_{j<l}|Y_j|\le K H$ salvo probabilidad menor que $q_0/8$. Fijemos $0<\theta<1$ de modo que $2K\,2^\alpha B_1\theta<\pi$. Tomemos el mayor diádico $N\le(c_1 H/\theta)^{1/\alpha}$. Entonces $N/R\to\infty$ por [F, (Esc)] y la frecuencia de (UnF) cumple

$$
\theta\le |\lambda| H\le 2^\alpha B_1\theta .
$$

Sea $\zeta$ el número de módulo uno con la fase de $\varphi_{r,n}(\lambda)$. Para cada una de las $2(l-1)$ sumas $S$ de la prueba de (Anti),

$$
\mathbb{E} |e^{\mathrm{i}\lambda S}-\zeta|^2
=2(1-|\varphi_{r,n}(\lambda)|).
$$

Por una unión, salvo probabilidad a lo sumo $4l\delta_{B_1}/a^2$, cada distancia es a lo sumo $a$. Multiplicando los factores de módulo uno, las fases comunes se cancelan y $|e^{\mathrm{i}\lambda(Y_j-Y_0)}-1|\le 2la$ para todo $j<l$. Cuando los $|Y_j|$ no superan $K H$, tenemos $|\lambda(Y_j-Y_0)|<\pi$, de modo que

$$
|Y_j-Y_0|\le\pi la/|\lambda|
\le (\pi la/\theta)H .
$$

Se elige primero $a$ para que $\pi la/\theta<z/4$ y después $\delta_{B_1}$ para que $4l\delta_{B_1}/a^2<q_0/8$. Sumando las probabilidades de fallo del tubo y del conector se obtiene $q_*<q_0$, la contradicción buscada.

Éste es un uso del control de las corrientes ancladas. En general, conocer el módulo de una función característica a una sola frecuencia no distingue valores separados por múltiplos de su período. Aquí el período se ajusta a una cota de primera media de las $Y_j$, aunque la longitud espacial $n$ sea mucho mayor que la escala transversal del récord.

### 7.5. Puntos de densidad con desarrollo de segundo orden puntual

La extensión de (Una) a puntos de densidad requiere sólo (Taylor) en el punto elegido, sin (CU). Más precisamente, para $2<p\le3$ sea $\rho$ un punto de densidad de un conjunto medible $E$ de pendientes donde existen los equilibrios y se cumple (Una) con $D,B_0$ y umbral comunes, para $\delta_*$ suficientemente pequeño según los datos de (Taylor). Entonces en $\rho$ vale [F, (PotE)] con ese $p$ y en particular [F, (EspP)]. El mismo enunciado sirve con centros arbitrarios o con (UnF), ajustando en este último caso el umbral de fase. En particular, si en un conjunto medible de pendientes con (Taylor) hay ajuste puntual de $(S_n-rn)/\sqrt n$, se obtienen (BE) y [F, (PotE)] con $p=3$ casi en todas partes de ese conjunto. Con [F, (IB)] y $\chi>0$ allí se siguen además [F, (PromE), (AE), (MDE)] casi en todas partes de él.

Para verificarlo, si falla [F, (PotE)], usamos la selección de (PolP) con $p$ fijo y $\epsilon_j\downarrow0$, escribiendo $d_j=R/t$. Al elegir $\beta_j$ podemos exigir además que haya $r_*\in E$ con $|r_*-r|\le d_j/j$. De hecho para cada $j$ fijo el complemento de $E$ en el intervalo de radio $2d_j/\sqrt{\epsilon_j}$ alrededor de $\rho$ tiene longitud $o_j(d_j)$ cuando $b\to0$. Las pruebas de (PteR) y (WinP), la cota de tubo a tiempo $\tau t$ y la prueba de (Exc) con (RecPolP) valen sin cambio para $p$ fijo hasta tres. Todas ellas usan $3/2\le p/(p-1)\le2$, $B_{\epsilon t}/H=\epsilon^{1/p}\le\epsilon^{1/3}$ y $m\le C b^{2-p}$. La sustitución de $B_{t/L}/H$ por $L^{-1/2}$ sólo se hacía en argumentos posteriores por losas, que aquí no intervienen.

En el argumento de (Anti) se parte de (Exc) con la trayectoria confinada y se usa $c=c_r$ de (TayR). Para la primera conexión de duración $\epsilon t$ tomamos intervalos de longitud $1+\epsilon R$, dentro del rango de (PteR) con constante absoluta pues $W_{\epsilon t}^*=\epsilon^{(p+1)/(2p)}R$. Su costo medio positivo con la convención de acceso es $O(\epsilon^{1/p}H)$. Para el puente directo de duración $U$ se usa (PteR) con $q=2$. Se centra el equilibrio en $r_*$ y se aplica (TayR) en $r$, con lo que

$$
\left|(r_*-r)n_*-U(v(r_*)-v(r))\right|
\le C R |r_*-r|+C U |r_*-r|^2+o(Ud_j^2)=o(H).
$$

Esto conserva (NegUna) y una ganancia fija en los tubos. La excepción de acceso se trata como allí. Los primeros momentos de los gradientes están uniformemente acotados por el orden con dos pendientes de $E$ a ambos lados de $\rho$. Queda la misma contradicción con (Una) o (UnF). Para la afirmación casi en todas partes se descompone el conjunto en subconjuntos medibles con constantes y umbral comunes, como en [F, (Den)]. Basta tomar una intersección numerable de conjuntos de medida plena relativa, uno para cada nivel de error $1/k$, de modo que en cada punto superviviente se pueda escoger $k$ suficientemente grande según (Taylor) en ese punto.

## 8. Ajuste en una sola pendiente

Suponemos (Taylor) en $\rho$, fijamos $2<p\le3$ y escribimos $\alpha=2/(p+1)$. Veremos que basta

$$
\left\{(S_n-\rho n)/n^\alpha:n\ge1\right\}
\quad\text{ajustada bajo }\mu_\rho            \tag{AjSolo}
$$

para obtener [F, (PotE)] con ese $p$ en $\rho$. Se usa aquí ajuste a todo nivel de probabilidad. No se suponen cuantiles en ninguna otra pendiente.

### 8.1. Selección con penalización fija

Si falla [F, (PotE)] repetimos la selección de (PolP) con $p$ fijo. Esta vez fijamos una $\epsilon>0$ suficientemente pequeña en vez de hacerla bajar a cero. Obtenemos $m\to\infty$, $|r-\rho|\le Dd$ con $d=R/t$ y $D=\epsilon^{-1/2}$ fijo, y

$$
\Delta_a(\rho+w)\le m a^p+\epsilon a w^2\quad (b\le a\le a_0),
\qquad
\Delta_a(\rho+w)\le a d^2+\epsilon a w^2\quad (0<a<b)
$$

para $|w|$ pequeño. Se dispone de (PteR) en $z=\rho$, $c_z=c_0$, $C_2=1$, $C_3=1000$, $q=5000$, con constante fija. Para justificar esta elección supongamos que no hubiese constantes válidas para toda $\epsilon$ suficientemente pequeña a partir de un índice que puede depender de $\epsilon$. Podríamos elegir fallos con constantes tendiendo a infinito y $\epsilon_j\downarrow0$, haciendo el índice suficientemente grande en cada una de las sucesiones. Esto contradice exactamente la prueba de (PteR). En esa prueba con $z=\rho$ se usa (Taylor) directamente en vez de (TayR) y la cota de presión recién escrita en vez de (RecPolP). No hace falta aproximar la tangente en $r$.

Medimos duración en unidades de $t$, distancia en unidades de $R$ respecto del movimiento a velocidad $c_0$, y premio en unidades de $H$ tras sumar $\rho$ por el desplazamiento físico y restar $v(\rho)$ por el tiempo físico. Para duración $s>0$ escribimos

$$
B(s)=s^{1/p},\qquad w(s)=s^{(1+1/p)/2}.
$$

Un bloque a esta escala tiene ancho $w(s)R$. Para cualquier cota fija $T_0$ de las duraciones, usamos los siguientes controles. Los límites se toman primero en el índice del récord para cada $0<s\le T_0$ y para los parámetros espaciales fijos. Las constantes son uniformes en $s$ y pueden depender de $T_0$.

1. En dos bloques con centros de desplazamiento relativo a lo sumo $Jw(s)$, la parte negativa del menor premio tiene norma $L^{1000}$ de límite superior a lo sumo

$$
C(1+J^2) B(s).                        \tag{MinSolo}
$$

El acceso simultáneo falla con probabilidad tendiente a cero y en la norma se sustituye la altura inaccesible por cero antes de centrar. Para $J\le2$ se usa el árbol de (Todos) directamente en $\rho$ con (PteR). La suma de normas converge por $B(2^{-l}s)=2^{-l/p}B(s)$, con holgura para la unión a cada nivel, y los niveles finales usan el mismo argumento de acceso. En efecto en todo el árbol se usa la velocidad $c_0$ y la menor duración es al menos de orden $\sqrt{st}$. La arista de nivel $l$ tiene desviación a lo sumo $C2^{-l}w(s)R$, admisible por (PteR) ya que $2^{-l}\le 2^{-l(1+1/p)/4}$. Para la raíz basta $C_3=1000$. El acceso se controla por el mismo cono de Poisson. Para $J$ general dividimos en $M=\lceil C_{T_0}(1+J)^{2p/(p-1)}\rceil$ duraciones iguales con centros interpolados linealmente. Así se entra en el caso anterior, pues $Jw(s)/M\le w(s/M)$. Subdividimos los bloques extremos en bloques de ancho $w(s/M)$, uniendo cada pareja por sus propios centros interpolados. La suma de los costos medios se acota por $C M B(s/M)\le C'(1+J^2)B(s)$. Para cada pareja los costos de las partes son independientes. La norma de orden $2000$ de la suma centrada es a lo sumo $C\sqrt M B(s/M)$, por expansión de la potencia par, pues cada índice aparece al menos dos veces. Hay $O(M^2)$ parejas y el costo de la unión en esta norma es $O(M^{2/2000})$. Esto prueba (MinSolo), con margen para emplear orden $2000$ en el árbol. Para $s>1$ se subdivide siempre hasta duraciones menores que uno.

2. Para $\lambda$ real fijo, $\xi=\lambda d\, w(s)/s$, en una ventana de salida $I$ de un bloque

$$
\limsup\log\mathbb{E}\exp\!\left\{
\max_{x\in I}\frac{W_{st}^x(\rho+\xi)-st(v(\rho)+c_0\xi)}
{H B(s)}\right\}
\le C(1+\lambda^2).                        \tag{VenSolo}
$$

También vale con un factor positivo fijo en el exponente cambiando $C$. Se prolonga durante $st$ hacia un punto fijo a velocidad nominal $c_0$, pagando $C(1+|\lambda|)B(s)$ en las unidades elegidas con probabilidad al menos $1/2$ por (MinSolo). Se usa (Taylor) y la cota de presión, pues $st\,m/(HB(s))^p=1$ y $st\,d^2/(H B(s))=s^{1-1/p}$. En particular, en dos bloques de diferencia nominal $Jw(s)$, el premio máximo tiene cota superior $B(s)(C-c_1 J^2+y)$ salvo probabilidad de límite superior $C e^{-y}$, usando $\lambda$ de signo apropiado y módulo un múltiplo pequeño de $|J|$. Para desplazamientos arbitrariamente lejanos basta usar los dos signos de un único módulo fijo. Se obtiene una penalización lineal simultánea en el desplazamiento sin tener que sumar sobre las posibles entradas.

Estas estimaciones bastan para (Exc) a pendiente $r$. En la prolongación de tiempo $t$ de su prueba para $r,r\pm d$ usamos dirección $c_0$ y costo $O_D(H)$, y en el extremo prolongado el logaritmo del momento es $O_D(A+1)$. Para los bloques lejanos usamos $c_0$ y (Taylor) con $|r-\rho|\le Dd$. En la prolongación corta de duración $\eta t$ y ventanas de ancho $\eta R$ se paga $O_D(\eta^{1/p}H)$ por (MinSolo). La parte negativa a horizonte fijo se controla del mismo modo. Resulta así un $\tau$ fijo con (Exc).

### 8.2. Planitud del equilibrio y premios libres

Definimos

$$
f_s(x)=\frac{h_x(st)+\rho x-st v(\rho)}{H},\qquad h_0(0)=0,
$$

con dato inicial de equilibrio. Las ventanas compactas a tiempo $s$ son $|x-c_0 st|\le K R$, con $K$ fijo. Por (AjSolo), entre puntos deterministas de una ventana compacta las diferencias tienden a cero en probabilidad, pues

$$
R^\alpha/H=m^{-1/(p+1)}\longrightarrow0 .
$$

Para $0<a\le1$ y $n_a=\lfloor c_0 at\rfloor$, la corriente $f_{s+a}(x+n_a)-f_s(x)$ tiene media cero. Su parte negativa tiene esperanza de límite superior a lo sumo $C B(a)$ por el puente directo de (MinSolo). En caso de falta de acceso se usa el camino vertical en la columna final y el primer momento de los gradientes del equilibrio, independientes del evento de acceso, con costo $O((1+t)e^{-cat}/H)$ para $a$ fijo. Esto acota por $2C B(a)$ el límite superior de su primera media absoluta.

Se sigue que, para todo $s$ y $K$ fijos,

$$
\max_{|x-c_0 st|\le K R}|f_s(x)-f_s(\lfloor c_0 st\rfloor)|
\longrightarrow0\quad\text{en probabilidad}.       \tag{PlanoSolo}
$$

En efecto, cubrimos la ventana a tiempo cero por $O_K(1/w(a))$ bloques a escala $a$. De cada sitio de cada bloque podemos ir al centro de su traslación por $n_a$ en tiempo $at$. El costo máximo tiene norma $L^{1000}$ de límite superior a lo sumo $C_K B(a)w(a)^{-1/1000}$, desechando el fallo de acceso. En los centros finales las diferencias con $f_a(n_a)$ tienden a cero por (AjSolo) a $a$ fijo. La estimación de corriente controla $f_a(n_a)$, así que haciendo $a\downarrow0$ queda acotado el exceso positivo del perfil inicial. Para el déficit hacemos lo mismo conectando de cada centro inicial a todos los sitios de su bloque final y comparando con $f_a(n_a)$. Se obtiene la otra mitad por estacionariedad de los gradientes en tiempo y espacio.

También necesitamos una estimación en todo el semieje de orígenes. Para un bloque de $\lceil R\rceil$ sitios la esperanza del supremo de $f_0(x)-f_0(x_0)$ respecto a su primer sitio $x_0$ está acotada uniformemente. Basta conectar en tiempo $t$ todos sus puntos a $x_0+\lfloor c_0 t\rfloor$ y usar (MinSolo) y la primera media de la corriente. Más precisamente se multiplica el supremo por el indicador del acceso de todos los pares requeridos, independiente del perfil inicial y de probabilidad mayor que $1/2$. Vale también usando como ancla el último sitio y añadiendo el primer sitio del siguiente bloque. Por la desigualdad maximal ergódica para las sucesiones estacionarias de estos supremos no negativos en los bloques consecutivos, en cada dirección, tenemos

$$
\limsup\mathbb{P}\{\exists x:\ f_0(x)>A(1+|x|/R)\}\le C/A .           \tag{LejosSolo}
$$

En efecto se suman los supremos de los bloques atravesados hasta $x$, de modo que basta controlar las medias de todos los prefijos.

Para $x_s=\lfloor c_0 st\rfloor$ escribimos $V_s=(W_{st}^{x_s}(\rho)-st v(\rho))/H$. Vamos a probar

$$
V_s\longrightarrow0\quad\text{en probabilidad}
\qquad(s>0\text{ fijo}).               \tag{LibreSolo}
$$

Por (LejosSolo) y (VenSolo) con dos inclinaciones de módulo mayor que $2Ad$, en valor físico, un ganador para $f_s(x_s)$ se inicia en $|x|\le K R$ salvo probabilidad arbitrariamente pequeña, tomando primero $A$ y después $K$ grandes. En efecto para $|x|>K R$ se paga al menos $A|x|/R-O_A(1)$ salvo un error ajustado, y el premio del camino directo desde cero es ajustado por (MinSolo). Lo mismo vale para $V_s$. Por (PlanoSolo), $f_s(x_s)-V_s\to0$ en probabilidad. La parte negativa de $f_s(x_s)$ es uniformemente integrable por el mismo puente directo, tratando el acceso como arriba.

Para ver que $V_s$ no tiene excesos positivos macroscópicos, se puede restringir el máximo a $|x|\le K R$ con error de probabilidad arbitrariamente pequeño. También puede exigirse que el camino no salga de un tubo de radio $K'R$ en torno al movimiento a $c_0$, por el argumento de tubos de (WinP). En ese argumento basta (VenSolo) con inclinaciones $0,\pm d\,w(a)/a$ en cada duración $a$ y (MinSolo) para el déficit al tiempo total. Para los niveles diádicos que dependen del índice se observa que (VenSolo) con $\lambda=0,\pm1$ sigue siendo uniforme hasta $at\ge (st)^{3/5}/2$. En efecto $B(a)H/(at)\to0$ uniformemente por el cálculo de (WinP), el árbol de (MinSolo) siempre tiene velocidades admisibles porque $w(a)R/(at)=\sqrt{B(a)H/(at)}$, y las cotas de acceso siguen exponenciales en la raíz de la duración física. Consideramos dos traslaciones del tubo, separadas por $\lceil(3K'+3)R\rceil$. Los dos máximos restringidos son independientes. En cambio los máximos sin restringir difieren en $o_{\mathbb{P}}(1)$ por su comparación con $f_s$ en ambas puntas y (PlanoSolo). Como el error de probabilidad puede hacerse arbitrariamente pequeño, todo límite en distribución de $V_s$ es constante. En efecto la ley de dos copias independientes del límite se concentra en la diagonal. Denotamos por $v_*$ el valor de tal constante sobre una subsucesión. Por (VenSolo), (MinSolo) y $\mathbb{E} V_s\le0$ se tiene $v_*\le0$.

Para excluir $v_*<0$ usamos la composición en bloques de (Exc), a duración $st$ y pendiente $\rho$, con parámetro $A/H$ y bloques de ancho $\lceil R\rceil$ trasladados por $x_s$ en cada losa. Llamemos $Z_j$ a la exponencial de $A$ por el máximo normalizado entre el bloque de entrada $j$ y el de salida cero. Para cada $A\ge1$ fijo se tiene $1\le\sum_j\mathbb{E} Z_j$. Dentro de cualquier número fijo de bloques, por (PlanoSolo) y $f_s(x_s)\to v_*$, todo premio normalizado es a lo sumo $v_*+o_{\mathbb{P}}(1)$ uniformemente, pues no supera la diferencia de alturas de equilibrio. Hay integrabilidad uniforme por (VenSolo), así que $\limsup \mathbb{E} Z_j\le e^{A v_*}$. Para sumar, (VenSolo) con inclinaciones de ambos signos da $\limsup \sum_{|j|>M}\mathbb{E} Z_j\le C_{A,s} e^{-A M}$ al aumentar la constante. Contra $v_*<0$ hace falta además que los bloques retenidos no crezcan exponencialmente con $A$. La prueba de (VenSolo) para la inclinación física fija $\pm d$ y parámetro $A/H$ da $C_{A,s}\le C_s\exp(C_s(A^p+A))$, pues el precio de prolongación en el exponente es $O_s(A)$ y $st\,\Delta_{A/H}(\rho\pm d)\le C_s(A^p+A)$. Tomar $M=\lceil A^{p+1}\rceil$ y hacer $A\to\infty$ da la contradicción. Queda demostrado (LibreSolo). En particular por (PlanoSolo) todo premio centrado en $\rho$ entre extremos en compactos es a lo sumo $o_{\mathbb{P}}(1)$ simultáneamente.

### 8.3. Una dirección determinista de costo cero

Sea $\tau$ la constante de (Exc). Tras otra extracción hay un número real $u$ tal que para $s=\tau 2^{-k}$, $k\ge0$, se tiene

$$
\max_{\substack{|i|\le K R\\ |x-i-c_0 st-u sR|\le 2}}
\frac{|H_{0,st}(i,x)+\rho(x-i)-st v(\rho)|}{H}
\longrightarrow0\quad\text{en probabilidad}        \tag{DiagSolo}
$$

para cada $K$ fijo. La cota superior ya se obtuvo. Para la inferior, con $a=\tau 2^{-n}$, consideramos en una losa de duración $at$ el desplazamiento de un ganador de $W_{at}(\rho)$ hasta un sitio determinista, con regla de desempate por menor desplazamiento. Sea $E_a$ ese desplazamiento menos $c_0 at$, dividido por $R$. Para cada $a$ fijo su norma $L^2$ tiene límite superior a lo sumo $C w(a)$. Se compara el premio con los de inclinaciones $\pm d\, w(a)/a$ respecto de $\rho$ en (VenSolo) y se usa (MinSolo) para la parte negativa del premio ganador. En particular podemos extraer simultáneamente para todos los $n$ límites $e_a$ de las medias.

Concatenamos hacia atrás $2^n$ de esos ganadores desde un sitio final prefijado. Son independientes sus pares de premio y desplazamiento por traslación y por independencia de las losas. Para cada $n$ fijo su premio total es $o_{\mathbb{P}}(1)$ por (LibreSolo). Su desplazamiento centrado tiene media tendiendo a $2^n e_a$ y varianza de límite superior a lo sumo $C2^n w(a)^2=C\tau a^{1/p}$. Los números $2^n e_a$ son acotados. En efecto a duración total $\tau$ las dos inclinaciones de (VenSolo) dan ajuste uniforme de todo desplazamiento con premio al menos $-1$ hasta la punta dada, y Chebyshev permite comparar con las medias. Tomando una subsucesión de $n$ suponemos $e_a/a\to u\in\mathbb{R}$. Por la misma concatenación, para cualquier duración $s'$ múltiplo diádico de $\tau$ y a lo sumo $\tau$, un sitio final dado y cada $\eta>0$, con probabilidad tendiendo a uno hay un camino con premio superior a $-\eta$ y desplazamiento centrado a distancia a lo sumo $\eta$ de $u s'$. Para verlo basta tomar $s'/a$ ganadores y hacer primero el límite en los récords con $n$ fijo y luego $n\to\infty$ en la cota de Chebyshev.

Finalmente, para $s$ como en (DiagSolo), reservamos al principio y al final dos losas de duración $h=\tau 2^{-l}<s/4$. Cubrimos las posibles entradas por $O_K(1/w(h))$ bloques de ancho $w(h)R$ y sus salidas por los correspondientes bloques trasladados según la dirección propuesta. Por bloque exigimos en la parte central de duración $s'=s-2h$ uno de los caminos anteriores terminando en el centro prefijado, corrigiendo en ambas conexiones por el movimiento a velocidad $c_0$ y por $u h R$. Tomamos $\eta<w(h)/10$. En las dos conexiones el desplazamiento relativo queda en bloques a distancia acotada en unidades de $w(h)$, pues $|u|h=o(w(h))$. Por (MinSolo) se puede conectar simultáneamente a todos los extremos requeridos con costo máximo cuya norma $L^{1000}$ tiene límite superior $C_K B(h) w(h)^{-1/1000}$, salvo falta de acceso de probabilidad despreciable. Al hacer $h\downarrow0$ se obtiene (DiagSolo). Por traslación vale en cualquier losa determinista de esa duración y con cualquier centro determinista de la ventana. No hace falta identificar el número $u$.

### 8.4. Control de los incrementos de un ganador antes de borrar una losa

Usamos ahora la diagonal de (DiagSolo) para demostrar concentración en la pendiente $r$ del récord, aunque la diferencia $(r-\rho)/d$ no tienda a cero. Escribimos

$$
\theta=(r-\rho)/d,\qquad
\gamma=\frac{v(r)-v(\rho)-c_0(r-\rho)}{d^2}.
$$

Ambas cantidades son acotadas. El premio en las unidades de la sección, centrado en $\rho$, se denotará por $F_I(x,y)$ en un intervalo temporal $I$ con posiciones en el marco que se mueve a velocidad $c_0$. El premio centrado en $r$ es exactamente

$$
F_I(x,y)+\theta(y-x)-\gamma |I|.
$$

Se usan las posiciones reescaladas de las filas reales, sin redondeo en esta expresión. Los premios sin acceso valen $-\infty$ en los máximos.

Sea $L=2^l$, $\lambda=\tau/L$. Consideramos $L\le k\le 2L$ con $k\lambda\le\tau+1$, una trayectoria óptima para $W_{k\lambda t}^0(r)$ y sus posiciones $x_j$ en los cortes $j\lambda$, tomando el origen espacial de modo que $x_k=0$. Si $I$ une dos cortes, escribimos $e_I$ para el incremento de la posición y $f_I$ para el premio de la trayectoria en ese intervalo, centrado en $\rho$. Se tienen $f_I=F_I(x_{\mathrm{inicio}},x_{\mathrm{fin}})$ y aditividad. Trabajamos con dos árboles diádicos, uno sobre las primeras $L$ losas y otro sobre las últimas $L$. Cada hoja pertenece a un árbol completo. Para un nodo de duración $h$ escribimos $a_I=e_I/\sqrt h$.

**Paso al límite para una lista finita.** Con $L,k$ fijos las posiciones de corte son ajustadas. En efecto, para un corte interior, el premio hasta el corte se acota por el premio lineal a pendiente $r$ con salida en el sitio de paso. En la segunda parte, pasando a $r\pm d$ se gana el módulo de la distancia al centro en las unidades de la sección, salvo un costo constante. Por (VenSolo) el primer término tiene cola exponencial por bloque de salidas, y el segundo, con los dos signos, es un solo máximo por signo en el destino fijo. Sumando en los bloques de paso y usando el minorante (MinSolo) para el premio completo se obtiene el ajuste. Para el origen libre basta la segunda parte de esta comparación. En cada caja fija, con probabilidad tendiente a uno hay acceso para todos los pares que se usan en la lista finita.

Pasamos a límites conjuntos de las posiciones, los premios de los nodos y todos los demás escalares que se usen a $L,k$ fijos. Para los premios el ajuste en cajas se sigue de (MinSolo) y (VenSolo). Los argumentos que siguen valen para cualquier tal límite. No se necesita construir un límite continuo del campo. Por el mayorante uniforme en compactos de la prueba de (DiagSolo), en el límite $f_I\le0$ en todos los nodos y en las hojas. En particular la pérdida de un intervalo de cortes es la suma de las pérdidas no negativas de sus hojas. La suma de las pérdidas $-f_I$ sobre intervalos disjuntos no supera la pérdida total $P=-\sum_{j=1}^k f_{[(j-1)\lambda,j\lambda]}$.

**Una parábola con un error pequeño en intervalos cortos.** Sea $\nu=1/6$. En los límites anteriores existe una variable $Z\ge1$ con $\mathbb{E} Z^{64}\le C$ independiente de $k,L$ en el sentido de la cota, tal que simultáneamente en todos los nodos,

$$
\begin{aligned}
-C a_I^2-Z h^\nu(1+M)^{1/8}
&\le f_I\le
-c_1 a_I^2+Z h^\nu(1+M)^{1/8},\\
M&=\max_{0\le j\le k}|x_j| .
\end{aligned}                                                     \tag{ParSolo}
$$

Incluimos también el horizonte entero. Para el minorante se admite además, en cada hoja, el premio nuevo entre los mismos sitios al remuestrear esa losa independientemente.

Damos la justificación del término de error. En una pareja fija de bloques de ancho $w(h)$ con diferencia de índices $J$ se puede tomar como costo de la parte negativa, en todo el bloque doble,

$$
C J^2 B(h)+B(h)Z_{I,i,j},
\qquad \limsup \mathbb{E} Z_{I,i,j}^{64}\le C .
$$

En efecto en la subdivisión de (MinSolo), con $m$ partes, para cada pareja de subbloques el costo es una suma de media a lo sumo $C m B(h/m)$ cuyo error centrado dividido por $B(h/m)$ tiene momento de orden $1000$ a lo sumo $C m^{500}$. Tras descontar $2C m$ el momento de orden $64$ del exceso en esas últimas unidades es a lo sumo $C' m^{500-(1000-64)}$ por truncación. Multiplicar por $O(m^2)$ por la unión todavía da una cota uniforme. El costo determinista es $O((1+J^2)B(h))$ y $B(h/m)\le B(h)$. Se absorbió el sumando constante en la variable de error. Esto vale en el límite para cada pareja fija, ya que la falta de acceso de los conectores tiene probabilidad tendiente a cero. Para el mayorante se usa directamente la última consecuencia de (VenSolo). Como $w(h)^2=h B(h)$, se sustituye $J^2B(h)$ por una constante por $a_I^2$ con error $O(B(h))$, en el sentido superior o inferior que corresponda.

Para reunir las cotas, dividimos los errores por $h^\nu(1+w(h)(|i|+|j|))^{1/8}$ y tomamos el máximo. En cada nivel hay $O(1+1/h)$ intervalos, y

$$
\sum_{i,j\in\mathbb{Z}}(1+w(h)(|i|+|j|))^{-8}\le C(1+w(h)^{-2}).
$$

La suma en los niveles de $C(1+1/h)(1+w(h)^{-2}) h^{64(1/p-\nu)}$ es acotada. Se incluyen los ambientes remuestreados con el mismo costo. Rigurosamente se puede tomar una subsucesión para todos los bloques fijos y sus índices escogidos, que son ajustados a $L$ fijo. Se usa Fatou en la suma de las cotas de momentos de las variables límite. Alternativamente se trabaja primero en una caja finita y se la hace crecer tras el límite en el récord. Esto prueba (ParSolo) sin asumir independencia de los bloques elegidos.

**Control global.** El competidor central en el horizonte completo y (MinSolo) dan $P\le C(1+M)+Z_0$ con $\mathbb{E} Z_0^{64}\le C$. En efecto el valor centrado en $r$ del óptimo es $-P-\theta x_0-\gamma k\lambda$. Cada sufijo desde un corte hasta el final se descompone en intervalos de los dos árboles con a lo sumo un número absoluto por nivel, separando primero en el corte $L\lambda$ si hace falta. Para la parte posterior se usa una descomposición diádica dentro del segundo árbol. Por Cauchy–Schwarz y (ParSolo),

$$
M^2\le C(P+Z(1+M)^{1/8}).
$$

Se deduce que hay una variable $U\ge1$, con $\mathbb{E} U^{16}\le C$ uniformemente, que domina $P$, $Z(1+M)^{1/8}$ y $1+M$. En particular

$$
c_1 a_I^2-U h^\nu\le -f_I\le C a_I^2+U h^\nu .            \tag{EnerSolo}
$$

**Una hoja no puede retener una pérdida macroscópica.** Para una hoja $I_0$ en cualquiera de los árboles, sean $I_j$ sus ancestros de tamaño $2^j\lambda$ y $J_j$ el hermano de $I_{j-1}$ para $1\le j\le l$. Por disjunción y (EnerSolo),

$$
a_{I_0}^2+\sum_{j=1}^l a_{J_j}^2\le C U .
$$

Como $a_{I_j}=2^{-1/2}(a_{I_{j-1}}+a_{J_j})$, la suma de los cuadrados de todos los $a_{I_j}$ es a lo sumo $C'U$, por convolución con la serie geométrica. Algún $0\le j\le\lfloor l/2\rfloor$ tiene $a_{I_j}^2\le C U/l$. La pérdida de $I_0$ está dominada por la de ese ancestro, por aditividad y signo. Por tanto, para $l$ grande, simultáneamente en todas las hojas,

$$
\max_I a_I^2\le C U/l,\qquad
\sum_{I:\,a_I^2>2U\lambda^\nu/c_1}a_I^2\le C U .           \tag{Hojas}
$$

Se usaron las dos desigualdades de (EnerSolo). En la segunda cota la suma es sobre las $k$ hojas distintas, sin doble conteo.

### 8.5. Borrado, remuestreo y contradicción

Sea $G_k=\psi((W_{k\lambda t}^0(r)-k\lambda t v(r))/H)$ con el recorte de (Exc), y $g_k=\mathbb{E} G_k$. Para una hoja $I$ denotemos por $G_k^{(I)}$ la versión obtenida al remuestrearla independientemente. Llamamos $G_{k,-I}$ al recorte correspondiente al ambiente en que se elimina $I$, pegando sus dos cortes con la traslación entera

$$
n_\lambda=\lfloor c_0\lambda t+u\lambda R\rfloor
$$

de (DiagSolo). Es decir, la fila $i$ del corte izquierdo se identifica con $i+n_\lambda$ del derecho, se trasladan en consecuencia todas las filas de la parte anterior y se usa el centrado y la inclinación del horizonte corto. No se cobra premio en la identificación ni se incluye su desplazamiento en la inclinación. Por invariancia espacial e independencia entre losas la ley de $G_{k,-I}$ es la de $G_{k-1}$. Depende únicamente de las otras losas.

**Costo medio del borrado.** Al reinsertar la losa se puede conectar el par de sitios utilizado en la identificación por un óptimo del horizonte corto. Su posición está en un compacto con probabilidad arbitrariamente alta, por la misma prueba de ajuste de los cortes. Por (DiagSolo) el costo centrado en $\rho$ es $o_{\mathbb{P}}(1)$ a $L$ fijo. El cambio de inclinación añade $(\theta u-\gamma)\lambda+o(1)$ al premio normalizado. Como $\theta,\gamma,u$ están acotados, se obtiene

$$
\mathbb{E}(G_{k,-I}-G_k)^+\le C\lambda+o(1).
$$

Se usó el recorte para pasar a media. La misma comparación vale para $G_k^{(I)}$. Por la desigualdad triangular y la identidad para la media del módulo de una variable en términos de su media y su parte negativa,

$$
\mathbb{E}|G_k-G_k^{(I)}|
\le 2(g_k-g_{k-1}+C'\lambda)+o(1).         \tag{BorSolo}
$$

Esto permite sumar en la duración sin conocer una tasa para el sesgo de la altura media.

**Ausencia de grandes cambios.** En los límites conjuntos a $L,k$ fijos escribimos $D_I=(G_k-G_k^{(I)})^+$. Reutilizando el recorrido anterior fuera de $I$ y el nuevo puente entre los mismos sitios en $I$, por $f_I\le0$ y (ParSolo),

$$
D_I\le C a_I^2+U\lambda^\nu .
$$

Los términos de inclinación se cancelan. Por (Hojas) para las hojas de incremento grande y la cota $C U\lambda^\nu$ para las demás, con $q=8$,

$$
\sum_I D_I^q
\le C U^q\{l^{1-q}+L\lambda^{q\nu}\}.
$$

En efecto en las grandes se suma una potencia de $a_I^2$ y se acotan las restantes por el máximo. La esperanza del segundo miembro tiende a cero con $L$. Como para cada $L$ se trabaja con una lista finita de variables recortadas, la convergencia en ley sobre subsucesiones y la simetría de cada remuestreo implican

$$
\sup_k\limsup_b\sum_I\mathbb{E}|G_k-G_k^{(I)}|^8
\le C(l^{-7}+L\lambda^{8\nu})=o_L(1).    \tag{SalSolo}
$$

El supremo está restringido a los $k$ del rango indicado. El lado derecho no depende de la elección de los límites conjuntos.

**Promedio en el tiempo final.** Por (Exc) y la reinserción al final de cada losa, existe $\delta>0$ fijo pequeño tal que para $L\le k\le L+\lfloor\delta L\rfloor$,

$$
\liminf_b\mathbb{P}\{W_{k\lambda t}^0(r)-k\lambda t v(r)>H/4\}
\ge\pi>0 .
$$

En detalle, trasladamos el extremo original para que las inserciones de desplazamiento $n_\lambda$ acaben en cero. Para $L$ fijo usamos un número finito de (DiagSolo) y el cambio total de centrado es a lo sumo $C\delta\tau+o(1)$ en valor absoluto. Se reduce $\delta$ para tener además $\delta\tau<1$. Como la media centrada es no positiva y la parte negativa en unidades de $H$ tiene segundo momento uniformemente acotado por (MinSolo), el mismo argumento de (Exc) da $\liminf_b\operatorname{Var}G_k\ge c_2>0$ en todo ese rango.

Por Efron–Stein y $z^2\le\eta z+\eta^{-6}z^8$ para $z\ge0$, promediamos las varianzas de $G_k$ en $L<k\le L+\lfloor\delta L\rfloor$. El costo de la suma de primeros momentos de (BorSolo) queda acotado en media por una constante independiente de $L$. En efecto hay $k\le2L$ términos para cada $k$, $g_k-g_{k-1}+C'\lambda$ es no negativo en el límite y la suma de las diferencias telescopa entre valores de módulo a lo sumo uno. El costo de la potencia octava se acota por (SalSolo). De aquí, tras el límite en el récord,

$$
c_2\le C_\delta\eta+C\eta^{-6}(l^{-7}+L\lambda^{8\nu}).
$$

Se envía primero $L=2^l$ a infinito y después $\eta$ a cero. Esta contradicción termina la prueba de la implicación de (AjSolo) a [F, (PotE)].

**Consecuencia para el coeficiente cúbico.** Por [F, sección 7] la implicación inversa se sigue de las colas de equilibrio. Bajo (Taylor) queda por tanto, para $p=3$ y en la pendiente elegida,

$$
\boxed{
\begin{gathered}
\{(S_n-S_n')/\sqrt n\}_{n\ge1}\text{ ajustada}
\ \Longleftrightarrow\
\{(S_n-\rho n)/\sqrt n\}_{n\ge1}\text{ ajustada}\\
\Longleftrightarrow\quad \text{(BE) en }\rho
\quad\Longleftrightarrow\quad\text{[F, (PotE)] con }p=3 .
\end{gathered}}                                                \tag{EquiSolo}
$$

La primera implicación requiere justificar el centro. La ajustabilidad de las diferencias permite elegir medianas $a_n$ con $(S_n-a_n)/\sqrt n$ ajustada, por independencia. Por estacionariedad y descomposición en dos mitades, $|a_{2n}-2a_n|\le C\sqrt n$ usando simultáneamente tres cuantiles de error menor que un tercio. Como $a_m/m\to\rho$ por la densidad determinista, al sumar las diferencias de $a_{2^j n}/(2^j n)$ se obtiene $|a_n-\rho n|\le C'\sqrt n$. El mismo razonamiento funciona a todo exponente $\alpha<1$.

En particular si en esa pendiente se verifica (IB) con $\chi>0$, se cumple (AjSolo) y por [F, (PromE), (AE), (MDE)] se deduce

$$
\Delta_b(\rho)\sim L_{c_0}(b)-b g(c_0)
\sim \frac{K\chi^2}{24}\,b^3,\qquad
\operatorname{Var}H^+(T,\lfloor c_0 T\rfloor)\asymp T^{2/3}.
$$

No hay excepción de medida cero en esta implicación. Siguen siendo hipótesis el desarrollo (Taylor) y el límite browniano de varianza positiva en la dirección elegida. La ajustabilidad de una sola marginal reescalada a lo largo de todas las longitudes basta para (BE), pero por sí misma no identifica el coeficiente.

### 8.6. Una longitud por corona en una sola pendiente

En (AjSolo) basta la siguiente hipótesis aún más localizada. Para algún $B_0>1$ fijo y cada $\delta>0$ existen $D_\delta<\infty$ y $N_\delta$ tales que, para cada diádico $N\ge N_\delta$, hay $n\in[N,B_0N]$ con

$$
\mathbb{P}\{|S_n-S'_n|>D_\delta n^\alpha\}
\le\delta .                      \tag{CoronaSolo}
$$

Las dos réplicas se toman exclusivamente en $\rho$. La longitud puede depender del nivel de error. Por (EquiSolo) y su versión con exponente $\alpha$, la condición es también necesaria. En particular basta ajuste de las diferencias a lo largo de una sucesión de razón acotada.

En la selección de penalización fija, antes de (PlanoSolo), para $0<h\le1$ tenemos

$$
\limsup\ \sup_{|x-y|\le hR+1}
\mathbb{E} |f_0(x)-f_0(y)|\le C h^\alpha .              \tag{IncSolo}
$$

En efecto usamos $a=h^{2p/(p+1)}$ para que $w(a)=h$. Conectamos $y$ con $x+\lfloor c_0 at\rfloor$ en tiempo $at$. En caso de acceso, $f_0(y)-f_0(x)$ está acotado por la corriente entre $x$ y ese sitio más el costo del conector en unidades de $H$. La primera media absoluta de la corriente y (MinSolo) dan la cota $C B(a)=C h^\alpha$ para la parte positiva en el evento de acceso. Este evento es independiente de la diferencia inicial y tiene probabilidad tendiendo a uno. Se intercambian $x,y$ para la otra parte.

Para $h$ pequeño fijo tomamos $\delta=h^2$ y el primer diádico $N\ge hR$. En la longitud de (CoronaSolo) existe un centro determinista para $f_0(n)$ con error $D_\delta n^\alpha/H=o(1)$ salvo probabilidad a lo sumo $h^2$, promediando sobre la segunda réplica. Cualquier distancia $\lfloor xR\rfloor$, $x$ fijo, se cubre con a lo sumo $1+|x|/h$ tramos de longitud $n$ y un resto de tamaño a lo sumo $2B_0 hR+1$. Por estacionariedad, una unión y (IncSolo), para dos copias independientes la diferencia de sus valores de $f_0(\lfloor xR\rfloor)$ tiende a cero en probabilidad, haciendo primero el límite en el récord y luego $h\downarrow0$. En efecto los centros de los tramos completos se cancelan, la probabilidad de fallo es $O_x(h)$ y los restos cuestan $O_{B_0}(h^\alpha)$ en primera media. Los valores individuales son ajustados por (IncSolo) y partición. Extraemos límites para los $x$ racionales, necesariamente deterministas. Por estacionariedad de los incrementos son aditivos y por (IncSolo) continuos en cero. Por tanto valen $zx$ para algún $z\in\mathbb{R}$, también para $x$ real y para filas con coordenada reescalada tendiendo a $x$.

El argumento de (PlanoSolo) da ahora planitud tras restar $z(x-c_0 st)/R$ a $f_s(x)$. En las conexiones de duración $a$ la corrección adicional es $O(|z|w(a))+o(1)$, y (LejosSolo) no cambia. Verificamos que $z=0$. Para $s=1$ sustituimos $V_1$ en (LibreSolo) por

$$
\frac{W_t^{x_1}(\rho-zd)-t(v(\rho)-c_0zd)}H.
$$

Este valor difiere de $f_1(x_1)$ en $o_{\mathbb{P}}(1)$, pues para un camino de origen $i$ la corrección de inclinación es $zi/R+o(1)$. El argumento de dos tubos se aplica con esa inclinación fija en las unidades elegidas. En los niveles de duración $a$ las inclinaciones relativas a $\rho$ usadas en (VenSolo) tienen parámetros acotados por $1+|z|$, pues $a/w(a)\le1$. Se obtiene un límite constante $v_*$ sobre una subsucesión. Por la media cero de $f_1(x_1)$ y la integrabilidad uniforme de su parte negativa, $v_*\le0$. Por otro lado todo premio con la inclinación y centrado de la última fórmula entre extremos en compactos es a lo sumo $v_*+o_{\mathbb{P}}(1)$ por la planitud corregida. En la composición por bloques de (LibreSolo) el lado izquierdo se puede tomar ahora igual a

$$
\exp\!\left\{\frac{At}{H}
[v(\rho-zd)-v(\rho)+c_0zd]\right\}
\longrightarrow e^{A K z^2/2} .
$$

La estimación exterior se conserva usando las dos pendientes $\rho-zd\pm d$. Así $K z^2/2\le v_*$, enviando $A\to\infty$ con el mismo corte polinómico de bloques. Esto fuerza $z=0$. Tenemos entonces todas las conclusiones de (PlanoSolo) y sigue la prueba de (LibreSolo), (DiagSolo) y del borrado. Queda probada la suficiencia de (CoronaSolo).

### 8.7. Para el criterio de ajuste basta contacto cuadrático bilateral

Las implicaciones de esta sección desde (AjSolo) y (CoronaSolo) hasta [F, (PotE)] y (EquiSolo) son válidas bajo (Q) en lugar de (Taylor). Esta extensión afecta al criterio crítico. La demostración de la mejora de potencia de la sección 6 conserva su hipótesis (Taylor).

**El puente en el centro.** El único uso de una dirección aproximada en (MinSolo) es en $z=\rho$, con velocidad $c_0=c$ de (Q). Verificamos la modificación al elegir una penalización fija. En la hipotética sucesión de fallos con $\epsilon_j\downarrow0$, la inducción (IndR) se realiza sólo para esa pendiente. La dualidad da directamente $0\le v(\rho)-\rho x-g(x)\le C(x-c_0)^2$ en el intervalo requerido. En las escalas de un fallo de la inducción se sigue teniendo $h/d\to\infty$, por lo cual el parámetro de Chernoff sigue por encima de $b$. El cálculo de (VenR) usa el precio de presión $C(\gamma^p+\epsilon_j\gamma)U_*$ y la parábola superior de (Q) para el conector. No necesita un límite de las parábolas.

Al tomar una subsucesión, las funciones convexas

$$
\frac{v(\rho+\eta h)-v(\rho)-c_0\eta h}{h^2}
\longrightarrow f(\eta)
$$

convergen uniformemente en compactos por las cotas $\kappa\eta^2\le f_h(\eta)\le K_1\eta^2$ en intervalos crecientes. En (LimR) se usa este límite. Para cada punto de diferenciabilidad $\eta$ se toma la velocidad $c_0+f'(\eta)h$. En particular $f'(0)=0$. En los niveles fijos del argumento de tubos, el costo relativo a esa tangente se puede hacer suficientemente pequeño por diferenciabilidad y convergencia en compactos, exactamente como en [F, (TanC)]. En los niveles grandes basta la cota de secantes por (Q). Así se conservan el confinamiento y la existencia en tubos.

Para el régimen de $y$ acotado se eligen puntos de diferenciabilidad $\eta_\pm$ con $a\delta<\pm\eta_\pm<2a\delta$ para una constante grande $a$. Por las secantes a cero y a $2\eta_\pm$,

$$
4\delta\le\pm f'(\eta_\pm)\le C\delta
$$

al tomar $a$ grande según $\kappa$. Las dos duraciones principales de la prueba de (IndR) se ajustan a las velocidades $c_0+f'(\eta_\pm)h$, con proporciones acotadas inferiormente y pérdida total de centrado $O(\delta^2 B)$, como en [F, (IndC)]. El régimen de $y$ divergente usa únicamente $\eta=0$. Esto demuestra la versión necesaria de (PteR) y justifica (MinSolo) bajo (Q).

**Los restantes pasos.** En (VenSolo) y en la prueba de (Exc) se usa sólo la parábola superior de (Q) en $\rho$. El cambio de centrado al trabajar en $r$ sigue teniendo $|\theta|+|\gamma|\le C_D$. La planitud, las concatenaciones de (DiagSolo) y el borrado usan los dos controles (MinSolo) y (VenSolo). En la variante de (CoronaSolo) el miembro izquierdo de la composición para la inclinación $\rho-zd$ tiene ahora límite inferior al menos $\exp(A\kappa z^2)$, de modo que $\kappa z^2\le v_*\le0$. Se recupera $z=0$. Esto prueba la extensión.

Así, bajo (Q) y (IB) de varianza positiva en una sola pendiente, [F, (PromE)] da

$$
P(b,\rho)=b\int_{-1/2}^{1/2}v(\rho+\chi b y)\,dy+o(b^3).
$$

En particular $\Delta_b(\rho)\asymp b^3$. Para escribir su coeficiente como $K\chi^2/24$ usamos además (Taylor).

## 9. El contacto aditivo en el equilibrio y el espectro espacial

### 9.1. Dos contactos con la misma semilla

Fijamos una pendiente realizada $r$ con segundo momento finito del gradiente, y ponemos $j=v(r)$. Para $A$ con soporte viable finito no vacío y $h_0=0$ definimos

$$
G(A,h)=\max_i(A_i+h_i),\qquad V(A)=\mathbb{E}_{\mu_r}G(A,h).
$$

En esta sección $V$ es aditivo respecto de alturas constantes. El salto de la martingala de [B, sección 2] al anteponer una marca en $i$ es

$$
p_i(A)=V(R_i A)-V(A)
=\mathbb{E}_{\mu_r}\big[(A_i+h_i+f(\eta_i)-G(A,h))^+\big],\qquad
\sum_i p_i(A)=j .                             \tag{ConR}
$$

En el término con esperanza se toma la parte positiva antes de integrar. La marca eleva sólo la altura de $i$ en la entrada física. La suma es $j$ porque al evolucionar esa entrada durante un tiempo $u$ la media del máximo aumenta $ju$ por estacionariedad de los gradientes. También aumenta $u\sum_i p_i(A)$ por compensación, ya que el aumento en cada marca es invariante por reanclaje.

Escribamos $A_s^x(i)=H_{-s,0}(i,x)$ para la semilla vista hacia atrás desde $x$, acoplando todos los extremos por los mismos relojes. Sea $\mathcal{F}_s$ la información de los relojes en $(-s,0]$, con la versión continua por la derecha en tiempo de exploración. Definimos

$$
\begin{aligned}
M_s^x&=V(A_s^x)+rx-js, & p_i^x(s)&=p_i(A_{s-}^x),\\
B_t^x&=\int_0^t\sum_i p_i^x(s)^2\,ds,&
C_t(n)&=\int_0^t\sum_i(p_i^0(s)-p_i^n(s))^2\,ds .
\end{aligned}
$$

Así $B_t^x$ denota aquí un corchete predecible. Por (ConR), $M^x$ y $M^0-M^n$ son martingalas de cuadrado integrable con corchetes $B^x$ y $C(n)$, respectivamente. Pueden localizarse en conos finitos y retirar la localización usando $\sum_i p_i^x(s)^2\le j^2$. En particular $B_t^x/j^2$ es la integral en tiempo de una probabilidad de coincidencia. Dado $A_s^x$, se eligen independientemente dos sitios con ley $(p_i(A_s^x)/j)_i$. Equivalentemente se toman dos copias independientes del par de sitio y perfil cuya ley conjunta, respecto de conteo por $\mu_r$, tiene densidad

$$
j^{-1}[A_i+h_i+f(\eta_i)-G(A,h)]^+.
$$

Los perfiles en esta última representación están ponderados por su contacto. La semilla común permanece bajo la ley ordinaria de los relojes. Es una versión aditiva a horizonte finito del observable de dos contactos de [F, sección 17].

En una realización estacionaria bilateral, la pendiente en tiempo $-t$ es independiente de $\mathcal{F}_t$. Por tanto con $S_n$ evaluado en tiempo cero,

$$
\boxed{\mathbb{E}[S_n-rn\mid\mathcal{F}_t]=M_t^0-M_t^n.}    \tag{ProR}
$$

El equilibrio es función del pasado de los relojes, por [A, sección 3]. En consecuencia la martingala de (ProR) converge en $L^2$ a $S_n-rn$. Resulta

$$
\boxed{\operatorname{Var}_{\mu_r} S_n
=\mathbb{E} C_\infty(n)
=2\int_0^\infty \big[K_s(0)-K_s(n)\big]\,ds ,\qquad
K_s(n)=\mathbb{E}\sum_i p_i^0(s)p_i^n(s).}                           \tag{IsoR}
$$

Aquí los dos términos se restan antes de integrar. En particular $0\le\mathbb{E} C_t(n)\le2\mathbb{E} B_t^0$. A diferencia de la exploración cronológica de [A, (Est)], el promedio dentro de cada respuesta se hace en el perfil de equilibrio y el entorno común es la losa de relojes.

### 9.2. Un solo cuantil de un corchete parcial

Suponemos (CU) y tomamos $2\le p\le3$. Sean $\alpha=2/(p+1)$ y $q=p/(p-1)$. Todas las condiciones se entienden localmente uniformes. La cota $\Delta_b(r)=O(b^p)$ de [F, (Pr)] es equivalente a cada una de las siguientes.

1. $\mathbb{E} B_t^0\le C t^{2/p}$ para $t\ge1$.

2. Para algún $D$ fijo y todo $T$ diádico suficientemente grande,

$$
\mathbb{P}\{B_T^0>D T^{2/p}\}\le\delta_* .              \tag{CuR}
$$

3. Para algún $D$ fijo y cada diádico $N$ suficientemente grande existe al menos una longitud $n\in[N,2N)$, que puede depender de $r$, con

$$
\mathbb{P}\{C_{n^{2p/(p+1)}}(n)> D n^{2\alpha}\}
\le\delta_* .                   \tag{ParR}
$$

El número $\delta_*>0$ se fija suficientemente pequeño según el compacto y las cotas de forma, antes de elegir $D$. En (ParR) se permite multiplicar el horizonte por cualquier constante positiva fija. Para $p=3$ basta por tanto un cuantil de $C_{n^{3/2}}(n)$ a nivel lineal en una sola longitud por corona. En (CuR) basta un cuantil a nivel $D T^{-1/3}$ de la coincidencia promediada en tiempo, absorbiendo $j^2$ en $D$.

**Mayorante bajo (Pr).** Por [F, (EspP)] y $Z_i=h_i+ri$ bajo $\mu_r$, para todo $k>1/\alpha$,

$$
\left\|\max_{|i|\le m}|Z_i|\right\|_k\le C_k m^\alpha .
$$

En una malla diádica se suman los máximos de los incrementos por nivel, con normas a lo sumo $C_k m^\alpha 2^{l(1/k-\alpha)}$. Para $a=t^{-(p-1)/(2p)}$ y $R=t^{(p+1)/(2p)}$ se tiene $aR=R^\alpha=t^{1/p}$. Por la misma cota en las coronas exteriores,

$$
\mathbb{E}_{\mu_r}\sup_i\{|Z_i|-a|i|\}\le C t^{1/p}.
$$

En efecto, en $2^l R\le |i|\le2^{l+1}R$ se acota la media de la parte positiva por $C_k R^\alpha 2^{l(1-k(1-\alpha))}$, eligiendo $k$ grande.

Sea $c=v'(r)$ y traslademos el ancla de $Z$ a $-\lfloor ct\rfloor$. La variable sustraída tiene media cero. Por Jensen para el minorante y separando los dos signos de la distancia al ancla para el mayorante,

$$
\begin{aligned}
W_t(r)-t v(r)&\le M_t^0\\
&\le C t^{1/p}
+\max_\pm\{W_t(r\pm a)-t v(r\pm a)\}.
\end{aligned}
$$

Se usó $t a^2=t^{1/p}$ y (CU) para pagar el costo de las dos pendientes. Las desigualdades se aplican para $t$ grande, ampliando el compacto. Por [F, (ColPu)] y el conteo factorial a tiempos acotados,

$$
\mathbb{P}\{|M_t^0|>z t^{1/p}\}\le C e^{-d\min(z^q,z t^{1/p})}
\quad(t\ge1,\ z\ge1).              \tag{ColR}
$$

La isometría da el primer punto. Los otros dos se siguen de Markov y (IsoR).

**Necesidad de una energía grande si falla (Pr).** Precisamos los resultados de [F, secciones 2 a 4] que se usan. Si falla (Pr), por [F, (Esc)] hay una sucesión $b\downarrow0$, $r$ en un compacto interior, tal que

$$
m=\Delta_b(r)/b^p\to\infty,\qquad H=b^{-1},\qquad
t=H^p/m,\qquad R=\sqrt{Ht}.
$$

En $s=\tau t$, para ciertas constantes fijas $\tau,z,\pi,D_0>0$, hay probabilidad al menos $\pi$ de que el premio lineal centrado de un camino al extremo dado, dentro de un tubo de radio $D_0R$ alrededor de la característica, supere $zH$. Es el primer paso de [F, prueba de (UniQ)], anterior a usar cualquier supuesto de ajuste. Además $\|(W_s(r)-s v(r))^-\|_2\le C H$ por [F, (PuL)] en esa escala. Por Jensen ambos resultados se transfieren a $M_s^x$, en el sentido de que el éxito del tubo implica $M_s^x>zH$ y la parte negativa satisface la misma cota.

Para $n\ge 4D_0R+6$ y cualquier $l\ge1$ fijo, los tubos a extremos $n,2n,\ldots,ln$ son independientes. Si todos los incrementos consecutivos de la lista $M_s^0,M_s^n,\ldots,M_s^{ln}$ tienen módulo menor que $zH/(2l)$ y algún tubo tiene éxito, entonces $M_s^0>zH/2$. Así

$$
\mathbb{P}\{M_s^0\le zH/2\}
\le (1-\pi)^l+l\,\mathbb{P}\{|M_s^0-M_s^n|\ge zH/(2l)\}.
$$

El miembro izquierdo está acotado inferiormente por una constante positiva, pues si vale $a$ la media cero y la cota de la parte negativa implican $(z/2)(1-a)\le C\sqrt a$. Fijando $l$ grande se obtiene, con $d_0>0$ uniforme y reduciéndolo si hace falta,

$$
\mathbb{P}\{M_s^0>d_0 H\}\ge d_0,\qquad
\inf_{n\ge4D_0R+6}\mathbb{P}\{|M_s^0-M_s^n|\ge d_0 H\}\ge d_0 .        \tag{ExR}
$$

Para una martingala $L$ iniciada en cero con corchete predecible continuo, al detener cuando éste alcanza $a$ se obtiene

$$
\mathbb{P}\{|L_s|\ge u\}\le a/u^2+\mathbb{P}\{\langle L\rangle_s\ge a\}.
$$

Es suficiente la isometría, pues el valor detenido coincide con el final cuando el corchete es menor que $a$. Por tanto (ExR) fuerza probabilidades al menos $d_0/2$ de que $B_s^0$ y cada $C_s(n)$ en el rango indicado superen $k H^2$ para cierto $k>0$. Por monotonía de los corchetes vale lo mismo para cualquier horizonte mayor.

Tomamos $T$ diádico entre $s$ y $2s$. Entonces $T^{2/p}=O(H^2 m^{-2/p})=o(H^2)$. Para (ParR) tomamos el primer diádico $N\ge4D_0R+6$. Uniformemente para $N\le n<2N$,

$$
n^\alpha/H\asymp m^{-1/(p+1)},\qquad
n^{2p/(p+1)}/s\asymp m^{1/(p+1)}.
$$

Así (CuR) y (ParR) dan cada uno una contradicción para $\delta_*<d_0/2$. Esto prueba las equivalencias.

### 9.3. Un criterio sólo con la energía espectral de tiempos cortos

En el toro $-\pi\le\theta\le\pi$ usamos la medida $d\theta/(2\pi)$. Definimos

$$
J_t(\theta)=\int_0^t
\mathbb{E}\left|\sum_{x\in\mathbb{Z}}p_0^x(s)e^{\mathrm{i} x\theta}\right|^2 ds .
$$

Para $s$ acotado la suma es finita casi seguramente, pues el sitio cero sólo puede afectar a los extremos $x\ge0$ accesibles y el máximo de esos desplazamientos tiene ley de Poisson de media $s$. De las cotas por $j$ y los momentos de ese cono resulta continuidad de $J_t$ a $t$ finito. Por Parseval y traslación,

$$
\mathbb{E} B_t^0=\int J_t(\theta)\frac{d\theta}{2\pi},\qquad
\mathbb{E} C_t(n)=\int |1-e^{\mathrm{i}n\theta}|^2 J_t(\theta)
\frac{d\theta}{2\pi}.
\tag{EspR}
$$

En efecto $\sum_x\mathbb{E} p_0^x p_0^{x+n}=\sum_i \mathbb{E} p_i^0 p_i^n=K_s(n)$. Por (ProR), también para cualquier combinación lineal finita de traslaciones de $S_1-r$, la isometría y la convergencia monótona dan que la densidad espectral de los gradientes centrados es

$$
\boxed{D_r(\theta)=|1-e^{\mathrm{i}\theta}|^2J_\infty(\theta),
\qquad J_\infty=\lim_{t\to\infty}J_t.}      \tag{DenR}
$$

El valor en cero es irrelevante. La integral de $D_r$ es la varianza de un gradiente, por lo que la fórmula da una densidad integrable aun cuando $J_\infty$ tenga integral infinita.

Bajo (CU), con los parámetros de (CuR), otra condición equivalente a (Pr) es

$$
\boxed{\int_{|\theta|\ge1/N}
J_{N^{2p/(p+1)}}(\theta)\frac{d\theta}{2\pi}
\le C N^{2\alpha}\quad(N\text{ diádico}).}       \tag{FreR}
$$

Para el sentido directo basta (EspR) con la cota del corchete de un extremo. Para el inverso fijamos $N$ y en la segunda integral de (EspR) usamos $n=N$, $t=N^{2p/(p+1)}$. Las frecuencias hasta $1/N$ se dividen en bandas $1/(2m)\le|\theta|\le1/m$ con $m=2^k N$, $k\ge0$. La contribución de cada banda es a lo sumo $C (N/m)^2(2m)^{2\alpha}$ por monotonía en $t$ y (FreR) a escala $2m$. La serie suma $O(N^{2\alpha})$ porque $\alpha<1$. Por Markov resulta (ParR).

**Una cota que vale sin (BEu).** Bajo sólo (Q) en $r$, con $\ell(u)=\log(e+u)$, se tiene para $t\ge1$ y $0<|\theta|\le\theta_0$,

$$
\boxed{\mathbb{E} B_t^0\le C t/\ell(t),\qquad
D_r(\theta)\ge k |\theta|^{2/3}\ell(1/|\theta|)^{1/3}.}    \tag{BasR}
$$

Para la primera cota se repite el encaje de (ColR) con $H=\sqrt{t/\ell(t)}$, $R=\sqrt{Ht}$, $a=R/t$. La cota de [F, (MomD)] en la malla diádica da $\|\max_{|i|\le m}|Z_i|\|_4\le C(m^2/\ell(m))^{1/3}$ como en [F, sección 13]. En $2^l R\le |i|\le2^{l+1}R$ la norma es a lo sumo $C 2^{2l/3}H$, por lo que el exceso medio por encima de $a 2^l R$ es $O(2^{-l/3}H)$. Por [F, (Doo) y (Ses)] los tres premios lineales en $r,r\pm a$ centrados por sus valores de forma tienen norma en $L^2$ de orden a lo sumo $H$ para $t$ grande. Esto da $\mathbb{E}(M_t^0)^2\le C H^2$.

Para la segunda cota, por [F, (Resp)] y traslación, existe $L$ fijo con

$$
\sum_{|x-cs|> L R_s}\mathbb{E} p_0^x(s)\le j/8,\qquad
R_s=s^{3/4}\ell(s)^{-1/4},
$$

para todo $s$ grande. Como la masa media es $j$, si $|\theta| L R_s\le1/4$ la parte real de $\sum_x \mathbb{E} p_0^x(s)e^{\mathrm{i}(x-cs)\theta}$ es al menos $j/2$. Por Jensen el integrando en tiempo de $J_t(\theta)$ es al menos $j^2/4$. Esta condición vale hasta tiempo $\epsilon|\theta|^{-4/3}\ell(1/|\theta|)^{1/3}$ con $\epsilon>0$ pequeño, lo que prueba (BasR) mediante (DenR). Bajo (Q) y (BEu), la misma prueba con $R_s=s^{2/3}$ de [F, (Resp)] da $D_r(\theta)\ge k|\theta|^{1/2}$. Estas estimaciones controlan todas las frecuencias pequeñas y recuperan los minorantes de [F, (Rug)] al integrar. No dan todavía el mayorante de (FreR) con $p=3$.

## 10. Control del solapamiento desde cualquier perfil de premios

Hay una estimación uniforme en la entrada del proceso inverso. Interesa que la constante no depende del número de sitios, del diámetro del soporte ni de la oscilación de los premios. Se usa un solo puente puntual para controlar toda la martingala.

Sea $A$ un vector de premios con soporte viable finito no vacío y valores $-\infty$ fuera. Con $j=v(r)$ y $\mu_r$ el equilibrio de densidad $r$ ponemos

$$
V(A)=\mathbb{E}_{\mu_r}\max_i(A_i+h_i),\qquad
M_u(A)=V(A_u)-V(A)-ju,\qquad
B_u(A)=\int_0^u\sum_i p_i(A_{w-})^2\,dw .
$$

Aquí $h_0=0$, $A_u$ es la evolución inversa desde $A$ y $p_i(A)=V(R_i A)-V(A)$ en la notación de [E, sección 4]. Usamos que $p_i\ge0$, $\sum_i p_i=j$, y que $M$ es una martingala de corchete predecible $B$. En particular, $M$ sólo tiene saltos positivos, de tamaño a lo sumo $j$.

**Lema de un puente.** Fijemos $s>0$ y un entero $m\ge0$. Con la convención usual para $H^+$ definimos

$$
D_s=1+j+\mathbb{E}\big(sj-rm-H^+(s,m)\big)^+
+jm\,\mathbb{P}\{H(s,m)=-\infty\}.
$$

Entonces, con constantes absolutas $k>0$, $C<\infty$,

$$
\boxed{\sup_A\mathbb{E}\exp\!\left\{
k\,\frac{\sup_{0\le u\le s}|M_u(A)|}{D_s}
+k\,\frac{B_s(A)}{D_s^2}\right\}\le C .}       \tag{BmoR}
$$

Esto incluye el caso en que $A$ es aleatorio y conocido antes de revelar la losa, en esperanza condicional. En particular, para cualquier $q\ge 1$,

$$
\boxed{\sup_A\left\|\sup_{0\le u\le s}|M_u(A)|\right\|_q
\le C q D_s,\qquad
\sup_A\|B_s(A)\|_q\le C q D_s^2.}                         \tag{MomR}
$$

**Prueba.** Tomemos un perfil independiente de gradientes $\mu_r$, anclado en cero, y sea

$$
G_l=\max_i\{A_i+h_{i-l}\}.
$$

Por estacionariedad espacial $\mathbb{E} G_l=V(A)+rl$. Para cada $l$, el incremento positivo $(G_{l+1}-G_l)^+$ está acotado por la suma de los aumentos de $G_l$ al actualizar por separado cada fila del perfil $h$. En efecto, si el nuevo máximo en $G_{l+1}$ lo realiza $i$, en la actualización de $i-l$ la nueva altura alcanza al menos $h_{i-l-1}$. La esperanza de esa suma de aumentos es $j$ por la identidad de las respuestas, con los índices trasladados. En consecuencia

$$
\mathbb{E}(G_m-G_0)^+\le jm .                           \tag{DesR}
$$

Elegimos según $A,h$ un ganador $X$ de $G_m$. En la representación física de la misma losa, si hay acceso desde $X-m$ hasta $X$, se tiene

$$
\max_i\{A_i+h_i(s)\}
\ge G_m+H_{0,s}(X-m,X).
$$

Si no hay acceso usamos el minorante $G_0$ por los caminos verticales. Dado $A,h$, el premio del puente tiene la ley de $H(s,m)$ y su fallo de acceso la misma probabilidad en cualquier ubicación. Promediando primero en $h$ a relojes fijos se obtiene $V(A_s)$ a la izquierda y $V(A)+rm$ para la media de $G_m$. Por Jensen para la parte negativa, luego promediando los relojes y usando (DesR),

$$
\mathbb{E} M_s(A)^-\le
\mathbb{E}(sj-rm-H^+(s,m))^+ +jm\,\mathbb{P}\{H(s,m)=-\infty\}\le D_s .
$$

Este paso evita tomar una unión de fallos de acceso sobre los sitios del perfil.

Por centrado y la propiedad de submartingala del módulo, para toda duración $u\le s$ se tiene $\mathbb{E}|M_u(A)|\le 2D_s$. Por la propiedad fuerte de Markov, para cualquier tiempo de parada $\tau\le s$,

$$
\mathbb{E}[|M_s(A)-M_\tau(A)|\mid\mathcal{F}_\tau]\le 2D_s .
$$

La desigualdad maximal débil de Doob da probabilidad condicional a lo sumo $1/2$ de que tras $\tau$ haya una oscilación de módulo al menos $4D_s$ respecto del valor en $\tau$. Reiniciamos en el primer cruce y repetimos. Tras $l$ cruces el módulo es a lo sumo $5lD_s$ porque el sobrepaso es a lo sumo $j$. La probabilidad de que ocurran $l$ cruces antes de acabar la losa es a lo sumo $2^{-l}$. Se obtiene así el primer control exponencial, y en particular $\mathbb{E} M_s(A)^2\le C_0D_s^2$.

Por isometría y el mismo reinicio, $\mathbb{E}[B_s(A)-B_\tau(A)\mid\mathcal{F}_\tau]\le C_0D_s^2$. Como el corchete es continuo y creciente, sus cruces sucesivos de incrementos $2C_0 D_s^2$ también tienen probabilidad a lo sumo $2^{-l}$ para $l$ cruces. Esto da el segundo control exponencial. Se combinan por Cauchy–Schwarz reduciendo $k$, lo que prueba (BmoR).

**Aplicación en una escala de presión.** En las condiciones de [F, (SupPu)] con $1\le s\le(Mb^3)^{-1}$, $M\ge1$, y $c=v'(r)$ a distancia al menos una constante por $s^{-1/1000}$ del borde del intervalo de velocidades, tomamos $m=\lfloor cs\rfloor$. Por [F, (Pu)] con exponente uno y [F, (ParPu)] para el redondeo, se tiene

$$
D_s\le C(Ms)^{1/3}.                      \tag{EscR}
$$

Para $s$ grande el término de acceso es exponencialmente pequeño y para $s$ acotado basta el tope determinista del déficit. Se usa el margen espacial sólo a duración $s$.

En particular bajo (CU), a lo largo de una sucesión de [F, (Esc)] con $2\le p\le3$, $H=b^{-1}$, $t=1/\Delta_b(r)$, se obtiene para $s=t/L$, $L\ge1$ fijo,

$$
D_s\le C H L^{-1/p}.                     \tag{RecR}
$$

Se entiende para índices suficientemente avanzados según $L$, con $C$ uniforme en $L$ y en $p$. En efecto, con $m_*=\Delta_b(r)/b^p$ de la selección, se tiene $\Delta_a(x)\le2m_*a^p$ para $a\ge b$ en el intervalo y el rango de parámetros elegidos. Si $L\ge 8$ usamos $\widehat b=b(L/4)^{1/p}$ y $\widehat M=2m_*\widehat b^{p-3}$, por lo que $\widehat M\widehat b^3s=1/2$ y $(\widehat M s)^{1/3}\le C H L^{-1/p}$. Para $1\le L<8$ basta la elección de [F, sección 3] hasta tiempo $t$, usando convexidad por debajo de $b$. El margen de (EscR) está garantizado para todo $L$ fijo por [F, (Esc)].

### 10.1. Localización de la obstrucción en una banda y una losa

Se puede reducir (FreR) a una sola banda diádica. Bajo (CU), la siguiente condición es equivalente a (Pr) con el mismo $p$ para cualquier $\epsilon>0$ fijo,

$$
\boxed{\displaystyle
\int_{1/N\le|\theta|\le 2/N}
J_{\epsilon N^{2p/(p+1)}}(\theta)\frac{d\theta}{2\pi}
\le C N^{2\alpha}
\quad(N\ge1\text{ diádico}).}                     \tag{BanR}
$$

Para $p=3$, por (DenR), se trata de una cota $C/N$ para la masa de la densidad espectral de gradientes en esa banda, reteniendo solamente el pasado de duración $\epsilon N^{3/2}$. A diferencia de una cota estática de toda la densidad espectral, se pueden dejar sin estimar las energías aportadas por relojes más antiguos incluso en la misma banda.

**Un puente y el primer momento espacial.** Precisamos una estimación para la prueba. Sean $u\ge1$, $I$ finito con $0\in I$ y $x\ge\max I$. Ponemos $m_*=\max_{i\in I}(x-i)$ y

$$
D=\max_{i\in I}\left\{
\mathbb{E}(ju-rm-H^+(u,m))^++jm_*\mathbb{P}\{H(u,m)=-\infty\}
\right\},\qquad m=x-i.
$$

Con un perfil de equilibrio independiente de la losa y anclado en cero, para cada $i$ determinista,

$$
Y_i=h_x(u)-h_i(0)+r(x-i)-ju,\qquad \mathbb{E} Y_i=0,\qquad
\mathbb{E} Y_i^-\le 2D .
$$

En efecto, la media es cero por estacionariedad. Para acotar la parte negativa tomamos el puente desde $i$ en caso de acceso y usamos $h_x(u)\ge h_x(0)$ en el fallo. Esta cota vale incluso si $i$ se elige según el perfil inicial. En detalle,

$$
Y_i^-\le(ju-rm-H_{0,u}^+(i,x))^+
+\mathbf{1}_{\{H_{0,u}(i,x)=-\infty\}}\sum_{l=\min I+1}^x\eta_l(0)^+.
$$

Condicionamos en el perfil inicial. La media del primer término es a lo sumo $D$. Para el segundo usamos la máxima probabilidad de fallo de acceso y después $\mathbb{E}\eta_0^+\le j$, lo que cuesta a lo sumo $D$ más. Por tanto

$$
\boxed{\mathbb{E}_{\mu_r}|h_i+ri|\le 8D\quad(i\in I),\qquad
\mathbb{E}_{\mu_r}\max_{i\in I}(h_i+ri)\le 2D .}            \tag{UnPuR}
$$

La primera cota se obtiene restando $Y_0$ e $Y_i$. Para la segunda elegimos el índice $i$ que maximiza $h_i(0)+ri$ sólo en el perfil inicial y usamos $h_i(0)+ri=Y_0-Y_i$, con $\mathbb{E} Y_0=0$.

Aplicamos la primera parte en las escalas de (ExR). Para cada $0<\lambda\le1$ fijo, $u=\lambda t$, $B_u=H\lambda^{1/p}$ y $R_u=R\lambda^{(p+1)/(2p)}$ se tiene, en la sucesión considerada,

$$
\sup_{0\le n\le R_u}\mathbb{E}_{\mu_r}|S_n-rn|\le C B_u .         \tag{IncR}
$$

Las constantes no dependen de $\lambda$ una vez avanzada suficientemente la sucesión en función de ella. En efecto $x=\lfloor cu\rfloor$ sirve, con costo de forma $O(R_u^2/u)=O(B_u)$ y error de acceso exponencial. Para el déficit de forma a cada desplazamiento aplicamos [F, (Pu)]. Por la selección de [F, (Esc)], $\Delta_a(r')\le2m a^p$ en el intervalo elegido, para $a\ge b$ pequeño. Si $\lambda\le1/4$ tomamos $b'=b(4\lambda)^{-1/p}$ y $M'=2m(b')^{p-3}$, con $M'(b')^3u=1/2$ y $(M'u)^{1/3}\le C B_u$. Para $1/4\le\lambda\le1$ se usa la cota con corte $b/4$ de [F, sección 3]. En ambos casos los márgenes de [F, (Pu)] se cumplen por la construcción de [F, (Esc)], pues para $\lambda$ fijo $R_u/u=O_\lambda(R/t)=o(b^{1/4000})$.

**Dónde debe concentrarse la energía.** Si falla (Pr), en la sucesión de (ExR) existen constantes $0<a<A$ y $0<\delta<\tau$ independientes del índice tales que

$$
\boxed{\displaystyle
\int_{a/R\le|\theta|\le A/R}
\big(J_{\tau t}(\theta)-J_{\delta t}(\theta)\big)
\frac{d\theta}{2\pi}\ge k H^2 .}    \tag{ObsR}
$$

En efecto, para $s=\tau t$, (BmoR) y [F, (Pu)] dan $\|M_s^x\|_3\le C H$ uniformemente en $x$. Aquí $\tau$ es una constante fija y basta emplear el corte $b/(4\max(1,\tau))$ de [F, sección 3]. En particular $\int J_s\, d\theta/(2\pi)\le C H^2$. Tomemos $n=\lceil4D_0R+6\rceil$. Por (ExR) y (EspR), $\mathbb{E} C_s(n)\ge c H^2$. Para $|\theta|\le a/R$ el factor $|1-e^{\mathrm{i}n\theta}|^2$ es a lo sumo $C a^2$, por lo que la integral de $J_s$ fuera de esa región es al menos $c' H^2$ eligiendo $a$ pequeño.

Para excluir las frecuencias grandes usamos (ProR) e (IncR). Interpolando la primera y la tercera norma obtenemos

$$
\sup_{1\le l\le R_u} \mathbb{E} C_s(l)
\le C B_u^{1/2} H^{3/2}= C\lambda^{1/(2p)} H^2 .
$$

Con $L=\lfloor R_u\rfloor$, el promedio en $1\le l\le L$ de $|1-e^{\mathrm{i}l\theta}|^2$ es al menos uno si $|\theta|\ge 2\pi/L$, por la suma geométrica. Se deduce que la integral de $J_s$ en $|\theta|\ge 2\pi/L$ es a lo sumo $C\lambda^{1/(2p)} H^2$. Fijamos $\lambda$ pequeño y $A$ grande según él. Finalmente,

$$
\int J_{\delta t}\frac{d\theta}{2\pi}
=\mathbb{E} B_{\delta t}^0\le C\delta^{2/p} H^2
$$

por (BmoR) y la misma elección de parámetros de (IncR) a $\lambda=\delta$. Esto da (ObsR) al elegir $\delta$ suficientemente pequeño.

Se cubre la región de (ObsR) con una cantidad fija de bandas diádicas $1/N\le|\theta|\le2/N$ de escalas $N\asymp R$. Para cada una $\epsilon N^{2p/(p+1)}\ge\tau t$ eventualmente y $N^{2\alpha}=o(H^2)$. Por monotonía de $J$ esto contradice (BanR). La implicación de (Pr) a (BanR) se sigue de la primera identidad de (EspR).

## 11. Una sola cola en equilibrio y dos reglas de suma

Suponemos (Q) en $r$, con $v=v(r)$ y $c=v'(r)\in(0,1)$. Las constantes son uniformes en compactos interiores bajo (CU). Usamos la extensión estacionaria bilateral de [A], con $h_0(0)=0$, $\eta_i=h_{i-1}-h_i$, $f(x)=1+x^+$ y $J_i(s,t]=h_i(t)-h_i(s)$. Escribimos $J_i(t)=h_i(t)-h_i(0)$ también para $t<0$. El proceso de entrada $A=J_{-1}$ tiene la misma ley de incrementos que $J_0$ y es independiente del reloj $N_0$ completo. La estacionariedad del gradiente da $\mathbb{E} J_0(t)=vt$. Usamos que $v>\max(1,1+r)$ por $v(x)\ge1+x^+$ y $0<c<1$.

### 11.1. Transporte de las dos réplicas por la característica

Denotamos $Z_m=S((-m,0],0)-rm=h_{-m}(0)-h_0(0)-rm$ para $m\ge0$. Para $1\le p<\infty$, $\ell(t)=\log(e+t)$ y $t\ge1$,

$$
\boxed{\displaystyle
\|J_0(t)-vt-Z_{\lfloor ct\rfloor}\|_p
\le C_p B_t,\qquad B_t=\sqrt{t/\ell(t)}.}             \tag{TrQ}
$$

En particular, a tiempo $t=n/c$, las versiones espacial y temporal de (RepQ) son intercambiables, permitiendo reducir por un factor fijo la probabilidad de error en la hipótesis y aumentar el radio. En efecto el error en unidades $\sqrt n$ tiende a cero uniformemente para cada una de las dos copias. También

$$
\left|\sqrt{\operatorname{Var}J_0(n/c)/n}
-\sqrt{\operatorname{Var} S_n/n}\right|
\le C/\sqrt{\ell(n)}.                    \tag{VarQ}
$$

En la versión de (IB) con convergencia finito-dimensional, la condición equivalente es

$$
(J_0(Ts)-vTs)/\sqrt T\ \Longrightarrow\
\sqrt{c\chi}\,B(s),\qquad s\in\mathbb{R},           \tag{IBQ}
$$

con $B$ browniano bilateral estándar. Para tiempos positivos se usa (TrQ) simultáneamente en un número finito de puntos. Para listas con tiempos negativos se desplaza el origen al menor tiempo y se resta el valor en el antiguo origen, por estacionariedad de los incrementos en ambos ejes. Las sumas en la dirección espacial inversa cambian el signo y el sentido del parámetro, lo que preserva la ley browniana. Si se dispone de (BE) en $r$, las dos convergencias se extienden a la topología uniforme en compactos usando interpolación. En efecto (TrQ) da $\|J_0(t)-vt\|_p\le C_p\sqrt t$ para $t\ge1$, y basta el criterio de Kolmogórov con $p>2$. El error de interpolar a tiempos enteros es despreciable en probabilidad tras dividir por $\sqrt T$ por monotonía de $J_0$, unión y el momento de orden $p$ en una unidad.

**Demostración de (TrQ).** Sea $m=\lfloor ct\rfloor$, $Y=J_0(t)-vt-Z_m$, $R_t=\sqrt{tB_t}$ y $a=B_t/R_t$. Para la parte negativa de $Y$ usamos el camino de la semilla desde $-m$ hasta cero. Como en [F, (PuAmp)], la demostración de [F, (ConSes)] con parámetro $M$ desde una constante hasta $\ell(t)$ da

$$
\mathbb{P}\{Y<-C M^2 B_t\}\le C e^{-dM^2}
$$

para $t$ grande. En efecto el error de la losa $j$ se acota por $C\exp(-d M^2 p_*^{-j/12})$ con $p_*<1$ la razón geométrica en esa prueba. Allí donde se pierde $\sqrt{\ell(t)}$ en el exponente se tiene $p_*^{-j}\ge t^{1/4}$. La falta de acceso del tramo final cuesta $O(e^{-d t^{1/5}})$. Integramos y tratamos el resto por Cauchy–Schwarz, usando $Y^-\le vt+|Z_m|$ y [F, (MomD)].

Para la parte positiva, sea $X_j=h_{-m+j}(0)-h_{-m}(0)+rj$. Al separar los orígenes respecto de $-m$ y cambiar la pendiente hacia el lado que penaliza el desplazamiento,

$$
Y\le\max_{\pm}\{W_t^0(r\pm a)-tv(r\pm a)\}
+Cta^2+a+\sup_j\{|X_j|-a|j|\}.
$$

La parte positiva del máximo de los dos premios tiene norma $O_p(B_t)$ por [F, (Doo)] y $\mathbb{E} W_t^0(x)\le tv(x)$. Para cada $q>\max(4,3p)$, [F, (MomD)] por mallas diádicas da

$$
\left\|\max_{|j|\le l}|X_j|\right\|_q
\le C_q(l^2/\ell(l))^{1/3},\qquad l\ge1 .
$$

En efecto a nivel $k$ el máximo de los incrementos cuesta un factor relativo $C2^{k/q-2k/3}(1+k)^{1/3}$, sumable. En la caja de radio $R_t$ se obtiene $O_q(B_t)$ y en el anillo de radios $2^j R_t,2^{j+1}R_t$ la norma sin penalizar es $O_q(2^{2j/3}B_t)$. Para la parte positiva tras descontar $2^j B_t$ se usa $((x-u)^+)^p\le x^q/u^{q-p}$ para $x\ge0,u>0$. La suma de los momentos resultantes es $O_p(B_t^p)$, ya que $p-q/3<0$. Esto prueba (TrQ).

Necesitaremos también una cota a desviaciones lineales. Para todo $\epsilon>0$ fijo,

$$
\mathbb{P}\{|J_0(t)-vt|>\epsilon t\}\le C_\epsilon e^{-d_\epsilon t}.
\tag{LinQ}
$$

Para el minorante usamos el mismo camino de semilla, [C, (Pto)] a tolerancia lineal, y [F, (EspD)] para $Z_m$. Para el mayorante se restringen los orígenes a $[-3t,0]$ salvo error exponencial por el cono de Poisson. En ese intervalo se usa [F, (EspD)] y unión para que el perfil difiera de la recta en a lo sumo $\epsilon t/2$. Para el máximo desde la recta basta [C, (Gauss)].

### 11.2. Memoria de la cola y genealogía de las unidades

Para una entrada $A$ y un reloj independiente $N$ ponemos

$$
U_N A(t)=\sup_{s\in N,\ s\le t}\{A(s)+1+N(s,t]\},\qquad
F(t)=f(\eta_0(t))=1+(A(t)-U_{N_0}A(t))^+ .
$$

La segunda igualdad es [A, (Cola)]. Si se reinicia la cola a tiempo $t-L$ con altura de salida igual a la entrada allí, el valor $F^{(L)}(t)$ es función sólo de los incrementos de entrada y del reloj en $(t-L,t]$. Para $L\ge1$,

$$
\mathbb{P}\{F^{(L)}(t)\ne F(t)\}\le C e^{-dL},\qquad
\|F^{(L)}(t)-F(t)\|_p\le C_p e^{-d_p L}.                    \tag{MemQ}
$$

En efecto la fórmula de máximo desde $t-L$ muestra que la igualdad de alturas está garantizada por

$$
J_0(t-L,t]>N_0(t-L,t]+\eta_0(t-L)^+ .
$$

Para que falle se paga una desviación lineal por $v>1$, (LinQ), la cola de Poisson y la exponencial del gradiente. El momento se sigue por Hölder, ya que $F^{(L)}(t)\le1+A(t)-A(t-L)$ y los momentos de los incrementos en una unidad son finitos por compensación y los momentos de $f$. Por ejemplo se puede usar Hölder en la suma de marcas, Cauchy–Schwarz y la fórmula de compensación para las potencias de cada salto.

Hay también una propiedad espacial. Interpretamos $\eta_i^+$ como unidades disponibles y $\eta_i^-$ como deuda. En cada marca se pasan todas las unidades disponibles a la derecha, se añade una nueva al envío y se deja una unidad más de deuda en el sitio emisor. En el receptor se cubren primero sus deudas y se conservan las unidades restantes. En cada lote cancelamos primero las unidades de menor etiqueta, según la regla que sigue. Cada unidad que sigue disponible viaja en la siguiente marca del sitio donde está.

En Palm de una marca de la fila cero, sea $K$ el número total de envíos de su unidad nueva, incluido el primero. Entonces

$$
\mathbb{P}_*\{K\ge k\}\le C e^{-d k},\qquad
\mathbb{E}_* K=v .                                 \tag{GenQ}
$$

La etiqueta de una unidad es un nivel entero de altura. En $i$ son disponibles los niveles de $(h_i,h_{i-1}]$. En la marca de $i$ se envía el intervalo de niveles desde la altura anterior más uno hasta la nueva, que añade precisamente un nivel por encima de los disponibles. En $i+1$ se cancelan de ese lote los niveles menores o iguales a $h_{i+1}$. Así cada nivel que se sigue pasando mantiene su etiqueta, aunque en la espera lleguen nuevas unidades.

Insertamos una marca en cero a tiempo cero. Toda etiqueta que salga allí es a lo sumo $f(\eta_0(0-))$ con la altura anterior anclada en cero. Para que alguna se envíe por $k$-ésima vez contando ese envío, debe pasar por las primeras marcas sucesivas de $1,\ldots,k-1$. Al llegar a $k-1$ a tiempo $\tau$, el de la marca seleccionada de $k-2$, su etiqueta debe superar la altura en $k-1$. Para $k\ge3$, $\tau$ tiene ley gamma de forma $k-2$ y tasa uno. Fijamos $\epsilon>0$ con $(1-\epsilon)v>r$. Salvo probabilidad $C e^{-dk}$, $\tau\ge (1-\epsilon)k$ y en el sistema original sin inserción

$$
h_{k-1}((1-\epsilon)k)
=h_{k-1}(0)+J_{k-1}((1-\epsilon)k)\ge d' k
$$

para $d'>0$ pequeño por (LinQ) y [F, (EspD)]. Usamos sólo monotonía temporal y respecto de la inserción, sin condicionar en $\tau$. La cola exponencial de $f$ prueba el minorante de la velocidad de desaparición, incluso para el lote completo.

Por Cauchy–Schwarz, la esperanza del número de etiquetas del lote que sobreviven al menos $k$ envíos contando el actual es también $O(e^{-d k})$. Por conservación de masa entre eventos esto acota la intensidad de envíos de unidades con al menos $k-1$ predecesores. En detalle, desde cada marca y por cada etiqueta del lote se envía un punto a su envío número $k$ si existe. Los lotes sucesivos en una fila son disjuntos en niveles. Por tanto cada envío con esos predecesores recibe un único punto por tal etiqueta. Por estacionariedad en filas y tiempo las masas medias enviadas y recibidas por fila y unidad de tiempo coinciden, sumando por desplazamientos entre celdas de tiempo uno. Se descartan así genealogías infinitas. Finalmente se envía desde cada marca un punto a cada envío de su unidad nueva, incluido el de nacimiento. La intensidad recibida es $\mathbb{E} F=v$. La enviada es $\mathbb{E}_*K$, lo que concluye (GenQ).

Una consecuencia cuantitativa es que en una ventana temporal de longitud $T$ en una fila, la probabilidad de que haya un envío con antepasado a distancia al menos $k$ es $O(T e^{-dk})$. Esto controla el origen físico de las unidades. Las deudas que deciden qué etiquetas se cancelan siguen dependiendo de la entrada, de modo que truncar genealogías no da independencia de dos ventanas.

### 11.3. El compensador proyectado y sus correlaciones

Sea $\mathcal{A}$ la historia completa de los incrementos de entrada $A$ y definamos

$$
q(t)=\mathbb{E}[F(t)\mid\mathcal{A}]
=1+\mathbb{E}_N[(A(t)-U_N A(t))^+],\qquad
C_q(s)=\operatorname{Cov}(q(0),q(s)).
$$

Para $C_F$ usamos la misma notación con $F$ en lugar de $q$. El proceso $q$ es un funcional causal de una sola corriente. Por independencia del reloj y compensación a entrada dada,

$$
\mathbb{E}[J_0(T)\mid\mathcal{A}]=\int_0^T q(s)\,ds,\qquad
\left\|J_0(T)-\int_0^T q(s)\,ds\right\|_p\le C_p .              \tag{ProQ}
$$

La segunda cota es uniforme en $T$, pues $J_0(T)-A(T)=\eta_0(0)-\eta_0(T)$. Más precisamente,

$$
0\le \operatorname{Var}J_0(T)-2\int_0^T(T-s)C_q(s)\,ds
\le 4\operatorname{Var}\eta_0.
$$

Así en (TrQ) se puede sustituir $J_0(t)$ por esa integral sin alterar el orden del error.

Para $s>0$ sea $F^{+}(s)$ la tasa instantánea tras insertar una marca en el origen en tiempo cero y dejar los demás relojes iguales. Ponemos

$$
m_2=\mathbb{E} F(0)^2,\qquad
R(s)=\mathbb{E}[F(0)(F(s)-F^{+}(s))],\qquad
D(s)=C_F(s)-C_q(s).
$$

Entonces

$$
\boxed{\begin{gathered}
0\le R(s),D(s)\le C e^{-d s},\\
\int_0^\infty R(s)\,ds=m_2,\qquad
\int_0^\infty D(s)\,ds=m_2/2 .
\end{gathered}}                                                   \tag{SumQ}
$$

Para ello, la marca añadida sube el perfil en el sitio cero en $F(0)$, manteniendo la entrada. La diferencia de alturas permanece no negativa y en cada marca posterior disminuye precisamente en la diferencia de tasas inmediatamente anteriores. Para sobrevivir hasta $s$ es necesario $J_0(s)\le N_0(0,s]+F(0)$ por la fórmula de la cola. Así $R(s)$ tiene el signo y la cota declarados, por (LinQ), $v>1$ y Hölder. Multiplicando la diferencia de alturas por $F(0)$ y compensando sus descensos se obtiene la primera integral al dejar $s\to\infty$.

Por otra parte $D(s)$ es la media de la covarianza condicional dada $\mathcal{A}$. Las dos tasas son decrecientes al añadir marcas al reloj de salida, pues aumenta la altura de salida con entrada fija. La asociación de Poisson da la no negatividad, por ejemplo aplicándola primero a reinicios finitos y pasando al límite por (MemQ). Si sustituimos $F(s)$ por $F^{(s)}(s)$ la covarianza condicional es cero, pues ahora se usan relojes disjuntos. El error es exponencialmente pequeño por (MemQ).

Para calcular la segunda integral usamos Mecke en dos marcas ordenadas del sitio cero. La primera modifica el tamaño del envío en la segunda, de modo que

$$
\operatorname{Var}J_0(T)
=m_2 T+2\int_0^T(T-s)\{C_F(s)-R(s)\}\,ds .
$$

Al restar la varianza del compensador proyectado en (ProQ), dividir por $T$ y pasar al límite se obtiene $m_2+2\int(D-R)=0$. Esto da (SumQ). En particular el error de varianzas de (ProQ) tiene límite con velocidad exponencial,

$$
\operatorname{Var}J_0(T)
=2\int_0^T(T-s)C_q(s)\,ds
+2\int_0^\infty s(R(s)-D(s))\,ds+O(e^{-dT}).          \tag{DefQ}
$$

### 11.4. Un único observable de entrada en ventanas logarítmicas

A tiempo $t$ y longitud $L\ge1$ definimos

$$
Q_L(t)=\min\{K L,\mathbb{E}[F^{(L)}(t)\mid\mathcal{A}]\}
$$

con $K$ fijo grande. Es una función creciente de la medida de llegadas $dA$ en $(t-L,t]$. En efecto, al restar del valor actual de $A$ cada candidato del máximo de salida se obtiene un incremento de la entrada menos una función del reloj, y se toma el mínimo. Además

$$
\|Q_L(t)-q(t)\|_p\le C_p e^{-d_p L}
$$

por Jensen, (MemQ) y la cola exponencial de $F$. Por tanto con $L(s)=K'\log(e+s)$, $K'$ fijo suficientemente grande,

$$
C_q(s)=\operatorname{Cov}(Q_{L(s)}(0),Q_{L(s)}(s))
+O((1+s)^{-3}).
$$

Bajo (CU), por (VarQ), (DefQ) y [F], una condición necesaria y suficiente para (BEu) es, localmente uniforme en las pendientes,

$$
\boxed{\displaystyle\sup_{T\ge1}
\int_0^T(1-s/T)\operatorname{Cov}
(Q_{L(s)}(0),Q_{L(s)}(s))\,ds <\infty.}           \tag{VenQ}
$$

Sólo se requiere cota superior de la integral con signo. Si la integral de $C_q$ converge absolutamente, la susceptibilidad espacial existe y vale

$$
\lim_{n\to\infty}\operatorname{Var}(S_n)/n
=\frac{2}{c}\int_0^\infty C_q(s)\,ds .
$$

Para (VenQ) sería suficiente una cota $O((1+s)^{-1-\epsilon})$ para el exceso sobre el producto de probabilidades de dos sucesos crecientes, uno en cada ventana de incrementos de $A$, uniformemente en sus umbrales. En efecto se integra sobre los dos niveles de $Q_{L(s)}$ pagando un factor $K^2L(s)^2$. Esta independencia cuantitativa a través de la entrada no se deduce de (MemQ) ni de (GenQ).

### 11.5. La separación exacta en un tándem arbitrario

Para $k\ge1$ sean $\mathcal{A}_k$ la historia de la corriente $J_{-k}$, $\mathcal{F}_k$ la de todos los relojes de las filas $i\le-k$ en tiempos bilaterales, $S^{[k]}(s)=h_{-k}(s)-h_0(s)$ y

$$
q_k(s)=\mathbb{E}[F(s)\mid\mathcal{A}_k],\qquad
K_k=\mathbb{E}\operatorname{Var}(S^{[k]}(0)\mid\mathcal{A}_k).
$$

Así $q_1=q$. Por [A], el gradiente es función de los relojes pasados y la evolución es unilateral. En particular $\mathcal{A}_k\subset\mathcal{F}_k$ salvo eventos nulos. Para justificar este último punto, se parte a tiempo $-T$ del equilibrio y se condiciona el gradiente en una fila en tiempo cero a los relojes de la losa. Por unilateralidad la esperanza condicionada sólo usa filas iguales o inferiores. El límite martingala de cada indicador recupera el gradiente por [A]. Se aplica en tiempos racionales y luego a toda la corriente. Además la recursión (Cola) de [A] a través de las $k$ filas independientes muestra que para $F$ y $S^{[k]}$ el condicionamiento en $\mathcal{A}_k$ se puede reemplazar por el condicionamiento en $\mathcal{F}_k$.

Por conservación y (TrQ) con ancla inicial en $-k/c$,

$$
\begin{aligned}
S^{[k]}(0)-rk
&=J_{-k}(-k/c,0]-vk/c+O_{L^p}(\sqrt{k/\ell(k)}),\\
0\le K_k&\le C k/\ell(k).
\end{aligned}                                                     \tag{PreQ}
$$

Por tanto el error al reemplazar $S^{[k]}(0)$ por su predicción dada sólo la corriente de entrada es $o_{L^p}(\sqrt k)$, localmente uniforme bajo (CU). Esta predicción basta en (RepQ).

Para todo $T>0$ se tiene

$$
\begin{aligned}
0\le \operatorname{Var}J_0(T)
-\operatorname{Var}\int_0^T q_k(s)\,ds
&=\mathbb{E}\operatorname{Var}(S^{[k]}(T)-S^{[k]}(0)\mid\mathcal{F}_k)
\le 4K_k .
\end{aligned}                                                      \tag{TanQ}
$$

La igualdad usa de nuevo compensación condicional y la conservación entre filas. Cuando $T\ge C_0 k$ la expresión de (TanQ) es $2K_k+O(e^{-dT})$. Para probarlo reemplazamos a tiempo cero las alturas en las $k$ filas de salida por la altura de la entrada en $-k$, dejando fija desde ese tiempo toda la trayectoria de entrada. El valor nuevo de $S^{[k]}(T)$ es condicionalmente independiente de $S^{[k]}(0)$ dada $\mathcal{F}_k$. Ambos valores finales coinciden si ningún candidato desde esas $k$ filas iniciales alcanza el premio original en la punta.

En efecto, salvo probabilidad $Ce^{-dT}$, la altura original en la punta respecto de $h_0(0)$ supera $(1+3\delta)T$ para $\delta>0$ pequeño fijo, por (LinQ). Por [F, (EspD)] y unión, todas las alturas iniciales en ambas versiones están a distancia menor que $\delta T$ de $h_0(0)$ si $C_0$ es grande. Para cobrar $m=\lceil(1+\delta)T\rceil$ marcas desde la punta sin llegar a la entrada basta considerar a lo sumo $\sum_{j=0}^k\binom mj$ palabras de decisiones. Para cada una la probabilidad de poder cobrar esas marcas es $\mathbb{P}\{\operatorname{Pois}(T)\ge m\}$, por la exploración inversa a tiempos exponenciales independientes. Escogiendo $C_0$ grande la unión sigue costando $Ce^{-dT}$. Así se obtiene el reemplazo en $L^2$ con error exponencial reduciendo $d$, ya que la contracción del máximo acota la diferencia por la máxima discrepancia inicial, de cuarto momento a lo sumo polinómico en $k$. Esto prueba la fórmula para (TanQ) por Cauchy–Schwarz. Para $k=1$, comparando con (DefQ), resulta en particular

$$
\int_0^\infty s(R(s)-D(s))\,ds
=\mathbb{E}\operatorname{Var}(\eta_0(0)\mid\mathcal{A}).
$$

Por anidamiento, $K_k$ es no decreciente en $k$, tomando $T\to\infty$ en (TanQ). Para cada $k\ge1$, la contribución de una fila adicional al compensador proyectado es exactamente una diferencia temporal. En efecto si $P_k X=\mathbb{E}[X\mid\mathcal{F}_k]-\mathbb{E}[X\mid\mathcal{F}_{k+1}]$ y $B_k(s)=P_k S^{[k+1]}(s)$, entonces

$$
\int_0^T(q_k-q_{k+1})(s)\,ds=B_k(0)-B_k(T),\qquad
\mathbb{E} B_k(0)^2=K_{k+1}-K_k .                                       \tag{FilQ}
$$

La primera identidad se obtiene aplicando $P_k$ a la conservación desde $-k-1$. La segunda es Pitágoras, ya que $S^{[k+1]}-S^{[k]}$ es medible en $\mathcal{F}_k$ en cada instante. Por trivialidad de la cola de los relojes independientes en la dirección espacial, $\mathbb{E}[J_0(T)\mid\mathcal{F}_l]\to vT$ en $L^2$ cuando $l\to\infty$. Por consiguiente

$$
\operatorname{Var}\int_0^T q_k(s)\,ds
=\sum_{l\ge k}\mathbb{E}|B_l(T)-B_l(0)|^2 .
$$

En particular, tomando $k=\lceil T\rceil$ se descarta toda la franja de los primeros $\lceil T\rceil$ relojes de fila con error $O(T/\ell(T))$ en la varianza de la corriente. Para cerrar (BEu) bastaría y sería necesario, bajo (CU), acotar la última serie en ese corte por $CT$. La cota individual $4(K_{l+1}-K_l)$ se puede sumar en una franja de longitud comparable con $T$, pero no da el control de todas las filas más lejanas.

### 11.6. Una longitud por corona y dos salidas con la misma entrada

Aquí suponemos (CU) y $2\le p\le3$. En la fila de entrada $-m$ tomamos una sola corriente estacionaria. A partir de ella construimos dos tándems con relojes independientes en las $m$ filas siguientes. La fórmula (Cola) de [A] produce dos muestras condicionalmente independientes de $S^{[m]}(0)$ dada $\mathcal{A}_m$. Escribimos

$$
p_m(z)=\mathbb{P}\{|S^{[m]}(0)-\widetilde S^{[m]}(0)|>z\}.
$$

Estas réplicas comparten también la evolución de la entrada durante todo el pasado. Sus centros condicionales pueden ser aleatorios.

**Teorema.** Son equivalentes las tres condiciones siguientes, entendidas localmente uniformes en las pendientes.

1. $\Delta_b(r)\le C b^p$.

2. $K_m\le C m^{2/p}$ para $m\ge1$.

3. Para algún $D<\infty$, en cada corona diádica $[N,2N]$ suficientemente grande existe al menos un entero $m$ tal que

$$
\boxed{p_m(Dm^{1/p})\le\delta_0 .}         \tag{DosQ}
$$

El nivel de error $\delta_0>0$ se elige suficientemente pequeño según el compacto y las constantes de forma, antes de fijar $D$. La longitud permitida puede depender de la pendiente. En particular la escala para $p=3$ es $m^{1/3}$ con entrada común, frente a $\sqrt m$ con entradas independientes en [F, (RepQ)]. La cota de (PreQ) indica la mejora que se necesitaría sobre el control directo por la característica.

**La presión implica el segundo momento condicional.** En (TrQ) y (PreQ) se reemplaza $B_t$ por $t^{1/p}$, con $R_t=\sqrt{t B_t}$ y $a=B_t/R_t$. Para la parte negativa de $Y$ se usa [F, (Pu)] en el desplazamiento redondeado, con parámetro inferior $b=\epsilon t^{-1/p}$ y $M=C_0 b^{p-3}$, escogiendo $C_0$ grande y luego $\epsilon$ pequeño. La falta de acceso se descarta con la cola exponencial de Poisson y Cauchy–Schwarz. Para los máximos de las dos pendientes vecinas basta el momento a parámetro $t^{-1/p}$, de costo acotado por la hipótesis de presión. Para el perfil inicial la cota [F, (EspP)] da norma de orden $q$ a lo sumo $C_q l^{2/(p+1)}$ en la caja de radio $l$ por el mismo argumento diádico. Como $R_t^{2/(p+1)}=B_t$ y $2/(p+1)\le2/3$, la penalización exterior funciona sin cambio. Aplicando el resultado en norma dos se obtiene la segunda condición. Por Chebyshev esta última da la tercera para todo $\delta_0>0$, pues la diferencia de las dos réplicas tiene segundo momento $2K_m$.

**Una propiedad de las réplicas anidadas.** Para $1\le l\le m$,

$$
p_l(2z)\le2p_m(z).                     \tag{AniQ}
$$

En efecto, condicionando en $\mathcal{F}_l$ se toman dos muestras independientes de las últimas $l$ filas. La diferencia de sus sumas de longitud $m$ coincide con la de longitud $l$. Agregamos una tercera muestra que sólo comparte con ellas $\mathcal{F}_m$ y es condicionalmente independiente del par dado $\mathcal{F}_m$. Cada comparación con la tercera tiene ley de longitud $m$ y se usa la desigualdad triangular. Así (DosQ) da en cada longitud $l$ suficientemente grande el error $2\delta_0$ a radio $4D l^{1/p}$, tomando como $N$ la primera potencia de dos mayor o igual que $l$.

**Una excedencia de la semilla entre dos puntos fijos.** Si falla la primera condición, tomamos la sucesión de [F, (Esc)], de parámetros $b,r$, y escribimos

$$
H=b^{-1},\qquad t=1/\Delta_b(r),\qquad
R=\sqrt{Ht},\qquad t^{1/p}=o(H),\qquad R=o(t).
$$

Existen constantes fijas $\tau,z,\pi>0$ y enteros deterministas $n=c\tau t+O(R)$ tales que, poniendo $s=\tau t$,

$$
\mathbb{P}\{H_{0,s}(-n,0)+rn-sv(r)\ge zH\}\ge\pi .          \tag{PunQ}
$$

Aquí $H_{0,s}$ es el premio de un camino, con valor $-\infty$ al faltar acceso. Precisamos el paso desde extremo libre. La primera parte de la prueba de [F, (UniQ)], anterior al uso de cualquier cuantil, da con probabilidad $\pi_1>0$ un premio lineal superior a la forma en $z_1 H$, con destino cero, duración $\tau_1t$ y origen a distancia a lo sumo $D_1 R$ de $-c\tau_1t$. Se antepone una losa de duración $\epsilon t$. Dividimos la ventana de orígenes en intervalos de longitud $\lceil\epsilon^{2/3}R\rceil$, con $\epsilon>0$ pequeño fijo. Algún intervalo determinista retiene una fracción positiva fija de la probabilidad. Tomamos $-n$ el entero más cercano al centro de ese intervalo menos $c\epsilon t$. El camino elegido en la losa principal usa sólo sus relojes. Por [F, (Pu), (ParPu)] a tiempo $\epsilon t$ en la sucesión elegida, la probabilidad condicional de conectar desde $-n$ con pérdida a lo sumo

$$
C\epsilon^{1/3}H+C(1+\epsilon^{2/3}R)^2/(\epsilon t)
\le C'\epsilon^{1/3}H
$$

es al menos $1/2$ para $t$ suficientemente grande. Las constantes son independientes de $\epsilon$ por la elección con $A=1$ en [F, (Esc)] para el puente corto. Tomando $\epsilon$ pequeño obtenemos (PunQ) con $z=z_1/2$ y $\tau=\tau_1+\epsilon$. El evento de (PunQ) se puede leer exclusivamente en las filas $-n,\ldots,0$, por dirección de los caminos.

**Contradicción con el cuantil de entrada común.** Sea $m=n+1$ y

$$
Y=h_0(s)-h_{-n}(0)+rn-sv(r),\qquad \mathbb{E} Y=0 .
$$

Tenemos $\mathbb{P}\{Y\ge zH\mid\mathcal{F}_m\}\ge\pi$ por (PunQ) e independencia. Además $\|Y^-\|_2\le C H$ por el camino entre esos mismos puntos, [F, (Pu), (ParPu)] a tiempo $\tau t$ y $|n-cs|=O(R)$. En la falta de acceso se usa la altura inicial en cero y la cola exponencial de la excepción independiente del perfil inicial. En particular,

$$
\pi z^2 H^2\le \mathbb{E}\operatorname{Var}(Y\mid\mathcal{F}_m)
\le 2K_m+2K_1 .                        \tag{NecQ}
$$

La primera cota resulta de tomar la media de $\pi(zH-\mathbb{E}[Y\mid\mathcal{F}_m])_+^2$ y usar Jensen. La segunda se sigue de

$$
Y=J_{-m}(s)-S^{[m]}(s)+\eta_{-n}(0)+rn-sv(r)
$$

y la estacionariedad. Para trabajar sólo con (DosQ), sea $\widetilde Y$ una réplica condicional dada $\mathcal{F}_m$. El primer término se cancela en la diferencia y el gradiente aislado es ajustado uniformemente. Por (AniQ) y $m^{1/p}=o(H)$ se tiene

$$
\begin{aligned}
\pi\mathbb{P}\{Y<zH/2\}
&\le\mathbb{P}\{Y<zH/2,\ \widetilde Y\ge zH\}\\
&\le\mathbb{P}\{|Y-\widetilde Y|>zH/2\}\le 2\delta_0+o(1).
\end{aligned}
$$

Si $q=\mathbb{P}\{Y<zH/2\}$, Cauchy–Schwarz da $0=\mathbb{E} Y/H\ge z(1-q)/2-C\sqrt q$, imposible para $\delta_0$ suficientemente pequeño. Esto concluye el teorema.

### 11.7. Dos futuros independientes desde un mismo perfil

Se toma una sola muestra del perfil estacionario $\eta(0)$ y, a partir de cero, dos familias independientes de relojes, ambas independientes del perfil. Definimos

$$
\mathcal{V}(t)=\mathbb{E}\operatorname{Var}(J_0(t)\mid\eta(0))
=\tfrac12\mathbb{E}|J_0(t)-\widetilde J_0(t)|^2,\qquad
d_t(z)=\mathbb{P}\{|J_0(t)-\widetilde J_0(t)|>z\}.
$$

La diferencia cancela toda la contribución del perfil a la media condicional. El tiempo y la longitud del tándem se corresponden con factor $c$ incluso si se desconoce el orden de la varianza.

**Comparación.** Bajo (Q), fijemos $0<\epsilon<\min(c,1-c)$ y pongamos $m_-=\lfloor(c-\epsilon)t\rfloor$, $m_+=\lceil(c+\epsilon)t\rceil$. Existen $C,d>0$ dependientes de $\epsilon$ tales que, para todo $t$ suficientemente grande y todo $z\ge0$,

$$
\boxed{\begin{aligned}
K_{m_-}-Ce^{-dt}&\le\mathcal{V}(t)\le K_{m_+}+Ce^{-dt},\\
p_{m_-}(2z)&\le2d_t(z)+Ce^{-dt},\\
d_t(2z)&\le2p_{m_+}(z)+Ce^{-dt}.
\end{aligned}}                                                    \tag{FutQ}
$$

En particular, para $a,\gamma>0$, se tiene $K_m\sim a m^\gamma$ si y sólo si $\mathcal{V}(t)\sim a(ct)^\gamma$. En la dirección inversa se aplica la comparación en los dos tiempos $m/(c\pm\epsilon)$ y luego se hace $\epsilon\downarrow0$.

**Localización.** Salvo probabilidad $Ce^{-dt}$, todo origen óptimo $-n$ en el cálculo de $h_0(t)$ satisface $|n-ct|<\epsilon t$. En efecto, como en (LinQ), se puede exigir simultáneamente que $n\le3t$ para todo origen accesible, $|h_{-n}(0)-rn|\le\delta t$ en ese intervalo, $J_0(t)\ge(v-\delta)t$ y $W_t^0(r\pm u)\le(v(r\pm u)+\delta)t$ por [C, (Gauss)]. Si $n\ge(c+\epsilon)t$, el premio con su altura inicial se acota por $W_t^0(r+u)-un+\delta t$. Si $n\le(c-\epsilon)t$, se usa $W_t^0(r-u)+un+\delta t$. En ambos casos (Q) da a lo sumo $(v+Ku^2-u\epsilon+2\delta)t$, inferior al premio óptimo al tomar primero $u>0$ pequeño y luego $3\delta<u\epsilon-Ku^2$.

**Dos maneras de revelar la frontera.** Sea $\mathcal{H}_0$ la historia de todos los relojes hasta cero y $\mathcal{G}_m=\mathcal{H}_0\vee\mathcal{F}_m$. La ley condicional de $J_0(t)$ dada $\mathcal{H}_0$ depende sólo de $\eta(0)$. Por conservación,

$$
S^{[m]}(t)+J_0(t)=S^{[m]}(0)+J_{-m}(t)
\quad\text{es medible en }\mathcal{G}_m .
$$

En consecuencia,

$$
U_m(t):=\mathbb{E}\operatorname{Var}(J_0(t)\mid\mathcal{G}_m)
=\mathbb{E}\operatorname{Var}(S^{[m]}(t)\mid\mathcal{G}_m)
\le\min\{\mathcal{V}(t),K_m\}.
$$

La última cota usa estacionariedad y la equivalencia de condicionar la salida en $\mathcal{F}_m$ o en la trayectoria de entrada. Además, las diferencias absolutas de las réplicas de ambas variables dadas $\mathcal{G}_m$ tienen la misma ley.

Para $m=m_+$, restrinjamos el máximo que define $J_0(t)$ a los orígenes $-m+1,\ldots,0$. El valor restringido coincide con el original salvo probabilidad exponencialmente pequeña y está entre cero y $J_0(t)$. Su ley condicional dada $\mathcal{G}_m$ es la misma que dada $\mathcal{H}_0$, pues los relojes futuros empleados son independientes de $\mathcal{G}_m$.

Para $m=m_-$, usemos en cambio la primera marca con la que se pasa de la fila $-m$ a la $-m+1$. Definimos

$$
\widehat S=J_{-m}(t)-
\max_{u\in N_{-m+1}\cap(0,t]}
\{J_{-m}(u)+1+H_{u,t}(-m+1,0)\},
$$

con máximo cero si no hay continuación accesible. El premio $H_{u,t}$ sólo cuenta marcas posteriores a $u$. El máximo calcula la altura final relativa a $h_{-m}(0)$ entre caminos que cruzan ese enlace, cuando existen. Por localización $\widehat S=S^{[m]}(t)$ salvo probabilidad exponencialmente pequeña. Esta vez la ley de $\widehat S$ dada $\mathcal{G}_m$ coincide con la ley dada $\mathcal{F}_m$, ya que la entrada está fijada y sólo se usan relojes futuros de las últimas $m$ filas.

Ambos reemplazos cuestan $O(e^{-dt})$ en $L^2$ reduciendo $d$. Basta Cauchy–Schwarz y los cuartos momentos de crecimiento polinómico por estacionariedad de los gradientes y de los incrementos de corriente, pues el máximo en $\widehat S$ se acota por $J_{-m}(t)+1+\sum_{i=-m+1}^0 N_i(0,t]$. Por Pitágoras, $\mathcal{V}(t)-U_{m_+}(t)$ y $K_{m_-}-U_{m_-}(t)$ son los cuadrados de las normas de las respectivas diferencias de proyecciones. En cada diferencia el reemplazo tiene proyecciones idénticas. Esto prueba la primera línea de (FutQ).

Para las otras dos, al sustituir una variable en una pareja condicional, el costo en probabilidad es a lo sumo dos veces la probabilidad de discrepancia. Así, para $m_+$, el error al pasar de $\mathcal{H}_0$ a $\mathcal{G}_m$ en la cola de la diferencia de corrientes es exponencial, uniformemente en el umbral. Para $m_-$ vale lo mismo al pasar de $\mathcal{F}_m$ a $\mathcal{G}_m$ en la diferencia de sumas. Finalmente, para cualquier variable y dos campos anidados, la cola a radio $2z$ al compartir el campo mayor es a lo sumo dos veces la cola a radio $z$ al compartir el menor, por la tercera copia de (AniQ). Aplicado a las corrientes para $m_-$ y a las sumas para $m_+$ da (FutQ).

**Criterio temporal.** Bajo (CU) y para $2\le p\le3$, son equivalentes, localmente uniformemente,

1. $\Delta_b(r)\le C b^p$.

2. $\mathcal{V}(t)\le Ct^{2/p}$ para $t\ge1$.

3. Para algún $D<\infty$, en cada corona diádica $[N,2N]$ suficientemente grande hay un tiempo $t$ tal que $d_t(Dt^{1/p})\le\delta_1$.

Aquí basta tomar $0<\delta_1<\delta_0/4$ con $\delta_0$ de (DosQ). En efecto, la equivalencia de las dos primeras condiciones resulta de (FutQ) y del criterio para $K_m$. La segunda implica la tercera por Chebyshev. Si $s\le t$, podemos compartir además los relojes hasta $t-s$. La diferencia resultante a tiempo $t$ tiene la ley de la diferencia a tiempo $s$ por estacionariedad. Por la tercera copia, $d_s(2z)\le2d_t(z)$. Así la tercera condición da $d_s(4Ds^{1/p})\le2\delta_1$ para todo $s$ suficientemente grande, tomando la primera potencia de dos mayor o igual que $s$ como extremo izquierdo de la corona. Usando $s=m/(c-\epsilon)$ en (FutQ) se obtiene (DosQ) para todo $m$ grande, con radio aumentado por un factor uniforme en el compacto. En particular para $p=3$ basta controlar un cuantil de la diferencia de las dos alturas a escala $t^{1/3}$, sin conocer el centro condicional.

## 12. Mezcla con el exterior y un criterio para el límite browniano

Trabajamos en una pendiente $\rho$ con contacto (Q). Escribimos $\mu=\mu_\rho$, $c=v'(\rho)$ y $E_R=\{j\in\mathbb{Z}:|j|\ge R\}$. Consideramos dos regímenes. En el primero no hay más hipótesis. En el segundo pedimos además (PotE) de [F] con $2\le p\le3$. Esto último incluye el caso de contacto bilateral en la pendiente, con (BEu) en un entorno y $p=3$. Ponemos, en los dos casos respectivamente,

$$
\begin{array}{c|c|c}
&B_s & w(m)\\ \hline
\text{primero} & (s/\log(e+s))^{1/2}
& (m^2/\log(e+m))^{1/3}\\
\text{segundo} &s^{1/p} &m^{2/(p+1)}
\end{array}
\qquad R_s=\sqrt{s B_s},\quad a_s=R_s/s .
$$

Las fórmulas se usan para $s,m\ge1$. En particular $w(\lceil R_s\rceil)\asymp B_s$ y $a_s=B_s/R_s$. Las cotas son uniformes bajo uniformidad de las hipótesis en un compacto interior.

**Resultado.** Sea $I\subset[-R/4,R/4]$ un conjunto de $m$ sitios y sea $F$ una función de sus gradientes, de Lipschitz $L$ para la distancia $\ell^1$. Entonces

$$
\boxed{\displaystyle
\left\|\mathbb{E}_\mu[F\mid\eta_{E_R}]-\mathbb{E}_\mu F\right\|_1
\le C Lm\, w(R)/R .}                    \tag{Mix}
$$

En particular se tiene la cota $C m\, w(R)/R$ para la distancia de variación total entre $\mu_{I\cup E_R}$ y $\mu_I\otimes\mu_{E_R}$. Para esta última conclusión probamos directamente la cota de acoplamiento integrada en el exterior, que es más fuerte que tomar el supremo en (Mix) para funciones fijas. En el primer régimen la tasa por sitio es $O((R\log R)^{-1/3})$, mejorando [D, (Ext)]. En el caso cúbico la tasa es $O(R^{-1/2})$, sin pérdida logarítmica.

### 12.1. Confinamiento para un arranque estacionario

Si en una losa de tiempo $s$ se parte del equilibrio, para todo extremo final $x$ y todo $k\ge1$ se tiene

$$
\mathbb{P}\{\text{algún origen óptimo }i:
|x-i-cs|>k R_s\}\le C_q k^{-q}                 \tag{OriM}
$$

para todo $q<\infty$ fijo. Además, para dos equilibrios iniciados en el mismo tiempo con cualquier acoplamiento independiente de sus relojes futuros comunes, si $J$ es un intervalo de longitud a lo sumo $1+R_s$ y $\eta,\widehat\eta$ son los gradientes finales, entonces

$$
\left\|\sum_{i\in J}|\eta_i-\widehat\eta_i|
\right\|_q\le C_q B_s .                 \tag{DisM}
$$

En el primer régimen se usa [F, prueba de (DisN)], intercalando el perfil redondeado común. Precisamos la extensión al segundo régimen. Por [F, (EspP)] y el argumento diádico de [F, (MaxN)], la norma de cualquier orden fijo de la máxima oscilación del perfil centrado en $m$ sitios es $O_q(w(m))$. Para $K$ fijo grande y $K k a_s$ pequeño, las comparaciones con las pendientes $\rho$, $\rho\pm\gamma k a_s$ y $\rho\pm K k a_s$, donde $\gamma>0$ es pequeña fija, utilizan [F, (DosC)] a $h=k a_s$. El exponente es $s(k a_s)^{2p/(p-1)}=k^{2p/(p-1)}$. Con error $C_q k^{-q}$ cada premio sin ruido, inclinado por $\rho$ y centrado, se acota por arriba por

$$
\gamma k^2B_s/8-\gamma k a_s |x-i-cs|,
$$

y el máximo es al menos $-\gamma k^2 B_s/8$. Es la comparación con las dos pendientes de coeficiente $\gamma$ usando (Q), con tolerancia menor que $\gamma k^2B_s/16$. En la entrada, la oscilación centrada en un radio $2^j k R_s$ alrededor de $x-\lfloor cs\rfloor$ tiene norma de orden $l$ a lo sumo $C_l(2^j k)^{2/3} B_s$. Usando Markov con $l$ grande, en el radio $2kR_s$ se absorbe en $\gamma k^2 B_s/8$, y afuera en $(\gamma/4)k a_s |x-i-cs|$, con error total $C_q k^{-q}$. Esto prueba (OriM). Para $k a_s$ entre una constante pequeña y una grande basta usar el extremo pequeño del rango. Para $k a_s$ mayor que una constante grande se usa el cono de Poisson. Esta extensión también se aplica en el primer régimen.

Por la parábola inferior de (Q), los óptimos de las dos pendientes de coeficiente $K$ en los extremos opuestos de $J$ tienen desplazamientos que exceden $cs$ por al menos $4kR_s$ o quedan por debajo en esa cantidad, respectivamente, salvo error $C_q k^{-q}$. Por planaridad, en el éxito todos los gradientes de ambos perfiles están entre los de los dos comparadores. La suma de los anchos telescopa a cuatro alturas, y tiene norma de orden $l$ a lo sumo $C_l(1+k)^2B_s$. Para este último paso, en cada pendiente $r=\rho\pm K k a_s$ se integra (DosC) aumentando $h$ desde $k a_s$ hasta una constante pequeña, con umbral proporcional a $s h^2$. A partir del último nivel se usa Cauchy–Schwarz, la probabilidad exponencial en $s$ del fallo y los momentos polinómicos por conteo factorial. El costo lineal es $O(K k a_s R_s)$. Sumando en el primer éxito para los $k$ diádicos y usando Hölder con un momento doble y probabilidades de fallo de orden arbitrario se obtiene (DisM). En el último fallo los gradientes de ambos equilibrios tienen momentos de todos los órdenes. Para $s$ acotado ambas estimaciones son inmediatas.

**Trayectorias enteras.** Para $D\ge1$, salvo probabilidad $C_q D^{-q}$, todas las trayectorias óptimas que llegan a un extremo fijo $x$ están en

$$
|y-x+c u|\le D R_s,\qquad 0\le u\le s,               \tag{TubM}
$$

donde $u$ mide el tiempo desde el extremo final hacia atrás. Basta tratar $D$ grande. Para $l=0,\ldots,\lfloor\log_2 s\rfloor$ tomamos celdas diádicas de duración $u_l=s2^{-l}$ y umbral $d_l=\gamma D R_s 2^{-l/4}$, con $\sum_l d_l\le D R_s/8$ y $\gamma>0$ fija. En cada celda consideramos los extremos derechos en una ventana de radio $2DR_s$ alrededor de la recta central. En una malla que cubre esa ventana con separación a lo sumo $d_l/4$, pedimos desplazamientos centrados de módulo a lo sumo $d_l/2$. La monotonía de los orígenes extremos da el umbral $d_l$ en toda la ventana. Usamos (OriM) porque en el instante inicial de cada celda la ley de los gradientes sigue siendo $\mu$, independiente de los relojes de la celda. El cociente $R_s/R_{u_l}$ es al menos $c_1 2^{2l/3}$ en ambos regímenes, como se comprueba con las escalas anteriores. Por tanto el costo de la unión sobre niveles, celdas y puntos de la malla es a lo sumo

$$
C_L\sum_{l\ge0} 2^{5l/4}
(D\,2^{(2/3-1/4)l})^{-L}\le C_q D^{-q}
$$

para $L$ grande. En el éxito, cada nodo se alcanza desde el final recorriendo hacia atrás a lo sumo una celda de cada nivel, siempre dentro de la ventana permitida. Se usa que el tramo de un óptimo hasta un nodo maximiza con la entrada de la celda. Entre nodos finales se usa la monotonía del camino y $u_{\lfloor\log_2 s\rfloor}<2$. Esto prueba (TubM).

### 12.2. Telescopio en el tiempo con dos copias estacionarias

Para incluir la distancia de variación total consideramos funciones $F(v,e)$, de Lipschitz $L$ en el vector interior $v$ uniformemente en el exterior $e$. Restamos $F(0,e)$ y suponemos $F(0,e)=0$. Sean $E$ el exterior verdadero y $E'$ una copia independiente de todo. Para un arranque de equilibrio independiente en $-s$, propagado por los relojes verdaderos hasta cero, denotamos los gradientes por $Y_s$. Estos arranques, uno por horizonte diádico, son independientes entre sí y de la construcción estacionaria verdadera. Escribimos

$$
D_s=\mathbb{E}[F((Y_s)_I,E)-F((Y_s)_I,E')].
$$

Por (DisM), tras promediar en los sitios de una ventana de longitud $R_s$ y usar la estacionariedad espacial conjunta, para $s$ tal que $R_s\asymp R$ se tiene

$$
\left|D_s-\mathbb{E}[F(\eta_I,E)-F(\eta_I,E')]\right|
\le C Lm\, B_s/R_s.
$$

Usamos como horizonte mayor la última potencia de dos con $R_s\le R/32$. Si $R$ es acotado basta el primer momento. Probamos para cada par de horizontes consecutivos $s,s/2$, $s\ge2$, y cualquier $q$ fijo,

$$
|D_s-D_{s/2}|
\le C_q Lm\,(B_s/R_s)(R_s/R)^q .                    \tag{TelM}
$$

Construimos una copia de los relojes en el tubo $|y+cu|\le R/2$, $0\le u\le s$, conservando todos los demás. Sea $\widetilde E$ el exterior obtenido desde el mismo estado verdadero en $-s$ y con estos relojes modificados. Para los dos arranques $Y_s,Y_{s/2}$ hacemos la operación complementaria, conservando los relojes del tubo y reemplazando los de afuera, con copias independientes de los anteriores y comunes a ambos horizontes. Llamamos $\widetilde Y_s,\widetilde Y_{s/2}$ a las salidas. El par de salidas tiene la misma ley de antes y es independiente de $\widetilde E$.

Aplicamos simultáneamente estos acoplamientos en las ventanas trasladadas por $x=0,\ldots,\lfloor R_s\rfloor$, trasladando tanto $I$ como el exterior. Con probabilidad al menos $1-C_q(R_s/R)^{2q}$, para todas las traslaciones las salidas interiores y exteriores permanecen iguales a sus versiones respectivas. Para los interiores basta (TubM) en los dos extremos de la ventana que contiene todos los sitios y sus vecinos previos, antes y después del cambio. Para los exteriores basta en los dos extremos más cercanos al tubo. En efecto, la planaridad permite escoger para los sitios intermedios un óptimo entre los de los dos extremos y para los exteriores uno más alejado aún del tubo, como en [D, (Ext)]. Preservando un óptimo en cada ambiente se preserva el valor. El margen disponible es al menos una fracción fija de $R$ para $R$ grande.

Por invariancia espacial, el promedio de las esperanzas de las diferencias de $F$ para los dos horizontes, antes y después de las sustituciones complementarias y con las posiciones trasladadas, es $D_s-D_{s/2}$. Se anula el integrando en el éxito simultáneo. En el fallo, antes de la sustitución, la suma de los módulos de las diferencias entre los dos horizontes se acota por

$$
L\sum_{i\in I}\sum_{0\le x\le R_s}
|Y_s(i+x)-Y_{s/2}(i+x)|.
$$

Su norma de orden dos es a lo sumo $C Lm B_s$ por (DisM) en la losa común de duración $s/2$ y partición en una cantidad acotada de intervalos. El perfil largo al entrar en esa losa tiene distribución de equilibrio. El mismo cálculo vale después de la sustitución. Cauchy–Schwarz y la división por el número de traslaciones dan (TelM). En el horizonte uno se compara con un arranque independiente al tiempo cero sin usar relojes, cuyo término es cero, con igual estimación por los momentos de los gradientes.

Sumamos (TelM) con $q=2$. La serie está dominada por su último término pues $B_s R_s$ crece geométricamente. Obtenemos la cota anunciada para la diferencia de las dos esperanzas conjuntas con $E$ y $E'$. Tomando un indicador, de Lipschitz uno en gradientes enteros, se obtiene la variación total. Tomando el producto por una función del exterior de módulo a lo sumo uno se obtiene (Mix).

### 12.3. Un ahorro en la predicción basta para identificar los límites

Para $R\ge1$ definimos

$$
\pi_\rho(R)=
\left\|\mathbb{E}_{\mu_\rho}[\eta_0-\rho\mid\eta_j,\ j\le-R]\right\|_1 .
\tag{Pred}
$$

Por (Mix) esta cantidad es a lo sumo $Cw(R)/R$. En el régimen cúbico obtenemos la siguiente implicación en una pendiente,

$$
\boxed{\displaystyle
\begin{gathered}
\text{(Q), (PotE) con }p=3,\qquad
\sqrt R\,\pi_\rho(R)\longrightarrow0\\
\Longrightarrow\quad
\text{cada límite difusivo es un browniano bilateral con varianza}\\
\text{igual al límite de } n^{-1}\operatorname{Var}_{\mu_\rho} S_n
\text{ en esa subsucesión.}
\end{gathered}}                                                   \tag{MartM}
$$

Se admite varianza cero. En particular, con la convergencia de la varianza normalizada se obtiene (IB). El ahorro en (Pred) se pide sólo para el gradiente centrado y para la información de un lado. El resultado también vale para el otro lado invirtiendo el eje espacial en la prueba.

Sea $X_n(x)$ el proceso interpolado de sumas centradas dividido por $\sqrt n$, con origen en cero, extendido a la izquierda por sumas con signo. Por (BE) de [F], que resulta de las dos primeras hipótesis, hay ajuste en compactos y acotación de momentos de cualquier orden fijo en puntos fijos. Sea $X$ un límite. Sus incrementos son estacionarios. Para $u<v$ y $G$ función continua acotada de incrementos de $X$ en una lista finita de intervalos a la izquierda de $u$, se tiene

$$
\mathbb{E}[(X(v)-X(u))G]=0 .
$$

En efecto, en la malla antes de pasar al límite, con todos los extremos redondeados hacia abajo, el módulo es a lo sumo

$$
\frac{\|G\|_\infty}{\sqrt n}
\sum_{j=1}^{\lfloor nv\rfloor-\lfloor nu\rfloor}
\pi_\rho(j)=o(1).
$$

Se usa la integrabilidad uniforme y después clase monótona. Así en cada intervalo $[a,b]$ el proceso iniciado en $X(a)$ y restado ese valor es una martingala para la filtración de incrementos pasados. Esta formulación evita incluir en el pasado negativo la referencia en cero. Por ortogonalidad y continuidad en segunda media, $\mathbb{E}|X(v)-X(u)|^2=\chi(v-u)$ para $\chi=\mathbb{E} X(1)^2$.

Falta excluir una variación cuadrática aleatoria. Para $m\ge1$ y $d=(b-a)/m>0$, escribimos

$$
Q_i=\frac{X(a+(i+1)d)-X(a+i d)}{\sqrt d},
\qquad 0\le i<m .
$$

Se tiene $\mathbb{E} Q_i^2=\chi$ y momentos de cualquier orden fijo uniformemente acotados, por el paso al límite de (BE) a $m$ fijo. Para $j-i=k\ge8$ y $H\ge1$, sea $f_H(x)=\min(x^2,H^2)$. Aplicando (Mix) a la primera suma normalizada en la malla, de longitud $nd+O(1)$ y distancia al segundo bloque de orden $knd$, y pasando al límite,

$$
|\operatorname{Cov}(f_H(Q_i),f_H(Q_j))|
\le C H^3 k^{-1/2}.
$$

En efecto la constante de Lipschitz en la primera suma es $2H/\sqrt{nd}$ y el segundo factor está acotado por $H^2$. Para aplicar la geometría de (Mix) se centra en el punto medio del primer bloque y se toma $R$ próximo a $knd/2$. La diferencia con la covarianza sin truncar es $O(H^{-2})$ por los momentos de orden ocho. Por ejemplo con $H=k^{1/10}$ obtenemos $|\operatorname{Cov}(Q_i^2,Q_j^2)|\le C(1+k)^{-1/5}$ tras aumentar la constante a distancias pequeñas. Resulta

$$
\mathbb{E}\left|\sum_{i=0}^{m-1}d Q_i^2-\chi(b-a)\right|^2
\le C(b-a)^2 m^{-1/5}.
$$

La variación cuadrática de la martingala continua es por tanto determinista en todos los intervalos racionales, y por continuidad en todos. Por la caracterización de Lévy en cada intervalo con extremo inicial arbitrario se concluye (MartM), incluyendo independencia de los dos semiejes. Para $\chi=0$ basta la segunda media.

De hecho, en (MartM) basta el ahorro en los tests usados para demostrar la propiedad de martingala. Por ejemplo se puede sustituir $\pi_\rho(R)$ por

$$
\sup\left|\mathbb{E}_{\mu_\rho}\left[(\eta_0-\rho)
\exp\left(\mathrm{i}\sum_{l=1}^h z_l S(I_l)\right)\right]\right|
$$

pidiendo $o(R^{-1/2})$ para cada $h,C$ fijos. El supremo se toma para $I_l\subset[-CR,-R]$ intervalos y $|z_l|\le C/\sqrt R$. Para comprobarlo se dejan inicialmente distancias de al menos $\epsilon n$ entre el incremento y todos los tests. Se aplica la hipótesis con $R=\lfloor\epsilon n\rfloor$ y después se hace $\epsilon\downarrow0$ por continuidad en segunda media. Las exponenciales determinan las medidas finitas con signo de cada vector de incrementos. Esta versión sólo requiere funciones de módulo uno en bloques de longitud comparable con la distancia.

## 13. Control cuantitativo por la predicción de un solo gradiente

En esta sección suponemos (CU) en un intervalo abierto. Escribimos $\pi(R)=\sup_r\pi_r(R)$, con (Pred) y el supremo sobre un compacto interior. Las hipótesis se piden en cada compacto interior y las conclusiones son localmente uniformes. Si

$$
\pi(R)\le C R^{-1/2},                \tag{P0M}
$$

obtenemos

$$
\boxed{\Delta_b(r)\le C b^3\ell(1/b)^4\ell_2(1/b)^2,\qquad
\|S_n-rn\|_{L^q(\mu_r)}\le C_q\sqrt n\ell(n)\sqrt{\ell_2(n)}}
\tag{PLM}
$$

para cada $q\ge1$ fijo, donde $\ell(x)=\log(e+x)$ y $\ell_2(x)=\log(e+\ell(x))$. Si, más fuertemente,

$$
\sum_{j\ge0}\sqrt{\ell(j)}\,2^{j/2}\pi(2^j)<\infty ,       \tag{P1M}
$$

obtenemos (BEu), la existencia de $\chi(r)=\lim_n n^{-1} \operatorname{Var}_{\mu_r} S_n$ y (IB) con esa varianza, que puede ser cero. La convergencia de la varianza es localmente uniforme. En particular basta para (P1M) la cota $\pi(R)\le C R^{-1/2}(\log(e+R))^{-\tau}$ con $\tau>1$. No se usa (BEu) para deducir estas implicaciones. La estimación (Mix) a partir de (Q) sola sigue siendo insuficiente para (P0M).

### 13.1. Iteración de exponentes

Escribimos $X_n=S_n-rn$ y $V_r(n)=\mathbb{E}_{\mu_r}X_n^2$. Para $m$ entero, $T_i=\eta_i-r$, vale

$$
V_r(2m)=2 V_r(m)+2\sum_{i=1}^{m}\mathbb{E}_{\mu_r} X_m T_{m+i}.
\tag{VM}
$$

Truncando $X_m$ a nivel $H_m$ se acota el último sumando en valor absoluto, antes de sumar en $i$, por

$$
H_m\pi_r(i)
+\|X_m{\bf1}_{\{|X_m|>H_m\}}\|_2\,\|T_0\|_2.       \tag{TrM}
$$

El primer término usa sólo el pasado hasta $m$. Por [F, (EspP)] a $p=2$ se tienen momentos uniformes de todo orden de $T_0$.

Supongamos (P0M). Inicialmente vale (Pr) de [F] con $p=2$. Cada vez que vale (Pr) con $2\le p<3$, usando $\alpha=2/(p+1)$, se tiene

$$
\|X_m\|_4\le C m^\alpha,\qquad
\mu_r\{|X_m|>C_1 m^\alpha\sqrt{\log(e+m)}\}\le C m^{-12}
$$

por [F, (EspP)], con $C_1$ suficientemente grande. En (TrM) tomamos ese umbral, usamos Hölder y sumamos en $i$. El valor absoluto del error en (VM) es $O(m^{\alpha+1/2}\sqrt{\log(e+m)})$. Iterando en los diádicos, pues $\alpha>1/2$, resulta la misma cota para $V_r(m)$. Se pasa a todo entero descomponiendo en intervalos diádicos con longitudes distintas y usando Minkowski en $L^2$. Por Chebyshev se verifica [F, (Aj)] con cualquier $\alpha'>(\alpha+1/2)/2$ menor que $\alpha$. La implicación [F, (Aj) a (Pr)] mejora el exponente. Iterando se obtiene (Pr) para todo $p<3$. Esta parte cualitativa permite trabajar en lo que sigue con constantes finitas para cada exponente.

### 13.2. Uniformidad de las constantes hasta el exponente tres

Fijemos un intervalo compacto interior $I$, $d(r)=\min(1,\operatorname{dist}(r,\partial I))$ para $r$ en su interior y $L=10^4$. Para $2\le p<3$ ponemos

$$
\begin{gathered}
\alpha=\frac2{p+1},\quad \delta=\alpha-\tfrac12,\qquad
K_p=1+\sup_{\substack{r\in\operatorname{int} I\\0<b\le b_0}}
d(r)^L\left(\frac{\Delta_b(r)}{b^p}\right)^{1/(p+1)},\\
D_p=1+\sum_{j\ge0}\sqrt{\ell(j)}\,2^{-\delta j}2^{j/2}\pi(2^j).
\end{gathered}
$$

Tomamos $b_0>0$ fijo suficientemente pequeño. Probaremos con constante independiente de $p$ que

$$
K_p\le C D_p .                           \tag{EscM}
$$

El uso del margen evita tener que controlar constantes en una sucesión creciente de compactos.

**Colas a partir de $K_p$.** Con $A=K_p d(r)^{-L}$, se tiene

$$
\mu_r\{|X_n|>z\}\le C\exp\left\{-c_1
\min\left(\frac{z^2}{A^2 n^{2\alpha}},z\right)
\right\}.     \tag{UnM}
$$

Justificamos la uniformidad de esta versión de [F, (EspP)]. En $|r'-r|\le d(r)/2$ vale $\Delta_a(r')\le M a^p$ para $0<a\le b_0$, con $M=(2^L A)^{p+1}$. Sea $B_s=(Ms)^{1/p}$ y $R_s=\sqrt{sB_s}$, con este significado hasta concluir la prueba de (UnM).

En $|r'-r|\le d(r)/4$ se tiene

$$
\mathbb{E}(sv(r')-W_s(r'))^+\le C B_s,\qquad s\ge1.
$$

En efecto para $s\ge C_0 d(r)^{-1000}$ se usa [F, (PuL)] con mínimo $\widehat b=(Ms)^{-1/p}$ y coeficiente $M\widehat b^{\,p-3}$, pues la distancia en velocidades al borde es al menos una constante por $d(r)$ y $\widehat b\le b_0$ tomando $C_0$ grande. Para $s$ menor se usa $Cs\le C' B_s$ por la elección de $L$. Lo mismo vale para el déficit medio de la semilla en las velocidades correspondientes, por (Pu). El argumento de [F, (AmpPu) y (ColPu)] da entonces

$$
\mathbb{P}\{|W_s(r')-sv(r')|>y\}
\le C\exp\{-c_2\min((y/B_s)^{p/(p-1)},y)\} .                    \tag{LinM}
$$

En la inducción de (AmpPu) puede fijarse el exponente de Hölder entre $1$ y $2^{1/3}$, y en la amplificación se toman $\lfloor\epsilon(y/B_s)^{p/(p-1)}\rfloor$ losas para $y\le C s$ con $\epsilon$ pequeña uniforme. La cola superior se obtiene con el parámetro de Chernoff igual a un múltiplo pequeño de $\min(b_0,(y/(Ms))^{1/(p-1)})$. Para pendientes en $|r'-r|\le d(r)/8$ y $R_s/s\le c_3 d(r)$, con $c_3$ pequeña, (LinM) para la cola superior sigue siendo válida al maximizar sobre una ventana de longitud $1+R_s$. Se prolonga durante $s$ unidades desde el ganador de la ventana como en [F, (VentP)], utilizando el margen anterior para las velocidades del puente. El costo de forma es $O(R_s^2/s)=O(B_s)$. Se puede suponer $s$ grande porque la condición sobre $R_s/s$ lo garantiza al reducir $c_3$.

Ahora para $0<a\le c_4 d(r)$, $\beta=2p/(p-1)$ y $U=s a^\beta/M^{1/(p-1)}\ge1$, se tiene

$$
sa^2/B_s=U^{(p-1)/p},\qquad sa/R_s=U^{1/\beta}.
$$

Con $c_4$ pequeño se cumplen las restricciones para las ventanas. En [F, (OrdP)] se eligen el factor de reducción $\theta$ de la inclinación y el factor de aumento $L_0$ del tiempo de modo que $L_0\theta^4\ge2$, uniformemente en $p$. En (LinM) el costo a nivel $j\epsilon s a^2$ con $j\ge1$, en cualquiera de las losas de duración proporcional a $s$, es a lo sumo $C e^{-c_5 jU}$, pues $sa^2\ge U$. Cada corona necesita a lo sumo $C(1+U^{1/\beta})$ ventanas. Se obtiene (OrdP) con error $C e^{-c_6 U}$, sumable con el mismo orden en los horizontes geométricos porque $L_0\theta^\beta\ge2$.

Para $z\le c_4 d(r)n$ ponemos $a=z/(4n)$ y $s=C_7 n/a$. El paso al equilibrio de [F, sección 5] da error a lo sumo $C e^{-c_8 U}$ y

$$
U\asymp
\left(\frac{z}{2^L A n^\alpha}\right)^{(p+1)/(p-1)} .
$$

Para $U$ acotado se amplía la constante. Esto implica (UnM) en ese rango. Si $z>c_4 d(r)n$ basta [F, (EspP)] con $p=2$ en el compacto $I$. En efecto $z^3/n^2\ge c_4 d(r)z^2/n$ y $A^2d(r)\ge1$. Queda justificada (UnM).

**Uso de la predicción.** Para $m=2^k$ truncamos $X_m$ a nivel $H_m=C_\epsilon A m^\alpha\sqrt{\ell(k)}$ en (VM). Fijamos $0<\epsilon\le1$. El punto es sumar el error de truncamiento antes de tomar su valor absoluto. Para el término truncado sumamos la primera contribución de (TrM), mientras que la suma de los errores se acota por

$$
\|X_m{\bf1}_{\{|X_m|>H_m\}}\|_2\,\|S_{2m}-S_m-rm\|_2
\le\epsilon A^2 m^{2\alpha}(1+k)^{-2}.
$$

En efecto, las normas de segundo y cuarto orden sin truncar están acotadas por $C A m^\alpha$ por (UnM). El fallo del truncamiento tiene probabilidad a lo sumo $C\exp(-c C_\epsilon\ell(k))$ para $C_\epsilon\ge1$, pues $A m^\alpha\ge\sqrt{2^k}\ge c'\sqrt{\ell(k)}$. Se usa Hölder y se toma $C_\epsilon$ suficientemente grande. Así, con $e_j=2^{j/2}\pi(2^j)$,

$$
\begin{aligned}
\left|\frac{V_r(2^{k+1})}{2^{k+1}}-\frac{V_r(2^k)}{2^k}\right|
&\le \epsilon A^2\frac{2^{2\delta k}}{(1+k)^2} \\
&\quad +C_\epsilon A 2^{\delta k}\sqrt{\ell(k)}
\sum_{j=0}^k 2^{(j-k)/2}e_j .
\end{aligned}                                                     \tag{IncM}
$$

Sumando hasta $k=l-1$ y dividiendo por $2^{2\delta l}$, el primer término cuesta $C\epsilon A^2$ y el segundo se acota por

$$
C_\epsilon A\sum_{k=0}^{l-1}2^{-\delta k}\sqrt{\ell(k)}
\sum_{j=0}^k 2^{(j-k)/2}e_j
\le C'_\epsilon A D_p .
$$

Se usó $\ell(k)\le\ell(j)+\ell(k-j)$. Por descomposición diádica y Minkowski queda

$$
V_r(n)\le (C\epsilon A^2+C_\epsilon A D_p)n^{2\alpha}.
\tag{VarM}
$$

**Cierre por selección de la presión.** Si falla (EscM) elegimos una sucesión con $K_p/D_p\to\infty$ y pares $b,r$ con

$$
m=\Delta_b(r)/b^p,\qquad
d(r)^L m^{1/(p+1)}\ge K_p/2 .
$$

Tenemos $m\to\infty$, $b\to0$ y $d(r)\ge c_9 b^{1/(3L)}$ eventualmente, por la cota cuadrática de presión. En un entorno de radio $d(r)/2$ vale $\Delta_a\le C m a^p$ para $0<a\le b_0$ con $C$ fijo. Estamos en la situación de [F, (Esc)], con

$$
t=(m b^p)^{-1},\quad H=1/b,\quad R=\sqrt{tH},\qquad
R^\alpha/H=m^{-1/(p+1)} .
$$

En efecto el coeficiente para (SupPu) a parámetros $a\ge b$ es $C m b^{p-3}$, y para $a<b$ basta la convexidad usada allí. El margen en velocidades es suficiente porque $t\gtrsim b^{-2}$, $R/t=O(\sqrt b)$ y $1/(3L)<2/1000$. Las constantes en la prueba de [F, (Des)] pueden aumentar por el factor fijo $C$ y son uniformes en $p$.

Para cualquier $C_{10}$ fijo se tiene por (VarM), dado que $A=K_p d(r)^{-L}\le 2m^{1/(p+1)}$,

$$
\sup_{j\le C_{10} R}\frac{V_r(j)}{H^2}
\le C_{11}\epsilon + C_{11,\epsilon} D_p/K_p.
$$

Se hace primero el límite superior en la sucesión y después $\epsilon\downarrow0$, obteniendo cero. Precisamente ésta es la desaparición del ruido estacionario necesaria en [F, (Inc)] y en la evaluación del perfil en el origen de una trayectoria elegida sólo por los relojes. Por tanto se obtiene (Des) por la amplificación en tubos independientes y la media cero de la corriente estacionaria. La comparación por bloques de [F, (Sal)] da la contradicción $e^B\le C'(1+B)$ para cada $B\ge1$ fijo. En esa comparación se usa $t\Delta_{2b}(r')\le C2^p$ a distancia $O(R/t)$ de $r$, con constante uniforme. Se concluye (EscM).

### 13.3. Consecuencias

Bajo (P0M) se tiene $D_p\le C\delta^{-1}\sqrt{\ell(1/\delta)}$. Usando $p=3-1/\log(e+1/b)$ para la presión y $p=3-1/\log(e+n)$ en (UnM) se obtienen ambas cotas de (PLM). De hecho (UnM) da colas de Bernstein con denominador $n\ell(n)^2\ell_2(n)$ en la parte gaussiana.

Bajo (P1M), $D_p$ permanece acotado. Haciendo $p\uparrow3$ resulta (BEu) por (UnM) y [F, sección 5], y (IncM) sigue valiendo con $\delta=0$ y $A$ acotada sobre compactos interiores. Sus términos son uniformemente sumables. Existe así el límite diádico de $V_r(2^k)/2^k$. Para concluir para todo entero, por (P1M) y monotonía se tiene $\pi(R)=o(R^{-1/2})$. La prueba de (MartM) da límites brownianos en cualquier sucesión con varianzas normalizadas convergentes. Dada tal sucesión $n_l$, extraemos otra a lo largo de la cual $2^{\lfloor\log_2 n_l\rfloor}/n_l\to y\in[1/2,1]$. La convergencia en compactos y la integrabilidad uniforme de los cuadrados en esos puntos muestran que la varianza del browniano debe ser el límite diádico. Esto prueba (IB) y la convergencia de la varianza normalizada completa.

La prueba funciona también con una sucesión de pendientes en un compacto interior, pues (Mix), la cota de momentos y el ahorro en (Pred) son uniformes. Si fallara la convergencia uniforme de la varianza, se elige una sucesión de violaciones, se extraen límites para las varianzas normalizadas en esos enteros y en sus diádicos anteriores, y el argumento browniano obliga a que coincidan. La convergencia diádica uniforme da la contradicción.

### 13.4. Versión por bloques y pruebas acotadas

Hay una formulación más débil de estos criterios. Escribimos $\mathcal{G}_i=\sigma(\eta_l:l\le i)$, $m=2^j$ y

$$
h_j=\sup_r m^{-1/2}\left\|\mathbb{E}_{\mu_r}[S_m-rm\mid\mathcal{G}_0]\right\|_1 .
$$

En (P0M) y (P1M) se puede reemplazar $2^{j/2}\pi(2^j)$ por $h_j$, conservando todas las conclusiones. En efecto $h_j\le C\sum_{i\le j}2^{(i-j)/2}2^{i/2}\pi(2^i)$, con $i\ge0$. Para el nuevo criterio, en la iteración de exponentes truncamos directamente la primera mitad en (VM), acotando su contribución por $H_m\sqrt m\,h_j$. El error se acota sumando la segunda contribución de (TrM) sobre los $m$ sitios. En la prueba de (IncM) se trunca igual y se usa el error agregado allí demostrado. Así en el lado derecho de (IncM) la suma geométrica de los $e_i$ se sustituye por $h_k$ y en $D_p$ se usa $h_j$ en lugar de $2^{j/2}\pi(2^j)$. Las demás estimaciones se mantienen. Para obtener la propiedad de martingala en (MartM) basta $h_j\to0$. En efecto cualquier incremento de longitud $n$ a la derecha del corte de información, incluso no adyacente a él, tiene media condicional de norma $L^1$ a lo sumo

$$
\sum_{2^j\le n}2^{j/2}h_j=o(\sqrt n)
$$

por su expansión binaria, estacionariedad y la propiedad de torre.

Si sólo se quiere (BEu), en la versión por bloques de (P1M) es suficiente usar en lugar de $h_j$ la cantidad

$$
\sup_r m^{-1/2}\sup_{z\in\mathbb{R}}
\left(\mathbb{E}_{\mu_r}
\big[(S_{2m}-S_m-rm){\bf1}_{\{S_m\ge z\}}\big]\right)^+ . \tag{TestM}
$$

En efecto la primera mitad truncada a $[-H_m,H_m]$ se escribe como integral de indicadores sobre un intervalo de longitud $2H_m$, salvo una constante. Para ambos usos de (VM) basta así la parte positiva, conservando las desigualdades superiores en (IncM) y (VarM). Esta última variante se refiere a la cota de Bernstein. No se deduce en este argumento la propiedad de martingala de (MartM) usando sólo el test (TestM).

### 13.5. Una condición que garantiza la positividad

Hay una manera de descartar un límite browniano degenerado que usa la integridad de las alturas, incluso en pendiente entera. En una pendiente con (Q) supongamos únicamente

$$
\sum_{m\ge1} \pi_\rho(m)<\infty .
$$

Entonces

$$
\liminf_{n\to\infty}\frac{\operatorname{Var}_{\mu_\rho}S_n}{n}>0 .
\tag{PosM}
$$

Por tanto si (P1M) está disponible en el intervalo y esta condición adicional en la pendiente elegida, el límite de (IB) tiene $\chi(\rho)>0$.

En efecto, sea $\mathcal{G}_i$ la información de los gradientes hasta el sitio $i$ inclusive y $T_i=\eta_i-\rho$. La serie

$$
Z_i=\sum_{l\ge1}\mathbb{E}[T_{i+l}\mid\mathcal{G}_i]
$$

converge en $L^1$ por hipótesis. Elegimos versiones por traslación, de modo que $D_i=T_i+Z_i-Z_{i-1}$ son diferencias de martingala estacionarias en $L^1$. Definimos $M_n=\sum_{i=1}^n D_i$ y la martingala auxiliar

$$
N_n=\sum_{i=1}^n\big(\operatorname{sgn}D_i
-\mathbb{E}[\operatorname{sgn}D_i\mid\mathcal{G}_{i-1}]\big).
$$

Por ortogonalidad contra diferencias acotadas,

$$
n\mathbb{E}|D_0|=\mathbb{E} M_nN_n
=\mathbb{E}[(S_n-\rho n)N_n]+\mathbb{E}[(Z_n-Z_0)N_n].
$$

El último término es $o(n)$, pues $|N_n|\le2n$, $\|N_n\|_2\le 2\sqrt n$ y podemos truncar primero $Z_n,Z_0$ a un nivel fijo, con un resto uniformemente pequeño en $L^1$. Así basta comprobar $\mathbb{E}|D_0|>0$.

Si todos los $D_i$ se anulan, se tiene $\eta_i=\rho+Z_{i-1}-Z_i$ casi seguramente. En particular $e^{2\pi\mathrm{i} Z_i}=e^{2\pi\mathrm{i}\rho}e^{2\pi\mathrm{i} Z_{i-1}}$. Por mezcla espacial, que se deduce de (Mix) por aproximación cilíndrica, una función de módulo uno con esta propiedad debe ser constante y $\rho$ debe ser entera. Basta calcular la correlación de la función en $i$ con su conjugada en cero y enviar $i$ a infinito.

Iniciamos ahora OSBD con $h_i(0)=Z_i-\rho i$ y relojes futuros independientes. A tiempo $t>0$ calculamos $Z_i(t)$ como la misma función del perfil de gradientes final. Por estacionariedad,

$$
h_i(t)-Z_i(t)+\rho i=C_t
$$

es independiente de $i$ porque sus diferencias espaciales se anulan. Por mezcla espacial del par formado por la entrada y los relojes, $C_t$ es determinista. Como $Z_i(t)$ y $Z_i$ tienen la misma parte fraccionaria determinista y los saltos de altura son enteros, $C_t$ es entero. Tomando esperanza en $i=0$ se obtiene $C_t=t v(\rho)$ por integrabilidad de $Z_0$ y la corriente estacionaria. Elegir $t=1/(2v(\rho))$ da la contradicción. Esto prueba (PosM).

## 14. El campo de cuatro coordenadas bajo una cota superior de presión

El argumento del módulo espacial también da una consecuencia para el campo completo. Se utiliza sólo (CU) y una cota superior de presión que puede estar disponible en un intervalo decreciente de pendientes. No se supone un principio de invariancia de los gradientes.

**Hipótesis y ejemplos.** Consideremos una sucesión $T\to\infty$ y pendientes $r$ en un compacto interior del intervalo de (CU), con $c=v'(r)$. Sean $B$ y $R$ las escalas de altura y espacio, con

$$
T^{1/3}\le B\le C\sqrt T,\quad R=\sqrt{TB},\quad
\Delta_a(z)\le C (B^3/T)a^3
\quad\big(B^{-1}\le a\le a_0,\ |z-r|\le d_0T^{-1/4000}\big) .    \tag{EscL}
$$

Aquí $d_0>0$ es fijo. Si $\Delta_a(z)\le C a^p$ localmente uniforme, $2\le p\le3$, se puede tomar $B=T^{1/p}$ y $R=T^{(p+1)/(2p)}$. En particular esto cubre cualquier mejora polinómica del exponente dos. También se cumple (EscL) en las escalas de [F, (Esc)], $T=1/\Delta_b(r)$ y $B=1/b$, cuando $m=\Delta_b(r)/b^p\to\infty$ para cualquier exponente fijo $2<p\le3$ si falla la cota correspondiente. En efecto, $T\gtrsim b^{-2}$ y el margen de pendientes de esa selección es al menos una constante por $b^{1/4000}$. Se tiene $B^3/T\ge1$ eventualmente y el control de presión a partir de $b$ es exactamente el requerido.

**Resultado.** En las variables $a<d$ y $x,y\in\mathbb{R}$, con relojes sobre toda la recta temporal, pongamos

$$
\begin{aligned}
i&=\lfloor cTa+Rx\rfloor,\qquad j=\lfloor cTd+Ry\rfloor,\\
\mathcal{L}_T(x,a;y,d)&=
\frac{H^+_{Ta,Td}(i,j)+r(j-i)-T(d-a)v(r)}{B}.
\end{aligned}
$$

Estos campos admiten interpolaciones continuas ajustadas en la topología de convergencia uniforme en compactos y a distancia uniforme de los campos originales tendiente a cero en probabilidad en cada compacto. En cada límite subsecuencial $\mathcal{L}$ los campos en intervalos temporales con interiores disjuntos son independientes. Casi seguramente, simultáneamente para todos los $a<u<d$ y $x,y$,

$$
\boxed{\mathcal{L}(x,a;y,d)=
\max_{z\in\mathbb{R}}
\{\mathcal{L}(x,a;z,u)+\mathcal{L}(z,u;y,d)\}.}              \tag{CompL}
$$

Si además $\liminf T\Delta_{1/B}(r)>0$, ningún límite es determinista. Esta hipótesis adicional se verifica automáticamente en las escalas de récords anteriores, sin tener que postular una cota inferior de presión en un intervalo. Para una elección distinta de escalas, la sola cota superior no garantiza que se vean fluctuaciones. En particular, estas conclusiones no identifican la ley del paisaje dirigido.

### 14.1. Estimaciones con uniformidad hasta una malla fina

Trabajamos con coordenadas acotadas y $d-a$ separado de cero. Se permite ampliar ligeramente ese compacto. Usaremos además, para cada $K_0$ fijo, pendientes auxiliares $r'$ con $|r'-r|\le K_0R/T$ y centros espaciales trasladados. Al usar $r'$ en el campo se cambia también la característica a $v'(r')$. Las constantes que siguen son independientes de $K_0$ para $T$ suficientemente grande según éste. Basta dar el argumento para $r$, verificando el margen.

Sea $\tau_1$ un tope fijo grande de duraciones reescaladas. En (EscL) tomamos como corte inferior $b_*=\epsilon/B$ y como coeficiente cúbico $M=C_1\epsilon^{-2} B^3/T$ con $C_1\ge\max(1,C)$. La cota sigue siendo válida hasta $b_*$ por convexidad de $\Delta$ en el parámetro positivo y $\Delta_0=0$. Además $M b_*^3\tau_1 T\le1$ al fijar $\epsilon$ suficientemente pequeño. Para losas de duración $w$ entre $c_0 T^{9/10}$ y $\tau_1 T$, las escalas utilizadas en (Todos), (SupTodos) y (LinV) pasan a ser

$$
B_w=B(w/T)^{1/3},\qquad R_w=R(w/T)^{2/3}.
$$

En efecto $(Mw)^{1/3}\asymp B_w$, $R_w^2=wB_w$ y $R_w=o(w)$ uniformemente. En los árboles de (Todos) la duración mínima es al menos una constante por $\sqrt w$. El margen de velocidades es al menos una constante por $T^{-1/4000}$, mayor que el umbral de [F, (Pu)] incluso para esas duraciones porque $9/20000>1/4000$. La perturbación adicional de velocidades en los árboles es $O(R_w/w)=O(T^{-1/4+1/30})$. También se admiten cambios de pendiente hasta $O(T^{-1/4+3/40})$ en (LinV), pues para su minorante se centra el origen en la característica de la pendiente elegida. Esto verifica todas las condiciones de las tres estimaciones, con constantes uniformes. La falta de acceso de algún par en las ventanas usadas tiene probabilidad menor que cualquier potencia inversa de $T$.

Damos las cotas de incrementos en mallas de paso $T^{-1/10}\le\delta\le\delta_0$, con $\delta_0$ suficientemente pequeño. A tiempos fijos de duración comparable con $T$, el argumento de (Mod) da, salvo probabilidad $C_q\delta^q$ para cada $q$,

$$
\omega_\delta F\le C\delta^{1/4},                        \tag{EspL}
$$

donde $F$ es el campo centrado y normalizado por $B$ y el módulo toma separaciones espaciales hasta $\delta R$ en cualquiera de los extremos dentro de la caja. En detalle, para la última losa de duración $\delta T$ se usan las pendientes $r\pm h$, $h=\delta^{-3/4}R/T$. El desplazamiento adicional de los comparadores es de orden $\delta^{1/4}R$ y la penalización de los desplazamientos grandes del ganador largo tiene escala $\delta T h^2=\delta^{-1/2}B$. El argumento de (CerM) los excluye fuera de un radio $C\delta^{1/4}R$ con error $C_q\delta^q$. En la suma sobre las coronas $j R\le |m-c\delta T|<(j+1)R$ el denominador del momento de orden $l$ es ahora $(\delta^{-1/2}+j\delta^{-3/4})^l$. Los $O(\delta^{-2/3})$ intervalos de longitud $R_{\delta T}$ cuestan cada uno momentos de escala $\delta^{1/3} B$, de modo que también se obtiene (Lej) y las oscilaciones de los comparadores son a lo sumo $C\delta^{1/4} B$ con el error requerido. El término de pendiente $h\delta R$ vale $\delta^{1/4} B$. La inversión por $G$ se aplica sin cambios y todas las cotas anteriores valen también para el extremo final de $G$. Los fallos por el nacimiento se absorben pues $\delta\ge T^{-1/10}$.

Al extender el tiempo final en $\delta T$ manteniendo la coordenada espacial reescalada, el incremento del campo tiene módulo a lo sumo $C\delta^{1/16}$ salvo probabilidad $C_q\delta^q$. En efecto, para el minorante se prolonga desde el destino anterior por un puente con error de desplazamiento a lo sumo dos y se usa [F, (Pu)] con escala $\delta^{1/3}B$. Para el mayorante, el óptimo largo cruza el corte anterior en un sitio a distancia a lo sumo $C\delta^{1/4}R$ del destino anterior, por la estimación de (CerM) recién comprobada. En la primera losa se aplica (EspL) a paso $C'\delta^{1/4}$, aumentando el orden del momento en el error. En la última basta el premio lineal a pendiente $r$ por (LinV). Las probabilidades excepcionales conservan el orden indicado. Este argumento sirve para $H$ y $G$ por el nacimiento en el tramo inicial. Por [C, (Rev)] se obtiene la misma cota para el extremo temporal inicial, pues al reflejar los tiempos el cambio de la fila prescrita difiere del desplazamiento característico en a lo sumo dos. En particular para dos vértices vecinos $z,z'$ de una malla de paso $\delta$ en las cuatro coordenadas,

$$
\|\mathcal{L}_T(z)-\mathcal{L}_T(z')\|_q
\le C_q\delta^{1/16}.         \tag{IncL}
$$

Para pasar a momentos se usa Hölder en las excepciones con momentos de la altura centrada de orden doble, acotados por (Todos) y (SupTodos).

### 14.2. Paso de la malla al continuo

Para definir interpolaciones en todo el dominio se puede dar valor cero a los vértices con $a\ge d$, pues no afectan a ningún compacto interior para $T$ grande. Tomamos mallas diádicas hasta el nivel $J$ con $\delta_*=2^{-J}\in[T^{-1/10},2T^{-1/10})$. En nivel $l$ hay $O(2^{4l})$ aristas. Por (IncL), el máximo de sus incrementos tiene norma de orden $q$ a lo sumo $C_q 2^{-l(1/16-4/q)}$. Para $q>64$ la serie se suma. Cada vértice se une a uno de la malla precedente con a lo sumo cuatro aristas del nivel y esto da el ajuste de las interpolaciones multilineales, además de momentos uniformes de todos los órdenes de su norma en cada compacto.

Para controlar los valores fuera de la malla se usa un encaje con conectores, porque el mero redondeo temporal introduce un desplazamiento de muchas filas. Para un intervalo dado elegimos un intervalo de malla interior y otro exterior, con cada tiempo modificado entre $\delta_*$ y $2\delta_*$, y redondeamos ambas coordenadas espaciales reescaladas al vecino de malla más próximo. Los cuatro conectores necesarios tienen desplazamiento a distancia $O(1+\delta_* R)$ del característico en su duración. Uniformemente, todos tienen acceso y su premio centrado por la tangente es al menos $-C\delta_*^{1/4}B$ con probabilidad tendiente a uno. Para verlo se acorta cada conector a tiempos físicos enteros por dentro, conservando sus filas. Añadir tiempo sólo puede aumentar el premio. El error adicional en el centro y el desplazamiento es $O(1)$. Se aplica [F, (Pu)] a escala $O(\delta_*^{1/3}B)$, con costo por la tangente $O(\delta_* B+1)$, y se toma una unión sobre los tiempos y posiciones enteros en la caja de tamaño $O(T)$, con momentos de orden fijo suficientemente grande pues $\delta_*^{1/12}\le C T^{-1/120}$. El acceso en las parejas de la malla también se garantiza por unión. Así, por concatenación, el campo intermedio está entre los valores de la malla interior y exterior con error $O(\delta_*^{1/4})$. Esto garantiza a la vez el acceso en todo el compacto y la aproximación uniforme requerida. El argumento en una sucesión creciente de compactos da el resultado de ajuste local. Los límites tienen momentos de cualquier orden de la norma en cada compacto por las cotas de las interpolaciones.

### 14.3. Composición simultánea y control en el infinito

La independencia para intervalos temporales de interiores disjuntos se deduce primero para colecciones finitas de evaluaciones del campo original, que usan incrementos independientes de los relojes. La aproximación por interpolación conserva esta independencia en el límite. Por continuidad basta una familia densa numerable en cada intervalo para recuperar el campo allí.

Fijemos $a<u<d$, $x,y$. En la duración $(d-a)T$ se aplica la prueba de (LocBl), con la elección de $M,b_*$ de (EscL) y radio de referencia comparable con $R$. Para cada $K$ fijo grande las pendientes auxiliares cambian en $O(KR/T)$, dentro del margen. Por tanto la probabilidad de que algún óptimo cruce $Tu$ fuera de $[cTu-KR,cTu+KR]$ tiene límite superior a lo sumo $C_q K^{-q}$. Todo sitio en ese intervalo se representa con $|z|\le K$. Fuera de la excepción anterior y del fallo de acceso en los compactos, la composición exacta vale para $\mathcal{L}_T$ con el supremo restringido a $|z|\le K$, pues las correcciones afines se suman. En el límite, para cada $\eta>0$ la probabilidad de una diferencia absoluta estrictamente mayor que $\eta$ con el máximo restringido es a lo sumo $C_q K^{-q}$, por continuidad del funcional y el teorema de Portmanteau. Al crecer $K$ los máximos crecen y se obtiene la igualdad con el supremo en toda la recta. Esto vale simultáneamente en las quíntuplas racionales.

Verificamos que ese supremo se alcanza en un compacto localmente uniforme. Para $|a|,|d|\le D$, $d-a\ge 1/D$ y al menos una de las coordenadas $x,y$ en $[-D,D]$, se tiene casi seguramente

$$
\mathcal{L}(x,a;y,d)\le -c_D(y-x)^2
\qquad\text{si } |y-x|\ge K_D,                  \tag{ColL}
$$

con $c_D>0$ determinista y $K_D$ aleatorio finito. Consideremos primero $|x|\le D$ y $m\le y-x\le m+1$, $m$ entero de módulo grande. Partimos los tiempos en celdas de lado $1/(1+|m|)$ y elegimos un representante admisible $(a_*,d_*)$ en cada celda relevante. Tomamos

$$
q_*=\frac m{d_*-a_*},\qquad v'(r_*)=c+q_*R/T,\qquad
l=\lfloor R q_* a_*\rfloor .
$$

La pendiente existe para $T$ grande después de fijar $m$. Tras trasladar las filas por $l$ y usar la pendiente $r_*$, las nuevas coordenadas espaciales son $x-q_*a+l/R,\ y-q_*d+l/R$, acotadas por una constante que sólo depende de $D$. El redondeo de las filas es exacto con esta elección. Cuando $|y|\le D$ se usa $d_*$ en lugar de $a_*$ en la definición de $l$.

Por invariancia por traslación de las filas se puede usar el campo a pendiente $r_*$ en esa caja acotada. Para recuperar la altura centrada original se suma

$$
\frac{T(d-a)(v(r_*)-v(r))-(r_*-r)(j-i)}B
\le -c'_D m^2+C_D |m|.
$$

En efecto, $j-i=T(d-a)v'(r_*)+O_D(R)$, $|r_*-r|\asymp_D |m|R/T$, y la pérdida respecto de la tangente de $v$ en $r_*$ es al menos $k(r_*-r)^2/2$. Los momentos de la norma de las interpolaciones en la caja a pendiente $r_*$ son uniformes en $m$ una vez que se toma el límite superior en $T$ para cada $m$. Por la aproximación uniforme, Markov y Portmanteau, la probabilidad en el límite de exceder $-c'_D m^2/2$ en la celda es a lo sumo $C_{D,q}|m|^{-2q}$. Hay $O_D((1+|m|)^2)$ celdas. Sumando y aplicando Borel–Cantelli para $D$ entero se obtiene (ColL).

En cada compacto de las cinco variables con $a<u<d$, (ColL) fuerza la suma de (CompL) a tender a $-\infty$ uniformemente al crecer $|z|$. Comparando con $z=0$ se puede tomar el máximo en un compacto común. Por tanto el segundo miembro es continuo y la identidad se extiende a todas las quíntuplas simultáneamente.

### 14.4. Cuándo el límite es aleatorio

Supongamos $T\Delta_{1/B}(r)\ge\gamma>0$ y fijemos $A\ge1$. Con $N=\lceil R\rceil$, $n=\lfloor cAT\rfloor$, $I_j=jN+\{0,\ldots,N-1\}$, definimos

$$
Z_j=\max_{i\in I_j,\ x\in I_0}
\exp\{[H_{0,AT}(i,n+x)+r(n+x-i)-ATv(r)]/B\}.
$$

En estos exponentes se conserva $-\infty$ cuando falta acceso. Por composición en $h$ losas independientes, con bloques trasladados en $n$ en cada paso, se tiene

$$
\mathbb{E} e^{(W_{hAT}(r)-hATv(r))/B}\le
\left(\sum_j\mathbb{E} Z_j\right)^h .
$$

Basta fijar el bloque final, mayorar el máximo por la suma sobre las sucesiones de índices de bloques y usar invariancia por traslación para cada factor. Tomando raíces y pasando al límite en $h$ se obtiene $\sum_j\mathbb{E} Z_j\ge e^{\gamma A}$.

Para $z=r,r\pm R/T$ y $\lambda=1,2$,

$$
\mathbb{E}\exp\!\left\{\frac{\lambda}B\max_{x\in I_0}
(W_{AT}^{n+x}(z)-ATv(z))\right\}\le C e^{C A}.
$$

Se prolonga el ganador a tiempo adicional $T$ hasta la fila fija $n+\lfloor Tv'(z)\rfloor$. Por [F, (Pu)] y el costo de tangencia $O(B)$, el puente independiente desde el ganador aporta al menos $-CB$ tras centrar, con probabilidad condicional al menos $1/2$. Aquí se eligen los parámetros de puentes para duración $T$ únicamente. Luego se usa $\mathbb{E} e^{\lambda(W_{(A+1)T}(z)-(A+1)Tv(z))/B}\le \exp((A+1)T\Delta_{\lambda/B}(z))$ y (EscL). Así las constantes son independientes de $A$.

En particular $\mathbb{E} Z_j^2\le C e^{CA}$. Al cambiar en $Z_j$ la pendiente a $r-\operatorname{sgn}(j)R/T$, el costo de tangencia en el exponente es $O(A)$ y se gana al menos $|j|-O(1)$ por el desplazamiento de los bloques. Luego $\mathbb{E} Z_j\le C e^{CA-|j|}$. Fuera de $|j|\le C_2(A+1)$ la suma de estas cotas es menor que uno eligiendo $C_2$ grande. Tomando $A$ suficientemente grande frente a $\gamma,C_2$, algún índice restante cumple $\mathbb{E} Z_j\ge2$. Cauchy–Schwarz da $\mathbb{P}(Z_j\ge3/2)\ge c_A>0$. Por tanto para un $D_A$ fijo todo límite cumple

$$
\mathbb{P}\!\left\{\max_{|x|,|y|\le D_A}\mathcal{L}(x,0;y,A)
\ge \log(4/3)\right\}\ge c_A .
$$

Se usó la aproximación uniforme y Portmanteau para el evento cerrado. En cambio, para cada par determinista $\mathbb{E} \mathcal{L}(x,0;y,A)\le0$ por el mayorante lineal, $\mathbb{E} W_{AT}(r)\le ATv(r)$, la integrabilidad uniforme puntual y el costo despreciable del fallo de acceso. Estas dos afirmaciones excluyen un límite determinista.

### 14.5. Perfiles de forma y límites deterministas

Conviene introducir la pérdida de forma reescalada

$$
q_T(w)=\frac TB\left[v(r)-r\left(c+\frac RT w\right)
-g\left(c+\frac RT w\right)\right].
$$

Se define en compactos arbitrarios para $T$ suficientemente grande. Se tiene $q_T(0)=q'_T(0)=0$ y las pendientes secantes de $q_T'$ están entre $1/K$ y $1/k$ por dualidad y $R^2=TB$. Pasando a una subsucesión podemos suponer $q_T\to q$ en $C^1$ local, con las mismas cotas. Si $r$ es fija y existe $v''(r)>0$, necesariamente $q(w)=w^2/(2v''(r))$.

Para ilustrar la dependencia de la escala, supongamos (Pr) con $p'>p\ge2$ y tomemos $B=T^{1/p}$. A lo largo de cada subsucesión como la anterior se obtiene en probabilidad, uniformemente en compactos,

$$
\mathcal{L}_T(x,a;y,d)\ \longrightarrow\
-(d-a) q\big((y-x)/(d-a)\big).
$$

En efecto, para cada cuádrupla fija el error respecto de la forma tiene norma $O(T^{1/p'})=o(B)$ por (Todos) y (SupTodos) a la escala menor, centrando la velocidad exactamente en $(j-i)/(T(d-a))$ con la pendiente dual. Esta pendiente permanece en un compacto interior donde vale la hipótesis con $p'$. El redondeo añade un error $O(1/B)$ y el ajuste ya demostrado eleva la convergencia puntual al resultado en compactos. En particular la mejora de (Pol) implica esta degeneración a la escala $p=2$, con límite parabólico en los puntos de segunda diferenciabilidad.

### 14.6. Regularidad de los límites y existencia de geodésicas

Consideremos los dos casos de (EscL) dados al comienzo, bien (Pr) con $B=T^{1/p}$ o bien los récords para una potencia fija $p$. Pongamos

$$
\xi=\frac{p+1}{2p},\qquad \alpha=\frac{2}{p+1}.
$$

Casi seguramente, todo límite subsecuencial es localmente Hölder de cualquier orden inferior a $\alpha$ en las dos variables espaciales y de cualquier orden inferior a $1/p$ en las dos temporales. Todo par de extremos admite una geodésica de cualquier regularidad Hölder inferior a $\xi$. Por geodésica entendemos una trayectoria continua sobre la cual la composición aditiva se verifica con igualdad en toda partición.

**Error respecto de la forma en tiempos cortos.** Trabajamos en una subsucesión en que también converge $q_T$. Para $s=d-a$ escribamos

$$
E(x,a;y,d)=\mathcal{L}(x,a;y,d)+s q((y-x)/s).
$$

Para cada $D\ge1$ y $0<\epsilon<1/p$ hay casi seguramente una constante finita $C_\omega$ tal que

$$
|E(x,a;y,d)|\le C_\omega\,s^{1/p-\epsilon}
(1+|x|+|y|)^\epsilon,
\qquad |a|,|d|\le D,\quad 0<s\le 2D.                    \tag{EscErr}
$$

Para probarlo tomamos $\lambda$ diádico en $(0,1]$ y $\lambda\le s\le2\lambda$. Usamos como nuevas escalas $T'=\lambda T$, $B'=\lambda^{1/p}B$, $R'=\lambda^\xi R$. Se dispone de (EscL) para estas escalas con constante de presión uniforme en $\lambda$, pues para $a'\ge1/B'$ se tiene en ambos casos

$$
\Delta_{a'}(z)\le C (B^p/T)(a')^p
\le C ((B')^3/T')(a')^3 .
$$

Para los récords esto es la selección de [F, (Esc)]. Allí además $B=o(\sqrt T)$ por (Pol), de modo que también $B'\le\sqrt{T'}$ eventualmente para cada $\lambda$ fijo. El margen $d_0 T^{-1/4000}$ admite un factor fijo dependiente de $\lambda$ al expresarlo en $T'$, lo que sólo modifica el umbral de inicio. Podemos cambiar la pendiente en $O(R'/T')$ con constante arbitraria fija antes del límite.

Partamos el espacio en intervalos de longitud $\lambda^\xi$ con índices $i,j\in\mathbb{Z}$ para los dos extremos y sea $m=j-i$. En tiempo usamos celdas de lado $\lambda/(1+|m|)$, con $O_D(\lambda^{-1}(1+|m|)^2)$ pares relevantes de celdas para esos índices. En cada par elegimos tiempos representativos admisibles $a_*,d_*$. Repetimos el cambio de pendiente de (ColL) con

$$
q_*=\frac{m\lambda^\xi}{d_*-a_*},\qquad
v'(r_*)=c+q_*R/T .
$$

Tras trasladar el origen temporal a $Ta_*$ y las filas por el entero más cercano a $-cTa_*-Ri\lambda^\xi$, ambas coordenadas espaciales a escala $R'$ respecto de la nueva característica son acotadas por una constante absoluta. En efecto $|q_*|\lambda/(1+|m|)\le\lambda^\xi$ y $q_*(d_*-a_*)=m\lambda^\xi$. Los tiempos en escala $T'$ están en una caja fija con separación al menos uno.

En esta caja el error con respecto a la forma tiene, en el límite, momentos de todos los órdenes acotados en norma uniforme a escala $B'$. Esto se sigue de los momentos de las interpolaciones y la aproximación uniforme ya demostrados, pues el costo entre la nueva tangente y la forma es $O(B')$. Más explícitamente, al campo original se le suma $s q_T((y-x)/s)$ para obtener el error respecto de la forma dividido por $B$, salvo un $O(1/B)$ por redondeo. Este error de forma se conserva con el cambio de pendiente y traslación, con factor $B'/B$ al volver a la escala original. Por Portmanteau y Markov, para todo $h\ge1$,

$$
\mathbb{P}\{\sup_{\mathrm{celda}}|E|>u\lambda^{1/p}\}
\le C_h u^{-h}\qquad (u\ge1).
$$

Cada estimación se toma primero en el límite a $\lambda,i,j$ fijos. Con $u=\lambda^{-\epsilon}(1+\lambda^\xi(|i|+|j|))^\epsilon$, al sumar sobre las celdas se obtiene una cota $C_{D,h,\epsilon}\lambda^{\epsilon h-1-4\xi}$ si $\epsilon h>4$, por suma de las dos series espaciales con el peso cuadrático. Eligiendo $h$ mayor si hace falta se suma también en $\lambda$. Para $s>2$ basta la misma prueba con $\lambda=1$ y constantes dependientes de $D$. Por Borel–Cantelli se obtiene (EscErr), absorbiendo las excepciones finitas por continuidad.

**Interpolación de puntos medios óptimos.** Fijemos extremos en un compacto interior y dividamos recursivamente cada tramo en el punto medio temporal eligiendo un punto espacial óptimo de (CompL). Para un tramo de duración $s$ entre $x,y$ y su punto medio óptimo $z$, se tiene

$$
\left|z-\frac{x+y}2\right|^2
\le C_\omega s^{1+1/p-\epsilon}
(1+|x|+|y|+|z|)^\epsilon .
$$

En efecto, la diferencia de costos de forma de los dos subtramos y del tramo entero es al menos una constante por $|z-(x+y)/2|^2/s$ por convexidad uniforme de $q$. Se usan la igualdad de composición y (EscErr). Escribiendo $M=\max(|x|,|y|)$, se sigue que

$$
1+|z|\le (1+M)(1+C'_\omega s^{\xi-\epsilon/2}).
$$

Para $|z|>M$ basta sustituir $1+|x|+|y|+|z|\le3(1+|z|)$ en la cota anterior, distinguiendo si $1+|z|$ supera el doble de $1+M$. El producto de los factores sobre los niveles es finito, luego todos los puntos construidos están en un compacto común. Si $D_j$ es el mayor incremento espacial de nivel $j$, resulta

$$
D_{j+1}\le D_j/2+C_\omega 2^{-j(\xi-\epsilon/2)} .
$$

Como $\xi<1$, esto da $D_j\le C'_\omega 2^{-j(\xi-\epsilon/2)}$ y por encadenamiento hay una extensión continua con ese exponente Hölder, uniformemente para los extremos indicados. La aditividad se cumple en toda partición diádica por construcción, en sus subparticiones por (CompL), y en toda partición por continuidad. Se pueden usar los mismos puntos óptimos para una sucesión $\epsilon\downarrow0$.

**Incrementos del campo.** Al variar el destino $y$ en una distancia $h$ pequeña, cortamos una geodésica a tiempo $s=h^{1/\xi}$ antes del final y conservamos el sitio de corte $z$. Para el otro destino usamos el mismo sitio como competidor. Ambos premios cortos tienen módulo $O_\omega(s^{1/p-\epsilon})$ por (EscErr), pues las dos distancias al sitio $z$ son $O_\omega(s^{\xi-\epsilon/2})$ y $q(w)\le Cw^2$. Invirtiendo los dos destinos se acota la diferencia absoluta. Se procede igual en el origen. Así se obtiene todo exponente espacial menor que $1/(p\xi)=\alpha$.

Al prolongar en tiempo $h$ manteniendo la coordenada de destino, el minorante usa el mismo destino en el corte y el mayorante el sitio recorrido allí por una geodésica larga. Ese sitio dista $O_\omega(h^{\xi-\epsilon/2})$ del destino. Los premios cortos se controlan como antes, y al primer tramo se le aplica la regularidad espacial recién demostrada. El argumento en el inicio es idéntico. Haciendo $\epsilon$ arbitrariamente pequeño se obtiene todo exponente temporal inferior a $\alpha\xi=1/p$. Las afirmaciones simultáneas se deducen tomando compactos crecientes y una sucesión numerable de exponentes.

### 14.7. Un criterio de no degeneración por la varianza de equilibrio

Bajo (CU) y (Pr), con $B=T^{1/p}$, $R=\sqrt{TB}$, fijemos la pendiente $r$. Para que todos los límites del campo sean aleatorios basta

$$
\liminf_{n\to\infty}
\frac{\operatorname{Var}_{\mu_r}S_n}{n^{2\alpha}}>0 .
\tag{AleL}
$$

En particular para $p=3$ bastaría (IB) con $\chi>0$, o directamente el minorante de (PosM). Este criterio no requiere verificar un minorante de presión.

**Rigidez de cualquier límite determinista.** Supongamos que hay tal límite en una subsucesión y extraigamos de nuevo para que $q_T\to q$. Por traslación, el límite vale $K_s(y-x)$ con $s=d-a$. En efecto, mover el origen temporal por $a$ y las filas en un número entero introduce a lo sumo una fila de error en las coordenadas, despreciable por el ajuste y la aproximación uniforme. Para todos $s>0$ y $z\in\mathbb{R}$,

$$
|K_s(z)+s q(z/s)|\le C s^{1/p} .
$$

Para cada $s,z$ fijos se usa (Todos) y (SupTodos) a duración $sT$, escala de premio $(sT)^{1/p}$ y pendiente centrada en el desplazamiento exacto. Esa pendiente está eventualmente en un mismo compacto interior y las constantes son independientes de $s,z$. Basta pasar al límite en la cota del primer momento.

La composición da $n K_s(z)\le K_{ns}(nz)$, luego $K_s(z)\le-s q(z/s)$ al dividir por $n$ y hacer $n\to\infty$. Si hubiera desigualdad estricta, la función

$$
u\longmapsto
-s q(z/s)-q'(z/s)(u-z)-K_s(u)
$$

tendría mínimo estrictamente positivo. Es continua, positiva en $z$ y en todas partes al menos $(u-z)^2/(2Ks)$, con $K$ de (CU). Por tanto, en toda descomposición de $nz$ en $n$ incrementos, al sumar los premios se perdería al menos $n$ veces ese mínimo respecto de $-ns q(z/s)$. Esto contradice la composición y el error $O((ns)^{1/p})$. Así necesariamente

$$
K_s(z)=-s q(z/s).
$$

**Comparación con dos orígenes.** Partamos de equilibrio independiente de los relojes futuros, con $h_0(0)=0$. Fijemos $s>0$ y pongamos $j=\lfloor csT\rfloor$, $n=\lfloor R\rfloor$,

$$
Y_T=\frac{h_j(sT)+rj-sTv(r)}{B},\qquad
X_T=\frac{h_n(0)+rn}B=-\frac{S_n-rn}B .
$$

Ambas variables tienen media cero. El competidor desde cero da $Y_T\ge\mathcal{L}_T(0,0;0,s)$ cuando hay acceso. Este último campo converge en $L^1$ a cero por rigidez y los momentos puntuales. Al faltar acceso, el camino vertical acota la parte negativa por $(|h_j(0)+rj|+sT|v(r)|)/B$, de costo despreciable por independencia del perfil y el fallo exponencial. Luego $\mathbb{E}|Y_T|=2\mathbb{E} Y_T^-\to0$.

El competidor desde $n$ da ahora $Y_T\ge X_T+\mathcal{L}_T(1,0;0,s)$ con acceso. Por (Esp) los momentos de $X_T$ son uniformemente acotados, ya que $R^\alpha=B$. Usando otra vez la convergencia puntual en $L^1$ y descartando el fallo de acceso, resulta

$$
\limsup_T \mathbb{E} X_T^+\le s q(-1/s)\le \frac{1}{2ks}.
$$

Al enviar $s\to\infty$ obtenemos $X_T\to0$ en $L^1$ por la media cero y en $L^2$ por (Esp). Esto contradice (AleL). El mismo argumento vale para pendientes variables si se dispone del minorante de varianza a lo largo de los pares $r,\lfloor R\rfloor$ de la sucesión considerada.

### 14.8. Minorante de la presión en una ventana de pendientes

Mantengamos (CU), (Pr) y (AleL) en el sentido anterior, con la condición sobre la varianza sólo en $r$. Sea $\beta=(p-1)/2$. Existen $A,c_0>0$ tales que para todo $b>0$ suficientemente pequeño,

$$
\boxed{\displaystyle
\max_{|z-r|\le A b^\beta}\Delta_b(z)\ge c_0 b^p .}     \tag{VentL}
$$

En particular para casi toda pendiente $r$ en que vale (AleL) se tiene $\limsup_{b\downarrow0}\Delta_b(r)/b^p>0$.

**Un paisaje bajo el costo de forma.** Si falla (VentL), hay $b\downarrow0$, $A_b\to\infty$, $\epsilon_b\to0$ con $\Delta_b(z)\le\epsilon_b b^p$ en $|z-r|\le A_b b^\beta$. Tomamos $l_b\to\infty$ tan lentamente que $\epsilon_b l_b^{p-1}\to0$ y ponemos $B=l_b/b$, $T=B^p$, $R=\sqrt{TB}$. Por convexidad en el parámetro positivo, para cada $\theta>0$ fijo y todos esos $z$,

$$
T\Delta_{\theta/B}(z)
\le\theta\epsilon_b l_b^{p-1}\to0 .
$$

Tomamos un límite del campo y de $q_T$. Para una cuádrupla fija de duración $s$ y desplazamiento $y-x$ usamos la pendiente dual $z$ de $(j-i)/(Ts)$. El cambio de pendiente es $O(R/T)=O((b/l_b)^\beta)$. Para $u>0$ la probabilidad de que el premio supere su forma en $uB$ se acota con el premio lineal en $z$ por

$$
\exp\{-\theta u+Ts\Delta_{\theta/B}(z)\}.
$$

Al pasar al límite y hacer $\theta\to\infty$, por continuidad desde cuádruplas racionales se tiene casi seguramente

$$
D(x,a;y,d):=-(d-a) q\big((y-x)/(d-a)\big)
-\mathcal{L}(x,a;y,d)\ge0           \tag{DefL}
$$

en todo punto. A la vez

$$
\mathbb{E} D(x,a;y,d)\le C(d-a)^{1/p}             \tag{MedL}
$$

por (Todos) con duración $(d-a)T$ y pendiente dual exacta, como en la prueba de rigidez. El límite tiene ley invariante por traslaciones espaciales y temporales por la misma aproximación de una fila.

**Un defecto local forzaría una pérdida lineal.** Si (DefL) fuera estricta en algún punto con probabilidad positiva, por continuidad, separabilidad y traslación habría $s>0$, $v\in\mathbb{R}$ y $\eta,\rho,\pi>0$ tales que con probabilidad al menos $\pi$,

$$
D(x,0;y,s)\ge\eta
\quad\text{para } |x|\le\rho,\quad |y-v|\le\rho .
\tag{MalL}
$$

Consideremos el máximo de (CompL) en $n$ tramos consecutivos de duración $s$, desde cero hasta $nv$. Para una trayectoria maximizante de sitios $x_0,\ldots,x_n$, escribamos $u_j=x_j-jv$. Por convexidad uniforme de $q$, sumando los términos de primer orden que se cancelan,

$$
D(0,0;nv,ns)\ \ge\
\sum_{j=1}^n D(x_{j-1},(j-1)s;x_j,js)
+\frac1{2Ks}\sum_{j=1}^n |u_j-u_{j-1}|^2 .
$$

Así, si el lado izquierdo es menor que $\delta n$, la variación total de los $u_j$ es a lo sumo $n\sqrt{2Ks\delta}$.

Aproximemos esa lista por $w_j\in(\rho/4)\mathbb{Z}$ desde $w_0=0$. Se conserva $w_{j-1}$ mientras $|u_j-w_{j-1}|\le\rho/2$ y al romperse esta condición se redondea $u_j$ al sitio de malla más próximo. Cada cambio consume al menos $3\rho/8$ de variación desde el anterior y su módulo es a lo sumo esa variación más $\rho/4$. Por tanto en unidades de malla la variación total de la lista nueva es a lo sumo $m=\lfloor C_{s,\rho} n\sqrt{\delta}\rfloor$. El número de listas posibles es a lo sumo

$$
2^m\binom{n+m}{m}.
$$

Se distribuyen los módulos de los incrementos y luego se eligen sus signos. El logaritmo de esta cota dividido por $n$ tiende a cero uniformemente al hacer $\delta\downarrow0$.

Para cada una de esas listas deterministas, en la losa $j$ pedimos (MalL) trasladado al origen espacial $(j-1)v+w_{j-1}$ y temporal $(j-1)s$. Los sucesos son independientes entre losas y tienen probabilidad al menos $\pi$. La probabilidad de menos de $\pi n/2$ éxitos es a lo sumo $e^{-c_\pi n}$. Eligiendo $\delta$ suficientemente pequeño, por unión el número de éxitos supera o iguala $\pi n/2$ para todas las listas simultáneamente con probabilidad tendiente a uno. A lo sumo $m\le\pi n/4$ éxitos se pierden en índices con cambio de $w_j$. En los demás ambos extremos reales quedan en las ventanas de (MalL), por lo que el defecto total es al menos $\eta\pi n/4$. Esto excluye un defecto menor que $\delta n$ si además $\delta<\eta\pi/4$. Contradice (MedL) al hacer $n\to\infty$. Luego necesariamente $D=0$ en todo punto, lo cual daría un límite determinista en contra de (AleL). Queda probado (VentL).

**Paso a pendientes individuales.** En cada compacto interior, (Pr) y la convexidad de $P(b,\cdot)$ implican

$$
|\Delta_b(z)-\Delta_b(z')|
\le C b^{1+\beta}|z-z'|.
$$

En efecto las secantes de $P$ con paso $\pm b^\beta$ acotan sus subgradientes y difieren de $bv'(z)$ en $O(b^{1+\beta}+b^{p-\beta})$, por (CU) y (Pr). Se integra la cota de derivadas casi en todas partes. Por tanto (VentL) da un intervalo de longitud al menos $c_1 b^\beta$ a distancia a lo sumo $(A+1)b^\beta$ de $r$ donde $\Delta_b\ge c_0 b^p/2$.

Para cada par de enteros positivos $l,m$ consideremos las pendientes con $\Delta_b(z)\le b^p/l$ para todo $0<b<1/m$ dentro del rango de (Pr). Son conjuntos medibles por continuidad y basta trabajar en una familia numerable de compactos interiores. Casi toda pendiente es punto de densidad de cada uno de estos conjuntos al que pertenezca. En tal pendiente, si rige (AleL) y el límite superior fuera cero, se podría tomar $1/l<c_0/2$ y luego $m$ con pertenencia al conjunto. Los intervalos recién obtenidos contradicen la densidad. Esto prueba la afirmación puntual casi en todas partes.

### 14.9. La varianza de los relojes futuros tiene el orden correcto si el equilibrio es rugoso

Hay una consecuencia más de (AleL). En las mismas hipótesis (CU), (Pr) local y (AleL) en $r$, se tiene

$$
\boxed{\mathcal{V}(T)\asymp T^{2/p},\qquad
K_m\asymp m^{2/p}.}                           \tag{RuF}
$$

Aquí $\mathcal{V}$ y $K_m$ son las varianzas condicionales medias de (FutQ). En particular, si $p=3$ y $\liminf_n\operatorname{Var}(S_n)/n>0$, bajo la cota cúbica superior la variación que introducen los relojes futuros desde una misma muestra de equilibrio tiene desviación de orden $T^{1/3}$. No se requiere (IB).

**Una restricción sobre todos los premios si esa varianza desaparece.** El mayorante se probó con (DosQ) y (FutQ). Si falla el minorante de $\mathcal{V}$, pasamos a una sucesión con $\mathcal{V}(T)/B^2\to0$, $B=T^{1/p}$ y $R=\sqrt{TB}$. Tomamos dos futuros independientes desde el mismo perfil. Para $j=\lfloor cT\rfloor$, $i=\lfloor -Rz\rfloor$, ponemos

$$
X_T(-z)=(h_i(0)+ri)/B,\qquad
Y_T=(h_j(T)+rj-Tv(r))/B
$$

y escribimos $\widetilde Y_T$ para la otra copia. La traslación espacial y la cancelación de $h_j(0)$ dan $\mathbb{E}|Y_T-\widetilde Y_T|^2=2\mathcal{V}(T)/B^2$. El par formado por $Y_T$ y todo el perfil inicial es independiente del campo de premios del segundo futuro. Tenemos, salvo falta de acceso,

$$
\widetilde Y_T\ge X_T(-z)+\widetilde{\mathcal{L}}_T(-z,0;0,1).
$$

Las $X_T$ tienen momentos acotados en cada punto por (Esp). Las $Y_T$ tienen media cero y momentos acotados por la prueba de (TrQ) a escala $T^{1/p}$ bajo (Pr), pues el origen de la característica es cero salvo redondeo. Pasamos a un límite conjunto para los $z$ racionales y el campo del segundo futuro. En él, $Y,X$ siguen siendo independientes del campo $\mathcal{L}$ y se tiene simultáneamente

$$
\mathcal{L}(-z,0;0,1)\le Y-X(-z),\qquad z\in\mathbb{Q}.
$$

En esta afirmación la independencia se refiere al par $(Y,X)$ frente al campo. Las dos componentes del par pueden ser dependientes.

Sea $-D(z)$ el supremo esencial de $\mathcal{L}(-z,0;0,1)$. La independencia implica $Y-X(-z)\ge-D(z)$ casi seguramente. El supremo es finito y $D(z)\ge0$ por la media cero. En consecuencia $\mathbb{E}|Y-X(-z)|\le 2D(z)$. A la vez, por (AleL), (Esp) y estacionariedad,

$$
\mathbb{E}|X(-z)-X(-w)|\ge c_1|z-w|^\alpha .
$$

En efecto la varianza es al menos $c|z-w|^{2\alpha}$ y el cuarto momento es a lo sumo $C|z-w|^{4\alpha}$, al tomar el límite para cada par distinto, con constantes independientes del par. Por tanto $D(z)+D(w)\ge c_2|z-w|^\alpha$. Toda sucesión minimizante de $D$ sobre los racionales es acotada por comparación con $w=0$. Extrayendo una subsucesión convergente a $z_*$ y utilizando $\inf D\le D(z)$ se concluye $D(z)\ge c_2|z-z_*|^\alpha/2$. Por traslación, intersección numerable y continuidad del campo, casi seguramente

$$
\mathcal{L}(x,l;y,l+1)\le -c_3|y-x-z_*|^\alpha
\qquad(x,y\in\mathbb{R},\ l\in\mathbb{Z}).           \tag{PerF}
$$

Es una cota global con una misma constante y un desplazamiento preferido determinista.

**Costo de desplazamientos grandes.** Para bloques $I_i=[i,i+1]$, $i\in\mathbb{Z}$, sea $U_{i,j}$ el máximo de $\mathcal{L}(x,0;y,1)$ con $x\in I_i,y\in I_j$. Tenemos, con constantes independientes de $i,j$,

$$
\mathbb{E} e^{U_{i,j}}\le C e^{-d(j-i)^2}.
$$

Para cada par fijo tomamos en el modelo discreto la pendiente $r'$ con $v'(r')=c+(j-i)R/T$. La pérdida al volver a $r$, en unidades de $B$, es al menos $d_1(j-i)^2-C_1|j-i|-o(1)$ por (CU). El momento del máximo lineal sobre los destinos a $r'$ está acotado por prolongación de duración $T$ y $T\Delta_{1/B}(r')\le C$, como en (ParMalla). En el caso sin acceso se mantiene $-\infty$, lo que no afecta la convergencia del máximo para el par fijo. Se pasa al límite primero con la exponencial truncada y luego por monotonía. Así queda probada la cota.

Consideremos las $n$ losas unitarias desde tiempo cero y denotemos por $U^{(l)}$ los correspondientes máximos. Por independencia de losas, con $i_0=0$,

$$
\mathbb{E}\exp\left\{\sup_{i_1,\ldots,i_n\in\mathbb{Z}}
\sum_{l=1}^n\big[ U^{(l)}_{i_{l-1},i_l}
+(d/2)|i_l-i_{l-1}|^2\big]\right\}
\le e^{C n}.
$$

En efecto basta sumar sobre los incrementos enteros. Fuera de un evento de probabilidad $e^{-n}$ el supremo es a lo sumo $(C+1)n$.

**Contradicción con la curvatura.** Fijemos $0<|w|\le1$. Por la cota de primer momento respecto de la forma límite y $q(w)\le C w^2$ se tiene

$$
\mathcal{L}(0,0;nw,n)\ge-C_2 n w^2
$$

con probabilidad tendiente a uno al crecer $n$ para $w$ fijo. En efecto el error medio absoluto es $O(n^{1/p})$, como en la prueba de (AleL). En la intersección con el éxito anterior tomamos una trayectoria óptima en los cortes enteros y escribimos $u_l$ para sus incrementos espaciales. Usando las partes enteras de los sitios como etiquetas, y después (PerF), obtenemos

$$
\frac1n\sum_l |u_l|^2\le C_4,\qquad
\frac1n\sum_l |u_l-z_*|^\alpha\le C_5 w^2 .
$$

Por Hölder para la medida uniforme en los $n$ incrementos,

$$
|w-z_*|\le\frac1n\sum_l|u_l-z_*|
\le \left(\frac1n\sum_l|u_l-z_*|^\alpha\right)^{1/(2-\alpha)}
\left(\frac1n\sum_l|u_l-z_*|^2\right)^{(1-\alpha)/(2-\alpha)}
\le C_6 |w|^{2/(2-\alpha)} .
$$

La desigualdad determinista vale para cada $w$ pequeño con la misma constante. Haciendo $w\to0$ se obtiene primero $z_*=0$ y después una contradicción porque $2/(2-\alpha)>1$. Queda probado el minorante de $\mathcal{V}$. La cota superior de $\mathcal{V}$ en términos de $K_{m_+}$ de (FutQ) transfiere el minorante a $K_m$ tomando $T=m/(c+\epsilon)$. Esto prueba (RuF).

## Qué queda abierto

**Forma.** La mejora de potencia para la semilla sólo necesita (Taylor) en la dirección estudiada. Una función convexa admite desarrollo de segundo orden casi en todas partes, pero esto no da positividad del coeficiente. No hemos verificado esa positividad en una dirección de OSBD. Para el criterio (EquiSolo) basta el contacto bilateral (Q) en una sola pendiente. Las equivalencias uniformes utilizan (CU).

**Presión cúbica.** El objetivo para pasar del exponente obtenido a tres puede formularse sin mencionar la presión. En cada compacto interior de pendientes bajo (CU) bastaría encontrar $D<\infty$ y, para cada $N$ diádico grande y cada pendiente $r$, una longitud $n\in[N,2N]$ con

$$
\mathbb{P}\{|S_n-S_n'|>D\sqrt n\}\le\delta_* .
$$

En una sola pendiente con (Q) basta el ajuste difusivo de las dos réplicas a lo largo de una sucesión de razón acotada, sin uniformidad en pendientes cercanas. Allí se necesita poder elegir el cuantil para cada nivel de error. El argumento de (EquiSolo) conserva una penalización fija en la selección de las escalas, prueba que la evolución tiene un desplazamiento de costo cero en el límite y usa el borrado de losas para excluir una fluctuación en la pendiente seleccionada.

En el criterio uniforme de una longitud por corona la constante pequeña se fija antes de elegir $D$. Por (Anti), una violación de la presión cúbica fuerza dispersión en todas las longitudes a partir de un múltiplo de la escala transversal correspondiente. Otra opción es compartir un perfil inicial y controlar las dos corrientes con futuros independientes a escala $t^{1/3}$. La versión espectral (BanR) da un objetivo concreto para el solapamiento. Todos estos criterios permanecen abiertos a la escala crítica.

**Identificación del límite.** Aun con una cota cúbica superior, para identificar el paisaje dirigido hay que demostrar no degeneración y caracterizar la ley límite. Con (CU), cota cúbica superior y $\liminf_n\operatorname{Var}(S_n)/n>0$, las últimas subsecciones dan no degeneración del campo y varianza de orden $T^{2/3}$ para la contribución de los relojes futuros desde el mismo equilibrio. La varianza de la semilla es otro observable. En particular, ajuste, independencia en intervalos temporales disjuntos y composición por máximos no identifican por sí solos esa ley. Tampoco se ha obtenido una ley de Tracy–Widom para la semilla en el régimen $k=\Theta(t)$. Los límites aleatorios garantizados en las escalas de una hipotética violación de (Pr) son un instrumento para analizar esa violación.

**Lectura de la nota.** La demostración de la mejora de potencia termina en (PolP) y su versión puntual de (IntP). Las secciones posteriores son reducciones para la escala crítica y consecuencias para el campo. Se han tomado como lemas los resultados citados de las notas [A] a [F]. Ésta es una nota de investigación y las demostraciones, en particular los argumentos de uniformidad del puente y del remuestreo, quedan sujetas a revisión.
