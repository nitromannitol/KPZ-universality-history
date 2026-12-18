# OSBD a densidad fija

Bernstein en equilibrio y apertura de la interfaz

**Nota de trabajo · 12 de diciembre de 2026**

**Pregunta.** En OSBD, con $k-1\sim ct$ y $0<c<1$, ¿cómo probar la cota de Bernstein para los gradientes de equilibrio y la escala de las dos pendientes de la interfaz cuando $b\downarrow0$?

**Un único cuantil basta.** Supongamos curvatura bilateral uniforme (CU) en un intervalo abierto. Las siguientes condiciones son equivalentes cuando se piden localmente uniformes en ese intervalo.

$$
\boxed{\begin{aligned}
&\log\mathbb{E}_{\mu_r}e^{\lambda(S_n-rn)}\le C n\lambda^2\quad (|\lambda|\le\lambda_0)\\
&\iff\ \operatorname{Var}_{\mu_r}S_n=O(n)
\ \iff\ (S_n-rn)/\sqrt n\ \text{es una familia ajustada}\\
&\iff\ \Delta_b(r)=O(b^3)
\ \iff\ u_+(b,r)u_-(b,r)=O(b^2)\\
&\iff\ A_b(r)\ge c_1 b^{-2}\\
&\iff\ d_{\mathrm{TV}}(\nu_{b,r},(\tau_{\lfloor\epsilon b^{-2}\rfloor})_*\nu_{b,r})
\le1-\delta\quad\text{para ciertos }\epsilon,\delta>0 .
\end{aligned}}
$$

Incluso basta un cuantil unilateral de nivel suficientemente alto, a distancia $D\sqrt n$ de la media. La prueba usa la presión para elegir la escala de una hipotética violación. En esa escala, los tubos independientes y la estacionariedad de la corriente dan una contradicción. Para la interfaz se separan dos caminos a partir de su última losa común.

**En una pendiente.** Con sólo contacto cuadrático bilateral (Q) en $\rho$, para $p\ge1$ fijo y $\ell_b=\log(1/b)$ obtenemos

$$
\|S_n-\rho n\|_{L^p(\mu_\rho)}
\le C_p\left(\frac{n^2}{\log(e+n)}\right)^{1/3},\qquad
c_1 b^7\ell_b\le u_+u_-\le C b/\ell_b .
$$

Bajo (Q) y (BEu) el intervalo se reduce a $[c_1 b^5,C b^2]$. Una fórmula de entropía expresa la presión mediante dos contactos con un mismo perfil. A velocidad fija, el coeficiente cúbico se caracteriza por la apertura total.

**Límite de la interfaz.** Con (Q), la estimación local (PotE) de exponente tres y un límite browniano espacial de varianza $\chi>0$, la propia interfaz inclinada satisface, en ley en compactos,

$$
b(h_j+\rho j)\ \Longrightarrow\ \sqrt\chi B(y)-\tfrac12\chi|y|,
\quad y=jb^2,\qquad b^2 A_b(\rho)\longrightarrow 1/\chi .
$$

**Qué sigue condicionado.** La curvatura de la forma original, el cuantil difusivo y el límite browniano espacial siguen abiertos. Bajo (CU), si hay convergencia finito-dimensional a un browniano de varianza $\chi(r)>0$ en un conjunto medible, obtenemos para casi toda pendiente del conjunto el coeficiente $v''(r)\chi(r)^2/24$ sin pedir uniformidad en la convergencia. No se identifica la ley límite de la altura a tiempo crítico.

## 1. Definiciones y resultados previos

Los relojes de las filas $i\in\mathbb{Z}$ son procesos de Poisson independientes de intensidad uno. En una marca de $i$ se actualiza $h_i$ a $1+\max(h_i,h_{i-1})$. Escribimos $\eta_i=h_{i-1}-h_i$, $f(x)=1+x^+$ y $S(I)=\sum_{i\in I}\eta_i$. En la semilla el perfil inicial vale cero en cero y $-\infty$ fuera. La altura $H(t,n)$ en la fila $n$ es $-\infty$ si no hay acceso. Una trayectoria hacia atrás cobra uno en cada marca de la fila activa y elige quedarse o retroceder una fila. El máximo desplazamiento posible tiene ley Poisson de media $t$. La altura en cero desde el perfil $h_i(0)=-ri$ es $W_t(r)$. Con extremo final $x$ se suma $rx$ a la altura para obtener $W_t^x(r)$.

Usamos las definiciones

$$
\begin{aligned}
B_t(b,\lambda)&=\sum_{n\ge0}e^{\lambda n}\mathbb{E} e^{bH(t,n)},&
\Phi(b,\lambda)&=\lim_{t\to\infty} t^{-1}\log B_t(b,\lambda),\\
P(b,r)&=\Phi(b,br),& v(r)&=\lim_{t\to\infty}t^{-1}\mathbb{E} W_t(r),\\
L_c(b)&=\lim_{n/t\to c,\ t\to\infty}t^{-1}\log\mathbb{E} e^{b H(t,n)},&
g(c)&=\lim_{n/t\to c,\ t\to\infty}t^{-1}H(t,n).
\end{aligned}
$$

Ponemos $\Delta_b(r)=P(b,r)-b v(r)$. La última convergencia es en probabilidad, $0<c<1$ y $b>0$. Únicamente se toman momentos ordinarios de la semilla tras condicionar al acceso o sustituir $-\infty$ por un valor finito.

**Dependencias.** Usamos los siguientes resultados de las notas del proyecto, con sus hipótesis originales cuando se indican.

[A] *OSBD a densidad fija*. Se usan la dualidad de caminos, la función de forma, el orden de los equilibrios, la construcción por promedios temporales en los extremos de los intervalos minimizantes y las dualidades

$$
g(c)=\min_r(v(r)-cr),\quad
v(r)=\sup_{0<x<1}(g(x)+xr),\quad
L_c(b)=\min_r(P(b,r)-bcr).
$$

La función $v$ es convexa, no decreciente y 1-Lipschitz, con $v(r)\ge1+r^+$. Un equilibrio de gradientes de densidad determinista $r$ tiene corriente media $v(r)$.

[B] *OSBD y la expansión cúbica de la presión a densidad fija*. En particular, para $r$ en compactos y $b$ pequeño, $0\le\Delta_b(r)\le Cb^2$.

[C] *De los cumulantes a las covarianzas de intervalos*. De las secciones 2 a 5 se usan la concentración gaussiana a escala $\sqrt{t\log(e+t)}$ de los premios lineales y puntuales en compactos interiores, la comparación entre dos horizontes y sus versiones para gradientes. Para la semilla, a desviaciones de un múltiplo pequeño fijo de $t$ la probabilidad de fallo es exponencialmente pequeña en $t$.

[D] *OSBD a densidad fija. Por qué falla la cota uniforme de covarianzas*. Se usan la presión analítica para $b>0$, la brecha estricta $P(2b,r)>2P(b,r)$, las funciones propias bajo la dinámica por máximos y productos, y la interfaz de su sección 7. En la comparación local de la interfaz también se usa el acoplamiento con el equilibrio de su sección 8. Las condiciones (C1), (CI) y (CPo) descartadas en [D] no intervienen en las demostraciones.

**Cotas elementales que se usan repetidamente.** Por concatenación, la esperanza del mayor peso de un camino desde un extremo es supermultiplicativa y la suma de los momentos es submultiplicativa. El número máximo de marcas cobrables tiene cola a lo sumo $(2t)^m/m!$ a nivel $m$, por conteo de palabras de decisiones. Por ello, localmente en los parámetros y también para $b\downarrow0$ con $\lambda$ acotado, se pueden omitir desplazamientos mayores que $Dt$ con error $O(e^{-t})$ eligiendo $D$ grande. En particular las dos tasas coinciden y

$$
\mathbb{E} e^{bW_t(r)}\le e^{tP(b,r)}\le B_t(b,br)
\le C(1+t)e^{tP(b,r)}.
$$

Para $\lambda$ acotado, la versión con $r=\lambda/b$ usa directamente el peso de cada camino $e^{bH+\lambda n}$. El mismo argumento vale en la orientación transpuesta. La cota $\Delta_b(r)\le C b^2$ se usa sólo para pendientes en compactos.

**Hipótesis de forma.** Llamamos (Q) al contacto bilateral, con $0<\kappa\le K$, $0<c<1$,

$$
\kappa h^2\le v(\rho+h)-v(\rho)-ch\le K h^2
\qquad (|h|\le h_0).                         \tag{Q}
$$

El contacto superior (Qsup) sustituye $\kappa$ por cero. El contacto bilateral hace de $\rho$ el único minimizador de $v(r)-cr$. Un desarrollo de segundo orden se entiende en el punto, con resto $o(h^2)$, sin presuponer diferenciabilidad de $v$ en un entorno.

**Regularidad uniforme.** En un intervalo abierto de pendientes, (CU) significa que $v$ es diferenciable, $0<v'<1$ y, en cada compacto interior, hay $0<k\le K<\infty$ con

$$
k\le (v'(r')-v'(r))/(r'-r)\le K\qquad(r'\ne r).          \tag{CU}
$$

Cuando se reduce el intervalo se pueden tomar constantes uniformes en su clausura si es un compacto interior. En los enunciados de equivalencia la uniformidad se pide en todos los compactos interiores. La implicación puede usar constantes de un compacto algo mayor.

**Perfiles de equilibrio.** Escribimos $\mu_r$ para la ley invariante y espacialmente estacionaria de gradientes de densidad determinista $r$, cuando existe. Usamos la unicidad y el orden de [A]. En particular existe en un minimizador único de $v(x)-cx$, por lo que existe en $\rho$ bajo (Q), y en todo el intervalo bajo (CU). Se normaliza $h_0(0)=0$ y se toman relojes independientes hacia el futuro. Escribimos $S_n=S([1,n])=h_0-h_n$ para $n\ge1$. La condición en una pendiente es

$$
\log\mathbb{E}_{\mu_r}e^{\lambda(S_n-rn)}
\le C n\lambda^2,\qquad n\ge1,\quad|\lambda|\le\lambda_0 . \tag{BE}
$$

Llamamos (BEu) a la versión uniforme en las pendientes de un entorno o localmente uniforme en un intervalo, según el enunciado. El límite (IB) es la convergencia en distribuciones finito-dimensionales

$$
b(h_{\lfloor y/b^2\rfloor}-h_0+r\lfloor y/b^2\rfloor)
\ \Longrightarrow\ \sqrt{\chi(r)}\,B(y),       \tag{IB}
$$

con $B$ browniano bilateral estándar y $b\downarrow0$. Cuando vale (BE), la interpolación lineal converge también en ley en compactos por las cotas de momentos de incrementos.

**Interfaz y presión.** [E] *OSBD a densidad fija. El límite singular de la presión dinámica* será la nota singular. Se usan sus resultados con las hipótesis allí indicadas. Entre ellos están la cota $\Delta_b(\rho)\le C b^2/\log(1/b)$ bajo (Q), y bajo (Qsup) y (BEu) en un entorno la cota

$$
\Delta_a(x)\le C(a^3+a^2|x-\rho|) .                       \tag{ULoc}
$$

En [E] se llama (UC) a la consiguiente cota superior del logaritmo del momento exponencial de $W_t^i(x)-t v(x)$ por $Ct(a^3+a^2|x-\rho|)$ a parámetro $a>0$ pequeño.

Para $b>0$ y $c_b=\partial_\lambda\Phi(b,br)\in(0,1)$, sea $\nu=\nu_{b,r}$ la ley de interfaz de [D], anclada por $h_0=0$. Denotamos $W_i=\exp\{b(h_i+ri)\}$, sin argumento de pendiente para distinguirlo de la altura $W_t(r)$. Sean $(\tau_m h)_i=h_{m+i}-h_m$ y $\widehat h_i(t)=h_i(t)-h_0(t)$. Recordemos

$$
(\tau_m)_*\nu=W_{-m}\nu,\qquad
\mathbb{E}_\nu[e^{bh_0(t)-tP(b,r)}F(\widehat h(t))]=\mathbb{E}_\nu F(h).       \tag{N1}
$$

En la segunda identidad se promedian también los relojes. Escribimos $K_q(m)=\mathbb{E}_\nu W_m^q$ y

$$
A_b(r)=\lim_{t\to\infty}e^{-tP(b,r)}B_t(b,br),\qquad
j_b=\partial_1 P(b,r),
$$

con derivada a pendiente fija. Las dos densidades asintóticas de [E] son $r+u_+$ a la derecha y $r-u_-$ a la izquierda, con $u_\pm=u_\pm(b,r)>0$ determinados por

$$
v(r\pm u_\pm)=j_b\pm c_b u_\pm.                 \tag{Pend}
$$

Bajo (Q) en $r=\rho$, para $b$ pequeño, por [E, (CorrP)] y convexidad,

$$
\Delta_b/b\le j_b-v(\rho)\asymp u_+u_-
\le C\Delta_{2b}/b.                    \tag{Ape}
$$

En efecto el exceso de corriente es el promedio de los dos restos de la tangente con pesos $u_\mp/(u_++u_-)$. En particular, la cota superior de orden cúbico y la cota superior de orden cuadrático para el producto son equivalentes incluso en la pendiente sola.

**Convenciones.** Denotamos por $H_{0,t}(i,x)$ el premio de $i$ a $x$ y por $H^+(t,n)$ el premio de la semilla sustituido por cero si no hay acceso. Así

$$
W_t^x(r)=\max_i\{H_{0,t}(i,x)+r(x-i)\}.
$$

Usamos $C,k,d$ para constantes positivas que pueden variar entre fórmulas. Los parámetros auxiliares de una sección se redefinen en la siguiente. Las etiquetas con prefijo bibliográfico se refieren a la nota indicada. Cuando se retoma la notación de [E], los nombres (LeyP), (N2) a (N7), (Afin) y (CorrP) remiten a esa nota. Las referencias (Gauss), (Ent), (Pto) y (Ord) de [C] se distinguen de las fórmulas de esta nota por su contexto.

## 2. De la presión superior a puentes y tubos, sin hipótesis de equilibrio

Fijamos un intervalo compacto de pendientes en el que $v'$ toma valores en un compacto de $(0,1)$ y

$$
0<k\le\frac{v'(r')-v'(r)}{r'-r}\le K
\qquad(r'\ne r).
$$

Se puede trabajar en cualquier subintervalo $I$ de ese intervalo. Denotamos $J=v'(I)$. Tanto $v$ en $I$ como $-g$ en $J$ tienen contacto cuadrático bilateral uniforme, pues $g'(v'(r))=-r$ y la inversa de $v'$ tiene cocientes incrementales entre $1/K$ y $1/k$. En los bordes se toman las derivadas laterales desde el interior. En particular, para $c=v'(r)$,

$$
0\le v(r)-g(x)-rx\le C(x-c)^2,\qquad x\in J.               \tag{ParPu}
$$

Supongamos para $M\ge1$, $0<b<a_0$ que

$$
\Delta_a(r)\le M a^3,\qquad r\in I,\quad b\le a\le a_0 .
\tag{SupPu}
$$

El intervalo y los parámetros pueden variar. Las constantes dependen sólo del compacto original, $k,K,a_0$ y del orden del momento.

**Teorema de puentes.** Sean $1\le t\le(M b^3)^{-1}$, $\Gamma\ge t^{-1/1000}$ y $n/t\in J$ a distancia al menos $\Gamma$ del borde. Con $H^+(t,n)$ igual a la altura real al haber acceso y cero en caso contrario, para todo $p<\infty$, $p\ge 1$,

$$
\boxed{\left\|(t g(n/t)-H^+(t,n))^+\right\|_p\le C_p (Mt)^{1/3}.}
\tag{Pu}
$$

Si $c=v'(r)$ está a distancia al menos $\Gamma$ del borde, también

$$
\|(W_t(r)-tv(r))^-\|_p\le C_p (Mt)^{1/3}.               \tag{PuL}
$$

En la segunda afirmación se puede reducir el margen por un factor fijo. En todas las afirmaciones el umbral $\Gamma\ge t^{-1/1000}$ admite una constante multiplicativa positiva fija, permitiendo que las constantes finales dependan de ella. La falta de acceso en (Pu) tiene probabilidad $O(e^{-d t})$ por el cono de Poisson.

La idea es normalizar por un valor extremo del déficit, en una norma débil. Si esta normalización fuera excesiva, la cota superior de presión haría que los máximos entre bloques, a esa escala, no pudieran superar el valor de forma ni siquiera en ventanas de muchos sitios. La composición obliga entonces a que en algún par de bloques se alcance casi ese valor con probabilidad positiva. El confinamiento permite repetir el intento muchas veces de manera independiente. Los dos extremos se conectan pagando sólo el costo de los tiempos cortos. Un argumento separado con dos tubos controla los niveles muy grandes de la norma débil.

### 2.1. Elección de la escala de contradicción

Fijamos $p_0>p$ y

$$
D(s,m)=(sg(m/s)-H^+(s,m))^+,\qquad
N(s,m)=\sup_{x>0}x\,\mathbb{P}\{D(s,m)>x\}^{1/p_0}.
$$

La concentración para la semilla de [C, sección 3], y $D(s,m)\le Cs$, dan, uniformemente para $m/s\in J$, $s\ge 1$,

$$
N(s,m)\le C\sqrt{s\log(e+s)},\qquad
\mathbb{P}\{D(s,m)>x\}\le C(1+s)^C e^{-d x^2/s}.              \tag{IniPu}
$$

En la segunda desigualdad se usa la cota a una fracción pequeña de $s$ para todo el resto hasta $Cs$, reduciendo $d$.

Si falla la versión débil de (Pu), en una sucesión de datos como en el enunciado divergirá el supremo sobre $1\le s\le t,\ m/s\in J$ de

$$
\left(\frac st\right)^{1/6}
\left(\frac{\min(\Gamma,\operatorname{dist}(m/s,\partial J))}{\Gamma}\right)^{20}
\frac{N(s,m)}{(Ms)^{1/3}} .
$$

En cada ejemplo elegimos $s,m$ que alcancen al menos la mitad de ese supremo. Ponemos

$$
c=m/s,\quad v'(r)=c,\quad d_*=\min(\Gamma,\operatorname{dist}(c,\partial J)),
\quad A=N(s,m),\quad K_*=A s^{-1/3},\quad R=\sqrt{A s}.
$$

Entonces $A/(Ms)^{1/3}\to\infty$, $s\to\infty$ y por (IniPu) tenemos eventualmente

$$
s\ge t^{1/3},\qquad d_*\ge s^{-1/40},\qquad
K_*\le C s^{7/40}.                                      \tag{EscPu}
$$

En efecto $N(s,m)/s^{1/3}\le C s^{7/40}$, de donde $t^{1/6}\le Cs^{1/6+7/40}$ y $d_*\ge C^{-1}\Gamma s^{-7/800}$. La elección implica que para $1\le u\le s$ y $|l/u-c|\le d_*/2$,

$$
N(u,l)\le C A (u/s)^{1/6}.                  \tag{MenPu}
$$

Todo lo que sigue hasta acabar la contradicción se entiende a lo largo de esta sucesión.

### 2.2. Cotas superiores sobre ventanas de salida

Sean $q\ge q_0>0$ y $qK_*\le C s^{1/5}$. Se admite que $q$ diverja. Definimos

$$
B=q A,\qquad R_B=\sqrt{Bs},\qquad
L_u=\sqrt{q K_*}\,u^{2/3}.
$$

Para $s^{1/2}/4\le u\le s$, una ventana $F$ de longitud a lo sumo $C_0L_u$ en cualquier posición, y cualquier $r'\in I$ con $|v'(r')-c|\le d_*/4$, afirmamos que, dado $\xi>0$ fijo y para $z\ge\xi$,

$$
\mathbb{P}\{\max_{y\in F}(W_u^y(r')-u v(r'))>z B\}
\le C_{\xi,q_0,C_0}\exp\{-zB/[2(Mu)^{1/3}]\}.           \tag{VenPu}
$$

Cada $W$ corresponde a la misma losa de relojes. Se admite cualquier posición temporal de la losa.

Para probarlo, partimos la ventana en intervalos de longitud $\lceil\alpha L_u\rceil$ con $\alpha>0$ pequeño fijo. Desde el ganador $y$ de un intervalo prolongamos la trayectoria durante $\beta u$ hasta el sitio prefijado más próximo al centro del intervalo más $v'(r')\beta u$. La velocidad de conexión está a distancia a lo sumo $C(\alpha L_u+1)/(\beta u)$ de $v'(r')$. Para $\alpha,\beta$ fijos es $o(d_*)$ uniformemente pues $L_u/u\le C s^{1/10-1/6}$. Por (MenPu), (ParPu) e independencia, con probabilidad condicional al menos $1/2$ hay acceso y el déficit del puente centrado con $r'$ es a lo sumo

$$
C A(\beta u/s)^{1/6}+C(\alpha L_u+1)^2/(\beta u)
\le \xi B/2 ,
$$

eligiendo primero $\beta$ pequeño y después $\alpha$ pequeño. El premio concatenado es candidato en $W_{(1+\beta)u}$ con un solo extremo. Por supermultiplicatividad de su momento y (SupPu) con $a=(Mu)^{-1/3}$,

$$
\mathbb{E}\exp\{a[W_{(1+\beta)u}(r')-(1+\beta)u v(r')]\}\le e^2.
$$

Vale $b\le a\le a_0$ para $s$ grande, aunque el tiempo prolongado supere $t$. Markov y la suma sobre los intervalos dan (VenPu).

### 2.3. Confinamiento de todas las trayectorias de premio alto

Sea $S\in[s/2,s]$. Centramos el espacio en la recta $x_0+c w_0$ a tiempo $w_0\in[0,S]$. Para constantes fijas $D_0,D_1>0$, salvo probabilidad a lo sumo

$$
C\exp\{-a_*B/(Ms)^{1/3}\},                \tag{FuPu}
$$

toda trayectoria con extremo final a distancia a lo sumo $D_0 R_B$ de la recta y premio inclinado por $r$ al menos $Sv(r)-D_1 B$ permanece en el tubo de radio $D_2 R_B$ alrededor de ella. La constante $D_2$ depende sólo de $D_0,D_1$ y las cotas de forma. En particular no depende de $q_0$, aunque la constante del error sí puede depender de él.

En nivel diádico $l$ las duraciones son $u=S2^{-l}$ y los umbrales de desplazamiento respecto de $cu$ son

$$
d_l=D R_B2^{-l/4},\qquad
a_l=\sqrt{qK_*}\,u^{-1/3}.
$$

Paramos en el primer nivel con $u\le s^{1/2}$. Hasta allí $a_l=o(d_*)$. Si todos los incrementos satisfacen los umbrales, cada nodo está a distancia a lo sumo $D_0R_B+\sum_l d_l$ de la recta sumando desde la derecha por expansión binaria. Entre nodos finales basta la monotonía espacial y $s^{1/2}=o(R_B)$. En el primer nivel con fallo se puede elegir una celda con fallo y extremo derecho dentro de un radio $D_3 R_B$ con $D_3=D_0+2D\sum_{l\ge0}2^{-l/4}$. En efecto, si falla una mitad derecha su extremo es nodo de nivel anterior, y si sólo falla la izquierda, su extremo se controla por el incremento de la derecha. En el nivel cero basta el extremo final.

Sean $w_0,w_0+u$ los tiempos de la celda elegida, $i,y$ sus sitios y $e=y-i-cu$ el exceso de desplazamiento. Entonces $|e|>d_l$. Denotaremos por $W$ los máximos de cada losa calculados sólo con sus relojes. El premio total, inclinado por $r$ y centrado, es a lo sumo

$$
\begin{aligned}
&W_{w_0}^i(r)-w_0 v(r)\\
&\quad+\max_{\pm}\{W_u^y(r\pm a_l)-u v(r\pm a_l)\}
+C u a_l^2-a_l|e|\\
&\quad+W_{S-w_0-u}^{x}(r)-(S-w_0-u)v(r)
\end{aligned}
$$

con $x$ el sitio final. Se omiten los tramos de duración cero. Hemos usado la parábola superior para el tramo central. Se tiene

$$
a_l d_l\ge D B 2^{l/12},\qquad
u a_l^2\le B.
$$

Elegimos $D$ tan grande que $C u a_l^2\le a_l d_l/16$ y $a_l d_l/4>D_1 B$.

Acotamos cada uno de los tres máximos centrados por $a_l d_l/16$, admitiendo en el primero un término adicional

$$
\tfrac{a_l}{4}\big(|i-x_0-c w_0|-D_3 R_B\big)^+
\le a_l |e|/4 .
$$

Estas cotas simultáneas excluyen el premio postulado. Para verificarlas, cada duración positiva $w$ entre las tres satisface $u\le w\le s$. Una ventana de radio $C R_B$ se cubre por $O(1+2^{2l/3})$ intervalos de longitud $L_w$. Fuera de esa ventana en la primera losa, se suman intervalos sucesivos de longitud $L_w$ hacia ambos lados. El incremento del exponente de (VenPu) por paso es al menos una constante por

$$
\frac{a_l L_w}{(Mw)^{1/3}}
=\frac{qK_*}{M^{1/3}}(w/u)^{1/3}
\ge\frac{B}{(Ms)^{1/3}}.
$$

La suma exterior es geométrica. Sumando también sobre las $2^l$ celdas candidatas y los niveles, el error se acota por

$$
C\sum_{l\ge0} 2^{5l/3}
\exp\{-a\,2^{l/12}B/(Ms)^{1/3}\},
$$

lo que da (FuPu) pues $B/(Ms)^{1/3}\to\infty$.

### 2.4. Un trayecto de déficit arbitrariamente pequeño en la escala elegida

Fijamos $0<q\le 1$, independiente de la sucesión. Tomamos $S\in[s/2,s]$, $L=\lceil R_B\rceil$, $n_S=\lfloor c S\rfloor$, $I_j=[jL,(j+1)L)\cap\mathbb{Z}$. Para el premio de una losa escribimos $H_S(i,y)$ y definimos

$$
Z_j=\max_{i\in I_j,\, x\in I_0}
\exp\!\left(\frac{H_S(i,n_S+x)+r(n_S+x-i)-S v(r)}{B}\right).
$$

El peso es cero cuando falta acceso. Se cumple

$$
1\le\sum_{j\in\mathbb{Z}}\mathbb{E} Z_j .          \tag{BloPu}
$$

Es la desigualdad (Blo) de la nota sobre el límite singular. En efecto en $m'$ losas se desplaza la partición $n_S$ sitios por losa y se acota cada peso por el producto de los máximos correspondientes a su lista de bloques. Sumando sobre todas las listas desde un bloque final fijo e integrando, la cota es $(\sum_j \mathbb{E} Z_j)^{m'}$. El lado a acotar incluye el máximo libre con extremo final fijo, cuya tasa logarítmica centrada por losa es $S\Delta_{1/B}(r)\ge0$. No se requiere (SupPu) a parámetro $1/B$.

Al cambiar $r$ por $r'=r-\sqrt{B/s}\operatorname{sgn}(j)$, la vuelta a $r$ en el exponente cuesta a lo sumo $C-|j|$ por la parábola superior y $L\ge R_B$. Para cada $p'>0$ fijo, (VenPu) da

$$
\limsup \mathbb{E}\exp\!\left\{\frac{p'}{B}
\max_{x\in I_0}(W_S^{n_S+x}(r')-S v(r'))\right\}\le1.
$$

En efecto el cociente $B/(MS)^{1/3}$ diverge, y se integra desde $\xi>0$ antes de hacer $\xi\downarrow0$. Sólo se usan tres pendientes y $L\le C L_S$. Por tanto, para cada $q$ fijo y a partir de un índice que puede depender de $q$,

$$
\mathbb{E} Z_j\le C e^{-|j|},\qquad \mathbb{E} Z_j^2\le C ,
$$

con $C$ independiente de $q$. Por (BloPu), truncación de la serie y Cauchy–Schwarz, existen $J_0,D_1,p_*>0$ independientes de $q$ tales que, con probabilidad al menos $p_*$, algún $|j|\le J_0$ satisface $Z_j\ge e^{-D_1}$.

En particular, por (FuPu), con probabilidad al menos $p_*/2$ hay una trayectoria de premio centrado al menos $-D_1 q A$ dentro de un tubo de radio $D_2\sqrt q\,R$ en torno a la característica. Vale lo mismo tras cualquier traslación entera. Este último evento, definido por existencia dentro del tubo, es medible en sus relojes. Las versiones de tubos con separación mayor que dos sitios entre sus bordes son independientes.

### 2.5. Contradicción en niveles acotados y en niveles divergentes

Por definición de $A$ elegimos $y>0$ con

$$
y^{p_0}\mathbb{P}\{D(s,m)>y A\}\ge2^{-p_0}.             \tag{RecPu}
$$

Así $y\ge1/2$ y $y K_*\le C s^{7/40}$. En efecto $y\le Cs/A$ por el tope del déficit y (IniPu) da $y A\le C\sqrt{s\log(e+s)}$. Fijamos $0<\epsilon<1/4$, usamos una losa central de duración $S=(1-2\epsilon)s$ y reservamos dos losas de duración $\epsilon s$ para los extremos.

Si en la losa central, con relojes propios, se puede elegir una trayectoria de premio centrado al menos $-y A/4$ y ambos extremos a distancia a lo sumo $\zeta\sqrt y\,R$ de la característica de $(0,0)$ a $(s,m)$, entonces la probabilidad condicional de no poder completar la trayectoria con déficit total a lo sumo $y A$ es a lo sumo

$$
C\epsilon^{p_0/6} y^{-p_0}+C e^{-a\epsilon s}
\tag{ConPu}
$$

si $\zeta=\zeta_0\sqrt\epsilon$ con $\zeta_0$ fijo pequeño. Las velocidades necesarias difieren de $c$ en a lo sumo $\zeta\sqrt y\,R/(\epsilon s)=o(d_*)$ para $\epsilon$ fijo. El costo por (ParPu) es a lo sumo $C\zeta^2 y A/\epsilon\le yA/8$ por puente. Se aplica (MenPu) a umbral $yA/8$ en ambas losas y se descarta además la falta de acceso. Las constantes en (ConPu) son independientes de $\epsilon$.

Si $y$ permanece acotado, elegimos $q>0$ fijo arbitrariamente pequeño con $D_1 q<1/8$. Dentro de la ventana admitida se colocan tantos tubos disjuntos de radio $D_2\sqrt q\,R$ como se desee, para lo cual se fija primero su número y después se reduce $q$. Con $m'$ tubos, la probabilidad de fallo en la losa central queda acotada por $(1-p_*/2)^{m'}$. Seleccionamos un ganador medible sólo en esa losa. Aplicando (ConPu) y haciendo $m'\to\infty$ después del límite superior en la sucesión, el lado izquierdo de (RecPu) tiene límite superior a lo sumo $C\epsilon^{p_0/6}$. Esto es imposible al reducir $\epsilon$.

Si $y\to\infty$ en una subsucesión, elegimos ahora $q=\delta y$ con $\delta>0$ pequeño fijo según $\epsilon$. Aplicamos (FuPu) con $D_0=2$, $D_1=1$. Se colocan dos tubos disjuntos de radio $D_2\sqrt{\delta y}\, R$ en la ventana de conexión. En cada uno prescribimos el sitio inicial más cercano a su centro y el final a desplazamiento $n_S=\lfloor c S\rfloor$. El premio entre esos dos sitios, sin restricción de tubo, centrado a pendiente $r$, es al menos $-\delta y A$ salvo probabilidad a lo sumo

$$
C(\delta y)^{-p_0}+C e^{-a s}.
$$

Se usa (MenPu) a tiempo $S$ junto con (ParPu) para el redondeo y la cota de falta de acceso. Por (FuPu), la excepción adicional para pedir un camino dentro del tubo es a lo sumo $C e^{-a\delta y A/(Ms)^{1/3}}$. Los dos eventos de existencia restringida son independientes, por lo que la probabilidad de fallo simultáneo es $o(y^{-p_0})$. Con $\delta<1/4$, (ConPu) vuelve a contradecir (RecPu) al reducir $\epsilon$. Esto agota las posibilidades por extracción de subsucesiones.

Queda probada la cota débil a exponente $p_0$, que se integra para obtener (Pu). Para (PuL) consideramos el premio a desplazamiento $\lfloor ct\rfloor$ en la exploración inversa y aplicamos (Pu) y (ParPu). Al faltar acceso, $W_t(r)\ge0$ por el camino que se queda y el costo en norma es exponencialmente pequeño. Para tiempos acotados bastan las cotas deterministas de los déficits. La demostración del teorema queda completa.

### 2.6. Ventanas y confinamiento en la escala ordinaria

Bajo las mismas hipótesis y márgenes del teorema, escribimos $A=(Mt)^{1/3}$, $R=\sqrt{At}$. Para una ventana $F$ de longitud a lo sumo $C_0R$,

$$
\mathbb{P}\{\max_{y\in F}(W_t^y(r)-tv(r))>z A\}\le C\exp\{-a\min(z^{3/2},A z)\}
\qquad(z\ge 1).             \tag{VenReg}
$$

Para $M\le t^{3/5}$ se prolonga durante $t$ al ganador de la ventana, como en (VenPu). La velocidad de conexión difiere de $c$ en $O(R/t)=O(t^{-7/30})$, el costo de forma es $O(A)$ y (Pu) para ese puente da un costo adicional de a lo sumo $C A$ con probabilidad al menos $1/2$. Para $z$ grande fijamos $a=\lambda\min(\sqrt z/A,a_0)$ con $\lambda>0$ pequeño. Vale $a\ge b$ si $z\ge\lambda^{-2}$ y $t$ es grande, pues $bA\le1$. El costo $2tM a^3$ del momento del extremo prolongado se absorbe en $a z A/4$ al elegir $\lambda$ pequeño. Aumentamos constantes para $z$ acotado. Si $M>t^{3/5}$, $A\ge t^{8/15}$ y la cota gaussiana (Gauss) de [C] con la unión sobre los sitios basta. En efecto la tasa $\min(z^2 A^2/t,zA)$ es al menos un múltiplo de $\min(z^{3/2},A z)$ y absorbe $\log(t+A)$ para $t$ grande. Para tiempos acotados puede usarse el conteo factorial.

Para cada $p\ge1$ y cada $D\ge1$ fijo, con constante $C_p$ independiente de $D$ y $t$ suficientemente grande según $D$,

$$
\boxed{\mathbb{P}\{\text{un óptimo de }W_t^x(r)\text{ sale de }
|i-x+c(t-v)|\le D R\}\le C_p D^{-p}.}           \tag{TubPu}
$$

En el tubo $i$ es la posición al tiempo $v$. Detallamos las modificaciones de (FuPu). Para $M\le t^{3/5}$ usamos allí $s=S=t$, $K_*=M^{1/3}$, $q\ge1$ fijo, $B=qA$, $x_0=x-ct$, $D_0=D_1=1$. La cota (VenPu) para los tiempos intermedios se sustituye por su misma demostración, ahora para $z\ge1$ y $L_u=\sqrt{q K_*}\,u^{2/3}$. El puente de longitud $\beta u$ tiene déficit a lo sumo $C(M\beta u)^{1/3}$ con probabilidad al menos $1/2$ por (Pu). En efecto las velocidades difieren de $c$ en $O_q(t^{-1/15})$ para $u\ge t^{1/2}/4$. Para aplicar (Pu) a tiempos tan cortos conviene precisar un detalle del margen. La prueba de (Pu) admite igualmente $\Gamma\ge t^{-1/400}$, ya que en (EscPu) se necesita sólo $3/400+7/800<1/40$. Usamos esta variante en los puentes intermedios, y retenemos la condición inicial $\Gamma\ge t^{-1/1000}$ aquí. El número de subventanas se elige independiente de $q\ge1$. Por tanto el costo es $C e^{-a z B/(Mu)^{1/3}}$. La suma de (FuPu) da $C e^{-a q}$ y por (PuL) la probabilidad de premio menor que $tv(r)-qA$ es a lo sumo $C_p q^{-p}$. Se elige $q=(D/D_2)^2$ para $D\ge D_2$ y se amplían constantes para $D<D_2$.

Si $M>t^{3/5}$ basta el radio menor $\sqrt{t\,t^{8/15}}$. Por (Gauss) de [C] el premio supera $tv(r)-t^{8/15}$ con probabilidad tendiente a uno. Si un óptimo sale a distancia mayor que $C_1\sqrt{t\,t^{8/15}}$, por monotonía espacial hay un corte en tiempo entero o en $t$ a distancia al menos la mitad de ésa. Con probabilidad $1-e^{-a t}$ las posiciones viables están a distancia menor que $3t$ de $x$. En el tramo del corte al extremo final se cambia la pendiente por $\pm t^{-7/30}$ para penalizar el desplazamiento. La parábola superior cuesta $O(t^{8/15})$, mientras que el ahorro es al menos $(C_1/2)t^{8/15}$. La losa precedente se acota por el máximo libre a pendiente $r$ desde el sitio de corte. Por (Gauss) o el conteo factorial para duraciones menores que uno, todos estos máximos centrados se acotan superiormente por $t^{8/15}$ salvo probabilidad $O(t^C e^{-a t^{1/15}})$, incluida la unión sobre cortes y sitios. Esto contradice la cota inferior si $C_1$ es grande y prueba (TubPu), pues $R$ es al menos el radio menor.

## 3. Del ajuste de las sumas espaciales a la presión

En esta sección y la siguiente suponemos (CU) en un intervalo abierto. Entendemos las cotas localmente, es decir, con constantes uniformes en cada compacto interior. Para $2\le p\le3$ escribimos $\alpha=2/(p+1)$. Suponemos solamente que para todo compacto interior $I$,

$$
\lim_{D\to\infty}\ \sup_{\substack{r\in I\\ n\ge1}}
\mu_r\{|S_n-rn|> D n^\alpha\}=0.                           \tag{Aj}
$$

Afirmamos que

$$
\boxed{\Delta_a(r)\le C a^p.}                  \tag{Pr}
$$

Basta suponer (Aj) para $n$ grande, pues las medias de $|\eta_0|$ están acotadas por $2v(r)+|r|$. No se pide control del valor de $D$ en función de la probabilidad de error.

### 3.1. Selección de la escala

Supongamos que falla (Pr) y elijamos $I$ compacto con la divergencia en su interior. Para $\beta\downarrow0$ maximizamos sobre $a\in[\beta,a_0]$, $r\in I$, la cantidad

$$
\operatorname{dist}(r,\partial I)^{4000}\,
\Delta_a(r)/a^p .
$$

Sean $b,r$ un par que maximiza, $d_0=\operatorname{dist}(r,\partial I)$ y

$$
m=\Delta_b(r)/b^p,\quad M=m b^{p-3},\quad
t=(M b^3)^{-1},\quad H=b^{-1},\quad R=\sqrt{Ht},\quad c=v'(r).
$$

Pasamos a una sucesión en que el máximo diverge. Entonces $b\to0$, $m\to\infty$, $M\to\infty$. Por la cota cuadrática de [B], $m\le C b^{2-p}$, $t\ge c_1 b^{-2}$ y $d_0\ge c_2 b^{1/4000}$ eventualmente. En particular $R/t=\sqrt M b\le C\sqrt b=o(d_0)$, y se cumple la relación crucial

$$
R^\alpha/H=m^{-1/(p+1)}\to0.              \tag{Esc}
$$

En $I_*=[r-d_0/10^4,r+d_0/10^4]$ y para $a\in[b,a_0]$ se tiene $\Delta_a(r')\le 2m a^p\le 2M a^3$, por la selección del máximo. Para $a<b$, la convexidad en el parámetro positivo da $\Delta_a(r')\le 2M a b^2$. Por tanto para cada $A\ge1$ fijo podemos usar (SupPu) en $I_*$ con $b_*=b/(4A)$ y $M_*=2(4A)^2 M$ hasta tiempo $2At$. La distancia en velocidades al borde para $r$ y $r+O(R/t)$ es al menos una constante por $d_0$, que supera con holgura el margen de (Pu) a tiempos proporcionales a $t$. El uso de (Pu) a una fracción pequeña $\varepsilon t$ puede hacerse con $A=1$ y constante independiente de $\varepsilon$, tomando siempre el límite en la sucesión para $\varepsilon$ fijo.

### 3.2. En la escala seleccionada desaparecen las excedencias

Para cada $s=\tau t$ con $\tau>0$ fija probaremos que

$$
\frac{(W_s(r)-sv(r))^+}H
\longrightarrow0 \quad\text{en probabilidad}.          \tag{Des}
$$

Si no, existe un $z>0$ tal que la probabilidad de exceder $zH$ es al menos $\delta>0$ en una subsucesión. Por (TubPu), con $A=\max(1,\tau)$ en la selección, la misma excedencia, con probabilidad al menos $\delta/2$, ocurre restringiendo los caminos al tubo de radio $D R$ alrededor de la característica que llega al extremo. El número $D$ puede elegirse fijo, aunque dependa de $\tau,\delta$. En efecto $(M_*s)^{1/3}$ es comparable con $H$ y $\sqrt{s(M_*s)^{1/3}}$ con $R$.

Consideremos un perfil inicial de equilibrio de ley $\mu_r$ independiente de los relojes, con $h_0(0)=0$. Para $n_s=\lfloor cs\rfloor$ y $j$ entero escribamos

$$
Y_j=h_{n_s+j}(s)-h_j(0)+r n_s-sv(r).
$$

Se tiene $\mathbb{E} Y_0=0$. Para cada lista finita de $j$ deterministas de tamaño $O(R)$, simultáneamente

$$
(Y_j-Y_0)/H\to0
\quad\text{en probabilidad}.            \tag{Inc}
$$

Se aplica (Aj) en los tiempos inicial y final y se usa (Esc). Por otra parte, para cada uno de esos $j$ elegimos el origen $i$ de un óptimo del premio lineal restringido al tubo que termina en $n_s+j$. Si hay acceso, el premio centrado de este camino es un minorante de $Y_j$ salvo el término aditivo

$$
h_i(0)-h_j(0)+r(i-j).
$$

Este término dividido por $H$ tiende a cero en probabilidad. La selección de $i$ sólo usa relojes, $|i-j|\le D R+2$, y se puede aplicar (Aj) condicionalmente. Se evita así estimar el máximo del ruido de equilibrio en un intervalo creciente.

Elegimos $l$ traslaciones separadas por $\lceil 4DR+5\rceil$. Los premios lineales restringidos son independientes, ya que sólo miran relojes disjuntos. Por (Inc) y la comparación que acabamos de probar,

$$
\liminf\mathbb{P}\{Y_0>zH/2\}\ge1-(1-\delta/2)^l .
$$

Hacemos $l\to\infty$ después del límite en la sucesión. La parte negativa de $Y_0/H$ es uniformemente integrable. En efecto el camino desde cero hasta $n_s$ da el minorante $H(s,n_s)+r n_s-sv(r)$, donde $H(s,n_s)$ denota la altura de semilla. Se usan (Pu) con exponente dos y (ParPu) para el redondeo. En caso de falta de acceso se usa el camino vertical desde $n_s$. El costo en primera media en ese evento es a lo sumo $C(1+s)e^{-k s}$ por independencia del perfil inicial y la probabilidad de falta de acceso. Se contradice $\mathbb{E} Y_0=0$. Esto prueba (Des).

### 3.3. Máximos de salida y contradicción con la presión

Sea $s=At$, $A\ge1$ fijo, $N=\lceil R\rceil$ y $I_N$ un bloque de $N$ sitios. Afirmamos

$$
\begin{aligned}
&H^{-1}\max_{x\in I_N}(W_s^x(r)-sv(r))^+
\longrightarrow0\quad\text{en probabilidad},\\
&\mathbb{E}\exp\{2b\max_{x\in I_N}(W_s^x(r')-sv(r'))\}\le C e^{C A}
\qquad(r'=r,r\pm R/t).
\end{aligned}                                                   \tag{Sal}
$$

Las constantes de la segunda línea son independientes de $A$ y la cota vale para cada $A$ fijo a partir de un índice posiblemente dependiente de $A$.

Para la primera línea cortamos el bloque en intervalos de longitud $\lceil\varepsilon^{2/3}R\rceil$. Desde un extremo ganador de cada intervalo prolongamos la trayectoria por una losa de tiempo $\varepsilon t$ hasta el sitio más próximo al centro del intervalo más $c\varepsilon t$. Según (Pu) con $A=1$ en la elección de $M_*$ y (ParPu), con probabilidad condicional al menos $1/2$ se accede con costo respecto del centrado a pendiente $r$ a lo sumo

$$
C(M\varepsilon t)^{1/3}
+C\frac{(1+\varepsilon^{2/3}R)^2}{\varepsilon t}
\le C'\varepsilon^{1/3}H .
$$

Dado el umbral $zH$, tomamos $\varepsilon$ pequeño para que el costo sea menor que $zH/2$. El número de intervalos es fijo al pasar al límite. Se aplica (Des) con $\tau=A+\varepsilon$ en los extremos prescritos, lo que da la primera línea. Para la segunda se usa el bloque entero con $\varepsilon=1$ y se prolonga a velocidad $v'(r')$. El costo es a lo sumo $CH$ con probabilidad condicional al menos $1/2$. El momento de un solo extremo a tiempo $(A+1)t$ está acotado, tras centrar, por $\exp\{(A+1)t\Delta_{2b}(r')\}\le e^{C(A+1)}$. Esto demuestra (Sal).

En la losa de tiempo $s$ ponemos $n=\lfloor cs\rfloor$, $I_j=[jN,(j+1)N)\cap\mathbb{Z}$ y

$$
Z_j=\max_{i\in I_j,\,x\in I_0}
\exp\{b[H_{0,s}(i,n+x)+r(n+x-i)-sv(r)]\},
$$

donde $H_{0,s}(i,y)$ es el premio entre esos sitios. La composición de losas independientes de [E, (Blo)] da

$$
e^A=e^{s\Delta_b(r)}\le\sum_j\mathbb{E} Z_j.
$$

En efecto, se suma sobre los bloques de paso, trasladando la partición $n$ sitios por losa, y se toma la raíz de orden igual al número de losas antes de mandarlo a infinito. Por (Sal) y uniformidad integrable, $\limsup \mathbb{E} Z_j\le1$ para cada $j$. Para $|j|>2$ pasamos a $r'=r-(R/t)\operatorname{sgn}(j)$. Al volver a $r$ se paga en el exponente a lo sumo

$$
-|j|+C(1+A),
$$

pues $b R^2/t=1$, $b R N/t\ge1$ y $s[v(r')-v(r)-c(r'-r)]\le C A H$. Por la segunda parte de (Sal), $\mathbb{E} Z_j\le C e^{C'A-|j|}$. Separando en $|j|\le (C'+2)A+3$ y su complemento, y pasando al límite para $A$ fijo, resulta $e^A\le C''(1+A)$ para todo $A\ge1$. Esta contradicción prueba (Pr).

## 4. Un único cuantil unilateral y dos réplicas

Trabajamos con (CU) y $2\le p\le3$, $\alpha=2/(p+1)$, como en (Aj). Fijado un compacto de pendientes dentro del intervalo de (CU), existe $\delta_*>0$ que depende sólo de las cotas de forma, el compacto y las constantes de los resultados anteriores, con la siguiente propiedad. Para deducir (Pr) en el interior del compacto basta que, para algún $D<\infty$, en cada pendiente $r$ de ese compacto se cumpla una de las dos condiciones

$$
\boxed{\quad
\sup_{n\ge1}\mu_r\{S_n-rn>D n^\alpha\}\le\delta_*
\quad\text{o}\quad
\sup_{n\ge1}\mu_r\{rn-S_n>D n^\alpha\}\le\delta_* .
\quad}                                                          \tag{UniQ}
$$

El signo permitido puede cambiar con $r$. Basta pedirlo desde un $n_0$ uniforme en adelante, aumentando $D$ por el control del primer momento de un sitio. El valor de $D$ no se fija de antemano. Para $p=2$ la conclusión ya se tenía en [B]. Nos interesa sobre todo $p=3$.

### 4.1. Prueba de la versión unilateral

Suponiendo que falla (Pr), elegimos la sucesión de (Esc). Verificamos primero que existen números fijos $\tau,z,\pi>0$ y $D_0\ge1$ tales que, para $s=\tau t$, con probabilidad al menos $\pi$ una trayectoria con extremo dado, dentro del tubo de radio $D_0R$ alrededor de su característica, tiene premio inclinado por $r$ mayor que $s v(r)+zH$. Estos números se eligen antes de usar (UniQ).

En efecto, la segunda cota de (Sal) y la estimación de los bloques lejanos que la sigue sólo usan la selección de la escala y los puentes. Tomemos $A$ fijo tan grande que

$$
e^A>2e\big(2\lceil(C'+2)A+3\rceil+1\big)+2
$$

y los bloques fuera de $|j|\le (C'+2)A+3$ contribuyan a lo sumo uno en la suma de $\mathbb{E} Z_j$. Entonces algún bloque restante tiene $\mathbb{E} Z_j\ge 2e$. Por Cauchy–Schwarz y la segunda cota de (Sal) en $r$, el máximo de salida sobre $I_0$ supera $A t v(r)+H$ con probabilidad al menos una constante positiva. Conectando como en la prueba de la primera línea de (Sal) a tiempo $\varepsilon t$ con $\varepsilon$ fijo pequeño, el costo es a lo sumo $H/2$ con probabilidad al menos $1/2$. Una unión sobre el número fijo de intervalos de salida y la invariancia por traslaciones dan la afirmación para $\tau=A+\varepsilon$, $z=1/2$, inicialmente sin tubo. Por (TubPu) se elige $D_0$ suficientemente grande para conservar la mitad de la probabilidad. Podemos reducir $\pi$ para que sea estrictamente menor que uno.

En una subsucesión supongamos primero que está disponible el signo superior de (UniQ). Fijamos un entero $l$ y ponemos

$$
m_0=\lceil 4D_0R+6\rceil,\qquad L=(l+1)m_0,\qquad
n_s=\lfloor cs\rfloor .
$$

En vez de anclar ambos tiempos en una sola característica, miramos

$$
Y=h_{n_s+L}(s)-h_0(0)+r(n_s+L)-sv(r).
$$

Su media es cero. En $j=m_0,2m_0,\ldots,lm_0$ consideramos los éxitos independientes de los tubos con destino $n_s+j$. Si al menos uno ocurre, elegimos uno y su trayectoria sólo con los relojes. El origen $i$ cumple $0<i<L$. Usando $S_{(a,b]}(u)=h_a(u)-h_b(u)$, se tiene

$$
Y> zH-\{S_{(0,i]}(0)-ri\}
-\{S_{(n_s+j,n_s+L]}(s)-r(L-j)\}.
$$

Los dos términos entre llaves entran con el mismo signo. Para el primero usamos (UniQ) condicionalmente a los relojes. Para el segundo tomamos la unión sobre los $l$ destinos deterministas, pues el perfil final depende de los éxitos. Por (Esc), $D L^\alpha/H\to0$ a $l$ fijo. Por tanto

$$
\limsup\mathbb{P}\{Y\le zH/2\}
\le (1-\pi)^l+(l+1)\delta_* .               \tag{ErrQ}
$$

Si está disponible el signo inferior, tomamos el extremo final $n_s-L$ y $j=-m_0,\ldots,-lm_0$ en múltiplos de $m_0$. El origen es negativo y el destino elegido queda a la derecha del extremo final del ancla. Las dos sumas centradas de intervalos ordenados pasan a entrar con signo positivo, y se obtiene (ErrQ) con el mismo costo.

Por (Pu) a exponente dos y (ParPu), para cualquiera de los dos anclajes y cualquier suceso $F$,

$$
\mathbb{E}\big[(Y/H)^-\mathbf{1}_F\big]
\le C(1+l^2)\sqrt{\mathbb{P}(F)}+o(1).               \tag{NegQ}
$$

En efecto la desviación de velocidad del puente directo es $O((1+L)/s)=o(d_0)$ y el costo de forma dividido por $H$ es $O((1+L)^2/(sH))=O(1+l^2)$. La constante no depende de $l$ porque los márgenes se comprueban para cada $l$ fijo al avanzar en la sucesión. En el caso sin acceso se usa el camino vertical, independencia del perfil inicial y el primer momento, incluso al retirar la restricción $F$.

Eligiendo $l$ grande y luego $\delta_*$ pequeño se logra, con $q=(1-\pi)^l+(l+1)\delta_*$,

$$
z(1-q)/2>C(1+l^2)\sqrt q .
$$

Las cotas (ErrQ) y (NegQ) con $F=\{Y\le zH/2\}$ contradicen la media cero. Esto prueba la suficiencia de (UniQ).

Para la versión unilateral basta incluso verificar el cuantil con error $\delta_*/2$ para una mayoría estricta de longitudes en $\{1,\ldots,n-1\}$, para cada $n$ grande y con el mismo signo para todas las longitudes de esa pendiente. En efecto, alguna pareja $i,n-i$ pertenece a esa mayoría por intersección con su reflejo. La suma de los dos incrementos y una unión de probabilidades dan (UniQ), con $2D$ en lugar de $D$.

### 4.2. Centros desconocidos y dos réplicas en una fracción de longitudes

Fijemos $0<\theta\le1$. Sea $S'_n$ una copia independiente de $S_n$ en el mismo equilibrio. Para deducir (Pr) basta que para algún $D<\infty$, cada pendiente y cada diádico $N$ mayor que un umbral uniforme haya al menos $\theta N$ longitudes $n\in[N,2N)$ con

$$
\mathbb{P}\{|S_n-S_n'|>D n^\alpha\}\le \delta_\theta,  \tag{RepQ}
$$

donde $\delta_\theta>0$ se elige suficientemente pequeño sólo según $\theta$ y $\delta_*$. Se puede sustituir (RepQ) por concentración en intervalos de radio $D n^\alpha$ con centros deterministas arbitrarios y la misma probabilidad de error.

En efecto, promediando sobre $S'_n$ se obtiene en cada longitud buena un centro $a_n$ con probabilidad de fallo a lo sumo $2\delta_\theta$. Denotemos por $G$ el conjunto de estas longitudes en $[N,2N)$. Para $N\le m<2N$ consideremos el grafo sobre $0,\ldots,m$ en el que conectamos vecinos y además dos vértices $i,j$ si $(G+i)\cap(G+j)\ne\varnothing$. En un camino mínimo desde cero a $m$, los vértices de índice par tienen traslaciones de $G$ disjuntas, pues de lo contrario existiría un atajo. Como están contenidas en $[N,4N)$, el camino tiene a lo sumo $6/\theta+2$ pasos. Cada incremento entre sus vértices es una diferencia de dos sumas de longitudes buenas con extremo derecho común, o un incremento unitario con algún signo. Los unitarios admiten el mismo control con radio fijo por el primer momento. Por telescopio y unión, hay un centro determinista $b_m$ con

$$
\mathbb{P}\{|S_m-b_m|>C_\theta m^\alpha\}\le C'_\theta\delta_\theta .
$$

La constante del radio puede depender también de $D$ y $\delta_\theta$. La de la probabilidad depende exclusivamente de $\theta$. Se incluyen las longitudes menores aumentando el radio.

Elegimos el error menor que $\min(\delta_*,1/4)$. Aplicando la cota a dos intervalos consecutivos de longitud $m$ y a su unión hay probabilidad positiva de los tres éxitos, de donde $|b_{2m}-2b_m|\le C m^\alpha$. Además $b_{2^j m}/(2^j m)\to r$ al crecer $j$, por la ley de grandes números del equilibrio y $\alpha<1$. Telescopando resulta

$$
|b_m-rm|\le C m^\alpha \sum_{j\ge0}2^{j(\alpha-1)} .
$$

Esto da (UniQ) para ambos signos. En particular sirve la versión de (RepQ) con el error promediado en todas las longitudes de cada corona diádica. Basta tomar error medio menor que $\delta_{1/2}/2$ y aplicar Markov.

## 5. De la presión a las sumas de equilibrio sin pérdidas logarítmicas

Suponemos la condición (CU) en un intervalo abierto de pendientes, con velocidades interiores. Tomamos $2\le p\le3$ y suponemos localmente en ese intervalo

$$
\Delta_a(r)\le C a^p,\qquad 0<a\le a_0.             \tag{Pot}
$$

Las conclusiones son uniformes en cada compacto interior de pendientes. En las pruebas se trabaja en compactos ligeramente mayores, con un margen fijo. Definimos

$$
q=\frac p{p-1},\qquad \beta=2q,\qquad
w_t=t^{1-1/\beta},\qquad
R_t(y)=\min\big\{(y/t^{1/p})^q,y\big\}.
$$

Para $n\ge1$, en el equilibrio de densidad $r$ y con $S_n=h_0-h_n$, vale

$$
\boxed{\displaystyle
\mathbb{P}_r\{|S_n-r n|>z\}\le C
\exp\left\{-d\min\left[
\left(\frac{z}{n^{2/(p+1)}}\right)^{(p+1)/(p-1)},z\right]\right\}
\qquad(z\ge0).}                                 \tag{EspP}
$$

Para $p=3$ se obtiene exactamente (BEu). El caso $p=2$ permite quitar la pérdida logarítmica en la escala de fluctuaciones de (Esp) de [C], bajo la hipótesis uniforme de curvatura.

### 5.1. Amplificación mediante losas independientes

Usamos (Pu) y (PuL) sólo en primera media. Para cada horizonte grande $t$ tomamos $b=\epsilon t^{-1/p}$ y $M=C_0 b^{p-3}$ con $C_0$ grande fijo y después $\epsilon>0$ pequeño. Se cumple (SupPu) por (Pot), $M b^3t\le1$ y $(Mt)^{1/3}\le C t^{1/p}$. Por tanto para $t\ge1$, ampliando constantes para los tiempos acotados,

$$
\mathbb{E} D_t\le C t^{1/p},\qquad D_t=(tv(r)-W_t(r))^+,
\qquad \mathbb{E}(tg(n/t)-H^+(t,n))^+\le C t^{1/p}                       \tag{MedPu}
$$

en la última cota para $n/t$ en compactos interiores del intervalo de velocidades considerado.

Afirmamos que existe $\alpha>0$ uniforme tal que

$$
\mathbb{E} e^{\alpha t^{-1/p}D_t}\le 2,\qquad t\ge1.
\tag{AmpPu}
$$

Al explorar hacia atrás primero en la mitad final y luego desde el punto ganador en la mitad inicial, se tiene $D_t\le D_{t/2}^{(1)}+D_{t/2}^{(2)}$ con dos copias independientes. Esto usa la aditividad del premio lineal y la invariancia espacial de la segunda losa explorada. La misma desigualdad vale al dividir en cualquier número entero de partes iguales.

Para $1\le t\le2$ se usa $W_t(r)\ge0$ y se reduce $\alpha$. Si la afirmación vale a tiempo $t/2$, para $1<l<2^{1/p}$ se tiene $\mathbb{E} e^{l\alpha t^{-1/p}D_t}\le4$. Por Hölder y (MedPu),

$$
\mathbb{E} e^{\alpha t^{-1/p}D_t}
\le e^{\alpha A}+4^{1/l}(C/A)^{1-1/l}.
$$

Se fija primero $A$ grande y después $\alpha$ pequeño. La inducción sobre intervalos diádicos da (AmpPu).

Para $y\le C_1t$ y $R=(y/t^{1/p})^q$ grande, dividimos el intervalo en $m=\lfloor\delta R\rfloor$ partes iguales. Se elige $C_1$ mayor que el supremo de $v(r)$ en el compacto, de forma que para $y>C_1t$ la cola inferior sea nula. Con $\delta>0$ pequeño tenemos $1\le m\le t$ y

$$
\mathbb{P}\{D_t>y\}\le
\exp\{m\log2-\alpha y(m/t)^{1/p}\}\le e^{-dR}.
$$

Se usó $1/p+1/q=1$ y que $\delta^{1/p}$ domina a $\delta$ para $\delta$ pequeño. La cola superior resulta de (Pot), la supermultiplicatividad del momento y Chernoff con parámetro proporcional a $\min\{1,(y/t)^{1/(p-1)}\}$. Obtenemos

$$
\mathbb{P}\{|W_t(r)-tv(r)|>y\}\le C e^{-dR_t(y)}.                 \tag{ColPu}
$$

### 5.2. La cota superior en una ventana

Para cualquier intervalo $F$ de a lo sumo $1+w_t$ sitios, con los mismos relojes en todos los extremos,

$$
\mathbb{P}\left\{\max_{x\in F}(W_t^x(r)-tv(r))>y\right\}
\le C e^{-dR_t(y)}.             \tag{VentP}
$$

En efecto prolongamos desde un ganador de la ventana durante $t$ unidades independientes hacia el entero más próximo al centro de $F$ más $ct$, $c=v'(r)$. La velocidad del puente difiere de $c$ en $O(w_t/t)$ y el costo de forma por (ParPu) es $O(w_t^2/t)=O(t^{1/p})$. Por (MedPu), Markov y la cota exponencial de falta de acceso, el premio del puente con la inclinación $r$ es al menos $tv(r)-C_2t^{1/p}$ con probabilidad condicional $\ge1/2$ para $t$ grande. Por concatenación se aplica (ColPu) en el extremo prefijado a tiempo $2t$ con umbral $y-C_2t^{1/p}$ cuando $y\ge 2C_2 t^{1/p}$. Para $y$ menor se amplía $C$ y para tiempos acotados se usa la unión sobre la ventana.

### 5.3. Comparación de dos horizontes a la escala correcta

Retomamos los perfiles de [C, sección 4]. Desde el perfil $-r'i$ en tiempo $-s$ sea $Y_s^{r'}$ la altura en cero menos la altura en $n$ al tiempo cero. Escribimos $c=v'(r)$ y fijamos $\kappa,K>0$ de modo que

$$
\kappa a^2\le v(r+a)-v(r)-ca\le K a^2
\qquad (|a|\le 2a_*).
$$

Tomamos $0<\theta<1/2$ pequeño y luego un entero $L$ con $L\theta^\beta\ge2$. Para $0<a\le a_*\le1$, $0\le a'\le\theta a$, $s\ge1$, $n\le\kappa a s/4$, se cumple salvo probabilidad $C e^{-d s a^\beta}$,

$$
Y_s^{r-a}\le Y_{Ls}^{r-a'},\qquad
Y_s^{r+a}\ge Y_{Ls}^{r+a'}.                            \tag{OrdP}
$$

Para demostrarlo basta tratar $U=s a^\beta\ge1$. En el horizonte corto, todo óptimo desde cualquiera de los dos extremos con pendiente $r+\sigma a$, $\sigma=\pm1$, tiene desplazamiento $m$ hacia la izquierda tal que

$$
\sigma(m-cs)\ge 3\kappa a s/4
$$

salvo el error indicado. Esto se obtiene comparando su premio anclado con el de la pendiente $r$, aplicando (ColPu) con error $\epsilon s a^2$ para $\epsilon$ pequeño, pues $R_s(s a^2)=s a^\beta$.

En el horizonte largo, con $r'=r+\sigma a'$, todo óptimo desde el extremo $x$ recorre en la losa final de duración $s$ un desplazamiento $m$ con $|m-cs|\le \kappa a s/4$ salvo el mismo orden de error. En efecto, si $A(m)$ es el premio de la losa final, el valor anclado total de ese óptimo es

$$
A(m)+r'm+\widetilde W_{(L-1)s}^{x-m}(r'),
$$

con tilde para la losa anterior. Comparamos el primer término con $W_s^x(r'+\tau\theta a)$, $\tau$ el signo de $m-cs$. Por la parábola en $r$ y (ColPu), salvo el error admitido, para todo $m$,

$$
A(m)+r'm \le s v(r')+(4K\theta^2+\epsilon)s a^2
-\theta a |m-cs|.
$$

Asimismo el premio anclado total es al menos $Ls v(r')-\epsilon s a^2$ por (ColPu). Elegimos $\theta$ y después $\epsilon$ con $4K\theta^2+2\epsilon\le\kappa\theta/8$. Partimos los desplazamientos con $|m-cs|\ge\kappa a s/4$ en coronas

$$
j\kappa a s/4\le |m-cs|<(j+1)\kappa a s/4,\qquad j\ge1 .
$$

En la corona $j$ sería necesaria una excedencia de al menos $j\kappa\theta s a^2/8$ sobre la forma en la losa anterior. Cada corona se cubre con $C(1+s a/w_s)=O(1+U^{1/\beta})$ ventanas de (VentP). Como $R_{(L-1)s}(j\kappa\theta s a^2/8)\ge d jU$, la suma de sus probabilidades sobre todas las coronas es $O(e^{-d' U})$. Esto elimina el costo de sumar sobre filas individuales.

Para el signo positivo el óptimo corto desde $n$ queda a la izquierda del largo desde cero en el corte. Para el signo negativo, el corto desde cero queda a la derecha del largo desde $n$. Los caminos se cruzan y el intercambio de sus colas prueba (OrdP).

### 5.4. Paso al equilibrio

Dado $T\ge Ls$, escribimos $T=L^J s_*$ con $s\le s_*<Ls$, $J\ge1$. Usamos (OrdP) en los tiempos $L^j s_*$ con perturbaciones $\theta^j a$ hasta el penúltimo nivel y cero en el último. Para $s a^\beta\ge1$, como $L\theta^\beta\ge2$, la suma de errores está acotada por $C e^{-d s a^\beta}$. También $L\theta>1$, de modo que se conserva la condición sobre $n$. Así

$$
Y_{s_*}^{r-a}\le Y_T^r\le Y_{s_*}^{r+a}
$$

salvo el error indicado. Para $z\ge1$ elegimos

$$
a=\min(a_*,z/(4n)),\qquad s=C_3\max(n/a,z,1).
$$

Con $C_3$ grande se tiene $n\le\kappa a s/4$ y $na\le z/4$. Usando (ColPu) en los dos extremos de los dos perfiles cortos y $s_*\in[s,Ls)$, queda

$$
\mathbb{P}\{|Y_T^r-rn|>z\}\le
C e^{-d s a^\beta}+C e^{-d R_s(z)}.
$$

Si $s a^\beta<1$ esta fórmula vale trivialmente al ajustar $C$. Para $1\le z\le n$, ambas tasas son al menos una constante por $z^{\beta-1}/n^{\beta-2}$ pues $a\asymp z/n$ y $s\asymp n^2/z$. Para $z\ge n$ son al menos una constante por $z$. Como $\beta-1=(p+1)/(p-1)$, esto da la tasa buscada.

El perfil inicial redondeado con fase uniforme cambia cada diferencia de alturas en a lo sumo dos. Sus leyes de gradientes promediadas en el tiempo convergen al equilibrio de densidad determinista $r$ por [A], pues el contacto bilateral en $r$ fuerza la unicidad del minimizador para $c$. Promediamos la estimación anterior a $n,z$ fijos y hacemos tender el horizonte de promediación a infinito. Se absorbe el desplazamiento de dos unidades en las constantes y se obtiene (EspP).

Para $p=3$ el paso de la cola a (BEu) se comprueba con $X=S_n-rn$ centrada. Si $|\lambda|\sqrt n\le d/4$, la integración de (EspP) da $\mathbb{E}[X^2 e^{|\lambda X|}]\le Cn$ y se usa Taylor. Si $|\lambda|\sqrt n>d/4$ y $|\lambda|\le d/4$, integrar la cola hasta $n$ completando el cuadrado y después usar la parte lineal da $\mathbb{E} e^{\lambda X}\le C(1+|\lambda|\sqrt n)e^{C n\lambda^2}$. El prefactor se absorbe en la exponencial en este segundo rango.

## 6. Una comparación cuantitativa con la apertura de la interfaz

Bajo (CU), las cotas anteriores tienen una consecuencia para los coeficientes incluso sin límite browniano. Para una pendiente interior $\rho$ ponemos

$$
\begin{aligned}
D_*&=\limsup_{\substack{b\downarrow0\\ r\to\rho}}
\frac{\Delta_b(r)}{b^3},&
V_*&=\limsup_{\substack{n\to\infty\\r\to\rho}}
\frac{\operatorname{Var}_{\mu_r}S_n}{n},\\
U_*&=\limsup_{\substack{b\downarrow0\\r\to\rho}}
\frac{u_+(b,r)u_-(b,r)}{b^2}.
\end{aligned}
$$

Se admiten cero e infinito. Con constantes que sólo dependen de las cotas de forma en un compacto interior mayor,

$$
\boxed{ U_*\asymp D_*\asymp V_*^2 .}         \tag{Tres}
$$

Los límites superiores son conjuntos. Así, por ejemplo, si $0<V_*<\infty$ hay aperturas de producto al menos $k V_*^2 b^2$ a lo largo de una sucesión de pendientes y parámetros que se aproxima a $(\rho,0)$. No se asegura que las pendientes de esa sucesión sean exactamente $\rho$.

**Uniformidad asintótica de los puentes.** Precisamos un detalle para poder comparar constantes pequeñas. En (Pu), (PuL) y (TubPu), si el margen es fijo, $M>0$ y $a_0>0$ se permiten fijos arbitrarios para $t$ suficientemente grande según ellos. En ese régimen las constantes de la cota pueden tomarse independientes de $M,a_0$ y del margen. Aquí se presupone (SupPu) en el intervalo considerado. El enunciado equivalente para (Pu) es una cota por una constante universal en el límite superior de la norma dividida por $(Mt)^{1/3}$.

En efecto, si se viola esta afirmación, en la contradicción se pueden elegir tiempos $t$ tan grandes que $1/M,1/a_0$ y el inverso del margen sean a lo sumo $\log t$. En (EscPu) se tiene ahora $t^{1/6}\le C s^{1/6+7/40}(\log t)^{1/3}$ y sigue siendo $s\ge t^{1/3}$. La pérdida en $d_*$ por el factor de margen se acota por una potencia de $\log t$ por $s^{7/800}$ y aún da $d_*\ge s^{-1/40}$. En (VenPu) el parámetro $(Mu)^{-1/3}$ es menor que $a_0$ para $u\ge s^{1/2}/4$. La divergencia $A/(Ms)^{1/3}\to\infty$ continúa siendo suficiente en (FuPu) y (BloPu), y $R_B\gg\sqrt{s}$ pues $B\ge q_0(s/\log t)^{1/3}$ eventualmente. El resto de la contradicción con (RecPu) sólo usa estos controles. En (TubPu), para los parámetros fijos y $t$ grande se aplica la parte de la demostración con $M\le t^{3/5}$, usando sólo el parámetro $(Mu)^{-1/3}$ en las ventanas de tiempos intermedios y (Pu) con margen fijo reducido. Esto da las mismas constantes asintóticas tomando primero $t\to\infty$ para cada ancho relativo fijo.

**De la presión a la varianza.** Si $D_*<\infty$, fijemos cualquier $M>D_*$, $M>0$. En algún entorno y para $0<a\le a_0$ se tiene $\Delta_a\le M a^3$. Por (EspP) con $p=3$, en un entorno menor la familia de cuadrados $|S_n-rn|^2/n$ es uniformemente integrable, con constantes que por ahora pueden depender de $M$ y del entorno. Usaremos esa conclusión sólo al final.

Para $s$ grande, (Pu) y (PuL) se aplican con $b=(Ms)^{-1/3}$. Poniendo $B_s=(Ms)^{1/3}$ y $R_s=\sqrt{sB_s}$, para todo $k\ge1$ fijo la cola inferior de $W_s$ a nivel $y B_s$, $y\ge1$, se acota por $C_k y^{-k}$. La cola superior en una ventana de longitud $R_s$ se acota por $C e^{-d y}$, prolongando por una losa de duración $s$ como en (VentP), y usando el momento a parámetro $1/B_s$. Las constantes son independientes de $M$ por la observación anterior. Los umbrales temporales pueden depender de los parámetros fijos.

Repetimos (OrdP) con $a>0$ pequeño, $L\vartheta^3\ge 2$ y $U=s a^3/\sqrt M\ge1$, tomando $\vartheta$ como el parámetro $\theta$ de esa prueba. Ahora $sa^2/B_s=U^{2/3}$ y $sa/R_s=U^{1/3}$. Por tanto hay $O(1+U^{1/3})$ ventanas por corona y la suma de sus errores es a lo sumo $C(1+U^{1/3})\sum_{j\ge1}e^{-d jU^{2/3}}$. Los errores en los extremos fijos se acotan por $C_k U^{-2k/3}$. La suma sobre los horizontes geométricos queda acotada por $C_k' U^{-2k/3}$. Para $z=x M^{1/4}\sqrt n$, $x\ge1$ fijo, tomamos $a=z/(4n)$ y $s=C_3 n/a$. Entonces $U=C_3 x^2/16$ y $z/B_s$ es comparable con $x^{4/3}$. El encaje y el paso al equilibrio de (EspP) dan

$$
\limsup_{\substack{n\to\infty\\r\to\rho}}
\mu_r\{|S_n-rn|> x M^{1/4}\sqrt n\}\le C_k'' x^{-4k/3}.
$$

Se integra primero en un intervalo acotado de $x$ y se retira el truncamiento mediante la integrabilidad uniforme ya probada para este $M$. Tomando $k=3$ queda $V_*\le C\sqrt M$. Hacemos $M\downarrow D_*$.

**De la varianza a la presión.** Si $V_*<\infty$, en un entorno ya vale (Aj) por Chebyshev con $p=3$, de modo que $D_*<\infty$. Supongamos $D_*>0$ y elijamos $b\downarrow0,r\to\rho$ con $M_b=\Delta_b(r)/b^3\to D_*$. En un entorno fijo y para $a$ pequeño se tiene $\Delta_a\le 2D_* a^3$. Usamos las escalas $t=(M_b b^3)^{-1},H=b^{-1},R=\sqrt{Ht}$ de (Esc), ahora con $M_b$ comparable con $D_*$. Se tiene

$$
R/H^2=1/\sqrt{M_b}.
$$

La demostración de (UniQ) da los mismos $\tau,z,\pi,D_0$ para la excedencia en tubo y las mismas constantes en (NegQ), independientes de $D_*$. En efecto en los puentes puede usarse un múltiplo fijo de $D_*$ apropiado para cada tiempo proporcional a $t$, con $b_*$ suficientemente pequeño, pues la cota cúbica vale hasta cero. La uniformidad asintótica recién verificada es suficiente, ya que primero se fijan todos los tiempos y radios relativos y luego se toma el límite en la sucesión. En (Sal) el costo logarítmico a parámetro $2b$ está acotado por $C(A+1)D_*/M_b$.

Fijamos el número $l$ de tubos de (UniQ). Para cada $0\le k\le C_l R$, en el límite superior de la sucesión,

$$
\mu_r\{|S_k-rk|> zH/4\}
\ \le\ C_l'\, V_*/\sqrt{D_*}
\quad\text{en el sentido de límite superior uniforme}.
$$

En efecto se aplica Chebyshev en los $k$ que divergen y para los acotados basta el primer momento. El origen elegido por el tubo exitoso depende sólo de los relojes. Por tanto el mismo argumento que en (ErrQ) y (NegQ) contradice la media cero si $V_*/\sqrt{D_*}$ es suficientemente pequeño. Esto prueba $D_*\le C V_*^2$.

**Comparación con las pendientes.** Por convergencia convexa y (CU) las velocidades $c_b(r)$ permanecen interiores y convergen a $v'(r)$ uniformemente en un entorno menor. Los $u_\pm$ tienden a cero uniformemente allí por (Pend) de [E] y la convergencia uniforme de $\partial_1P(b,r)$ a $v(r)$, que se sigue de la cota cuadrática por secantes. Así (CorrP) de [E] da

$$
\frac{\Delta_b(r)}b\le \partial_1P(b,r)-v(r)
\asymp u_+(b,r)u_-(b,r),\qquad
\partial_1P(b,r)-v(r)\le\frac{\Delta_{2b}(r)}b.
$$

Al dividir por $b^2$ se concluye (Tres).

## 7. La implicación puntual bajo curvatura sólo en la pendiente elegida

El resultado de esta sección prescinde de la curvatura uniforme. Supongamos el contacto (Q) en $\rho$ con $c\in(0,1)$. Con $2\le p\le3$, $q=p/(p-1)$ y $\beta=2q$, pedimos para $r$ cercano a $\rho$ y $a>0$ pequeño

$$
\Delta_a(r)\le C\left(a^p+a^2|r-\rho|^{4-\beta}\right).
\tag{PotL}
$$

Para $p=2$ la potencia cero vale uno y la hipótesis es automática por [B]. Para $p=3$ es (ULoc) de [E].

**Resultado.** Bajo esas hipótesis vale (EspP) en $r=\rho$. En particular (ULoc) y (Q) implican (BE) en esa sola pendiente. Para $p=2$ se quita el factor logarítmico de la cota de momentos de [C, sección 4] bajo las mismas hipótesis de esa sección.

La dificultad es que para las pendientes auxiliares próximas a $\rho$ no disponemos de una parábola con vértice en la pendiente auxiliar. La resolvemos tomando límites de las formas reescaladas. Para la cota inferior de la semilla bastará mezclar dos velocidades regulares de la forma límite.

### 7.1. El puente central y la escala de una posible violación

Hay un $\delta>0$ pequeño fijo y una constante $C$ tales que si $t\ge1$, $|n-ct|\le\delta\sqrt{Bt}$, $B\ge t^{1/p}$ y $n/t$ está en un compacto interior prefijado alrededor de $c$, se tiene

$$
\mathbb{P}\{D(t,n)>B\}\le C(t^{1/p}/B)^{12},\qquad
D(t,n)=\big(tv(\rho)-\rho n-H^+(t,n)\big)^+ .                   \tag{PuC}
$$

Aquí y en adelante podemos reducir el compacto alrededor de $c$. Usamos $H^+=0$ al faltar acceso. La cota de forma

$$
0\le v(\rho)-\rho x-g(x)\le C_0(x-c)^2
$$

se sigue de la parábola inferior de (Q) y la dualidad, pues para $x$ cercano a $c$ el minimizador está cerca de $\rho$. Fijamos $\delta$ con $C_0\delta^2<1/4$ y otras restricciones de pequeñez dadas más abajo.

Para precisar la inducción probamos primero que para algún $A\ge1$ se tiene

$$
\mathbb{P}\{D(t,n)>y A t^{1/p}\}\le y^{-12}\quad(y\ge1),\qquad
|n-ct|\le\delta\sqrt{A t^{1+1/p}} .            \tag{IndC}
$$

Se entiende aquí la condición sobre el compacto. Si esto falla para todo $A$, hacemos $A\to\infty$ y elegimos $t,n,y$ de fallo con $t$ menor que $10/9$ del ínfimo de los tiempos de fallo para ese $A$. Por tanto (IndC) vale en todas las duraciones hasta $9t/10$. Escribimos

$$
B=A t^{1/p},\qquad R=\sqrt{Bt}.
$$

Se tiene $t\to\infty$ y $y B\le C\sqrt{t\log(e+t)}\le t^{3/5}$ eventualmente. En efecto $D\le C t$, luego $y\le Ct$, y por (Pto) de [C] la probabilidad de fallo está acotada por $C(1+t)^C e^{-d(yB)^2/t}$ al descontar el costo de forma. Para $yB$ mayor que una fracción fija de $t$ basta aplicar (Pto) a esa fracción. La misma deducción vale con $H^+$.

### 7.2. Ventanas y tubos para una forma límite

Trabajamos con una escala $B_*$ entre $B$ y $yB$, y ponemos

$$
h=\sqrt{B_*/t},\qquad R_*=th,\qquad
U=t h^\beta=(B_*/t^{1/p})^q\longrightarrow\infty.
$$

Sólo se usa de (IndC) en esta subsección que los déficits de los puentes de duración $w<t/2$ y desviación espacial a lo sumo $\delta\sqrt{A w^{1+1/p}}$ tienen un cuantil de orden $A w^{1/p}$. En las aplicaciones a $B_*=yB$ cuando $y$ diverge se requiere dividir la ventana en más tramos, como se detalla a continuación.

Para $t^{1/2}/4\le w\le t$, $w(r-\rho)^2\le C_1B_*$, $r$ en el entorno de (PotL), una ventana $F$ de longitud $R_*$ y $z\ge\xi>0$ fijo como umbral inferior, se tiene

$$
\mathbb{P}\{\max_{x\in F}(W_w^x(r)-wv(r))> z B_*\}
\le C_\xi \left(1+\sqrt{B_*/B}\,(t/w)^{1-1/\beta}\right)
e^{-d_\xi z U}.             \tag{VenC}
$$

En efecto partimos $F$ en intervalos de longitud $\alpha\sqrt{A w^{1+1/p}}$. Prolongamos desde un ganador de cada uno por tiempo $\epsilon w$ a un sitio prefijado, el entero más próximo al centro más $c\epsilon w$. Con $\epsilon<1/2$ pequeño y luego $\alpha$ pequeño, (IndC) con $y=2$ y el control de acceso garantizan con probabilidad condicional al menos $1/2$ un premio centrado en $\rho$ de al menos $-2 A(\epsilon w)^{1/p}$. La desviación del desplazamiento respecto de $c\epsilon w$ es a lo sumo $\alpha\sqrt{A w^{1+1/p}}+1$, que es admisible y es $o(w)$ pues $A\le C t^{1/2-1/p}\sqrt{\log(e+t)}$. Al pasar al centrado en $r$, el costo extra está acotado por

$$
C\epsilon w(r-\rho)^2+
|r-\rho|(\alpha\sqrt{A w^{1+1/p}}+1)\le C'(\epsilon+\alpha)B_*+o(B_*).
$$

El costo total se hace menor que $\xi B_*/2$. En el extremo prolongado usamos Chernoff con $a=\gamma h^{\beta-2}$ y (PotL). El costo logarítmico es $O((\gamma^p+\gamma^2)U)$ porque $(\beta-2)p=\beta$, $2(\beta-2)+4-\beta=\beta$ y $w(r-\rho)^2\le C_1t h^2$. En particular $w|r-\rho|^{4-\beta}\le C t h^{4-\beta}(w/t)^{(\beta-2)/2}$. Como $a B_*=\gamma U$, basta elegir $\gamma$ pequeño. La suma sobre intervalos da (VenC).

Por convexidad y (Q) podemos tomar una subsucesión con convergencia localmente uniforme

$$
f_t(\alpha)=\frac{v(\rho+\alpha h)-v(\rho)-c\alpha h}{h^2}
\longrightarrow f(\alpha),\qquad
\kappa\alpha^2\le f(\alpha)\le K\alpha^2.
$$

Fijamos un punto de diferenciabilidad $\alpha$ de $f$, escribimos $l=f'(\alpha)$, $r=\rho+\alpha h$, $c_*=c+l h$. En particular se admite $\alpha=l=0$. Para cada $a_*>0$ y $\zeta>0$ fijos hay $\xi>0$ tal que en una losa de duración $S\in[a_* t,t]$, salvo probabilidad $C e^{-dU}$, toda trayectoria que termine a distancia a lo sumo $\zeta R_*/4$ de una recta dada de velocidad $c_*$ y tenga premio inclinado por $r$ al menos $Sv(r)-\xi B_*$ queda en su tubo de radio $\zeta R_*$.

Damos los detalles que cambian respecto de (FuPu). En nivel diádico $j$ se toma $w=S2^{-j}$ y

$$
d_j=\zeta_0 R_* 2^{-j/4},\qquad a_j=\lambda h 2^{j/3},
$$

hasta el primer $w\le t^{1/2}$. Elegimos $\zeta_0$ con $\sum d_j\le\zeta R_*/8$. Hasta ese nivel $a_j=o(1)$ por $B_*\le t^{3/5}$. Para $\lambda>0$ pequeño fijo y $t$ grande se tiene

$$
w\big[v(r\pm a_j)-v(r)\mp c_*a_j\big]\le a_j d_j/16,
\qquad a_j d_j=\lambda\zeta_0 B_* 2^{j/12}.                    \tag{TanC}
$$

En efecto, para $j$ grande la convexidad y (Q) dan un costo $C w a_j(h+a_j)$, cuyo cociente por $a_j d_j$ está acotado por $C\zeta_0^{-1}(2^{-3j/4}+\lambda 2^{-5j/12})$. Para los niveles restantes primero se elige $\lambda$ usando diferenciabilidad de $f$ en $\alpha$ y después se aplica la convergencia de $f_t$ en esos puntos fijos.

El primer nivel de fallo deja una celda con incremento centrado $e$ de módulo mayor que $d_j$ y extremo derecho a distancia $O(R_*)$ de la recta, como en (FuPu). Si no hay fallo, la monotonía espacial entre los últimos nodos permite un error adicional $O(t^{1/2})=o(R_*)$. En las tres losas, anterior, central y posterior, usamos los máximos libres a pendientes $r,r\pm a_j,r$, respectivamente, con (TanC) y la penalización $-a_j|e|$ en la central. En cada máximo de duración positiva $w'\ge w$ se cumple $w'(\text{pendiente}-\rho)^2\le C B_*$. Se aplica (VenC) con umbral $a_j d_j/16$ en ventanas de longitud $R_*$ para los extremos derechos de esas losas. En la primera losa el sitio de corte puede estar fuera de la ventana de radio $C R_*$ alrededor de la recta. Admitimos entonces un exceso adicional de $a_j/4$ por unidad de distancia a la ventana, en total a lo sumo $a_j|e|/4$ si $C$ es grande. Sumamos ventanas sucesivas, con incremento de exponente al menos $d' U$ por ventana ya que $a_jR_*\ge\lambda B_*$. La suma total de probabilidades se acota por

$$
C\sum_{j\ge0}2^{2j}(1+\sqrt{B_*/B})\exp\{-d 2^{j/12} U\}
\le C'e^{-d'U}.
$$

En el evento bueno el premio centrado queda por debajo de $-a_jd_j/4$ ante cualquier fallo. Esto da la afirmación tomando $\xi<\lambda\zeta_0/4$.

**Existencia en un tubo arbitrariamente estrecho.** Para cada $\zeta,\xi'>0$ fijos, con probabilidad al menos $1/5$ para $t$ grande hay en ese tubo una trayectoria con premio centrado en $r$ de al menos $-\xi' B_*$. Reducimos $\xi'$ por debajo del umbral de confinamiento. En (BloPu) tomamos bloques de longitud $N=\lceil\zeta R_*/16\rceil$, desplazamiento $n_S=\lfloor c_* S\rfloor$ y parámetro $D/B_*$ con $D>0$ fijo grande. Se traslada el bloque final de forma que quede a distancia menor que $\zeta R_*/4$ del centro del tubo. Para $|j|\ge2$ cambiamos la pendiente a $r-\operatorname{sgn}(j)\tau h$ con $\tau>0$ pequeño fijo. Como en los niveles fijos de (TanC), la diferenciabilidad de $f$ permite que el costo de centrado de forma sea a lo sumo $\tau\zeta B_*/64$. La desviación de desplazamiento de cada candidato respecto a $c_*S$ tiene signo opuesto al de $j$ y módulo al menos $(|j|-1)N-1$. Por tanto

$$
\mathbb{E} Z_j\le 2 e^{-D\tau\zeta(|j|-1)/32}
\quad (|j|\ge2)
$$

para $t$ grande. Aquí se usa que para cualquiera de las tres pendientes, el momento del máximo libre centrado sobre el bloque final a parámetro $D/B_*$ tiene límite superior a lo sumo uno, por integración de (VenC) desde cualquier nivel positivo fijo en unidades de $B_*$. La misma cota vale con $2D$.

Tomamos $D$ tan grande que la suma exterior sea menor que $1/8$ y $3e^{-D\xi'}<1/8$. Para los tres bloques restantes, en el evento de ausencia de candidatos con premio centrado al menos $-\xi'B_*$ el peso total es a lo sumo $3 e^{-D\xi'}$. En el complemento se acota por tres veces el máximo libre exponenciado. La esperanza de la parte por encima de uno de este último peso tiende a cero por (VenC). Así (BloPu) da probabilidad al menos $1/4-o(1)$ de existencia. Aplicando el confinamiento se obtiene la cota anunciada. El evento de existencia restringida sólo usa los relojes del tubo.

### 7.3. Los dos regímenes en la prueba del puente central

**Nivel $y$ acotado.** Supongamos que $y$ permanece acotado en una subsucesión y tomemos $B_*=B$. Elegimos puntos de diferenciabilidad $\alpha_\pm$ de $f$ con $a\delta<\pm\alpha_\pm<2a\delta$, donde $a$ es grande fijo según $\kappa$. Entonces

$$
4\delta\le\pm l_\pm\le C\delta,\qquad
l_\pm=f'(\alpha_\pm),
$$

por las dos parábolas y la convexidad, comparando con cero y con $2\alpha_\pm$. Reservamos tres losas de duración $\epsilon t$ cada una, al principio, al final y entre dos losas principales. En éstas elegimos duraciones $S_+,S_-$ de suma $(1-3\epsilon)t$ tales que

$$
h(l_+S_++l_- S_-)=n-ct .
$$

Pueden tomarse ambas proporciones de tiempo acotadas inferiormente por una constante positiva, uniforme para $\epsilon<1/12$, pues $|n-ct|\le\delta t h$. La poligonal de estas dos velocidades $c+l_\pm h$ y de velocidad $c$ en las tres losas reservadas conecta exactamente los extremos.

En cada losa principal pedimos un trayecto de los de la subsección anterior en un tubo contenido en la ventana de radio $\eta R$ alrededor de la poligonal. Para todo $\eta>0$ fijo y todo déficit fijo $\xi'B$ en el centrado en $\rho+\alpha_\pm h$, la probabilidad de éxito tiende a uno. En efecto, caben tantos tubos paralelos independientes como se quiera eligiendo $\zeta$ suficientemente pequeño. En el centrado en $\rho$ se pierde a lo sumo

$$
|\alpha_\pm| h (|l_\pm| S_\pm h+2\eta R)
\le C(\delta^2+\delta\eta)B,
$$

usando la cota inferior por la tangente. Dejamos $\delta$ pequeño según las constantes de (Q), elegimos $\eta\le\delta$ y $\xi'$ pequeño, para que el costo total de las dos losas sea menor que $B/3$.

Elegidos los dos trayectos sólo según sus losas, los tres puentes tienen desviación a lo sumo $2\eta R$ respecto de $c\epsilon t$. Tomamos $\eta$ tan pequeño según $\epsilon,\delta$ que entren en (IndC). Así, salvo falta de acceso de probabilidad exponencialmente pequeña y una probabilidad adicional a lo sumo $3(6\epsilon^{1/p})^{12}$, cuestan a lo sumo $B/6$ cada uno. Haciendo $\epsilon\downarrow0$ tras el límite superior se contradice el fallo de (IndC), pues $y$ era acotado.

**Nivel $y$ divergente.** Ahora $B_*=yB$, $R_*=\sqrt y R$. Reservamos al principio y al final sendas losas de duración $\epsilon t$, con $\epsilon=1/10$. En la losa central de duración $S=(1-2\epsilon)t$ tomamos dos tubos de radio $\zeta R_*$, velocidad $c$, disjuntos y dentro de la ventana de radio $\eta R_*$ alrededor de la recta de velocidad $c$ desde el origen. Se elige primero $\eta$ pequeño y después $\zeta$. En cada tubo pedimos un trayecto desde el entero más próximo a su centro inicial con desplazamiento $\lfloor c S\rfloor$ y premio centrado en $\rho$ al menos $-\xi B_*$, donde $\xi<1/4$ es menor que el umbral de confinamiento para $\alpha=0$.

Como $S=4t/5$, aquí se dispone de (IndC). Por (IndC), la cota de falta de acceso y el confinamiento obtenido antes, la probabilidad de fallo de cada tubo es a lo sumo

$$
C_\xi y^{-12}+C e^{-d t}+C e^{-d U}.
$$

Se tiene $U=(Ay)^q$ y los dos eventos de existencia en tubos son independientes, luego el fallo simultáneo tiene probabilidad $o(y^{-12})$.

En cada una de las dos losas de conexión el desplazamiento requerido difiere de $c\epsilon t$ en a lo sumo $2\eta\sqrt y R$ para $t$ grande, pues $|n-ct|\le\delta R$. Dividimos esa losa en $m=\lceil\gamma y^q\rceil$ partes iguales de duración $u=\epsilon t/m$, con desplazamientos enteros que sumen el requerido y difieran de su promedio en a lo sumo uno. Elegimos $\gamma>0$ pequeño y después $\eta$ pequeño. Los desplazamientos cumplen

$$
2\eta\sqrt y\,R/m+1\le \delta\sqrt{A u^{1+1/p}},
$$

pues $m^{1-1/\beta}\sqrt y/m\le\gamma^{-1/\beta}$ y $q/\beta=1/2$. Además $m=O(t^{2/5})$, $u\ge c_1 t^{3/5}$ y $A u^{1/p-1}=o(1)$ por las cotas sobre $yB$. Por tanto las velocidades son interiores y la probabilidad de alguna falta de acceso es $o(y^{-12})$.

Los déficits de las partes medidos en unidades $A u^{1/p}$ son independientes dado el trayecto central, con colas acotadas por $x^{-12}$ para $x\ge1$. Salvo probabilidad $o(y^{-12})$ su suma es a lo sumo $C m$. En efecto, truncamos a nivel $m^{9/10}$, con error $O(m^{1-108/10})=o(y^{-12})$ ya que $q\ge3/2$. Las variables truncadas tienen primeros y segundos momentos acotados y la cota exponencial de Bernstein para la suma da un error $O(e^{-d m^{1/10}})$. El costo del puente es entonces a lo sumo

$$
C m A u^{1/p}=C\epsilon^{1/p}m^{1/q} B\le y B/4
$$

al fijar $\gamma$ pequeño. Los dos puentes y el trayecto central contradicen el fallo de (IndC).

Esto prueba (IndC). Para deducir (PuC) en desplazamientos mayores que la ventana de (IndC) hace falta precisar el margen espacial. Podemos reducir $\delta$ en (PuC). Sea $B'=y A t^{1/p}$ con $y$ grande, $|n-ct|\le\delta'\sqrt{B't}$ y $\delta'$ pequeña. Si $B'>t^{3/5}$ se aplica directamente (Pto) y la cota de forma. En caso contrario repetimos la subdivisión anterior con $\epsilon=1$, tomando $\delta'$ suficientemente pequeña para entrar en (IndC) en cada parte. Para $y$ acotado basta aumentar la constante. Esto completa (PuC).

### 7.4. Amplificación en pendientes desplazadas

La cota centrada

$$
\mathbb{P}\{|W_t(\rho)-tv(\rho)|>z\}\le C e^{-dR_t(z)}
\tag{CenC}
$$

se sigue de (IndC) con $n=\lfloor ct\rfloor$, integración para (MedPu) en $\rho$ y la demostración de (AmpPu) y (ColPu). Además, si $m$ es el desplazamiento de un ganador de $W_t(\rho)$,

$$
\mathbb{P}\{|m-ct|>D t h\}\le C e^{-d t h^\beta}
\qquad (t h^\beta\ge1,\ 0<h\le h_0) .                      \tag{PosC}
$$

En efecto comparamos con $W_t(\rho\pm h)$ usando (CenC) a nivel $t h^2$ y (PotL) con $a=\gamma h^{\beta-2}$ para las dos colas superiores. Se fija $D$ grande.

Para todo $C_1,\xi>0$ fijos se tiene

$$
\lim_{L\to\infty}\
\sup_{\substack{t h^\beta\ge L,\,0<h\le h_0\\ |r-\rho|\le C_1 h}}
\mathbb{P}\{W_t(r)-tv(r)<-\xi t h^2\}=0.                         \tag{CuaC}
$$

Aquí $h_0$ es suficientemente pequeño según el entorno y $C_1$. En efecto, tomemos una sucesión con $t h^\beta\to\infty$. Si $B_*=th^2>t^{3/5}$ se usa (Gauss) de [C]. Para el resto aplicamos el argumento de (VenC) y de los tubos con $B=A t^{1/p}$ para $A$ ya fijo en (IndC). Ahora $U=(B_*/t^{1/p})^q\to\infty$ y se cumplen las mismas estimaciones, pues sólo se requería (IndC) a tiempos menores. Extraemos subsucesión con $f_t\to f$ y $(r-\rho)/h\to\alpha_0$. Si $\alpha_0$ no es de diferenciabilidad elegimos un punto regular $\alpha$ tan próximo como queramos. En ambos casos $|l|=|f'(\alpha)|\le C$ uniformemente en la elección cercana.

Usamos una losa inicial de duración $(1-\epsilon)t$ a pendiente $\rho+\alpha h$ con tubos de velocidad $c+l h$ cuyos extremos finales estén a distancia $\le\eta R_*$ del sitio nominal, situado $c\epsilon t$ antes de la punta prescrita. El origen es libre. Por la amplificación en tubos independientes, con probabilidad tendiente a uno se consigue un premio de déficit $\le\xi B_*/4$ en dicha pendiente. Al volver a $r$ el costo es a lo sumo $C(|\alpha-\alpha_0|+o(1))B_*$ por el control del desplazamiento dentro del tubo y la equicontinuidad Lipschitz de $f_t$ en compactos. Lo hacemos menor que $\xi B_*/4$. Para la última losa usamos (PuC) con umbral $\xi B_*/4$ y $\eta$ suficientemente pequeño según $\epsilon,\xi$. El error tiende a cero. El costo de pasar de $\rho$ a $r$ allí es $O((\epsilon+\eta)B_*)$, menor que $\xi B_*/4$ fijando primero $\epsilon$ pequeño y luego $\eta$ pequeño. Esto demuestra (CuaC) por subsucesiones.

Para amplificar, por (CenC), (PosC) y la desigualdad

$$
(t v(r)-W_t(r))^+\le (t v(\rho)-W_t(\rho))^+
+C h |m-ct|+C t h^2,
$$

la variable $V=(t v(r)-W_t(r))^+/(t h^2)$ tiene cola exponencial uniforme cuando $th^\beta\ge1$. En detalle, para acotar el término de desplazamiento a nivel $z$ grande usamos (PosC) con $h$ reemplazado por una constante por $zh$ mientras ese valor esté permitido. Fuera de ese rango, hasta $zh$ de orden uno usamos (PosC) con el umbral fijo máximo, y para $zh$ grande el cono de Poisson. La primera cota (CenC) se aplica directamente. Por tanto para algún $\lambda>0$ fijo, $\mathbb{E} e^{\lambda V}\to1$ uniformemente cuando $t h^\beta\to\infty$, por (CuaC) e integrabilidad uniforme. Dado $\xi>0$ elegimos $L$ con $\mathbb{E} e^{\lambda V}\le e^{\lambda\xi/2}$ para $t h^\beta\ge L$. Dividimos el tiempo en $\lfloor t h^\beta/L\rfloor$ partes iguales cuando $t h^\beta\ge 2L$ y concatenamos ganadores libres independientes como en (AmpPu). Por Chernoff y (PotL) para la cola superior obtenemos

$$
\mathbb{P}\{|W_t(r)-tv(r)|>\xi t h^2\}\le C_\xi e^{-d_\xi t h^\beta},
\qquad |r-\rho|\le C_1 h.                     \tag{DosC}
$$

La cola superior de (DosC) se conserva al tomar el máximo sobre una ventana de longitud $1+th$ de extremos finales. Se subdivide en intervalos de longitud $\eta th$ y se prolonga al ganador de cada uno en una losa adicional de duración $\epsilon t$ con desplazamiento a distancia $\le\eta th+1$ de $c\epsilon t$. Exactamente como en (CuaC), por (PuC) si $th^\beta$ es grande se consigue con probabilidad al menos $1/2$ un costo total menor que $\xi th^2/2$. Se aplica (PotL) en el extremo prolongado. Para niveles $j\xi th^2$, $j\ge1$, el mismo argumento usa el mismo puente y da error $C_\xi e^{-d_\xi j t h^\beta}$ cuando $th^\beta$ es grande.

Finalmente en la demostración de (OrdP) en $r=\rho$ se usan (DosC) y su versión en ventanas con $h=a$. La cota de (Q) en $\rho$ basta para el costo $4K\theta^2 s a^2$ de esa comparación. En cada corona se necesita un número acotado de ventanas de longitud $1+(L-1)sa$. El caso $s a^\beta$ acotado se cubre por la cota trivial. En el último paso del encaje, si $a=\min(a_*,z/(4n))$ y $s=C_3\max(n/a,z,1)$, se tiene $z\asymp sa^2$ y se aplica (DosC) a los perfiles cortos. El paso al equilibrio no cambia. Esto demuestra (EspP) bajo (PotL) en la única pendiente especificada.

### 7.5. Una versión más débil de la hipótesis local

El mismo resultado vale si se sustituye (PotL) por la condición siguiente. Para todo $\epsilon>0$ existen $C_\epsilon$ y un entorno de $(0,\rho)$ en el cual

$$
\Delta_a(r)\le C_\epsilon a^p+\epsilon a(r-\rho)^2,
\qquad a>0.                            \tag{PotE}
$$

En efecto en (VenC) el costo logarítmico pasa a ser $O((C_\epsilon\gamma^p+\epsilon\gamma)U)$. Se elige primero $\epsilon$ según el umbral inferior $\xi$ y después $\gamma$ pequeño. En las aplicaciones de (VenC) todas las pendientes convergen a $\rho$. Para entender su enunciado general se restringe el entorno de pendientes según $\xi$ y $C_1$. En (PosC) y (DosC) se hace la misma elección para las cotas superiores y se reduce $h_0$ si hace falta. En (CuaC) sólo se trabaja con $h\to0$ cuando no se aplica directamente (Gauss). En la comparación final se reduce $a_*$ según las constantes ya fijas.

La condición (PotL) implica (PotE) por la desigualdad de Young, o separando $|r-\rho|$ según supere o no un múltiplo grande de $a^{(p-1)/2}$. Una forma equivalente de (PotE) es

$$
\lim_{\gamma\downarrow0}\limsup_{h\downarrow0}
\sup_{|r-\rho|\le h}
\frac{\Delta_{\gamma h^{\beta-2}}(r)}{\gamma h^\beta}=0.   \tag{ConoP}
$$

En efecto (PotE) acota el límite superior por $C_\epsilon\gamma^{p-1}+\epsilon$. Recíprocamente, dado $\epsilon$ fijamos $\gamma$ con el límite superior menor que $\epsilon$ y aplicamos la estimación con $h=\max(|r-\rho|,(a/\gamma)^{1/(\beta-2)})$. Por convexidad a pendiente fija, $\Delta_a(r)/a$ no decrece al aumentar $a$. Así $\Delta_a(r)\le\epsilon a h^2$, que da (PotE) al expandir el máximo.

## 8. Hipótesis dependientes de la pendiente y puntos de densidad

Hay una versión casi en todas partes que evita imponer uniformidad en (UniQ). Mantenemos (CU) y $2\le p\le3$. Fijemos un conjunto medible $E$ de pendientes de un compacto interior en el que se verifica (UniQ) con constantes comunes. Para cada punto de densidad $\rho$ de $E$ y cada $\epsilon>0$ existe $C_{\rho,\epsilon}$ tal que en un entorno de $\rho$

$$
\boxed{\displaystyle
\Delta_a(x)\le C_{\rho,\epsilon}a^p
+\epsilon a(x-\rho)^2 .}           \tag{Den}
$$

En particular, si (Aj) se verifica sólo punto a punto para casi toda pendiente, se obtiene $\Delta_a(\rho)=O_\rho(a^p)$ para casi toda pendiente y también (Den). Basta descomponer en conjuntos con $D$ entero fijo en (UniQ) y aplicar el teorema de densidad de Lebesgue. Estos conjuntos son medibles por la continuidad de las leyes de cada $S_n$ en la pendiente, que se sigue del acoplamiento ordenado con discrepancia media $n|r-r'|$. El resultado se aplica también a la versión por réplicas con una fracción fija de longitudes.

### 8.1. Puentes con un resto cuadrático pequeño

Precisamos una extensión de (Pu). En un intervalo fijo interior, con $r_0$ en un compacto de su interior y $c_0=v'(r_0)$, sustituyamos (SupPu) por

$$
\Delta_a(x)\le M a^3+\varepsilon a(x-r_0)^2
\qquad(b\le a\le a_0) .                    \tag{SupR}
$$

Para $\varepsilon$ suficientemente pequeño, (Pu) vale con lado derecho

$$
C_p(Mt)^{1/3}+C_p t(n/t-c_0)^2                         \tag{PuR}
$$

en un compacto interior fijo de velocidades que contiene las $c_0$. En (PuL) y (TubPu) a pendiente $r_0$ no hay cambio. Las constantes para estas aplicaciones son uniformes cuando $\varepsilon\downarrow0$.

Detallamos las modificaciones. En caso de fallo elegimos $\varepsilon\to0$ en la sucesión de contradicción. Para el momento pedido hacemos primero la prueba de norma débil con $p_0>p$. En la selección del máximo reemplazamos el numerador $N(s,m)$ por

$$
\big(N(s,m)-s(m/s-c_0)^2\big)^+.
$$

Mantenemos $A=N(s,m)$ en la escala elegida. Así $s(c-c_0)^2\le A$ y (EscPu) sigue vigente. El lado derecho de (MenPu) se reemplaza por

$$
C A(u/s)^{1/6}+2u(l/u-c)^2 ,
$$

absorbiendo $2u(c-c_0)^2$. Al integrar la cota débil final se obtiene (PuR).

En (VenPu) sólo usamos $|r'-r|\le C\sqrt{q K_*}\,u^{-1/3}$ para la losa a controlar, o $r'=r$. Esto incluye las aplicaciones con $S\in[s/2,s]$ y el cambio de pendiente en (BloPu). El costo adicional en el puente de tiempo $\beta u$ es a lo sumo

$$
C\beta q K_* u^{1/3}+C(\alpha L_u+1)^2/(\beta u).
$$

Se absorbe como antes eligiendo primero $\beta$ y después $\alpha$. El costo nuevo en el logaritmo del momento de la trayectoria prolongada es a lo sumo

$$
C\varepsilon (Mu)^{-1/3}
\big(Au/s+qK_* u^{1/3}\big)=o\big(B/(Mu)^{1/3}\big)
$$

uniformemente para $q\ge q_0>0$. Se reduce la constante del exponente de (VenPu). En (ConPu) el nuevo término del puente es a lo sumo $C\zeta^2 y A/\epsilon$ con $\epsilon$ la fracción de tiempo allí utilizada. Basta reducir $\zeta_0$. Para los dos tubos del caso $y\to\infty$ el desplazamiento sólo tiene error de redondeo. Esto conserva ambas contradicciones. Para (TubPu) se hacen los mismos ajustes al usar (PuR) en los tiempos intermedios, con $c=c_0$. El costo nuevo de los momentos es $O(\varepsilon B/(Mu)^{1/3})$ y sólo se requieren umbrales $z\ge1$. Se elige $\varepsilon$ pequeño fijo. Esto prueba la extensión.

### 8.2. Selección de pendientes próximas al conjunto

Si falla (Den), para una sucesión $\epsilon_j\downarrow0$ maximizamos, en un intervalo compacto fijo alrededor de $\rho$ y con $a\in[\beta_j,a_0]$,

$$
\frac{\Delta_a(x)-\epsilon_j a(x-\rho)^2}{a^p}.
$$

Para cada $j$ el máximo puede hacerse arbitrariamente grande tomando $\beta_j$ pequeño, por el fallo para algún $\epsilon>0$ fijo y $\epsilon_j<\epsilon$. En el par ganador $b,r$ conservamos $m,M,t,H,R$ de (Esc), de modo que $m\to\infty$. Se tiene

$$
|r-\rho|\le \epsilon_j^{-1/2} R/t,\qquad
R/t=\sqrt M b\le C\sqrt b.
$$

Como $\rho$ es punto de densidad, para cada $j$ podemos exigir que haya $r_*\in E$ con $|r_*-r|\le j^{-1}R/t$. En efecto la longitud del complemento de $E$ en el radio $2\epsilon_j^{-1/2}R/t$ es $o_j(R/t)$ al hacer $b\to0$ para $j$ fijo. Elegimos $\beta_j$ tras fijar $j$, usando que el parámetro ganador tiende a cero al divergir el máximo.

Para $a\ge b$ la maximalidad da

$$
\Delta_a(x)\le m a^p+\epsilon_j a(x-\rho)^2
\le 3M a^3+2\epsilon_j a(x-r)^2 .
$$

Para $a<b$ usamos convexidad como en (Esc), aumentando por un factor fijo el coeficiente de $M$ en cada horizonte múltiplo fijo de $t$. Por (SupR) con $r_0=r$ son válidos los puentes y tubos requeridos en la prueba de (UniQ). En las prolongaciones a pendiente desplazada $r\pm R/t$ el costo extra de (PuR) a tiempo $t$ es $O(H)$. En la prolongación a pendiente $r$ durante $\varepsilon t$ para una subventana de longitud $\varepsilon^{2/3}R$ es $O(\varepsilon^{1/3}H)$. El momento de (Sal) sigue acotado por $C e^{CA}$ pues $bt(R/t)^2=1$. Así se obtienen las mismas excedencias con constantes uniformes, eligiendo desde el principio $\delta_*$ suficientemente pequeño para estas constantes.

Finalmente en (ErrQ) y (NegQ) usamos el equilibrio y el centrado a $r_*$ con las mismas anclas en torno a $c=v'(r)$. Para cada trayectoria elegida de desplazamiento $d=cs+O_l(R)$ el cambio de centrado y pendiente es a lo sumo

$$
|(r_*-r)d-s(v(r_*)-v(r))|
\le C_l R|r_*-r|+Cs |r_*-r|^2=o(H).
$$

La misma cota sirve para el puente directo y (PuR) añade a lo sumo $O((1+l^2)H)$. La media de la corriente reanclada sigue siendo cero. Se obtiene la contradicción anterior reduciendo el umbral positivo por un factor fijo. Esto prueba (Den). En este argumento es importante que la distancia a una pendiente buena sea $o(R/t)$. La mera validez del cuantil en una única pendiente aislada no asegura esa propiedad.

### 8.3. Consecuencias de un límite espacial sin uniformidad

Supongamos (Q) y (PotE) con $p=3$ en una sola pendiente $\rho$. Por la sección 7 se tiene (BE) en $\rho$. Si además vale (IB) con $\chi>0$, se conservan las conclusiones de las secciones 10 y 11 de [E]. En particular, uniformemente para $\theta$ en compactos,

$$
\boxed{P(b,\rho+b\theta)=b\int_{-1/2}^{1/2}
v(\rho+b\theta+\chi b y)\,dy+o(b^3).}                  \tag{PromE}
$$

Si hay desarrollo de segundo orden en $\rho$, con $K_0=v''(\rho)>0$, se obtiene

$$
\begin{aligned}
\Delta_b(\rho)&\sim L_c(b)-bg(c)\sim (K_0\chi^2/24)b^3,
& u_\pm/b&\longrightarrow\chi/2,\\
\operatorname{Var} H^+(T,n)&\asymp T^{2/3},
& |n-cT|&\le1 .
\end{aligned}                                                    \tag{AE}
$$

Con el mismo redondeo, si $x\to\infty$ y $x=o(T^{2/3})$, para $\sigma=(K_0\chi^2/2)^{1/3}$,

$$
\frac1{x^{3/2}}\log\mathbb{P}\{H(T,n)+\rho n-Tv(\rho)\ge\sigma x T^{1/3}\}
\longrightarrow-4/3 .                  \tag{MDE}
$$

**Verificación de las hipótesis usadas en [E].** En las cotas de colas de [E, sección 10] se usa (UC) para inclinaciones $|r-\rho|\le C h$ y desviaciones de tamaño $\xi s h^2$ en tiempo $s$. Por (PotE) a parámetro $a=\gamma h$,

$$
s\Delta_{\gamma h}(r)
\le s h^3(C_\epsilon\gamma^3+\epsilon C^2\gamma).
$$

Basta fijar primero $\epsilon$ y después $\gamma$ suficientemente pequeños para absorber este término en $\xi\gamma s h^3/2$. Se trabaja con $h$ pequeño y, para las desviaciones mayores, se trunca $h$ en un valor fijo pequeño. Esto da los usos de (UC) en (DerB), (TigB), (VecB) y en el control de los tubos. En este último se puede reducir el corte superior de las pendientes auxiliares. Las comparaciones espaciales (MaxB), (PenB), el recorte de la corriente y los cambios de ley siguen usando sólo (BE) en $\rho$. Por tanto se conservan (Arr) y (TransB) de [E].

El paso que necesita una modificación es la suma de Riemann de [E, (Int)]. Sea $d=u-w>0$, $m=(u+w)/2$. Para cada $\epsilon>0$, al bajar $b$ a cero,

$$
0\le\Delta_{db}(\rho-\chi m b)/b^3
\le C_\epsilon d^3+\epsilon d\chi^2m^2 .
$$

Si partimos $[w,u]$ en $J$ trozos iguales, la suma de los restos de presión de esos trozos queda acotada por

$$
C_\epsilon d^3/J^2+
\epsilon d\chi^2\max(w^2,u^2).
$$

Se toman primero los límites de (TransB) para $J$ fijo. Después se hace $J\to\infty$ y finalmente $\epsilon\downarrow0$. Se recupera (Int). La acotación en compactos que permite usar convexidad para pasar a (PromE) uniforme se sigue también de (PotE) con $\epsilon$ fijo. Se mantienen en particular (BrC) y (Perf) de [E].

Para la sección 11 de [E], (DosC) es exactamente la estimación (WLoc) que allí se deduce de equilibrios vecinos. Desde (Dir) hasta (Con) y (DosCol) de [E] basta esa estimación y (Q). La construcción con dos conectores de (FinP) usa (Con) y (PromE) con desarrollo cuadrático. Por tanto, para $b\downarrow0$ y $Tb^3\to\infty$,

$$
\frac1{Tb^3}\log\mathbb{E} e^{b[H(T,n)+\rho n-Tv(\rho)]}
\longrightarrow K_0\chi^2/24 .
$$

La inclinación exponencial de [E, (MD)] y el argumento de los dos niveles de esa nota dan (MDE) y la varianza en (AE), también condicionando al acceso. Las dos pendientes se obtienen tomando secantes en (PromE) y usando (Pend).

**Aplicación casi en todas partes.** Sea $E$ un conjunto medible en un intervalo con (CU). Basta que en cada $r\in E$ haya ajuste de $(S_n-rn)/\sqrt n$ para deducir (BE) y (PotE) con $p=3$ para casi todo $r\in E$, por (Den) y la sección 7. En particular, si en cada $r\in E$ sólo se sabe (IB) con $\chi(r)>0$, se tienen (PromE), (AE) y (MDE) para casi todo $r\in E$. En efecto el límite en un solo sitio reescalado da el ajuste puntual y la derivada localmente Lipschitz $v'$ tiene derivada positiva casi en todas partes por (CU). El paso a casi todas las velocidades correspondientes también es válido porque $v'$ es localmente Lipschitz. Un límite central escalar por sí solo da la primera conclusión, sin justificar el uso de (IB) en la segunda.

## 9. Concentración de la altura lineal en una ventana de pendientes

Suponemos únicamente (Q) en $\rho$ y escribimos $\ell(t)=\log(e+t)$. Hay $p_0,c_0>0$ tales que para cada $0<\epsilon<1/2$, uniformemente en $t\ge2$ y $|r-\rho|\le c_0\ell(t)^{-p_0}$,

$$
\boxed{\log \mathbb{E}\exp\{a[W_t(r)-\mathbb{E} W_t(r)]\}
\le C_\epsilon\,t a^2/\ell(t),\qquad |a|\le t^{-\epsilon}.}
\tag{Doo}
$$

Para $t$ acotado la afirmación se entiende aumentando la constante. En esta misma ventana,

$$
\begin{aligned}
0\le tv(r)-\mathbb{E} W_t(r)&\le C\sqrt t,\\
\mathbb{P}\big\{|W_t(r)-tv(r)|>y\big\}&\le 2\exp\{-d_\epsilon\ell(t)y^2/t\},
\qquad C\sqrt t\le y\le t^{1-\epsilon}.
\end{aligned}                                                      \tag{Gra}
$$

En particular, el múltiplo de $\sqrt t$ que hace la probabilidad menor que $t^{-q}$ puede elegirse constante para cada $q$ fijo. Para otros valores de $y$ se conserva (Gauss) de [C].

El punto útil es que las estimaciones son bilaterales y alcanzan pendientes vecinas sin construir sus equilibrios. Adaptamos las secciones 3 y 4 de [E] a la martingala de Doob del perfil lineal con horizonte finito. El pasado que hay que examinar es a lo sumo $t$ y los dos últimos comparadores espaciales se pueden dejar a una distancia de $\rho$ que decrece como una potencia inversa de $\ell(t)$.

### 9.1. Gradientes desde el perfil lineal

Iniciemos $h_i(0)=-ri$. Para cada celda de fila y tiempo $D=\{i\}\times J$ con $J$ de longitud a lo sumo uno dentro de $[0,t]$ escribimos

$$
B_D=1+N_D+\sup_{u\in J}|\eta_i(u-)| ,
\qquad \eta_i=h_{i-1}-h_i ,
$$

donde en el origen temporal se usa el valor inicial. Afirmamos que (LocA) y (Ani) de [E] valen para estos pesos con constantes uniformes en la ventana indicada. En (Ani) se usa una partición del tiempo en unidades, permitiendo recortar las celdas de los bordes de la caja. Además

$$
\sup_{i,\,0\le u\le t}\mathbb{P}\{|\eta_i(u)|>z\}
\le C e^{-d z}.                   \tag{GradF}
$$

Para probarlo tomamos las dos sucesiones $r_j^\pm=\rho\pm h\theta^j$, con $h>0$ y $\theta\in(0,1)$ suficientemente pequeños. Por (Q), las dos brechas de Jensen $a_j^\pm$ de (Geom) son al menos $c h^2\theta^{2j}$. En efecto, en la coordenada relativa a $h\theta^j$ y tras restar la tangente, en un punto $\alpha\in(2\theta,1/2)$ la cuerda vale al menos $\kappa\alpha h^2\theta^{2j}/2$, y la función a lo sumo $K\alpha^2 h^2\theta^{2j}$. Se elige primero $\alpha$, luego $\theta$ y se usa la concavidad del defecto para pasar al punto medio.

Para una fila, un tiempo de observación $u\le t$ y $n\ge1$ diádico, usamos a cada lado las escalas de [C, sección 5], con $a_j=a_j^\pm$,

$$
D_j=2\log(1/a_j)+j\log 4,\quad
A_j=2^j\left(M+\sum_{l\ge j}2^{-l-1}D_l\right),
\qquad s_j=n e^{A_j}.
$$

Al tomar $M$ grande se tiene $M2^j\le A_j\le C 2^j$, $s_{j+1}\ge2s_j$ y $s_j^2 a_j^2/s_{j+1}=n4^j$. Si $s_j\le u$, entonces $2^j\le(\log t)/M$. Basta pues tomar $p_0=\log_2(1/\theta)$ y disminuir $c_0$ para que

$$
r_{j+1}^-\le r\le r_{j+1}^+\qquad(s_j\le u).
$$

Si $s_0\le u$, sea $J_*$ el último índice con $s_{J_*}\le u$. Comparamos los gradientes a horizontes $s_j,s_{j+1}$ con pendientes consecutivas hasta $s_{J_*}$ y en el último paso desde $s_{J_*}$ hasta $u$ con pendiente final $r$. La prueba de (Paso) en [C] sólo usa que esta última pendiente esté más allá de $r_{J_*+1}^\pm$ hacia el interior y pertenezca a un compacto, por convexidad de las secantes. Así $|\eta_i(u)|\le C_1 n$ salvo fallos de comparación de probabilidades a lo sumo $C e^{-d n4^j}$ y fallos en los dos horizontes iniciales de probabilidades a lo sumo $C e^{-d n}$. Para estos últimos basta el conteo factorial. Si a un lado $s_0>u$, se usa directamente ese conteo con el horizonte $u$ y el perfil $r$. Esto prueba (GradF).

Para precisar la localidad, los fallos de índice $j$ se declaran también si el cono examinado supera $4s_{j+1}+3$ filas, lo cual cuesta $C e^{-d s_{j+1}}$. Se usa $s_{j+1}$ incluso en el último paso, y $s_0$ para las comprobaciones iniciales. El suceso así ampliado es medible en un radio $O(s_{j+1})$ o $O(s_0)$ respectivamente. Para una celda basta comprobar el instante inicial y los gradientes en las filas $i,i-1$ antes de las marcas de esas dos filas en la celda. En efecto, el nuevo módulo está acotado por $1+|\eta_i|+|\eta_{i-1}|$ con valores anteriores. La fórmula de Mecke conserva las cotas por usar sólo tiempos anteriores a la marca. Al agrupar los fallos según el primer diádico $R\ge s_{j+1}$ o $R\ge s_0$, se tiene $\log^2(e+R)\le C n4^j$ o $\le C n$ y hay $O((1+\log R)^2)$ elecciones por escala. Añadiendo el fallo $N_D>R$, obtenemos sucesos $E_R(D)$ de radio $O(R)$ tales que, para todo $p\ge1$,

$$
\mathbb{P}(E_R(D))\le C e^{-d\log^2(e+R)},\qquad
B_D^p\le C_p\bigg(1+\sum_R R^p\mathbf{1}_{E_R(D)}\bigg).
$$

En la segunda cota se toma el mayor diádico $n$ para el que se excede la cota lineal en $n$. Así se obtiene (LocA) de [E]. El conteo por cadenas que da (Ani) en [E] sólo usa estas dos estimaciones y la independencia de sucesos con radios disjuntos, por lo que se aplica sin cambios. Se admiten también las variables locales adicionales de colas menores que toda potencia de [E].

### 9.2. Una losa de la martingala de Doob

Escribimos $\mathcal{P}_s$ para el semigrupo inverso de premios de [C] y

$$
U(A)=\max_i(A_i-ri),\qquad
V_s(A)=(\mathcal{P}_s U)(A)=\mathbb{E}\max_i(A_i+h_i(s)).
$$

Las estimaciones sobre gradientes se aplican también hasta $t+1$ disminuyendo $c_0$. La altura $h(s)$ se inicia en el perfil lineal de pendiente $r$. Fijamos $0<\delta<\epsilon/3$, $L=\lfloor t^\delta\rfloor$, $0<l\le L$, $s+l\le t$ y $A$ con soporte viable no vacío contenido en un intervalo de longitud $3t$. El incremento

$$
F=V_s(A_l)-V_{s+l}(A)
$$

es centrado por el semigrupo. La aleatoriedad de $F$ es únicamente la de la losa inversa de duración $l$, iniciada en $A$. Vamos a demostrar

$$
\mathbb{E} F^2\le C_\delta L/\ell(t).                   \tag{VarD}
$$

Todas las cotas son uniformes en las entradas finitas de $A$.

Un detalle importante es que la suma de influencias de todas las filas en un instante podría ser grande si hubiera muchos candidatos casi empatados. Suavizamos el tiempo restante en una unidad,

$$
\widetilde V_s(A)=\int_0^1 V_{s+u}(A)\,du,
\qquad \widetilde F=\widetilde V_s(A_l)-\widetilde V_{s+l}(A).
$$

Para cualquier perfil $B$ de $d$ entradas viables y $w+1\le t+1$,

$$
0\le V_{w+1}(B)-V_w(B)\le C\log^2(e+d).                       \tag{SuavD}
$$

En efecto, en la unidad adicional sea $M_1$ el máximo número de marcas cobrables desde los $d$ extremos. Dadas las marcas de esa unidad, el incremento del máximo es a lo sumo $M_1$ por uno más el mayor módulo de gradiente a tiempo $w$ entre los $d(1+M_1)$ sitios posibles alrededor de los extremos. Éstos son independientes de los gradientes en el sentido de que el conjunto se elige sólo con la última unidad. La cota se obtiene tomando la media de $C M_1\log(e+d(1+M_1))$ por (GradF) y la cola $\mathbb{P}(M_1\ge k)\le d\,2^k/k!$. Por la misma cola con $2l$ en lugar de $2$ para la losa de duración $l$, el soporte de $A_l$ tiene cardinal a lo sumo $3t+1+M_l$ con $\|M_l\|_2\le C_\delta L$. Así $\|F-\widetilde F\|_2\le C_\delta\ell(t)^2$.

Usamos la codificación por bits y el operador $\partial_e$ de [E, sección 4]. La losa se divide desde un extremo en bandas unitarias y, si es necesario, una banda final más corta. Las estimaciones de momentos de los números de bits relevantes $K_D$ siguen uniformes en esa banda. En efecto, para un conteo de Poisson de parámetro $0<z\le1$ con masas $p_j$, $\sum_j p_j^{1/2}\le\sum_j 1/\sqrt{j!}$ controla el logaritmo del tamaño del intervalo de cuantiles. Las posiciones se escalan a la unidad para comparar el orden de las marcas.

Se mantiene la cota de energía

$$
\sum_e \mathbb{E}|\partial_e \widetilde F|+\sum_e \mathbb{E}|\partial_e \widetilde F|^2
\le C_\delta L .               \tag{EnerD}
$$

En efecto representamos $\widetilde V_s(A_l)$ promediando también en $u\in[0,1]$ el perfil aleatorio en el instante $s+u$, independiente de los relojes de la losa, y leemos éstos en orden inverso para evolucionar físicamente el perfil desde $s+u$ hasta $s+u+l$. Por Jensen y simetría de la inversión de cada bit basta acotar las disminuciones con un mismo perfil y un mismo camino óptimo original para todos los bits. Sólo pueden contribuir celdas en que el camino cobra una marca. Cada disminución es a lo sumo $B_D^2$ al borrar la celda completa, por contracción de las demás actualizaciones. La contribución de las dos potencias queda acotada por $C\sum_D(K_D^2+B_D^8)$ sobre la cadena del camino. Es exactamente la estimación de [E, sección 4.2], ahora con los testigos de la sección anterior. Para el uso en media, hay $O(t)$ extremos viables y $t$ es polinómico en $L$. La probabilidad de desplazamiento superior a $m L$, $m\ge3$, es a lo sumo $Ct e^{-c mL}$ por el cono de Poisson. En las cajas correspondientes a desplazamientos hasta $(m+1)L$ la suma sobre todas las celdas tiene norma en $L^2$ a lo sumo $Ct(m+1)L^2$ por los momentos de los pesos. Cauchy–Schwarz permite descartar los desplazamientos grandes, y para los demás se aplica (Ani) con error menor que una potencia arbitraria de $L^{-1}$ en la unión de las cajas de radio $3L$.

La suma sobre las filas del costo medio de insertar una marca en un instante dado de la losa es, para el funcional suavizado,

$$
\partial_w\widetilde V_w(A)\big|_{w=s+l}
=V_{s+l+1}(A)-V_{s+l}(A)\le C\ell(t)^2 .
$$

En efecto, si el instante de inserción es $z\in[0,l]$ en tiempo inverso, la suma es $\mathcal{P}_z(\partial_w\widetilde V_w)|_{w=s+l-z}(A)$ por (Sal) de [C] y su integración en la unidad de suavizado. La derivada suavizada es la diferencia de los valores en los extremos, por lo que la composición prueba la igualdad. El soporte aleatorio a tiempo $z$ tiene momentos finitos y (Sal) acota cada incremento medio por una constante por fila, lo que justifica los intercambios. Interpolando la intensidad de cada celda desde cero hasta uno, como en (Un) de [E], resulta en cada banda unitaria o parcial una suma de costos medios de borrado a lo sumo $C\ell(t)^2$.

Traslademos las entradas de $A$ hacia la derecha $k$ sitios, conservando los mismos relojes, y denotemos por $\widetilde F_k$ el incremento suavizado correspondiente. Para $0\le k\le L$ se tiene

$$
\|\widetilde F_k-\widetilde F\|_2\le C k\ell(t).
$$

En efecto, en la representación por máximos con el mismo perfil, se acota la diferencia de cada par de candidatos por $k$ veces el mayor gradiente en módulo a tiempo $s+u+l$ en la ventana ampliada. Su norma en $L^2$ es $O(\ell(t))$ por (GradF). Se promedia en el perfil y en $u$ y se centra.

Para $m=\lfloor L^{1/4}\rfloor$, $G=m^{-1}\sum_{k=0}^{m-1}\widetilde F_k$, la cota para borrados y la traslación de filas dan $\max_e\mathbb{E}|\partial_e G|\le C\ell(t)^2/m$ como en [E]. Con (EnerD) resulta

$$
\sum_e(\mathbb{E}|\partial_e G|)^2\le C_\delta L\ell(t)^2/m,\qquad
\sum_e\mathbb{E}|\partial_e G|^2\le C_\delta L.
$$

La separación de frecuencias en el cubo de bits de [E, sección 4.4] da para $q\ge1$

$$
\mathbb{E} G^2\le C_\delta L\left(3^q\ell(t)/\sqrt m+1/q\right).
$$

Tomando $q=\lfloor(\log m)/(4\log 3)\rfloor$ para $t$ grande se obtiene (VarD), pues $m^2\ell(t)^2+\ell(t)^4=o(L/\ell(t))$.

### 9.3. Momentos exponenciales y composición

Antes de centrar el incremento se tiene

$$
0\le V_s(A_l)-V_s(A)\le C M_l\log(e+t+M_l),\qquad
\mathbb{P}\{M_l\ge k\}\le (3t+1)(2L)^k/k!.
$$

La primera cota se prueba como (SuavD), dejando fijos los relojes de la losa y promediando sólo el perfil a tiempo $s$. Por tanto para $|a|\le 2t^{-\epsilon}$,

$$
\mathbb{E}\big[|F|^3e^{|a F|}\big]\le C_\delta L^3\ell(t)^3.
$$

En efecto, $M_l\le C_1 L$ da la cota directamente porque $|a|L\ell(t)=o(1)$. Para $k>C_1 L$, con $C_1$ grande fijo, $C |a|\log(e+t+k)\le \tfrac12\log(k/(2e L))$ uniformemente a $t$ grande. Así se absorbe la exponencial con la mitad del exponente factorial y se suma la serie, incluyendo el factor $3t+1$ y las potencias. El centrado cuesta $O(L\ell(t))$ por la misma estimación. Por Taylor, (VarD) y $2\delta<\epsilon$,

$$
\log\mathbb{E} e^{a F}\le C_\epsilon a^2 L/\ell(t).
\tag{LosaD}
$$

Revelamos el intervalo de duración $t$ en orden inverso, empezando con una única entrada viable en cero, a pasos de longitud $L$ y uno final de longitud a lo sumo $L$. La martingala de Doob de $W_t(r)$ tiene en cada paso precisamente el incremento $F$ anterior con el perfil de entrada conocido y $s$ igual al tiempo pendiente después de ese paso. La detenemos en la primera frontera entre pasos en que el soporte excede $2t$ de diámetro. La variable final centrada $Y$ satisface por iteración de (LosaD)

$$
\log\mathbb{E} e^{aY}\le C_\epsilon t a^2/\ell(t).
$$

La probabilidad de detención prematura es $O(e^{-d t})$ por el desplazamiento máximo de ley Poisson de media $t$. Para retirar la detención incluso con $a$ arbitrariamente pequeño, escribimos $X=W_t(r)-\mathbb{E} W_t(r)$. Como ambas variables son centradas, al comparar las dos exponenciales se pueden restar sus términos afines. El resto para $Y$ es no negativo y, por Cauchy–Schwarz, el de $X$ en la excepción tiene media a lo sumo

$$
C a^2 e^{-d t/2}\big(\mathbb{E}[X^4 e^{2|aX|}]\big)^{1/2}
\le C a^2 e^{-d' t}.
$$

Aquí se usa (Ent) de [C] a parámetros de tamaño $4|a|$ y la cota polinómica del octavo momento por conteo factorial. Esto demuestra (Doo).

La desigualdad (Suma) de [C], en las unidades sin escalar, da para $0<a\le t^{-\epsilon}$

$$
0\le at v(r)-a\mathbb{E} W_t(r)
\le C_\epsilon t a^2/\ell(t)+C\ell(t).
$$

La elección $a=\ell(t)/\sqrt t$ para $t$ grande da la primera cota de (Gra). Para la segunda usamos (Doo) con $\epsilon/2$ y los dos signos de $a$ de módulo $d y\ell(t)/t$ con $d$ pequeño. En particular,

$$
\boxed{0\le\Delta_b(r)\le C b^2/\log(1/b),\qquad
|r-\rho|\le c_1(\log(1/b))^{-p_0}.}                 \tag{VentD}
$$

Basta $t=b^{-4}$, $\epsilon=1/5$, la cota del número de destinos en (Suma), $\mathbb{E} W_t(r)\le tv(r)$ y $e^{tP(b,r)}\le B_t(b,br)$.

## 10. Del momento centrado al sesgo por prolongación

Suponemos (Q) en una sola pendiente $\rho$. Sea $e=0$ o $e=1$, y para $s\ge 1$ pongamos

$$
\begin{gathered}\ell(s)=\log(\exp(1)+s),\quad
B_s=\sqrt{s/\ell(s)^e},\quad R_s=\sqrt{s B_s},\\
a_s=R_s/s,\quad d_s(r)=1+|r-\rho|/a_s,\quad
\omega(d)=4+\log d.\end{gathered}
$$

Usaremos, para $p>0$ fijo, la estimación

$$
\mathbb{E} \exp\{p|W_s(r)-\mathbb{E} W_s(r)|/B_s\}\le C_p,
\quad |r-\rho|\le c_0\ell(s)^{-p_0}.             \tag{CenPu}
$$

Para $e=0$ sale de (Ent) de [C], y para $e=1$ de (Doo). A tiempos acotados se usa el conteo factorial. Tratamos ambas versiones para aislar el papel del ahorro logarítmico.

**Resultado.** En un intervalo compacto fijo de pendientes alrededor de $\rho$, con constante uniforme, se tiene

$$
\boxed{0\le D_s(r):=sv(r)-\mathbb{E} W_s(r)
\le C B_s\,\omega(d_s(r)).}              \tag{Ses}
$$

En particular, para $|r-\rho|\le C_1 a_s$, el sesgo es $O(B_s)$. Además para $s$ grande y $|n-cs|\le 2R_s$,

$$
\mathbb{P}\{H(s,n)+\rho n\ge s v(\rho)-C B_s\}\ge1/2.        \tag{Pin}
$$

### 10.1. Una conexión al costo del sesgo

Sea $M_0$ una constante suficientemente grande. Definimos, sobre el mismo compacto, que se elige con $\rho$ en su interior,

$$
M(T)=\max\left\{M_0,\
\sup_{1\le s\le T,r}\frac{D_s(r)}{B_s\omega(d_s(r))}\right\}.
$$

Por (Lin) de [C], $M(T)\le C\ell(T)$ para $T$ grande. Para $M\ge M(u)$, $M\le C'\ell(u)$, $u$ grande, afirmamos que

$$
\mathbb{P}\{H(u,n)+\rho n\ge u v(\rho)-C M^2 B_u\}\ge1/2,
\qquad |n-cu|\le 2R_u .                          \tag{ConSes}
$$

Aquí $C'$ es cualquier constante fija y $u$ puede ser suficientemente grande en función de ella.

Seguimos la construcción geométrica de (Con) en [E]. Tomamos $\delta_0>0$ pequeña, $p=1-\delta_0$, $u_j=p^j u$, $h_j=M a_u p^{-j/3}$. Nos detenemos en el primer $J$ con $h_J\ge h_*$, para $h_*$ pequeño fijo, de modo que todas las pendientes de comparación estén en el compacto y satisfagan (Q). Para $j<J$ en la última losa de duración $l=\delta_0 u_j$ del tiempo restante consideramos los tres máximos en $\rho,\rho+\sigma h_j,\rho+2\sigma h_j$, $\sigma=\pm1$, con un extremo seleccionado por las losas ya exploradas. Pedimos errores respecto de la forma de a lo sumo $\varepsilon l h_j^2$, con $\varepsilon>0$ pequeño fijo según (Q).

Estas condiciones fallan con probabilidad conjunta menor que $1/4$. En efecto $u_J\asymp u(Ma_u)^3\gg u^{1/5}$, y en las losas empleadas

$$
\frac{l h_j^2}{B_l}\ge k M^2 p^{-j/6},
\qquad
\omega(d_l(r))\le C(1+\log M+j)\quad (|r-\rho|\le2h_j).
$$

De ahí que el sesgo sea menor que la mitad de la tolerancia para $M_0$ grande. Si $p^{-j}\le u^{1/4}$ las pendientes están en la ventana de (CenPu) ya que $h_j\le C M u^{-1/6}$. La probabilidad de fallo se acota por $C\exp(-k M^2 p^{-j/6})$. En los demás índices $p^{-j/6}\ge u^{1/24}$, y se usa (Ent) de [C] a escala $\sqrt l$, pagando a lo sumo $\sqrt{\ell(u)}$ en el denominador del exponente. La suma tiene la cota anunciada. Las estimaciones son condicionales a las losas ya usadas.

Por comparación de los tres premios, en el evento bueno el desplazamiento $m_j$ del ganador de pendiente $\rho+\sigma h_j$ cumple

$$
k_1 l h_j\le \sigma(m_j-cl)\le k_2 l h_j ,
\qquad A(m_j)+\rho m_j\ge l v(\rho)-C l h_j^2.
$$

En efecto, $\sigma h_j m_j$ queda entre los incrementos sucesivos de los máximos y se usa (Q) con $\varepsilon<\kappa/4$. Elegimos el signo del error $n_j-cu_j$ para el desplazamiento restante, inicialmente $n_0=n$. Se conserva $|n_j-cu_j|\le 2 k_2\delta_0 u_j h_j$. Al inicio basta tomar $M_0$ grande. Para el paso se usa $\max(2 k_2-k_1,k_2)\le 2k_2 p^{2/3}$ tras fijar $\delta_0$ pequeña. Las velocidades permanecen interiores por la elección de $h_*$. Al final basta acceder a $n_J$ con probabilidad de fallo $O(e^{-k u_J})$ y recompensa no negativa. Como $\sum_{j<J}u_j h_j^2\le C M^2 B_u$ y $u_J\le C M^2 B_u$, resulta (ConSes).

### 10.2. Alargar la primera losa y descontar el desplazamiento

Fijemos $1\le t\le T$, $r$ en el compacto, $M=M(2T)$ y $d=d_t(r)$. Basta considerar $t$ grande, $M\le C_0\ell(t)$ y $d\le t^{1/8}$. En el resto de los casos, (Lin) de [C] da directamente $D_t(r)/(B_t\omega(d))\le C+M/2$ al tomar $C_0$ grande. Sea

$$
\delta=M^{-6}d^{-2},\qquad u=\delta t,\qquad s=t-u,
\qquad h=a_t/d,\quad \alpha=h/M .
$$

Entonces $u\ge t^{2/3}$ para $t$ grande. Para $|n-cu|\le2R_u$, la conexión (ConSes) implica

$$
\mathbb{P}\{H(u,n)+rn\ge u v(r)-C B_t\}\ge1/2 .                   \tag{ExtSes}
$$

En efecto el costo adicional es a lo sumo $C(u|r-\rho|^2+R_u|r-\rho|)$ por (Q). Además $B_u\le C\sqrt{\delta}\,B_t$, $R_u\le C\delta^{3/4}R_t$, y tanto ese costo como $M^2B_u$ son $O(B_t)$.

En la primera losa de duración $s$ escribimos $Y_y=W_s^y(r)$ y $m_t=\mathbb{E} W_t(r)$. Dividimos las filas en bloques de longitud $\lfloor R_u\rfloor$. Para cada bloque $I$, desde un ganador $y$ del máximo en $I$ prolongamos el camino durante $u$ hasta el entero más próximo al centro de $I$ más $cu$. Dado el pasado hay probabilidad al menos $1/2$ de pagar a lo sumo $C B_t$ respecto del centrado lineal por (ExtSes). Por tanto

$$
\mathbb{E}\exp\left\{\frac{\max_{y\in I}Y_y+u v(r)-m_t}{B_t}\right\}
\le C
$$

por (CenPu) en el extremo determinista, pues $|r-\rho|\le t^{1/8}a_t$. Sumando sobre los bloques con penalización de la distancia a $-ct$, y aplicando Jensen al logaritmo,

$$
\mathbb{E} \sup_y\{Y_y-\alpha|y+ct|\}
\le m_t-u v(r)+C B_t\log(Md).                                 \tag{Alar}
$$

En efecto la suma de los coeficientes de penalización, usando la distancia mínima de cada bloque, es $O(1+B_t/(\alpha R_u))=O(1+Md R_t/R_u)$, a lo sumo un polinomio en $Md$.

En la segunda losa de duración $t$, con extremo final cero y origen $y$, el desplazamiento es $m=-y$. Escribiendo $A(m)$ para el premio óptimo correspondiente,

$$
\begin{aligned}
\max_m\{A(m)+rm+\alpha|m-ct|\}
&\le (1-M^{-1})W_t(r)\\
&\quad+M^{-1}\max_{\pm}\{W_t(r\pm h)\mp cth\}.
\end{aligned}
$$

Por (Q) y convexidad, $|v(r\pm h)-v(r)\mp ch|\le C h(|r-\rho|+h)$, luego por (CenPu) la esperanza de la última línea antes del factor $M^{-1}$ es a lo sumo $tv(r)+C B_t$. Al sumar con (Alar) se obtiene

$$
D_{2t-u}(r)\ge (2-M^{-1})D_t(r)-C B_t\log(Md).
$$

El tiempo algo menor que $2t$ permite que ambos déficits del miembro derecho se calculen en el mismo instante $t$.

**Cierre.** Se tiene $B_{2t-u}/B_t\le\sqrt2$ y $\omega(d_{2t-u}(r))/\omega(d)\le 1+\log(4)/16$ porque $\ell(2t)\le2\ell(t)$. Tras dividir por $B_t\omega(d)$ se deduce, tomando el supremo,

$$
M(T)\le 0.8 M(2T)+C(1+\log M(2T))
\le 0.9 M(2T)+C'.
$$

Se eligió $M_0$ grande en la primera desigualdad y se absorbieron en la constante los casos excluidos al inicio. Iterando y usando $M(2^jT)=O(\ell(T)+j)$ para $j$ grande queda (Ses). Volviendo a (ConSes) con $M$ constante se obtiene (Pin).

## 11. Una cota espacial con ganancia logarítmica

Mantenemos (Q) sólo en $\rho$. Escribimos $Z_n=S([1,n])-\rho n$ en el equilibrio de densidad $\rho$, $\ell(x)=\log(e+x)$, $D_n=(n^2/\ell(n))^{1/3}$ y $\Lambda(a)=\ell(1/a)$ para $a>0$. Entonces

$$
\boxed{\mathbb{P}\{|Z_n|>z\}\le C
\exp\{-d (z^3/n^2)\ell(n/z)\},\qquad 0<z\le n.}      \tag{EspD}
$$

Para $z\ge n$ se conserva la cota $C e^{-d z}$ de [C]. En particular, para todo $p\ge1$,

$$
\|Z_n\|_p\le C_p D_n,\qquad
\boxed{\log \mathbb{E} e^{\lambda Z_n}\le C\min\left\{\lambda^2 D_n^2,
\frac{n|\lambda|^{3/2}}{\sqrt{\Lambda(|\lambda|)}}\right\},
\quad 0<|\lambda|\le\lambda_0.}                \tag{MomD}
$$

Las constantes se pueden tomar uniformes si (Q) vale con constantes uniformes en un compacto de pendientes con velocidades en un compacto interior. El exponente $3/2$ en el segundo término de (MomD) deja abierta la cota de Bernstein.

### 11.1. Una tolerancia relativa y duraciones arbitrariamente grandes

Usamos (Ses) y (Pin) con el ahorro logarítmico, de modo que $B_s=\sqrt{s/\ell(s)}$, $R_s=\sqrt{sB_s}$ y $a_s=R_s/s$. Fijemos $D>0$, $\epsilon>0$. Para $0<a\le a_0$ pequeño, $|r-\rho|\le Da$, $q=\delta a^2\Lambda(a)$ con $\delta>0$ suficientemente pequeña y todo $s>0$,

$$
\log\mathbb{E} e^{q(W_s(r)-sv(r))}\le\epsilon q s a^2 .        \tag{PosD}
$$

En efecto basta (VentD) a parámetro $q$, pues $Da\le c_1(\log(1/q))^{-p_0}$ para $a$ pequeño y $q/\log(1/q)\le C\delta a^2$. Usamos la cota del momento del máximo por su presión. Para la otra dirección hay $M_0$ grande tal que

$$
\log\mathbb{E} e^{-q(W_s(r)-sv(r))}\le\epsilon q s a^2,\qquad
s a^4\Lambda(a)\ge M_0 .                 \tag{NegD}
$$

Para probarlo ponemos $s_0=M_0/(a^4\Lambda(a))$. A tiempos $u\in[s_0,2s_0]$, $\ell(u)\asymp\Lambda(a)$, $B_u\asymp\sqrt{M_0}/(a^2\Lambda(a))$ y $a/a_u\asymp M_0^{1/4}$, con constantes absolutas para $a$ suficientemente pequeño después de fijar $M_0$. Por (Ses) el sesgo es a lo sumo $C_D(1+\log M_0) B_u\le\epsilon u a^2/2$ al fijar $M_0$ grande. Por (Doo), por ejemplo con exponente $1/4$, el costo centrado en el logaritmo es $O(q^2 u/\ell(u))\le\epsilon q u a^2/2$ para $\delta$ pequeña. Se parte cualquier $s\ge s_0$ en losas de igual longitud $u$ en ese intervalo. Concatenando en orden inverso los ganadores lineales, el premio total domina una suma de variables independientes de ley $W_u(r)$ por traslación e independencia de los relojes. Esto da (NegD).

### 11.2. Comparación de dos horizontes sin pagar el número de filas

Seguimos el encaje de [C, sección 4]. Fijamos primero $\gamma>0$ pequeño y después $\vartheta>0$ pequeño, de manera que $K(\vartheta+\gamma)^2\le\kappa\gamma/32$, con $\kappa,K$ de (Q), y un entero $L_0\ge 2$ con $L_0\vartheta^4\ge2$. Usamos los horizontes $s,L_0s$, pendientes cortas $\rho+\sigma a$ y largas $r=\rho+\sigma a'$ con $\sigma=\pm1$, $0\le a'\le\vartheta a$. Se supone $s a^4\Lambda(a)\ge M_0$ y $M_0$ se puede aumentar en función de los parámetros fijos. En particular,

$$
a_s/a\le C M_0^{-1/4}.
$$

Esto se sigue de $s\ge s_0$ y la monotonía de $a_s$. Denotaremos $X=s a^4\Lambda(a)$.

Desde un extremo final fijo, el desplazamiento $m$ del óptimo corto verifica $\sigma(m-cs)\ge 3\kappa as/4$ salvo probabilidad $C e^{-d X}$. Basta comparar los dos premios a $\rho+\sigma a$ y $\rho$ con tolerancia $\kappa s a^2/8$ por (PosD) y (NegD). Para el óptimo largo desde un extremo $y$ queremos excluir que su desplazamiento $m$ hasta el corte a distancia temporal $s$ cumpla $\sigma(m-cs)\ge\kappa as/4$. En ese caso, con $r'=r+\sigma\gamma a$,

$$
s[v(r')-v(r)]-(r'-r)m
\le -(\kappa\gamma/16)s a^2-(\gamma/2)a|m-cs| .
$$

En efecto el costo de la forma por encima de la tangente es a lo sumo $K(\vartheta+\gamma)^2s a^2$. El tramo corto de ese candidato, a pendiente $r$ y restando $sv(r)$, se acota por la última expresión más $W_s^y(r')-sv(r')$. Queda controlar el máximo penalizado del tramo anterior, de duración $u=(L_0-1)s$.

Fijemos $\epsilon_1>0$ suficientemente pequeña según $\kappa,\gamma$. Para cualquier bloque $I$ de a lo sumo $\lfloor R_s\rfloor$ filas se tiene

$$
\mathbb{E}\exp\{q\max_{i\in I}(W_u^i(r)-uv(r))\}
\le 2 e^{2\epsilon_1 q s a^2}.  \tag{BloD}
$$

En efecto, desde un ganador de este máximo prolongamos por una losa de duración $s$ hasta el entero más próximo al centro del bloque más $cs$. El nuevo desplazamiento difiere de $cs$ en a lo sumo $2R_s$. Por (Pin), con probabilidad condicional al menos $1/2$, el premio adicional inclinado a $r$ es al menos

$$
sv(r)-C B_s-2\vartheta a R_s-K\vartheta^2 s a^2
\ge sv(r)-\epsilon_1 s a^2 .
$$

Aquí se elige $\vartheta$ pequeña según $\epsilon_1$ antes de $L_0$, y después $M_0$ grande, pues $B_s=sa_s^2$. El momento del premio libre en el extremo fijo a tiempo $L_0s$ se controla con (PosD) y $\epsilon=\epsilon_1/L_0$. Esto da (BloD).

Partimos los posibles $m$ en bloques de longitud $\lfloor R_s\rfloor$ hacia ambos lados de $cs$. Como

$$
q a R_s=\delta a^3\Lambda(a) s^{3/4}\ell(s)^{-1/4}
\ge c\delta M_0^{3/4},
$$

por monotonía en $s$ y evaluación en $s_0$, las exponenciales de la penalización mínima en cada bloque tienen suma acotada. Así, para la losa anterior,

$$
\mathbb{P}\left\{\sup_m \left(W_u^{y-m}(r)-u v(r)
-(\gamma/2)a|m-cs|\right)>3\epsilon_1 s a^2\right\}
\le C e^{-d X}.
$$

Por (PosD) y (NegD) con $\epsilon$ suficientemente pequeña también se controla el premio en $r'$ del tramo corto por arriba y el del óptimo largo en $r$ por abajo, con tolerancia $\epsilon_1 s a^2$ en ambos casos. Como $5\epsilon_1<\kappa\gamma/16$, esto excluye el desplazamiento largo indicado.

Por tanto si $n\le\kappa as/4$, el intercambio de tramos de [C, (Ord)] da, con $Y_s^r$ la altura en cero menos la de $n$ obtenidas desde la misma recta en el pasado,

$$
Y_s^{\rho-a}\le Y_{L_0s}^{\rho-a'},
\qquad Y_s^{\rho+a}\ge Y_{L_0s}^{\rho+a'}
$$

salvo probabilidad $C e^{-d X}$. No se tomó una unión sobre todas las filas viables.

### 11.3. Encaje, colas y transformada

Para $C_1 D_n\le z\le c_2 n$, con $C_1$ grande y $c_2$ pequeño, tomamos $a=z/(4n)$ y $s=C_3 n/a$ con $C_3$ grande fijo, de modo que $s a^4\Lambda(a)$ es comparable con $(z^3/n^2)\ell(n/z)$ y supera $M_0$. Usamos en el encaje los tiempos $s_j=L_0^j s_*$, $s_*\in[s,L_0s)$, con perturbaciones $a_j=\vartheta^j a$. El parámetro del exponente aumenta al menos por un factor dos en cada paso y $s_j a_j\ge s a$. La suma de los errores se acota por $C e^{-d s a^4\Lambda(a)}$. Se puede usar perturbación cero en el último horizonte. En el primero se aplican (PosD) y (NegD) en ambos extremos con tolerancia $z/4$, comparable con $s_* a^2$ con constantes fijas. Como $na=z/4$, se obtiene la cota requerida a cualquier horizonte $T=L_0^J s_*$, $J\ge1$. La elección de $s_*$ cubre todos los $T\ge L_0s$. Redondear el perfil a tiempos iniciales modifica la diferencia a lo sumo en dos, que se absorbe ajustando las tolerancias. Se pasa al equilibrio por promedios temporales como en [C, sección 4]. Para $z$ menor basta la cota trivial, y para $z\ge c_2 n$ se aplica (Esp) de [C]. Esto prueba (EspD).

Para detallar la integración, definimos $I_n(z)=(z^3/n^2)\ell(n/z)$ hasta $z=n$ y $I_n(z)=z$ después. Se tiene $I_n(z)\ge c(z/D_n)^2$ en $D_n\le z\le n$, pues $z\ell(n/z)$ es creciente y $D_n^3\ell(n/D_n)\asymp n^2$. Así $\|Z_n\|_p\le C_p D_n$ y $\mathbb{E}\exp(c|Z_n|/D_n)\le C$. Para $u=|\lambda|D_n$ pequeño, el desarrollo de orden dos y $\mathbb{E} Z_n=0$ dan la cota $C u^2$ en el logaritmo. Es también a lo sumo $C n |\lambda|^{3/2}/\sqrt{\Lambda(|\lambda|)}$, porque $u\Lambda(|\lambda|)/\ell(n)$ está acotado para $u\le1$.

Si $u$ supera esa constante pequeña, ponemos $\beta=|\lambda|$. Para $\beta$ pequeña se cumple

$$
\sup_{z\ge0}\{\beta z-(d/2)I_n(z)\}
\le C n\beta^{3/2}/\sqrt{\Lambda(\beta)}.
$$

En efecto, para $z/n\ge\beta^{1/3}$ la diferencia es no positiva y por debajo basta maximizar una recta menos una cúbica usando $\ell(n/z)\ge c\Lambda(\beta)$. Al integrar la cola, el factor adicional es a lo sumo $1+C u$, dado que $\int_0^\infty e^{-d I_n(z)/2}\,dz\le C D_n$. El logaritmo de este factor se absorbe porque $n\beta^{3/2}/\sqrt{\Lambda(\beta)}\ge c u^{3/2}$ en este rango. Para la cota $C u^2$ se usa por separado $I_n(z)\ge c(z/D_n)^2$ hasta $n$ para $z\ge D_n$ y la cola exponencial después. Esto concluye (MomD).

## 12. Una perturbación en muchas losas y la apertura de la interfaz

Damos un minorante que no usa un límite browniano. En [E, sección 9] la perturbación de un único corredor pagaba un factor polinómico en la duración al seleccionar un destino. Aquí se paga una sola vez en un horizonte arbitrariamente largo. Para hacerlo, uniformamos el costo de describir las posiciones de la trayectoria a una sucesión de tiempos.

**Lema general.** Supongamos (Qsup) en $\rho$, con $c\in(0,1)$. Sean $t\to\infty$, $B=B_t\to\infty$, $B=o(t)$, $R=\sqrt{t B}$, $a=B/R$. En todo intervalo $J$ de a lo sumo $2R$ sitios, para $0\le s\le t$ y $r'=\rho\pm a$, suponemos

$$
\mathbb{E}\exp\!\left\{\frac1B\max_{y\in J}
(W_s^y(r')-s v(r'))\right\}\le C.                    \tag{VInf}
$$

Existen constantes $K$ grande y $\epsilon>0$ pequeña, independientes de las escalas, tales que si $b\to0$, $bB\to\infty$, $t b^2/R\ge K$, entonces para $|r-\rho|\le a/4$ y $|\xi|\le\epsilon/R$,

$$
\boxed{\Phi(b/2,br/2+\xi)-c\xi
\le \tfrac12 P(b,r)-1/t .}                    \tag{PInf}
$$

En particular la brecha $P(b,r)-2P(b/2,r)$ es al menos $2/t$. A pendiente $\rho$, por (RaQ) y (TanQ) de [E], se sigue

$$
d_{1/2}\ge\epsilon/R,\qquad
\min(u_+,u_-)\ge 2\epsilon/(bR).                            \tag{AInf}
$$

En efecto, se suman las dos desigualdades de signos opuestos y se usa la concavidad de $q\mapsto d_q$ con valores nulos en los extremos. Por diferenciabilidad de $v$ y convergencia convexa, la velocidad de la presión en $\rho$ es interior para $b$ pequeño.

### 12.1. Variación sobre una partición del tiempo

Usamos la orientación física de los caminos y un horizonte $T=Nt$, con $N$ entero que haremos tender a infinito para $b,t$ fijos. En cada corte temporal $s$ etiquetamos la fila $i$ por

$$
k_s(i)=\left\lfloor (i-cs)/R\right\rfloor .
$$

Para una losa de duración $l\le t$ entre dos cortes, sea $F_{k,k'}$ el máximo del premio entre filas de etiquetas $k,k'$ en los dos extremos, añadiendo $r$ por avance y restando $l v(r)$. Si el desplazamiento es $m$, se tiene $|m-cl-(k'-k)R|\le R$. Cambiando la pendiente a $\rho+a$ si $k'\ge k$ y a $\rho-a$ en caso contrario, se paga a lo sumo

$$
l(v(r')-v(r)-c(r'-r))-(r'-r)(m-cl)
\le C B-\tfrac34 B|k'-k|.
$$

En efecto, $ta^2=B$ y basta (Qsup). Por (VInf) en el bloque de salida,

$$
\mathbb{E} e^{F_{k,k'}/B}\le C e^{-3|k'-k|/4}.
$$

Fijemos $0<u<t$ e intercalemos los cortes $jt+u$ entre $jt$ y $(j+1)t$, $0\le j<N$. En una secuencia de etiquetas con $k_0=0$, pongamos $V=\sum |k'-k|$ sumando las $2N$ transiciones. Para un desplazamiento total $n$ escribimos $D=|n-cT|/R$. Necesariamente $D\le V+1$. Llamemos alto a un camino desde cero hasta $n$ cuyo premio ordinario $Y$ satisface, con $\gamma=b/2$,

$$
Y+rn-Tv(r)+(\xi/\gamma)(n-cT)\ge -NB .
$$

La probabilidad de que exista uno alto con $V>M N$ es, para $M$ grande,

$$
\le \exp\{C_1 N-k_1 M N-k_1 D\}.                   \tag{VBad}
$$

En efecto el umbral para la suma de los $F_{k,k'}$ dividida por $B$ es al menos $-N-(V+1)/8$ porque $|\xi|R\le1$ y $\gamma B\to\infty$. Por Markov e independencia, para una secuencia fija el costo en probabilidad es a lo sumo $e^{C N-5V/8}$. Una parte del exponente controla $MN$ y $D$ y el resto se suma sobre todos los incrementos enteros, a costo exponencial en $N$.

### 12.2. Selección bajo el peso exponencial

Sea $p=\Phi(\gamma,\gamma r+\xi)-c\xi$. Supongamos $p>P(b,r)/2-1/t$. Por el corte factorial y la submultiplicatividad de la suma de momentos, para $T$ grande hay un destino determinista $n\le C T$ con

$$
Z=\exp\{\gamma[H(T,n)+rn]+\xi(n-cT)\},\qquad
\mathbb{E} Z\ge e^{Tp}/(C T).
$$

Se elige una trayectoria óptima medible cuando hay acceso. Su contribución a $\mathbb{E} Z$ cuando no es alta, dividida por $\mathbb{E} Z$, es a lo sumo $C T e^{N-\gamma NB}$ porque $P(b,r)\ge b v(r)$. En el evento de (VBad), por Cauchy–Schwarz y el momento puntual a parámetro $b$, el cociente es a lo sumo

$$
C T\exp\{N+\epsilon D+(C_1N-k_1 MN-k_1D)/2\}.
$$

Fijamos $\epsilon<\min(1,k_1/4)$ y después $M$ grande. Ambos cocientes tienden a cero al crecer $N$, uniformemente en la fase $u$. En particular $D\le MN+1$, pues debe existir alguna secuencia con $V\le MN$.

Bajo la ley de densidad $Z/\mathbb{E} Z$, por Fubini y Markov, con probabilidad al menos $1/2$ para $N$ grande, la trayectoria elegida satisface $V\le MN$ en al menos tres cuartos de las fases, medidas uniformemente en $(0,t)$. Para ella la sucesión de etiquetas $k_j$ en los cortes $jt$ tiene variación total a lo sumo $MN$. Además, en cada fase buena, al menos tres cuartos de las etiquetas en $jt+u$ distan a lo sumo $4M$ de las correspondientes $k_j$. Por integración, durante al menos $T/2$ la posición está en el conjunto

$$
\left\{(i,s): jt\le s<(j+1)t,\quad
|i-cs-k_jR|\le (4M+1)R\right\},
$$

tomando la unión sobre $j$. El número de sucesiones de etiquetas en los cortes $jt$ de variación a lo sumo $MN$ no supera $e^{C_M N}$, como se ve ponderando por la exponencial de menos la variación. Se fija por tanto uno de esos corredores, de volumen a lo sumo $C'_M RT$, en que la condición de ocupación conserva al menos $e^{-C''_M N}\mathbb{E} Z$.

**Perturbación.** Añadimos marcas de intensidad $\alpha$ en el corredor. La trayectoria conserva todas sus marcas, y cobra las nuevas en la fila que ocupa. La esperanza modificada de $Z$ es al menos

$$
\exp\{-C''_M N+\alpha T(e^\gamma-1)/2\}\mathbb{E} Z .
$$

Por Cauchy–Schwarz con la razón de verosimilitud es a lo sumo $\exp\{C'_M\alpha^2 RT/2+TP(b,r)/2+\epsilon D\}$. Tomamos $\alpha=\gamma/(2C'_M R)$, usamos $D\le MN+1$, dividimos los logaritmos por $N$ y hacemos $N\to\infty$. Resulta

$$
t(P(b,r)/2-p)\ge c_2 t b^2/R-C_2 .
$$

Las constantes son independientes de $t,b$ y $C_2$ ya está fijada. Tomando $K$ grande se contradice la hipótesis sobre $p$. Esto demuestra (PInf).

### 12.3. Aplicaciones a OSBD

Bajo (Q) tomamos $B=B_t$, $R=R_t$ de (Ses), con $e=1$. Para (VInf), desde un ganador del bloque $J$ añadimos una losa de longitud $t$ hasta un destino determinista situado en el centro del bloque más $ct$, redondeado. El desplazamiento del conector difiere de $ct$ en a lo sumo $2R$. Por (Pin) y (Q), también a pendiente $r'=\rho\pm a$ hay probabilidad condicional al menos $1/2$ de que su premio inclinado sea al menos $tv(r')-CB$, pues $ta^2=Ra=B$. El momento de (VInf) queda acotado por

$$
2 e^C \mathbb{E}\exp\{[W_{s+t}(r')-(s+t)v(r')]/B\}\le C'
$$

por (CenPu), superaditividad y $s+t\in[t,2t]$. Fijamos $t=A b^{-8}/\log(1/b)$ con $A$ grande. Entonces $R\asymp b^{-6}/\log(1/b)$, $bB\to\infty$ y $tb^2/R$ supera $K$ al tomar $A$ suficientemente grande. Con $\ell_b=\log(1/b)$ obtenemos

$$
\boxed{\begin{aligned}
\Delta_b(\rho),\ L_c(b)-bg(c)&\ \ge k b^8\ell_b ,\\
d_{1/2}&\ \ge k b^6\ell_b ,\\
\min(u_+,u_-)&\ \ge k b^5\ell_b .
\end{aligned}}                                                   \tag{Oct}
$$

Para la presión puntual se minimiza $P(b,r)-bcr$ en $r$. En $|r-\rho|\le a/4$ usamos (PInf) con $\xi=0$ y $2P(b/2,r)\ge bv(r)$. Fuera, (Q) y convexidad dan un exceso de al menos $k b a^2\gg 1/t$, puesto que $b B\to\infty$. Si se usa solamente (Ent) de [C] en lugar de (Doo), el mismo argumento con $e=0$ y $t=A b^{-8}$ da las tres cotas sin el factor $\ell_b$.

Bajo (Qsup), (BE) en $\rho$ y (UC) de [E], tomamos $B=t^{1/3}$ y $R=t^{2/3}$. Para $1\le s\le t$, se obtiene (VInf) integrando (VecB) de [E] en la ventana de salida. Al umbral $yB$, $y\ge1$, vale $yB\ge s|r'-\rho|^2$ y las tasas son al menos una constante por $\min(y^{3/2},y B)$ con prefactor acotado. Para $s<1$ basta el conteo factorial y la unión sobre $O(R)$ filas, pues el umbral es al menos $B$. Así $t=A b^{-6}$ con $A$ grande da

$$
\boxed{\Delta_b(\rho)\ge k b^6,\qquad
d_{1/2}\ge k b^4,\qquad
\min(u_+,u_-)\ge k b^3 .}                             \tag{Sex}
$$

Con (Q) también $L_c(b)-bg(c)\ge k b^6$, por la misma minimización. En particular (BEu) es suficiente para las hipótesis espaciales y dinámicas aquí empleadas, por (ULoc) de [E]. El producto de las aperturas tiene en cada régimen el minorante más fuerte que da (CorrP) de [E], a saber $k b^7\ell_b$ en (Oct) y $k b^5$ en (Sex) bajo (Q).

### 12.4. Mejora para casi toda pendiente sin regularidad de la forma

La perturbación en muchas losas permite ahorrar un logaritmo en (Quin) y (Cas) de [E]. En esta aplicación no se supone (Qsup) ni se requiere equilibrio. En un compacto de pendientes, para $0<z\le1$ y $b>0$ pequeño, ponemos

$$
\ell_z=\log(1/(bz)),\qquad h=z b^2/M_1,\qquad
D(r)=\frac{P(b,r+h)+P(b,r-h)-2P(b,r)}{b h^2},
$$

con $M_1$ una constante grande fija. Entonces

$$
\boxed{D(r)\le1/z\quad\Longrightarrow\quad
G_b(r):=P(2b,r)-2P(b,r)\ge k z b^5/\ell_z .}                    \tag{Cin}
$$

Como en [E], la integral de $D$ en el compacto está uniformemente acotada por convexidad y acotación local uniforme de $P(b,\cdot)/b$. En particular, para casi toda $r$ y cada $\delta>0$, con $\ell_b=\log(1/b)$, eventualmente

$$
\boxed{\Delta_{2b}(r)\ge G_b(r)\ge
\frac{k_\delta b^5}{\ell_b^2(\log\ell_b)^{1+\delta}} .}      \tag{CinAE}
$$

En efecto, para $b_j=2^{-j}$ y $z_j=1/[j(\log j)^{1+\delta}]$ se aplica Borel–Cantelli, y luego la monotonía de $G_b(r)$ en $b$ por convexidad de la presión. Basta tomar una intersección numerable de compactos y exponentes. Además $\limsup_{b\downarrow0}\ell_b G_b(r)/b^5>0$ para casi toda pendiente, usando $z$ fijo y haciendo luego $z\downarrow0$, pues el conjunto con límite superior nulo tiene medida a lo sumo $Cz$ en cada compacto.

**Prueba de (Cin).** Aplicamos el argumento de (PInf) con parámetro final $2b$ y $\xi=0$. Tomamos como velocidad y centrado, respectivamente, $c_*=\partial_2 P(b,r)/b$ y $v_*=P(b,r)/b$. Las escalas serán

$$
B=\ell_z/b,\qquad R=M_1\ell_z/(zb^3),\qquad
t=M_1^2\ell_z/(zb^5).
$$

Aquí $R$ ya no tiene por qué ser $\sqrt{t B}$. Se cumplen $R h=B$, $t h^2/z=B$ y $t b^2/R=M_1$. Para $r'=r\pm h$ la convexidad y la condición sobre $D$ dan

$$
0\le P(b,r')/b-v_*-c_*(r'-r)\le h^2/z .
$$

Para un bloque de salida $J$ de a lo sumo $2R$ filas y cualquier duración $s\le t$, por Jensen,

$$
\begin{aligned}
\mathbb{E}\exp\left\{\frac1B\max_{y\in J}
\left(W_s^y(r')-sP(b,r')/b\right)\right\}
&\le\left(\sum_{y\in J}
\mathbb{E} e^{bW_s^y(r')-sP(b,r')}\right)^{1/\ell_z}\\
&\le (2R)^{1/\ell_z}\le C .
\end{aligned}
$$

La última constante se toma independiente de $M_1$ para $b$ suficientemente pequeño según $M_1$, uniformemente en $z$. Se usó la cota del máximo puntual por supermultiplicatividad.

Así, cambiando la pendiente en cada par de bloques y centrando con $v_*$, se obtiene $\mathbb{E} e^{F_{k,k'}/B}\le C'e^{-|k'-k|}$ con constante absoluta. El resto del argumento de (PInf) usa sólo este control, $b B\to\infty$, $P(2b,r)\ge 2b v_*$ y el tamaño de $tb^2/R$. En particular todas las constantes en la selección de los corredores son independientes de $M_1$. Se lo elige grande y resulta $P(2b,r)/2-P(b,r)\ge1/t$, que es (Cin).

## 13. Rugosidad mínima del equilibrio en la pendiente central

En el equilibrio $\mu$ de densidad $\rho$ obtenemos, para $n\ge2$,

$$
\boxed{\operatorname{Var}_{\mu} S_n\ge
\begin{cases}
k(n\log n)^{1/3} &\text{bajo (Q)},\\
k\sqrt n &\text{bajo (Qsup), (BE) en }\rho\text{ y (UC) de [E]} .
\end{cases}}                                                     \tag{Rug}
$$

Para la primera cota usamos (MomD) y la versión $e=1$ de (Ses). Para la segunda, la hipótesis (BEu) es suficiente en presencia de (Qsup). Ninguno de estos exponentes alcanza la varianza lineal que daría la susceptibilidad estrictamente positiva.

**Una sola fila de comparación.** Con $j=v(\rho)$, para un vector finito de premios $A$ denotamos por $p_i(A)$ el aumento esperado de $\max_k(A_k+h_k)$ al actualizar la fila $i$ en un perfil de equilibrio anclado e independiente. Por [E, sección 4], $\sum_i p_i(A)=j$ y los sumandos son no negativos. Si $I$ es un conjunto de filas y $k_0$ es una fila viable fuera de $I$, entonces

$$
\boxed{\sum_{i\in I}p_i(A)\le
\mathbb{E}_\mu\!\left[f(\eta_{k_0})\mathbf{1}_{\{
\max_{i\in I}(A_i+h_i)> A_{k_0}+h_{k_0}\}}\right].}         \tag{Uno}
$$

En efecto, para $i\in I$ sólo puede aumentar la contribución al eliminar todos los competidores exteriores salvo $k_0$. El máximo reducido tiene también corriente $j$. El aumento por actualizar $k_0$ es exactamente $f(\eta_{k_0})$ cuando ese sitio ya gana o empata, y es no negativo en los demás casos. Restamos y usamos $\mathbb{E}_\mu f(\eta_{k_0})=j$. La cota es útil incluso para conjuntos muy grandes.

**Localización de la respuesta.** Sean $A_i$ los premios desde $i$ hasta cero en una losa de duración $s$. En el primer caso de (Rug) usamos $B=B_s=\sqrt{s/\ell(s)}$, en el segundo $B=s^{1/3}$. En ambos ponemos $R=\sqrt{s B}$ y $a=B/R$. Para cada $\epsilon>0$ existe $D$ tal que, para $s$ grande,

$$
\mathbb{E}\sum_{|-i-cs|\ge D R}p_i(A)\le\epsilon .                 \tag{Resp}
$$

Primero, con probabilidad en los relojes al menos $1-\delta$,

$$
W_s(\rho)\ge sv(\rho)-C_\delta B,\qquad
A_i-\rho i\le sv(\rho)+C_\delta B-a|-i-cs|
\quad\text{para todo }i .
$$

Para la primera cota se usan (Ses) y (CenPu) en el primer caso, y la demostración de (TigB) de [E] en el segundo. Para precisar este último uso, la corriente estacionaria con ancla en la característica tiene media cero y parte positiva media $O(B)$ por (DerB). Luego supera $-C_\delta B$ con alta probabilidad. Se retira el ruido inicial, que por (PenB) es a lo sumo $C_\delta B+(a/2)|-i-cs|$ respecto del ancla, utilizando la segunda cota para localizar al ganador. Esta segunda cota en ambos casos resulta de comparar con $W_s(\rho\pm a)$, usando (Qsup) y (CenPu) o bien (UC).

Elegimos $k_0$ según los relojes como ganador de $A_i-\rho i$. En el evento bueno $|-k_0-cs|\le2 C_\delta R$. Presentamos el control necesario sobre el ruido del perfil inicial. Con $Z_m=h_{k_0+m}-h_{k_0}+\rho m$, para $L\ge2$,

$$
\left\|\max_{|m|\le L}|Z_m|\right\|_4
\le C\begin{cases}
(L^2/\ell(L))^{1/3} &\text{en el primer caso},\\
\sqrt L &\text{en el segundo}.
\end{cases}
$$

Para el segundo basta (BE). Para el primero se aplica (MomD) en una malla diádica hasta la potencia de dos siguiente a $L$. En el nivel $l$ la norma del máximo entre los $O(2^l)$ incrementos se acota por $C2^{l/4}$ veces la norma de un incremento de longitud $O(L2^{-l})$. La pérdida en el cociente de logaritmos es a lo sumo $C(1+l)^{1/3}$ y la serie se suma. Las leyes de estos incrementos no dependen del sitio elegido, por independencia y traslación.

Al aplicar (Uno) a las filas exteriores, para que el máximo exterior supere al competidor es preciso que algún $Z_m$ con $|m|\ge DR/2$ supere $a|m|/2$, si $D\ge 10C_\delta+10$. Sobre el anillo $2^{l-1}DR\le |m|\le 2^l DR$, $l\ge0$, la norma del máximo es a lo sumo $C(2^lD)^{2/3} B$ en los dos casos. La probabilidad de alguno de los errores es $O(D^{-4/3})$ por Markov y suma sobre $l$. Aplicamos Cauchy–Schwarz en (Uno) con el segundo momento de $f(\eta_0)$ y pagamos $j\delta$ en los relojes malos. Se elige $\delta$ pequeña y después $D$ grande. Esto demuestra (Resp).

**Proyección en las integrales de Poisson.** Sea $b_x(s)=\mathbb{E} p_{-x}(A)$. Es la respuesta media de la altura en cero a una marca adicional en $-x$ situada $s$ unidades de tiempo antes del extremo, con una entrada independiente de equilibrio. Para cualquier $T>0$, la proyección de [B, sección 9] da

$$
\operatorname{Var}_{\mu} S_n
\ge\int_0^T\sum_x[b_{x+n}(s)-b_x(s)]^2\,ds .
$$

En efecto, en un horizonte finito iniciado con ley $\mu$, por la fórmula de Mecke el integrando antes de elevar al cuadrado es el núcleo de la covarianza de la diferencia de alturas con integrales de funciones deterministas contra las marcas compensadas, salvo el signo. Se optimiza por la isometría de esas integrales. La ley terminal de los gradientes es $\mu$.

En (Resp) fijamos $\epsilon=j/4$. Si $n\ge3DR$, en la ventana $|x-cs|\le DR$ la suma de $b_x$ es al menos $3j/4$ y la de $b_{x+n}$ es a lo sumo $j/4$. Por Cauchy–Schwarz el integrando es al menos $k/R$. Tomamos $T$ un múltiplo suficientemente pequeño de $n^{4/3}\ell(n)^{1/3}$ en el primer caso, o de $n^{3/2}$ en el segundo, y usamos $T/2\le s\le T$. Se obtiene una cota de orden $T/n$ para $n$ grande. Para cada $n\ge1$ la varianza es positiva, por ejemplo usando la misma proyección cerca de $s=0$, donde $b_0(s)\to j$ y $\sum_{x\ne0}b_x(s)\to0$ por el evento de que el reloj del extremo no suene. Esto concluye (Rug).

## 14. La amplitud de la presión y el costo de cambiar la raíz

Fijamos $c=v'(\rho)\in(0,1)$, $P=P(b,\rho)$, $A_b=\lim_{t\to\infty}e^{-tP}B_t(b,b\rho)$ y $W_i=e^{b(h_i+\rho i)}$ bajo la interfaz $\nu=\nu_{b,\rho}$. Tomamos $b>0$ suficientemente pequeño. Escribimos $\ell(x)=\log(e+x)$. Obtenemos las siguientes cotas para la amplitud.

$$
\boxed{\begin{aligned}
A_b&\ge k b^{-3/2}\sqrt{\ell(1/b)}
&&\text{bajo (Q) en }\rho,\\
A_b&\ge k b^{-(p+1)/2}
&&\text{bajo (CU) y (Pr)},\\
A_b&\ge k b^{-2}
&&\text{bajo (Q) y (BEu)} .
\end{aligned}}                                                   \tag{AmpN}
$$

En la segunda línea $2\le p\le3$, y en la tercera la condición de forma se pide sólo en $\rho$. La primera mejora en un factor logarítmico la de [E, (Ainf)]. En los tres casos respectivos ponemos, para $n\ge1$,

$$
w_n=\frac{n^{2/3}}{\ell(n)^{1/3}},\qquad
w_n=n^{2/(p+1)},\qquad w_n=\sqrt n .
$$

Para cada $K$ fijo se tiene

$$
\boxed{\mathbb{E}_\nu\max_{|i|\le n} W_i-1\le C_K b w_n
\qquad\text{si } b w_n\le K.}               \tag{OscNu}
$$

En particular, si $(\tau_j h)_i=h_{i+j}-h_j$ y $0<|j|\le n$,

$$
d_{\mathrm{TV}}((\tau_j)_*\nu,\nu)
=\tfrac12\mathbb{E}_\nu |W_{-j}-1|
\le C\min(1,b w_n).
$$

La igualdad y $\mathbb{E} W_{-j}=1$ provienen de [D, (Raiz)]. Se trata de un control en variación total de la ley del perfil completo. El intervalo de validez de (OscNu) llega a $n$ del orden de $b^{-2}$ en el caso de (BEu).

### 14.1. Costo medio de un puente

Para cada una de las tres hipótesis y cada $n\ge 1$ elegimos una duración $t$ dada, respectivamente, por un múltiplo fijo suficientemente grande de

$$
n^{4/3}\ell(n)^{1/3},\qquad n^{2p/(p+1)},\qquad n^{3/2}.
$$

Tenemos $n^2/t\le C w_n$. En las tres situaciones, para $|m-ct|\le n+1$ y $b w_n\le K$,

$$
\begin{aligned}
&\mathbb{P}\{H(t,m)=-\infty\}\le C e^{-dt},\\
&\mathbb{E}\big(t v(\rho)-\rho m-H^+(t,m)\big)^+\le C w_n,\qquad
t\Delta_b(\rho)\le C_K b w_n .          \end{aligned} \tag{PuAmp}
$$

El primer aserto es la cota de acceso por Poisson, eligiendo las duraciones de modo que $m/t$ quede en un compacto interior de $(0,1)$. Para el último, en la primera situación usamos (SC) de [E] y $\ell(n)\le C_K\ell(1/b)$. En la segunda usamos (Pr) y en la tercera (ULoc) de [E].

La cota de primera media en el segundo caso resulta de (MedPu) y (ParPu). En el tercero se integra [E, (Con)] con $h=y t^{-1/3}$, desde $y$ mayor que una constante hasta un múltiplo pequeño de $t^{1/3}$. La cola es $C e^{-d y^3}$ a umbral $C y^2 t^{1/3}$, y después del último umbral se usa la cota determinista $Ct$ del déficit con $H^+$. En la primera situación se tiene $B_t\asymp w_n$ y $R_t\ge n+1$ en la notación de (Ses) con $e=1$, aumentando el múltiplo de la duración si hace falta. Para explicitar el paso de probabilidad a primera media en (ConSes), dejamos variar su parámetro $M$ desde una constante que domina todos los $M(t)$ hasta $C'\ell(t)$. En su prueba, el fallo en la losa $j$ cuesta a lo sumo $C\exp(-d M^2 p_*^{-j/12})$ con $p_*=1-\delta_0$ la razón geométrica de esa construcción. En efecto, donde se pagaba el denominador $\sqrt{\ell(t)}$ ya se tenía $p_*^{-j}\ge t^{1/4}$. El costo del último acceso es $O(e^{-d t^{1/5}})$. Por tanto la cola del déficit a umbral $CM^2 B_t$ es a lo sumo $C e^{-d' M^2}$ en ese rango. Se integra y se trata el resto por la cota determinista $Ct$ para $H^+$. Esto prueba (PuAmp).

### 14.2. Convexidad y recuperación en caso de falta de acceso

Sean $V,V^*$ los funcionales normalizados de [E, (BloA)] para $M_t$ y la transpuesta, con $V(e_i)=V^*(e_i)=1$ en los vectores unitarios. Ambos son convexos, monótonos y homogéneos. En particular, $V(x)=\mathbb{E}_\nu\max_i x_i W_{-i}$. Por (PuAmp) y Markov, para $|m-ct|\le n+1$,

$$
e^{-tP}\mathbb{E}(M_t)_{m0}\ge k_K>0.
$$

En efecto, con probabilidad al menos $1/2$ hay acceso con déficit a lo sumo $C w_n$, pues el múltiplo fijo en la duración se puede tomar grande y la entrada de la matriz tiene ley $e^{b[H(t,m)+\rho m]}$.

Con $I=[-n,n]\cap\mathbb{Z}$ y $j=-\lfloor ct\rfloor$, por la identidad propia y Jensen,

$$
1=e^{-tP}\mathbb{E} V(M_t e_j)
\ge V(e^{-tP}\mathbb{E} M_t e_j)\ge k_K V(\mathbf{1}_I).
$$

Para la transpuesta se toma $-j$. Se puede truncar a $I$ antes de Jensen. De [E, (BloA)] se concluye $A_b\ge k_K^2(2n+1)$. Se elige $n$ comparable con el miembro derecho de la línea correspondiente de (AmpN), con lo que $b w_n$ queda acotado.

Falta conservar el término uno en (OscNu) incluso cuando $b$ es arbitrariamente pequeño para $n$ fijo. Sea $U=\max_{i\in I}W_{-i}$ y elijamos según el perfil un ganador $i_*$ con desempate medible. Por lo anterior $\mathbb{E} U\le 1/k_K$. Con relojes independientes de este perfil,

$$
1=\mathbb{E}\max_i e^{-tP}(M_t)_{ij} W_{-i}.
$$

Si hay acceso de $j$ a $i_*$, evaluamos en $i_*$. La pérdida en primera media respecto de $U$ en ese evento es a lo sumo $C_K b w_n\mathbb{E} U$, por (PuAmp) condicionalmente al perfil y $1-e^{-x}\le x^+$. Cuando no hay acceso usamos el término vertical $i=j$, que vale al menos $e^{-tP}W_{-j}$. La pérdida media en este segundo evento es a lo sumo

$$
C e^{-dt}\big(\mathbb{E}|U-W_{-j}|+tP\,\mathbb{E} W_{-j}\big)\le C b t e^{-dt}.
$$

En efecto, por [E, (N4)] la esperanza de cada $|W_{i+1}-W_i|$ es a lo sumo $Cb$. Basta sumar sobre el intervalo de longitud $O(t)$ que une todos los sitios de $I$ a $-j$, y usar $P=O(b)$. Sumando los dos costos resulta (OscNu).

## 15. La escala de la interfaz caracteriza la cota de Bernstein

Volvemos a (CU). Las condiciones se entienden localmente uniformes en el intervalo abierto. Fijamos $2\le p\le3$, $L_b=b^{-(p+1)/2}$ y escribimos $A_b(r)$ para la amplitud, $\nu=\nu_{b,r}$ y $K_{1/2}(m)=\mathbb{E}_\nu\sqrt{W_m}$, $W_m=\exp(b[h_m+rm])$. Son equivalentes

1. la cota $\Delta_b(r)\le C b^p$,

2. la cota $A_b(r)\ge c L_b$,

3. la existencia de $\epsilon,\delta>0$ tales que $K_{1/2}(\lfloor\epsilon L_b\rfloor)\ge\delta$,

4. la existencia de $\epsilon,\delta>0$ tales que $d_{\mathrm{TV}}(\nu,(\tau_{\lfloor\epsilon L_b\rfloor})_*\nu)\le1-\delta$.

Para $p=3$ cada una equivale a (BEu). La condición de variación total pide solamente un solapamiento positivo en una separación, con constantes que pueden depender del compacto. La implicación de la segunda condición a la primera elimina los dos logaritmos de [E, (ExA)] bajo la regularidad uniforme de esta sección.

El primer punto implica el segundo y el cuarto por (AmpN) y (OscNu). Además $1-d_{\mathrm{TV}}=\mathbb{E}_\nu\min(1,W_{-m})\le K_{1/2}(m)$ por cambio de raíz, que da también $K_{1/2}(-m)=K_{1/2}(m)$. Para las dos implicaciones restantes haremos el argumento de la última separación en losas a la escala que selecciona la presión.

### 15.1. Selección con brecha en el semiparámetro

Si el primer punto falla, usamos la sucesión de (Esc). Podemos pedir además

$$
\Delta_{b/2}(r)\le 2^{-3/2}\Delta_b(r).
\tag{Gap}
$$

En efecto, si falla la condición en un maximizador con corte inferior $\beta$, reemplazamos $\beta$ por $\beta/2$ y maximizamos de nuevo. La cantidad maximizada aumenta por un factor al menos $2^{p-3/2}$ al probar con $b/2,r$. No se puede seguir indefinidamente, pues la cota cuadrática acota el máximo tras $j$ pasos por $C(\beta/2^j)^{2-p}$. Partiendo de una sucesión de máximos divergentes seguimos teniendo (Esc) y su control en $I_*$.

Mantenemos $M,t,H,R,c$ de (Esc), $N=\lceil R\rceil$, $P=P(b,r)$. Entonces $R/L_b=1/\sqrt m\to0$, con $m=\Delta_b(r)/b^p$ de (Esc). Afirmamos que en esta sucesión

$$
\boxed{A_b(r)\le C R,\qquad
K_{1/2}(k)\le C e^{-d |k|/R}\quad(k\in\mathbb{Z}).} \tag{SepBl}
$$

Las constantes no dependen del índice de la sucesión. Usaremos también $V(\mathbf{1}_I)\le C$ para todo bloque de $N$ sitios. Esto se sigue de la demostración de (AmpN) a tiempo $t$ por (Pu) y (ParPu). En efecto la pérdida de forma y el déficit con probabilidad al menos $1/2$ son $O(H)$ y $t\Delta_b=1$. Por consiguiente $\mathbb{E}_\nu\max_{i\in I}W_i\le C$.

### 15.2. La contracción para dos continuaciones disjuntas

Tomemos $s=B t$ con $B\ge1$ grande fijo. Dividimos cada corte de tiempo en bloques de $N$ sitios desplazados $\lfloor cs\rfloor$ sitios por losa. En la orientación de las matrices de [D], sea $Z_j$ el máximo de los pesos de una losa entre dos bloques cuya diferencia de índices es $j$, normalizado por $e^{-sP}$. Un peso de camino sin normalizar vale $e^{b(\text{premio}+r\,\text{desplazamiento})}$. Se puede usar también la lectura al revés desde el otro extremo con reflexión espacial. Las estimaciones siguientes son las mismas, pues en la representación física se libera el origen y el extremo final varía en un bloque de $N$ sitios. El signo de $j$ puede invertirse.

Para $l=1,2$, el argumento de (Sal) con prolongación por tiempo $t$ da

$$
\mathbb{E} Z_j^{1/l}\le C\exp\{s[\Delta_{b/l}(r)-\Delta_b(r)/l]\}.
$$

En la prolongación se paga $O(H)$ con probabilidad al menos $1/2$, y $t\Delta_{b/l}(r)=O(1)$. Cambiando la pendiente en la losa a $r\pm R/t$ según el signo del desplazamiento, como después de (Sal), tenemos además

$$
\mathbb{E} Z_j^{1/l}\le C e^{C B-|j|/l}.
$$

En efecto las dos pendientes pertenecen a $I_*$ y $t\Delta_{b/l}(r\pm R/t)\le C$ por selección y convexidad. El error en $c s$ por redondeo cuesta $O(1)$ en el exponente. Por (Gap), para $l=2$ la primera cota es $C e^{-(1/2-2^{-3/2})B}$. Por tanto, para cierto $d>0$ pequeño fijo y $B$ grande fijo,

$$
Q=\sum_j e^{d|j|}\mathbb{E}\sqrt{Z_j}<1/2,\qquad
D=\sum_j e^{d|j|}\sqrt{\mathbb{E} Z_j}<\infty                 \tag{DosBl}
$$

con una cota uniforme para $D$. Basta separar en $|j|\le C_1 B$ y su complemento, fijando primero $C_1$ grande y luego $d$ pequeño.

Si dos trayectorias en una losa usan listas disjuntas de marcas y sus incrementos de bloque son $j,j'$, la esperanza del máximo de la raíz del producto de sus pesos normalizados se acota por $\mathbb{E}\sqrt{Z_j}\mathbb{E}\sqrt{Z_{j'}}$. Para ello se integra la ocurrencia disjunta a los dos niveles positivos, como en [D, sección 1]. Más precisamente, la integral del indicador de que hay algún par disjunto que alcanza ambos niveles domina el máximo de los productos, ya que contiene el rectángulo de cualquier par admisible. Sin exigir disjunción se usa la cota $\sqrt{\mathbb{E} Z_j\mathbb{E} Z_{j'}}$ de Cauchy–Schwarz. Tras sumar sobre ambos incrementos con el peso exponencial de (DosBl), los dos costos son a lo sumo $Q^2$ y $D^2$, respectivamente.

### 15.3. Amplitud

Desde el sitio cero, sean $X_i^{(n)}$ los máximos de pesos normalizados al cabo de $n$ losas con destino en el bloque de índice $i$. Ponemos $a_n=\mathbb{E}\sum_i X_i^{(n)}$ y $a_0=1$. Se tiene $\mathbb{E}\max_i X_i^{(n)}\le1$ por supermultiplicatividad del momento del máximo. Para $i\ne j$, elegimos ganadores hacia los dos bloques. Cuando sus posiciones coinciden en una frontera de losas, se puede usar el mismo prefijo óptimo hasta esa posición, sin cambiar los premios. Elegimos la última losa en la que comparten una marca o coinciden en una de sus dos fronteras temporales. Si sólo coinciden al inicio de la primera losa, ésa es la elegida. Al compartir una marca se elige un prefijo común hasta justo antes de ella, por optimalidad. En la orientación física se toma la coincidencia justo después de la marca compartida, en su fila de llegada. Así se puede tomar el mismo sitio inicial en la losa elegida. En todas las posteriores las listas de marcas son disjuntas.

Si quedan $h$ losas después de la elegida, la contribución del prefijo común queda acotada por $X_l^{(n-1-h)}$ para cierto bloque $l$. La separación final en índices es a lo sumo la suma de los módulos de todos los incrementos desde $l$ en las dos ramas. Sumando en los bloques, usando la independencia entre losas y (DosBl), resulta

$$
\mathbb{E}\sum_{i\ne j}e^{d|i-j|}\sqrt{X_i^{(n)}X_j^{(n)}}
\le D^2\sum_{h=0}^{n-1}Q^{2h} a_{n-1-h}.
$$

Se ha acotado cada suceso de selección por la suma sobre las posibilidades deterministas. En particular no se condiciona la ley de los relojes a una separación elegida mirando el futuro. Para $L$ entero, los bloques hasta distancia $L$ del primero que maximiza suman a lo sumo $(2L+1)\max_i X_i^{(n)}$, y cada uno de los demás se acota por la raíz de su producto con ese máximo. Por tanto

$$
a_n\le2L+1+e^{-d L}D^2(1-Q^2)^{-1}\max_{0\le j<n}a_j .
$$

Eligiendo $L$ fijo grande e iterando, $\sup_n a_n\le C$. Como $e^{-nsP}B_{ns}(b,br)\le N a_n$, se obtiene la primera cota de (SepBl).

### 15.4. Afinidad

Por la identidad de evolución de la interfaz [E, (DosR)], $K_{1/2}(k)$ es la esperanza de la raíz del producto de los máximos de dos trayectorias con extremos prescritos a distancia $|k|$ al final de $n$ losas. Los pesos son los mismos normalizados que antes y se multiplican en el origen por $W_i$ de un perfil independiente. Usamos la orientación física con dicho perfil en el tiempo inicial. Sean $i_0,j_0$ los índices de los dos bloques finales. Tenemos $|i_0-j_0|\ge |k|/N-1$.

Si las trayectorias no se encuentran, sumamos hacia atrás sobre todos los incrementos. El peso medio de las dos entradas iniciales se acota por $C$ mediante Cauchy–Schwarz aplicado a la raíz del producto de los dos máximos de $W$ en los bloques iniciales. Se obtiene una cota $C Q^{2n}$, sin peso de separación. En el resto usamos la última losa de encuentro. Al comienzo de ella, el máximo normalizado sobre el bloque común, incluyendo toda la evolución anterior del perfil inicial, tiene esperanza a lo sumo $C$ por la identidad de evolución [E, (N1)] aplicada al máximo del bloque. La restricción a un prefijo común se puede hacer como antes. Sumando ahora desde los bloques finales hacia atrás, la coincidencia de los dos bloques de partida de la losa elegida implica

$$
|i_0-j_0|\le\sum_{\text{dos ramas}}|\text{incremento de bloque}|.
$$

Quitando después la restricción de coincidencia en la suma de los costos deterministas queda

$$
K_{1/2}(k)\le C Q^{2n}+
C e^{-d|i_0-j_0|}D^2\sum_{h=0}^{n-1}Q^{2h}.
$$

Hacemos $n\to\infty$ y obtenemos la segunda cota de (SepBl). Dado que $R/L_b\to0$, las dos cotas de (SepBl) contradicen respectivamente los puntos segundo y tercero. Esto termina la equivalencia.

### 15.5. Comparación de las constantes y del radio de solapamiento

Definamos $T_b(r)=\inf\{m\ge1:d_{\mathrm{TV}}(\nu,(\tau_m)_*\nu)\ge1/2\}$, finito por el decaimiento de $K_{1/2}$ en [E]. Con la notación de (Tres),

$$
\boxed{\liminf_{\substack{b\downarrow0\\r\to\rho}}b^2 A_b(r)
\ \asymp\ \liminf_{\substack{b\downarrow0\\r\to\rho}}b^2 T_b(r)
\ \asymp\ D_*^{-1/2}\ \asymp\ V_*^{-1}.}               \tag{Rad}
$$

Usamos el convenio $1/0=\infty$, $1/\infty=0$.

Para el minorante con $D_*<\infty$ fijemos $M>D_*$ y usemos en un entorno la cota $\Delta_a\le M a^3$. Tomemos

$$
t=\epsilon/(M b^3),\quad H=(Mt)^{1/3}=\epsilon^{1/3}/b,\quad
R=\sqrt{Ht}=\epsilon^{2/3}/(\sqrt M b^2).
$$

Por (Pu) en la versión asintótica de la sección 6 y (ParPu), el déficit medio en (PuAmp) para $n=\lfloor R\rfloor$ es a lo sumo $C H$, con $C$ independiente de $M$ para $b$ suficientemente pequeño. El costo $t\Delta_b$ es a lo sumo $\epsilon$. El argumento de Jensen en (AmpN) y (OscNu) da $A_b\ge kR$ y variación total a lo sumo $C\epsilon^{1/3}$ en todas las distancias hasta $n$. Fijamos $\epsilon$ pequeño y hacemos $M\downarrow D_*$.

Para $0<D_*<\infty$ elegimos $b\downarrow0,r\to\rho$ con $M_b=\Delta_b(r)/b^3\to D_*$. La razón en (Gap) es a lo sumo $1/8+o(1)$. La prueba de (SepBl) funciona en esta sucesión con $R=b^{-2}/\sqrt{M_b}$ y constantes uniformes en $D_*$. En efecto, se usa $\Delta_a\le2D_*a^3$ en un entorno fijo, y la uniformidad asintótica de la sección 6 en los puentes de duración proporcional a $1/(M_b b^3)$. Así $A_b\le C R$ y $K_{1/2}(\lceil C'R\rceil)<1/2$ con $C'$ fijo grande. Esto prueba las dos cotas superiores. Si $D_*=\infty$, un límite inferior estrictamente positivo en cualquiera de los dos casos daría en un entorno la segunda o la cuarta condición del principio de esta sección y por tanto $D_*<\infty$. Para $T_b$ basta tomar una separación estrictamente menor que la primera en que se alcanza el umbral. No se usa monotonía de la variación total.

## 16. Cotas de la interfaz uniformes en el parámetro pequeño

Suponemos (Q) en $\rho$ y ponemos, para $b>0$ pequeño,

$$
T=b^{-2}\ell(1/b),\quad B_s=\sqrt{s/\ell(s)},\quad
R_s=\sqrt{s B_s},\quad a_s=R_s/s,\quad
a_*=a_T\asymp\sqrt{b/\ell(1/b)} .
$$

Así $bB_T\asymp 1$, $b a_* R_T\asymp1$ y $T b^2/\ell(1/b)=1$. Denotemos por $\mu$ el equilibrio de densidad $\rho$, por $\nu$ la interfaz $\nu_{b,\rho}$ y por $I$ un intervalo de $m$ sitios que contiene el origen. Obtenemos

$$
\boxed{d_{\mathrm{TV}}(\nu_I,\mu_I)\le C m a_*.}                       \tag{TVN}
$$

Se observan los gradientes. Se usa aquí $D_n=(n^2/\ell(n))^{1/3}$, como en (EspD). Además, para $n\ne0$, $z\ge C a_* |n|$,

$$
\boxed{\mathbb{P}_\nu\{|h_n+\rho n|>z\}
\le C\exp\{-d\min(z,(z^3/|n|^2)\ell(|n|/z))\}.}           \tag{ColN}
$$

En comparación con [E, (N5) y (N6)], se suprime el factor polinómico en la cola, se mejora el umbral y se gana un factor logarítmico en (TVN). Los cambios de ley se hacen exclusivamente en la interfaz que existe a parámetro positivo.

### 16.1. El costo de una losa de relojes

Iniciamos el perfil a tiempo $-s$ con ley $\nu$ anclada en cero. Usamos las identidades (N1) de [E] y la ley $\mathbb{Q}_s^x$ de densidad

$$
M_s^x=\exp\{b(h_x(0)+\rho x)-sP(b,\rho)\}.
$$

En esta sección $M_s^x$ es un peso, no la martingala aditiva. La ley del perfil final reanclado en $x$ y trasladado a cero es $\nu$. La ley restringida a las últimas $l$ unidades de tiempo, para $l\le s$, tiene densidad $L_l^x=\mathbb{E}_\nu M_l^x$ en los relojes ordinarios. Aquí se promedia la entrada de la losa corta. Todo esto se sigue de (N1) como en [E, (N7)]. La distancia de variación total entre $\mathbb{Q}_s^x$ y $\mathbb{Q}_s^y$ es a lo sumo $C b|y-x|$, por (N4) aplicado al perfil final. Estas leyes también se pueden ampliar con fases uniformes independientes.

Fijemos un intervalo $J$ de longitud a lo sumo $2R_T+2$ y sea $M_{s,k}^x$ la versión de $M_s^x$ restringida a orígenes $i$ con $|x-i-cs|\ge k R_T$, con valor cero cuando no hay acceso. Para todo $p$ fijo, $1\le p<\infty$,

$$
\left\|\mathbb{E}_\nu \max_{x\in J} M_{s,k}^x\right\|_p
\le C_p e^{C_p s/T-d k},\qquad k\ge0 .        \tag{PesoN}
$$

La norma exterior es en los relojes. En efecto, partimos los orígenes en bloques de longitud $\lfloor R_T\rfloor$ a partir del centro de $J$ menos $cs$. Si $j$ indexa estos bloques hacia ambos lados, los admitidos satisfacen $|j|\ge k-C$. El máximo del peso inicial $e^{b(h_i(-s)+\rho i)}$ en cada bloque tiene media acotada por (OscNu), usando (N1) para trasladar el bloque. Para el premio de los relojes cambiamos la pendiente a $r'=\rho\pm a_*$ con el signo de $x-i-cs$, admitiendo ambos signos para los bloques centrales. Al volver a $\rho$ se paga en el exponente a lo sumo $C(1+s/T)-d|j|$ por (Q). Para las dos pendientes se tiene

$$
\left\|\exp\{b\max_{x\in J}(W_s^x(r')-sv(r'))\}
\right\|_p\le C_p e^{C_p s/T}.
$$

Basta prolongar por tiempo $T$ desde el extremo ganador hasta un extremo fijo como en (BloD), dividiendo $J$ en un número acotado de bloques si hace falta. Por (Pin) el costo a pendiente $r'$ es $O(B_T)$ con probabilidad condicional al menos $1/2$, y se usa (VentD) en el extremo fijo con parámetro $pb$. Sumando los bloques queda (PesoN).

**Cola espacial.** Para justificar (ColN) basta inicialmente $C a_* n\le z\le c_2 n$, con $n>0$, $c_2$ pequeño fijo. Usamos el encaje de (EspD) con $a=z/(4n)$, $s=C_3 n/a$ y los mismos parámetros fijos. Se puede suponer $s a^4\Lambda(a)$ suficientemente grande, donde $\Lambda(a)=\ell(1/a)$. Usamos $s_j=L_0^j s$, $a_j=\vartheta^j a$ y paramos en el último $J_*$ con $a_{J_*}\ge A a_*$, para $A$ grande fijo. En la ley $\mathbb{Q}_{s_{J_*}}^x$, cada fallo de comparación entre dos horizontes tiene probabilidad a lo sumo

$$
C\exp\{C s_{j+1}/T-d s_j a_j^4\Lambda(a_j)\}
\le C e^{-d' s_j a_j^4\Lambda(a_j)}
$$

por (PesoN) a $p=2$, $k=0$ y Cauchy–Schwarz. En efecto $a_j^4\Lambda(a_j)\ge c A^4/T$ para $b$ pequeño después de fijar $A$. Lo mismo vale para los premios de los dos extremos cortos y el desplazamiento de los comparadores finales, por (PosD) y (NegD).

A tiempo $u=s_{J_*}$ el origen ganador hacia $x$ en el perfil de la interfaz tiene desplazamiento a distancia de $cu$ a lo sumo $\kappa a_{J_*}u/4$ salvo probabilidad a lo sumo

$$
C\exp\{C u/T-d a_{J_*}u/R_T\}
\le C e^{-d_A u a_{J_*}^4\Lambda(a_{J_*})}.
$$

En efecto, en el fallo el peso de la raíz coincide con el restringido de (PesoN), y $A a_*\le a_{J_*}<A a_*/\vartheta$. Usamos aquí $R_T=T a_*$. Por cruce, con $y=x+n$, se obtiene en $\mathbb{Q}_{s_{J_*}}^x$ el mayorante de $h_x(0)-h_y(0)$ por la diferencia del comparador a pendiente $\rho+a$ del primer horizonte. Con raíz en $y$ se obtiene el minorante con $\rho-a$. La suma de los errores tiene orden $C e^{-d' s a^4\Lambda(a)}$. En el evento de excedencia superior el peso de $y$ no supera al de $x$, y en el inferior vale la relación opuesta. Se concluye como en [E, (N5)] para ambos signos de la posición. Para $z\ge c_2 n$ basta (N5), absorbiendo el factor polinómico. Esto prueba (ColN).

### 16.2. Discrepancias en una ventana transversal

Para $s$ grande, sea $J=[0,\lfloor R_s\rfloor]\cap\mathbb{Z}$. Escribimos $Y_s^r(i)$ para el gradiente final en $i$ desde $\lfloor-rj+U\rfloor$ a tiempo $-s$, con fase uniforme independiente. También se usará el perfil de equilibrio $\mu$ con los mismos relojes desde el pasado. Se tiene, para todo $p$ fijo,

$$
\left\|\sum_{i\in J}|Y_s^\rho(i)-\eta_i(0)|\right\|_p
\le C_p B_s .                           \tag{DisN}
$$

Explicamos el encaje simultáneo que permite usar la norma de la suma.

Fijemos $K\ge1$ grande. Para cada entero $k\ge1$ con $K k a_s\le a_0$, tomemos dos comparadores a pendientes $\rho\pm K k a_s$. Con probabilidad al menos $1-C_q k^{-q}$ para todo $q$ fijo, las dos condiciones siguientes se cumplen. Los óptimos de ambos perfiles centrales en los dos extremos de la ventana, incluyendo el vecino anterior del extremo izquierdo, tienen desplazamientos a distancia a lo sumo $k R_s$ de $cs$. Además el óptimo del comparador positivo en el extremo derecho tiene desplazamiento al menos $cs+4 k R_s$ y el del negativo en el extremo izquierdo ampliado a lo sumo $cs-4 k R_s$.

Para los perfiles lineales las cotas se siguen comparando premios en pendientes que difieren en un múltiplo pequeño de $k a_s$ y usando (Q), (PosD), (NegD). Para los comparadores se usa la comparación con $\rho$ y la cota inferior de (Q), tomando $\kappa K$ grande. Para la recta central se cambia la pendiente en $\pm\gamma k a_s$, $\gamma$ pequeña, para penalizar el desplazamiento. El costo del redondeo es acotado. Los exponentes $s(k a_s)^4\Lambda(k a_s)$ dominan una constante por $k^3$, pues $k\Lambda(k a_s)\ge\Lambda(a_s)$ para $k\ge1$. Basta probarlo para $k$ grande, aumentando las constantes en el resto.

Para la entrada de equilibrio, la misma penalización funciona. En detalle, para un extremo $x$, con fallo $C_q k^{-q}$ el premio a pendiente $\rho$ de cualquier origen $i$, sin el ruido inicial y tras centrar, es a lo sumo

$$
\tfrac18\gamma k^2 B_s-\gamma k a_s|x-i-cs|.
$$

El máximo sin ruido es al menos $-\gamma k^2 B_s/8$ con igual control del fallo. Para el ruido inicial anclado en $i_0=x-\lfloor cs\rfloor$ se tiene

$$
\left\|\max_{|i-i_0|\le n}|h_i(-s)-h_{i_0}(-s)+\rho(i-i_0)|\right\|_p
\le C_p D_n .                                  \tag{MaxN}
$$

Esto resulta de (MomD) por mallas diádicas, usando primero un momento $p$ grande. En el nivel $j$ el costo es a lo sumo $C_p 2^{j/p}D_{\lceil 2^{-j}n\rceil}$, sumable con total $O_p(D_n)$ porque $D_m/D_n\le C(m/n)^{1/2}$ para $1\le m\le n$. Además $D_{\lceil k R_s\rceil}\le C k^{2/3} B_s$. En el radio $2 k R_s$ acotamos entonces el ruido en módulo por $\gamma k^2 B_s/8$ y, en anillos exteriores diádicos, por $\gamma k a_s |i-i_0|/4$. El costo conjunto es $C_q k^{-q}$ por (MaxN) y Markov con un momento grande. Se obtiene la afirmación sobre los óptimos del equilibrio.

Elegimos siempre el origen más a la izquierda entre los ganadores. Es no decreciente con el extremo final por intercambio de tramos. Por tanto las comparaciones en los extremos de la ventana ordenan los orígenes de toda la ventana y los cruces dan, en cada sitio, el encaje de los dos gradientes centrales entre los dos comparadores. La suma de las diferencias en valor absoluto entre los centrales queda acotada por la suma con signo de las diferencias entre los comparadores. Esta última suma tiene norma en $L^p$ a lo sumo $C_p(1+k)^2 B_s$. En efecto telescopa a cuatro alturas. El término lineal es $O(k a_s R_s)$, el sesgo común a ambos extremos de cada comparador se cancela y, en las pendientes de la ventana de (Doo), la norma centrada es $O_p(B_s)$ usando el parámetro $1/B_s$. Si $K k a_s$ excede esa ventana, se tiene $k\ge s^{1/8}$ para $s$ grande y se absorbe el costo $O_p(\sqrt{s})$ de (Ent) de [C]. Se incluyen dos unidades por cada diferencia redondeada.

Usamos estas cotas en $k=2^j$ hasta el último valor admisible. En el primer éxito, el costo en norma $L^p$ se acota por la norma $L^{2p}$ de la suma de los comparadores multiplicada por la probabilidad del fallo precedente elevada a $1/(2p)$, omitiendo este factor en el primer nivel. Se suma eligiendo $q$ grande. En el fallo del último nivel basta el costo polinómico por (GradF), (MomD) y redondeo, pues el último $k$ es de orden $1/a_s$. Esto demuestra (DisN), también en cualquier intervalo de longitud a lo sumo un múltiplo fijo de $R_s$ por traslación y partición.

### 16.3. Cambio de ley en la última losa

Sea $Y=Y_T^\rho$ y usemos $J=[0,\lfloor R_T\rfloor]\cap\mathbb{Z}$. Para $i\in J$ distinguimos el error $\eta_i(0)>Y(i)$, que medimos bajo $\mathbb{Q}_T^{i-1}$, y el error $\eta_i(0)<Y(i)$, que medimos bajo $\mathbb{Q}_T^i$. En cada caso se considera el origen óptimo hacia la raíz elegida. Afirmamos que

$$
\sum_{i\in J}\big[\mathbb{Q}_T^{i-1}\{\eta_i(0)>Y(i)\}
+\mathbb{Q}_T^i\{\eta_i(0)<Y(i)\}\big]\le C B_T .  \tag{RaN}
$$

Para verlo agrupamos las raíces según la distancia del desplazamiento ganador a $cT$ en unidades de $R_T$, usando el intervalo $[k,k+1)$, $k\ge0$ entero. El número de errores de cada signo en este grupo se acota por una variable $D(k)$ que depende sólo de los relojes y las fases, con $\|D(k)\|_2\le C(1+k)^2 B_T$. En efecto, en el argumento de (DisN) usamos las escalas $k+1,2(k+1),4(k+1),\ldots$ hasta el último valor admisible. En cada una pedimos las condiciones de desplazamiento para la recta central y los dos comparadores, omitiendo toda condición sobre una segunda entrada central. Para la interfaz la condición necesaria ya vale por la clasificación en el grupo. En el primer éxito, para el error superior el camino de la interfaz hacia $i-1$ cruza al del comparador positivo hacia $i$. Por tanto $\eta_i(0)\le Y_T^{\rho+K l a_*}(i)$ si $l$ es la escala del éxito. Para el error inferior el camino de la interfaz hacia $i$ cruza al del comparador negativo hacia $i-1$ y da la cota opuesta. El gradiente de la recta central está entre los dos comparadores. Por integridad el número de errores de cada signo es entonces a lo sumo la suma de las diferencias entre los comparadores, que define $D(k)$ en ese caso. Ante fallo total usamos $|J|$, también si no había escala admisible. La norma anunciada se deduce por la misma suma geométrica que en (DisN). Si $k+1$ supera el límite admisible basta $|J|\le C(k+1) B_T$.

Al ponderar cada error por la densidad de la raíz correspondiente, su peso se acota por el máximo de $M_{T,k}^x$ sobre $x\in J\cup\{-1\}$. Como $D(k)$ no usa la entrada de la interfaz, aplicamos (PesoN) y Cauchy–Schwarz después de promediar esa entrada. El costo en la suma de (RaN) es a lo sumo $C(1+k)^2 B_T e^{-dk}$ para cada $k$. Sumando obtenemos (RaN).

Las probabilidades de cada signo en (RaN) son invariantes al trasladar simultáneamente el sitio y la raíz. Esto se sigue de (N1) de [E] aplicado al perfil inicial, junto con la traslación de los relojes y de las fases uniformes. En particular, cada probabilidad es $O(a_*)$. Podemos suponer $m a_*\le1$ pues en el resto (TVN) es trivial. Al volver a la raíz cero para cualquier sitio de $I$, el costo de variación total por (OscNu) aplicado al perfil final es $O(b D_{m+1})=O(a_*)$ ya que $D_{m+1}\le C a_*^{-2/3}$. Así

$$
\mathbb{Q}_T^0\{Y_I\ne\eta_I(0)\}\le C m a_* .            \tag{FinN}
$$

### 16.4. Transporte de observables locales entre los dos ambientes

Resta comparar el perfil redondeado $Y_T^\rho$ bajo los relojes inclinados y ordinarios. Para $s$ grande fijo o creciente, $s\le T$, y $J_s=[0,\lfloor R_s\rfloor]\cap\mathbb{Z}$, tenemos

$$
\left\|\max_{x\in J_s}|L_s^x-1|\right\|_{4/3}
\le C(b B_s)^{2/3}.          \tag{DenN}
$$

En efecto, la norma de orden cuatro es acotada por (PesoN). Para el control en primera media, el aporte superior se deduce de

$$
\mathbb{E}\max_{x\in J_s} L_s^x-1
\le \mathbb{E}\max_{x\in J_s} M_s^x-1
=\mathbb{E}_\nu\max_{x\in J_s}W_x-1\le C b B_s
$$

por (OscNu) y $D_{\lceil R_s\rceil}\asymp B_s$. Para el aporte inferior usamos

$$
L_s^x\ge \exp\{b W_s^x(\rho)-sP(b,\rho)\}.
$$

Se evalúa el máximo de la interfaz en el ganador de la recta determinado por los relojes, promediando después el peso inicial de media uno. Además

$$
\mathbb{E}\max_{x\in J_s}|W_s^x(\rho)-sv(\rho)|\le C B_s.
$$

En cero esto se sigue de (Doo) y (Ses). Para las diferencias espaciales se redondea a costo acotado y se usan (DisN) y (MaxN) a tiempo final por estacionariedad del equilibrio. Como $s\Delta_b(\rho)\le C b B_s$ para $s\le T$ por (VentD), queda $\mathbb{E}\max_{x\in J_s}(1-L_s^x)^+\le C b B_s$. Combinando ambas cotas y usando $\max|L-1|\le\max L-1+2(1-\min L)^+$ resulta el control de primera media. Interpolar con la norma de orden cuatro da (DenN).

Sea $F$ una función de los gradientes de $I$ acotada por uno en módulo y $U_s=F((Y_s^\rho)_I)-F((Y_{s/2}^\rho)_I)$. Usamos los mismos relojes e independientes fases uniformes en los distintos tiempos. Si $U_s^x$ indica la misma diferencia de funciones con el patrón observado en $I+x$, por traslación

$$
\mathbb{E}[(L_s^0-1)U_s]
=\frac{1}{|J_s|}\mathbb{E}\sum_{x\in J_s}(L_s^x-1)U_s^x .
$$

Por integridad y (DisN),

$$
\left\|\sum_{x\in J_s}|U_s^x|\right\|_4
\le 2\sum_{i\in I}
\left\|\sum_{x\in J_s}|Y_s^\rho(i+x)-Y_{s/2}^\rho(i+x)|\right\|_4
\le C m B_s .
$$

Aquí se intercala el mismo perfil de equilibrio a tiempo cero usando su construcción bilateral, y $R_{s/2}\asymp R_s$. De (DenN) y Hölder se obtiene

$$
|\mathbb{E}[(L_s^0-1)U_s]|\le C m a_s (bB_s)^{2/3}.
$$

Sumamos para $s=T,T/2,T/4,\ldots$ hasta una escala acotada fija, donde la comparación cuesta $O(b)$ por (N7) de [E]. La consistencia de las densidades permite telescopar. La suma es $O(m a_*)$ porque $a_s B_s^{2/3}=s^{1/12}\ell(s)^{-7/12}$ crece geométricamente en escalas diádicas suficientemente grandes y $b B_T\asymp1$. En relojes ordinarios la probabilidad de discrepancia en un sitio entre el perfil de duración $T$ y el equilibrio es $O(a_*)$ por (DisN), tras dividir por el número de sitios y usar la invariancia por traslación del acoplamiento con fase uniforme. Junto con (FinN) esto demuestra (TVN).

## 17. Una fórmula estática para la apertura mediante dos contactos

En esta sección sólo suponemos $b>0$, $\lambda=b\rho$ y $c_b=\partial_\lambda\Phi(b,\lambda)\in(0,1)$. Usamos la notación

$$
P=P(b,\rho)=\Phi(b,b\rho),\qquad j_b=\partial_1 P(b,\rho),\qquad
\mathcal{H}_b=bj_b-P,\qquad
A_b=\lim_{t\to\infty}e^{-tP}B_t(b,b\rho).
$$

La derivada en $b$ se toma manteniendo fija la pendiente. La cantidad $\mathcal{H}_b$ es el exceso de la tangente en el sentido $bj_b-P$. Veremos que coincide con una tasa de entropía. El objetivo es estimarla por un observable puramente espacial, calculado en una sola pendiente.

**Enunciado.** Tomemos dos perfiles independientes $h,h'$ de ley $\nu=\nu_{b,\rho}$, anclados en cero. Ponemos

$$
\begin{aligned}
W_i&=e^{bh_i+\lambda i},&
Y_i&=\max(W_i,e^\lambda W_{i-1}),\\
G&=\max_{i\in\mathbb{Z}}\{\max(h_i,h_{i-1})+h'_{-i}\},&
J&=1+\eta_0^++(\eta'_0)^+ .
\end{aligned}
$$

Sea $\mathbb{E}'$ la integración en el segundo perfil. Definimos

$$
V(Y)=\mathbb{E}' e^{bG},\qquad
R_b(h)=\frac1b \mathbb{E}'\big(e^{bJ}-e^{bG}\big)^+,\qquad
\alpha_b=\frac{\mathbb{E}_\nu[R_b(h)^2/V(Y)]}{\mathbb{E}_\nu R_b(h)}.
\tag{Cont}
$$

El evento de contacto es $G<J$. El cuadrado del numerador integra dos contactos en los que hay un perfil común y dos copias independientes del segundo. La normalización dentro de la esperanza es relevante.

Entonces, con $\psi(z)=(1+z)\log(1+z)-z$, se tiene

$$
\boxed{\begin{aligned}
\mathbb{E}_\nu R_b &= \frac{P e^{-b}(1+P)}{b A_b},\\
\mathcal{H}_b
&=\frac{P\,\mathbb{E}_\nu[V(Y)\psi(bR_b/V(Y))]}{b\,\mathbb{E}_\nu R_b},\\
\frac{bP}{2(1+P)}\alpha_b &\le \mathcal{H}_b
\le\frac{bP}2\alpha_b .
\end{aligned}}                                                  \tag{Ent}
$$

Aquí $0<\alpha_b\le P/b$. Las identidades de este enunciado no requieren hipótesis sobre los equilibrios espaciales originales.

Supongamos ahora $v'(\rho)\in(0,1)$ y hagamos $b\downarrow0$. El criterio resultante es

$$
\boxed{\displaystyle
\Delta_b(\rho)=(1+O(b))\,\frac{b v(\rho)}{2}
\int_0^b \alpha_a\,da .}        \tag{IntC}
$$

Para cada $p>1$ y $K>0$,

$$
\boxed{\displaystyle
\Delta_b(\rho)\sim K b^p
\quad\Longleftrightarrow\quad
\alpha_b\sim\frac{2(p-1)K}{v(\rho)}b^{p-2}.}                     \tag{EqC}
$$

La equivalencia sigue siendo válida con comparabilidad en lugar de equivalencias asintóticas. Así, bajo (Q), el objetivo $u_+(b)u_-(b)\asymp b^2$ equivale a $\alpha_b\asymp b$. Si además $v''(\rho)>0$ en el sentido del desarrollo de segundo orden, la constante buscada para la presión equivale a

$$
\frac{\alpha_b}{b}\longrightarrow
\frac{v''(\rho)\chi^2}{6v(\rho)} .
$$

**Cotas para el contacto.** Por convexidad $P(b,\rho)-2P(b/2,\rho)\le\mathcal{H}_b\le\Delta_{2b}(\rho)$, usando en la segunda desigualdad la secante entre $b$ y $2b$. De (PInf), con las elecciones de (Oct) y (Sex), y de (Ent), ya que $P(b,\rho)\asymp b$, resulta

$$
\begin{aligned}
k b^6\log(1/b)\le\alpha_b&\le C/\log(1/b) &&\text{bajo (Q)},\\
k b^4\le\alpha_b&\le C b &&\text{bajo (Q) y (BEu)} .
\end{aligned}
$$

En el segundo caso basta también (Q) y (PotE) con $p=3$, por la prueba de (VecB) de la sección 8 y la cota de presión en la pendiente central.

### 17.1. La medida estacionaria del proceso transformado

Usamos [D, secciones 1, 2 y 7] y la ley de grandes números de las dos pendientes (LeyP) de la nota sobre el límite singular. Por esta ley $W$ y $Y$ decrecen exponencialmente en ambos lados, con tasa que puede depender de $b$. Para vectores no negativos sumables $x$ escribimos $S(x)=\sum_i x_i$ y

$$
V(x)=\mathbb{E}'\max_i x_i W'_{-i}.
$$

Es la normalización $V^0$ de [D], con $V(e_0)=1$. De [D, (Com), (Aut), (As), (EspP) y (Rep)],

$$
\begin{gathered}
k_b S(x)\le V(x)\le S(x),\qquad
\mathbb{E} V(M_t x)=e^{tP}V(x),\\
e^{-tP}\mathbb{E} S(M_t x)\longrightarrow A_b V(x),\qquad
e^{-tP}\mathbb{E} S(M_t x)\le C_b S(x).                      \tag{VE}
\end{gathered}
$$

Las fórmulas se extienden de vectores de soporte finito a sumables por truncación, pues $|M_tx-M_ty|\le M_t|x-y|$ coordenada a coordenada. Los operadores $M_t$ actualizan en cada marca de $i$ mediante $T_i$, donde

$$
(T_i x)_i=e^b x_i,\qquad
(T_i x)_{i+1}=\max(x_{i+1},e^{b+\lambda}x_i).
$$

Las demás entradas no se modifican. El funcional $V$ es homogéneo de grado uno e invariante por traslación del argumento, por (Raiz) de [D].

El paso de $W$ a $Y$ convierte la evolución física de las alturas en esta evolución de salida. En una marca de $i$ se tiene $W_i\leftarrow e^bY_i$ y por tanto $Y\leftarrow T_iY$. Así $Y(t)=M_tY$ cuando se usan los mismos relojes. Sobre clases de vectores identificados por traslación y multiplicación por un escalar positivo, consideramos la transformación de Doob con densidad

$$
L_t(x)=e^{-tP} V(M_t x)/V(x)
$$

en los relojes hasta $t$, y con estado final la clase de $M_t x$. Es un semigrupo por (VE). Tomamos como representantes, por ejemplo, los que tienen el primer máximo en cero y ese máximo igual a uno.

Si $F$ es un funcional medible no negativo, homogéneo de grado uno e invariante por traslaciones, se cumple

$$
\mathbb{E}_{\nu,\mathrm{rel}}\frac{F(Y(t))}{S(W)}
=\mathbb{E}_{\nu,\mathrm{rel}}\frac{W_0(t)F(Y(t))}{S(W(t))}
=e^{tP}\mathbb{E}_\nu\frac{F(Y)}{S(W)} .                                \tag{MT}
$$

En la primera esperanza insertamos $1=\sum_i W_i(t)/S(W(t))$. En el término $i$ trasladamos los perfiles y relojes para poner $i$ en cero y dividimos ambos perfiles por $W_i(0)$. Por homogeneidad total de grado cero, la esperanza original de la función trasladada se calcula bajo la ley con densidad $W_{-i}(0)$, por cambio de raíz. Sumar en $i$ cancela el denominador $S(W)$. La segunda igualdad es (SemI) de [D]. Se permiten los observables no acotados por convergencia monótona.

Por consiguiente, una probabilidad estacionaria para el proceso transformado es la ley de la clase de $Y$ con peso

$$
\frac{V(Y)}{Z_b S(W)},\qquad
Z_b=\mathbb{E}_\nu\frac{V(Y)}{S(W)}.                  \tag{Pi}
$$

La denotamos por $\Pi_b$. Basta aplicar (MT) a $F$ igual a $V$ por cualquier observable de clase no negativo. Nótese que $S(W)\le S(Y)\le(1+e^\lambda)S(W)$, de modo que $0<Z_b<\infty$. Aplicando (MT) a $F=S$ y usando (VE) por convergencia dominada cuando $t\to\infty$, obtenemos

$$
A_b Z_b=\mathbb{E}_\nu \frac{S(Y)}{S(W)}=\mathbb{E}_\nu Y_0=e^{-b}(1+P).
\tag{ZC}
$$

La segunda igualdad usa el mismo cambio de raíz en cada sumando y la última es (N2) de la nota singular.

### 17.2. Entropía por unidad de tiempo

Para $x\ne0$ definimos

$$
D_i(x)=\frac{V(T_i x)-V(x)}{V(x)} .
$$

Se tiene $D_i\ge0$, $\sum_iD_i=P$ y $V(x)D_i(x)\le C_{b,\lambda}x_i$. Las dos primeras propiedades para soportes finitos son las del cálculo de (N7) de la nota singular. La última se sigue de la cota de Lipschitz de $V$ en norma uno y de las dos coordenadas modificadas por la marca. Esta cota permite pasar a soportes infinitos por convergencia dominada en la suma.

Bajo la ley transformada iniciada en $x$, cada reloj $i$ tiene intensidad predecible $1+D_i(M_{s-}x)$. En efecto la densidad martingala $L_s(x)$ salta con factor $1+D_i$ en sus marcas y basta compensar bajo la ley original, ponderando cada marca por el valor de la densidad inmediatamente posterior. El logaritmo de la densidad es la suma de los logaritmos de estos factores menos $tP$. Para precisar el paso al volumen infinito, la suma de los aumentos de masa en $[0,t]$ es finita casi seguramente por (VE) y monotonía. Cada coordenada cambia sólo en los relojes propios y del vecino anterior. La cota de Lipschitz de $V$ y la cota inferior $V(M_s x)\ge V(x)$ justifican entonces la suma de los saltos del logaritmo, sin parte continua salvo $-tP$.

Iniciando en $\Pi_b$, y denotando la esperanza transformada por $\mathbb{E}^{\mathrm{D}}$, obtenemos

$$
t^{-1}\mathbb{E}^{\mathrm{D}}_{\Pi_b}\log L_t
=\mathbb{E}_{\Pi_b}\sum_i\psi(D_i(x)).                   \tag{TC}
$$

En efecto, $\sum_i D_i=P$ compensa exactamente el término $-tP$ y la suma de las tasas es invariante por traslación y escala del perfil. Para cada estado inicial el miembro izquierdo correspondiente está entre cero y $P^2/2$.

Identificamos su límite temporal. Para todo $x$ de decrecimiento exponencial, $p>0$ fijo y $U_t=\log[V(M_tx)/V(x)]$,

$$
\limsup_{t\to\infty}t^{-1}\log\mathbb{E} e^{pU_t}
\le P(pb,\rho).                     \tag{MomC}
$$

Si $p\le1$, basta $V\le S$, la subaditividad de la potencia y $\sum_i x_i^p<\infty$. El mayorante es $V(x)^{-p}B_t(pb,p\lambda)\sum_i x_i^p$. Para $p>1$ se usa Minkowski sobre las columnas de $M_t$ y dentro de cada columna. Resulta un mayorante para $\|e^{U_t}\|_p$ igual a

$$
\frac{S(x)}{V(x)}
\sum_{k\ge0}\big(\mathbb{E} (M_t)_{k0}^p\big)^{1/p}.
$$

Hasta $C t$ basta acotar cada término por $B_t(pb,p\lambda)^{1/p}$. Después se usa Cauchy–Schwarz con $B_t(2pb,2p\lambda)$ y la probabilidad de acceso $\mathbb{P}\{\operatorname{Pois}(t)\ge k\}$. Ésta es a lo sumo $(et/k)^k$ para $k>t$ y hace despreciable la cola al elegir $C$ grande. Así se obtiene (MomC).

Para $\theta$ pequeño de ambos signos, por la densidad de Doob,

$$
\limsup_{t\to\infty}t^{-1}\log\mathbb{E}^{\mathrm{D}}_x e^{\theta U_t}
\le P((1+\theta)b,\rho)-P(b,\rho).
$$

Aplicamos Jensen para ambos signos y hacemos $\theta\to0$. La derivabilidad a $b>0$ da $t^{-1}\mathbb{E}_x^{\mathrm{D}}U_t\to b j_b$. Por la cota uniforme de entropía después de (TC) y convergencia dominada bajo $\Pi_b$ se concluye

$$
\mathcal{H}_b=\mathbb{E}_{\Pi_b}\sum_i\psi(D_i(x)).
\tag{DoobC}
$$

### 17.3. Reducción al sitio cero

Para cualquier función no negativa $\varphi$ con $\varphi(0)=0$, por (Pi) y cambio de raíz en cada término como en (MT),

$$
\mathbb{E}_{\Pi_b}\sum_i\varphi(D_i)
=Z_b^{-1}\mathbb{E}_\nu[V(Y)\varphi(D_0(Y))].
$$

Al aplicar $T_0$ al vector $Y$, el máximo que define $V$ pasa de $e^{bG}$ a $\max(e^{bG},e^{bJ})$. Por tanto $V(Y)D_0(Y)=bR_b(h)$. Usar $\varphi(z)=z$ y $\varphi=\psi$ da las dos identidades de (Ent) por (ZC) y (DoobC). Para las desigualdades integramos dos veces $(1+z)^{-1}$ entre cero y $D_0\le P$. La cota sobre $\alpha_b$ se sigue de $b R_b\le P V(Y)$.

Una interpretación equivalente usa dos elecciones independientes de un sitio, condicionalmente al mismo $x$ de ley $\Pi_b$, con probabilidades $p_i(x)=D_i(x)/P$. La probabilidad de coincidencia es exactamente

$$
\mathbb{E}_{\Pi_b}\sum_i p_i(x)^2
=\frac{b}{P}\alpha_b .              \tag{ColC}
$$

La elección usa el aumento relativo de la función propia al insertar una marca. No presupone unicidad de caminos óptimos.

**Paso al límite singular.** Como $(P(b,\rho)/b)'=\mathcal{H}_b/b^2$, $P(b,\rho)/b=v(\rho)+O(b)$ y $\alpha_b\le P/b$, la integración de (Ent) entre cero y $b$ da (IntC). La función $\alpha_b$ es medible. En efecto las probabilidades cilíndricas de $\nu$ se obtienen como límites de las construcciones a tiempo finito de [D], y los máximos e integraciones en (Cont) son medibles en ese núcleo.

Si $\Delta_b\sim Kb^p$ la convexidad en $b$ da $\partial_b\Delta_b\sim pK b^{p-1}$, por las secantes a $(1\pm\epsilon)b$. De ahí $\mathcal{H}_b\sim(p-1)K b^p$ y (Ent) da el sentido directo de (EqC). El recíproco es (IntC). Para comparabilidad el único detalle adicional es la cota inferior de $\mathcal{H}_b$. Si $k b^p\le\Delta_b\le K b^p$, tomamos $\delta\in(0,1)$ tal que $K\delta^{p-1}<k/2$. Por convexidad,

$$
\mathcal{H}_b=b\,\partial_b\Delta_b-\Delta_b
\ge \frac{\delta\Delta_b-\Delta_{\delta b}}{1-\delta}
\ge\frac{\delta k}{2(1-\delta)}b^p .
$$

La cota superior usa la secante hasta $2b$. Esto completa la demostración.

Bajo (Q), con las dos pendientes de (LeyP), obtenemos también

$$
\boxed{\displaystyle
u_+(b)u_-(b)\asymp b\alpha_b+\int_0^b\alpha_a\,da .}           \tag{AperC}
$$

En efecto (CorrP) identifica el producto, salvo constantes, con $j_b-v(\rho)=(\mathcal{H}_b+\Delta_b)/b$. Si $v''(\rho)>0$ existe en el sentido del desarrollo puntual, el cociente del miembro izquierdo por el derecho en (AperC) tiende a $v(\rho)/v''(\rho)$. El ahorro logarítmico (SC) implica ya $\alpha_b=O(1/\log(1/b))$, pues $\mathcal{H}_b\le\Delta_{2b}$. La cota $\alpha_b\asymp b$ sigue abierta bajo (Q) sola.

## 18. Equilibrios observados lejos de la raíz

Fijamos $b>0,\lambda=b\rho$, $0<c_b=\Phi_\lambda(b,\lambda)<1$. En esta sección $\nu=\nu_{b,\rho}$, $u_\pm$ son las aperturas de (LeyP) y

$$
r_\sigma=\rho+\sigma u_\sigma,
\qquad \sigma=\pm1 .
$$

Estas dos densidades se identificaron antes por la ley de grandes números espacial de la interfaz. Damos una interpretación local.

**Teorema.** Sea $r=r_\sigma$. Supongamos que $v$ no es afín en ningún segmento no degenerado que tenga a $r$ como extremo. Entonces existe el equilibrio de densidad determinista $r$ y, para cualquier intervalo finito de enteros $I$,

$$
\mathcal{L}_\nu\big((\eta_{\sigma m+i})_{i\in I}\big)
\xrightarrow[m\to\infty]{\mathrm{TV}}(\mu_r)_I .        \tag{EqL}
$$

Más generalmente, para cualquier lista finita de puntos reales distintos no nulos $z_j$, las ventanas fijas trasladadas a $\lfloor m z_j\rfloor$ convergen conjuntamente en variación total al producto de los equilibrios de las densidades correspondientes, suponiendo la condición indicada en cada lado utilizado. Se puede agregar una ventana fija en el origen, con ley límite la de $\nu$ en esa ventana, independiente de las demás. El enunciado se refiere a $b$ fijo. No proporciona uniformidad al hacer $b\downarrow0$.

**Una última losa sin inclinación cerca de cada observación.** Fijamos una constante $K\ge4$ suficientemente grande según $b,\lambda$. Escribimos $y_j=\lfloor m z_j\rfloor$ y $s=\delta m$ con $\delta>0$ fija pequeña. Iniciamos en tiempo $-s$ con perfil de ley $\nu$ anclado en cero y usamos la ley de densidad

$$
e^{b h_0(0)-sP(b,\rho)}
$$

respecto de los relojes ordinarios y ese perfil. Por (SemI) el perfil final reanclado tiene ley $\nu$. Bajo esta ley, en los dominios de filas $[y_j-2Ks,y_j+2Ks]$ los relojes de la losa se pueden sustituir simultáneamente por relojes ordinarios independientes entre dominios, independientes además de la ventana final en el origen, con error de variación total $O(e^{-k s})$.

En efecto tomamos $\delta$ de modo que los dominios sean disjuntos y queden separados de $[-2Ks,2Ks]$. El evento de que algún cono inverso desde los sitios de la ventana fija central, incluyendo el cero y los adyacentes necesarios, alcance desplazamiento mayor que $Ks$ tiene probabilidad $O(e^{-ks})$ también bajo el peso. Para verlo, sea $D$ el mayor número de marcas cobrables desde cero. Condicionalmente a los relojes, el promedio del peso en el perfil inicial está acotado por

$$
e^{-sP}(D+1)e^{(b+|\lambda|)D}
$$

por (Raiz). En detalle, el segundo momento del mayorante es $O(e^{C_{b,\lambda}s})$ para $s$ grande por $\mathbb{P}(D\ge l)\le(2s)^l/l!$. La probabilidad ordinaria de exceder desplazamiento $K s$ se acota por la cola de Poisson con tasa de decaimiento arbitrariamente grande eligiendo $K$. Cauchy–Schwarz da el error anunciado. Restringido al buen evento, éste, el peso y la ventana central son medibles en el perfil inicial y los relojes centrales. Los dominios alejados quedan independientes y con su ley original. Quitar la restricción cambia la ley en variación total a lo sumo en la probabilidad de fallo.

**Los desplazamientos en los dominios alejados.** Consideramos uno de los centros $y=y_j$ y la pendiente $r$ de su lado. Por (LeyP), en toda ventana de radio $2Ks$ alrededor de $y$ se tiene, en probabilidad,

$$
\sup_{k,l\text{ en la ventana}}
|h_k(0)-h_l(0)+r(k-l)|=o_{\mathbb{P}}(s).
$$

Para toda tolerancia fija multiplicada por $s$ el fallo es exponencial en $s$ por la versión con tasa de (LeyP), puesto que todos los índices tienen el mismo signo y módulo comparable a $m$.

Sea $x$ un sitio de la ventana fija de observación trasladada a $y$, o su vecino anterior. Escribimos $A_s(i,x)$ para el premio en esta losa. Con probabilidad tendiente a uno todo origen ganador $i$ de $h_x(0)$ está en $[x-Ks,x]$ por la cota de desplazamiento en relojes ordinarios. Para cada tal origen

$$
A_s(i,x)+r(x-i)\ge s v(r)-o_{\mathbb{P}}(s) .            \tag{OptL}
$$

En efecto, para cualquier $0<d<1$ ponemos $k=i+\lfloor ds\rfloor$. La optimalidad hacia $x$ y la comparación con el mismo origen hacia $k$ dan

$$
A_s(i,x)+r(x-i)\ge A_s(i,k)+r(k-i)
+h_x(0)-h_k(0)+r(x-k).
$$

Por la concentración puntual de [C], el primer premio más su término lineal es al menos $s[g(d)+rd]-o_{\mathbb{P}}(s)$ simultáneamente para los $O(s)$ orígenes candidatos. Estos tramos sólo consultan los relojes en el dominio ordinario. Aproximamos $v(r)=\sup_{0<d<1}(g(d)+rd)$ con un único $d$ fijo para cada tolerancia. Esto prueba (OptL), con fallo exponencial a tolerancia fija.

**Comparación y límite.** Para $a>0$ fijo comparamos los desplazamientos de los óptimos anteriores con los obtenidos desde los perfiles enteros $\lfloor-(r\pm a)i+U\rfloor$, donde $U$ es uniforme en $[0,1)$ independiente. Podemos agregar el perfil a $r$ a la familia intermedia. Por (Gauss) de [C] los máximos lineales en $r,r\pm a/2,r\pm a$ tienen error $o_{\mathbb{P}}(s)$ respecto de $s v$ después de añadir la corrección lineal en el extremo, con error de redondeo de a lo sumo uno. Se restringen al dominio correspondiente, pues el fallo del cono ordinario cuesta $O(e^{-ks})$. Por (OptL), comparando con las pendientes $r\pm a/2$, todo desplazamiento intermedio dividido por $s$ queda, salvo $o_{\mathbb{P}}(1)$, en

$$
\left[\frac{v(r)-v(r-a/2)}{a/2},
\frac{v(r+a/2)-v(r)}{a/2}\right].
$$

Los desplazamientos desde $r-a$ quedan por debajo de la secante en $[r-a,r-a/2]$ salvo $o_{\mathbb{P}}(1)$, y los de $r+a$ por encima de la secante en $[r+a/2,r+a]$ con el mismo error. Hay separación estricta por la hipótesis sobre los segmentos afines. En consecuencia los intercambios de colas en cruces de trayectorias dan simultáneamente, con probabilidad tendiente a uno,

$$
Y_s^{r-a}(x)\le\min\{\eta_x(0),Y_s^r(x)\}\le\max\{\eta_x(0),Y_s^r(x)\}\le Y_s^{r+a}(x)
$$

para todos los gradientes de la ventana, donde $Y$ denota el gradiente evolucionado desde el perfil redondeado correspondiente. La notación significa que ambos gradientes intermedios quedan entre las mismas cotas. Los comparadores pueden construirse con relojes independientes entre ventanas prolongados al retículo entero, con el error de cono ya indicado.

En relojes ordinarios la diferencia entre los comparadores extremos es entera y tiene media $2a$ por invariancia espacial con fase uniforme. Su parte negativa tiene media $o(1)$ por el cruce entre ellos con fallo exponencial y los segundos momentos de orden $O((1+s)^2)$. Así, la probabilidad de discrepancia en un sitio es a lo sumo $2a+o(1)$. Esto compara la ventana de la interfaz con la del perfil redondeado a $r$, con error de variación total a lo sumo $2a|I|+o(1)$.

Para identificar el límite de ese último perfil, toda pendiente de apoyo de $v$ en $r$ es interior y hace de $r$ el único minimizador por la condición sobre segmentos afines y $0\le v'\le1$ donde exista la derivada. Por [A] existe $\mu_r$. Iniciando la misma losa desde $\mu_r$ con relojes ordinarios se repite la comparación. Esta vez la linealidad final a error $o_{\mathbb{P}}(s)$ en ventanas de radio $2Ks$ alrededor del sitio observado se sigue directamente de la densidad determinista, estacionariedad y traslación. No se necesita tasa, pues para la parte negativa de la diferencia entre comparadores sólo se usan los perfiles redondeados. Resulta la misma cota de distancia para $\mu_r$ y el perfil a $r$. Al dejar $m\to\infty$ y después $a\to0$ se obtiene (EqL). La construcción por dominios independientes y una unión finita de errores dan el enunciado conjunto.

## 19. Afinidad con error acotado y bifurcación de trayectorias

Mantenemos fijos $b>0,\lambda=b\rho$, con $0<\partial_\lambda\Phi(b,\lambda)<1$. Sean $\nu=\nu_{b,\rho}$, $W_i=e^{bh_i+\lambda i}$ y $P=\Phi(b,\lambda)$. Recordamos la notación de (Afin) de la nota singular. Para $0<q<1$, ponemos $a_-=1-q$, $a_+=q$ y

$$
b_\pm=a_\pm b,\qquad \lambda_\pm=a_\pm\lambda\pm d_q,
\quad \phi_\pm=\Phi(b_\pm,\lambda_\pm),\qquad
\phi_-+\phi_+=P ,
$$

donde $d_q$ es la única raíz positiva de la última ecuación. Las velocidades son $c_\pm=\partial_\lambda\Phi(b_\pm,\lambda_\pm)$ y $\ell_q=c_+-c_->0$.

**Teorema.** Para todo compacto $J\subset(0,1)$ existe $C=C(b,\lambda,J)$ tal que, para todo $m\ge0$ entero y $q\in J$,

$$
\boxed{\qquad C^{-1}\le e^{m d_q} K_q(m)\le C,\qquad
K_q(m)=\mathbb{E}_\nu W_m^q .\qquad}                  \tag{AfF}
$$

Esto refuerza la determinación del exponente espacial de (Afin). Las constantes no se controlan aquí cuando $b\downarrow0$ o $q$ se acerca a los extremos.

En particular, bajo la probabilidad $\nu_{q,m}$ de densidad $W_m^q/K_q(m)$ respecto de $\nu$, si $S_m=h_0-h_m$, se tiene

$$
\boxed{\displaystyle
\nu_{q,m}\left\{\left|S_m-m\left(\rho+\frac{d'_q}{b}\right)\right|>z\right\}
\le C e^{-k\min(z^2/m,z)},\qquad m\ge1,\quad z\ge0 .}        \tag{BEI}
$$

En efecto, el logaritmo del momento de la variable centrada a parámetro $s$ se acota por

$$
C+m\big[d_q-d_{q-s/b}-(s/b)d'_q\big]\le C+C'ms^2
$$

para $|s|$ suficientemente pequeño, usando (AfF) en un compacto algo mayor y la analiticidad de $d_q$. Chernoff con ambos signos da (BEI). Si se centra en la media verdadera el logaritmo del momento queda acotado por $C''m s^2$ para $|s|\le s_0$ sin término aditivo. En efecto, para $|s|\sqrt m\ge1$ se absorben la constante y el cambio de centro de orden $\sqrt m$. Para los restantes parámetros basta Taylor de orden dos y la cota (BEI), que da un momento exponencial uniforme del módulo dividido por $\sqrt m$ a un parámetro positivo fijo. En la zona intermedia entre ese parámetro y uno se usa la primera estimación aumentando la constante.

Esta cota es para las dos raíces de la interfaz con una inclinación estrictamente interior. El intervalo de suma es el mismo que se usa para el cambio de ley. No da por sí sola (BEu) en el equilibrio.

### 19.1. Un potencial para la diferencia de dos desplazamientos

Sea $M_t^\sigma$ la matriz de salida de [D] con parámetros $(b_\sigma,\lambda_\sigma)$ para $\sigma\in\{-,+\}$. Definimos las masas

$$
p_{\sigma,t}(k)=e^{-t\phi_\sigma}\mathbb{E} (M_t^\sigma)_{k0},\qquad
G(l)=\sum_{n\ge0}\sum_{i\in\mathbb{Z}}p_{-,n}(i)p_{+,n}(i+l).
$$

Los índices $n$ de esta suma son tiempos enteros. Cada masa individual se anula para desplazamientos negativos y tiene suma acotada por (As) de [D]. Demostraremos que, con $R$ fijo suficientemente grande,

$$
\sup_{l\in\mathbb{Z}}G(l)<\infty,\qquad
\inf_{l\ge0}\sum_{|k-l|\le R}G(k)>0.                            \tag{PotI}
$$

Las cotas pueden elegirse uniformemente para $q\in J$.

Para $z$ complejo cerca de cero escribimos

$$
L(z)=\Phi(b_-,\lambda_- -z)+\Phi(b_+,\lambda_+ +z)-P.
$$

Entonces $L(0)=0$, $L'(0)=\ell_q>0$. Por la prolongación local de (As), para tiempo entero,

$$
\sum_{i,j}p_{-,n}(i)p_{+,n}(j)e^{z(j-i)}
=e^{nL(z)}[A(z)+O(e^{-a n})],
$$

con $A$ holomorfa, $A(0)>0$, y error uniforme en un disco suficientemente pequeño. Para justificar esta versión, la prueba de analiticidad en [D, sección 3] da convergencia exponencial uniforme de los cocientes consecutivos de $B_n$ a $e^\Phi$ en un entorno complejo, con cocientes bien definidos para $n$ grande. Los productos de esos cocientes divididos por su límite dan por tanto convergencia exponencial uniforme de $B_n e^{-n\Phi}$ hacia una función holomorfa. Se aplica a ambos factores y se usa un recubrimiento finito de los parámetros reales en cuestión.

Para $z$ en ese disco con $\Re z<0$, la suma en $n$ converge absolutamente por la cota en $\Re z$. En efecto $L(\Re z)<0$ y $\Re L(z)\le L(\Re z)$ por el módulo de los momentos. Así

$$
\sum_l G(l)e^{zl}
=\frac{A(z)}{1-e^{L(z)}}+\text{función holomorfa}
=\frac{A(0)/\ell_q}{1-e^z}+D(z),                   \tag{Pol}
$$

con $D$ holomorfa en un disco menor. No hace falta prolongar a todo el círculo de frecuencias.

Tomamos una sucesión $f$ no negativa de decrecimiento más rápido que cualquier potencia, con $f(0)>0$, cuya transformada de Fourier en el círculo sea suave y esté soportada en ese último arco alrededor de cero. Basta elevar al cuadrado los coeficientes de Fourier de una función suave, par y no negativa con soporte de la mitad del tamaño. En (Pol) tomamos $z=-\epsilon+\mathrm{i}\theta$, multiplicamos por la transformada de $f$ y extraemos el coeficiente de índice $m$. Al enviar $\epsilon\downarrow0$ resulta

$$
\sum_l G(l)f(m-l)
=\frac{A(0)}{\ell_q}\sum_{l\ge0} f(m-l)+O((1+|m|)^{-2}).
$$

El paso al límite en índices positivos es monótono y en los negativos se domina con cualquier $\epsilon$ pequeño fijo. El error se obtiene por dos integraciones por partes en el producto con $D$, uniformemente en el compacto de parámetros. El término de índice $m$ y $f(0)>0$ dan el primer resultado de (PotI). La suma completa tiende a un límite positivo para $m\to+\infty$. Por el primer resultado se puede cortar la convolución a distancia $R$ con error uniformemente pequeño, dando el segundo resultado para $m$ grande. Para los índices restantes basta aumentar $R$ ya que $G(0)\ge1$.

También vale

$$
\sup_l \int_0^\infty\sum_i p_{-,s}(i)p_{+,s}(i+l)\,ds<\infty .  \tag{PotT}
$$

En efecto $p_{\sigma,n+u}\le p_{\sigma,n}*p_{\sigma,u}$ por composición y máximo acotado por suma. Integrar $0\le u\le1$ y usar (PotI) da el resultado.

### 19.2. Cota superior y última separación

Usamos la prueba de (Afin) con las dos trayectorias que terminan en $0$ y $m>0$. Recordemos el paso. Se evoluciona $\nu$ durante $t$ y se pondera por

$$
e^{-tP}W_0(t)^{1-q}W_m(t)^q .
$$

La masa de esta medida es $K_q(m)$. Las trayectorias que nunca se encuentran tienen contribución tendiente a cero a $m$ fijo, por BK y la brecha estricta $\Phi(b,\lambda)-\sum_\sigma\Phi(a_\sigma b,a_\sigma\lambda)>0$. En el resto, si la separación final ocurre a distancia temporal $s$ del final y en la fila $i$, la marca en $i+1$ deja a una trayectoria en $i$ y manda a la otra a $i+1$. Las continuaciones tienen certificados disjuntos. Por Mecke, (DosR) de la nota singular y BK en los dos premios, la masa correspondiente, multiplicada por $e^{m d_q}$, se acota por

$$
e^{q(b+\lambda)+d_q}
p_{-,s}(-i)p_{+,s}(m-i-1)\,ds .                    \tag{SepT}
$$

Aquí se ha efectuado el cambio exacto de pendientes a $\lambda_\pm$. Los exponentes temporales se cancelan por la definición de $d_q$. Al sumar en $i$ e integrar en $s$ se obtiene la cota superior de (AfF) por (PotT).

### 19.3. El minorante por dos procesos de Doob independientes

Escribimos $d=d_q$. Para cada signo, denotemos por $V_\sigma$ la función propia de (VE) para los parámetros $(b_\sigma,\lambda_\sigma)$ con $V_\sigma(e_i)=1$. Aquí usamos sólo la construcción por columnas y (Com) de [D]. Se permite que alguna de las dos velocidades exceda uno. Para perfiles $x,y$ no negativos no nulos de soporte finito definimos

$$
F(x,y)=
\frac{\displaystyle\mathbb{E}_\nu
\left[\max_i x_i e^{di}W_{-i}^{1-q}\,
\max_j y_j e^{-dj}W_{-j}^{q}\right]}
{V_-(x)V_+(y)} .
$$

En particular $F(e_0,e_{-m})=e^{dm}K_q(m)$. Consideramos ahora dos cadenas a pasos de tiempo uno, con perfiles sin identificar traslaciones. Se aplica en cada cadena la transformación de Doob de (VE) con sus propios parámetros y relojes independientes. Entonces $F$ es superarmónica para el producto,

$$
F(x,y)\ge \mathbb{E}^{\mathrm{D}}_{x,y} F(X_1,Y_1).
\tag{SupH}
$$

En efecto, evolucionar la interfaz durante una unidad con los mismos relojes para los dos máximos multiplica la esperanza del numerador por $e^P$, por homogeneidad de grado uno en $W$ y (SemI). Al pasar la evolución a los dos vectores por dualidad, mover $e^{di}$ fuera de la entrada en cada índice de llegada resta $d$ al primer parámetro espacial y mover $e^{-dj}$ suma $d$ al segundo. Se obtienen $M_1^- x,M_1^+y$ con los mismos relojes. Para cada perfil de interfaz ambos máximos son crecientes en las marcas, luego por Harris su producto tiene esperanza mayor o igual que con relojes independientes. Finalmente $e^{-P}=e^{-\phi_-}e^{-\phi_+}$ compensa las dos transformaciones de Doob. Esto demuestra (SupH).

Para el $R$ de (PotI) consideramos

$$
U(x,y)=\sum_{|i-j|\le R}
\frac{x_i}{V_-(x)}\frac{y_j}{V_+(y)} .
$$

Por la definición de las cadenas y (PotI),

$$
\mathbb{E}^{\mathrm{D}}_{e_0,e_{-m}}\sum_{n\ge0}U(X_n,Y_n)\ge k_0>0,\qquad
\sup_{x,y}\mathbb{E}^{\mathrm{D}}_{x,y}\sum_{n\ge0}U(X_n,Y_n)\le C_0.          \tag{Oc}
$$

En efecto, para masas unitarias en $i,j$ el resultado es exactamente la suma de $G$ en el intervalo de radio $R$ alrededor de $i-j$. Para otros perfiles se acota cada máximo de columnas por la suma y se usan $S(x)/V_-(x), S(y)/V_+(y)\le C$. Los perfiles pueden conservar su escala original porque en los observables se divide por sus funciones propias.

Necesitamos verificar que una parte del tiempo de ocupación ponderado se obtiene sobre pares de entradas de tamaño apreciable. Para cualquiera de las dos cadenas, desde $e_0$ y con $x=M_n^\sigma e_0$, pongamos

$$
a_{\sigma,n}(i)=e^{-n\phi_\sigma}
\sum_j\mathbb{E}\sqrt{x_i x_j}.
$$

Tenemos, para todos los desplazamientos $l$,

$$
\sum_{n\ge0}\sum_i a_{-,n}(i)p_{+,n}(i+l)\le C_1,\qquad
\sum_{n\ge0}\sum_i p_{-,n}(i)a_{+,n}(i+l)\le C_1 .              \tag{Oc2}
$$

Para comprobarlo aplicamos la estimación por última marca común de (Par) en la nota singular, esta vez dejando fijo un destino y sumando sobre el otro. En la orientación de $M^\sigma$ las dos continuaciones parten de $k$ y $k+1$, donde $k$ era la fila de la última marca común. El término diagonal da $p_{\sigma,n}$ y los otros dos órdenes dan

$$
a_{\sigma,n}\le p_{\sigma,n}
+\int_0^n p_{\sigma,n-u}*C_{\sigma,u}\,du ,
\qquad \|C_{\sigma,u}\|_1\le C e^{-\gamma u}.
$$

En detalle, escribiendo $l_u(j)=\mathbb{E}\sqrt{(M_u^\sigma)_{j0}}$, puede tomarse

$$
C_{\sigma,u}(j)=e^{b_\sigma+\lambda_\sigma/2-u\phi_\sigma}
[l_u(j)+l_u(j-1)]\sum_k l_u(k).
$$

La norma decrece exponencialmente por (As) y la brecha estricta $\phi_\sigma-2\Phi(b_\sigma/2,\lambda_\sigma/2)>0$. Para $u$ fijo escribimos $n=l'+\lceil u\rceil$. Acotamos $p_{\sigma,n-u}$ por la convolución a tiempos $l'$ y $\lceil u\rceil-u$, y la otra masa $p_{-\sigma,n}$ por la convolución a tiempos $l'$ y $\lceil u\rceil$. Al sumar en $l'\ge0$, (PotI) acota el resultado por una constante por $\|C_{\sigma,u}\|_1$, pues las masas de los factores restantes están uniformemente acotadas. Integrar en $u$ prueba (Oc2) en ambas orientaciones.

Sea $U_\epsilon$ la suma de (Oc) que conserva sólo los pares para los que ambas entradas normalizadas son al menos $\epsilon$. Como $V_\sigma(x)\le S(x)$,

$$
\frac{x_i}{V_\sigma(x)}\mathbf{1}_{\{x_i<\epsilon V_\sigma(x)\}}
\le \sqrt\epsilon\sum_j\frac{\sqrt{x_i x_j}}{V_\sigma(x)} .
$$

Por la densidad de Doob en cada tiempo y (Oc2), el costo total esperado de retirar los demás pares desde $(e_0,e_{-m})$ es a lo sumo $C_R\sqrt\epsilon$. Fijamos $\epsilon$ pequeño para que la esperanza de la suma de los $U_\epsilon$ sea al menos $k_0/2$. En el primer instante entero $\tau$ en que $U_\epsilon>0$, la esperanza de ocupación restante incluyendo ese instante es a lo sumo $C_0$ por (Oc) y Markov fuerte. Así

$$
\mathbb{P}^{\mathrm{D}}_{e_0,e_{-m}}\{\tau<\infty\}
\ge k_0/(2C_0).
$$

Cuando hay encuentro de dos entradas normalizadas de tamaño al menos $\epsilon$ a distancia a lo sumo $R$, evaluarlas en los dos máximos de $F$ da

$$
F(X_\tau,Y_\tau)\ge
\epsilon^2 e^{-dR}\min_{|l|\le R} K_q(l)>0 .
$$

La cota es uniforme en $q\in J$ por positividad, continuidad y finitud del conjunto de índices. Aplicamos (SupH) hasta $\tau\wedge n$ y conservamos sólo $\tau\le n$. Al dejar $n\to\infty$ obtenemos la cota inferior de (AfF).

### 19.4. Una versión uniforme al acercarse al límite singular

La constante de (AfF) usa estimaciones a parámetros fijos. Para $b$ pequeño damos otra cota con dependencia explícita en la brecha y una pérdida logarítmica en la separación reescalada. Definimos

$$
\gamma=P(b,\rho)-P((1-q)b,\rho)-P(qb,\rho),\qquad
T=C_0\,\frac{1+m d_q+\log(1/\gamma)}{\gamma}.
$$

Para $\rho$ en un compacto, $b$ pequeño con $c_b$ interior, $0<q<1$ y $m\ge1$, se tiene $\gamma\in(0,1)$ y, con $C_0$ suficientemente grande,

$$
\boxed{ c T^{-4}\le e^{m d_q}K_q(m)\le C T^3 .}                 \tag{AfU}
$$

Las constantes pueden elegirse independientes de $q,b,m$. En particular la condición $m d_q\gg 1+\log(1/\gamma)$ basta para obtener $-\log K_q(m)\sim m d_q$ en límites conjuntos. Por concavidad de la brecha en $q$, se puede sustituir $\gamma$ en el umbral por $2\min(q,1-q)[P(b,\rho)-2P(b/2,\rho)]$.

**Prueba.** Los parámetros espaciales $\lambda_\pm$ son uniformemente acotados, pues $0\le\phi_+\le P$ y $e^{b_++\lambda_+}-1\le\phi_+$. Para los $p_{\sigma,s}$ de esta sección basta la estimación elemental

$$
1\le\sum_k p_{\sigma,s}(k)\le C(1+s) ,
$$

válida también antes de desplazar los parámetros por $\pm d_q$, con sus propias normalizaciones. Por ello

$$
\sum_k p_{-,s}(k)p_{+,s}(k+m-1)
\le C(1+s)^2\min\{1,e^{m d_q-s\gamma}\}.
$$

La segunda cota se obtiene quitando ambos desplazamientos en los exponentes. Al integrar (SepT) resulta el mayorante de (AfU), separando en $s\le T$ y $s>T$, pues $m d_q\le \gamma T/2$ y $T\ge1/\gamma$.

Para la desigualdad inversa tomamos dos sistemas independientes de salida, ambos iniciados en cero y con parámetros $(b_\pm,\lambda_\pm)$. Damos a cada par de destinos a tiempo $T$ el producto de sus pesos óptimos multiplicado por $e^{-TP}$. La esperanza de la suma es al menos uno. La parte en que el desplazamiento final del segundo menos el del primero es menor que $m$ tiene esperanza a lo sumo

$$
C(1+T)^2 e^{m d_q-T\gamma}\le 1/2 ,
$$

quitando de nuevo los desplazamientos de parámetros y tomando $C_0$ grande. En el resto, las dos trayectorias elegidas deben alcanzar separación $m$ en una marca del segundo sistema, cuando estaban respectivamente en $k,k+m-1$ antes de la marca. Se suma sobre las candidatas por Mecke, se acota el premio anterior por el óptimo hasta esos dos sitios y las continuaciones hasta los destinos por sus óptimos respectivos. Los sistemas son independientes y los momentos normalizados de las continuaciones sumados en sus destinos son a lo sumo $C(1+T)$ cada uno. El factor adicional $e^{b_++\lambda_+}$ está acotado. Así

$$
\tfrac12\le C(1+T)^2
\int_0^T\sum_k p_{-,s}(k)p_{+,s}(k+m-1)\,ds .
$$

Podemos limitar la suma a $0\le k\le D T$ con $D$ grande fijo, reteniendo $1/4$ en la izquierda. En efecto, el segundo momento de una entrada de la primera matriz es a lo sumo $C(1+T)e^{C T}$ por la cota elemental a parámetros duplicados, y su probabilidad de acceso es a lo sumo $(eT/k)^k$ para $k>T$. Usamos Cauchy–Schwarz y sumamos con la cota del otro factor. Se sigue que para algún $s,k$ el producto es al menos $c T^{-4}$.

Finalmente, la evaluación de las dos alturas de la interfaz desde el mismo origen y la asociación de los relojes, como en (Orig) de la nota singular, dan

$$
e^{(m-1)d_q}K_q(m-1)
\ge p_{-,s}(k)p_{+,s}(k+m-1).
$$

Exigir en una unidad de tiempo una marca para prolongar una fila la trayectoria derecha mientras la izquierda permanece en su fila da $K_q(m)\ge e^{-P-|\lambda|}(1-e^{-1})K_q(m-1)$. Se concluye el minorante de (AfU).

### 19.5. Localización de la última separación

La prueba da información geométrica sobre la ley con dos raíces. En la losa de duración $t$ iniciada desde $\nu$, usamos la probabilidad de densidad

$$
e^{-tP}W_0(t)^{1-q}W_m(t)^q/K_q(m).
$$

Su perfil final reanclado tiene ley $\nu_{q,m}$. Elegimos dos óptimos de forma medible. Sea $s$ el tiempo desde la última separación de ambos hasta el final, y $i$ la fila que abandona el de la derecha en esa separación. Si no hay un encuentro, declaramos fallo. En el límite primero $t\to\infty$ y luego $m\to\infty$, con error de probabilidad exponencialmente pequeño en $m$ a cualquier tolerancia fija, se tiene

$$
\boxed{\displaystyle
\frac{s}{m}\longrightarrow\frac1{\ell_q},\qquad
\frac{-i}{s}\longrightarrow c_-,\qquad
\frac{m-i-1}{s}\longrightarrow c_+ .}                  \tag{Bif}
$$

En efecto, por (SepT) y (AfF), una vez retirado el término de no encuentro, la ley de $s,i$ está mayorada por $C p_{-,s}(-i)p_{+,s}(m-i-1)\,ds$. En la diferencia de los desplazamientos el momento de parámetro $z$ pequeño se acota por $C e^{s L(z)}$ por (As). Como $L'(0)=\ell_q>0$, cuando $|s-m/\ell_q|>\delta m$ la suma sobre $i$ se acota por $C_\delta e^{-k_\delta(m+s)}$, tomando $z$ con signo apropiado. En la ventana restante, con $\delta$ pequeño, $s$ es comparable a $m$ y la desviación de cualquiera de los dos desplazamientos en más de una fracción fija de $s$ cuesta $C e^{-k s}$, cambiando sólo su parámetro espacial. La integración prueba (Bif). Las velocidades de las dos ramas son las de las presiones a los parámetros desplazados. La velocidad de separación es su diferencia.

### 19.6. Curvatura estricta para todo parámetro positivo

Para cada $b>0$, $\lambda\in\mathbb{R}$, la hessiana de $\Phi$ es definida positiva. En efecto, en cualquier dirección $w=(w_1,w_2)\ne0$ la función

$$
F(z)=\Phi(b+z w_1,\lambda+z w_2)
$$

es real analítica en el intervalo $b+z w_1>0$. No puede ser afín en ese intervalo, pues hacia uno de sus extremos infinitos crece al menos exponencialmente por $\Phi(b,\lambda)\ge\max(e^b-1,e^{b+\lambda}-1)$. Sea $a z^k$ el primer término de orden $k\ge2$ con coeficiente no nulo en su desarrollo alrededor de cero. Si $k>2$, bajo la ley de los relojes y destino $j$ ponderada por $e^{bH(n,j)+\lambda j}/B_n(b,\lambda)$, la transformada de

$$
\frac{w_1 H(n,j)+w_2j-n F'(0)}{n^{1/k}}
$$

converge en cada parámetro real fijo $z$ a $e^{a z^k}$ por (As) de [D], uniforme localmente y con amplitud continua positiva. Esto es imposible. Las transformadas a parámetros de ambos signos dan ajuste e integrabilidad uniforme a cada parámetro fijo, usando parámetros de módulo mayor. Todo límite subsecuencial tendría transformada $e^{a z^k}$ y por ello segundo momento cero, en contradicción con $a\ne0$. Así $k=2$ en cada dirección, con coeficiente positivo por convexidad.

Al derivar dos veces $\phi_-+\phi_+=P$ con respecto a $q$, obtenemos, para $w=(b,\lambda+d'_q)$,

$$
\boxed{\displaystyle
-d''_q=\frac{w^{\mathsf T}
[\nabla^2\Phi(b_-,\lambda_-)+\nabla^2\Phi(b_+,\lambda_+)]w}
{c_+-c_-}>0 .}                             \tag{Hes}
$$

Por (TanQ) de la nota singular, $q\mapsto \rho+d'_q/b$ es un difeomorfismo decreciente de $(0,1)$ sobre el intervalo abierto $(\rho-u_-,\rho+u_+)$. Por lo tanto los centros de la concentración (BEI) recorren exactamente todas las densidades intermedias.

### 19.7. Parametrización global por las dos densidades

Cada par $r_-<r_+$ para el cual $v$ no es afín en $[r_-,r_+]$ corresponde a un único par de parámetros $b>0,\lambda\in\mathbb{R}$ con $0<\partial_\lambda\Phi(b,\lambda)<1$ cuyas densidades de (LeyP) son precisamente $r_-,r_+$. Recíprocamente, todos los pares producidos por estas interfaces satisfacen esa condición de no afinidad. No se exige derivabilidad de $v$ en los dos extremos.

En efecto, para $0<c<1$ definimos $\lambda(b,c)$ por $\partial_\lambda\Phi(b,\lambda(b,c))=c$. Existe y es única por la definitud positiva, la cota cuando $\lambda\to-\infty$ y el crecimiento exponencial a derecha de (Fro) de [D]. Depende analíticamente de los dos parámetros. En particular

$$
\begin{aligned}
L_c(b)&=\Phi(b,\lambda(b,c))-c\lambda(b,c),\\
L_c'(b)&=\partial_b\Phi(b,\lambda(b,c)),&
L_c''(b)&=\frac{\det\nabla^2\Phi}{\partial_\lambda^2\Phi}
(b,\lambda(b,c))>0 .
\end{aligned}
$$

Cuando $b\downarrow0$, $L_c(b)/b\to g(c)$ por la dualidad y la convergencia $P(b,r)/b\to v(r)$ en cada minimizador de $v(r)-cr$, junto con $P(b,r)\ge bv(r)$. Por convexidad $L_c'(0+)=g(c)$. Cuando $b\to\infty$, $L_c(b)\ge e^b-1$ por la cota de crecimiento anterior, que después de restar $c\lambda$ y minimizar da ese valor para $\lambda=0$. De ahí $L_c'(b)\to\infty$.

Para el par prescrito ponemos

$$
c=\frac{v(r_+)-v(r_-)}{r_+-r_-},\qquad
D=v(r_-)-cr_-=v(r_+)-cr_+ .
$$

La hipótesis y la convexidad con pendientes en $[0,1]$ implican $0<c<1$ y $D>g(c)$. Hay un único $b>0$ con $L_c'(b)=D$. Tomamos $\lambda=\lambda(b,c)$ y $\rho=\lambda/b$. Se tiene

$$
v(\rho)-c\rho\le L_c(b)/b<L_c'(b)=D .
$$

Por convexidad $\rho$ está entre las dos raíces $r_\pm$ del nivel $D$ de $v(r)-cr$. La ecuación (Pend) de la nota singular identifica las raíces con las densidades de la interfaz, ya que $j_b-c\rho=\partial_b\Phi(b,\lambda)$. La misma ecuación fuerza los valores de $c,D$ en sentido inverso y la desigualdad estricta impide la afinidad entre las dos raíces.

**Consecuencia para el límite a velocidad fija.** Con los parámetros $(b,\lambda(b,c))$ denotemos por $w_c(b)=r_+(b,c)-r_-(b,c)$ el ancho total entre densidades. Es estrictamente creciente en $b$ por el crecimiento del nivel $L_c'(b)$. Si vale (Q) en $\rho_0$ con $v'(\rho_0)=c$, ambas raíces tienden a $\rho_0$ y

$$
w_c(b)^2\asymp L_c'(b)-g(c),\qquad
L_c(b)-b g(c)\asymp b^3\quad\Longleftrightarrow\quad w_c(b)\asymp b .
$$

La segunda equivalencia se deduce por integración y secantes convexas. Si existe el desarrollo de segundo orden con $v''(\rho_0)>0$, cada distancia a $\rho_0$ es asintótica a $\sqrt{2(L_c'(b)-g(c))/v''(\rho_0)}$. Por consiguiente

$$
\boxed{\displaystyle
\frac{L_c(b)-b g(c)}{b^3}\longrightarrow\frac{v''(\rho_0)\chi^2}{24}
\quad\Longleftrightarrow\quad
\frac{w_c(b)}{b}\longrightarrow\chi ,\qquad\chi\ge0 .}
\tag{AnV}
$$

Esta formulación controla la anchura total cuando se mantiene fija la velocidad, permitiendo variar $\rho=\lambda(b,c)/b$. A pendiente fija se mantiene el criterio por el producto de las dos aperturas.

## 20. Límite de la interfaz de parámetro positivo

Suponemos (Q), (PotE) con $p=3$ y (IB) con $\chi>0$ en la pendiente $\rho$. Usamos los resultados ya obtenidos (PuC), (DosC), (BE) en $\rho$ y las versiones de (Prom), (BrC) y (Perf) de [E] bajo estas hipótesis. No se requiere desarrollo de segundo orden. En particular, por la sección 8, esta sección y la siguiente se aplican bajo (CU) para casi toda pendiente de un conjunto medible en el que se tiene (IB) con varianza positiva, sin ninguna condición de uniformidad en (IB).

**Teorema.** Bajo la interfaz $\nu_{b,\rho}$, con interpolación lineal y en distribución uniforme en compactos,

$$
\boxed{b(h_j+\rho j)\ \Longrightarrow\
\sqrt\chi\, B(y)-\tfrac12\chi |y|,
\qquad y=jb^2,\quad b\downarrow0.}                 \tag{IntBr}
$$

En particular, para $0<q<1$ y $m b^2\to y$,

$$
K_q(m)\longrightarrow e^{-\chi q(1-q)|y|/2}.
$$

Esto último resulta de (IntBr) y la integrabilidad uniforme por $\mathbb{E} W_m=1$. La novedad consiste en identificar la interfaz exacta de tiempo infinito. La identidad (Perf) sólo transporta una entrada browniana explícita a través de un tiempo reescalado fijo.

### 20.1. Dos funcionales y las escalas de los bloques

Escribimos $P=P(b,\rho)$, $N=\lceil b^{-2}\rceil$, $I_j=[jN,(j+1)N)\cap\mathbb{Z}$. Usamos las matrices $M_t$ de [D] en la exploración inversa reflejada con $\lambda=b\rho$. Para $A>0$ ponemos $t=A b^{-3}$ y $M(A)=e^{-tP}M_t$. Trabajamos con vectores no negativos de soporte finito y los funcionales

$$
V(x)=\mathbb{E}_\nu\max_i x_i W_{-i},\qquad
U(x)=\mathbb{E}\max_i x_i e^{Z(-i b^2)},\qquad
Z(y)=\sqrt\chi\,B(y)-\chi |y|/2 .
$$

Ambos son invariantes por traslaciones enteras del vector. Para $U$ se sigue de la fórmula gaussiana de cambio de media, pues bajo el peso $e^{Z(z)}$ el proceso $Z(z+\cdot)-Z(z)$ tiene la ley de $Z$. Además $\mathbb{E} V(M(A)x)=V(x)$. Escribimos

$$
x[j]=\max_{i\in I_j}x_i,\quad S(x)=\sum_j x[j],\quad
D(x)=\sum_{j,l} e^{d|j-l|}\sqrt{x[j]x[l]},
$$

donde $d>0$ se fijará pequeño. Esta vez $S$ y $D$ se calculan por bloques. Ambos funcionales están entre $\max_i x_i$ y $C S(x)$ y son $C$-Lipschitz para la norma $S(|x-y|)$. Para $U$ basta el máximo de la exponencial browniana en longitud dos. Para $V$ usamos la prueba de (OscNu) a escala $N$, que sólo requiere (PuC) y $t\Delta_b(\rho)=O(1)$ a $t=b^{-3}$. En efecto, en un bloque de longitud $N$ se puede prolongar desde el sitio ganador a un extremo fijo en ese tiempo con premio centrado al menos $-C/b$ y probabilidad al menos $1/2$ por (PuC), tomando $C$ grande. La esperanza del peso en el extremo es $e^{tP}$, de donde se obtiene la cota de $V$ en el indicador del bloque.

Se tiene una brecha uniforme en unidades reescaladas,

$$
P-2P(b/2,\rho)\ge c_1 b^3 .                    \tag{BreBr}
$$

En efecto por (Prom), $\Delta_b(\rho)/b$ es, salvo $o(b^2)$, el promedio en $|y|\le1/2$ del resto de la tangente en $\rho+\chi b y$. Ese promedio es al menos $\kappa\chi^2 b^2/12$ y al pasar a $b/2$ disminuye al menos a la mitad por convexidad. Además $[P(b/2,\rho+bz)-(b/2)(v(\rho)+cbz)]/b^3$ es uniformemente Lipschitz en $|z|\le1$ por convexidad, (Q) y (PotE).

Para $A\ge1$ fijo, $m_A=ct/N$ y $M_{ki}^{\Box}=\max_{u\in I_k,v\in I_i} M(A)_{uv}$ se sigue que

$$
\begin{aligned}
\mathbb{E} (M_{ki}^{\Box})^{1/2}&\le C e^{-c_2 A-\alpha |k-i-m_A|},\\
\mathbb{E} M_{ki}^{\Box}&\le C e^{C A-\alpha |k-i-m_A|}.
\end{aligned}                                                    \tag{MatBr}
$$

Las constantes son independientes de $A\ge1$ para $b$ suficientemente pequeño. En la primera línea se pasa a la pendiente $\rho\pm \zeta b$ según el signo de $k-i-m_A$. Se usa la mitad de la brecha (BreBr) para pagar el costo $O(\zeta A)$ de la presión después de restar la tangente, eligiendo $\zeta>0$ pequeña fija. El término lineal en el desplazamiento da la exponencial espacial, con error acotado por el redondeo a bloques. En la segunda línea basta (Q) y (PotE) en las dos pendientes. Para justificar el máximo de las entradas se maximiza primero sobre todos los orígenes físicos, quedando un máximo de premios lineales en un bloque de extremos finales. En efecto las entradas representan el premio físico de $-u$ a $-v$ con los mismos relojes invertidos y reflejados. Prolongamos desde el ganador por una losa independiente de tiempo $b^{-3}$ a un extremo fijo, con costo $O(1/b)$ respecto de la forma a la pendiente elegida y probabilidad al menos $1/2$, como antes. El costo adicional al cambiar de $\rho$ es $O(1/b)$ por (Q). El momento a un único extremo se acota por el de su presión, lo que da (MatBr). El mismo razonamiento da la segunda línea a cualquier potencia positiva fija del bloque, con constantes dependientes de esa potencia.

### 20.2. Contracción por bloques

Para dos vectores definimos

$$
D_2(x,y)=\sum_{i,j} e^{d|i-j|}
\max_{u\in I_i,v\in I_j}\sqrt{|x_u y_v-y_u x_v|}.
$$

Para $d>0$ suficientemente pequeño y $M=M(A)$,

$$
\begin{aligned}
\mathbb{E} D_2(Mx,My)&\le C e^{-2c_2 A}D_2(x,y),\\
\mathbb{E} D(Mx)&\le C e^{-2c_2 A}D(x)+C_A S(x).
\end{aligned}                                                    \tag{ContBr}
$$

Para la primera cota se repite (Det) de [D]. Si un menor es positivo, los dos ganadores de su producto mayor tienen certificados disjuntos, pues encontrarse daría el producto cruzado con peso al menos igual. La diferencia se acota por el producto de las entradas de matriz por el menor correspondiente de los vectores iniciales en valor absoluto. A índices de bloque fijos, el supremo de las raíces de productos de entradas certificadas disjuntamente tiene esperanza a lo sumo el producto de las dos primeras medias de raíces en (MatBr). Para verlo se integra en dos niveles positivos el indicador de que existen certificaciones disjuntas que superan los niveles correspondientes. El área domina el supremo de productos, y BK se aplica a los sucesos crecientes de alcanzar cada nivel en su bloque. Incluyendo ambos signos y sumando sobre los bloques se obtiene la primera cota por

$$
|k-l|\le |i-j|+|k-i-m_A|+|l-j-m_A|.
$$

En la segunda cota, los ganadores de los máximos en bloques $k,l$ que tienen certificados disjuntos se tratan igual. Si se encuentran, denotando por $i,j$ los bloques de entrada, el producto de pesos de las matrices es a lo sumo

$$
\min(M_{ki}^{\Box}M_{lj}^{\Box}, M_{kj}^{\Box}M_{li}^{\Box})
$$

por intercambio de colas. Se acota la raíz del mínimo por la cuarta raíz del producto de los cuatro factores. Hölder y (MatBr) dan una cota $C_A e^{-\alpha L/4}$, donde $L$ es la suma de las cuatro distancias correspondientes al centro $m_A$. Como $L\ge |i-j|+|k-l|$, eligiendo $d<\alpha/16$ y sumando primero en $k,l$ queda $C_A e^{-\alpha |i-j|/8}$ con cambio de constante. Se suma contra $\sqrt{x[i]x[j]}$ y se obtiene (ContBr).

Fijamos $A_0$ con coeficiente de contracción menor que $1/4$. Para $V(x)=1$ usamos la transición de [D] que pondera los relojes por $p_x=V(M(A_0)x)$ y devuelve $Mx/p_x$. Denotamos por $Q$ este núcleo, que depende de $b$. Su potencia $Q^n$ está dada por la misma regla con $M(nA_0)$ por homogeneidad e independencia. No identificamos traslaciones en el núcleo. Para $V(x)=1$,

$$
S(x)\le 2l+1+e^{-dl}D(x)\quad(l\ge1\text{ entero}),
\qquad S(x)\le C(1+\log(1+D(x))).
$$

En efecto se compara cada bloque con el bloque que contiene un máximo global, y después se optimiza en $l$. Por homogeneidad la segunda desigualdad de (ContBr) implica

$$
QD\le D/2+C,\qquad
Q^n D\le 2^{-n}D+2C.                                      \tag{DrBr}
$$

### 20.3. Armonicidad asintótica y unicidad

Para $A\ge1$ y $K$ fijos,

$$
\sup_{\substack{0\le x_i\le1\\
\operatorname{supp} x\subset[-KN,KN]}}
|\mathbb{E} U(M(A)x)-U(x)|\longrightarrow0 .               \tag{ArmBr}
$$

En efecto, por traslación situamos los extremos físicos en $n-i$ con $n=\lfloor ct\rfloor$. Se traslada el vector de entrada de $M(A)$ en $-n$ sitios. Esto preserva la esperanza por la invariancia de $U$ y la homogeneidad espacial de los relojes. Por la dualidad de [D, (Rep)], la esperanza es el promedio del máximo sobre $i$ de

$$
x_i\exp\{b[h^{\mathrm{Br}}_{n-i}(t)+\rho(n-i)]-tP\}
$$

con la entrada de (BrC) de [E] a $u=1/2$, $w=-1/2$. El peso central tiene esperanza tendiendo a uno por (BrC) y (Prom), incluso si el promedio reescalado del resto de la tangente depende de $b$. Bajo la ponderación central normalizada, el perfil de los cocientes converge a $e^{Z}$ por (Perf). La integrabilidad uniforme de su máximo en el compacto se verifica como sigue. En la ley original los máximos de pesos finales normalizados por $e^{tP}$ tienen momentos de orden dos acotados para $A,K$ fijos. En la descomposición sobre bloques de orígenes, el máximo browniano de entrada en el bloque $j$ tiene norma en $L^2$ a lo sumo $C e^{C|j|}$. Para el factor de los relojes la estimación de (MatBr) en norma $L^2$ puede tomarse con tasa espacial arbitrariamente grande, pues ya no se requiere decaimiento en $A$. Basta usar $\rho\pm C' b$ con $C'$ grande fijo y (PotE), pagando $C_{C',A,K}$ en la constante. Se suma la serie por independencia. Además el peso central está separado de cero en probabilidad bajo la ley original, en el sentido de que la probabilidad de estar por debajo de $\delta$ tiene límite superior tendiendo a cero con $\delta$. Basta el camino desde cero y (PuC), usando $t\Delta_b=O_A(1)$. Por Cauchy–Schwarz, el máximo original multiplicado por el indicador de que el cociente excede un umbral grande tiene esperanza pequeña uniformemente al crecer el umbral. Esto prueba la integrabilidad requerida tras el cambio de ley. Finalmente, el máximo ponderado por cualquier vector de la clase de (ArmBr) es $1$-Lipschitz en norma uniforme sobre los pesos. Se puede acoplar la convergencia uniforme de (Perf) y usar la integrabilidad recién probada, con lo que el error es uniforme en el vector.

En los perfiles normalizados pongamos $F(x)=U(x)$, o equivalentemente prolonguemos por homogeneidad de grado cero como $U/V$. De (ArmBr) se sigue, para $n,H$ fijos,

$$
\sup_{D(x)\le H,\,V(x)=1}|Q^n F(x)-F(x)|=o_b(1).
\tag{ArmN}
$$

En efecto $Q^n F(x)=\mathbb{E} U(M(nA_0)x)$. Como $S(x)\ge1/C$, un perfil con $D(x)\le H$ tiene máximo al menos $c_H>0$. Para verlo, en la estimación de $S$ se puede retener el factor $\max_i x_i$ en $2l+1$ y elegir $l$ grande según $H$. Se trunca entonces el perfil a $K$ bloques alrededor del máximo con error $O_H(e^{-dK})$ en norma $S$. La misma truncación en el miembro evolucionado cuesta a lo sumo $C_{n,H} e^{-dK}$ por (MatBr). Se traslada por bloques enteros y se usa (ArmBr) antes de hacer $K\to\infty$.

Consideremos un estado inicial de $D$ acotado y una cadena $X_j$ de transición $Q$. Por (DrBr), $\sup_j\mathbb{E} D(X_j)\le C$ y $|F(X_j)|\le C(1+\log(1+D(X_j)))$. En particular todos los momentos de $F$ son acotados. De (ArmN) se obtiene para cada $n$ fijo, uniformemente en $j$,

$$
\mathbb{E}[(F(X_{j+n})-F(X_j))^2]
=\mathbb{E} F(X_{j+n})^2-\mathbb{E} F(X_j)^2+o_b(1).                     \tag{EnBr}
$$

Se corta en $D(X_j)\le H$ y se usan Cauchy–Schwarz y los momentos para retirar el corte. También $\mathbb{E} F(X_j)=F(X_0)+o_b(1)$ para cada $j$ fijo.

Justificamos que dos estados $x,y$ con $D\le H$ y $V=1$ cuyos valores de $F$ difieren en al menos $\varepsilon>0$ deben tener una suma de incrementos cuadrados esperados a $n$ pasos al menos $\delta_{H,\varepsilon}>0$, para algún $n$ fijo. Trasladamos ambos máximos al índice cero, lo cual deja invariantes las leyes de los valores futuros de $F$ y multiplica $D$ por una constante a lo sumo, pues cada bloque trasladado corta a lo sumo dos bloques y las distancias cambian a lo sumo en dos. Bajo los mismos relojes y con $M=M(nA_0)$ se tiene

$$
\mathbb{E}\min(V(Mx),V(My))\ge c_H \mathbb{E} V(M e_0)=c_H,
$$

ya que $x,y\ge c_H e_0$. Con esta densidad común, las dos imágenes normalizadas $x',y'$ tienen integrales de $D$ acotadas por $C_H$ por (DrBr). Además

$$
\mathbb{E}\left[\min(V(Mx),V(My))D_2(x',y')\right]
\le C e^{-2 c_2 n A_0} D_2(x,y)\le C_H e^{-2c_2 n A_0}.
$$

La primera cota usa $\min(a,b)\le\sqrt{ab}$ y (ContBr). Para la segunda, en cada vector el término de $D$ con el índice del máximo da $\sum_i e^{d|i|}\sqrt{x[i]}\le C_H$, y lo mismo para $y$.

Si $D(x'),D(y')\le H'$, entonces $|F(x')-F(y')|\le C_{H'} D_2(x',y')$. Basta tomar un índice $i$ ganador de $x'$ y comparar $y'$ con $x'y'_i/x'_i$ en la norma $S$. La suma de los módulos de los menores máximos por bloque está acotada por $D_2$ pues las entradas no superan uno. Se divide por $x'_i\ge c_{H'}$ y se aplican las cotas de Lipschitz a $V$ y $U$. Eligiendo primero $H'$ grande y luego $n$ grande, la densidad común conserva masa al menos $c_H/2$ donde los dos valores futuros difieren en menos de $\varepsilon/2$. Allí al menos uno de los dos incrementos tiene módulo no menor que $\varepsilon/4$. Esto prueba la afirmación.

Ahora sean $X_j,Y_j$ dos cadenas desde estados de $D$ inicialmente acotado. Para cada $n$ fijo, al promediar (EnBr) en $0\le j<J$, la suma de los dos incrementos cuadrados esperados promediada es $O(n/J)+o_b(1)$ por telescopio. Para $H$ fijo grande, la probabilidad de que una de las cadenas tenga $D>H$ es $O(1/H)$ en todo tiempo. En el complemento aplicamos la afirmación anterior para $\varepsilon$ fijo, con el $n$ elegido según $H,\varepsilon$. Resulta

$$
\frac1J\sum_{j<J}\mathbb{P}\{|F(X_j)-F(Y_j)|\ge\varepsilon\}
\le C/H+C_{H,\varepsilon}\,n/J+o_b(1).
$$

Las esperanzas de los valores a cada tiempo fijo difieren de las iniciales en $o_b(1)$. Por Cauchy–Schwarz y los segundos momentos acotados, enviando sucesivamente $b$ a cero, $J$ y $H$ a infinito y $\varepsilon$ a cero, se obtiene $|F(X_0)-F(Y_0)|\to0$. Como $F(e_0)=1$, queda demostrado para cada $K$ fijo

$$
\boxed{\sup_{\substack{0\le x_i\le1\\
\operatorname{supp} x\subset[-KN,KN]}}
|V(x)-U(x)|\longrightarrow0 .}               \tag{UnBr}
$$

Se divide primero por el máximo si es positivo, y después se normaliza por $V$. El número de bloques es acotado, luego $D$ de los perfiles normalizados queda uniformemente acotado.

### 20.4. De las funciones propias a los perfiles

Para posiciones distintas no nulas $y_1,\ldots,y_l$ y umbrales positivos $z_1,\ldots,z_l$, ponemos $j_i=\lfloor y_i b^{-2}\rfloor$. Aplicando (UnBr) a vectores con una entrada en cero y otras en $-j_i$, obtenemos para $a>0$

$$
\mathbb{E}_\nu\max\{a,\max_i W_{j_i}/z_i\}
\longrightarrow \mathbb{E}\max\{a,\max_i e^{Z(y_i)}/z_i\}.
$$

El miembro derecho es diferenciable en $a=1$, pues ninguna de las marginales involucradas tiene átomo en su umbral. Por convexidad convergen las derivadas derechas allí, es decir, las probabilidades conjuntas de estar por debajo de los umbrales con igualdad permitida. Se obtiene la convergencia de las marginales finito-dimensionales.

Para el ajuste en norma uniforme detallamos la versión cúbica de (ColN) bajo las hipótesis de esta sección,

$$
\mathbb{P}_\nu\{|h_n+\rho n|>z\}
\le C e^{-d\min(z^2/|n|,z)},\qquad
z\ge C b |n|,\quad n\ne0.            \tag{GaBr}
$$

En (PesoN) tomamos ahora $T=b^{-3}$, $R_T=b^{-2}$, $a_*=b$. Para un único extremo $x$, que es lo que hace falta, la cota de las medias de los máximos iniciales en bloques es la de $V$ ya justificada. El cambio de pendiente a $\rho\pm b$ cuesta $O(1+s/T)$ en el exponente por (Q) y (PotE) y conserva la penalización exponencial en el índice del bloque. Así (PesoN) para un sitio vale con estas escalas. En el encaje, con $n>0$, $a=z/(4n)$, $s=C_3 n/a$, la comparación de horizontes tiene ahora costo $C e^{-d s a^3}$ por (DosC) y su versión en ventanas, como en la prueba de (EspP) bajo (PotE). Los premios de los dos extremos en el primer horizonte y los desplazamientos de los comparadores en el último admiten la misma estimación a su respectiva escala. Se elige $L_0\vartheta^3\ge2$ y se detiene la iteración en el último $a_j\ge A b$. El costo de cambio de ley se absorbe pues $a_j^3\ge A^3/T$, y en el último horizonte $u$ el fallo del desplazamiento de la interfaz cuesta $C e^{C u/T-d a_j u/R_T}$, absorbible porque $a_j\in[A b,A b/\vartheta)$. El resto del argumento de (ColN) es idéntico, con $s a^3$ comparable con $z^2/n$, y para $z$ que supera un múltiplo pequeño fijo de $n$ se usa [E, (N5)]. Esto prueba (GaBr).

Finalmente (GaBr) controla los incrementos con un extremo en la raíz. Para el ajuste de todo el perfil usamos los pesos, evitando suponer invariancia de la ley sin ponderar. Para $i,j$ enteros,

$$
\mathbb{E}_\nu|\sqrt{W_i}-\sqrt{W_j}|^2
=\mathbb{E}_\nu|1-\sqrt{W_{j-i}}|^2 .
$$

Para obtener un exponente de continuidad suficiente, tomamos $p>2$ y usamos la misma identidad con raíces de orden $p$ y potencia $p$. Para $n=j-i$,

$$
\mathbb{E}_\nu|W_i^{1/p}-W_j^{1/p}|^p
=\mathbb{E}_\nu|1-W_n^{1/p}|^p
\le (b/p)^p\sum_{\sigma=\pm1}
\mathbb{E}_\nu|h_{\sigma n}+\rho \sigma n|^p .
$$

La igualdad es el cambio de raíz (N1). Para la cota se separan $W_n\le1$ y $W_n>1$, en el segundo caso se extrae $W_n$ antes de cambiar la raíz y se usa $1-e^{-x}\le x$. Cuando $|n|\le C b^{-2}$, (GaBr) da un mayorante $C_{p,C} (b^2|n|)^{p/2}$ para la última expresión. Por interpolación y el criterio de Kolmogórov se obtiene ajuste de las raíces en compactos. El límite identificado es continuo y estrictamente positivo en cada compacto. Pasar al logaritmo y multiplicar por $p$ conserva la convergencia, e interpolar antes o después del logaritmo da el mismo límite por continuidad uniforme en sucesiones convergentes a funciones positivas. Esto demuestra (IntBr).

## 21. La constante de la amplitud y el solapamiento exacto

Bajo las hipótesis de la sección 20, con $\chi>0$, obtenemos

$$
\boxed{\lim_{b\downarrow0} b^2 A_b(\rho)=1/\chi .}          \tag{AmpBr}
$$

Es importante aquí que $A_b$ se define tomando el límite de tiempo infinito antes de bajar $b$. Además, si $m b^2\to y$, con $\mathcal{N}$ la función de distribución normal estándar,

$$
d_{\mathrm{TV}}(\nu,(\tau_m)_*\nu)\longrightarrow
2\mathcal{N}(\sqrt{\chi |y|}/2)-1,\qquad
b^2 T_b(\rho)\longrightarrow\frac{4(\mathcal{N}^{-1}(3/4))^2}{\chi}.
\tag{TVBr}
$$

En efecto el solapamiento es $\mathbb{E}_\nu\min(1,W_{-m})$, de modo que basta (IntBr) e integrar una normal con media $-\chi|y|/2$ y varianza $\chi |y|$. La convergencia para todas las sucesiones da uniformidad en compactos de la variable reescalada. Como el límite es estrictamente creciente para $y\ge0$ desde cero hasta uno, el primer cruce converge. Probamos ahora (AmpBr).

### 21.1. Una fórmula por unidad de longitud

Retomamos la notación de la sección 17. Para dos perfiles independientes de ley $\nu$ ponemos

$$
C_i=Y_i W'_{-i},\quad Y_i=\max(W_i,e^{b\rho}W_{i-1}),\qquad
F_b(n)=\mathbb{E}\max_{0\le i<n} C_i .
$$

Aquí $S(W)=\sum_i W_i$ suma sitios individuales. Por (ZC) y el cambio de raíz,

$$
\frac{e^{-b}(1+P)}{A_b}
=Z_b=\mathbb{E}\frac{\max_{i\in\mathbb{Z}} C_i}{S(W)}
=\lim_{n\to\infty}\frac{F_b(n)}n .                           \tag{Lon}
$$

Para justificar el límite insertamos $1=\sum_j W_j/S(W)$ en la esperanza del máximo sobre $[0,n)$. En el sumando $j$ usamos el cambio de raíz con peso $W_j W'_{-j}$, que traslada el primer perfil por $j$ y el segundo por $-j$, normalizando ambos en sus nuevas raíces. Se obtiene exactamente

$$
F_b(n)=\mathbb{E}\frac{\sum_{j\in\mathbb{Z}}\max_{-j\le i<n-j}C_i}{S(W)}.
$$

Para una sucesión no negativa sumable la suma del numerador dividida por $n$ tiende a su máximo. Basta comprobarlo para soporte finito y acotar el error por la masa omitida. La dominación es integrable, ya que $\mathbb{E}[\sum_i C_i/S(W)]=\mathbb{E}[S(Y)/S(W)]\le1+e^{b\rho}$. Esto prueba (Lon). El mismo cambio de raíz conjunto deja invariantes las esperanzas de cualquier función homogénea de grado uno de los $C_i$ al trasladar todos sus índices.

### 21.2. Uniformidad de la aproximación por bloques

Tomemos $N=\lceil b^{-2}\rceil$ e $I_j=[jN,(j+1)N)\cap\mathbb{Z}$. Si $U_j=\max_{i\in I_j} W_i$, tenemos

$$
\mathbb{E}\sqrt{U_j U_l}\le C e^{-d|j-l|} .             \tag{ParBr}
$$

Damos el detalle de uniformidad en $b$. En la prueba de afinidad de la sección 15 se toman ambos extremos libres en sus respectivos bloques. Por homogeneidad y (N1) la esperanza de la raíz del producto de los máximos evolucionados, normalizados por la presión, es la misma que al inicio. La elección de los dos ganadores dentro de los bloques está incluida en los máximos de entradas de (MatBr). Por esa estimación, con duración $A_0 b^{-3}$, $A_0$ grande fijo, se dispone de (DosBl) con $Q<1/2$ y $D$ acotado. En efecto se desplaza la partición un número entero de bloques a distancia a lo sumo uno de $m_{A_0}$ por losa y se suma la exponencial espacial, eligiendo $d$ pequeño. La esperanza del máximo inicial en cada bloque es acotada por la sección 20. Con $a$ losas, el término sin encuentro cuesta $C Q^{2a}$ y el del último encuentro a lo sumo $C e^{-d|j-l|}D^2/(1-Q^2)$. Se hace $a\to\infty$. Esto prueba (ParBr), también para bloques reflejados o trasladados, cubriéndolos por dos bloques consecutivos.

Si $L_j=\max_{i\in I_j} C_i$, por independencia de las dos entradas y (ParBr),

$$
\mathbb{E}\min(L_j,L_l)\le\mathbb{E}\sqrt{L_j L_l}\le C e^{-d|j-l|}.
$$

Para la primera entrada se amplía un sitio cada bloque para incluir el término $W_{i-1}$. Agrupemos los $I_j$ de $[0,aKN)$ en $a$ grupos consecutivos de $K$ bloques. La diferencia entre la suma de los máximos de grupo y su máximo global queda acotada por la suma de los mínimos entre pares de grupos distintos. Cada mínimo se acota a su vez sumando sobre los pares de bloques correspondientes. La suma esperada a través de cada frontera es a lo sumo $C\sum_{m\ge1}m e^{-dm}$, contando repetidamente pares separados por más de una frontera. En consecuencia

$$
0\le a F_b(KN)-F_b(aKN)\le C a,\qquad
0\le F_b(KN)/K-N Z_b\le C/K ,                                \tag{ErrBr}
$$

donde la segunda cota usa (Lon) enviando $a$ a infinito para $b$ fijo.

### 21.3. Cálculo browniano

Para $K$ fijo, (IntBr) y la independencia de las dos entradas dan

$$
F_b(KN)\longrightarrow
\mathbb{E}\exp\{\max_{0\le y\le K}(\sqrt{2\chi}\,B(y)-\chi y)\}.
$$

En efecto el corrimiento de un sitio y el factor $e^{b\rho}$ desaparecen en la escala continua. Los máximos de cada entrada en un compacto son uniformemente integrables por (UnBr) aplicado al indicador de la ventana y la convergencia en ley. Sus productos también lo son por independencia.

Sea $X(y)=\sqrt{2\chi}B(y)-\chi y$. Cambiemos la ley hasta $K$ por la densidad $e^{X(K)}$. Bajo esta ley $X$ tiene deriva $+\chi$. Si $\sigma_z$ es el primer cruce del nivel $z>0$, por la martingala exponencial detenida en $\sigma_z\wedge K$,

$$
e^z\mathbb{P}\{\sigma_z\le K\}=\mathbb{P}^{+}\{\sigma_z\le K\}.
$$

Integrando en $z>0$ obtenemos

$$
\mathbb{E} e^{\max_{[0,K]} X}
=1+\mathbb{E}^{+}\max_{[0,K]} X=1+\chi K+O(\sqrt K).
$$

La última cota se sigue de evaluar en $K$ para el minorante y tomar el máximo del ruido para el mayorante. Por (ErrBr), haciendo primero $b\downarrow0$ y luego $K\to\infty$, resulta $N Z_b\to\chi$. Como $N b^2\to1$ y $P\to0$, (Lon) prueba (AmpBr).

Por (Ent) se obtiene además el primer momento exacto a escala pequeña del contacto,

$$
\mathbb{E}_\nu R_b(h)\sim v(\rho)\chi b^2 .
$$

Este cálculo no ha usado el desarrollo de segundo orden de $v$.

## Qué queda abierto

**Una estimación concreta para probar (BEu).** Con (CU) basta la cota unilateral de (UniQ) a escala $\sqrt n$. Otra opción es estimar las diferencias de dos copias en (RepQ). Esta última formulación evita incluso determinar el centro. La ganancia logarítmica de (EspD) aún deja un factor de orden $n^{1/6}/(\log n)^{1/3}$ en la escala de los momentos.

Para precisar un objetivo que sólo use observables acotados de equilibrio, sean $\varphi_{r,n}(\lambda)=\mathbb{E}_{\mu_r} e^{\mathrm{i}\lambda S_n}$ y $G$ normal estándar. Para cada compacto interior fijemos $\delta_{1/2}$ de (RepQ) y $\xi>0$ tal que $2\xi<(1-e^{-1/2})\delta_{1/2}$. Bastaría hallar $D<\infty$ tal que para todo diádico $N$ suficientemente grande, uniformemente en el compacto,

$$
\boxed{\displaystyle\frac1N\sum_{n=N}^{2N-1}
\mathbb{E}_G\left|\varphi_{r,n}\!\left(\frac{G}{D\sqrt N}\right)\right|^2
\ge 1-\xi .}               \tag{Four}
$$

En efecto el sumando es $\mathbb{E}\exp\{-(S_n-S'_n)^2/(2D^2N)\}$. El déficit medio acota por debajo la probabilidad media de $|S_n-S'_n|>D\sqrt n$ multiplicada por $1-e^{-1/2}$. Se aplica la última parte de la sección 4. Recíprocamente (BEu) da (Four) para todo $\xi>0$ con $D$ adecuado por la cota de varianza. Así se puede trabajar en una sola escala de frecuencias por corona sin derivar en frecuencia cero ni estimar la presión espacial a inclinación real fija.

**El minorante cúbico.** Bajo (Q) y (BEu), la cota superior $\alpha_b\le Cb$ ya está disponible. Falta probar $\alpha_b\ge k b$ en (Cont), o bien obtener un minorante del orden correcto para el ancho a velocidad fija si se busca la presión puntual. La localización de dos trayectorias a $b$ fijo tiene constantes dependientes de $b$. La convergencia de la ley en una cantidad fija de sitios no controla por sí sola los contactos a distancia $b^{-2}$.

**El papel de la hipótesis browniana.** Con (CU) y (IB) de varianza positiva en un conjunto medible, la sección 8 permite aplicar las secciones 20 y 21 para casi toda pendiente de ese conjunto. En una pendiente interior prefijada, bajo (Q) y (IB), sigue haciendo falta una estimación adicional, por ejemplo (PotE) con $p=3$. La convergencia en ley de las sumas en esa única pendiente no proporciona en este argumento el control requerido en las vecinas.

**La clase de universalidad.** Los criterios no establecen (Q) ni (CU) para la forma de OSBD. La curvatura estricta de la presión para cada $b>0$ carece aquí de un control uniforme cuando $b\downarrow0$. Incluso bajo las hipótesis de (AE) y (MDE) queda por identificar la ley a escala $T^{1/3}$ y demostrar la convergencia al paisaje dirigido.
