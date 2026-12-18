# Dos cotas para el defecto de OSBD

Reparaciones locales e interpolación por restricciones de visita

PROBABILIDAD · NOTA DE TRABAJO · 11 DE DICIEMBRE DE 2026

[Índice de las notas](00_Indice_OSBD.md)

---

**Problema.**

En los mismos relojes de Poisson de tasa uno, $L$ es el máximo libre en $k$ filas hasta $t$, $h_F$ es la altura plana y $N=N^{\mathrm{pp}}$ cuenta las filas sin marca de la geodésica libre canónica, con el desempate inferior de [2]. Escribimos

$$
E_k=L-h_F,\quad \ell=t/k,\quad D=\sqrt\ell,\quad Q=k/\ell,\quad
 \sigma=Dk^{1/3},\quad g=t+2\sqrt{tk},\quad \Lambda=\log(2+kt).
$$

Usamos $\kappa=\kappa_\infty=((1+\sqrt5)/2+9\sqrt3/(4\pi)-2/3)^{-1}$ de [L]. El símbolo $\lesssim_{\log}$ admite un factor $C\Lambda^C$. La meta es

$$
\mathbb{E}|E_k-\kappa N|\lesssim_{\log} R_k,\qquad
             R_k=\sqrt k+Q/D. \tag{4}
$$

**Avance.**

Para $k=t^{a+o(1)}$, $9/13<a<3/4$ fijo, a partir de los insumos de las notas del proyecto indicados al final, el argumento da

$$
\boxed{\quad \mathbb{E}(E_k-\kappa N)_+\lesssim_{\log} R_k,\qquad
                \mathbb{E}(\kappa Q-E_k)_+\lesssim_{\log} Q\ell^{-1/6} .\quad} \tag{A∗}
$$

La primera cota elige una escala de reparación en cada salto. Para la segunda se imponen las visitas una franja por vez. Con un sufijo libre se obtiene primero $Q\ell^{-1/8}$, que basta para $a<39/55$. La sección 6 estima conjuntamente un retorno y la falta de una marca común para llegar a $Q\ell^{-1/6}$.

**Consecuencia puntual.**

El conteo de [2] permite cambiar $Q$ por $N$ con costo $O_{\log}(R_k)$. Luego

$$
\mathbb{E}|E_k-\kappa N|+\mathbb{E}|E_k-\kappa Q|\lesssim_{\log} R_k+Q\ell^{-1/6}.
$$

Como $Q/\sigma=\ell^{\xi+o(1)}$, $\xi=(13a-9)/(6(1-a))$, resulta, para $S\le G_t\le F$,

$$
\frac{h_{G_t}(t,k)-(g-\kappa Q)}{\sigma}\ \Longrightarrow\
 {\mathrm{TW}}_{\mathrm{GUE}}\qquad \text{si }\quad \frac9{13}<a<\frac57.
$$

Ésta es una propuesta de extensión sujeta a los lemas previos. No afirma convergencia de campos ni incluye el extremo $5/7$.

**Qué queda abierto.**

La identidad $\mathbb{E}|X|=2\mathbb{E} X_+-\mathbb{E} X$, aplicada a $X=E_k-\kappa N$, reduce (4) a probar $\mathbb{E} E_k\ge\kappa \mathbb{E} N-O_{\log}(R_k)$. En particular, basta una estimación de media. La tasa obtenida prueba (4) para $k\le\ell^{7/3}$ dentro del rango indicado. La extensión de (4) hasta $a<3/4$ queda abierta.

**Guía de lectura.**

La sección 1 trata el exceso sobre el costo de Palm. Las secciones 2 y 3 estiman el costo mínimo en una caja determinista. La sección 4 recupera los bordes por recursión. La sección 5 permite sumar sobre las cajas elegidas por los óptimos. La mejora en la sección 6 se puede leer junto con la sección 3. La sección 7 reúne las cotas y explica las dos restricciones que producen el exponente $1/6$.

<a id="sec-1"></a>

## 1. Costo local sobre la propia canónica

Esta sección usa la canónica de menor etiqueta de [2], la representación de Palm de [L, §§4–6], el núcleo (KB) de [R] y los insumos de primer momento de [C,U,S]. Escribimos $X\lesssim_{\log}Y$ si $X\le C\Lambda^C Y$, $\Lambda=\log(2+kt)$. Para los controles simultáneos elegimos las potencias de excepción antes de las uniones polinómicas. En el control de bloques de [M, Prop. 12.4] basta el término fijo $(kt)^{-30}$ de esa proposición. Trabajamos con $k=t^{a+o(1)}$, $9/13<a<3/4$. Denotamos por $\pi$ la canónica, $N=N^{\mathrm{pp}}$ el número de filas que omite y $\kappa=\kappa_\infty$. Los perfiles $A_i(z),C_i(z)$ son los máximos en $(0,z]$ hasta la fila $i$ y en $(z,t]$ desde la fila $i$.

**Resultado.**

Se construye una suma $F$ de puntajes locales de $\pi$ y una variable no negativa $R$ tales que

<a id="eq-u1"></a>

$$
E_k\le F+R,\qquad
 \mathbb{E} R+\mathbb{E}|F-\kappa N|
 \lesssim_{\log} R_k.
 \tag{U1}
$$

En particular se obtiene el primer signo de (A∗). La elección de escala se hará antes de calcular la media condicional del puntaje. Es importante que el test que decide la escala use datos recuperables fuera de la ventana elegida.

### 1.1. Filas descartadas y huecos

Sea $j=\min(r-1,k-r)$ para una fila $r$ y $R_e=\lceil\sqrt k\,\Lambda^4\rceil$. Cobramos directamente las $O(R_e)$ filas con $j\le 2R_e$. En el interior $j>2R_e$ nos interesan los saltos $h\to h+2$ de tiempo $s$ y centro $r=h+1$. Se restringen a la ventana temporal determinista de [2, §2], con error despreciable. Sea $\mathcal{I}$ su conjunto y $C_2=|\mathcal{I}|$. Definimos

$$
G_r^- =A_h(s-)-A_{h-1}(s-),\qquad
 G_r^+ = C_{h+2}(s)-C_{h+3}(s).
$$

Las siguientes cotas de primer momento bastan:

$$
\mathbb{E} C_2 \lesssim_{\log} Q,
$$

<a id="eq-u3"></a>

$$
\mathbb{E}(N-C_2) \lesssim_{\log} \sqrt k+Q/\ell+k^{2/3}/\ell,
 \tag{U3}
$$

$$
\mathbb{E}\#\{r\in\mathcal{I}:\min(G_r^-,G_r^+)\le x\}
  \lesssim_{\log} Q(x+1)/D+k^{2/3}/\ell ,
 \qquad x\ge0.
$$

Para recordarlas, en una fibra de longitud $n=\lceil C\Lambda^2\rceil$ el flujo de un salto de desplazamiento $d$ es el flujo de pivote ordinario con $d$ pares iniciales nulos, por [2, §1]. La masa de pivotes integrada es $O(t)$. En la fibra derecha buena los pesos de dos y tres pares son a lo sumo $C\Lambda^Cp^2$ y $C\Lambda^Cp^3$, $p=(1+D)^{-2}$. En efecto, cada cero en una composición libre con extremos de orden $nD$ cuesta $O(1/D)$, el orden cuesta a lo sumo $n$ por rotación y las paredes tienen aceptación al menos $1/2$. Tras dos pares nulos, el hueco futuro es la primera parte residual de la composición futura. Exigirla menor o igual que $x$ añade el factor $O((x+1)/D)$ antes de imponer el orden. Para el pasado se usa la primera parte del puente izquierdo, condicionado también a que sea positiva. Las dos composiciones izquierdas llevan la barrera cero y su probabilidad de orden y primera parte positiva es al menos $1/n-O(D^{-1})$ antes de las paredes, como en [U, sección de cirugía]. El mismo factor, salvo logaritmos, controla así el hueco pasado.

La masa irregular derecha de cada desplazamiento $d\ge2$ se acota por la de dos pares nulos de [U, §1]. La irregularidad izquierda es exterior a la fibra derecha y, sobre la derecha buena, se cobra multiplicada por $C\Lambda^Cp^2$. Ambas sumas son $O_{\log}(k^{2/3}/\ell)$ por [S, prueba de (A2')], pues $\sum_h |\mathcal{W}_h|/\min(h,k-h+1)\lesssim_{\log}\ell k^{2/3}$. Los desplazamientos, el bloque inicial y el terminal están acotados por una constante salvo la excepción de [M, Prop. 12.4]. Por ello todos los saltos más largos juntos cuestan $O_{\log}(tp^3+k^{2/3}/\ell)$, incluyendo la multiplicidad de filas omitidas. Junto con el recorte del borde, esto prueba (U3).

### 1.2. Elección de la escala y compatibilidad

Fijamos $B=C_1\Lambda$, $T_i=2^i\lceil\Lambda^3\rceil$ y $H_i=\lceil T_i\Lambda^{10}\rceil$ para $0\le i\le I$, con $I$ máximo tal que $H_I\le\ell$. En cada salto centrado en $r$ escribimos $a_i=s-H_i$, $b_i=s+H_i$. El nivel $i$ es admisible si

1. $A_h(a_i)-A_{h-1}(a_i)>K\sqrt{H_i\Lambda}$ y $C_{h+2}(b_i)-C_{h+3}(b_i)>K\sqrt{H_i\Lambda}$,

2. los cuatro totales de $h,h+2$ en las dos semiventanas, sin la marca de $s$, difieren de $H_i$ en a lo sumo $K\sqrt{H_i\Lambda}$,

3. $\pi$ ya recogió una marca de $h$ antes de $a_i$ y recoge una de $h+2$ después de $b_i$.

Tomamos $K$ fijo suficientemente grande. En el evento regular todos los incrementos de los perfiles vecinos y los relojes físicos en subintervalos de $[a_i,b_i]$ difieren de sus duraciones en a lo sumo $(K/8)\sqrt{H_i\Lambda}$, por [C, regularidad extendida] y $H_i\le\ell$. Las dos primeras condiciones implican entonces la tercera. En efecto, ninguna entrada a la fila $h$ en un tiempo $z\ge a_i$ mejora el prefijo que ya ocupaba $h$ en $a_i$, pues $A_{h-1}(z)-N_h(a_i,z]<A_h(a_i)$. Lo mismo vale para el sufijo. En toda la ventana $A_h$ y $C_{h+2}$ evolucionan por sus propios relojes. Las constantes absorben las convenciones de la marca central.

Para los incrementos de perfil basta también [T, (MC)] en el aspecto de [2]. En efecto, la derivada local difiere de uno en $O(1/D)$ y $H_i\le D^2$. Se tienen $s-H_i>0$, $s+H_i<t$ por la localización.

Con $s_j=Dj^{1/3}$ y $H_i\ge\Lambda^{13}$ el término $H_i\Lambda/s_j$ de (MC) es despreciable frente a $\sqrt{H_i\Lambda}$ por $j\ge R_e$. Si falla el blindaje de un lado, el hueco del salto es a lo sumo $C\sqrt{H_i\Lambda}$ por la misma regularidad. Esta implicación se usa sólo para estimar la frecuencia de fallos.

Sea $J_r$ el mayor nivel admisible y $J_r=-1$ si no existe. Por (U3),

<a id="eq-u4"></a>

$$
\mathbb{E}\#\{r\in\mathcal{I}:i\text{ no admisible}\}
 \lesssim_{\log} Q\sqrt{H_i}/D+k^{2/3}/\ell .
 \tag{U4}
$$

En los niveles admisibles se usa el costo $f_{r,T_i}$ de [L, §5], el mínimo de $J^-$ y $1+J^+$ en las marcas de la fila intermedia hasta $T_i$ a cada lado, calculado con los relojes de la terna y truncado en $[0,B]$, con valor $B$ para el mínimo vacío. En cada semilado la terna $(P,N_0,Q_0)$ cuenta respectivamente los relojes de $(h,r,h+2)$ en el pasado y de $(h+2,r,h)$ en el futuro, leídos desde $s$ sin la marca central. Con las convenciones laterales de [L],

$$
T_{N_0}Q_0(u)=N_0(u)+\sup_{0\le v\le u}(Q_0(v)-N_0(v)),\qquad
 I=T_{N_0}Q_0-Q_0,\qquad J=P-T_{N_0}Q_0.
$$

Se toma el mínimo pasado de $J^-$ y el futuro de $1+J^+$, siempre en marcas de $N_0$. La asimetría cuenta la marca insertada. Escribimos

$$
F=\sum_{r\in\mathcal{I}:J_r\ge0} f_{r,T_{J_r}} .
$$

En la reparación temprana de [M, §12] las rachas de filas malas tienen longitud acotada por una constante salvo una excepción de probabilidad despreciable, y la pérdida por racha es $O(\Lambda)$ por [C, §§3–4]. Cada una empieza en una fila omitida. Un salto admisible tiene en ambos flancos marcas reservadas entre $T_i$ y $H_i$ por las cotas uniformes de espera, y la reparación temprana llega a la fila precedente con atraso $O(\Lambda)$. Su racha es aislada. La primera marca posterior de la fila omitida está a distancia $O(\Lambda)$ y da un candidato de costo $O(\Lambda)$, de modo que el corte $B$ no reduce el costo realizado si $C_1$ es grande. En efecto, la reparación ordinaria pierde sólo $O(\Lambda)$ marcas iniciales en $h$ y en $h+2$, por lo que conserva marcas de ambas filas fuera del intervalo de sustitución. El reemplazo del arco en $[s-T_i,s+T_i]$ es el de [L, §5]. Si dos reemplazos comparten una fila, la distancia entre saltos supera ambos $H_i$ respectivos y queda una marca de esa fila entre las ventanas de reemplazo. En el resto de los casos se preserva el orden por las marcas de flanco. Para pasar de la cadena de marcas al camino físico basta salir de cada fila recorrida antes de la terminal por su última marca elegida. Las marcas adicionales que se recojan no bajan el peso. El pegado simultáneo da $E_k\le F+R$, donde

$$
\mathbb{E} R\lesssim_{\log}
 \mathbb{E}(N-C_2)+\mathbb{E}\#\{r\in\mathcal{I}:J_r=-1\}+1
 \lesssim_{\log} R_k .
$$

En los sucesos excepcionales basta usar el número total de marcas y Cauchy–Schwarz. Se usó $k^{2/3}/\ell\lesssim Q/D$ para los exponentes de esta nota.

### 1.3. Desintegración exterior con longitud variable

Ponemos $Z=F-\kappa\#\{r\in\mathcal{I}:J_r\ge0\}$ y $M=\sqrt Q$. El test será $\tanh(Z/M)$. En el sumando del centro $r$ retiramos de $Z$ todos los términos con centro a distancia a lo sumo dos de $r$. La diferencia con el valor $Z_{\mathrm{ext}}$ obtenido es a lo sumo $5(B+\kappa)$.

Aplicamos Mecke en una marca de la fila $h+2$ a tiempo determinista $s$, separando la escala $i=J_r$. Fijamos el exterior de la terna en $(a_i,b_i)$ y sus cuatro totales. Se añaden los estados $I_{H_i}^\pm$ de los dos procesos de tres relojes. Las siguientes afirmaciones valen para todas las realizaciones regulares seleccionadas con esos datos y nivel $i$ admisible.

1. La canónica antes de $a_i$ y después de $b_i$ es fija por el desempate de [L, §6]. En particular, la tercera condición a todos los niveles mayores se lee allí. Los huecos de esos niveles son exteriores y sus totales se calculan añadiendo los conteos externos a los ya fijados. Por ello la exigencia de que fallen todos los niveles mayores es fija.

2. El argumento de [S, §4] fija los valores $A_j(b_i)$ para $j\le h+2$ y $C_j(a_i)$ para $j\ge h$. En particular $A_{h+1}(b_i)=A_h(s)+Q^+(H_i)+I_{H_i}^+$ y análogamente al otro lado.

3. Para un salto posterior de centro $r'>r+2$, desde $h'=r'-1$, la tercera condición a cualquier escala se lee en la canónica fija. Si falla, no hay que evaluar los otros requisitos. Si se cumple, el extremo izquierdo $a'$ de esa ventana es posterior a $b_i$, y la canónica ya ocupa $h'$ antes de $a'$. Los dos valores $A_{h'}(a'),A_{h'-1}(a')$ se calculan restringiendo a etiquetas $\le h+2$ en $b_i$. En efecto, un óptimo que pase más arriba debe cruzarse con la canónica antes de $a'$ y el intercambio de prefijos preserva la optimalidad. Los valores restringidos son fijos por el punto anterior. Los datos de futuro y los relojes de esta terna son exteriores. La inversión de tiempo y filas prueba lo mismo para un salto anterior. Así $Z_{\mathrm{ext}}$ es fijo en la fibra indicada.

Para justificar el uso de estos hechos sin condicionar los puentes a la regularidad, en cada fibra usamos el selector auxiliar siguiente. Dentro de la ventana se prolongan $A_h$ desde $a_i$ y $C_{h+2}$ desde $b_i$ exclusivamente por sus relojes. Después de la ventana se reanuda la recurrencia con los valores terminales de esas prolongaciones, fijos por los totales. Se ensayan las dos supervivencias locales y el test de continuación exterior de [L, §6] con estos perfiles. Los estados terminales y los totales determinan la continuación. En toda realización regular que satisface los dos primeros requisitos de admisibilidad, este selector equivale a la selección verdadera y fuerza el tercer requisito. Más explícitamente, el perfil privado $A_h+C_{h+2}$ debe quedar por debajo o al nivel del máximo a la izquierda de $s$ y estrictamente debajo a la derecha. En el interior esto está incluido en $J^\pm\ge0$ hasta $H_i$. La continuación de las dos condiciones de inserción usa $I^\pm(H_i)$ y los incrementos exteriores por la identidad de reflexión de [L]. La caracterización del último maximizador en [L] da la equivalencia con la marca del salto. Se multiplica por los dos primeros requisitos, los fallos mayores y el test exterior. El producto de estos dos últimos factores se extiende como función de los datos por su media condicional en las realizaciones regulares seleccionadas con nivel $i$ admisible, tomando cero si su masa es nula. Es constante allí por los tres puntos anteriores. El error de la sustitución en la integral no condicionada de Mecke está acotado por $C B$ veces la masa de las realizaciones irregulares. Se trata de una cantidad menor que cualquier potencia prescrita tras sumar las escalas, pues los errores globales en los relojes y perfiles se fijaron antes de aplicar Mecke. No se necesita una cota inferior para la probabilidad de continuación.

Al fijar una marca en Mecke, la masa integrada de las anomalías se puede acotar también por $\mathbb{E}[\#\{\text{marcas}\}\mathbf{1}_{\text{anomalía}}]$ con los relojes originales, permitiendo una unidad de margen en los conteos. La regularidad se usa sólo para las dos filas externas y sus vecinos exteriores.

En el selector auxiliar la ley local dados los totales y estados es la del núcleo terminal de [R]. El argumento de (KA)–(KB) se aplica uniformemente para $H_i\ge\Lambda^{13}$ y $\Lambda^3\le T_i\le H_i/\Lambda^{10}$, pues los cocientes de Stirling y la suma sobre tableaux usan solamente estas desigualdades, la cota polinómica superior de $H_i$ y los totales típicos. La diferencia entre la media de Palm del costo truncado y $\kappa$ es $O_{\log}(T_i^{-1/2})+O_A((kt)^{-A})$ por la cota de ruina de [S, §3] y la cola exponencial del costo de [L], aumentando $C_1$. Por tanto, el error en la media centrada contra el test exterior es a lo sumo $C\Lambda^C H_i^{-1/2}$ veces la masa seleccionada del nivel, más el error excepcional anterior.

Para $i<I$, la masa de $J_r=i$ está acotada por (U4) a nivel $i+1$. Para $i=I$, se usa $H_I\asymp\ell$ y $\mathbb{E}C_2\lesssim_{\log}Q$. Así

$$
\mathbb{E}\sum_{r:J_r\ge0}H_{J_r}^{-1/2}
 \lesssim_{\log}Q/D+k^{2/3}/\ell .
$$

Restituir los vecinos cuesta $C B^2\mathbb{E} C_2/M$ por la propiedad de Lipschitz, pues cada centro se puntúa una sola vez. Como $|z|\le M+z\tanh(z/M)$, obtenemos

$$
\mathbb{E}|Z|\lesssim_{\log}
 \sqrt Q+Q/D+k^{2/3}/\ell .
$$

Sumando (U3) y (U4) a escala cero queda probada (U1). El uso de la mayor escala admisible es lo que permite multiplicar el costo $H_i^{-1/2}$ por la frecuencia de fallo de la escala siguiente.

<a id="sec-2"></a>

## 2. Conteo en un intervalo interior de una caja determinista

Sea $V=M\lambda$, con $\lambda\asymp\ell$, $c\ell^{11/10}\le M\le C\ell^{5/4}$, y pongamos en esta sección

$$
D'=\sqrt\lambda,\quad q=M/\lambda,\quad
 p=(1+D')^{-2},\quad s_M=D'M^{1/3},\quad w_M=s_M^2 .
$$

Sea $J$ un intervalo de filas contenido en $[\delta M,(1-\delta)M]$, con $\delta>0$ fijo. Los dos márgenes pueden ser distintos. Denotamos por $C_J$ el número de saltos de desplazamiento dos de la canónica inferior de [2] que omiten una fila de $J$. Se pueden retener sólo los saltos en el corredor característico de radio $C_A\Lambda^C w_M$. Para $0<u\le 1$ se tiene

$$
\Pr\!\left\{ C_J< |J|/\lambda-Cu q \right\}
 \le C\Lambda^C\left(q^{-1}u^{-2}+\ell^{-1/8}u^{-1}\right)
       +O_A(\ell^{-A}), \qquad \mathbb{E} C_J\le Cq .
 \tag{CU′}
$$

Las constantes admiten dependencia en $\delta$ y en los límites de comparabilidad. La normalización $|J|/\lambda$ preserva el costo exacto de las filas interiores al sumar sobre intervalos.

**Flujos y localización.**

En el corte temporal determinista $z$ usamos la notación de [2, §§1 y 4]. Escribimos $A_i(z)$ para el máximo en las filas $1,\ldots,i$ antes del corte, $C_i(z)$ para el de las filas $i,\ldots,M$ después del corte y $y_i=A_i-A_{i-1}$. El subíndice de $C_i(z)$ distingue este perfil del conteo $C_J$. El pivote ordinario en $h$ exige $y_h>0$ y que al insertar una marca en $h$ la etiqueta seleccionada sea $h$. Su medida en un corte es $d\nu_z$, suma de la ley original con el indicador de pivote sobre $h$. En el pivote se cumple $A_h(z)+C_h(z)\ge L(V,M)-1$. La localización de [2, §2] y [T, (CC1)] da, en toda ventana temporal interior de proporción fija,

$$
h\asymp M,\qquad M-h\asymp M,\qquad
 z\in\mathcal{W}_h=\{|z-h\lambda|\le C_A\Lambda^C w_M\}
$$

salvo error de potencia arbitraria, también al integrar la medida de flujo. La misma estimación vale para los hits reales en dicha ventana y para los hits con fila interior. En la localización gruesa $D'M\gg (D'\sqrt M+M)\Lambda^C$, y en la fina basta el corredor de [R, §1] para máximos a distancia vertical uno.

La longitud de la fibra grande será $n=\lfloor\ell^{1/4}\rfloor$. En cada pivote interior consideramos

$$
U_j=A_{h+j}-A_h,\qquad V_j=C_h-C_{h+j},\qquad
 X=U_n,\quad Y=V_n,\quad W={\bf1}_{\{U_2=V_2=0\}}.
$$

Por la identidad de flujos de [2, §1], el peso del desplazamiento dos es el del pivote restringido a $W=1$. Fijadas las particiones extremas de los dos patrones de Gelfand–Tsetlin, sus líneas inferiores y el exterior de las dos primeras líneas en esta banda, la ley en el pivote es uniforme en dos composiciones con totales $X,Y$, barrera $U_j\le V_j+1$ y paredes de entrelazamiento $\alpha_j\le U_j,\ V_j\le\beta_j$ de [2, §5]. Denotemos ese exterior por $\mathcal{O}_n$ y la esperanza condicional en el pivote por $\mathbb{E}_n$. Estas leyes se usan bajo la medida de flujo, antes de proyectar sobre el perfil marcado.

**Pendientes y tubos con el indicador de pivote.**

Sea $G_n$ el evento exterior de pendientes y tubo buenos de [2, §6]. Se exige

$$
\begin{gathered}
 |X-nD'|+|Y-nD'|\le K_1 D'(\sqrt{n\Lambda}+\Lambda),\\
 \alpha_j\le jX/n-w,\quad \beta_j\ge jY/n+w,\quad
 w=K_2D'(\sqrt{n\Lambda}+\Lambda)
\end{gathered}
$$

para $1\le j<n$. Las constantes se toman en el orden de [2]. En las ventanas anteriores, salvo error de potencia arbitraria,

$$
|U_j-jD'|+|V_j-jD'|\le C_A D'(\sqrt{n\Lambda}+\Lambda),
 \qquad 0\le j\le n+\lceil\sqrt n\rceil+3 .
$$

En el mismo rango cada incremento de una fila es $O_A(D'\Lambda)$. En efecto, en la comparación espacial de [2, §2] el error adicional en unidades $D'$ es a lo sumo $C_A(j\sqrt{\Lambda}M^{-1/4}+j^2/M+j\Lambda^C M^{-1/3})$. El último término proviene de sustituir las pendientes locales por $D'$. Todo queda absorbido pues $n\Lambda^C\ll\sqrt M$. Equivalentemente se puede usar la comparación de fuentes en la prueba de [T, (CC1)], cuyo margen $MD'/n$ domina $(D'\sqrt M+M)\Lambda^C$ ya que $n\Lambda^C\ll\min(D',\sqrt M)$. Para los incrementos de una fila se aplica la comparación en su propio nivel. El tamaño $n$ excede en parte de este régimen el de [2, (6)]. Damos la estimación del tubo que se usará en su lugar.

Sea $\gamma_i^+(z)$ la diferencia de las dos primeras partes de la partición del prefijo hasta $i$, y $\gamma_i^-(z)$ la diferencia análoga para el sufijo que empieza en $i$. Si falla el tubo, las fórmulas de [2, §5] $\alpha_j=\lambda^{+,h+j+1}_2-A_h$ y $\beta_j=C_h-\lambda^{-,M-h-j+2}_2$ y el control de incrementos implican una brecha $\gamma_i^\pm(z)$ menor que $H=C_A D'(\sqrt{n\Lambda}+\Lambda)$ en uno de los niveles contiguos. Aumentamos la constante de $H$ las veces que haga falta. De esta manera basta sumar sobre $O(n)$ niveles de ambos lados, con $H=C_A D'\sqrt n\,\Lambda^C$.

Para un nivel determinista $i$ del pasado en esa lista definimos $Z_i(v)=A_i(v)+C_{i+1}(v)$. Las dos caras de $Z_i$ usan filas disjuntas. La cancelación de los incrementos $(i-h)D'$ en el pivote da

$$
Z_i(z)\ge L(V,M)-H,\qquad
 \sup_{0\le v\le V}Z_i(v)\le L(V,M).
$$

Para una brecha del futuro se usa $A_{i-1}+C_i$. En ambos casos $|z-i\lambda|\le C_A\Lambda^C w_M$ pues $n\ll M^{2/3}$. Afirmamos que en este corte fijo

$$
\Pr\{\text{pivote en }h,\ \gamma_i^\pm(z)\le H\}
 \le C\Lambda^C (H/s_M)^7+O_A(\ell^{-A}).
$$

En efecto, se retira el pivote conservando la condición de techo $Z_i(v)\le Z_i(z)+H$. En las dos semiventanas de longitud $U=c_\delta w_M$ a cada lado de $z$, las tres líneas estrictas relevantes son las dos superiores del lado probado y la primera del lado opuesto. Sus incrementos, con el sufijo leído en tiempo inverso, difieren de $(1+1/D')U$ en $O_A(s_M\Lambda^C)$ por [R, (MF1)] y Taylor, salvo una excepción de potencia arbitraria. Se revelan sus puntas en $z,z\pm U$, las líneas inferiores y el exterior. Las condiciones de incrementos y de brecha central son medibles con esos datos. El techo es decreciente en las alturas físicas. Por la comparación FKG de [R, §1], retirar los pisos preservando el orden del par aumenta su probabilidad. El diámetro central de las tres líneas tras reflejar la del lado opuesto contra el techo es $\le 2H+O(1)$, y el exterior es $O_A(s_M\Lambda^C)$. El cociente [R, (2)] en cada semiventana cuesta a lo sumo $C\Lambda^C(H/s_M)^2$. Las dos mitades son condicionalmente independientes. Al integrar se añade la repulsión cúbica [M, Prop. 5.8] en el nivel y tiempo fijos, de costo $C(H/s_M)^3$. Esto prueba la afirmación.

Sumar en los niveles da $C\Lambda^C n^{9/2} M^{-7/3}$ por corte y pivote, además del error arbitrariamente pequeño. Integrando sobre las ventanas $|\mathcal{W}_h|\le C_A\Lambda^C\lambda M^{2/3}$ obtenemos

$$
p^2\int\nu_z(G_n^c)\,dz
 \le C\Lambda^C q n^{9/2} M^{-5/3}+O_A(\ell^{-A}).
 \tag{A1′}
$$

La integral aquí y en lo que sigue recorre la ventana temporal interior ensayada. Los pivotes exteriores al corredor se incluyen en el error.

**Proyección en dos fibras.**

Sea $S_n=\mathbb{E}_n W$. En $G_n$,

$$
\big|S_n/p^2-1\big|\le C\Lambda^C n^{-1/2}.
$$

Para las composiciones sin paredes, el cociente de cuentas al fijar dos ceros en ambas es $[n^2/((n+X)(n+Y))]^2(1+O(1/n))$ por [2, §3], con la barrera uno incluida. La probabilidad de violar las paredes en $G_n$ es de potencia arbitraria por la concentración de las sumas parciales de composiciones y el costo de selección $\le n$ de [2, §6]. Para detallar la uniformidad, una composición libre de total $X$ es la ley de $n$ geométricas independientes de media $X/n$ condicionada a suma $X$. La probabilidad de esta suma es $\asymp(D'\sqrt n)^{-1}$ por Stirling. Antes del condicionamiento, Chernoff da para un desvío $w$ de una suma parcial la cota $2\exp\{-c\min(w^2/(n(D')^2),w/D')\}$. Con $K_2$ grande se absorben el condicionamiento, el costo del orden y la unión sobre los niveles. El error absoluto se puede hacer menor que $p^2$ por cualquier potencia prescrita. Las mismas conclusiones de tamaño relativo acotado valen para $n_0=\lceil K\Lambda^2\rceil$ con $K$ suficientemente grande y su evento $G_{n_0}$. Se tiene asimismo

$$
\int\nu_z(G_n\cap G_{n_0}^c)\,dz=O_A(\ell^{-A}).
$$

En efecto, las pendientes se controlan en ambas escalas por la comparación anterior. En los primeros $n_0$ niveles las cuerdas respectivas difieren a lo sumo en $C_A D'(\sqrt{n_0\Lambda}+\Lambda)$. Las paredes crudas coinciden y la diferencia de radios de tubo domina esta variación. Esta herencia se utiliza sólo en primera media.

Sea $\Gamma_2$ el compensador inverso del conteo completo $C_2$ de saltos de dos en la ventana, y $\Gamma_*[w]$ la proyección temporal de los pivotes de peso $w$ sobre el estado marcado ordinario de [2]. Es positiva para pesos positivos y $\mathbb{E}\Gamma_*[w]=\int w\,d\nu_z\,dz$. Escribimos $\Gamma_*=\Gamma_*[1]$. Primero, $\mathbb{E} C_2\le C q$. Esto se obtiene con la fibra auxiliar $n_0$ como en [R, §4]. En sus tubos buenos la masa es $O(p^2 V)$. En los malos con brecha futura $\ge D'$ la cota $Cn_0^5p^2$ de [T, (CC1)] y [2, (6)] da $O(\Lambda^C qM^{-1/3})$. Si la brecha es menor que $D'$, [U, §1] conserva los dos ceros del pasado y da $C\Lambda^C p/(M(D')^2)$ por nivel y corte, cuya integral es $O(\Lambda^C qM^{-1/3})$. Una ventana temporal algo mayor da también $\mathbb{E} C_J\le Cq$.

Para la cota inferior de $\Gamma_2$ se conserva el flujo positivo restringido a $G_n\cap G_{n_0}$. Trasladar el test desde la arista de desplazamiento dos a la ordinaria por el estado intermedio $(y,h)$ cuesta en energía integrada $O(q)$, por [U, §1]. En efecto, si $w_{2,G}\le w_2\le w_*$ son los flujos restringido, completo y ordinario, el costo por familia es a lo sumo una constante por $w_{2,G}^2/w_2+w_{2,G}^2/w_*\le 2w_2$, con cociente nulo en una arista sin masa. El test trasladado depende de la fibra corta sólo por el pasado. Ponemos $X_0=\mathbb{E}[W\mid (U_j)_{j\le n_0},\mathcal{O}_{n_0}, \text{pivote}]$. En $G_{n_0}$ se tiene $0\le X_0\le Cp$ y $\mathbb{E}_{n_0}X_0^2\le Cp^3$. Para la primera cota se elimina la barrera creciente $V_j\ge U_j-1$ por FKG, lo que aumenta la probabilidad de $V_2=0$. Los techos del futuro son respetados por el puente libre salvo error de potencia arbitraria, y la probabilidad libre de los dos ceros es $O(p)$. Para la segunda basta multiplicar la primera por $\mathbb{E}_{n_0}X_0=S_{n_0}\le Cp^2$.

Se centra primero $X_0-S_{n_0}$ en la fibra corta con ambos indicadores buenos, exteriores para ella. Se centra después $Y_0={\bf1}_{G_{n_0}}S_{n_0}$ en la fibra grande con el indicador $G_n$. Aquí $0\le Y_0\le Cp^2$ y $S_n-\mathbb{E}_nY_0=\mathbb{E}_n[{\bf1}_{G_{n_0}^c}W]$ por la propiedad de torre. La masa de esta última diferencia sobre $G_n$ es de potencia arbitraria por herencia. La comparación [2, (5)] da para las energías integradas respectivas

$$
C V n_0^3(D')^2 p^3\le C\Lambda^C q,\qquad
 C V n^3(D')^2 p^4\le C q n^3/\lambda\le Cq .
$$

La desigualdad temporal de [2, §1] y la isometría para $C_2-\Gamma_2$ implican, con $\|Z\|_2^2\le C\Lambda^C q$ y $R_0\ge0$, $\mathbb{E} R_0=O_A(\ell^{-A})$,

$$
C_2\ge (1-C\Lambda^C n^{-1/2})p^2\Gamma_*
       -p^2\Gamma_*[{\bf1}_{G_n^c}]+Z-R_0 .
$$

En esta desigualdad las restricciones por tubos se aplicaron a flujos antes de proyectar. La martingala de conteo corresponde al conteo real en la ventana determinista.

**Márgenes asimétricos.**

Si $J=[a+1,b]\cap\mathbb{Z}$, tomamos la ventana $[a\lambda+R,b\lambda-R]$, con $R=C_A\Lambda^C w_M$. Fuera del error de localización, sus saltos de dos se cuentan en $C_J$. La fracción de tiempo perdida es $O(\Lambda^C M^{-1/3})$, también si la ventana es vacía, caso en que se toma $C_2=0$. Según [T, (CC1)], el conteo de hits ordinarios en la ventana difiere de su duración en $O_A(\Lambda^C M D')$ salvo error de potencia arbitraria. En efecto se acota el conteo total entre el máximo global menos los dos máximos de las ventanas complementarias y el libre de la propia ventana. Para estos techos basta la comparación estacionaria con la tasa $1+1/D'$, y hay a lo sumo $M$ hits de desplazamiento positivo. La martingala de los ordinarios multiplicada por $p^2$ tiene segundo momento $O(p^4V)=O(q)$. Como $\lambda^2 p^2=1+O(1/D')$, resulta

$$
p^2\Gamma_*\ge |J|/\lambda
 -C\Lambda^C q\big(M^{-1/3}+1/D'\big)+Z',\qquad
 \mathbb{E}|Z'|^2\le Cq ,
$$

fuera de la excepción indicada. En todo el rango de alturas, $n^{-1/2}=O(\ell^{-1/8})$ y $n^{9/2} M^{-5/3}=O(\ell^{-17/24})$. Aplicando Chebyshev a los errores cuadráticos y Markov a las masas positivas de (A1′) y a los errores deterministas se obtiene (CU′).

<a id="sec-3"></a>

## 3. El costo de visitar las filas centrales

En una caja de $M$ filas entre dos tiempos deterministas $x<y$, sea $P(x,y)$ el máximo libre. Para un intervalo de filas $J$, sea $K_J(x,y)$ el máximo entre cadenas con una marca al menos en cada fila de $J$. Si no hay una tal cadena se pone $K_J=-\infty$. Escribimos

$$
D_J(x,y)=P(x,y)-K_J(x,y),\qquad
 \lambda=(y-x)/M,\quad q_M=M/\ell,\quad u_0=\ell^{-1/8}.
$$

En las aplicaciones $\lambda\asymp\ell$ y $\ell^{11/10}\le M\le 2\ell^{5/4}$. El intervalo $J$ deja en cada extremo un número de filas entre $cM$ y $M/4$, con $c>0$ fijo. Para $u_0\le u\le 1$ usaremos

$$
\mathbb{P}\{D_J(x,y)<\kappa |J|/\lambda-Cu q_M\}
 \lesssim_{\log} q_M^{-1}u^{-2}+\ell^{-1/8}u^{-1}. \tag{D}
$$

El coeficiente de $|J|$ es esencial. Una pérdida de una fracción fija de esa cantidad en (D) impediría sumar los bordes.

**De los saltos a los puntajes.**

Aplicamos el conteo anterior y el procedimiento de [R, (KE)]. Para hacer explícito el cambio de escalas tomamos

$$
\begin{array}{c|c|c|c|c}
 T_s&H&T_l&H_1& U\\ \hline
 \ell^{1/4}&\lceil T_s\Lambda^{10}\rceil&\ell^{3/4}&
 \ell^{5/4}&\ell^{127/100}
 \end{array}
 \qquad H_0=2H_1,\quad b=\lceil C_0 q_M\rceil ,
$$

donde $C_0$ domina $\kappa\ell/\lambda+1$ en el rango considerado. A cada salto de dos con centro en $J$ le asignamos el puntaje crudo hasta $T_s$, truncado en $[0,B]$, $B=C_1\Lambda$, de la primera sección. Denotemos su media bajo las dos transformadas independientes por $\bar f$, y por $Y$ la suma de los puntajes menos $\bar f C_J$. La función armónica en cada lado es $h(i,j)=(j+1)(j+2i+2)$. Por la monotonía del mínimo y la cola exponencial en [L], $\bar f\ge\kappa-O(\ell^{-2})$ al aumentar $C_1$.

Usamos aquí los blindajes ordinarios de [L] a distancia $H$, es decir $A_h(s-H)>A_{h-1}(s+H)$ y su reflejo, con totales típicos. Por [T, (CC2)], aplicado con fibra auxiliar de longitud $\lceil C\Lambda^2\rceil$, fallan en esperanza a lo sumo $O_{\log}(q_M(H/D+M^{-1/3}))$ veces. El test $\tanh(Y/(u q_M))$ cambia a lo sumo $10B/(u q_M)$ al retirar los cinco centros vecinos. En las fibras con blindaje dicho test modificado es exterior por [L, §6], y [R, (KB)] da un error de media $O_{\log}(H^{-1/2})$. En consecuencia

$$
\mathbb{E}[Y\tanh(Y/(u q_M))]
 \lesssim_{\log} \frac{\mathbb{E} C_J}{u q_M}+H^{-1/2}\mathbb{E} C_J+
          q_M(H/D+M^{-1/3}).
$$

El miembro izquierdo domina $u q_M\tanh(1)\mathbb{P}(|Y|\ge u q_M)$. Como $\mathbb{E} C_J=O_{\log}(q_M)$, la probabilidad queda acotada por el lado derecho de (D).

**Cuándo se puede cobrar el puntaje.**

Siguiendo [T, (CT2)] se pide que no haya retorno de $J^\pm$ al nivel $B$ o inferior desde $T_s$, ni al nivel $b$ o inferior desde $T_l$. Basta comprobarlo hasta el extremo correspondiente del tiempo físico. La primera condición permite usar el mínimo corto, la segunda confina las visitas a la fila central de toda cadena con déficit $\le b$. Para que los dos flancos se compartan con la canónica se pide además el margen de [R, (KC)] en los dos huecos del salto,

$$
b+C_A(\sqrt{T_l\Lambda}+T_l/D+\Lambda)+3.
$$

En efecto, si la entrada en $h$ se retrasa hasta $s-2T_l$ o después, sustituir el prefijo hasta la primera marca de la fila intermedia por el que ya estaba en $h$ en $s-2T_l$ gana más de $b$, por la comparación centrada de (KC). La condición simétrica da la otra ancla. Entre esas marcas comunes el déficit de la excursión que cubre la fila es al menos el puntaje. Dos centros retenidos no pueden cobrar el mismo arco entre marcas comunes consecutivas, por el orden de las filas y las marcas de flanco de [T, (CT2)]. La prueba sólo exige las visitas de las filas cobradas. Los demás arcos tienen déficit no negativo.

El mismo cálculo de partes residuales que en (U3) y [T, (CC2)] acota la fracción esperada de anclas perdidas, normalizada por $q_M$, por

$$
O_{\log}\big(M^{-1/3}+(b+1+\sqrt{T_l})/D+T_l/D^2\big)
   =O_{\log}(\ell^{-1/8}).
$$

Aquí el margen grande se usa en la comparación de caminos. La concentración del puntaje sólo ha usado los blindajes cortos.

**Datos exteriores de los retornos.**

Detallamos la uniformidad porque el menor $M$ se usará repetidamente. En el interior fijo, para las filas y sus dos fronteras, la localización de [T] sitúa los cruces óptimos a distancia $O_{\log}(\ell M^{2/3})$ de su recta característica. Se usa $\lambda$ como pendiente de la caja. Para longitudes $l\le 4U$, [T, (MC)] aplicado a los dos perfiles en ese corredor y a sus reflexiones da desviación respecto de la pendiente $1+1/\sqrt\lambda$ a lo sumo

$$
C_A\big(\sqrt{l\Lambda}+\Lambda+l\Lambda/(D M^{1/3})\big)
$$

con las potencias de logaritmo del corredor absorbidas en el último término si es preciso. Se redondean los tiempos móviles por monotonía. En particular $\sqrt{U}/(D M^{1/3})$ decrece como potencia. Para $B'=4H_0\Lambda^6<U$ los conteos de los extremos son $(1+1/\sqrt\lambda)B'+O(\sqrt{B'\Lambda})$ y su diferencia, con signo fijado por la maximalidad, es $O(\sqrt{B'\Lambda})$. Esto da las condiciones numéricas de [T, (RT1)], también a escala $4H_1\Lambda^6$. En esta verificación se puede usar directamente la comparación por secantes de (MC).

Para la condición de las paredes usamos el argumento simultáneo de dos brazos de [T, §7] tal como en [R, §6]. Tomamos

$$
d=1/200,\quad p_0=4/25,\quad p_{\mathrm{w}}=17/100,\quad
 \gamma=3/20,\quad g_*=D M^{1/3-p_{\mathrm{w}}}.
$$

El margen fijo da $r_*\gg M^{1-d}$. Una brecha $\le g_*$ en la ventana de radio $2U$ de un cruce óptimo da dos prefijos disjuntos en marcas hasta ese corte, prolongables por un mismo sufijo, ambos con déficit $\le g_*+O_{\log}(\sqrt U)$, usando la cancelación de pendientes. Si se borró la fila omitida, el máximo privado es el de la caja completa, así que se emplea la misma prueba en las fronteras que la rodean. Ahora

$$
\tfrac{127}{200}<\tfrac12+\tfrac{11}{10}(\tfrac13-p_{\mathrm{w}}),\quad
 p_{\mathrm{w}}>p_0,\quad \gamma<p_0-d/3,\quad
 \tfrac{11}{10}\gamma>\tfrac18 .
$$

Así el déficit es $o(D\lfloor M^{1-3p_0}\rfloor^{1/3})$. El fallo simultáneo cuesta $O(M^{-\gamma})$ por caja, sin unión adicional en filas. Las cuerdas de los puentes quedan a distancia al menos $g_*/2$ de sus paredes. La cola del puente empírico para una desviación $g_*/4$, aun multiplicada por $O(B'+1)$ para imponer el orden, es despreciable. La aceptación condicional es por lo tanto al menos $1/2$. Como en [R], se retienen en la desintegración las condiciones sobre cuerdas y conteos, que son exteriores. El evento simultáneo sólo se usa para garantizar esas condiciones.

**Costo de los retornos.**

Sobre esos datos, [T, (RT2)] en los dos horizontes y la continuación [L, (P7)], [T, (DG1)–(DG2)] dan como cota de la fracción media descartada

$$
C\Lambda^C\left(
 \frac{B+1}{\sqrt{T_s}}+\frac{b+1}{\sqrt{T_l}}+
 \frac{b+B+1}{D}+\frac{D}{\sqrt{H_1}}\right)
 \lesssim_{\log}\ell^{-1/8}.
$$

Para precisar el último término, [T, (AC)] con celdas $H_1/4$ en la cara larga de la caja con la fila borrada acota el fallo de separación del segundo casi máximo a distancia $H_1$, a tolerancia $C D\Lambda+b+B$, por $O_{\log}(D/\sqrt{H_1})$. La regularidad de los dos intervalos vecinos se sigue de (MC). Es un fallo exterior a $H_1$ y la estimación de las dos supervivencias [T, (M2)] lo multiplica por $O(1/\ell)$ al contar centros. En (P7) el margen de deriva $cH_1/D$ domina $D\Lambda+b+B$, lo que excluye visitas posteriores a $2H_1$ en los datos retenidos. No se condiciona la estimación de supervivencia al suceso simultáneo.

Cada descarte reduce el cobro en a lo sumo $B$. Por Markov a nivel $u q_M$ y sumando una vez la probabilidad de fallo simultáneo, el costo es $O_{\log}(\ell^{-1/8}u^{-1})$. En el evento de (D) el déficit es $\le b$, así que la cota por arcos es aplicable. El conteo, la cota para $Y$ y $\bar f\ge\kappa-O(\ell^{-2})$ prueban (D).

<a id="sec-4"></a>

## 4. Dos pasos para pasar a una franja completa

Volvemos a las unidades $s_j=D j^{1/3}$, $w_j=s_j^2$. Al hablar de una pareja de celdas de tamaño $w_j$ nos referimos a dos intervalos deterministas de longitud a lo sumo $w_j$. Los relojes pueden prolongarse a toda la recta. Usamos la misma convención $(x,y]$ en los cortes entre filas. Todos los máximos sobre extremos continuos pueden obtenerse con las convenciones laterales al pasar por las marcas.

### 4.1. Conservar la cola al mover los extremos

Fijemos una pareja de tamaño $w_M$ con centros de diferencia $M\ell+O_{\log}(w_M)$. Suponemos que cada margen entre $J$ y los extremos contiene al menos $v M/2$ filas, donde fijamos $v=2^{-16}$, y a lo sumo $2vM$. Para $u_0\le u\le1$ afirmamos que

$$
\mathbb{P}\left\{\inf_{x,y} D_J(x,y)<\kappa |J|/\ell-Cu q_M\right\}
 \lesssim_{\log} q_M^{-1}u^{-2}+\ell^{-1/8}u^{-1}. \tag{U}
$$

Aquí y en lo que sigue las potencias implícitas del logaritmo en el desplazamiento de los centros se fijan de antemano. Se supone $(1-v/8)M\ge\ell^{11/10}$ para que (D) siga vigente después de los recortes. En la sección 6 se sustituye esta cota inferior por $\ell^{57/50}$. Ambas condiciones se comprueban al elegir las alturas activas. La clave es que, si falla el empalme a una rejilla en un borde, el resto de la caja aún tiene que admitir una cadena de déficit pequeño.

**Una iteración.**

Fijamos $d=\lceil\Lambda\rceil$ y $h=\lfloor v M/(8d)\rfloor$. Podremos quitar $d$ veces una franja de $h$ filas, de cualquiera de los dos extremos. Queda siempre un margen de al menos $vM/4$ a cada lado. Durante todas las iteraciones $M,q_M$ y el umbral

$$
b_*=\kappa |J|/\ell-Cu q_M
$$

se refieren a la caja inicial. Si $b_*\le0$ el evento es vacío. En los otros casos usamos intervalos de extremos de anchura $\le w_M$.

En cada borde de la caja actual subdividimos el intervalo en piezas de longitud a lo sumo $\delta w_h$, $\delta=\Lambda^{-K}$. Hay $n_*\le C(1+(M/h)^{2/3}\delta^{-1})$ piezas por lado. Desde los vértices de esta rejilla tomamos las geodésicas libres extremas izquierdas para todas las parejas. Por [T, (ER)] o su versión para un extremo en un intervalo, fuera de un fallo de probabilidad $O_A(\ell^{-A})$, los cruces a distancia $h$ de un extremo pertenecen a la ventana de radio $C_A\Lambda^{C_2} w_h$ alrededor de ese extremo trasladado en $\pm h\ell$. Basta usar extremos deterministas y unir las parejas. Para explicar la uniformidad al iterar, centramos las ventanas en la pendiente $\ell$ y trasladamos sus centros por $\pm h\ell$. El error de pendiente en cada uso de (ER) es a lo sumo $Ch/M$ veces el desvío de duración de la caja actual. Equivalentemente, centrando primero en la verdadera pendiente de los centros, al quitar $h$ filas el desvío anterior se multiplica por $1-h/M'$ con $M'$ la altura actual, y se añade $O(w_M+C_A\Lambda^2w_h)$. Por tanto el desvío después de $d$ pasos sigue acotado por una potencia fija de $\Lambda$ por $w_M$. Usamos esta segunda regla de centrado en cada paso con radio $C_A\Lambda^2 w_h$, uniforme en las celdas del extremo opuesto dentro de su intervalo. La potencia del radio es independiente de $K$.

Si hay un testigo, optimizamos sus tramos en las dos franjas de borde de altura $h$ sin tocar $J$. En cada borde lo comparamos con los dos flancos libres determinados por las esquinas $(l,l^\prime)$ y $(r,r^\prime)$ de la pareja de intervalos $[l,r]\times[l^\prime,r^\prime]$. Si hay encuentro con algún flanco en cada borde, [T, (RG1)] produce un testigo de déficit $<b_*$ en una pareja de vértices. En efecto, si los flancos encontrados son distintos se elige la geodésica de la esquina mixta correspondiente. Por monotonía y planaridad también encuentra al testigo en ambos bordes. El tramo comprendido entre los encuentros conserva todas las visitas y tiene déficit a lo sumo el del testigo. Empalmarlo con esa geodésica da la afirmación.

En caso contrario hay un borde en el que las tres restricciones son geodésicas disjuntas en marcas. La del medio llega al intervalo de salida de los flancos, por planaridad. Para cada pieza de entrada retenemos sólo la *existencia* de tres geodésicas disjuntas entre las ventanas indicadas. Al olvidar que dos de ellas provenían de los flancos globales se obtiene un evento mayor, medible en las $h$ filas de ese borde únicamente. Abarca todas las posiciones del extremo opuesto. Por [T, (B)], con $0<\theta<1/2$, su probabilidad es a lo sumo

$$
C\Lambda^{C_3}\delta^{1+\theta}.
$$

En efecto, el déficit de los tres brazos es cero, $\delta^{3/2}h$ crece como potencia y el radio de llegada es polilogarítmico en unidades $w_h$.

**El segundo requisito en el fallo de empalme.**

Al quitar el borde sin encuentro, la restricción del testigo sigue visitando $J$ y tiene déficit $<b_*$ respecto al máximo libre de la caja restante. Para verlo, sustituir esa restricción por un óptimo libre ganaría el déficit de la restricción en la caja original. Esto vale con los cortes del propio testigo. Su nuevo extremo pertenece a la ventana de salida, que se cubre con $O(\Lambda^{C_4})$ intervalos deterministas de longitud $\le w_M$. El otro extremo se deja en su intervalo completo. El evento de existencia de ese testigo residual para cada uno de estos pares es independiente del evento de tres brazos porque las filas son disjuntas. No se condiciona al evento de localización ni se fija el punto de llegada aleatorio.

Sea $F_j$ el supremo de las probabilidades tras $j$ recortes sobre las cajas e intervalos admitidos por la construcción. En cualquier vértice, la pendiente $\lambda'$ de la caja de altura $M'$ cumple $|\lambda'/\ell-1|\lesssim_{\log} M^{-1/3}=o(u_0)$. Como $M'\asymp M$, (D) vale al umbral fijo $b_*$ aumentando $C$ una sola vez. Si en (D) se precisa $u$ algo menor por la comparabilidad de escalas, se mantiene el mismo $u$ y se aumenta el coeficiente de $u q_M$ en $b_*$. Escribiendo $p_M(u)=q_M^{-1}u^{-2}+\ell^{-1/8}u^{-1}$, queda

$$
F_j\le C\Lambda^{C_5}p_M(u)
       +C\Lambda^{C_6}\delta^\theta F_{j+1}+O_A(\ell^{-A}).
$$

En el término de tres brazos se sumó sólo en las $2n_*$ piezas de un borde u otro. El exponente $C_6$ es independiente de $K$, aunque $C_5$ puede depender de él. Fijamos $K$ de modo que el coeficiente de $F_{j+1}$ sea $\le\Lambda^{-2}$, usamos $F_d\le1$ e iteramos. El resto $\Lambda^{-2d}$ es menor que cualquier potencia fija de $\ell^{-1}$. Esto demuestra (U).

### 4.2. Recuperar ambos bordes

Sea $m\sim\ell^{5/4}$, $q=m/\ell$, y consideremos una pareja de celdas de tamaño $w_m$ con diferencia de centros $m\ell+O_{\log}(w_m)$. Denotemos por $D_{\mathrm{tot}}$ el déficit de la mejor cadena que visita todas las filas de la franja. Probaremos

$$
\mathbb{E}\sup_{x,y}\big(\kappa q-D_{\mathrm{tot}}(x,y)\big)_+
             \lesssim_{\log} q\ell^{-1/8}. \tag{F}
$$

La cota se refiere a la parte positiva. En particular, si no hay cadena admisible el aporte es cero.

**Descomposición determinista.**

Para una cadena testigo $\pi$ que visita todas las filas sea $\Delta(\pi)$ su déficit libre entre sus cortes. En una caja de $M$ filas tomamos a cada lado $\lfloor vM\rfloor$ filas y dejamos las demás en $J$. Si $\pi_1,\pi_2$ son las dos restricciones de borde, entonces

$$
\Delta(\pi)\ge D_J(x,y)+\Delta(\pi_1)+\Delta(\pi_2).
 \tag{E}
$$

En efecto, al optimizar libremente ambos bordes entre sus propios cortes se gana la suma de los dos últimos déficits y se sigue visitando $J$. No se está sumando el déficit de visitar $J$ al de las mismas visitas dos veces. Repetimos (E) sólo en las dos cajas de borde.

Para $u_0\le u\le1$, escribimos $z=v^j$ en la generación $j$ y elegimos

$$
\rho=1/12,\qquad u_j=u z^{-1+\rho}.
$$

Detenemos una rama cuando $u_j\ge c_0$, con $c_0>0$ fijo pequeño. En las generaciones activas $M=zm+O(1)$ y

$$
M\gtrsim m u_0^{1/(1-\rho)}
                \asymp \ell^{5/4-3/22}=\ell^{49/44}.
$$

Por ello incluso las cajas recortadas en la prueba de (U) tienen altura mayor que $\ell^{11/10}$ para $\ell$ grande. Hay $2^j=z^{-1/16}$ cajas por generación. Las tolerancias suman a lo sumo $C u q\sum_j z^{\rho-1/16}=O(uq)$. La primera generación inactiva representa una fracción de masa $\le z^{1-1/16}\le C u$ por la regla de parada. Los redondeos no producen sesgo en el costo nominal, pues las cardinalidades se suman exactamente.

**Posiciones permitidas.**

Basta considerar una cadena con $\Delta(\pi)\le\kappa q$. Para cualquiera de sus cajas activas, $q=o(s_M)$. Fuera de un fallo de probabilidad $O_A(\ell^{-A})$, sus dos cortes están en un tubo de radio $O_{\log}(w_m)$ alrededor de la recta inicial y su diferencia es

$$
M\ell+O_{\log}(w_M). \tag{G}
$$

Damos el argumento uniforme. Para el tubo grueso se aplica [T, (ER)] cerca de ambos extremos y la comparación de dos tramos de [R, (SL4)] en el centro. Los cortes distintos de los extremos están al menos a distancia de orden $\ell^{49/44}$ de éstos en las generaciones activas. Para una caja hija que empieza en la primera mitad se toma la subcadena desde su entrada hasta el final de la caja raíz. Tiene déficit $\le\kappa q$ por sustitución y su pendiente difiere de $\ell$ en $O_{\log}(w_m/m)$ por el tubo grueso. Aplicamos (ER) a distancia $M$ desde esa entrada, redondeando los extremos en celdas deterministas como en [R, (SL2)]. El error de pendiente es $O_{\log}(M w_m/m)=O_{\log}(w_M)$. Si empieza en la otra mitad se invierte el argumento desde su salida. Para la raíz (G) es inmediato. Hay sólo un número polinómico de cajas y posiciones a ensayar. Se usan las colas con cualquier potencia antes de la unión.

**Suma de las pérdidas.**

En cada nodo el primer corte se cubre con $O_{\log}(z^{-2/3})$ celdas de anchura $w_M$. Para cada una, (G) deja sólo $O_{\log}(1)$ celdas para la salida. Por (U), la suma de las probabilidades de fallo a ese nivel es a lo sumo

$$
C\Lambda^C\left[
 q^{-1}u^{-2} z^{1-2\rho-2/3-1/16}+
 \ell^{-1/8}u^{-1} z^{1-\rho-2/3-1/16}\right].
$$

Ambos exponentes de $z$ son positivos. Si todos los ensayos satisfacen sus cotas, iterar (E) da $\Delta(\pi)\ge\kappa q-Cu q$. Se deduce

$$
\mathbb{P}\{\sup_{x,y}(\kappa q-D_{\mathrm{tot}}(x,y))_+>Cu q\}
 \lesssim_{\log} q^{-1}u^{-2}+\ell^{-1/8}u^{-1}.
$$

Por debajo de $u_0$ se usa la cota uno. La integral restante dividida por $q$ cuesta $O_{\log}(q^{-1}/u_0+\ell^{-1/8}\log(1/u_0))$. Como $q\asymp\ell^{1/4}$, esto prueba (F).

<a id="sec-5"></a>

## 5. Imponer las visitas una franja por vez

Dividimos las filas en una reserva de $n_0=\lceil k\ell^{-1/8}\rceil$ filas a cada extremo y franjas intermedias de alturas equilibradas $m_i\sim \ell^{5/4}$. Sea $V_i$ el máximo libre sujeto a visitar todas las filas de las primeras $i$ franjas intermedias, comenzando desde abajo. Así $V_0=L$. El precio marginal es $\Delta_i=V_{i-1}-V_i\ge0$ cuando los máximos son finitos.

**El evento que interesa.**

Sólo se necesita trabajar en $\mathcal{H}=\{E_k\le\kappa Q\}$. Salvo probabilidad $O_A(\ell^{-A})$, en este evento la cadena física visita todas las franjas intermedias. En efecto, por la representación de [M] una cadena física recorre sin huecos las filas entre sus extremos, con la eventual convención de una fila terminal sin marca. Para no cubrir el interior tendría que dejar fuera al menos $n_0-O(1)$ filas de un extremo. El máximo libre en el rectángulo restante tiene forma inferior a $g$ por al menos $c D n_0$, mientras $h_F\ge L-\kappa Q\ge g-O_{\log}(\sigma+Q)$ y $\sigma+Q=o(Dn_0/\Lambda^C)$ para cada $C$ fijo. Las colas de [M, Lema 14.13] dan la afirmación. Si es necesario se invierten tiempo y orden de filas para usar la representación del perfil plano.

Por tanto en $\mathcal{H}$, fuera de esa excepción, para el índice final $I$ se tiene

$$
h_F\le V_I\le V_i\le L,\qquad
              E_k\ge\sum_{i=1}^I\Delta_i . \tag{H}
$$

Se entenderá que los $\Delta_i$ sólo se usan bajo estas condiciones. No hay que asignar un valor a la diferencia de dos máximos iguales a $-\infty$.

### 5.1. Localización al modificar una sola franja

Fijamos $i$ y abreviamos $m=m_i$, $q=m/\ell$. Sea $n$ el número de filas posteriores, $r=k-m-n$ el de anteriores. Escribimos $A(x)$ para el máximo con las restricciones ya impuestas en las primeras $r$ filas hasta $x$ y $B(y)$ para el máximo libre de las $n$ posteriores desde $y$ hasta $t$. Sean $P(x,y)$ y $K(x,y)$ los máximos libre y con todas las visitas en la franja. Por independencia de filas, $A,B$ y los relojes de la franja son independientes, y

$$
V_{i-1}=\sup_{x\le y}\{A(x)+P(x,y)+B(y)\},\quad
 V_i=\sup_{x\le y}\{A(x)+K(x,y)+B(y)\}.
$$

Tomamos cortes $x,y$ de un óptimo del segundo problema. Si $\Delta_i<\kappa q$,

$$
D_{\mathrm{tot}}(x,y)\le\Delta_i,\qquad
 P(x,z)+B(z)\le K(x,y)+B(y)+\Delta_i\quad(x\le z\le t). \tag{I}
$$

La segunda desigualdad será la razón para dejar libre el sufijo.

**Corredor determinista.**

En lo sucesivo todos los errores de localización de esta sección se pueden reunir en un solo evento de probabilidad $O_A(\ell^{-A})$. En $\mathcal{H}$, $V_i\ge g-O_{\log}(Q)$ porque $Q/\sigma$ crece como potencia. Para un corte con $j$ filas restantes y tiempo restante $z$, en particular $(j,z)=(n,t-y)$ o $(n+m,t-x)$, se tiene

<a id="eq-j"></a>

$$
|z-j\ell|\le C\Lambda^{C_7}j\ell\,\eta,
       \qquad \eta=\ell^{-11/16}. \tag{J}
$$

Para ver esto, usemos el mayorante tangente $\beta z+jD$, $\beta=1+1/D$, y el análogo para la otra parte. Por [U, (S1)] el exceso del valor libre sobre la tangente es $O_{\log}(\sigma)$ simultáneamente en los cortes. Para excluir $z\notin[j\ell/2,2j\ell]$ se cambia la pendiente de referencia en la parte de $j$ filas a $\ell(1\pm1/4)$, eligiendo el signo de $z-j\ell$. Se gana $c jD\gg Q\Lambda^C$ para $j\ge n_0$. En el intervalo comparable, las colas de una punta en la pendiente propia valen simultáneamente por malla unitaria y monotonía. El costo de forma en esa parte es

$$
\beta z+jD-g(z,j)
       =(\sqrt z-\sqrt{j\ell})^2/D
       \ge c Dj\left(\frac{z}{j\ell}-1\right)^2 .
$$

Así la desviación relativa es $O_{\log}(\sqrt{Q/(jD)})$, lo que da (J). Se utiliza (J) también en la entrada para concluir que $y'=x+m\ell$ es factible y que $y,y'$ pertenecen a un mismo corredor determinista ampliado del sufijo, pues $m=o(n)$.

**La duración efectiva.**

En ese corredor, para $l=|z-z'|$,

$$
|B(z)-B(z')+\beta(z-z')|
 \le C\Lambda^{C_8}\big(\sqrt l+1+l(\eta+n^{-1/3})/D\big). \tag{K}
$$

Se lee el sufijo en tiempo inverso. Para $l\le w_n$ se usa [T, (MC)] y se cambia la derivada local por $\beta$, con costo $O_{\log}(l\eta/D)$. Para $l>w_n$, las dos colas de una punta y el teorema del valor medio dan la cota porque $s_n\le l/s_n$. El redondeo cuesta $O_{\log}(1)$ por (MC) a longitud unitaria.

Por [U, (S1)] y [M, Lema 14.13] uniformemente en los extremos relevantes,

$$
\begin{aligned}
 P(x,y)&\le \beta(y-x)+mD-c|y-y'|/s_m+C\Lambda^{C_9}s_m,\\
 P(x,y')&\ge \beta m\ell+mD-C\Lambda^{C_9}s_m.
 \end{aligned}
$$

La primera cota se obtiene sumando la cola de (S1) sobre parejas de celdas de anchura $w_m$ y la segunda por redondeo interior en una malla unitaria. Al comparar en (I) con $z=y'$ se cancela el término lineal. Como $s_m(\eta+n^{-1/3})/D=o(\Lambda^{-C})$ para cada $C$ fijo y $q=o(s_m)$, se absorbe el término proporcional a $|y-y'|$ de (K). La desigualdad restante para $l=|y-y'|$ es $l/s_m\lesssim_{\log} s_m+\sqrt l$. Luego

$$
|y-x-m\ell|\le R_m=C\Lambda^{C_{10}}w_m. \tag{L}
$$

A estos extremos, y a cualquier pareja que satisfaga (L), les corresponde

$$
|P(x,y)-\beta(y-x)-mD|\le H_* = C\Lambda^{C_{11}}s_m. \tag{M}
$$

En efecto, la pérdida cuadrática de forma es $O(R_m^2/(D^3m))=O_{\log}(s_m)$ y se usan las colas a pendiente propia en la misma malla.

### 5.2. Cuántas celdas hay que mirar

Definimos en $[0,t]$ el perfil

$$
C(y)=\sup_{\substack{0\le x\le y\\ |y-x-m\ell|\le R_m}}
                \{A(x)+\beta(y-x)+mD\},\qquad S(y)=C(y)+B(y),
$$

con supremo vacío igual a $-\infty$. Es exterior a la franja en estudio y $C$ es independiente de $B$. Por (M), $\sup S\le V_{i-1}+H_*$. En el corte elegido, por $K\le P$ y (M), $S(y)\ge V_i-H_*$. Tomando $H=3H_*$, aumentado en una constante si es preciso, obtenemos $S(y)\ge\sup S-H$.

**Un recuento por remuestreo.**

Partimos el eje en intervalos de longitud $L_0=\Lambda^{K_0} w_m$. Consideramos sólo los que tocan el corredor determinista de (J) para $y$. Ellos y sus dos vecinos caben dentro del dominio, pues $m\ll n$ con margen de potencia y $n,r\ge n_0$. Retenemos un intervalo $J_0$ si $\sup_{J_0}S\ge\sup S-H$ con $\sup S$ finito y los saltos de $B$ en sus dos intervalos vecinos, leídos en tiempo inverso, satisfacen

$$
c L_0\le b\le C L_0,\qquad j-b/2\le a_0\sqrt b,
       \qquad a_0=C\Lambda^{C_{12}},
$$

donde $b$ es el total y $j$ el número en el primer vecino. Estas condiciones se cumplen simultáneamente por (K) y (MC) fuera de la excepción acordada. Se puede fijar $C_{12}$ independientemente de $K_0$ porque $\sqrt{L_0}(\eta+n^{-1/3})/D$ tiende a cero como potencia para todo $K_0$ fijo. Elegimos $K_0$ suficientemente grande para que $(1+a_0)(H+2)=o(\sqrt{L_0})$.

Afirmamos que el número esperado de intervalos retenidos es $O(1)$. En la construcción de [T, (AC)], condicionamos en $C$, las líneas inferiores del sufijo, la primera línea fuera de los tres intervalos y los incrementos en el central. En el puente libre queda un reparto $\operatorname{Bin}(b,1/2)$ en los vecinos. Tomando dos listas de tiempos uniformes y utilizando los primeros $j$ y $b-j$ respectivos, aumentar $j$ eleva la trayectoria en todo el centro y no la disminuye en ningún punto. Condicionadas las listas, el piso restringe el reparto a una cola superior y conserva las razones de pesos binomiales.

Para cada $j$ retenido, sustituyámoslo por $j+d$ con $d=\lceil H\rceil+2$. El cambio es inyectivo y factible por el piso y la regularidad. El peso de su imagen es al menos una fracción constante del original, pues

$$
\frac{\binom b{j+d}}{\binom b j}
   =\prod_{i=0}^{d-1}\frac{b-j-i}{j+i+1}
   \ge \exp\{-C d((1+a_0)/\sqrt b+d/b)\}.
$$

En la imagen la altura central sube en $d$ y el exterior de los tres intervalos no cambia. Todo máximo está ahora en esa unión. Se puede usar también una selección medible a distancia menor que uno del supremo, para incluir las convenciones laterales. Al descondicionar,

$$
\mathbb{P}(J_0\text{ retenido})\le C\,\mathbb{P}(Z\in J_0^{\mathrm{amp}}),
$$

donde $Z$ es la misma selección para $S$ en todos los ensayos y $J_0^{\mathrm{amp}}$ incluye a ambos vecinos. La suma de la derecha está acotada por solapamiento. No se impone la regularidad en las imágenes ni se condiciona a que el óptimo híbrido pase por la celda.

**Promediar sin independencia de los cortes.**

Cubrimos cada intervalo retenido por $O_{\log}(1)$ celdas de anchura $w_m$. Por (L) hay $O_{\log}(1)$ celdas de entrada que considerar para cada una. La lista completa $\mathcal{P}_i$ es medible en los relojes exteriores a la franja, y $\mathbb{E}|\mathcal{P}_i|\lesssim_{\log} 1$. Las condiciones de (M) y la existencia del testigo se usaron para mostrar que la lista contiene al par necesario, nunca para decidir qué pares se incluyen. Fuera de la excepción global y en $\mathcal{H}$, por (I),

$$
(\kappa q-\Delta_i)_+
 \le\sum_{U\times V\in\mathcal{P}_i}
          \sup_{(x,y)\in U\times V}(\kappa q-D_{\mathrm{tot}}(x,y))_+ .
$$

Si $\Delta_i\ge\kappa q$ la desigualdad es automática. Al tomar esperanza se quitan las restricciones globales en el lado derecho. Por independencia y (F), éste cuesta $O_{\log}(q\ell^{-1/8})$. No se requiere independencia entre las listas de distintas franjas.

Finalmente $\sum_i m_i=k-2n_0$. Por (H), añadiendo el costo nominal de ambas reservas y la excepción de probabilidad $O_A(\ell^{-A})$,

$$
\mathbb{E}(\kappa Q-E_k)_+
 \le 2\kappa n_0/\ell+
       C\Lambda^C\sum_i(m_i/\ell)\ell^{-1/8}+O_A(Q\ell^{-A})
 \lesssim_{\log} Q\ell^{-1/8}.
$$

Llamaremos (A) a esta cota preliminar, con exponente $1/8$.

<a id="sec-6"></a>

## 6. Una mejora al cobrar juntos el retorno y la falta de ancla

Presentamos por separado un refinamiento del argumento. La tasa preliminar de (A) se obtuvo sumando la probabilidad de un retorno después de $T_l$ y la de un fallo del ancla antes de $T_l$. Para una visita intermedia sólo importa que se produzcan los dos obstáculos a escalas compatibles. Vamos a usar la estructura de Gelfand–Tsetlin (GT) en un tiempo determinista cercano al cruce para acotar esa intersección. El objetivo de esta sección es

$$
\mathbb{E}(\kappa Q-E_k)_+\lesssim_{\log} Q\ell^{-1/6}. \tag{A′}
$$

La prueba hasta (A) no usa este paso.

### 6.1. Nuevas escalas y control de las excepciones

Tomamos $m\sim\ell^{4/3}$, $q=m/\ell$ y, en las cajas descendientes,

$$
\ell^{57/50}\le M\le2\ell^{4/3},\qquad
 q_M=M/\ell,\quad b=\lceil C_0q_M\rceil,\qquad u_0=\ell^{-1/6}.
$$

Las escalas locales pasan a ser

$$
n=\lfloor\ell^{1/3}\rfloor,\quad T_s=\ell^{1/3},\quad
 H=\lceil T_s\Lambda^{10}\rceil,\quad H_1=\ell^{4/3},\quad
 H_0=2H_1,\quad U=\ell^{67/50}.
$$

Conservamos $d,p_0,p_{\mathrm{w}},\gamma$ de la sección 3. Verificamos primero los insumos que se mantienen sin el nuevo argumento.

- En la sección 2 se tiene $n\Lambda^C\ll\min(D,\sqrt M)$, $n^3/\ell\le1$ y $n^{9/2}M^{-5/3}\le\ell^{-2/5}$. Por tanto (CU′) conserva su forma sustituyendo $\ell^{-1/8}$ por $\ell^{-1/6}$. El sesgo de la fibra es $O_{\log}(n^{-1/2})$.

- Los tres errores $H^{-1/2}$, $H/D$ y $M^{-1/3}$ son $O_{\log}(\ell^{-1/6})$. El test de los puntajes y las banderas cortas en la sección 3 se mantienen con la nueva tasa.

- Se tiene $4H_0\Lambda^6<U$, $67/100<1/2+(57/50)(1/3-p_{\mathrm{w}})$ y $(57/50)\gamma>1/6$. Por tanto el evento simultáneo de paredes, pendientes y separación, que llamaremos $\mathcal{G}$, falla con probabilidad $O_{\log}(\ell^{-1/6})$. Incluimos las regularidades de una punta, de los relojes y de las pendientes espaciales de la sección 2. Para cada salto seleccionado en $\mathcal{G}$, la separación de las dos primeras líneas en las dos caras a distancia hasta $2U$ de su cruce es al menos $g_*\gg D\Lambda^C$ para todo $C$ fijo.

- La cota para visitas de nivel $B=C_1\Lambda$ a partir de $T_s$ y la de nivel $b$ a partir de $c_*\ell$, con $c_*>0$ fijo pequeño, tienen costo medio $O_{\log}(q_M\ell^{-1/6})$ sobre $\mathcal{G}$. Se usan (RT2) y su continuación, con $D/\sqrt{H_1}=\ell^{-1/6}$ y $b/D=O(\ell^{-1/6})$. Para la segunda basta la prueba de (RT2) desde una fracción fija de su $v=c_0\ell$, eligiendo $c_*<c_0/4$.

**Control del número de centros al quitar $\mathcal{G}$.**

Necesitaremos para todo suceso $F_0$ la cota

$$
\mathbb{E}[\mathbf{1}_{F_0} C_J]\lesssim_{\log} q_M\mathbb{P}(F_0)+1+q_M\ell^{-1/6}. \tag{X}
$$

Para verla se repite la proyección de la sección 2 en una ventana temporal interior algo mayor que la de $J$. En el flujo de desplazamiento dos se separa la fibra corta mala, con masa media $O_{\log}(q_M M^{-1/3})$. El flujo de $G_{n_0}\cap G_n^c$ cuesta a lo sumo $Cp^2\int \nu_z(G_n^c)\,dz$ en media, pues $G_n$ es exterior a la fibra corta y $S_{n_0}\le Cp^2$ en $G_{n_0}$. Aquí $n_0=\lceil K\Lambda^2\rceil$ denota sólo la longitud de la fibra corta. En la parte restante la misma proyección de dos etapas da un mayorante $Cp^2\Gamma_*+|Z|$ con $\mathbb{E} Z^2\lesssim_{\log} q_M$. La comparación con el conteo ordinario da a su vez $p^2\Gamma_*\le Cq_M+|Z'|$ salvo errores de media despreciable y $\mathbb{E}(Z')^2\lesssim_{\log} q_M$. Basta usar ahora el techo del libre en la ventana. Cauchy–Schwarz y $\sqrt{q_M\mathbb{P}(F_0)}\le1+q_M\mathbb{P}(F_0)$ prueban (X). Esta cota se aplica sólo después de estimar los errores de cada proyección en la medida original.

Si $N_J$ cuenta todas las omisiones canónicas en $J$, el mismo argumento de tres pares nulos de (U3) da

<a id="eq-y"></a>

$$
\mathbb{E}(N_J-C_J)\lesssim_{\log} q_M(M^{-1/3}+\ell^{-1}). \tag{Y}
$$

En efecto, la ventana es interior y el recorte de borde de (U3) aquí no interviene. La fibra corta mala cuesta lo anterior y en la buena $V p^3=O(q_M/\ell)$ con $V=M\lambda$. Los bloques de omisiones están acotados por una constante fuera de la excepción de [M, Prop. 12.4], tomando esa constante para las potencias locales. Un salto largo que toca $J$ sigue estando en un interior fijo. Esto permite usar (X) para $N_J$ y, en particular, quitar $\mathcal{G}$ en una estimación de masa pagando $O_{\log}(1+q_M\ell^{-1/6})$.

### 6.2. Un hueco pequeño y un retorno en la misma escala

Trabajamos en una caja determinista de $M$ filas, con $\ell^{1.14}\le M\le 2\ell^{4/3}$, $\lambda\asymp\ell$, $q=q_M=M/\ell$, $D=\sqrt\ell$ y $b=\lceil C_0 q\rceil$. Sea $\mathcal{G}$ el suceso simultáneo de localización, regularidad y separación de las dos primeras líneas que garantiza los datos de [T, (RT1)] en ambos horizontes. Usaremos $\Pr(\mathcal{G}^c)\lesssim_{\log}\ell^{-1/6}$ y, en la vecindad de radio $4\ell$ de los cruces que nos ocupan, brechas de las dos primeras líneas mayores que $D\Lambda^4$. Esta última condición está incluida en la separación por $g_*$. Incorporamos los controles de pendientes de [2, §2] con probabilidad de fallo de potencia arbitraria. Como antes, $J$ es un intervalo interior de filas.

Para un centro $r=h+1$ escribimos

$$
A=A_h,\qquad C=C_{h+2},\qquad
 G^-(v)=A_h(v)-A_{h-1}(v),\qquad
 G^+(v)=C_{h+2}(v)-C_{h+3}(v).
$$

En el ambiente sin $r$, $\sigma_r$ es el extremo derecho de la última meseta maximal de $A+C$, con la convención de [P, §1]. La letra $O_r$ indica que la canónica en el ambiente completo omite $r$. Sea $\mathcal{R}_a(s)$ el evento de que uno de los $J^\pm$ de perfiles, leídos desde $s$ según [P], visite $[0,b]$ en $[a,2a]$. Si $s$ es el instante de un salto de dos que omite $r$, entonces $\sigma_r=s$ y $O_r$ por [P, Lema 1]. Para $b^2\le a\le c_*\ell$ y $x=C_2\Lambda^C\sqrt a$, probaremos

$$
\mathbb{E}\!\left[\mathbf{1}_{\mathcal{G}}
   \sum_{\substack{r\in J\\\text{salto de dos en }s}}
   \mathbf{1}_{\mathcal{R}_a(s)}
   \mathbf{1}_{\{\min(G^-(s-),G^+(s))\le x\}}\right]
 \lesssim_{\log} 1+q\ell^{-1/6}.
 \tag{HG}
$$

Las constantes de $x$ pueden tomarse fijas y arbitrariamente grandes. En particular se admite el margen que da [R, (KC)] en esta escala.

**El selector utilizado.**

El paso a $O_r$ evita exigir una fila predecesora concreta. Para $s=\sigma_r$ interior, la caracterización de [P, Lema 1] consiste en el test del último máximo de $A+C$ y las dos supervivencias de inserción hasta los respectivos extremos. En la convención que excluye la marca del corte, los contadores de perfil en cada lado son

$$
\begin{array}{ll}
 P^-(u)=A(s-)-A(s-u),& Q^-(u)=C(s-u)-C(s-),\\
 P^+(u)=C(s)-C(s+u),& Q^+(u)=A(s+u)-A(s).
\end{array}
$$

En los puntos de salto se toman los límites laterales de [P]. El descenso del sufijo en $s$ vale uno. Los tests de supervivencia son $J^\pm=P^\pm-T_{N^\pm}Q^\pm\ge0$ en cada lado, donde $N^\pm$ cuentan las marcas de $r$ y $T_NQ(u)=N(u)+\sup_{0\le v\le u}(Q(v)-N(v))$. En particular, aumentar $Q$ sin cambiar $P,N$ sólo dificulta el test. No se exige que el descenso de $C$ sea una marca de $h+2$.

También se puede ver directamente qué empates importan. Para un último máximo privado $s$ interior, la omisión equivale a que el valor privado sea óptimo en la caja completa y ningún óptimo use $r$ después de $s$. En efecto, en $s-$ el desempate inferior deja a la canónica en una etiqueta $\le h$ por la existencia del óptimo privado. Así no usó $r$ antes de $s$. Si un óptimo la usa en $v>s$ y la canónica la omite, justo después de $v$ la canónica debe estar en una etiqueta $\le h$ por el mismo desempate. Daría un cruce privado maximal posterior a $s$. El valor óptimo con primera y última marcas de $r$ fijadas en $v_1,v_2$ es $A(v_1-)+N_r[v_1,v_2]+C(v_2)$, donde $N_r$ cuenta el reloj de la fila. Esta fórmula confirma la monotonía del selector que se usará a continuación.

**Cortes deterministas para la comparación FKG.**

Dividimos el tiempo en celdas semiabiertas $I=[u,u+a)$. Por localización basta tomar las celdas que intersectan el corredor determinista del centro $r$. En ellas caben holgadamente los dos cortes $z_-=u+3a$, $z_+=u-2a$. En $\mathcal{G}$, por [T, (MC)] aplicado a los dos términos de cada hueco, $G^-(s-)\le x$ implica $G^-(z_-)\le X$ y $G^+(s)\le x$ implica $G^+(z_+)\le X$, con $X=C_3\Lambda^C\sqrt a$ aumentado. Las pendientes de orden uno se cancelan y $a/D\le\sqrt a$.

Para el hueco del pasado tomamos $z=z_-$ y revelamos todos los relojes de filas $>h$, los de filas $\le h$ después de $z$ y la trayectoria de las particiones de RSK del rectángulo de $h$ filas hasta $z$. Esta última información fija $A(v)$ para $v\le z$. Queda uniforme el patrón de Gelfand–Tsetlin de las letras a tiempo $z$ dada la forma final. En efecto, dados los tiempos de las marcas del rectángulo, sus letras son independientes uniformes en $\{1,\ldots,h\}$. La trayectoria temporal de las formas fija el tableau de registro. Por la biyección de RSK queda una palabra equiprobable por cada tableau semiestándar de la forma indicada, que es precisamente el patrón de letras. La independencia de los otros relojes preserva esta ley. El mismo argumento se aplica al hueco futuro, con $z=z_+$, invirtiendo tiempo y filas en la banda $h+2,\ldots,M$. Entonces quedan fijos $C(v)$ para $v\ge z$, todo el perfil $A$ y los relojes de la fila intermedia. En ninguno de estos condicionamientos se inserta una marca de Mecke.

En cualquiera de las dos orientaciones, sean $m$ el número de filas del patrón y $L_i$ la primera parte al nivel $i$. Así $L_m-L_{m-1}$ es el hueco que se prueba en $z$. Revelamos además todas las partes inferiores del patrón y las primeras partes hasta $m-n_0$, con $n_0=\lceil K\Lambda^2\rceil$. Retenemos los datos exteriores

$$
c n_0 D\le Y=L_m-L_{m-n_0}\le C_4 n_0 D,\qquad
 L_m-\lambda_2^{(m)}>2C_4 n_0D ,
$$

donde $\lambda_2^{(m)}$ es la segunda parte terminal. Están garantizados en $\mathcal{G}$ para los saltos de la izquierda de (HG). Por entrelazamiento todas las paredes inferiores restantes están por debajo de $L_{m-n_0}$. Así las últimas $n_0$ diferencias forman una composición débil uniforme de $Y$. Su ley en las alturas intermedias satisface FKG, pues el soporte es un subretículo finito con pesos constantes. En particular,

$$
\Pr\{L_m-L_{m-1}\le X\mid\text{datos}\}
 \le(\lfloor X\rfloor+1)\frac{n_0-1}{Y+n_0-1}
 \le C\frac{X+1}{D}.
$$

La primera desigualdad usa que la masa de una parte es máxima en cero.

El suceso $L_m-L_{m-1}\le X$ es creciente en dichas alturas. En cambio,

$$
\mathcal{B}_I=\{\sigma_r\in I,\ O_r,\ \mathcal{R}_a(\sigma_r)\}
$$

es decreciente. Para comprobarlo, partimos de una realización que lo cumple y disminuimos las alturas libres. En la orientación del pasado, el perfil inicial $(A_j(z))_{j\le h}$ disminuye coordenada a coordenada manteniendo $A_h(z)$ fijo. La recurrencia de máximos hace que $A(v)$ sólo pueda disminuir para $v>z$. Hasta $z$ no cambia. Por ello el mismo $\sigma_r$ sigue siendo el último maximizador, $Q^+$ sólo puede disminuir y los demás contadores de la selección no cambian. En el caso futuro se disminuye $C(v)$ sólo para $v<z$, con lo que se preserva el último maximizador y sólo puede disminuir $Q^-$. En ambos casos el evento de retorno hasta $2a$ es idéntico, ya que se observa entre $u-2a$ y $u+3a$. Esto prueba la monotonía también si el retorno ocurre en el lado opuesto al hueco ensayado.

Retiramos $\mathcal{G}$ conservando únicamente los datos exteriores indicados y aplicamos FKG en la fibra. Al integrar se pueden quitar también esos datos. Para cada orientación la cota es $C(X+1)\Pr(\mathcal{B}_I)/D$. Al sumar las celdas, cada $\sigma_r$ se cuenta una sola vez. La esperanza de (HG) queda entonces acotada por

$$
C\frac{X+1}{D}
 \mathbb{E}\sum_{r\in J}\mathbf{1}_{O_r}\mathbf{1}_{\mathcal{R}_a(\sigma_r)}
                   \mathbf{1}_{\{\sigma_r\text{ en las celdas elegidas}\}} .
 \tag{FH}
$$

El precio de la comparación se aplica a la masa de los retornos.

**Volver a los datos de los puentes.**

Aplicamos (X)–(Y) para recuperar $\mathcal{G}$ en (FH). En particular, $\mathbb{E}[N_J\mathbf{1}_{\mathcal{G}^c}]\lesssim_{\log} 1+q\ell^{-1/6}$. No se ha condicionado la comparación FKG al evento simultáneo. En $\mathcal{G}$ aplicamos [T, (RT2)] con $T=a$ a los saltos de dos. El exceso de omisiones se cubre por $\mathbb{E}(N_J-C_J)$. Junto con la última cota, la esperanza a la derecha de (FH), sin su factor, es a lo sumo

$$
C\Lambda^C\left[
  q\left(\frac{b+1}{\sqrt a}+\frac{D}{\sqrt{H_1}}+
                   \frac{b+1}{D}\right)+1+q\ell^{-1/6}\right],
 \qquad H_1=\ell^{4/3}.
$$

Multiplicar por $(X+1)/D=O_{\log}(\sqrt a/D)$ prueba (HG), pues $\sqrt a\le D$ y $b/D=O(\ell^{-1/6})$.

**Aplicación a las anclas.**

Para un competidor de déficit $\le b$ que visita $r$, sea $d_r$ la mayor distancia al corte $s$ de una de sus marcas en $r$. Si $d_r\le b^2$, el fallo de una ancla exige por [R, (KC)] un hueco en $s$ de tamaño $O_{\log}(b)$, cuyo costo en esperanza es $O_{\log}(q(b/D+M^{-1/3}))$ por (U3). Si $a<d_r\le 2a$, con $a=2^j b^2\le c_*\ell$, la primera marca del pasado o la última del futuro implica $\mathcal{R}_a(s)$ por [T, (CT2)]. La comparación [R, (KC)] con horizonte $2a$ requiere un margen $O_{\log}(b+\sqrt a+a/D)=O_{\log}(\sqrt a)$. Un fallo queda cubierto por (HG). Por último, para $d_r>c_*\ell$ se usa directamente [T, (RT2)] desde $c_*\ell$ y la continuación posterior a $2H_1$. Los sucesos que se descartan están definidos sin elegir al competidor. Sumando las escalas, sobre $\mathcal{G}$ se descartan en esperanza a lo sumo $O_{\log}(1+q\ell^{-1/6})$ centros por las anclas. A nivel $u q$, con $0<u\le1$, la contribución de Markov para puntajes de tamaño $O_{\log}(1)$ queda absorbida por $O_{\log}(q^{-1}u^{-2}+\ell^{-1/6}u^{-1})$.

### 6.3. De las nuevas cotas locales al exponente global

Con el cobro anterior, la masa media de centros retirados en $\mathcal{G}$ es $O_{\log}(1+q_M\ell^{-1/6})$. Se descuenta a lo sumo $B$ por centro y se suma una vez la probabilidad de $\mathcal{G}^c$. Como $u^{-1}q_M^{-1}\le u^{-2}q_M^{-1}$ para $u\le1$, la nueva versión de (D) es

$$
\mathbb{P}\{D_J<\kappa |J|/\lambda-Cu q_M\}
       \lesssim_{\log} q_M^{-1}u^{-2}+\ell^{-1/6}u^{-1},
       \qquad \ell^{-1/6}\le u\le1. \tag{D′}
$$

Importa el término uno de (X). Un error $q_M^{-1/2}u^{-1}$ en la probabilidad dejaría una pérdida al sumar los ensayos de posición en las cajas pequeñas.

En (U) y (E) mantenemos $v=2^{-16}$ y $\rho=1/12$. La menor altura activa es ahora de orden al menos

$$
m u_0^{1/(1-\rho)}\asymp \ell^{4/3-2/11}
                   =\ell^{38/33}\gg\ell^{57/50}.
$$

Los dos exponentes geométricos en la suma de las pérdidas son los mismos. Para (G), $q\asymp\ell^{1/3}=o(s_M)$ con amplio margen. La integral da $q^{-1}/u_0=\Theta(\ell^{-1/6})$, luego (F) vale con la nueva tasa.

Finalmente reservamos $\lceil k\ell^{-1/6}\rceil$ filas en cada extremo en la sección 5. En (J) se usa ahora $\eta=\ell^{-2/3}$ por la misma cota $\sqrt{Q/(jD)}$. La absorción de (K) sigue siendo válida, pues

$$
\frac{s_m}{D}(\eta+n^{-1/3})
 \lesssim \ell^{4/9}\big(\ell^{-2/3}+\ell^{-(9/4-1/6)/3}\big)=o(1)
$$

con margen de potencia, donde $n$ vuelve a ser la altura del sufijo. También $m/n$ decrece como potencia y $q=o(s_m)$. En particular los intervalos del remuestreo siguen siendo cortos frente a $w_n$. La misma lista exterior y la suma de (H) dan (A′).

<a id="sec-7"></a>

## 7. El conteo global y la escala de Tracy–Widom

**Tasa en el conteo de [2].**

Se puede usar directamente [2, Prop. 1] para una conclusión a escala $o(\sigma)$. Registramos además la tasa que permite volver a (4). Sea $p=(1+D)^{-2}$. En el rango abierto que nos ocupa $Q\gg\sigma$ y $kp\sim Q$, por lo que [2] ya da $\mathbb{E} N=O(Q)$. En la estimación de energía de base de [2, pp. 11–12], el término con dos pares nulos integra, por la identidad de flujos, el número de saltos reales de desplazamiento dos. Son omisiones distintas de la misma canónica. Por ello en esa cota se puede usar $\mathbb{E} N$ en lugar de $\mathbb{E} N_0$, donde $N_0$ contaba las filas que alguna geodésica puede omitir. La energía de base queda acotada por

$$
C\Lambda^C\ell\{p^4\mathbb{E} L+p^2 k+\mathbb{E} N+1\}\lesssim_{\log} k .
$$

No hay circularidad. La primera pasada de [2] da la equivalencia de las medias y la segunda sólo mejora una cota superior en una energía. El transporte y la martingala de recompensas ya cuestan $O(\sqrt k)$ en norma cuadrática. Para las escalas superiores de [2, (10)] basta sumar las normas $O_{\log}(\sqrt{k j p^2})$ con $j$ diádico hasta $k^{1/6}$. Los primeros momentos restantes y el borde cuestan

$$
O_{\log}\big(k^{5/6}/\ell+k^{2/3}/D+\sqrt k\big)=O_{\log}(\sqrt k)
$$

porque $k\le\ell^3$ eventualmente. La identidad [2, (1)] usa $p^2(k+g)=pk$ y $\mathbb{E}|L-g|=O(\sigma)$, de modo que

<a id="eq-n"></a>

$$
\mathbb{E}|N-kp|\lesssim_{\log}\sqrt k,\qquad
       |kp-Q|\le 2Q/D,\qquad \mathbb{E}|N-Q|\lesssim_{\log} R_k. \tag{N}
$$

**Conclusión.**

Por (U1), (A′) y (N) obtenemos

$$
\boxed{\ \mathbb{E}|E_k-\kappa N|+\mathbb{E}|E_k-\kappa Q|
                    \lesssim_{\log} \sqrt k+Q/D+Q\ell^{-1/6}\ }. \tag{Z}
$$

Como $\sqrt k/\sigma=k^{1/6}/D$ y $(Q/D)/\sigma=k^{2/3}/\ell^2$, ambos términos se anulan con margen de potencia para $a<3/4$. Por otra parte,

$$
\frac{Q\ell^{-1/6}}{\sigma}=\frac{k^{2/3}}{\ell^{5/3}},
 \qquad
 \xi<1/6\quad\Longleftrightarrow\quad 13a-9<1-a
           \quad\Longleftrightarrow\quad a<5/7 .
$$

Así para $9/13<a<5/7$ fijo, (Z) es $o(\sigma)$. La ley puntual libre de [M, §14], Slutsky y el acoplamiento de perfiles [M, Teo. 3.3] dan

$$
\frac{h_{G_t}(t,k)-g+\kappa Q}{\sigma}
                    \Longrightarrow {\mathrm{TW}}_{\mathrm{GUE}},
             \qquad S\le G_t\le F .
$$

En la prueba de (A) sola se reemplaza $1/6$ por $1/8$ y se obtiene $a<39/55$. La mejora entre ambos intervalos depende de la comparación de la sección 6. En particular el caso $a=7/10$ queda dentro incluso del primero.

**Distancia a (4).**

En vista de (U1) y (N) hay equivalencia, con las mismas pérdidas logarítmicas, entre (4) y

$$
\mathbb{E} E_k\ge\kappa Q-O_{\log}(R_k).
$$

Para $k=\ell^{\nu+o(1)}$, $9/4<\nu<3$, el error relativo buscado es $\ell^{1-\nu/2+o(1)}+\ell^{-1/2}$. La tasa de (Z) ya da (4) cuando $k\le\ell^{7/3}$, en particular para $9/13<a<7/10$ fijo. Cerca de $\nu=3$ falta pasar del exponente relativo $1/6$ a uno arbitrariamente cercano a $1/2$ para la ley límite, o a $1/2$ con logaritmos para la tasa uniforme.

En este método, para ganar una potencia relativa $\ell^{-x}$ usando (F) se elige $q\gtrsim\ell^{2x}$ para que el costo relativo $q^{-1/2}$ sea suficientemente pequeño. En (HG) se paga $b/D$ con $b\asymp q$, lo que exige $2x+x\le 1/2$. Además la energía en la fibra grande contiene $n^3/\ell$ y la aproximación de la media cuesta $n^{-1/2}$. Ambos balances se saturan en $x=1/6$. Para avanzar convendría acotar el ahorro en función del déficit del arco que efectivamente se usa, y mejorar el centrado en las composiciones o su energía. Estos balances describen restricciones de esta prueba.

## Insumos de las notas del proyecto

Las referencias identifican los resultados usados como lemas. No se presupone una estimación del ahorro colectivo en arcos largos. La nota no contiene una verificación independiente de los resultados de partida.

- **[\[M\]](osbd_revised.md)** *Near-axis fluctuations in one-sided ballistic deposition*. Manuscrito revisado. Representación gráfica, Teo. 3.3, Prop. 5.8, Lemas 7.1, 9.2, Prop. 12.4 y Lema 14.13.

- **[\[2\]](OSBD_conteo_geodesico_3_4.md)** *Las filas omitidas por la geodésica canónica de Poisson LPP*. 31 de octubre. §§1–6, en particular (1), (5), (6), (10).

- **[\[P\]](palm_fila_omitida.md)** *La ley de Palm de una fila omitida*, versión 3. Lemas 1 y 6. Se usa la caracterización con el último maximizador y el costo futuro desplazado en una unidad.

- **[\[C\]](OSBD_cierre_Palm_sin_logaritmo.md)** *OSBD. Cierre de la estimación de Palm*. Regularidad de incrementos y costos de reparación, §§2–4.

- **[\[U\]](OSBD_umbral_critico_y_omisiones.md)** *El umbral del centrado de Poisson en OSBD*. Flujo de pivotes, tubos irregulares, cirugía y cota de celda (S1).

- **[\[L\]](OSBD_ley_critica_demostracion_completa.md)** *La ley límite de OSBD en la ventana crítica*. Costos, pegado, continuación (P7) y desintegración de Mecke.

- **[\[S\]](OSBD_cotas_supercriticas.md)** *Cotas supercríticas para el defecto de OSBD*. Núcleo terminal (A4), huecos en (A2′) y test exterior.

- **[\[T\]](OSBD_tres_caminos_y_rango_supercritico.md)** *Tres caminos disjuntos y ley límite supercrítica en OSBD*. Lemas de localización, (B), (RG1), (CC1)–(CC2), (CT2), (RT1)–(RT2), (DG1)–(DG2), (AC), (MC) y separación simultánea por dos brazos.

- **[\[R\]](OSBD_separacion_D3_y_rango_147_211.md)** *Separación en el cruce maximizador y fluctuaciones supercríticas de OSBD*. Cociente (2), (MF1), (CU), (KB), (KC), (KE) y localización (SL2)–(SL4).
