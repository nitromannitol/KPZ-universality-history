# Entrada lineal en el tiempo y ley de la interfaz

**Resultados parciales bajo (CU).** La ley de las filas sucesivas desde la entrada lineal, ponderada por la exponencial de su altura centrada, converge localmente a la interfaz de [D] §7. Se prueba también una asíntota del momento con prefactor positivo a parámetro fijo. Una simetrización espacial de la raíz da exactamente la pendiente efectiva, pero la corriente ordinaria resulta menor en orden lineal que la de cualquier equilibrio a esa pendiente. Se precisa en §§6–7 qué comparación se excluye y qué falta para la potencia cúbica. No se usa mezcla espacial bajo cambios de campo, refutada en [D] para (CI).

## 1. El experimento

Sea $r$ de un compacto interior, $w=v(r)>1$, $b>0$ pequeño y
$$
r_*=r_b(w),\qquad \lambda=br_*,\qquad \beta=bw=P(b,r_*).
$$
La raíz y la presión temporal son las de [objetivo.md](objetivo.md) §12 (PresTiempo). Por convexidad y convergencia local uniforme de $P(b,\cdot)/b$ a $v$, la derivada $\Phi_\lambda(b,\lambda)$ de [D] pertenece a $(0,1)$ si $b$ es suficientemente pequeño, uniformemente en el compacto. En efecto se la encaja entre secantes a ambos lados con incrementos fijos pequeños, usando (CU). La diferenciabilidad a parámetro positivo es [D] §3.

Ponemos $h_0(t)=wt$ y construimos bilateralmente las salidas de las filas $i\ge1$ mediante [A] (Cola) con relojes independientes. Sean
$$
Y_i(t)=h_i(t)-wt,\qquad M_i=\mathbb E e^{bY_i(0)},\qquad
\mathbb E_i^b F=\frac{\mathbb E[e^{bY_i(0)}F]}{M_i},\qquad
\eta_i=h_{i-1}(0)-h_i(0).
$$
La ley conjunta de los $Y_i$ es estacionaria en el tiempo ordinario, $Y_0=0$ y $Y_i(0)$ tiene la ley de $Z_i(w)$ de [objetivo.md](objetivo.md) §11.3. Estas alturas son en general reales. Por la dinámica, para $i\ge1$,
$$
\mathbb E_i^b e^{b f(\eta_i)}=1+bw,\qquad
\mathbb E_i^b e^{b\eta_i}=M_{i-1}/M_i,\qquad f(x)=1+x^+ .
\tag{DosRaices}
$$
La primera identidad compensa las subidas de la exponencial frente a la deriva $-bw$. La esperanza de la exponencial justo tras una inserción se acota por $e^b(M_i+M_{i-1})$, finita por (PresTiempo). La segunda identidad es un cambio de raíz.

**Teorema a parámetro fijo.** Existe $a(b,w)\in(0,1]$ con
$$
\boxed{\displaystyle
M_i=e^{-\lambda i}(a(b,w)+o(1)),\qquad
\operatorname{Ley}_{i}^{b}\big((h_{i+j}(0)-h_i(0))_{|j|\le L}\big)
\Longrightarrow(\nu_{b,r_*})_{[-L,L]}
\quad (i\longrightarrow\infty).}
\tag{FilaInclinada}
$$
Aquí $\nu_{b,r_*}$ es la ley anclada en cero de [D] (Rep), (Raiz), (SemI). Se afirma convergencia débil en cada ventana fija. En particular $M_{i-1}/M_i\to e^\lambda$. No se obtiene una velocidad de convergencia uniforme cuando $b\downarrow0$. Las constantes de §§2–5 pueden depender de $(b,w)$.

## 2. Comparar una suma temporal con el máximo

Sean $G_i(t)$ y $Z_i(w)$ los de (MinNivel) y (DosSesgos), con nacimiento obligatorio en la primera fila. Para $i\ge1$ definimos
$$
W_i(t)=\exp\{\lambda i+b G_i(t)-\beta t\},\qquad
m_i=e^{\lambda i}M_i=\mathbb E\sup_{t\ge0}W_i(t),\qquad
A_i=\sum_{n\ge1}\mathbb E W_i(n).
$$
Además $G_0(t)=0$, $m_0=1$ y $A_0=\sum_{n\ge1}e^{-\beta n}$. Cada $A_i$ es finito. En efecto, para $i$ fijo, se puede recubrir cada lista de $G_i(n)$ por $i$ intervalos de tiempos con extremos enteros, de longitud total a lo sumo $n+2i$, redondeando hacia afuera. Hay a lo sumo $(n+1)^{2i}$ elecciones y el conteo en cada una es de Poisson con media a lo sumo $n+2i$. Basta $\beta>e^b-1$, que se cumple para $b$ pequeño por $w>1$.

Por (PresTiempo) y su prueba por concatenación se tiene $m_{i+j}\ge m_i m_j$, $m_i\le1$ y $\log m_i=o(i)$. Afirmamos que
$$
\boxed{ A_i\le C m_i,\qquad \inf_i m_i>0 .}
\tag{Prefijo}
$$

**La última marca común.** La brecha [D] (Gap) da $\alpha,d>0$ tales que
$$
e^{\lambda l/2-\beta t/2}\mathbb E e^{(b/2)H(t,l)}
\le C e^{-\alpha l-d t},\qquad l\ge0,\ t\ge0 .
\tag{ColaMitad}
$$
En efecto, $\Phi(b/2,\lambda/2+\alpha)<\beta/2$ por continuidad. Basta acotar el sumando por la suma de [D] §1 a esos parámetros y usar su tasa, con margen $d$. El valor de la exponencial sin acceso es cero.

Para dos tiempos enteros $1\le n<k$, en caso de acceso a la fila $i$ todo óptimo de $G_i$ cobra la primera marca de fila 1, pues de otro modo se puede añadir. Dos óptimos hacia $n,k$ tienen entonces una última marca común, digamos en fila $j$ y hora $s\le n$. La porción hasta esa marca inclusive se acota por
$$
1+\max(G_j(s-),G_{j-1}(s-)).
$$
Los dos tramos siguientes, desde $j$ hasta $i$, son de semilla libre en la fila de partida. Se certifican mediante listas disjuntas de marcas posteriores a $s$. Para un par de niveles de los dos premios se aplica la desigualdad BK como en [D] §1.2, con los respectivos tiempos finales, y se integran los niveles de las exponenciales a parámetro $b/2$. El mismo argumento de celdas sirve para horizontes desiguales por restricción al mayor y corte determinista en el menor. La lista vacía en la fila final es admisible para una continuación de desplazamiento cero. No se condiciona el ambiente a la separación de los óptimos.

Sumamos sobre las posibles marcas comunes por Mecke. Tras insertar una marca en $(j,s)$, los relojes a ambos lados de $s$ son independientes. Las dos continuaciones usan (ColaMitad) con $l=i-j$ y duraciones $n-s,k-s$. La exponencial del prefijo se acota por $C(W_j(s-)+W_{j-1}(s-))$ incluyendo los factores de pendiente y tiempo. Así
$$
\mathbb E\sqrt{W_i(n)W_i(k)}
\le C\sum_{j=1}^i e^{-2\alpha(i-j)}
\int_0^n \mathbb E(W_j(s)+W_{j-1}(s))
 e^{-d(n+k-2s)}\,ds .
$$
Si $D$ es entero positivo, al sumar sobre $k>n+D$ y $n\ge1$ el factor temporal cuesta $C e^{-dD}$ a $s$ fijo. Además $\int_0^\infty \mathbb E W_j(s)ds\le e^\beta A_j$ por redondeo hacia arriba. Como en [E] §5.1, los tiempos a distancia a lo sumo $D$ del primer máximo entero cuestan a lo sumo $2D+1$ veces el supremo, y los restantes se aparean con ese máximo por la media geométrica. El máximo entero existe casi seguramente por la ley fuerte de la semilla a ancho fijo. Resulta
$$
A_i\le(2D+1)m_i+
C e^{-dD}\sum_{j=1}^i e^{-2\alpha(i-j)}(A_j+A_{j-1}).
$$
Por supermultiplicatividad $m_j/m_i\le1/m_{i-j}\le C_\alpha e^{\alpha(i-j)}$. Al dividir por $m_i$ se paga el último término con $C'e^{-dD}\max_{0\le j\le i} A_j/m_j$. Tomando $D$ fijo grande se obtiene la primera cota de (Prefijo).

**Concatenación superior.** En una lista sobre $i+j$ filas, $i,j\ge1$, redondeamos hacia arriba a $n$ el tiempo de la última marca en la fila $i$. El primer premio se acota por $G_i(n)$, y el segundo por el máximo con tiempo libre desde $n-1$ en las $j$ filas restantes, añadiendo de vuelta el costo temporal correspondiente. Para el peso total se obtiene el mayorante $e^\beta W_i(n)\sup_{t\ge0}W'_j(t)$, donde la prima usa las filas restantes desde $n-1$. Para cada $n$ estos dos factores aleatorios son independientes. Sumando en $n$ queda $m_{i+j}\le e^\beta A_i m_j\le C m_i m_j$. Al iterar a múltiplos de $i$ y usar $\log m_{ki}=o(ki)$ para $k\to\infty$ se deduce $C m_i\ge1$, como se quería.

## 3. La ecuación propia a distancia de la entrada

Usaremos las matrices de trayectoria $M_t^{\rm losa}$ de [D] §1.1 a parámetros $(b,\lambda)$, que aquí escribimos $L_t$ para distinguirlas de los momentos. En una marca de índice $j$ actualizan $x_j\gets e^b x_j$ y $x_{j+1}\gets\max(x_{j+1},e^{b+\lambda}x_j)$ con valores anteriores. Sea $\sigma_l x$ la traslación hacia la derecha en $l$ sitios. Para $x\ge0$ de soporte finito y $i\in\mathbb Z$, definimos
$$
U_i(x)=\mathbb E\max_{j\le i} x_j\exp\{bY_{i-j}(0)+\lambda(i-j)\},
$$
con cero para soporte vacío en ese semieje. Vale $U_i(\sigma_l x)=U_{i-l}(x)$. Por $m_j\le1$, estas funciones son homogéneas, acotadas por $S(x)=\sum x_j$ y de Lipschitz uno en norma uno. En particular $U_i(e_0)=m_i$ si $i\ge0$.

Para cada $T$ fijo y $d>0$ se tiene
$$
\left|U_i(x)-e^{-T\beta}\mathbb E U_i(L_Tx)\right|
\le C_{T,d}\sum_{j\le i}x_j e^{-d(i-j)} .
\tag{Borde}
$$
Para verlo, se inicia la dinámica en las alturas $Y_l(0)$ para $l\ge0$ y $-\infty$ para $l<0$. Si la fila cero evoluciona con un reloj nuevo, la dualidad de marcas, reflejando las filas y leyendo el tiempo al revés, da exactamente el segundo término de la izquierda para el máximo final centrado con $-wT$. En efecto la contribución desde la fila $i-k$ hacia $i-j$ tiene el factor de pendiente $e^{\lambda(i-k)}e^{\lambda(k-j)}=e^{\lambda(i-j)}$. Si se mantiene la entrada lineal $ws$, la estacionariedad temporal da el primer término. Los caminos desde las filas estrictamente positivas son los mismos. Hacia $l=i-j\ge0$ ambas contribuciones desde cero se acotan por el premio $H(T,l)$ de la semilla libre más $wT$, pues se puede esperar verticalmente desde cero hasta la hora de salida de la frontera. Para $l<0$ no hay contribución. El error en los máximos exponenciales queda acotado en media por $\sum_{j\le i} x_j e^{\lambda(i-j)}\mathbb E e^{bH(T,i-j)}$. La cola factorial del número de marcas de una semilla de [D] §1.1 permite cualquier $d$ fijo.

Por extracción diagonal en los perfiles racionales de soporte finito y la cota de Lipschitz, toda sucesión $i\to\infty$ admite una subsucesión con $U_i\to U$ puntualmente en todos los perfiles de soporte finito. La dominación por $S(L_Tx)$, integrable, y (Borde) dan
$$
\mathbb E U(L_T x)=e^{T\beta} U(x).
\tag{Propia}
$$
Además $U(e_0)\ge c>0$ por (Prefijo). Todavía no se conoce la invariancia de $U$ por traslaciones.

## 4. Identificar los límites sin promediar en la fila

Recordamos los insumos de [D] §§1–2 que se usan a parámetro fijo. Allí se construye una función propia $V$ homogénea, de Lipschitz finito en norma uno, invariante por traslaciones, con $c S\le V\le C S$. Se verifica [D] (Prop) con $\Phi=\beta$. En $V(x)=1$ la cadena de formas $Q_T$ devuelve $y=L_Tx/V(L_Tx)$ después de ponderar la losa por $e^{-T\beta}V(L_Tx)$. En este párrafo conservamos las posiciones absolutas. Se tiene para algún $T>0$ fijo, $d>0$ y $q<1$,
$$
D(x)=\sum_{i,j} e^{d|i-j|}\sqrt{x_i x_j},\qquad
Q_T D(x)\le qD(x)+C .
\tag{Disp}
$$
Esta es [D] (Dr), por la separación estricta (Gap) y (Dis). Además tras identificar traslaciones enteras se cumple la contracción de [D] §2.2 en el costo $\mathcal D$ definido allí. Por (Proy), una función invariante acotada y de Lipschitz finito en norma uno sobre $V=1$ tiene oscilación entre dos formas acotada por una constante por $\mathcal D$. Usaremos ese hecho sólo después de verificar la invariancia.

**Comparación de un desplazamiento por uno.** Sea $F$ la restricción de $U$ a $V=1$. Por (Propia) es armónica acotada para $Q_T$. Si $X_l$ es la cadena a pasos de duración $T$ y $\mathcal V(x)=Q_T(F-F(x))^2(x)$ denota la varianza del paso desde $x$, entonces
$$
\sum_{l\ge0}\mathbb E_x\mathcal V(X_l)<\infty,\qquad
\sum_{l\ge0}\mathbb E_x\mathcal V(\sigma_1 X_l)<\infty .
$$
Son las sumas de varianzas de dos martingalas acotadas, usando que la cadena conmuta con el desplazamiento.

Para $R$ fijo y $\epsilon>0$, desde $x$ con $D(x)\le R$ y desde $\sigma_1 x$ se puede llegar en un paso a sendos entornos de radio $\epsilon$ en norma uno de una misma forma, cada uno con probabilidad al menos $\alpha(R,\epsilon)>0$. En detalle, sea $j$ el primer máximo de $x$. Por $D(x)\ge(\sum_i\sqrt{x_i})^2\ge S(x)^2/x_j$, se tiene $x_j\ge c_R>0$. En la primera mitad de la losa, en la prueba desde $x$, se exige exactamente una marca en $j$ y en la segunda mitad ninguna en $j$. En la prueba desde $\sigma_1x$ se pide que $j$ no suene en toda la losa. En las dos pruebas se congelan $j+1$ durante la primera mitad y $j+2$ durante toda la losa. Así al llegar a mitad del tiempo, $j+1$ tiene masa al menos $c'_R>0$ en ambas pruebas. En la segunda mitad se exigen exactamente $m$ marcas en $j+1$.

Los valores finales externos al par $j+1,j+2$ y los valores de ese par a mitad de tiempo no dependen de las $m$ marcas, pues $j+2$ no suena. Su suma tiene esperanza condicional acotada uniformemente para $V(x)=1$ y $D(x)\le R$, al imponer los requisitos indicados. Basta la cota del primer momento de $S(L_Tx)$ dividida por la probabilidad de las restricciones distintas de las $m$ marcas, al omitir esas marcas para los valores en cuestión. Por Markov se acota la suma por una constante fija con probabilidad condicional al menos $1/2$. Para $m$ grande el par final es exactamente $e^{bm}x'_{j+1}(1,e^\lambda)$ con $x'_{j+1}$ el valor a mitad de tiempo, y el resto es acotado. Dividiendo por $V$, ambas salidas se acercan uniformemente al núcleo $(1,e^\lambda)$ normalizado, situado en los mismos dos índices. Para $m$ fijo ya elegido la probabilidad bajo $Q_T$ es positiva uniformemente, por la cota inferior de la densidad en el evento. Esto prueba la afirmación.

En consecuencia, usando la cota de Lipschitz uno,
$$
|F(x)-F(\sigma_1x)|\le 2\epsilon+
\alpha(R,\epsilon)^{-1/2}
\big(\sqrt{\mathcal V(x)}+\sqrt{\mathcal V(\sigma_1x)}\big)
\quad(D(x)\le R).
$$
En efecto, en cada prueba la diferencia entre el valor inicial y el del núcleo es a lo sumo $\epsilon$ más la raíz de la varianza dividida por la raíz de la probabilidad del evento. Aplicamos la desigualdad en $X_l$. En $D(X_l)>R$ usamos la acotación de $F$ y (Disp). Primero $l\to\infty$, luego $R\to\infty$ y $\epsilon\downarrow0$ dan $\mathbb E_x|F(X_l)-F(\sigma_1X_l)|\to0$. Por armonicidad $F(x)=F(\sigma_1x)$.

Ya se puede aplicar la contracción en el cociente por traslaciones de [D] §2.2. Iterando para dos estados iniciales $x,y$ se obtiene $|F(x)-F(y)|\le C\theta^l\mathcal D(x,y)$ con $\theta<1$. Por homogeneidad,
$$
U=U(e_0)V^0,\qquad V^0=V/V(e_0).
\tag{Unica}
$$

**Ley de los gradientes.** En particular $U_i(x)/m_i\to V^0(x)$ para todo $x$ de soporte finito, ya sin extracción. Se tiene $m_{i-j}/m_i\to1$ para $j$ fijo evaluando en $x=e_j$. En la ley $\mathbb E_i^b$, el mismo cociente funcional es la esperanza del máximo de los $x_j Z_j$ con
$$
Z_j=\exp\{b(Y_{i-j}(0)-Y_i(0))-\lambda j\},\qquad Z_0=1.
$$
Para $x_0=u>0$ y $x_j$ fijos, su derivada derecha en $u$ es la probabilidad de que $\max_{j\ne0} x_j Z_j\le u$. Por convergencia de funciones convexas, esas derivadas convergen en cada punto de diferenciabilidad del límite, como se ve acotándolas entre secantes a ambos lados. Por [D] (Rep) el límite corresponde al mismo máximo con $Z_j=\exp\{b h_{-j}-\lambda j\}$ bajo $\nu_{b,r_*}$. Eligiendo umbrales positivos sin átomos en cada coordenada se obtiene convergencia de las distribuciones conjuntas. La ley límite vive en coordenadas estrictamente positivas, por lo que se puede tomar logaritmos. Esto prueba la segunda parte de (FilaInclinada).

## 5. Convergencia del prefactor

La convergencia de los cocientes vecinos no implica por sí sola la de $m_i$. Para probarla usamos el desplazamiento positivo de la cadena de formas y sumamos (Borde) en una ventana de índices.

Tomemos $X_0=e_0/V(e_0)$ y la cadena de §4 sin identificar traslaciones. Sean $J_l$ el primer índice del máximo de $X_l$, $x_l=\sigma_{-J_l}X_l$ y $d_l=J_{l+1}-J_l$. Se cumple
$$
\sup_l\mathbb E D(x_l)<\infty,\qquad
\sup_l\mathbb E |d_l|^2<\infty,\qquad
\liminf_{n\to\infty}\frac{\mathbb E J_n}n>0 .
\tag{Marcha}
$$
La primera sigue de (Disp). Para la segunda observemos que $\sum_j e^{d|j|}(x_l)_j\le D(x_l)$ por $(x_l)_j\le(x_l)_0$. Si $y=\sigma_{-J_l} X_{l+1}$, la ley de $y$ dado $X_l$ es $Q_T(x_l,\cdot)$ y
$$
\mathbb E\left[\sum_j e^{d|j|}y_j\mid X_l\right]\le
C_T \sum_i e^{d|i|}(x_l)_i .
$$
En efecto en el primer momento la normalización se cancela con la densidad, y basta sumar por columnas, con el momento exponencial del desplazamiento a tiempo fijo. Si $|d_l|>z$, o el máximo de $y$ es menor que $e^{-dz/2}$, lo que implica $D(y)\ge c e^{dz/2}$, o la suma ponderada supera $e^{dz/2}$. Ambas probabilidades tienen cola exponencial uniforme.

Para la tercera, el semigrupo de §4 y el mismo argumento de cancelación dan, para $\epsilon,\delta>0$,
$$
\mathbb E\sum_{j\le\epsilon nT}(X_n)_j
\le C e^{nT(\delta\epsilon-\beta)}B_{nT}(b,\lambda-\delta),
$$
donde $B_s$ es la suma de columnas en media de [D] §1. Por $\Phi_\lambda(b,\lambda)>0$, tomando $\epsilon$ pequeña y después $\delta$ pequeña, esta cantidad decae exponencialmente. El máximo de $X_n$ no puede ser menor que $e^{-an}$ salvo probabilidad $O(e^{-an})$ por (Disp), para cualquier $a>0$. Eligiendo $a$ menor que la tasa anterior resulta $\mathbb P(J_n\le\epsilon nT)\to0$. Siempre $J_n\ge0$ por el sentido de los movimientos y la elección inicial.

En las formas centradas $x$ con $V(x)=1$ definimos el defecto
$$
e_j(x)=U_j(x)-e^{-T\beta}\mathbb E U_j(L_Tx).
$$
Por (Borde), para $j\ge1$, $|e_j(x)|\le C e^{-dj}D(x)$, usando el $d$ de (Disp). Además
$$
e_j(x_l)=U_j(x_l)-\mathbb E[U_{j-d_l}(x_{l+1})\mid X_l]
$$
por homogeneidad y traslación. Para $1\le L<L'$ sumamos esta igualdad en $L<j\le L'$ y promediamos en $0\le l<n$. Al telescopar las sumas sin desplazamiento aparecen los bordes
$$
A_L(l)=\sum_{j=L-d_l+1}^{L} U_j(x_{l+1}).
$$
La suma orientada para $d_l<0$ significa $-\sum_{j=L+1}^{L-d_l}$. Como $U_j(x)\le S(x)\le C$ en la sección normalizada, obtenemos
$$
\left|\frac1n\sum_{l<n}\mathbb E[A_{L'}(l)-A_L(l)]\right|
\le C e^{-d L}+C(L'-L)/n .
\tag{DosBordes}
$$

Supongamos que $m_L\to a_1$ en alguna subsucesión. Por (Unica), para cada entero fijo $j$, $U_{L+j}(x)\to a_1 V^0(x)$ a lo largo de ella, pues $m_{L+j}/m_L\to1$. La convergencia es uniforme en las formas centradas con $V(x)=1$ y $D(x)\le R$ para $R$ fijo. En efecto tienen colas en norma uno uniformemente pequeñas por el peso $e^{d|j|}$, y se usan redes finitas y la cota común de Lipschitz. Por (Marcha) y acotación de $U_j$,
$$
\sup_l\mathbb E\left| A_L(l)-d_l\,a_1/V(e_0)\right|\longrightarrow0
$$
en esa subsucesión. Se trunca primero $|d_l|$ y se descarta $D(x_{l+1})>R$ por Cauchy–Schwarz, luego se usa la convergencia uniforme en los índices restantes.

Si hubiera dos valores límite $a_1,a_2$, elegimos $L,L'$ grandes en las respectivas subsucesiones, $L'>L$, en (DosBordes). Para cada par enviamos $n\to\infty$. Como $n^{-1}\sum_{l<n}\mathbb E d_l=\mathbb E J_n/n$ está separado de cero por (Marcha), al aumentar $L,L'$ queda $a_1=a_2$. Por (Prefijo) el límite es positivo. Esto completa (FilaInclinada).

## 6. La corriente tras integrar entre dos alturas

Para las filas con entrada lineal pongamos $s_i=b^{-1}\log(M_{i-1}/M_i)$. A tiempo cero sustituimos el peso de la raíz por el promedio de pesos
$$
\int_0^1 \exp\{b[(1-u)Y_i+u(Y_{i-1}-s_i)]\}\,du
=e^{bY_i}\varphi\big(b(\eta_i-s_i)\big),\qquad
\varphi(z)=\int_0^1 e^{uz}\,du.
$$
Se normaliza después de integrar. La ley así obtenida tiene $\eta_i$ de media exactamente $s_i$, porque $z\varphi(z)=e^z-1$ y vale (DosRaices). El primer momento absoluto existe por la misma identidad. Por (FilaInclinada), $s_i\to s=r_*$ y estas leyes convergen localmente a
$$
\bar\nu(dh)=
\frac{\varphi(b(\eta_0-s))}{\mathbb E_\nu\varphi(b(\eta_0-s))}\,\nu(dh),
\qquad \nu=\nu_{b,s}.
$$
En efecto $e^{b(\eta_i-s_i)}$ bajo la inclinación inicial converge en ley a $e^{b(\eta_0-s)}$, con media uno en ambos lados por (DosRaices) y [D] (Raiz). La familia es entonces uniformemente integrable y $\varphi(z)\le1+e^z$. El primer límite aquí es siempre $i\to\infty$ a $b$ fijo.

**Identidad de primer orden.** Al bajar después $b\downarrow0$, localmente en la pendiente,
$$
\boxed{\begin{aligned}
\mathbb E_{\bar\nu}\eta_0&=s,\\
\mathbb E_{\bar\nu}f(\eta_0)&=
w-\tfrac b2\{1+(2+s)(w-1)\}+o(b).
\end{aligned}}
\tag{Simetria}
$$
Por [D] §7 y [E] §6.1 (N2), para $\eta=\eta_0$ se cumple $\mathbb E_\nu e^{b(\eta-s)}=1$ y $\mathbb E_\nu f(\eta)\varphi(bf(\eta))=w$. La primera da la afirmación de pendiente. Para la corriente necesitamos la integrabilidad uniforme de $(e^{b\eta}-1)/b$ a lo largo de sucesiones $b\downarrow0$. Recordamos la justificación de [E] §6.1, que sirve también con $s$ convergente en el compacto. Por (N3) las medias de las partes positiva y negativa convergen a $v(s_0)-1$ y $v(s_0)-1-s_0$ si $s\to s_0$. Estas cotas dan ajuste en un sitio y la variación total por un traslado de $j$ sitios es $O(b|j|)$ por (Raiz). La ley a un tiempo fijo sin el peso de (SemI) difiere en variación total en $O(b)$ porque $h_0(t)\ge0$. Por cono finito todo límite es invariante espacial y temporalmente. Si tiene densidad media $s'$ y corriente $w'$, la truncación da $w'\le v(s_0)$ y $w'-s'\le v(s_0)-s_0$. Por el principio variacional de [A], $w'-c s'\ge v(s_0)-c s_0$ con $c=v'(s_0)\in(0,1)$. Las dos cotas deben ser igualdades. Se conservan ambas medias en el límite, lo que da la integrabilidad uniforme indicada. También es uniformemente integrable $f(\eta)\varphi(b f(\eta))=(e^{bf(\eta)}-1)/b$, por $f=1+\eta^+$.

Escribamos $z=b(\eta-s)$. La diferencia $[(1+e^z)/2-\varphi(z)]/b$ es no negativa, acotada por $|e^z-1|/b$ y tiende a cero en ventanas acotadas de $\eta$. Por lo anterior $\mathbb E_\nu\varphi(z)=1+o(b)$. Por otra parte,
$$
f(\eta)\frac{\varphi(b f(\eta))-\varphi(z)}b
\longrightarrow \tfrac12 f(\eta)(f(\eta)-\eta+s_0)
$$
en ventanas acotadas. En $\eta\ge0$ los dos argumentos difieren en $b(1+s)$, y $0\le\varphi'\le\varphi$, de modo que el módulo se acota por $C f(\eta)\varphi(b f(\eta))$. En $\eta<0$ se acota por $C(1+|e^{b\eta}-1|/b)$ usando que $\varphi$ queda entre uno y la exponencial. Se puede pasar a la media. Como $f(f-\eta)=f+\eta^-$, en el límite se obtiene
$$
\tfrac12\big[(1+s_0)v(s_0)+v(s_0)-1-s_0\big].
$$
Esto prueba (Simetria) por compacidad. Con los momentos exponenciales uniformes de [E] (N5) se puede tomar $O(b^2)$ en vez de $o(b)$ mediante Taylor, pues entonces $\mathbb E_\nu \eta=s+O(b)$ y $\mathbb E_\nu f=w+O(b)$. La versión de primer orden no requiere esa estimación.

**Signo del coeficiente.** Para $s<0$ se tiene $v(s)\le1+1/|s|$. Damos una prueba. En un período $N$ y torsión positiva entera $L$ usamos un perfil no decreciente con brechas $d_i=h_i-h_{i-1}\ge0$ de suma $L$. Cuando suena $i$ se aumenta allí en uno y se empujan en uno todos los empates consecutivos a derecha, hasta antes de la primera brecha estrictamente positiva. Esta dinámica domina la de OSBD iniciada en el mismo perfil, por preservación del orden y porque en un perfil no decreciente el salto propio de OSBD vale uno. En las brechas se mueve una unidad desde la primera positiva estrictamente a la derecha de $i$ hacia $i$, admitiendo una vuelta completa.

La ley uniforme sobre composiciones débiles de $L$ en $N$ partes es invariante. En efecto para cada posible posición receptora $i$ con $d_i>0$ en el resultado, el donante previo pudo ser cualquier sitio desde $i+1$ hasta el siguiente positivo inclusive, contando la vuelta si corresponde. Deshaciendo el traslado se obtiene exactamente una transición por cada posibilidad, y las distancias suman $N$. El número de transiciones entrantes contando bucles coincide con el de salientes. La ganancia media en un sitio por unidad de tiempo es la distancia media al siguiente positivo por simetría. La probabilidad de distancia mayor que $k$ es la de $k$ ceros consecutivos, a lo sumo $((N-1)/(N+L-1))^k$ contando composiciones, para $0\le k<N$. La media es a lo sumo $1+(N-1)/L$. A período fijo la diferencia respecto de la recta inicial es acotada y la comparación da $v_N(-L/N)\le1+(N-1)/L$ por (Fin) de [multilineas.md](multilineas.md) §1. Tomando $L/N\to |s|$ se obtiene la cota anunciada por (Clon) y la continuidad de Lipschitz uniforme de [objetivo.md](objetivo.md) §3.2.

En consecuencia $1+(2+s)(v(s)-1)$ es al menos uno para $s\ge-2$ y al menos $2/|s|$ para $s<-2$. Como $w-v(s)=\Delta_b(s)/b=o(b)$ por [G] (Pol), resulta en cada compacto, para $b$ pequeño,
$$
\boxed{\mathbb E_{\bar\nu} f(\eta_0)\le v(s)-c_K b,\qquad
\mathbb E_{\bar\nu}\eta_0=s.}
\tag{Defecto}
$$
En particular no existe una ley estacionaria y espacialmente invariante para la dinámica ordinaria que reproduzca **ambas** medias a error $o(b)$. Esto lo excluye la desigualdad variacional con pendiente de soporte $v'(s)$. Tampoco sirve una mezcla de equilibrios en una ventana de pendientes de ancho $O(b)$ que reproduzca las dos medias a esa precisión. Una comparación para la corriente corregida que incorpore el término lineal no queda descartada.

## 7. Una obstrucción a usar sólo el orden de una marginal

Mostramos que las dos identidades escalares, el cambio de raíz espacial y aun un encaje estocástico de la marginal simetrizada entre dos equilibrios a distancia $O(b)$ no alcanzan por sí solos. Esta construcción auxiliar **no** satisface necesariamente (SemI) y no se usa como ejemplo de dinámica de OSBD.

Fijemos $s$ interior, $1<\gamma<2$ y $w_b=v(s)+b^\gamma$. Escribamos $T_x(k)=\mathbb P_{\mu_x}(\eta_0\ge k)$ para los equilibrios ordinarios enteros. Por [A] están ordenados en $x$. Para una constante grande $K$, sea
$$
A_+=v(s)-v(s-Kb),\qquad
A_-=Kb-v(s+Kb)+v(s).
$$
Son las disminuciones de $\mathbb E\eta^+$ y $\mathbb E\eta^-$ al pasar de $s$ a $s-Kb$ y $s+Kb$, respectivamente. Para $b$ pequeño ambas son al menos $c Kb$ por (CU) y la separación de $v'$ de cero y uno. Para $0\le z\le\min(A_+,A_-)$ definimos una ley $\pi_z$ por sus colas
$$
T(k)=
\begin{cases}
(1-z/A_+)T_s(k)+(z/A_+)T_{s-Kb}(k),& k\ge1,\\
(1-z/A_-)T_s(k)+(z/A_-)T_{s+Kb}(k),& k\le0 .
\end{cases}
$$
Las colas son no crecientes incluso entre cero y uno, porque se aumenta la de cero y se reduce la de uno. Están entre las de las dos pendientes extremas. Las dos partes de $\eta$ disminuyen su media en $z$, por lo tanto $\mathbb E_{\pi_z}\eta=s$ y $\mathbb E_{\pi_z} f=v(s)-z$. Todos los momentos exponenciales a parámetro suficientemente pequeño están acotados uniformemente por [F] (EspP) a longitud uno con la potencia de [G] (Pol).

Formamos $\nu_-^z$ ponderando $\pi_z$ por $1/\varphi(b(\eta-s))$ y normalizando. Entonces $\mathbb E_{\nu_-^z}e^{b(\eta-s)}=1$ exactamente, y su simetrización es $\pi_z$. Para $z=O(b)$, por Taylor como en §6,
$$
\frac{\mathbb E_{\nu_-^z} e^{bf}-1}{b}
=v(s)-z+\tfrac b2\{1+(2+s)(v(s)-1)\}+O(b^2).
$$
En efecto $1/\varphi(x)=1-x/2+O(x^2)$ en la recta, con resto global por el crecimiento a lo sumo lineal de la función. El término lineal del normalizador se anula. Las colas exponenciales justifican el resto. Por el signo estricto de §6, tomando $K$ grande la expresión excede $w_b$ en cero y es menor que $w_b$ para $z=C b$ con $C$ fijo suficientemente grande y $Cb\le\min(A_+,A_-)$. Por continuidad se obtiene exactamente $1+b w_b$ como momento de $e^{bf}$ para un $z$ intermedio.

Ahora se pueden tomar gradientes independientes con ley $\nu_-^z$ en $i\le0$ y ley $e^{b(\eta-s)}\nu_-^z$ en $i>0$. Anclamos en $h_0=0$. El cambio de raíz (Raiz) a $\lambda=bs$ vale para todas las funciones cilíndricas, pues el factor $e^{b h_j+\lambda j}$ intercambia las leyes de los gradientes situados entre las dos raíces. Valen las dos identidades escalares con $s,w_b$ y el orden de la marginal simetrizada, aunque $w_b-v(s)=b^\gamma$ supera cualquier múltiplo fijo de $b^2$. El ejemplo separa esas restricciones de la información dinámica sobre las demás filas. Para aplicar la interfaz auténtica a (Objetivo) falta una estimación de orden $b^2$ de la corriente con su corrección lineal, usando información adicional de la evolución.
