# OSBD a densidad fija

De los cumulantes a las covarianzas de intervalos

**Nota de trabajo · 12 de diciembre de 2026**

**Pregunta.** Para $k-1\sim ct$, $0<c<1$, ¿cómo acceder al término cúbico de la presión en la dirección $c$? La condición (C1) de la nota anterior exige controlar cumulantes conjuntos de todos los órdenes en un equilibrio. Aquí se obtiene una vía alternativa con dos observables de un solo sitio y correlaciones de segundo orden bajo cambios de medida.

**Resultado condicional.** Supongamos que, en un equilibrio minimizante de densidad $\rho$, para $Y_i=\eta_i$ y $Y_i=1+\eta_i^+$, todo intervalo finito $J$ y campos de variación total pequeña, se tiene

$$
\left|\operatorname{Cov}_{\mu_z}\!\left(Y_i,\sum_{j\in J}\eta_j\right)\right|
\le C(1+\operatorname{dist}(i,J))^{-p},\qquad p>3/2 .
$$

Se incluye la finitud de las transformadas que definen $\mu_z$. Entonces, con $\chi=\lim_n n^{-1}\operatorname{Var} S_n$,

$$
\boxed{\quad \chi>0,\qquad v'(\rho)=c,\qquad v''(\rho)>0,\qquad
L_c(\beta)=\beta g(c)+\frac{v''(\rho)\chi^2}{24}\beta^3+o(\beta^3).\quad}
$$

La tasa polinómica sólo se usa para la regularidad y la positividad. Para una fórmula exacta de presión basta una cota uniforme que tienda a cero, sin tasa, y sólo para $Y_i=\eta_i$. La hipótesis polinómica y (C1) imponen controles distintos. No se afirma que una implique la otra.

**Resultados de concentración.** Obtenemos sin hipótesis adicionales concentración bilateral para el perfil lineal y para la semilla en compactos interiores. Si la forma tiene contacto cuadrático bilateral en una sola pendiente, se sigue una cota de momentos exponenciales de los gradientes y una estimación para las sumas de equilibrio. Damos también una condición geométrica más débil para el primer resultado de momentos.

**Consecuencias condicionales.** Bajo (CPo) o (C1) se demuestran colas bilaterales en escala $t^{1/3}$, una cota inferior de cola derecha y varianza de orden $t^{2/3}$ para la altura condicionada al acceso. Las secciones finales prueban ajuste en las cuatro coordenadas y composición de los límites subsecuenciales. Se obtiene la constante $4/3$ de la cola derecha en desviaciones moderadas. Quedan abiertas (C1) y la cota de covarianzas para el modelo.

## 1. Modelo y resultados previos empleados

Al sonar un reloj de Poisson de tasa uno en la fila $i$, la altura pasa a ser uno más el máximo de la propia y la de su vecina izquierda. Los relojes son independientes. Sea $H(t,n)$ la altura a $n = k - 1$ avances desde la semilla en cero. En ausencia de acceso vale menos infinito y su peso exponencial a parámetro positivo es cero. Trabajamos en direcciones interiores $0 < c < 1$.

$$
\begin{aligned}
F_\beta(t,n)&=\mathbb{E} e^{\beta H(t,n)},&
L_c(\beta)&=\lim_{t\to\infty,\ n/t\to c}t^{-1}\log F_\beta(t,n),\\
g(c)&=\lim_{t\to\infty,\ n/t\to c}H(t,n)/t,&
\Delta_c(\beta)&=L_c(\beta)-\beta g(c).
\end{aligned}
$$

El límite de altura es en probabilidad. Se usan los resultados de [A], *OSBD a densidad fija*, secciones 2, 3, 5 y 11.3. Desde $(0,t)$ se lee un camino hacia atrás, cobrando uno en cada marca de la fila activa y eligiendo quedarse o pasar a la izquierda. El vector $A$ de premios óptimos hasta cada fila inicial $i$ tiene soporte viable de $-D$ a 0, con $D$ de ley Poisson de media $t$. $A(-n)$ tiene la ley de $H(t,n)$. Para el perfil inicial lineal se escribe

$$
W_t(r)=\max_i\{A(i)-ri\},\quad
v(r)=\lim_t t^{-1}\mathbb{E} W_t(r),\quad
P(\beta,r)=\lim_t t^{-1}\log\mathbb{E} e^{\beta W_t(r)}.
$$

Ambos límites son supremos por concatenación. Se usan las dualidades

$$
g(c)=\min_r(v(r)-cr),\quad
P(\beta,r)=\sup_{x\ge0}(L_x(\beta)+\beta r x),\quad
L_c(\beta)=\min_r(P(\beta,r)-\beta r c).
$$

La presión puntual existe para toda dirección positiva y en $x = 0$ se toma el valor de cero avances. Para cada $c$ interior hay un minimizador de la forma que admite equilibrio estacionario en espacio y tiempo de los gradientes $\eta _{i} = h_{i-1} - h_{i}$ con primer momento finito y densidad determinista. Se puede elegir un extremo del intervalo de minimizadores.

Escribimos $S(I)=\sum_{i\in I}\eta_i$, $S_n=S((0,n])$. Al sonar $i$ se transfiere $f(\eta_i)=1+\eta_i^+$ de $i$ a $i+1$. Usamos de [A] también el orden y la unicidad de los equilibrios a densidad determinista, la identidad de corriente $j=v(\rho)$ y la construcción por promedios temporales en las densidades extremas. La función $v$ es convexa, no decreciente y 1-Lipschitz, con $v(r)\ge 1+\max(r,0)$, por los caminos que permanecen o avanzan en cada marca. De [B], *OSBD y la expansión cúbica de la presión a densidad fija*, usamos la separación estricta de la presión de su tangente (sección 3), y la cota inferior logarítmica de varianza (sección 9). Las referencias [A] y [B] son notas del mismo proyecto. En la última sección se detalla la relación con (C1).

## 2. Concentración bilateral desde un perfil lineal

Sea $W_t(r)$ la altura en cero desde $h_i(0)=-ri$ en la recta entera y $v(r)=\lim_t t^{-1}\mathbb{E} W_t(r)$. Con constantes absolutas uniformes en $r\in\mathbb{R}$ y $t>0$,

$$
0\le t v(r)-\mathbb{E} W_t(r)\le C(1+|r|)\sqrt{t\log(e+t)}.
\tag{Lin}
$$

Además, para $t\ge1$ y $y\ge0$,

$$
\mathbb{P}\{|W_t(r)-tv(r)|>(1+|r|)y\}
\le C(1+t)\exp\{-b\min(y^2/t,y)\}.                              \tag{Gauss}
$$

La prueba da también concentración respecto de la media. Pongamos

$$
a=(1+|r|)^{-1},\quad \lambda=ar,\quad
X_t=a W_t(r),\quad m(t)=\mathbb{E} X_t,\quad \bar v=a v(r).
$$

Entonces para $|\theta|\le\theta_0$ y $t>0$, con $\theta_0>0$ absoluto,

$$
\boxed{\displaystyle
\log\mathbb{E} e^{\theta(X_t-m(t))}\le C\theta^2t,\qquad
\operatorname{Var}X_t\le m(t)m'(t)\le Ct .}                       \tag{Ent}
$$

La misma interpolación mediante un cambio determinista de tiempo funciona para ambos signos de $\theta$.

**Normalización y regularidad de la media.** En el modelo escalado la altura inicial es $-\lambda i$ y cada marca paga $a$. Una trayectoria de $k$ marcas y $n$ avances recibe premio $ak+\lambda n\le k$ pues $a+|\lambda|=1$. Por exploración de las palabras de decisiones, el número máximo $M_t$ de marcas en un camino desde un extremo fijo satisface $\mathbb{P}(M_t\ge k)\le(2t)^k/k!$. Así $0\le m(t)\le Ct$ y por superaditividad $m(t)\le t\bar v$.

La media es Lipschitz con constante uniforme. Para los gradientes del perfil escalado, $\eta_i=h_{i-1}-h_i$, la transferencia en el reloj $i$ es $f_a(x)=a+x^+$ y la masa retenida es $\min(0,x)-a$. Acoplamos los gradientes del perfil lineal con los de un equilibrio fijo $\mu$ de primer momento multiplicados por $a$, mediante relojes comunes. Dicho equilibrio se obtiene, por ejemplo, minimizando para la dirección $1/2$ en [A]. Ambas partes de una discrepancia tras la transferencia tienen el mismo signo débil. Por compensación y traslación, las cancelaciones en el sitio de llegada sólo disminuyen la discrepancia absoluta media por sitio. Comparando con su valor inicial resulta

$$
0\le m'(t)=\mathbb{E} f_a(\eta_0(t))\le a+|\lambda|+2a\mathbb{E}_\mu|\eta_0|
\le C ,
$$

donde el último momento es del equilibrio sin escalar. Las medias de los incrementos a tiempos acotados son continuas por la cota de $M_t$ y la ausencia de marcas a tiempo determinista. Esto también justifica la identidad para la derivada por compensación.

**Semigrupo inverso.** Para un vector $A$ con soporte viable finito no vacío y los demás valores $-\infty$, ponemos $U(A)=\max_i(A_i-\lambda i)$. El reloj $i$ transforma $A$ en $R_i A$ sustituyendo

$$
A_i\mapsto A_i+a,\qquad
A_{i-1}\mapsto\max\{A_{i-1},A_i+a\}
$$

con los valores anteriores en los miembros derechos. Denotamos por $\mathcal{L}$ el generador y por $P_s$ el semigrupo. Escribimos $V_s=P_s U$. La dualidad de caminos hacia atrás da

$$
V_s(A)=\mathbb{E}\max_i(A_i+h_i(s)),
\qquad V_s(\delta_0)=m(s) ,
$$

donde $\delta_0$ representa la única entrada viable cero en la fila cero y $h(s)$ se inicia en el perfil lineal escalado. Si $p_i(s,A)=V_s(R_i A)-V_s(A)$, entonces

$$
0\le p_i(s,A)\le m'(s),\qquad
\sum_i p_i(s,A)=\partial_s V_s(A).
\tag{Sal}
$$

En efecto, en la representación con $h(s)$ el cambio consiste en actualizar sólo la fila $i$. La variación del máximo está acotada por $f_a(\eta_i(s))$, de media $m'(s)$. La segunda igualdad se obtiene sumando esos cambios por compensación. Sólo contribuyen las filas del soporte viable, y la continuidad de los términos se sigue de la misma dominación a tiempos acotados.

**Cambio de tiempo.** Para $\theta\ne0$ ponemos

$$
c_s=\frac{e^{\theta m'(s)}-1}{\theta m'(s)},
\qquad T(s)=\int_0^s\frac{du}{c_u}.
$$

Por convexidad de la exponencial y (Sal),

$$
\mathcal{L} e^{\theta V_s}(A)
\le e^{\theta V_s(A)}
\frac{e^{\theta m'(s)}-1}{m'(s)}\,\partial_s V_s(A)
=c_s\,\partial_s e^{\theta V_s(A)} .
$$

El sentido de esta desigualdad se conserva también para $\theta<0$. En consecuencia

$$
\mathbb{E} e^{\theta X_{T(s)}}\le e^{\theta m(s)} .
\tag{Reloj}
$$

En detalle, se aplica la desigualdad a la función $e^{\theta V_{T^{-1}(T(s)-u)}(A_u)}$ a lo largo de la dinámica inversa iniciada en $\delta_0$, para $0\le u\le T(s)$. La deriva es no positiva. Localizando en el soporte y las alturas y aplicando Fatou se obtiene (Reloj). La no explosión se sigue de la finitud del cono de dependencia.

Para $z\ge0$ se tiene $1-z\le z/(e^z-1)\le1$ y $1\le z/(1-e^{-z})\le1+z$, tomando los cocientes por continuidad en cero. Así

$$
\begin{array}{ll}
s-\theta m(s)\le T(s)\le s,&\theta>0,\\
s\le T(s)\le s+|\theta|m(s),&\theta<0 .
\end{array}                                                        \tag{Tiem}
$$

Para $|\theta|\le\theta_0$ pequeño se tiene $s/2\le T(s)\le2s$ y el cambio de tiempo es sobreyectivo. Tomemos $s=T^{-1}(t)$. Como $|s-t|\le C|\theta|t$, por (Reloj) y la cota de $m'$ se sigue la primera parte de (Ent). A $t$ fijo la expansión de $1/c_u$ uniforme en $u$ da

$$
T(s)=s-\tfrac12\theta m(s)+O(\theta^2 s),\qquad
T^{-1}(t)=t+\tfrac12\theta m(t)+O_t(\theta^2).
$$

Comparando los términos de segundo orden de la desigualdad $\log\mathbb{E} e^{\theta X_t}\le\theta m(T^{-1}(t))$ en el origen queda la cota más precisa de varianza en (Ent).

**Estimación del sesgo y colas.** Para $0<\theta\le\theta_0$, denotemos por $F_{\theta a}(t,n)$ el momento exponencial de la semilla a $n$ avances en el modelo sin escalar, con contribución cero en caso de no acceso. Utilizamos

$$
e^{\theta t\bar v}\le
\sum_{n\ge0}e^{\theta\lambda n}F_{\theta a}(t,n)
\le (Dt+1)\mathbb{E} e^{\theta X_t}+e^{-t}.                           \tag{Suma}
$$

Para la primera desigualdad, la suma es submultiplicativa por corte temporal y domina el momento del máximo. El límite de su logaritmo normalizado es entonces al menos $\theta\bar v$ por Jensen. Para la segunda, cada término a desplazamiento $n\le Dt$ está acotado por el momento del máximo. La cola se controla mediante $F_{\theta a}(t,n)\le e^{(q-1)t}(qt)^n/n!$, con $q=e^{\theta a}$, por integración en las marcas de llegada, usando un factor adicional $e^{n-Dt}$ y tomando $D$ suficientemente grande absoluto. Por (Suma) y (Ent), para $t\ge1$,

$$
\theta t\bar v\le\theta m(t)+C\theta^2t+C\log(e+t).
$$

Elegir $\theta$ de orden $\sqrt{\log(e+t)/t}$ da (Lin), ajustando la constante para $0<t<1$. Para $y$ mayor que una constante suficientemente grande por $\sqrt{t\log(e+t)}$ se aplica Chernoff a (Ent) con $|\theta|$ una constante pequeña por $\min(y/t,1)$ y se usa (Lin). Para los demás $y$ se reduce $b$ en (Gauss) para que su miembro derecho sea al menos uno.

## 3. De perfiles libres a extremos fijos por una recursión geométrica

Sea $H(t,n)$ la altura de semilla desde la fila cero hasta la fila $n$ y pongamos, para $t>0$ y $m$ real,

$$
G(t,m)=\inf_{r\in\mathbb{R}}\{t v(r)-r m\}.
$$

En $0<m<t$ se tiene $G(t,m)=t g(m/t)$. Usamos también los valores de borde y el valor $-\infty$ fuera de $[0,t]$, que se sigue de la cota de Lipschitz y la monotonía de $v$. La función $G$ es cóncava y homogénea. La cantidad

$$
J(r)=v(r)-r/2
$$

está comprendida entre $1+|r|/2$ y $C(1+|r|)$.

**Resultado.** Para cada compacto $K\subset(0,1)$ hay constantes $C,b>0$ tales que para todo $T\ge1$ y $0\le y\le T$ se tiene

$$
\mathbb{P}\!\left\{\max_{n/T\in K}
|H(T,n)-Tg(n/T)|>y\right\}
\le C(1+T)\exp(-b y^2/T).                                      \tag{Pto}
$$

La condición $y\le T$ tiene en cuenta el valor $-\infty$ en caso de inaccesibilidad. Si se reemplaza $H$ por su parte positiva, la cota se extiende a todo $y$ con $\min(y^2/T,y)$ en el exponente. En particular, salvo probabilidad $O_{K,N}(T^{-N})$, hay accesibilidad simultánea y error $O_{K,N}(\sqrt{T\log(e+T)})$ para todos los enteros $n/T\in K$. No se requieren derivadas de la forma.

### 3.1. Evento común

En el argumento $T$ se mantiene fijo y usaremos las longitudes $t=T,(2/3)T,(2/3)^2 T,\ldots$ hasta el primer valor $t\le 100 C_0^2 L^2$, incluido éste, con $L^2=\log(e+T)+u$, $0\le u\le b_0 T$ y $C_0$ constante grande a elegir. Se toma $b_0>0$ suficientemente pequeño al final y se supone $T>100 C_0^2 L^2$, lo que vale para $T$ grande. En particular todas las longitudes usadas son mayores que $C_0^2 L^2$ y hay $O(\log T)$ niveles. Escribimos $\delta_s=L\sqrt s$.

Para cada nivel no terminal se lee la losa final de duración $\tau=t/3$ hacia atrás, desde cualquiera de los extremos enteros entre 0 y $\lceil T\rceil$. Si $A(q)$ es el mejor premio de $q$ avances en esa losa con ese extremo, definimos $W(r)=\max_q(A(q)+rq)$. Pedimos, para todo $r$ real,

$$
|W(r)-\tau v(r)|\le e J(r),\qquad e=K_0\delta_\tau.               \tag{Losa}
$$

Para $K_0$ suficientemente grande, y después $C_0$ suficientemente grande según $K_0$, esto vale simultáneamente salvo probabilidad $O(e^{-u})$. En efecto, $W(r)/(1+|r|)$ es una función de $\lambda=r/(1+|r|)$ dada por el máximo de $(1-|\lambda|)A(q)+\lambda q$. Su constante de Lipschitz es a lo sumo dos veces el máximo número de marcas $M_\tau$ con extremo fijado, que es $O(\tau)$ salvo probabilidad exponencial. Para $v(r)/(1+|r|)$ se usa la misma cota en esperanza dividida por $\tau$ y se toma límite. Basta así una malla de paso a lo sumo $T^{-2}$ en $(-1,1)$, con distancia a los extremos a lo sumo $T^{-2}$, y una unión en (Gauss) sobre un número polinómico de pruebas. En cada una el exponente es al menos una constante por $K_0^2 L^2$, pues $\tau\ge K_0^2 L^2$ para $C_0$ grande. Incluimos también el horizonte completo $T$ entre las pruebas con el mismo tipo de error, tomando entonces $e=K_0\delta_T$.

En el último nivel se pedirá directamente una cota inferior de altura de semilla entre pares de filas de la ventana inicial. Su justificación se da más abajo. La recursión utiliza losas con tiempos iniciales y finales deterministas, y extremos espaciales que pueden depender del entorno.

### 3.2. Lema de dos desplazamientos

Probaremos por inducción desde el último nivel hacia el primero que todo desplazamiento entero $n\ge0$ entre dos filas de la ventana, en $[0,t]$, satisface la cota

$$
H(t,n)\ge G(t-C_0\delta_t,n-C_0\delta_t/2),                     \tag{Ero}
$$

con la traslación de origen que corresponda. La afirmación es vacía si $n\notin[C_0\delta_t/2,t-C_0\delta_t/2]$. En el último nivel los demás $n/t$ pertenecen a $[1/20,19/20]$. Además

$$
G(t-C_0\delta_t,n-C_0\delta_t/2)
\le G(t,n)-C_0\delta_t\le G(t,n)-t/10 ,
$$

por $J\ge1$. La cola inferior exponencial de la forma a error macroscópico fijo, (Inf) de [A], es uniforme en este compacto. Esta uniformidad se obtiene también por contradicción extrayendo una subsucesión con $n/t$ convergente y usando la prueba por bloques para su dirección límite. La unión sobre pares de filas prueba la base con el costo probabilístico indicado, ya que el exponente es al menos una constante por $C_0^2 L^2$.

Consideremos el paso de $h=2t/3$ a $t$ y escribamos

$$
\tau=t/3,\qquad a=\tau+e,\qquad b=h-C_0\delta_h,\qquad
x=\frac{n-C_0\delta_h/2+e/2}{a+b},\qquad q_*=a x-e/2 .
$$

La elección $t>100 C_0^2L^2$ y $C_0$ suficientemente grande respecto de $K_0$ garantizan $a\le b\le 2a$ y

$$
C_0(\delta_t-\delta_h)\ge(1+2b/a)e .                            \tag{Marg}
$$

Por el intervalo admisible de $n$ se tiene

$$
\min(x,1-x)\ge
\frac{C_0(\delta_t-\delta_h)+e}{2(a+b)}\ge e/a.
$$

Luego $e/2\le q_*\le\tau-e/2$. El mayor desplazamiento viable en la losa final es al menos $\tau-e/2$, pues en (Losa) se puede dividir por $r$ y dejar $r\to+\infty$, usando $v(r)/r\to1$. Se sigue que el mínimo de $W(r)-r q_*$ se alcanza en algún $r$ finito, incluso si $q_*$ es el extremo derecho, ya que $W$ es máximo de un número finito de funciones afines. Existen dos desplazamientos óptimos $q_-\le q_*\le q_+$ para ese mismo $r$. Se permite que ambos coincidan.

Elijamos $q$ entre ambos de modo que sea el más próximo a $q_*$. La abscisa necesaria para la losa inicial, en las coordenadas de la losa final, es

$$
y=\frac{a}{b}\big(n-q-C_0\delta_h/2\big)-e/2
=q_*+\frac{a}{b}(q_*-q).
$$

Como $a/b\le1$ y se eligió el extremo más cercano, $y\in[q_-,q_+]$. Por la cota superior de (Losa), para cada entero viable $k$ se tiene $A(k)\le G(a,k+e/2)$. Para los dos extremos $A(q_\pm)=W(r)-r q_\pm$. Por concavidad,

$$
G(a,y+e/2)\ge W(r)-r y.
$$

En particular $n-q-C_0\delta_h/2$ pertenece a $[0,b]$, por lo que la fila de corte está entre el origen y el destino. La hipótesis inductiva en $h$ puede aplicarse sin ninguna independencia adicional. La concatenación da

$$
\begin{aligned}
H(t,n)&\ge W(r)-rq+G(b,n-q-C_0\delta_h/2)\\
&\ge (1+b/a)W(r)-r(q+(b/a)y)\\
&\ge t v(r)-rn-
\big[C_0\delta_h+(1+2b/a)e\big]J(r)\\
&\ge G(t-C_0\delta_t,n-C_0\delta_t/2).
\end{aligned}
$$

La tercera línea utiliza la cota inferior de (Losa) y la última usa (Marg). Esto concluye la inducción. Sólo se necesitó una aplicación de la hipótesis inductiva en cada escala.

Para $n/T\in K$ la parte derecha de (Ero) difiere de $G(T,n)$ en $O_K(C_0\delta_T)$ por Lipschitz local de $g$. Para la cota superior basta (Losa) en el horizonte completo, eligiendo una pendiente minimizante para $n/T$, uniformemente acotada por coercividad. Así, para $b_0$ suficientemente pequeño según $K$ y las constantes anteriores,

$$
\mathbb{P}\!\left\{\max_{n/T\in K}|H(T,n)-Tg(n/T)|
> C_K\sqrt{T(\log(e+T)+u)}\right\}\le C_K e^{-u},
\qquad 0\le u\le b_0T .
$$

Sustituyendo $u=a y^2/T-\log(e+T)$, con $a>0$ pequeño, y usando la cota trivial si $u<0$, obtenemos (Pto) tras ajustar constantes. Para la parte positiva y $T<y\le C T$ basta aplicar (Pto) en $T$ reduciendo el exponente según $C$. Para $y>CT$ con $C$ grande se usa la cola de $M_T$ y una unión sobre los posibles extremos.

## 4. Del perfil lineal a los incrementos de equilibrio

En esta sección sólo imponemos una condición sobre la forma en una pendiente $\rho$. Sean $c\in(0,1)$, $0<\kappa\le K$ y $a_0>0$ tales que

$$
\kappa a^2\le v(\rho+a)-v(\rho)-ca\le K a^2
\qquad (|a|\le a_0).                    \tag{Q}
$$

No se necesita que $v$ sea diferenciable en puntos próximos. La densidad $\rho$ es el único minimizador de $v(r)-cr$, de modo que existe equilibrio de densidad determinista $\rho$ por el principio variacional de [A].

**Proposición.** Para $S_n=\eta_1+\cdots+\eta_n$ bajo ese equilibrio existen $C,b>0$ tales que

$$
\boxed{\displaystyle
\mathbb{P}_\rho\{|S_n-\rho n|>z\}
\le C(1+n)^2 \exp\{-b\min(z^3/n^2,z)\}
\qquad(n\ge1,\ z>0).}                                \tag{Esp}
$$

En particular se obtiene un momento exponencial para $|\eta_0|$. Para cada $p\ge1$ se tiene

$$
\|S_n-\rho n\|_p
\le C\{ n^{2/3}(\log(2+n)+p)^{1/3}+\log(2+n)+p\}.
\tag{Mom}
$$

La prueba usa el orden planar de los caminos y una sucesión de inclinaciones que se acercan a $\rho$ a medida que se aleja el tiempo inicial.

### 4.1. Comparación de dos horizontes

En los mismos relojes anteriores al instante cero, sea $h_s^r(x)$ la altura en $(0,x)$ desde el perfil $-ri$ en tiempo $-s$. Así $h_s^r(x)+rx$ tiene la ley de $W_s(r)$. Definimos $Y_s^r=h_s^r(0)-h_s^r(n)$. Fijamos $\theta\in(0,1/2)$ tan pequeño que $4K\theta\le\kappa/8$ y después un entero $L\ge2$ tal que $L\theta^4\ge2$. Para $0<a\le a_0$ y $0\le a'\le\theta a$ ponemos

$$
r_\pm=\rho\pm a,\qquad r'_\pm=\rho\pm a'.
$$

Siempre que $s\ge1$ y $n\le\kappa as/4$, salvo probabilidad a lo sumo $C(1+s)^2e^{-bsa^4}$,

$$
Y_s^{r_-}\le Y_{Ls}^{r'_-},
\qquad Y_s^{r_+}\ge Y_{Ls}^{r'_+}.                   \tag{Ord}
$$

Para verlo, sea $m$ el desplazamiento hacia la izquierda de un camino óptimo hasta el corte de tiempo $-s$, leído desde su extremo en tiempo cero. Para el horizonte corto de inclinación $r_-$, al reemplazar $r_-$ por $\rho$ el premio anclado del mismo camino aumenta en $am$. Por (Gauss), si las dos alturas ancladas se desvían de sus valores de forma en a lo sumo $\varepsilon sa^2$, obtenemos

$$
m/s\le \frac{v(\rho)-v(r_-)}a+2\varepsilon a
\le c-(\kappa-2\varepsilon)a .
$$

Para $r_+$, usando el mismo competidor en el sentido contrario, $m/s\ge c+(\kappa-2\varepsilon)a$.

Para el horizonte largo y cualquiera de $r'=r'_\pm$, el premio anclado de un camino óptimo desde la fila $x$ se descompone como

$$
h_{Ls}^{r'}(x)+r'x
=H_s^x(m)+r'm+
\left(\widetilde h_{(L-1)s}^{r'}(x-m)+r'(x-m)\right).
$$

Aquí $H_s^x(m)$ es el premio óptimo sin inclinación en la losa adyacente al instante cero, y la tilde usa la losa anterior. Con probabilidad al menos $1-e^{-b s}$ todos los $m$ viables en la losa corta son a lo sumo $3s$ para cada extremo fijo. Aplicamos (Gauss) al horizonte largo y a las alturas de la losa anterior en esas filas, con tolerancia $\varepsilon sa^2$. En el evento favorable queda

$$
H_s^x(m)+r'm\ge sv(r')-2\varepsilon sa^2.
$$

La comparación en la losa corta con la pendiente $r'-\theta a$, para $r'=r'_-$, y una aplicación más de (Gauss) implican

$$
\frac ms
\ge \frac{v(r')-v(r'-\theta a)}{\theta a}
-\frac{3\varepsilon a}{\theta}
\ge c-(4K\theta+3\varepsilon/\theta)a .
$$

La última desigualdad usa (Q) y $a'+\theta a\le2\theta a$. Análogamente, para $r'=r'_+$ se compara con $r'+\theta a$ y se obtiene $m/s\le c+(4K\theta+3\varepsilon/\theta)a$. En todas estas aplicaciones el número de variables controladas es $O(1+s)$, $L$ es fijo y las tolerancias son una constante por $sa^2$. La unión de los errores satisface la cota de (Ord).

Tomamos $\varepsilon$ tan pequeño que $\kappa-2\varepsilon\ge3\kappa/4$ y $4K\theta+3\varepsilon/\theta\le\kappa/4$. Para el signo negativo, el óptimo largo desde $n$ llega al corte a la izquierda del óptimo corto desde cero. Como al tiempo final el orden se invierte, los dos caminos se encuentran. En efecto, sólo se avanza una fila por vez y las marcas son distintas. Al intercambiar sus tramos después del encuentro se producen dos caminos admisibles con los mismos premios totales sumados, lo que prueba $h_s^{r_-}(0)+h_{Ls}^{r'_-}(n)\le h_s^{r_-}(n)+h_{Ls}^{r'_-}(0)$. Para el signo positivo se hace lo mismo con el óptimo largo desde cero y el corto desde $n$. Esto prueba (Ord), sin necesidad de unicidad de los óptimos.

### 4.2. Encaje a todas las escalas

Partimos de un horizonte base $s$ y de una perturbación $a$ con $n\le\kappa as/4$. Para $T\ge Ls$, escribimos $T=L^J s_*$, $s_*\in[s,Ls)$, $J\ge1$. Aplicamos (Ord) en la cadena de tiempos $s_j=L^j s_*$ con perturbaciones $a_j=\theta^j a$ hasta $j=J-1$, y en el último paso tomamos $a_J=0$. En cada paso $s_j a_j\ge sa$ y $s_j a_j^4\ge2^j sa^4$. En consecuencia, si $sa^4\ge1$,

$$
Y_{s_*}^{\rho-a}\le Y_T^\rho\le Y_{s_*}^{\rho+a}
\tag{Enc}
$$

salvo probabilidad a lo sumo

$$
C(1+s)^2 \sum_{j\ge0} L^{2j}e^{-b2^j sa^4}
\le C'(1+s)^2 e^{-b' sa^4}.
$$

Cuando $sa^4<1$ la misma cota final se hace trivial aumentando la constante.

Para $z>0$ elegimos

$$
a=\min\{a_0,z/(4n)\},\qquad
s=C_0\max\{n/a,z,1\}
$$

con $C_0$ grande fijo. Se tiene $na\le z/4$. Por (Gauss) en los dos extremos de cada perfil de (Enc) y porque $s_*\le Ls$, se obtiene uniformemente en $T\ge Ls$

$$
\mathbb{P}\{|Y_T^\rho-\rho n|>z\}
\le C(1+s)^2
\left(e^{-b sa^4}+e^{-b\min(z^2/s,z)}\right).
$$

Para $1\le z\le n$ los dos exponentes positivos son al menos una constante por $z^3/n^2$ y $s\le C n^2/z$. Cuando $z\ge n$, ambos son al menos una constante por $z$ y $s\le C z$. En el primer caso, si $z^3/n^2\le C_1\log(2+n)$ se usa la cota trivial uno y se reduce el exponente final. En el rango restante se absorben los factores polinómicos sobrantes en la exponencial tomando $C_1$ grande. En el segundo caso basta absorber $(1+z)^2$. Para $z<1$ se usa de nuevo la cota trivial.

**Paso al equilibrio.** El perfil inicial entero $\lfloor-\rho i+U\rfloor$, con $U$ uniforme en $[0,1)$, difiere del lineal en a lo sumo uno, lo que cambia la diferencia de alturas en a lo sumo dos por contracción. El promedio de sus leyes de gradientes en tiempos de cero a $T$ converge débilmente al equilibrio de densidad $\rho$. En efecto, como se prueba en [A], cada límite es minimizante, sus componentes de densidad determinista tienen densidades que minimizan $v(r)-cr$ y (Q) fuerza que todas valgan $\rho$. La unicidad a densidad determinista identifica el límite. Promediamos la cota uniforme anterior a $n,z$ fijos y hacemos tender $T$ a infinito. El error de dos unidades se absorbe cambiando constantes. Esto da (Esp). Finalmente, para $y\ge0$, sustituyendo $z=C[n^{2/3}(\log(2+n)+y)^{1/3}+\log(2+n)+y]$ en (Esp) se obtiene una cota $e^{-y}$ tomando $C$ grande. Integración da (Mom).

## 5. Momentos exponenciales bajo una condición geométrica más débil

Para controlar un único gradiente interesa separar los dos signos. En particular, no se necesita curvatura local cerca de la densidad estudiada. Basta que a cada lado de ella se puedan elegir intervalos consecutivos donde la pérdida de Jensen de $v$ no sea demasiado pequeña en promedio logarítmico.

Sea $\rho$ una densidad determinista realizada por un equilibrio y minimizante de $v(r)-cr$ para algún $0<c<1$. Supongamos que hay una sucesión estrictamente creciente $r_0<r_1<\cdots\to r_*\le \rho$ tal que, poniendo

$$
a_j=v(r_j)+v(r_{j+1})-2v((r_j+r_{j+1})/2),
$$

se tiene

$$
a_j>0\quad(j\ge0),\qquad
\sum_{j\ge0}2^{-j}\log^+(1/a_j)<\infty .                     \tag{Geom}
$$

Entonces, con $S_n=\sum_{i=1}^n\eta_i$,

$$
\mathbb{P}_\rho\{S_n<r_0 n-z\}
\le C(1+n)\exp\{-b\min(z^2/n,z)\},
\qquad n\ge1,\quad z>0.                       \tag{Lat}
$$

Para una sucesión estrictamente decreciente de límite $r_*\ge\rho$ que satisface (Geom), se obtiene la misma cota para $\mathbb{P}_\rho\{S_n>r_0n+z\}$. En particular, con ambas sucesiones se obtiene $\mathbb{E}_\rho e^{b'|\eta_0|}<\infty$ para algún $b'>0$. Las dos sucesiones pueden converger a puntos distintos de $\rho$.

**Preparación.** Probamos el caso creciente. Quitando si es necesario un prefijo podemos suponer $\delta_j=(r_{j+1}-r_j)/2\le1$. La cota con el nuevo $r_0$ implica la original. Denotemos por $u_j$ y $w_j$ las pendientes secantes de $v$ en la primera y segunda mitad del intervalo $[r_j,r_{j+1}]$. Entonces

$$
0<d_j=w_j-u_j=a_j/\delta_j\le1,\qquad
0<a_j\le d_j.
$$

Para $S\ge s\ge1$ y $r'\in [r_{j+1},\rho]$ comparamos los horizontes $s$ y $S$ en la notación $Y_s^r=h_s^r(0)-h_s^r(n)$ de (Ord). Si $n\le s d_j/2$, se tiene

$$
\mathbb{P}\{Y_s^{r_j}>Y_S^{r'}\}
\le C(1+S)^2\exp\{-b s^2 a_j^2/S\}.                              \tag{Paso}
$$

En efecto usamos (Gauss) con tolerancia $s a_j/20$ para los dos perfiles anclados de pendientes $r_j,r_j+\delta_j$ desde cero y para el perfil de pendiente $r'-\delta_j$ desde $n$, todos de horizonte $s$. Para el horizonte largo usamos la misma tolerancia en el perfil de pendiente $r'$ desde $n$ y en la losa precedente de duración $S-s$ desde todos los $n-m$ con $0\le m\le3s$. Si $S-s<1$, la cota a usar se deduce directamente del conteo de caminos de duración uno y del acotamiento uniforme de las pendientes. El evento de que existan desplazamientos mayores que $3s$ en la losa corta tiene probabilidad exponencialmente pequeña en $s$. La unión de los errores cuesta a lo sumo el miembro derecho de (Paso).

En el evento restante, el desplazamiento del óptimo corto desde cero, dividido por $s$, es a lo sumo $u_j+d_j/10$. El del óptimo largo desde $n$ hasta el corte, dividido por $s$, es al menos

$$
\frac{v(r')-v(r'-\delta_j)}{\delta_j}-3d_j/20
\ge w_j-3d_j/20
$$

por convexidad. Como en (Ord), la inversión del orden fuerza un encuentro, lo que da (Paso) por intercambio de tramos.

**Elección de los horizontes.** Escribimos $D_j=\log(1/a_j)$ y elegimos

$$
B_j=2D_j+j\log4,\qquad
A_j=2^j\left(M+\sum_{l\ge j}2^{-l-1}B_l\right),
\qquad s_j=t e^{A_j},\qquad t\ge1 .
$$

Las sumas son finitas por (Geom). Para $M$ suficientemente grande se tiene $A_j-B_j\ge\log 2$ y $A_j-D_j\ge\log 2$ para todo $j$, pues $\sup_j 2^{-j} B_j<\infty$. En particular

$$
s_{j+1}\ge2s_j,\qquad s_j d_j\ge 2t,\qquad
\frac{s_j^2a_j^2}{s_{j+1}}=t4^j .
$$

Tomamos $t\ge n$ y cualquier $T\ge s_0$. Si $s_J\le T<s_{J+1}$, aplicamos (Paso) a los pares consecutivos hasta $s_J$ y finalmente desde $s_J$ hasta $T$ con $r'=\rho$. El resultado es $Y_{s_0}^{r_0}\le Y_T^\rho$ salvo probabilidad a lo sumo

$$
C\sum_{j\ge0}(1+s_{j+1})^2 e^{-bt4^j}\le C'e^{-b't}.
$$

Para la última cota basta usar $A_j\le C''2^j$ y absorber los prefactores, aumentando la constante final en tiempos acotados.

**Conclusión.** Elegimos $t=\max(n,z)$. La escala $s_0$ es un múltiplo fijo de $t$. Al aplicar (Gauss) desde ambos extremos de la losa corta se obtiene (Lat) para $Y_T^\rho$, uniformemente para $T\ge s_0$, absorbiendo el factor $1+z$ en la exponencial cuando $z>n$.

Para el paso al equilibrio, si $\rho$ es un extremo del intervalo de minimizadores se usan directamente los promedios temporales del perfil entero redondeado como en la prueba de (Esp). Si $\rho$ no es un extremo, la sucesión creciente está necesariamente a la izquierda del extremo izquierdo o converge a él, pues de otro modo se anularían los $a_j$ por afinidad. Se aplica la misma prueba en ese extremo y se transfiere la cota por el acoplamiento ordenado. Para la sucesión decreciente se invierten los papeles de $0$ y $n$ en la prueba de (Paso), se usa la mitad derecha para el óptimo corto y la izquierda para el largo, y se recurre al extremo derecho. Esto concluye la prueba de (Lat).

**Alcance geométrico.** Es suficiente, por ejemplo, que $a_j\ge\exp(-C\lambda^j)$ para algún $1<\lambda<2$. Una sucesión así puede provenir enteramente de esquinas de una función lineal a trozos. Si una esquina interior al intervalo tiene salto de derivada $p$ y está a distancia al menos $h$ de ambos extremos, entonces $a_j\ge hp$, por integración de la medida de curvatura contra la tienda de altura $\delta_j$. Por tanto el criterio también distingue entre distintas velocidades de acumulación de esquinas. Para una forma que sea lineal a trozos con sólo un número finito de esquinas en cada compacto no existirían estas sucesiones. La existencia para OSBD no se deriva de la mera convexidad de $v$.

## 6. Respuesta a un campo de variación pequeña

Sea $\mu$ un equilibrio en espacio y tiempo de gradientes enteros, de primer momento finito y densidad determinista $\rho$, minimizante para $c\in(0,1)$. Usaremos dos niveles de hipótesis. Para un campo real $z$ de soporte finito pongamos

$$
\|z\|_{\mathrm{TV}}=\sum_{i\in\mathbb{Z}}|z_i-z_{i-1}|,\qquad
Z(z)=\mathbb{E}_\mu e^{-\sum_i z_i\eta_i},\qquad
d\mu_z=Z(z)^{-1}e^{-\sum_i z_i\eta_i}d\mu.
$$

**Criterio cualitativo.** Para algún $a>0$ suponemos $Z(z)<\infty$ siempre que $\|z\|_{\mathrm{TV}}<a$ y, para todo campo así, todo $i$ y todo intervalo entero finito no vacío $J$,

$$
\boxed{\left|\operatorname{Cov}_{\mu_z}(\eta_i,S(J))\right|
\le \psi(\operatorname{dist}(i,J)),\qquad
\psi(0)<\infty,\quad \psi(R)\downarrow0.}                \tag{CI}
$$

Se permiten cancelaciones entre los sitios de $J$. Para una respuesta $m_i(z)=\mathbb{E}_{\mu_z}\eta_i$ se tiene

$$
\frac{d}{dh}m_i(z+h{\bf1}_J)
=-\operatorname{Cov}_{\mu_{z+h{\bf1}_J}}(\eta_i,S(J)).
$$

Toda derivación en una cantidad finita de coordenadas dentro de la bola abierta se justifica por la finitud de transformadas en un entorno. Por sumación por partes, la respuesta a una variación en la dirección $y$ queda acotada por $\psi(0)\|y\|_{\mathrm{TV}}$. En efecto $y$ es suma de indicadores de intervalos con un extremo común y con coeficientes de suma de módulos a lo sumo $\|y\|_{\mathrm{TV}}$. Si el soporte está fuera del radio $R$ se pueden tratar los dos lados por separado, con cota $2\psi(R)\|y\|_{\mathrm{TV}}$.

En consecuencia las medias son uniformemente acotadas. Variando sólo el campo en $i$ e integrando la media, obtenemos momentos exponenciales uniformes de $|\eta_i|$ en toda bola estrictamente menor. Variando el campo en un intervalo $J$ se obtiene asimismo

$$
\mathbb{E}_{\mu_z}e^{h S(J)}\le e^{C|h||J|},\qquad
\operatorname{Var}_{\mu_z}S(J)\le \psi(0)|J|,                    \tag{Unif}
$$

para $|h|$ pequeño según el margen disponible. La segunda cota implica una desigualdad de Bernstein, integrando la segunda derivada del logaritmo de la transformada con el campo modificado.

### 6.1. Leyes en una interfaz

Sea $z$ igual a $u$ en $(-L,0]$, $w$ en $(0,R]$ y cero fuera. Usaremos parámetros de módulo suficientemente pequeño frente a $a$, con margen para las perturbaciones posteriores. Al tender $L,R$ a infinito las leyes locales convergen a una ley $\nu_{u,w}$. En efecto, al prolongar de una vez un tramo por un intervalo alejado de $i$, el cambio de $m_i$ está acotado por el módulo de la amplitud por $\psi$ de la distancia. Esto sigue valiendo tras añadir un campo de prueba $y$ de soporte fijo y variación pequeña. La identidad

$$
\log Z(z+y)-\log Z(z)=-\int_0^1\sum_i y_i m_i(z+\lambda y)\,d\lambda
$$

da convergencia uniforme de las transformadas locales en un entorno de cero. Determinan la ley de cada ventana. Los momentos locales convergen por la cota exponencial. Estos límites dependen continuamente de los parámetros por la uniformidad.

En los bordes exteriores se ven las leyes $\nu_{0,u}$ y $\nu_{w,0}$. Se elimina el tramo más alejado cambiando su campo en bloque. Lejos de todo borde en una región constante $s$ se ve la ley invariante por traslaciones $\mu_s^*=\nu_{s,s}$. Las tres ventanas de tamaño fijo en los bordes son asintóticamente independientes. Para comprobarlo se integran las derivadas mixtas del logaritmo de la transformada en los campos de prueba de dos ventanas. Son combinaciones finitas de covarianzas entre sitios alejados, que tienden a cero por (CI) con $J$ unitario. Se agrupan dos ventanas para separar la tercera.

**Presión estática.** Sea $q_s=\mathbb{E}_{\mu_s^*}\eta_0$. Derivando la media en una caja homogénea $[-N,N]$ se obtiene una suma de covarianzas. Su parte fuera de $[-m,m]$ está acotada en módulo por $2\psi(m)$ uniformemente en $N$. La parte restante converge localmente de manera uniforme. Así $q$ es de clase $C^1$ y

$$
q'_s=-\sum_{i\in\mathbb{Z}}
\operatorname{Cov}_{\mu_s^*}(\eta_0,\eta_i)=:-\chi_s,\qquad
B(s):=\lim_{n\to\infty}\frac1n\log Z(s{\bf1}_{(0,n]})
=-\int_0^s q_z\,dz .                             \tag{BEq}
$$

Cada semiserie converge, posiblemente con signos. La segunda identidad se obtiene promediando las medias en el interior del tramo e integrando en $s$. Por Cesàro, $\chi_s=\lim_n n^{-1}\operatorname{Var}_{\mu_s^*} S_n\ge0$. La cota lineal de varianza prueba convergencia de los promedios en segunda media a $q_s$. Por el teorema ergódico, la densidad es determinista.

**Traslación de la interfaz.** Con $h_0=0$, para $u,w$ suficientemente pequeños en módulo, escribimos $b=u-w$ y $D=B(u)-B(w)$. Vale la identidad para todo $i$ entero

$$
\mathbb{E}_{\nu_{u,w}} e^{b h_i}=e^{iD}.               \tag{Des}
$$

En efecto, en la caja finita la exponencial cambia la frontera central de $0$ a $i$ manteniendo fijos los bordes exteriores. El cociente de normalizaciones tiende a $e^{iD}$. Para comprobar esto, en una caja homogénea el cociente de normalizaciones al añadir un sitio de parámetro $s$ converge por la convergencia local en el borde y la integrabilidad exponencial uniforme. Su logaritmo límite es $B(s)$ por Cesàro. En una caja de dos tramos al prolongar el de la izquierda el logaritmo límite sigue siendo $B(u)$, y para el derecho es $B(w)$, por las mismas leyes en los bordes. Trasladar la frontera equivale, por traslación del campo, a prolongar un tramo y acortar el otro. Finalmente la convergencia de las esperanzas en (Des) se justifica incluso para $|i|$ grande fijo. Bajo el cambio por la exponencial normalizada, la ley es la de la caja con la frontera desplazada, en la que las $|i|$ coordenadas involucradas son uniformemente ajustadas. Esto da integrabilidad uniforme de la exponencial original.

### 6.2. Una identidad de semigrupo para ambos signos

Anclamos el perfil por $h_0(0)=0$ y escribimos $J_i(t)=h_i(t)-h_i(0)$. Por estacionariedad en la caja finita, para toda función cilíndrica acotada $F$,

$$
\mathbb{E}_{\mu_z}\!\left[e^{-uJ_{-L}(t)+bJ_0(t)+wJ_R(t)} F(\eta(t))\right]
=\mathbb{E}_{\mu_z} F(\eta(0)).
$$

La igualdad se obtiene escribiendo el cociente de los pesos en tiempo $t$ y cero mediante las transferencias. Las esperanzas incluyen los relojes futuros independientes. Para pasar al límite a $t$ fijo, cada ventana se calcula salvo probabilidad arbitrariamente pequeña en un cono determinista finito. Estos conos son disjuntos para $L,R$ grandes. Los pesos tienen integrabilidad uniforme. En efecto, si $M$ es el máximo de marcas hacia atrás desde un extremo, $\mathbb{P}(M\ge j)\le(2t)^j/j!$. En $M=j$,

$$
e^{pJ_i(t)}\le e^{pj}\sum_{k=0}^j e^{p(h_{i-k}(0)-h_i(0))}.
$$

Por independencia y (Unif) la esperanza está acotada uniformemente para $p$ pequeño, con margen para Hölder. Se puede pues factorizar en el límite y dividir por la identidad para $F=1$. El resultado es

$$
\boxed{\mathbb{E}_{\nu_{u,w}}[e^{bJ_0(t)} F(\eta(t))]
=e^{tH(u,w)}\mathbb{E}_{\nu_{u,w}}F(\eta(0)).}              \tag{Sem}
$$

En efecto el factor que queda es $\mathbb{E}_{\nu_{u,w}} e^{bJ_0(t)}$. Es multiplicativo por la propiedad de Markov y la identidad, extendida por clase monótona y truncamiento. Es continuo en cero por el control precedente. Su derivada allí es

$$
H(u,w)=\mathbb{E}_{\nu_{u,w}}\left(e^{(u-w)f(\eta_0)}-1\right).
$$

Para verificarla, la contribución de $M\ge2$ a la diferencia es $O(t^2)$ por la misma serie. Con una única marca relevante en cero, el salto es $f(\eta_0)$, y la probabilidad de este evento es $t+O(t^2)$.

La factorización para $F=1$ da $H(0,u)+H(u,w)+H(w,0)=0$. Tomando también $u=w$ se sigue que $H(u,w)=G_0(u)-G_0(w)$, con $G_0(u)=H(u,0)$. Por (Sem) con $u=w=s$ la ley $\mu_s^*$ es estacionaria, por lo que su corriente es $v(q_s)$. La continuidad local y las cotas exponenciales implican

$$
G_0'(s)=\lim_{h\to0}H(s+h,s)/h=v(q_s),\qquad
H(u,w)=\int_w^u v(q_z)\,dz.                                      \tag{Flu}
$$

De (Sem) y (Des), para cualquier entero $i$, por truncamiento,

$$
\mathbb{E}_{\nu_{u,w}} e^{b h_i(t)}=e^{tH(u,w)+iD}.           \tag{Sit}
$$

Además, al ponderar la ley inicial por $e^{b h_i(0)-iD}$ se obtiene la interfaz trasladada al sitio $i$. Es la misma demostración que (Des), insertando una función cilíndrica en el numerador.

### 6.3. Función propia y presión exacta

Para $b=u-w>0$ y un vector $A$ de premios con soporte viable finito no vacío, sea

$$
V_b(A)=\mathbb{E}_{\nu_{u,w}}\exp\{b\max_i(A(i)+h_i(0))\}.
$$

Por (Des) se tiene

$$
\max_i e^{bA(i)+iD}\le V_b(A)\le\sum_i e^{bA(i)+iD}.        \tag{Max}
$$

Si $A_t$ es la exploración hacia atrás durante $t$ iniciada en $A$, la dualidad de caminos y (Sem) dan

$$
\boxed{\mathbb{E}_A V_b(A_t)=e^{tH(u,w)}V_b(A).}             \tag{Arm}
$$

En efecto el máximo usa las alturas finales de los sitios del soporte de $A$. Restar la altura del origen lo convierte en una función de los gradientes finales, a la que se aplica (Sem). Esto da una martingala positiva $e^{-tH(u,w)}V_b(A_t)$.

Desde el vector concentrado en cero, poniendo $r=-D/b$, obtenemos

$$
\mathbb{E} e^{b W_t(r)}\le e^{tH(u,w)}
\le\sum_{n\ge0}e^{brn}F_b(t,n).
$$

Los extremos tienen la misma tasa exponencial por el corte de la suma usado en (Suma), con $r$ acotado y $b$ pequeño. Por (BEq) y (Flu),

$$
\boxed{\displaystyle
P\!\left(b,\frac1b\int_w^{w+b}q_s\,ds\right)
=\int_w^{w+b}v(q_s)\,ds .}                     \tag{PInt}
$$

La separación estricta $P(b,r)>b v(r)$ para $r$ acotado y $b>0$ pequeño, demostrada en [B] por corredores, excluye que $q$ sea constante en un intervalo y que $v$ sea afín en un subintervalo de la imagen de $q$. De otro modo se tendría igualdad en Jensen para una ventana corta apropiada. Así $q$ es estrictamente decreciente y $v$ estrictamente convexa en esa imagen. En particular las medias de $q$ sobre intervalos de longitud $b$ cubren un entorno fijo de $\rho$ para $b$ pequeño.

**Fórmula puntual.** Por dualidad,

$$
L_c(b)=\min_{-b\le w\le0}\int_w^{w+b}[v(q_s)-c q_s]\,ds.         \tag{Min}
$$

En efecto, $\rho$ es el único minimizador de $v(r)-cr$ por convexidad estricta local. Los minimizadores de $P(b,r)-bcr$ convergen a $\rho$ por $P(b,r)\ge bv(r)$, coercividad y $P(b,\rho)/b\to v(\rho)$, que se sigue de (Ent). Se los puede representar por (PInt). El integrando decrece hasta el parámetro cero y crece después, lo que da la restricción indicada. Si en el punto $\rho$ existe el desarrollo

$$
v(\rho+y)=v(\rho)+cy+\tfrac12 K y^2+o(y^2),
$$

la expansión $q_s=\rho-\chi_0s+o(s)$ y el mínimo de la integral de $s^2$ dan

$$
L_c(b)=b g(c)+K\chi_0^2 b^3/24+o(b^3).                          \tag{Cub}
$$

Esta conclusión hasta aquí admite coeficiente nulo.

## 7. De una tasa polinómica a la curvatura positiva

Reforcemos (CI) de la siguiente manera, para $p>3/2$,

$$
\left|\operatorname{Cov}_{\mu_z}(Y_i,S(J))\right|
\le C(1+\operatorname{dist}(i,J))^{-p},
\qquad Y_i\in\{\eta_i,f(\eta_i)\}.                               \tag{CPo}
$$

Para el observable $f$ sólo se usa la cota cuando se prolonga una caja homogénea por uno de sus extremos, interpolando el parámetro en el tramo añadido. La finitud de $Z$ en la bola de variación sigue siendo parte de la hipótesis.

### 7.1. Susceptibilidad y regularidad por cajas finitas

Por paso al límite, (CPo) para $Y_i=\eta_i$ vale en $\mu_s^*$. Para cada $i$ en $(0,n]$ se compara la suma de sus covarianzas sobre ese intervalo con la serie completa. Cada una de las dos colas se estima por (CPo). Por tanto

$$
|\operatorname{Var}_{\mu_s^*}S_n-n\chi_s|
\le 2C\sum_{k=1}^n(1+k)^{-p}=O(1).
$$

Por la cota $\liminf_n\operatorname{Var} S_n/\log n\ge 2v(q_s)^2$ de [B], sección 9, resulta $\chi_s>0$. Se puede tomar una cota inferior positiva en un intervalo compacto de parámetros alrededor de cero.

Para $Y=\eta_0$ o $f(\eta_0)$ pongamos

$$
Q_N(s)=\mathbb{E}_{\mu_{s{\bf1}_{[-N,N]}}}Y,\qquad
Q_\infty(s)=\mathbb{E}_{\mu_s^*}Y.
$$

Interpolando por separado los dos intervalos que prolongan la caja desde $N$ hasta $2N$ se obtiene

$$
\|Q_{2N}-Q_N\|_\infty\le C N^{-p}.
$$

En cambio, para cada entero fijo $m\ge1$ se tiene

$$
\|Q_N^{(m)}\|_\infty\le C_m N^{m/2}.           \tag{Der}
$$

En efecto, bajo la ley de la caja inclinada, $X=S([-N,N])-\mathbb{E} S([-N,N])$ satisface $\mathbb{E} e^{hX}\le e^{C N h^2}$ para $h$ real pequeño por (Unif). Así $\mathbb{E} e^{d|X|/\sqrt N}$ está uniformemente acotada para $d$ fijo pequeño. En el disco complejo $|h|\le d'/\sqrt N$, el denominador en

$$
Q_N(s+h)=\frac{\mathbb{E}[Y e^{-hX}]}{\mathbb{E} e^{-hX}}
$$

difiere de uno en menos de $1/2$ si $d'$ es suficientemente pequeño, por $|e^z-1|\le |z|e^{|z|}$. El numerador es acotado por Cauchy–Schwarz. Cauchy en el disco prueba (Der).

Sea $D_N=Q_{2N}-Q_N$. Interpolando entre el supremo y la derivada de orden $m>4$, en un intervalo ligeramente menor,

$$
\|D_N^{(j)}\|_\infty\le C_m N^{-p+j(1/2+p/m)},\qquad 0\le j\le4 .
$$

Basta interpolar la expansión de Taylor de orden $m-1$ en $m$ puntos a paso $N^{-1/2-p/m}$ y acotar el resto por (Der). Tomamos $0<\alpha<1$ y $m$ grande con $(3+\alpha)(1/2+p/m)<p$. Para la seminorma de Hölder de la tercera derivada se interpola entre las cotas de órdenes tres y cuatro, usando el mínimo de $2\|D_N^{(3)}\|_\infty$ y $|x-y|\|D_N^{(4)}\|_\infty$. La serie sobre $N=2^j$ converge en $C^{3,\alpha}$. Los dos límites son $q_s$ y $v(q_s)$, por estacionariedad. Puesto que $q'_s=-\chi_s<0$, la inversión da $v\in C^{3,\alpha}$ cerca de $\rho$. En particular $v'(\rho)=c$.

### 7.2. Un corredor excluye curvatura nula

Damos el argumento para que se vea por qué bastan tres derivadas y un exponente de Hölder. Si $v''(\rho)=0$, por convexidad también $v'''(\rho)=0$. Entonces

$$
0\le v(\rho+y)-v(\rho)-cy\le C |y|^{3+\alpha}.
$$

Sea $b=\beta$ o $\gamma=\beta/2$. Si $|r-\rho|\le\beta$, se puede representar $r$ como el promedio de $q$ en una ventana de longitud $b$ con extremos de orden $\beta$, por la cota inferior de $\chi$. Por (PInt),

$$
0\le P(b,r)-b[v(\rho)+c(r-\rho)]\le C\beta^{4+\alpha}.             \tag{Pl}
$$

Pongamos $t=\beta^{-(4+\alpha)}$ y $w=B\beta^{-2}\log t$. Por (Suma), usando la tasa $P$ en lugar de Jensen, existe un destino $n\le Dt$ tal que

$$
e^{\gamma \rho n}F_\gamma(t,n)
\ge e^{tP(\gamma,\rho)}/[2(Dt+1)].
$$

Elegimos una trayectoria óptima medible en el evento de acceso. Para un tiempo entero $u\le t$ o $u=t$ y una fila $i$ con $|i-cu|\ge w$, la contribución al momento anterior de los caminos elegidos que pasan por $(i,u)$ es a lo sumo

$$
\exp\{uP(\gamma,\rho+z)+(t-u)P(\gamma,\rho)-\gamma zi\}
\le e^{tP(\gamma,\rho)+C}t^{-B/2},
\qquad z=\beta\,\operatorname{sgn}(i-cu).
$$

Se cortó en dos losas independientes, acotando cada peso puntual por el del perfil lineal y éste por su tasa por superaditividad. La segunda desigualdad es (Pl). Hay $O(t^2)$ pares. Tomando $B$ grande queda al menos la mitad del momento en el corredor de anchura $2w$ en torno a $cu$, por monotonía entre tiempos enteros.

Añadimos allí marcas de tasa $\lambda$ independiente. La trayectoria anterior sigue siendo admisible y cobra toda marca nueva que ocurre en su fila activa. Su ganancia condicional tiene ley Poisson de media $\lambda t$ en el evento elegido. El segundo momento de la razón de verosimilitud del cambio de ley es $e^{\lambda^2 V}$, con volumen $V\le Ctw$. Por Cauchy–Schwarz, comparando el momento de orden $\gamma$ en la ley modificada con el de orden $2\gamma$ original,

$$
t[P(\beta,\rho)-2P(\gamma,\rho)]
\ge 2\lambda t(e^\gamma-1)-C\lambda^2tw-C'\log t .
$$

Con $\lambda$ igual a una constante pequeña por $\beta/w$, esto es al menos $a\beta^{-\alpha}/\log t-C'\log t$, que diverge. Por (Pl) el lado izquierdo es acotado. Esto prueba $v''(\rho)>0$, y por continuidad la misma conclusión en un entorno. Queda demostrado el resultado condicional de la portada.

## 8. Concentración bilateral en la escala KPZ para el perfil lineal

Suponemos (CI) y, en una pendiente $\rho$ interior a la imagen de $q$, sólo el contacto cuadrático superior

$$
0\le v(\rho+y)-v(\rho)-cy\le K y^2
\qquad (|y|\le a_0).                         \tag{QS}
$$

Para cualesquiera $M<\infty$ y $\varepsilon>0$ existen $h_0,C,d>0$ tales que, para $0<h\le h_0$, $t\ge1$ y $|r-\rho|\le Mh$,

$$
\boxed{\displaystyle
\mathbb{P}\{|W_t(r)-tv(r)|>\varepsilon t h^2\}
\le C e^{-d t h^3}.}                                  \tag{WKPZ}
$$

Las constantes son uniformes en familias de $\rho$ contenidas en un compacto interior de la imagen y con $K,a_0$ comunes. No se necesita una cota inferior para $\chi$. Con $r=\rho$ y $h=x^{1/2}t^{-1/3}$ se obtiene una cola $C e^{-d x^{3/2}}$ a error $\varepsilon x t^{1/3}$ hasta $x=h_0^2t^{2/3}$.

### 8.1. Dos orientaciones para una misma ventana

Fijamos $\beta=\delta h$, con $0<\delta\le1$ que se elegirá pequeño. Por continuidad y monotonía estricta de $q$ podemos elegir un intervalo $I=[s,s+\beta]$ tal que $\beta^{-1}\int_I q_z\,dz=r$. En efecto, se desliza la ventana desde el intervalo que termina en $q^{-1}(r)$ hasta el que comienza en ese punto. Los parámetros quedan en un compacto admisible. Como $q$ es Lipschitz, $|q_z-r|\le C_0\beta$ en $I$.

Por convexidad y (QS), la función $v(p)-cp$ tiene constante de Lipschitz $C_Ah$ en $|p-\rho|\le Ah$ para cada $A$ fijo y $h$ pequeño. Basta acotar las pendientes por las secantes hacia $\rho\pm(A+1)h$. Así, para cualquier $n$ con $|n-ct|\le1$,

$$
|[tv(p)-pn]-[tv(r)-rn]|
\le (C_Ath+1)|p-r|                                         \tag{Cen}
$$

si ambos parámetros están en ese intervalo. Por (PInt) y la elección de la media,

$$
0\le P(\beta,r)-\beta v(r)
=\int_I[v(q_z)-v(r)-c(q_z-r)]\,dz
\le C_M h\beta^2 .
$$

Por la cota a tiempo finito por la presión y Markov, para todo $\alpha>0$ fijo y $\delta$ suficientemente pequeño,

$$
\mathbb{P}\{W_t(r)>tv(r)+\alpha th^2\}
\le \exp(-\alpha\delta th^3/2).                            \tag{SupW}
$$

Podemos aplicar esta estimación con cualquier constante fija en lugar de $M$, eligiendo de nuevo $\delta$ si hace falta.

Ahora usamos la interfaz inversa $\nu=\nu_{s,s+\beta}$, con $h_0(0)=0$ y relojes futuros independientes. Aplicando (Sem) con $F(\eta)=e^{-\beta(h_n-h_0)}$ por truncación y luego (Des),

$$
\mathbb{E}_\nu e^{-\beta h_n(t)}
=\exp\left\{-t\int_I v(q_z)\,dz+n\beta r\right\}
\le e^{-\beta(tv(r)-rn)} .
$$

En el último paso se usó Jensen. Para todo $y>0$ obtenemos

$$
\mathbb{P}_\nu\{h_n(t)<tv(r)-rn-y\}\le e^{-\beta y}.                    \tag{InfI}
$$

### 8.2. Máximo del ruido inicial sin pérdida logarítmica

Uniformemente en $i$, $|\mathbb{E}_\nu\eta_i-r|\le C_1\beta$. En efecto, se compara en caja con el campo homogéneo de parámetro $q^{-1}(r)$, variando cada semitramo a la vez mediante (CI), y se pasa al límite. Para $X_i=h_i(0)-\mathbb{E}_\nu h_i(0)$ se obtiene por (Unif)

$$
\mathbb{P}_\nu\{|X_i-X_j|>y\}
\le 2\exp\{-d_0\min(y^2/|i-j|,y)\},\qquad i\ne j .            \tag{Inc}
$$

La estimación pasa a la ley de interfaz por convergencia local de las medias y la cota exponencial para las sumas en cada intervalo fijo.

Veamos que si $\sqrt N\le x\le N$,

$$
\mathbb{P}_\nu\{\max_{0\le i\le N}|X_i|>C_2 x\}
\le C_2 e^{-d_2 x^2/N}.                            \tag{MaxI}
$$

Redondeamos $N$ a la potencia de dos siguiente y ponemos $U=x^2/N$, que sigue siendo al menos $1/2$. En el nivel $j\ge0$ de malla $\ell_j=N2^{-j}\ge U$, con $\ell_j\ge1$, pedimos que todos los incrementos vecinos de esa malla tengan módulo a lo sumo $A(j+1)\sqrt{\ell_j U}$. El exponente en (Inc) es al menos $d_0 A(j+1)U$ para $A\ge1$. Sumando sobre los $2^j$ incrementos y los niveles, con $A$ suficientemente grande, el fallo cuesta $Ce^{-d U}$. Por aproximación diádica los valores en la última malla quedan acotados por $C x$, pues $\sum_{j\ge0}(j+1)2^{-j/2}<\infty$. Si la malla final es mayor que uno, cada entero dista menos de $2U$ de un punto de ésta. Sus incrementos residuales se acotan por $x$ salvo un error $2N e^{-d x}\le C e^{-d' U}$, usando $x\ge U$ y $N\le2x^2$. Esto prueba (MaxI), también sobre el semieje negativo.

Se sigue, con $K_1=C_1+1$, que para $\beta y\ge1$ y $\beta$ pequeño

$$
\mathbb{P}_\nu\{\sup_{i\in\mathbb{Z}}
(h_i(0)+ri-K_1\beta|i|)>y\}
\le C e^{-d\beta y}.                                   \tag{Rui}
$$

En efecto, basta controlar $X_i$ con umbral $y+\beta|i|$. En $|i|\le N_0=\lceil y/\beta\rceil$ se usa (MaxI) con umbral $y$. En $2^{j-1}N_0<|i|\le2^j N_0$ se usa la caja hasta $2^j N_0$ con umbral $2^{j-1}y$, lo que da $C e^{-d 2^j\beta y}$. Si el argumento $x$ de (MaxI) resulta menor que la raíz del tamaño de la caja, el mismo enunciado vale aumentando la constante por la cota trivial uno. La suma converge con la estimación indicada.

### 8.3. Retiro del perfil de interfaz

Sea $A_t^n(i)$ el premio desde $(i,0)$ hasta $(n,t)$ y $Y(p)=\max_i\{A_t^n(i)-pi\}$. Para cada $p$ tiene la ley de $W_t(p)-pn$. Tomamos $n$ entero más próximo a $ct$ y $m(p)=tv(p)-pn$. Fuera del evento de (Rui), por la representación variacional y la convexidad de $Y$,

$$
h_n(t)\le y+\max_{\pm}Y(r\pm K_1\beta)
\le y+\tfrac12 Y(r)+\tfrac12\max_{\pm}Y(r\pm 2K_1\beta).
$$

Elegimos $y=\varepsilon th^2/8$. Basta tratar $\beta y\ge1$, pues el otro caso queda cubierto aumentando $C$ en (WKPZ). Entonces $th\ge1$ tomando $h_0$ pequeño. Por (Cen) se puede fijar $\delta$ tan pequeño que $m(r\pm 2K_1\beta)\le m(r)+y$. Por (SupW) con $M+2K_1$ y $\alpha=\varepsilon/8$, ambos valores de $Y$ en el máximo final son a lo sumo $m(r)+2y$ salvo probabilidad $Ce^{-d th^3}$. Por (InfI), $h_n(t)\ge m(r)-y$ salvo un error del mismo orden. Combinando las tres estimaciones se obtiene $Y(r)\ge m(r)-6y$. Junto con (SupW) esto prueba (WKPZ).

## 9. De la altura libre a la semilla en escala KPZ

Suponemos (CI) y (Q) en la pendiente $\rho$. Sean $c$ la velocidad dada por (Q), $n$ un entero no negativo con $|n-ct|\le1$ y

$$
m(t,n)=tv(\rho)-\rho n .
$$

Entonces existen constantes $C,d,h_*>0$ tales que, para $t\ge1$,

$$
\boxed{\mathbb{P}\{|H(t,n)-m(t,n)|>x t^{1/3}\}
\le C e^{-d x^{3/2}},\qquad 1\le x\le h_*t^{2/3}.}     \tag{HKPZ}
$$

Las constantes son uniformes si (Q) lo es, para $\rho$ en un compacto interior de la imagen de $q$ y $c$ en un compacto interior de velocidades. La cola superior es inmediata por (WKPZ) y comparación con el perfil lineal. Probamos la otra cola sin cotas simultáneas sobre todos los extremos.

**Una losa.** Leemos hacia atrás una losa de duración $s$ desde un extremo fijo. Sea $A(m)$ el premio a $m$ avances. Para un signo $\sigma\in\{-1,1\}$ tomamos un óptimo $m$ de $W_s(\rho+\sigma h)$. Aplicamos (WKPZ) en $\rho,\rho+\sigma h,\rho+2\sigma h$ con error $\varepsilon s h^2$, $\varepsilon<\kappa/4$. Salvo un evento de probabilidad $C e^{-d s h^3}$, las secantes del máximo y (Q) dan

$$
d_1hs\le\sigma(m-cs)\le d_2hs,\qquad
A(m)+\rho m\ge s v(\rho)-C_1 s h^2.                         \tag{Dir}
$$

En efecto, $\sigma m h$ está entre los incrementos primero y segundo del máximo a lo largo de las tres pendientes. Después de quitar $\sigma csh$, el primero es al menos $(\kappa-2\varepsilon)sh^2$ y el segundo a lo sumo $(4K+2\varepsilon)sh^2$. La segunda cota se obtiene restando $\sigma h m$ al máximo inclinado.

**Correcciones sucesivas.** Fijamos $\alpha\in(1/3,1/2)$ y $\delta>0$ pequeño. Ponemos $a=1-\delta$,

$$
T_j=a^jt,\qquad s_j=\delta T_j,\qquad h_j=a^{-\alpha j}h,\qquad
e_j=n_j-cT_j,\qquad n_0=n.
$$

Aquí $n_j$ es el desplazamiento que todavía falta cubrir. Se toma $h>0$ pequeño con $th^3\ge1$, y se detiene la construcción en el primer $J$ con $h_J\ge h_0$, para un umbral fijo pequeño $h_0$. En cada etapa $j<J$ se lee la losa final de tiempo $s_j$ del intervalo restante. El signo es el de $e_j$, arbitrario en cero, y $n_{j+1}=n_j-m_j$ con $m_j$ elegido por (Dir). Condicionado a lo explorado, los relojes de la nueva losa son frescos.

Sea $D=2d_2\delta$. Tomamos $\delta$ de modo que

$$
a^{1-\alpha}\ge1/2,\qquad D(1-a^{1-\alpha})\le d_1\delta .
$$

Mientras se cumpla (Dir), $|e_j|\le D h_j T_j$ implica

$$
|e_{j+1}|\le \max\{D-d_1\delta,d_2\delta\}h_jT_j
\le D h_{j+1}T_{j+1}.
$$

Inicialmente la cota vale para $t$ grande por $th^3\ge1$. Eligiendo $h_0$ pequeño, $n_j/T_j$ permanece en un compacto interior, incluso al detenerse. El tiempo terminal satisface

$$
T_J\asymp t h^{1/\alpha},\qquad c_1 t h^3\le T_J\le c_2 t h^2.
$$

Podemos suponer $th^3$ mayor que una constante suficientemente grande para que todas las losas tengan duración al menos uno. El costo de los fallos en (Dir) está acotado por

$$
C\sum_{j<J}\exp\{-d\delta th^3 a^{(1-3\alpha)j}\}
\le C' e^{-d'th^3}.
$$

En el tramo inicial restante basta la accesibilidad, con fallo a lo sumo $C e^{-d T_J}$ por la cola de Poisson, y premio no negativo. Concatenando los tramos, el déficit respecto de $m(t,n)$ es a lo sumo

$$
C T_J+C_1\sum_{j<J}s_j h_j^2\le C_2 t h^2 ,
$$

pues $1-2\alpha>0$. Sustituimos $h^2=x t^{-2/3}/C_2$ y ajustamos las constantes para $x$ acotado. Esto prueba (HKPZ). Obsérvese que el horizonte y la duración de cada losa eran deterministas.

**Momentos.** Para $H_+(t,n)=\max(0,H(t,n))$ la estimación se prolonga hasta cualquier múltiplo fijo de $t$ en la desviación, ajustando $d$, y para desviaciones mayores que un múltiplo grande de $t$ se usa la cola factorial de $M_t$. Por ello

$$
\mathbb{E}|H_+(t,n)-m(t,n)|^p\le C_p t^{p/3},\qquad p\ge1.               \tag{MP}
$$

El mismo control vale condicionado a la accesibilidad, para $t$ grande. No se toman momentos ordinarios de una altura con un átomo en $-\infty$.

## 10. Cota inferior y varianza en la escala KPZ

En esta sección basta (CI), (Q) en $\rho$ y $\chi_0>0$. Son consecuencias de (CPo). Para $|n-cT|\le1$ y constantes positivas $d,C,x_0,h_*$ se tiene

$$
\boxed{
e^{-C x^{3/2}}\le
\mathbb{P}\{H(T,n)\ge m(T,n)+xT^{1/3}\}
\le C e^{-d x^{3/2}},
\quad x_0\le x\le h_* T^{2/3}.}                                 \tag{Col}
$$

La prueba conserva el costo de la transformada en la escala crítica. Reemplazar un máximo por la suma sobre todos los sitios individuales haría perder un factor que crece con $T$.

### 10.1. Bloques del tamaño del perfil inclinado

Elegimos una ventana $[w,u]$ de longitud $b$ con media de $q$ igual a $\rho$, y usamos la orientación $u>w$. Por (Q), (PInt) y $-q'$ acotada inferiormente por una constante positiva cerca de cero,

$$
H(u,w)=P(b,\rho)\ge b v(\rho)+a b^3.                \tag{Gan}
$$

En efecto, la integral de $(q_s-\rho)^2$ es al menos una constante por $b^3$ por la fórmula de varianza en términos de dos copias independientes. En lo sucesivo $b$ es pequeño y $X=t b^3$ es mayor que una constante grande.

Bajo $\nu=\nu_{u,w}$ ponemos $R_i=h_i(0)+\rho i$. Para $N=\lceil b^{-2}\rceil$ y todo intervalo entero $J$ de longitud a lo sumo $N$,

$$
\mathbb{E}_\nu\max_{i\in J} e^{bR_i}\le C.                \tag{MaxB}
$$

En efecto, ponderar por $e^{bR_l}$, para el extremo izquierdo $l$ de $J$, traslada la interfaz a $l$, por (Des) y su versión con observador. Así basta considerar $l=0$ y $0\le i\le N$. El sesgo de $R_i$ está acotado por $Cbi$ por (CI). Para los incrementos centrados, (MaxI) da una cola gaussiana a escala $\sqrt N$ hasta desviaciones $C_2 N$. Por encima, la unión en (Inc) da $2N e^{-d y}$ para una desviación $y\ge C_2N$ aumentando $C_2$ si hace falta. Integrando ambas cotas y usando $b\sqrt N\le2$ se obtiene (MaxB).

Leemos el entorno desde cero a tiempo $t$ y escribimos $A(-m)$ para el premio a $m$ avances. Partimos los enteros $m\ge0$ en bloques $J$ de longitud $N$. Por (Arm), (MaxB) e independencia,

$$
e^{tH(u,w)}
=\mathbb{E}\max_{m\ge0}e^{b[A(-m)+\rho m+R_{-m}]}
\le C\sum_J \mathbb{E}\max_{m\in J} e^{b[A(-m)+\rho m]}.
$$

Los bloques a distancia a lo sumo $Lbt$ de $ct$ son $O(1+LX)$. Cada sumando allí es a lo sumo $\mathbb{E} e^{bW_t(\rho)}$. Para los demás, con $\sigma$ el signo de $m-ct$, cambiamos la pendiente a $\rho+\sigma b$. Por (Q), (PInt) y la cota de presión a tiempo finito,

$$
\mathbb{E}\max_{m\in J}e^{b[A(-m)+\rho m]}
\le \exp\{btv(\rho)+C X-b^2\operatorname{dist}(J,ct)\}.
$$

Aquí el promedio de $q$ igual a $\rho+\sigma b$ se realiza con valores a distancia $O(b)$ de $\rho$, y el término lineal en $c$ se cancela. Como $b^2 N\ge1$, la suma exterior es a lo sumo $C e^{btv(\rho)+(C-L)X}$. Fijando $L$ grande y después $X$ grande queda

$$
\mathbb{E} e^{b(W_t(\rho)-tv(\rho))}
\ge \frac{e^{aX}}{C'(1+X)}\ge e^{aX/2},\qquad
\mathbb{E} e^{2b(W_t(\rho)-tv(\rho))}\le e^{C''X}.
$$

La segunda desigualdad usa de nuevo (PInt) y (Q). Cauchy–Schwarz por encima de $e^{aX/4}$ en el primer momento da

$$
\mathbb{P}\{W_t(\rho)\ge tv(\rho)+a_1 t b^2\}\ge e^{-C_1 X}.
$$

Se puede pedir además que un óptimo $m$ satisfaga $|m-ct|\le L_1bt$. En efecto, para $|m-ct|>L_1bt$ el mismo cambio de pendiente a $\rho\pm b$ estima la probabilidad de la ganancia anterior fuera de la ventana por $2e^{(C-L_1)X}$, sin sumar sobre los sitios. Se elige $L_1$ grande y se aumenta $C_1$.

### 10.2. Conexión a un destino fijo

Escribimos $T=(1+A)t$ con $A$ constante grande. Desde el destino $n$ usamos el evento anterior en la losa final de duración $t$. Falta conectar la semilla con $n-m$ en la losa inicial independiente de duración $At$, con error de desplazamiento a lo sumo $1+L_1bt$ respecto de $cAt$.

Usamos directamente la prueba de (HKPZ), que permite un error inicial de hasta $D h At$. Tomamos $h=2(L_1+1)b/(DA)$. Para $A$ suficientemente grande, la pérdida en la conexión es a lo sumo $C_2 At h^2\le (a_1/2)t b^2$. Una vez fijado $A$, tomamos $X$ suficientemente grande para que $At h^3$ garantice probabilidad de éxito al menos $1/2$. La cota es uniforme en el punto de corte elegido por la última losa. Por concatenación,

$$
\mathbb{P}\{H(T,n)\ge m(T,n)+(a_1/2)t b^2\}
\ge \tfrac12 e^{-C_1tb^3}.
$$

El cambio de variable $x=(a_1/2)t b^2/T^{1/3}$ transforma $tb^3$ en una constante por $x^{3/2}$. Esto prueba (Col).

**Consecuencias.** Por (MP) y (Col) existen $0<c_1<C_1<\infty$ tales que para $T$ grande

$$
\boxed{c_1 T^{2/3}\le\operatorname{Var} H_+(T,n)\le C_1 T^{2/3}.} \tag{Var}
$$

En efecto se fija primero $x$ grande con probabilidad al menos $1/2$ de quedar por debajo de $m+xT^{1/3}$ y se aplica (Col) en $2x$. La fórmula con dos copias independientes prueba la cota inferior. El mismo argumento vale condicionado al acceso, cuya probabilidad tiende a uno exponencialmente. Todo límite subsecuencial de la altura reescalada es no degenerado y tiene soporte no acotado por arriba. Esto todavía no identifica su distribución.

## 11. Límite browniano de la interfaz y transporte a tiempo positivo

Suponemos (CI). Fijamos $s$ interior en el intervalo de parámetros, $\rho=q_s$ y $\chi=\chi_s$. Dados $A,B\in\mathbb{R}$ fijos, sea

$$
\nu_N=\nu_{s+A/\sqrt N,\,s+B/\sqrt N}.
$$

Con $h_0(0)=0$, definimos por interpolación lineal el proceso

$$
X_N(i/N)=N^{-1/2}(h_i(0)+\rho i),\qquad i\in\mathbb{Z}.
$$

Entonces, para la topología uniforme sobre compactos,

$$
X_N\ \Longrightarrow\ \mathcal{B}_{A,B}(x)
:=\sqrt\chi\,\mathcal{W}(x)+\chi
\begin{cases}Ax,&x\le0,\\ Bx,&x\ge0,\end{cases}            \tag{FCLT}
$$

donde $\mathcal{W}$ es un browniano bilateral estándar con mitades independientes. El caso $A=B=0$ corresponde al equilibrio espacial.

### 11.1. Prueba por respuesta de bloques

Tomamos intervalos disjuntos $I_j$ en una ventana de radio $O(N)$, en número fijo y cada uno a un lado del corte entre cero y uno, con $|I_j|/N\to l_j$. Permitimos sobre $\nu_N$ un cambio de campo adicional $N^{-1/2}\sum_j p_j\mathbf{1}_{I_j}$ con $p_j$ en un compacto. Bajo todas estas leyes, uniformemente,

$$
\frac1N\operatorname{Cov}(S(I_j),S(I_k))
\longrightarrow \mathbf{1}_{\{j=k\}}\chi l_j.           \tag{Blo}
$$

Para comprobarlo, todas las cotas de (CI) se conservan por paso al límite en cajas a $N$ fijo. En cualquier ventana local de radio fijo, incluso con centro variable, la ley converge a la correspondiente de $\mu_s^*$, uniformemente en la posición. En efecto, en caja se compara el campo con el homogéneo de valor $s$. La diferencia tiene variación $O(N^{-1/2})$, por lo que las medias difieren en ese orden incluso al añadir a ambos un mismo campo de prueba local pequeño. Integrando en dicho campo se obtiene convergencia de transformadas locales y por (Unif) de los momentos de orden dos. Se envían primero los bordes de la caja al infinito a $N$ fijo.

Al sumar en $i\in I_j$ las covarianzas entre $\eta_i$ y $S(I_k)$, la parte de $I_k$ a distancia mayor que $R$ de $i$ cuesta a lo sumo $2\psi(R)$ por cada $i$. En la parte cercana se usa la convergencia local, salvo a lo sumo $O(R)$ índices a distancia $R$ o menor de un borde, cuya contribución dividida por $N$ se anula a $R$ fijo. Por (BEq), haciendo luego $R\to\infty$, se obtiene (Blo).

Por otro lado, si $I_j$ está a la izquierda ponemos $a_j=A$, y en el otro caso $a_j=B$. Se tiene

$$
N^{-1/2}\big(\mathbb{E}_{\nu_N} S(I_j)-\rho|I_j|\big)
\longrightarrow -\chi a_j l_j.
$$

En efecto, a distancia $d$ del corte la media de cada sitio de $I_j$ difiere de $q_{s+a_j/\sqrt N}$ en a lo sumo $|A-B|\psi(d)/\sqrt N$, comparando el otro semitramo en caja. La suma de estos errores es $o(\sqrt N)$ y se aplica (BEq). La matriz hessiana del logaritmo de la transformada de las sumas divididas por $\sqrt N$ es la de (Blo). Integrando dos veces a lo largo de segmentos desde cero se obtienen las transformadas límite de normales independientes, con las medias anteriores y varianzas $\chi l_j$. El signo de la deriva en (FCLT) se debe a que $h_i-h_{i-1}=-\eta_i$.

Por (Inc), el cuarto momento de un incremento centrado sobre $m$ sitios es a lo sumo $C m^2$ para $m\ge1$. El sesgo por sitio respecto de $\rho$ es $O(N^{-1/2})$. En cada compacto esto da $\mathbb{E}|X_N(x)-X_N(y)|^4\le C|x-y|^2$, primero en la malla y luego por interpolación, usando linealidad en cada celda para distancias menores que $1/N$. El criterio de Kolmogórov da el ajuste y prueba (FCLT).

### 11.2. La identidad en la ventana crítica

Añadimos el desarrollo puntual $v(\rho+y)=v(\rho)+cy+K y^2/2+o(y^2)$. Tomamos $N=t^{2/3}$, $n$ el entero más próximo a $ct$, $\theta=A-B$ y la condición inicial de ley $\nu_N$. Definimos

$$
\begin{aligned}
Z_t&=t^{-1/3}[h_n(t)-tv(\rho)+\rho n],\\
Y_t(i/N)&=t^{-1/3}[h_{n+i}(t)-h_n(t)+\rho i],
\end{aligned}
$$

con la misma interpolación. La familia $(X_N,Y_t,Z_t)$ es ajustada. Todo límite conjunto $(X,Y,Z)$ satisface $X\stackrel{d}=\mathcal{B}_{A,B}$ y, para toda función continua acotada $F$ de los perfiles,

$$
\boxed{\displaystyle
\mathbb{E}[e^{\theta Z}F(Y)]
=\exp\!\left\{\frac{K\chi^2}{6}(A^3-B^3)\right\}
\mathbb{E} F(\mathcal{B}_{A,B}).}                        \tag{Trans}
$$

Es una identidad para la ley final ponderada. No afirma independencia entre el perfil inicial, el final y la altura.

En efecto, (Sem) con el factor adicional $\exp\{\theta t^{-1/3}(h_n(t)-h_0(t))\}$ y la traslación de interfaz de (Des) dan exactamente

$$
\mathbb{E}[e^{\theta Z_t}F(Y_t)]=e^{R_t}\mathbb{E} F(X_N),\qquad
R_t=\int_{s+B t^{-1/3}}^{s+A t^{-1/3}}
[t(v(q_z)-v(\rho))-n(q_z-\rho)]\,dz .
$$

Usando $q_{s+u}=\rho-\chi u+o(u)$, el término de redondeo es $o(1)$ y $R_t\to K\chi^2(A^3-B^3)/6$.

**Control de los pesos.** Para cada $p>0$ fijo se tiene

$$
\limsup_{t\to\infty}\mathbb{E} e^{p|Z_t|}<\infty.            \tag{IU}
$$

Sea $\tau=t^{-1/3}$. Por (CI) la media del gradiente inicial difiere de $\rho$ en a lo sumo $C_{A,B}\tau$ uniformemente en el sitio. La prueba de (Rui), aplicada a los dos signos del ruido centrado con penalización $L\tau$ en vez de $\beta$, da

$$
D_t=\tau\sup_i\{|h_i(0)+\rho i|-D\tau |i|\},\qquad
\mathbb{P}(D_t>x)\le C e^{-dLx}\quad(Lx\ge1),
\qquad D=C_{A,B}+L,
$$

para todo $L$ fijo y $t$ suficientemente grande. Tomamos $L$ tan grande como exija el momento pedido. Escribamos $U_t(r)=\max_i\{A_t^n(i)-ri\}$ para el máximo con perfil lineal y $U_* =\max_{\pm} U_t(\rho\pm D\tau)$. Entonces

$$
2U_t(\rho)-U_*-D_t/\tau
\le h_n(t)\le U_*+D_t/\tau .
$$

Para la primera desigualdad basta evaluar en un óptimo $i$ de $U_t(\rho)$ y observar que $U_*\ge U_t(\rho)+D\tau|i|$.

Los tres máximos lineales, centrados por $tv(\rho)-\rho n$ y multiplicados por $\tau$, tienen momentos exponenciales de todo orden fijo uniformes para $t$ grande. El cambio de centro es $O_D(1)$ tras el reescalamiento por (QS). Para el signo positivo se aplica (PInt) como en la prueba de (SupW), con parámetro $p\tau$ y $|r-\rho|\le D\tau$, lo que da $t[P(p\tau,r)-p\tau v(r)]=O_{D,p}(1)$. Para el signo negativo se aplica (WKPZ) hasta un múltiplo pequeño de $t^{2/3}$ en unidades reescaladas, con cola $C e^{-d x^{3/2}}$ para $x\ge1$ tomando $h=\sqrt{x}\tau$. Más allá basta la probabilidad $Ce^{-dt}$ en el extremo de ese rango, pues $W_t(r)\ge0$ y la desviación negativa reescalada es a lo sumo $C_D t^{2/3}$. Hölder prueba (IU).

Esto asegura el ajuste de $Z_t$ y la integrabilidad uniforme necesaria para pasar la identidad al límite. El ajuste de $Y_t$ también se sigue de la identidad exacta. En efecto, para un compacto de perfiles $\mathcal{K}$, por Cauchy–Schwarz

$$
\mathbb{P}(Y_t\notin\mathcal{K})^2
\le \mathbb{E} e^{-\theta Z_t}\, e^{R_t}\mathbb{P}(X_N\notin\mathcal{K}).
$$

Por (FCLT) e (IU) esto termina la demostración de (Trans).

**Normalización.** Para $K,\chi>0$, al dividir las alturas por $\sigma=(K\chi^2/2)^{1/3}$ y evaluar los perfiles en abscisas $(2\sigma^2/\chi)x$, la parte browniana tiene varianza $2|x|$ y las derivas son $2\sigma A$ y $2\sigma B$. El exponente de la derecha de (Trans) es $[(\sigma A)^3-(\sigma B)^3]/3$. La identidad es necesaria para todo límite, y por sí sola deja abierta la identificación de su ley conjunta.

## 12. Ajuste del perfil de semilla y límite browniano local

Suponemos (CI), (Q) y $\chi=\chi_0>0$. Tomamos $n_0$ entero más próximo a $ct$, $N=t^{2/3}$ y el perfil interpolado de la semilla

$$
\mathcal{H}_t(i/N)=t^{-1/3}
[H_+(t,n_0+i)-t v(\rho)+\rho(n_0+i)] .
$$

Para filas negativas se prolonga $H_+$ por cero. La familia es ajustada para la topología uniforme en compactos. Todo límite $\mathcal{H}$ satisface, para cada $x$ fijo,

$$
\left(\frac{\mathcal{H}(x+\varepsilon y)-\mathcal{H}(x)}
{\sqrt{\varepsilon}}\right)_{y\in\mathbb{R}}
\ \Longrightarrow\ \sqrt{\chi}\,\mathcal{W}(y)
\qquad(\varepsilon\downarrow0),                         \tag{Tang}
$$

con la misma topología. No se afirma independencia del límite local respecto del perfil.

### 12.1. Comparación simultánea con dos equilibrios

Fijemos $R>0$ y sean $n_-,n_+$ los extremos enteros de la ventana de radio $\lceil RN\rceil+1$ alrededor de $n_0$. Tomamos $a=L t^{-1/3}$, $L$ grande frente a $1+R$, y dos perfiles iniciales anclados en cero, de leyes $\mu_{s_\pm}^*$ con $q_{s_\pm}=r_\pm=\rho\pm a$. Usamos los mismos relojes futuros para ambos y para la semilla. Denotamos sus alturas por $h^\pm$. Con probabilidad de fallo a lo sumo $C e^{-d L^3}$ para $t$ suficientemente grande según $L$, se cumple lo siguiente. Todo óptimo de $h^+$ hasta $n_+$ empieza a la izquierda de cero y todo óptimo de $h^-$ hasta $n_-$ empieza a la derecha de cero.

Para probarlo fijemos uno de esos extremos $n$ y la pendiente correspondiente $r$. Denotemos por $U(p)=\max_i(A_t^n(i)-pi)$ el máximo lineal con ese extremo. Por (Inc) y la prueba de (Rui), con el perfil homogéneo de densidad $r$ y para $\delta,\varepsilon$ fijos pequeños, salvo probabilidad $C e^{-d L^3}$,

$$
|h_i^\pm(0)+ri|\le \delta a |i|+\varepsilon t a^2
\qquad(i\in\mathbb{Z}).
$$

Para $\delta<1$ los competidores del lado incorrecto tienen valor a lo sumo $U(\rho)+\varepsilon t a^2$. El valor óptimo es por otra parte al menos

$$
2U(r)-\max_\pm U(r\pm\delta a)-\varepsilon t a^2 .
$$

Por (WKPZ) los cuatro máximos están a distancia a lo sumo $\varepsilon ta^2$ de $tv(p)-pn$, con el mismo tipo de probabilidad. La diferencia de centro entre $r$ y $\rho$ es al menos $\kappa ta^2-a|n-ct|\ge (\kappa/2)ta^2$ para $L$ grande. Entre $r$ y $r\pm\delta a$ la diferencia es a lo sumo $C\delta ta^2$ por convexidad y (Q), como en (Cen). Se eligen $\delta,\varepsilon$ pequeños y después $L$ grande. Esto prueba la afirmación.

El orden planar permite elegir los óptimos de $h^+$ con origen a la izquierda de cero en toda la ventana, y los de $h^-$ con origen a la derecha. Si se invierte el orden de los orígenes, se intercambian los tramos en el encuentro de los caminos óptimos del mismo perfil. Todas las filas de la ventana son accesibles desde la semilla salvo probabilidad exponencialmente pequeña en $t$, pues basta que sea accesible $n_+$. Para $n_-\le i<j\le n_+$, intercambiando ahora con un camino óptimo de la semilla,

$$
h^+_j(t)-h^+_i(t)
\le H(t,j)-H(t,i)\le h^-_j(t)-h^-_i(t).                         \tag{Sand}
$$

Para la primera desigualdad se cruza el camino de $h^+$ a $j$ con el de la semilla a $i$. Para la segunda se cruza el de la semilla a $j$ con el de $h^-$ a $i$.

### 12.2. Dos consecuencias de la comparación

Centramos los perfiles de equilibrio por su valor en $n_0$ y añadimos la parte lineal de pendiente $\rho$ en las coordenadas anteriores. Por estacionariedad y (FCLT) sus leyes convergen por separado a las de $\sqrt{\chi}\mathcal{W}(y)\mp Ly$. En efecto $s_\pm=\mp L/(\chi\sqrt N)+o(N^{-1/2})$, y la prueba de (FCLT) vale también para parámetros convergentes. En (Sand) las desigualdades se conservan al interpolar. Por tanto el módulo de continuidad de la semilla se controla por el mayor de los dos módulos de los perfiles comparadores, salvo el error indicado. Se fija $L$ según la probabilidad de error deseada y se usa (HKPZ) en $n_0$. Esto da el ajuste.

Para cada límite y cada $L$ fijo suficientemente grande, por extracción conjunta y por ser cerrado el orden de todos los incrementos en una ventana compacta, (Sand) da un acoplamiento de los tres perfiles límite con fallo a lo sumo $C e^{-d L^3}$. Tras tomar incrementos en $x$ y dividir por $\sqrt{\varepsilon}$, los comparadores tienen leyes de browniano bilateral de varianza $\chi$ con derivas $\mp L\sqrt{\varepsilon}$. Para cualquier sucesión $\varepsilon\downarrow0$ tomamos, por ejemplo, $L=\varepsilon^{-1/4}$ en los acoplamientos de los límites. El error tiende a cero. Los módulos de los comparadores dan ajuste y todo límite conjunto tiene los dos comparadores con iguales marginales y ordenados en incrementos. Como ambos están anclados en cero, coinciden casi seguramente en los racionales y por continuidad en todo compacto. El perfil intermedio tiene que coincidir con ellos. Esto prueba (Tang).

## 13. Ajuste conjunto en espacio y tiempo y composición

Seguimos suponiendo (CI), (Q) y $\chi_0>0$. Sea $H(i,s;j,t)$ la altura desde una semilla en la fila $i$ a tiempo $s$ hasta la fila $j$ a tiempo $t$, usando marcas en $(s,t]$. Consideremos el campo

$$
\begin{aligned}
i&=\lfloor cTs+xT^{2/3}\rfloor,\qquad
j=\lfloor cTt+yT^{2/3}\rfloor,\\
\mathcal{L}_T(x,s;y,t)&=T^{-1/3}
[H(i,Ts;j,Tt)-T(t-s)v(\rho)+\rho(j-i)] ,\qquad s<t .
\end{aligned}                                                    \tag{Cam}
$$

Se pueden tomar relojes en la recta temporal entera. Para tratar campos reales se sustituye por cero una altura inaccesible antes de centrar. Con probabilidad tendiente a uno esto no altera ningún valor en un compacto dado.

**Resultado.** Los campos admiten interpolaciones continuas ajustadas en la topología uniforme sobre compactos de $s<t$, a distancia uniforme en probabilidad tendiente a cero de (Cam) sobre cada compacto. Todo límite subsecuencial es continuo y no degenerado, tiene incrementos independientes en intervalos temporales de interiores disjuntos y satisface casi seguramente, simultáneamente para $s<u<t$,

$$
\mathcal{L}(x,s;y,t)=\max_{z\in\mathbb{R}}
\{\mathcal{L}(x,s;z,u)+\mathcal{L}(z,u;y,t)\}.                 \tag{Comp}
$$

El resultado da propiedades de los límites. La identificación de sus marginales y de la ley de la hoja de Airy sigue pendiente.

### 13.1. Reversión de las filas y de las marcas

Además de $H$, sea $G(i,s;j,t)$ el premio óptimo de una sucesión de marcas en orden temporal, con índices de fila no decrecientes que visitan todas las filas de $i$ a $j$, incluidas ambas, y ninguna otra. Vale $-\infty$ si no existe tal sucesión. Equivale a hacer nacer la semilla en $i$ al primer anillo de esa fila después de $s$, con altura uno. Se puede incluir siempre ese primer anillo, y en cada estancia se incluyen todas las marcas posibles. Para $i<j$,

$$
H(i,s;j,t)=\max\{G(i,s;j,t),G(i+1,s;j,t)\}.
$$

El primer salto puede preceder a toda marca de la fila inicial. Al reflejar tiempo y espacio las listas de marcas se invierten. Si $G'$ usa los relojes reflejados, resulta

$$
H(i,s;j,t)=\max\{G'(-j,-t;-i,-s),G'(-j,-t;-i-1,-s)\}.           \tag{Rev}
$$

Para tiempos deterministas no hay problema de convenciones en los bordes. Sólo usamos (Rev) en mallas deterministas numerables. Por esto alcanza controlar variaciones del extremo final tanto para $H$ como para $G$. En el segundo caso, el cruce de la sección anterior sigue siendo válido. Un camino cuyo origen está estrictamente a la izquierda de la fila natal no puede entrar en ella antes del primer anillo. Al nacer la semilla queda a su izquierda o en su misma fila. Un origen estrictamente a la derecha permanece a la derecha hasta ese instante. Desde el nacimiento rige el intercambio usual.

### 13.2. Incrementos con un extremo inicial fijo

Fijamos un dominio acotado en las cuatro coordenadas con $t-s\ge\tau_0>0$. En lo que sigue las constantes pueden depender de un ligero engrosamiento de ese dominio que conserve una separación positiva. Para una duración física $l$ y un desplazamiento $m$ escribimos $m_0(l,m)=lv(\rho)-\rho m$. Consideramos un destino $j$ de un trayecto de duración comparable con $T$, con desplazamiento a distancia $O(T^{2/3})$ del característico. Denotamos por $F_k$ el premio hasta $k$ en ese tiempo, desde la misma fuente, para $H$ o $G$.

Sea $L\ge L_0$ y $a=L T^{-1/3}$ pequeño. Aplicamos el cruce de la sección anterior sólo en $j$, usando pendientes $r_\pm=\rho\pm a$ con sus respectivos perfiles estacionarios independientes de los relojes futuros. Los fallos tienen probabilidad a lo sumo $Ce^{-dL^3}$, uniformemente si $L$ es mayor que una constante del dominio y $a$ es pequeño. La accesibilidad en $j$ cuesta a lo sumo $Ce^{-dT}$ incluso para $G$, pues requiere a lo sumo un anillo consecutivo por fila, incluida la primera. En este evento, para todo $k$ a la vez,

$$
F_k-F_j\le
\begin{cases}
h^+_k-h^+_j,& k\le j,\\
h^-_k-h^-_j,& k\ge j .
\end{cases}                                                       \tag{Anc}
$$

Aquí las alturas estacionarias se leen en el tiempo de $F$. Basta cruzar el camino de la semilla a $k$ con el óptimo estacionario a $j$. No se requiere localizar el origen de la trayectoria estacionaria a $k$.

Para dos destinos separados por $m$ filas, se aplica (Anc) desde cada uno y luego (Inc) por estacionariedad. Salvo probabilidad $Ce^{-dL^3}$,

$$
|F_{j+m}-F_j+\rho m|\le
a|m|+C(L^{3/2}\sqrt{|m|}+L^3).                         \tag{EspT}
$$

Los dos destinos se suponen en el dominio ampliado.

Ahora prolongamos el tiempo en $l$ unidades físicas, con $l\le C T$ y $l\ge C_0 L^3$ para $C_0$ grande. El destino nuevo $j'$ cumple $|j'-j-cl|\le 2$. Para el nuevo premio $F'_{j'}$,

$$
|F'_{j'}-F_j-m_0(l,j'-j)|\le C L^2 l^{1/3}                       \tag{Tem}
$$

salvo probabilidad $Ce^{-dL^3}$. Por debajo se concatena un camino óptimo hasta $j$ con un tramo de semilla de duración $l$ y se usa (HKPZ). El error de redondeo dos en vez de uno queda cubierto por la misma inducción. Por arriba, después del corte $F$ evoluciona por la regla usual, incluso para $G$ pues el nacimiento ya ocurrió. Por (Anc) y (Rui) para ambos signos de los incrementos estacionarios centrados, salvo el mismo tipo de error,

$$
F_k-F_j\le-\rho(k-j)+D L l^{-1/3}|k-j|+C L^2 l^{1/3}
\quad\text{para todo }k.
$$

En efecto $a\le C L l^{-1/3}$ y se usa penalización $L l^{-1/3}$ con umbral $L^2 l^{1/3}$. La composición en la losa siguiente queda acotada por el máximo entre dos perfiles lineales de pendientes $\rho\pm D L l^{-1/3}$ anclados en $j$, más el último error. Sus centros difieren de $m_0(l,j'-j)$ en $O(L^2l^{1/3})$ por (Q), y (WKPZ) con $h=L l^{-1/3}$ controla las desviaciones. Esto prueba (Tem).

Por (Rev) los mismos resultados valen al cambiar el extremo inicial, usando cada uno de los dos términos y que el máximo es Lipschitz para la norma supremo. En el término trasladado los desplazamientos de ambos trayectos difieren en una unidad de los originales, que se cancela al tomar incrementos. En particular, cambiar un tiempo manteniendo fija la coordenada espacial reescalada sólo da errores de redondeo acotados.

### 13.3. Encadenamiento en las cuatro coordenadas

Se trabaja en cajas compactas con separación positiva, que agotan el dominio. Usamos mallas diádicas en las cuatro coordenadas desde un nivel fijo suficientemente fino hasta el mayor $J$ para el que $T2^{-J}\ge(\log T)^6$. En el nivel $j$ se comparan vecinos por ejes en una caja ligeramente mayor y se toma $L=L_0+j+A$ con $A\ge1$ fijo. La unión de errores a partir de un nivel $j_0$ tiene costo a lo sumo

$$
C\sum_{j\ge j_0} 2^{4j}e^{-d(L_0+j+A)^3}.
$$

Para $T$ grande según $A$ se satisfacen las restricciones sobre $L$. Cada incremento centrado y dividido por $T^{1/3}$ está acotado por

$$
C(L_0+j+A)^3 2^{-j/3}.
$$

Para los tiempos es (Tem). Para el espacio se usa (EspT) con $|m|\le 2^{-j}T^{2/3}+1$ y $2^j\le T$. La serie de las cotas es sumable y su cola tiende a cero. Redondear cada punto fino a un vértice de la malla anterior requiere un número acotado de aristas por nivel. Esto controla el módulo de continuidad de las interpolaciones multilineales. El valor en cada vértice de una malla fija es ajustado por (HKPZ) y su prueba con error inicial $O(T^{2/3})$ o por (EspT) desde un punto característico. Por tanto las interpolaciones son ajustadas.

Para pasar a tiempos arbitrarios se encierra el intervalo temporal entre dos intervalos de la última malla, uno contenido y otro que lo contiene, manteniendo las filas físicas exactas. Esto es posible pues la última malla espacial tiene paso físico $2^{-J}T^{2/3}<1$. La variación de las coordenadas espaciales reescaladas es $O((\log T)^6/T^{2/3})$ y la de los centros divididos por $T^{1/3}$ es $O((\log T)^6/T^{1/3})$. La monotonía de la altura sin centrar por inclusión temporal y el módulo ya demostrado dan la aproximación uniforme. La accesibilidad de todos los pares de malla se sigue por unión polinómica y cola exponencial. Por inclusión se deduce la de todos los pares del compacto. Las construcciones en cajas se pueden hacer con la misma malla final, interpolando en las celdas contenidas en $s<t$ y prolongando continuamente en la franja adyacente a la diagonal, irrelevante en compactos.

### 13.4. Localización uniforme en el tiempo

La función propia (Arm) proporciona una cota simultánea para ambas orientaciones. Hacia atrás desde un extremo fijo, escribamos $A_l(-m)$ para el premio a $m$ avances en duración $l$. Para $b>0$ pequeño y $r$ cerca de $\rho$ tomamos la interfaz de media $r$. Por (Max), (Arm), (PInt) y la desigualdad maximal para martingalas positivas,

$$
\mathbb{P}\{\exists l\le C T,\ m\ge0:\
b[A_l(-m)+rm]-lP(b,r)>z\}\le e^{-z}.                      \tag{Doob}
$$

La misma cota, con factor constante, vale hacia adelante para el premio desde una semilla fija y todos sus destinos. Para comprobarlo sea $h_m(l)$ la semilla desde cero y pongamos $B_m(l)=\max(h_m(l),h_{m-1}(l))$. Al sonar $m$, $B_m$ pasa a $B_m+1$ y $B_{m+1}$ a $\max(B_{m+1},B_m+1)$ con valores anteriores. Reflejando filas es exactamente la exploración de (Arm) con dos entradas iniciales viables en $0,-1$, ambas de premio cero. Su valor inicial por (Max) es a lo sumo $1+e^{br}$. Como $h_m\le B_m$, se sigue (Doob). La convención en el tiempo de una marca en la lectura inversa se cubre tomando también los límites laterales.

Fijemos una caja de puntos de partida y llegada y dos puntos exteriores deterministas sobre la característica de abscisa móvil cero, uno estrictamente antes y otro estrictamente después de la caja, con separación fija. Con probabilidad arbitrariamente alta, los premios centrados desde el punto exterior inicial a cualquier partida, desde toda llegada al exterior final y los de todos los pares en la caja son mayores que $-C_1 T^{1/3}$ por el ajuste ya probado. Toda trayectoria óptima de la caja se prolonga así a una trayectoria entre puntos exteriores de premio centrado al menos $-3C_1T^{1/3}$. El centrado $m_0$ es aditivo.

Se corta esa trayectoria en cualquier instante. En el primer tramo, desde el punto exterior inicial, usamos (Doob) con $b=T^{-1/3}$ y $r=\rho\pm b$, y en el segundo, hacia atrás, con el mismo $b$ y $r=\rho$. Por (PInt) y (Q), para esas tres pendientes

$$
P(b,r)\le b[v(\rho)+c(r-\rho)]+C b^3.
$$

Usando el signo del exceso de desplazamiento del primer tramo, si éste tiene duración $l$ y desplazamiento $m$, el premio total centrado está acotado por

$$
C_2(1+z)T^{1/3}-b|m-cl|
$$

simultáneamente en todos los cortes, salvo probabilidad $Ce^{-z}$. Resulta $|m-cl|\le C_3 T^{2/3}$ con probabilidad arbitrariamente alta tomando $C_3$ grande. Esto localiza todos los caminos óptimos de la caja durante todo su recorrido, incluso con empates.

**Paso al límite.** En una caja compacta de quíntuplas $(x,s,z',u,t)$, donde $z'$ designa la abscisa final y los dos intervalos temporales tienen separación de duraciones respecto de cero, la composición discreta de (Cam) es exacta. Por la localización se puede restringir la abscisa intermedia a un compacto fijo salvo probabilidad arbitrariamente pequeña. El máximo sobre ese compacto es continuo para la convergencia uniforme y la malla espacial se hace densa. En detalle, para cada radio entero la igualdad restringida es una condición cerrada sobre los campos continuos. El error uniforme de interpolación tiende a cero en probabilidad, por lo que en el límite la probabilidad de igualdad restringida es al menos la cota de localización para ese radio, admitiendo una unidad de margen. La desigualdad que domina a toda suma con abscisa intermedia fija pasa simultáneamente por densidad y continuidad. Enviando el radio a infinito y agotando el dominio por cajas numerables se obtiene (Comp), incluida la realización del máximo. La independencia en intervalos disjuntos pasa por las distribuciones finito-dimensionales del campo original y la continuidad del límite.

## 14. Constante exacta de la cola derecha

Bajo las hipótesis de (Col) supongamos además el desarrollo de segundo orden de $v$ en $\rho$, con $K=v''(\rho)>0$ entendido como coeficiente de ese desarrollo. Ponemos

$$
\sigma=(K\chi_0^2/2)^{1/3},\qquad
A=K\chi_0^2/24=\sigma^3/12 .
$$

Entonces para $|n-cT|\le1$ y toda sucesión $x\to\infty$, $x=o(T^{2/3})$,

$$
\boxed{\displaystyle
\lim\frac{1}{x^{3/2}}\log
\mathbb{P}\{H(T,n)\ge m(T,n)+\sigma xT^{1/3}\}=-\frac43 .}              \tag{MD}
$$

Se incluyen sucesiones que divergen arbitrariamente despacio. Esto requiere controlar la transformada antes de tomar el límite en tiempo a parámetro fijo.

**Pendientes próximas.** Para $\lambda$ fijo, (PInt) y $q_s=\rho-\chi_0s+o(s)$ implican

$$
P(b,\rho+\lambda b)=b[v(\rho)+c\lambda b]
+(A+K\lambda^2/2)b^3+o(b^3).
$$

En efecto la ventana correspondiente tiene centro $-\lambda b/\chi_0+o(b)$ y la integral de $(q_s-\rho)^2$ es $(\lambda^2+\chi_0^2/12)b^3+o(b^3)$. El término lineal se integra exactamente. Por la estimación por bloques de la sección 10, para $b\downarrow0$ y $X=tb^3\to\infty$,

$$
\log \mathbb{E} e^{b(W_t(\rho)-tv(\rho))}=(A+o(1))X .
$$

En detalle, en la suma de bloques se conserva el valor exacto $e^{tP(b,\rho)}$ en vez de (Gan). El costo logarítmico de la comparación es $O(\log(1+X))=o(X)$. Para cualquier $\delta>0$ fijo se puede restringir la esperanza a que el óptimo elegido tenga $|m-ct|\le\delta bt$. La contribución exterior se acota cambiando la pendiente a $\rho\pm\lambda b$ con $\lambda>0$. En unidades de $X$ el exponente superior es $A+K\lambda^2/2-\lambda\delta+o(1)<A$ para $\lambda$ suficientemente pequeño.

**Volver a una punta fija con costo despreciable.** Sea $t=(1-\varepsilon)T$ con $\varepsilon\in(0,1/2)$ fija. Usamos la ventana anterior en la losa final de duración $t$. En la losa inicial de duración $\varepsilon T$ el error de desplazamiento es a lo sumo $1+\delta bt$. En la prueba de (HKPZ) tomamos $h=2\delta b/(D\varepsilon)$, donde $D$ es la constante de la inducción. Para $\delta,\varepsilon$ fijos, $\varepsilon T h^3\to\infty$, por lo que la conexión cuesta a lo sumo $C\delta^2 T b^2/\varepsilon$ con probabilidad condicional al menos $1/2$. Independencia y concatenación dan

$$
\liminf \frac{1}{Tb^3}\log
\mathbb{E} e^{b(H(T,n)-m(T,n))}
\ge (1-\varepsilon)A-C\delta^2/\varepsilon .
$$

Se envía primero $\delta$ y luego $\varepsilon$ a cero. La cota opuesta resulta de la comparación lineal. En particular el límite es $A$ en todo el régimen $b\downarrow0$, $Tb^3\to\infty$.

**Cambio exponencial.** Sea $Z_T=(H(T,n)-m(T,n))/(\sigma xT^{1/3})$, $s=x^{3/2}$. Sustituyendo $b=\lambda\sqrt x/(\sigma T^{1/3})$ se obtiene

$$
s^{-1}\log\mathbb{E} e^{\lambda s Z_T}\longrightarrow
\Lambda(\lambda)=\lambda^3/12,\qquad \lambda>0.
$$

Markov en $\lambda=2$ da la cota superior de (MD). Para la inferior, bajo la ley ponderada por $e^{\lambda s Z_T}$ con $\lambda>2$, $Z_T$ se concentra en $\Lambda'(\lambda)=\lambda^2/4$. En efecto se aplica Markov con los cocientes de transformadas en $\lambda\pm h$ y luego $h$ pequeño, lo que da decaimiento exponencial fuera de todo entorno fijo. Un intervalo de radio $\xi$ alrededor de ese punto, contenido en $(1,\infty)$, da exponente inferior $\Lambda(\lambda)-\lambda(\Lambda'(\lambda)+\xi)$. Enviando $\xi$ a cero y $\lambda$ a dos obtenemos (MD). El átomo en $-\infty$ no participa en el cambio de ley.

**Consecuencia para los límites.** Toda ley límite de $(H_+(T,n)-m(T,n))/(\sigma T^{1/3})$ tiene el mismo equivalente logarítmico $-4x^{3/2}/3$ en su cola derecha. En efecto, para cualquier sucesión creciente de puntos de continuidad que diverge se puede elegir una diagonal de tiempos de la subsucesión con error relativo de probabilidad tendiente a cero y $x=o(T^{2/3})$. La positividad a cada umbral fijo resulta de (Col), usando un umbral mayor y un conjunto cerrado. Se concluye por monotonía aproximando los demás umbrales por puntos de continuidad a distancia menor que uno. La constante de cola por sí sola no determina la ley.

## 15. Qué se ha reducido de la condición de cumulantes

Recordemos el enunciado de [B] en una ley $\mu$,

$$
\sum_{i_2,\ldots,i_l\in\mathbb{Z}}
|\kappa_\mu(\eta_0,\eta_{i_2},\ldots,\eta_{i_l})|
\le l! C^l,\qquad l\ge2.               \tag{C1}
$$

Se incluyen índices repetidos. Si vale (C1), entonces vale (CI). Para verlo, uniformemente en el soporte y para $\|z\|_\infty$ suficientemente pequeña, se tiene

$$
\operatorname{Cov}_{\mu_z}(\eta_i,\eta_j)=
\sum_{l\ge0}\frac{(-1)^l}{l!}
\sum_{k_1,\dots,k_l} z_{k_1}\cdots z_{k_l}
\kappa_\mu(\eta_i,\eta_j,\eta_{k_1},\dots,\eta_{k_l}).
$$

La expansión se justifica como en [B], secciones 9 y 11. En cada soporte finito la serie de cumulantes del logaritmo converge en una bola común en norma supremo, con una cota proporcional al tamaño del soporte. Al exponenciar se recuperan los momentos formales. En cada dirección real la convergencia absoluta de la subserie par y monotonía aplicadas al coseno hiperbólico dan la finitud y la identidad para la transformada, que después se deriva. Sumando los módulos en $j$ el término de orden $l$ cuesta a lo sumo

$$
(l+2)(l+1)C^2(C\|z\|_\infty)^l .
$$

Si restringimos a $|i-j|\ge R$, cada término tiende a cero uniformemente al crecer $R$, por sumabilidad en todos los índices menos el primero y traslación. La serie mayorante es sumable. Esto demuestra (CI) incluso para una clase más amplia de campos, pero sin tasa espacial prescrita.

Por [B], secciones 11 y 12, bajo (C1) se tiene $\chi_0>0$ y $v$ analítica con $v''(\rho)>0$. Por tanto los resultados de las secciones 8 a 14 de la presente nota se aplican bajo (C1). Una vía independiente es (CPo), con la demostración de la sección 7. Si se dispone por otra vía de (Q) y de $\chi_0>0$, para las secciones 8 a 13 basta (CI), con el desarrollo puntual adicional allí donde se lo invoca. Para la constante de la sección 14 también se usa ese desarrollo.

**Qué parte se puede verificar ya.** Bajo (Q), la cota (Esp) prueba la existencia de $Z$ en una bola de variación total, aunque el soporte contenga arbitrariamente muchos sitios. En efecto escribimos $z$ como suma de indicadores de intervalos con coeficientes $d_j$ de suma de módulos $D\le\|z\|_{\mathrm{TV}}$. Por Hölder con pesos $|d_j|/D$, basta la finitud de $\mathbb{E} e^{D|S(I_j)|}$ para cada intervalo. (Esp) la garantiza con el mismo radio para todas las longitudes. Una conclusión idéntica vale bajo las dos hipótesis (Geom). En particular bajo (Q) se tiene $|\kappa_l(\eta_0)|\le l! C^l$ para los cumulantes de un solo sitio, por analiticidad local del logaritmo. Esto controla en (C1) el término con todos los índices iguales.

**Una prueba concreta que falta.** Para $Y_i=\eta_i$ o $f(\eta_i)$ se puede trabajar con

$$
D_{i,J}(z,h;Y)=
\mathbb{E}_{\mu_{z+h{\bf1}_J}}Y_i-\mathbb{E}_{\mu_z}Y_i .
$$

La estimación $|D_{i,J}|\le C|h|(1+\operatorname{dist}(i,J))^{-p}$ para segmentos de campos dentro de la bola es equivalente a la cota de (CPo), por integración y derivación. La versión cualitativa para $\eta_i$ equivale a (CI). Para las pruebas basta verificar los cambios de campo usados en cada argumento. En particular la comparación de $Q_{2N}$ con $Q_N$ sólo cambia dos intervalos exteriores. Las pruebas de (CI) en esta nota son implicaciones desde otras hipótesis. Falta acotar esa respuesta uniformemente en la longitud y la ubicación del intervalo para el equilibrio de OSBD. La concentración de alturas y la existencia de momentos exponenciales por sí solas no dan esa uniformidad.

**Qué falta para identificar el paisaje.** Cuando $K,\chi_0>0$ son los coeficientes de la sección 14, se toman la unidad vertical $\sigma$ y la unidad espacial $2\sigma^2/\chi_0$. Esto da varianza browniana dos y coeficiente parabólico uno, pues el desarrollo dual de la forma es $g(c+y)=g(c)-\rho y-y^2/(2K)+o(y^2)$, que se obtiene minimizando la expansión local de $v$. Por el teorema 1.1 de D. Dauvergne y L. Zhang, *Characterization of the directed landscape from the KPZ fixed point*, arXiv 2412.13032, para identificar un límite de la sección 13 bastaría identificar las leyes conjuntas a varios destinos y tiempos desde una misma semilla con las correspondientes del punto fijo KPZ. En efecto, en la restricción racional ya tenemos independencia temporal y desigualdad triangular dirigida por (Comp). Ni (Trans) ni (MD) establecen esa identificación. Quedan por separado el problema microscópico de las covarianzas y la unicidad de la ley límite.
