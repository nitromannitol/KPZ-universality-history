# Corrientes levantadas y vueltas completas de los marcadores

**Resultado parcial.** Aproximamos las ganancias armónicas por el número de clases cruzadas por los marcadores de [marcadores.md](marcadores.md) §6 en el levantamiento a la recta. Se controlan los productos donde ambos cruces son fracciones estrictas de una vuelta. En la ventana que se obtendría al fallar el objetivo, una parte de orden comparable a la varianza tendría que venir de saltos que cruzan todas las clases interiores, aun sin recorrer un período espacial. En §§5–6 se deduce que, bajo el sesgo por el cuadrado de la ganancia, esas escalas tendrían que presentar un hueco de tamaño comparable al período a ambos lados del sitio observado. El paso a una contradicción sigue abierto.

## 1. Dos funciones de los perfiles y sus derivas

Tomemos un período $P\ge2$, masas enteras $k<K=k+m<L=l-n<l$, $G=L-K$, perfiles directos enteros de esas masas en equilibrio ordinario conjunto ordenado y las dos máscaras $b^k,b^l$ de [marcadores.md](marcadores.md) §6, independientes entre sí y de los directos. Usamos índices de **masa** en todos los superíndices. Para $j\in\{k,K,L,l\}$ denotamos
$$
V_j=v_P(j/P),\qquad \mathcal H_j=\mathbb E_b\max_{0\le i<P}(h_i^j+b_i^j),
\qquad u_i^j=\nabla_i\mathcal H_j,
$$
con máscaras ancladas en cero, donde $\nabla_i$ es la diferencia al actualizar los directos en el residuo $i$. Elegimos las marginales de las máscaras provenientes de una familia ordenada de reflejados. Para comparar dos de esas esperanzas se pueden ordenar las dos máscaras en otro acoplamiento. Escribimos
$$
c_- = P(V_K-V_k)/m,\quad c_0=P(V_L-V_K)/G,\quad c_+ = P(V_l-V_L)/n .
$$
Por convexidad $c_-\le c_0\le c_+$. Sea $\beta=h^K-h^L$, una escalera no decreciente de torsión $G$. Escribimos $D_i=\beta_i-\beta_{i-1}$ y $d_i=\beta_i-\beta'_i$ en una marca de prueba en $i$. Se tiene $0\le d_i\le D_i$.

Sean $X_z$ los primeros sitios desde la derecha donde $h^K+b^k$ alcanza el nivel entero $z$ e $Y_w$ los primeros desde la izquierda donde $h^L+b^l$ alcanza $w$. Usamos posiciones en la recta. Escribimos $X'_z,Y'_w$ para las posiciones tras la marca directa y $\bar X_z,\bar Y_w$ tras la traspuesta en su lugar. Las posiciones traspuestas se calculan antes de reanclar la máscara. Como en (RamaNivel),
$$
\bar X_z=X'_z-\chi^-_{i,z} I_{i,z},\qquad
\bar Y_w=Y'_w-\chi^+_{i,w} J_{i,w},
\quad I_{i,z}=\mathbf1_{\{X'_z\equiv i\}},\quad
J_{i,w}=\mathbf1_{\{Y'_w\equiv i\}} .
$$
Abreviemos $e_{i,z}=d_i-D_i\chi^-_{i,z}\ge0$ y $g_{i,w}=D_i\chi^+_{i,w}-d_i\ge0$. Introducimos
$$
A=\frac1G\mathbb E_b\sum_{z=1}^m \beta(X_z),\qquad B=-\frac1G\mathbb E_b\sum_{w=1}^n \beta(Y_w).
$$

**Identidades sin (CU).** Para $\mathcal L=\sum_i\nabla_i$,
$$
\mathcal L A=V_k-\frac1G\mathbb E_b\sum_{i,z}e_{i,z} I_{i,z},
\qquad \mathcal L B=V_l-\frac1G\mathbb E_b\sum_{i,w}g_{i,w} J_{i,w}.
\tag{DerivaVuelta}
$$
En efecto $X_{z+m}=X_z-P$ e $Y_{w+n}=Y_w+P$. Si se agrega una unidad a la máscara, cada suma con su signo dividida por $G$ sube exactamente en uno por telescopía. El promedio de la variación al trasponer las marcas, sumado en $i$, da entonces $V_k$ o $V_l$ por estacionariedad de los gradientes de la máscara y compensación de su altura en cero, como en [multilineas.md](multilineas.md) §24.1. La integrabilidad a directos fijos resulta de las cotas de rango a período fijo de esa nota. Queda usar las diferencias
$$
\beta'(X'_z)-\beta(\bar X_z)=-e_{i,z}I_{i,z},\qquad
-\beta'(Y'_w)+\beta(\bar Y_w)=-g_{i,w}J_{i,w}.
$$

## 2. Aproximación de la ganancia armónica

En la norma $\|a\|^2=\mathbb E\sum_i a_i^2$ de los directos se tiene, con una constante numérica y sin (CU),
$$
\boxed{\quad
\|\nabla A-u^k\|^2\le C m^2(c_0-c_-)/P,\qquad
\|\nabla B-u^l\|^2\le C n^2(c_+-c_0)/P .\quad}
\tag{AproxVuelta}
$$

**Prueba.** Escribimos $T=(1+m/G)\mathcal H_K-(m/G)\mathcal H_L$. La diferencia $Z=A-T$ sólo depende de los gradientes y satisface $|Z|\le C m$. En efecto al sumar una constante entera $d$ a $h^K$ el incremento de $A$ es $(1+m/G)d$ y al sumarla a $h^L$ es $-(m/G)d$. Se pueden anclar ambos perfiles en cero. Sea $M=\max_{0\le i<P}(h_i^K+b_i^k)$. El bloque $[qP,(q+1)P)$ tiene máximo $M-qm$, por lo que $X_z$ pertenece al bloque $q=\lfloor(M-z)/m\rfloor$. En ese bloque $qG\le\beta(X_z)\le(q+1)G$. Sumando en $z$ se obtiene $|A-\mathbb E_b M|\le 2m$. Por acoplamiento de las máscaras ancladas $|\mathbb E_bM-\mathcal H_K|\le m$, y $|\mathcal H_K-\mathcal H_L|\le G$ por orden de ambas familias.

Por (MasaTres) y (DerivaVuelta),
$$
\mathcal L Z=\kappa-Q,
\qquad \kappa=V_k-(1+m/G)V_K+(m/G)V_L=m(c_0-c_-)/P,
\qquad Q=G^{-1}\mathbb E_b\sum_{i,z} e_{i,z}I_{i,z}\ge0.
$$
Como $Z$ es estacionaria, $\mathbb E Q=\kappa$. Aplicando el generador a $Z^2$ queda $\|\nabla Z\|^2=-2\mathbb E[Z(\kappa-Q)]\le C m\kappa$.

Falta comparar $\nabla T$ con $u^k$. Damos la extensión asimétrica de [objetivo.md](objetivo.md) §14.2. Pongamos
$$
W_i=h_i^k-(1+m/G)h_i^K+(m/G)h_i^L,\qquad W=\min_i W_i,\qquad Y=\mathcal H_k-T .
$$
El campo $W_i$ es periódico y tiene oscilación a lo sumo $m$, pues las dos diferencias con la masa $K$ varían en sentidos contrarios y cada una, después de ponderar, en a lo sumo $m$ por período. La rama elegida por la masa $K$ se puede usar en los dos extremos. De ahí $0\le\nabla_i W\le m$, usando que sobrevive por lo menos un residuo intacto. Además $|Y-W|\le 3m$. Para verlo basta anclar los tres directos en cero. Entonces $0\le h_i^k-h_i^K\le m$ y $-G\le h_i^L-h_i^K\le0$ en $[0,P)$ y las máscaras ancladas varían con las masas en los sentidos opuestos. Así $|Y|\le 2m$, $|W|\le m$.

El generador de $Y$ vale $\kappa$, por lo que $\mathbb E\mathcal L W=\kappa$ al usar estacionariedad de $Y-W$. Como para $Z$, la identidad del cuadrado da $\|\nabla(Y-W)\|^2\le C m\kappa$. Además $\|\nabla W\|^2\le m\kappa$ por la cota de cada incremento. Por la desigualdad triangular obtenemos $\|u^k-\nabla T\|^2\le C m\kappa$, y queda la primera mitad de (AproxVuelta). La segunda usa $T=(1+n/G)\mathcal H_L-(n/G)\mathcal H_K$ y la combinación $h^l-(1+n/G)h^L+(n/G)h^K$. Para $B$ se usan los bloques con máximo $M+qn$ para $M=\max_{0\le i<P}(h_i^L+b_i^l)$, donde ahora $q=\lceil(w-M)/n\rceil$. El incremento de $B$ bajo adición de $d$ a $h^L$ es $(1+n/G)d$ y bajo adición a $h^K$ es $-(n/G)d$. Se obtiene $\kappa=n(c_+-c_0)/P$.

## 3. El producto de dos fracciones de vuelta

A partir de aquí trabajamos bajo (CU) en un compacto interior y con $m,n\ge C_b\log P$, para una constante suficientemente grande según un exponente de error $b>0$ fijado. Podemos suponer $m,n\le C P$. Definimos los pesos de una inserción por nivel
$$
a_{i,z}=I_{i,z}\mathbf1_{\{X'_z-X_z<P\}}
  \left(\frac{\beta'(X'_z)-\beta(X_z)}G\right)^+,
\qquad
b_{i,w}=J_{i,w}\mathbf1_{\{Y_w-Y'_w<P\}}
  \left(\frac{\beta(Y_w)-\beta'(Y'_w)}G\right)^+.
$$
La notación $b_{i,w}$ sólo se usa para estos pesos. Sea $a_i=\mathbb E_b\sum_z a_{i,z}$ y $b_i=\mathbb E_b\sum_w b_{i,w}$. Los pesos por nivel están en $[0,1]$. En efecto en la búsqueda desde la derecha el primer representante sólo puede moverse a la derecha, y en la búsqueda desde la izquierda sólo a la izquierda. Si no cae en el sitio modificado la posición previa no cambia. Para un movimiento de entre uno y $P-1$ pasos, las desigualdades $\beta_{i-1}\le\beta'_i\le\beta_i$ dan la cota indicada. Lo mismo vale para la parte positiva sin movimiento.

Se tiene
$$
\|a-u^k\|^2+\|b-u^l\|^2
\le C(m^2+n^2)(c_+-c_-)/P+C_b P^{-b}.
\tag{Fracciones}
$$
Para comparar con (AproxVuelta) hay dos recortes. Si $X'_z-X_z\ge P$ y $X'_z$ se levanta a $i$, el sitio $i+1-P$ no había alcanzado el nivel correspondiente. Luego
$$
(\Phi_i h^K)_i+b_i^k-h_{i+1}^K-b_{i+1}^k>m.
$$
Análogamente $Y_w-Y'_w\ge P$ obliga a $(\Phi_i h^L)_i+b_i^l-h_{i-1}^L-b_{i-1}^l>n$. Esas dos probabilidades son $O(e^{-c m}+e^{-c n})$ por (ExpN) de [multilineas.md](multilineas.md) §10, usando que una diferencia vecina de la máscara es acotable por las diferencias vecinas del reflejado. Los módulos de los pesos antes de los recortes están acotados por $2+f(\eta_i^K)/m$ y $2+f(\eta_i^L)/n$, respectivamente. En efecto desde la posición nueva basta retroceder en la primera lista o avanzar en la segunda $\lceil f/m\rceil$ o $\lceil f/n\rceil$ períodos para encontrar un valor anterior que alcance el umbral. Por Jensen, Cauchy–Schwarz y (MomN), el costo de los recortes de distancia en norma al cuadrado es $O_b(P^{-b})$.

Sólo puede quedar un peso negativo en la lista de $X$, cuando $X_z=X'_z\equiv i$. En ese caso $\chi^-_{i,z}=0$ ya que el sitio $i$ mismo alcanzaba el nivel y sigue alcanzándolo tras la marca traspuesta. El módulo del peso es $d_i/G=e_{i,z}/G$. Así el costo en primera norma sumada es a lo sumo $\mathbb E Q=m(c_0-c_-)/P$ y cada suma de los pesos negativos en un sitio tiene módulo a lo sumo $m$. Esto prueba (Fracciones).

**Cota sin vueltas completas de clases.** Con las dos máscaras independientes,
$$
\boxed{\displaystyle
\mathbb E\sum_{i,z,w} a_{i,z}b_{i,w}
\mathbf1_{\{a_{i,z}<1,\ b_{i,w}<1\}}
\le 2mn\,(c_+-c_-)/P.}
\tag{Parciales}
$$
Esta desigualdad no necesita (CU) ni la cota inferior sobre $m,n$. Para probarla escribimos $x=a_{i,z}$, $y=b_{i,w}$ y consideramos sólo $0<x,y<1$. Los rangos de [marcadores.md](marcadores.md) §§3 y 6 para esos dos niveles son $G(1-x)$ y $Gy$, respectivamente. También son los rangos sin residuo del §5 de esa nota, pues están estrictamente entre cero y $G$. Si $x+y\ge1$ se paga el producto por (DosOrigenes) y (InteriorNivel), multiplicando por $mn$ para pasar del nivel uniforme en cada lista a la suma de niveles. Si $x+y<1$, el peso de (DosUnidades) para el bloque interior de $G$ clases es $G^2xy$. Es aplicable por la última observación de [marcadores.md](marcadores.md) §6.3. Para $G=1$ no hay tales fracciones estrictas. Para $G\ge2$ la estimación de ese segundo caso es a lo sumo $mn\binom G2 G^{-2}(c_+-c_-)/P$. Esto demuestra (Parciales).

## 4. Consecuencia en una ventana de fallo

En (VentanaCov) de [objetivo.md](objetivo.md) §14.3 tomemos el centro $k$ y $l=k+\lfloor a H_*\rfloor$ con $a>0$ fijo suficientemente pequeño. En esa demostración se obtiene $C_{kl}=\langle u^k,u^l\rangle\ge D_k/2$, donde $D_k=\|u^k\|^2\ge c H_*^2/t$. Se puede asegurar también $D_l\le 3D_k$ reduciendo $a$. En efecto si $D_l>D_k$, el mismo control de $g$ de §14.3 se puede centrar en $l$ con la constante inferior que se usó en $k$, de modo que $C_{lk}\ge D_l/2$. Además $C_{kl}\le 3D_k/2$ por ese control centrado en $k$.

En la misma ventana $0\le c_+-c_-\le C H_*/P$. Si $m,n\ge C_b\log P$ y $m+n=o(H_*)$, (Fracciones) da
$$
\|a-u^k\|+\|b-u^l\|=o(\sqrt{D_k})
$$
al tomar por ejemplo $b=2$, usando $P^2\asymp t H_*$. Por independencia de las máscaras condicional en los directos, $\mathbb E\sum_{i,z,w}a_{i,z}b_{i,w}=\langle a,b\rangle$. Así por Cauchy–Schwarz y (Parciales),
$$
\boxed{\displaystyle
\mathbb E\sum_{i,z,w}a_{i,z}b_{i,w}
\mathbf1_{\{a_{i,z}=1\ \text{o}\ b_{i,w}=1\}}
\ge D_k/3}
\tag{Completas}
$$
para períodos grandes de la sucesión. Un peso uno requiere cruzar las $G$ unidades del bloque interior en el levantamiento, con la convención de la altura posterior en el extremo de la marca. El desplazamiento espacial es estrictamente menor que $P$ por definición. No se ha acotado la contribución de estas vueltas completas. La estimación no controla cuántos sitios sin discrepancias puede atravesar el marcador por el arco complementario.

## 5. Huecos de longitud comparable al período bajo el sesgo de dos respuestas

**Teorema condicional al fallo.** Bajo (CU) supongamos que falla la potencia cúbica y tomemos los récords de [objetivo.md](objetivo.md) §14.3, con amplitud $H=H_*$, tiempo $t$, período $P\asymp\sqrt{tH}$ y centro de masas $k_0$. Así $H/\sqrt P\to\infty$ y $D_0=\|u^{k_0}\|^2\ge cH^2/t$. Para los perfiles directos de las masas necesarias usamos el equilibrio conjunto entero ordenado con los mismos relojes. Sea
$$
\mathbb Q(F)=D_0^{-1}\mathbb E\sum_i (u_i^{k_0})^2\mathbf1_{F(i)}.
$$
Sea $[K_0,L_0]$ cualquier intervalo determinista de masas a distancia $o(H)$ del centro, incluyendo ambos extremos. Para $I$ el sitio observado y $d=\lfloor\delta P\rfloor$, sea $\mathcal B_\delta(I)$ el evento de que haya al menos una unidad de discrepancia entre $K_0$ y $L_0$ en **cada uno** de los dos tramos $[I-d,I-1]$ e $[I+1,I+d]$. Entonces
$$
\boxed{\displaystyle
\lim_{\delta\downarrow0}\limsup_{\rm récord}\mathbb Q(\mathcal B_\delta(I))=0.}
\tag{HuecoPeriodo}
$$
La afirmación extiende [marcadores.md](marcadores.md) §8.2. El intervalo vacío que se garantiza puede estar a uno u otro lado. No se afirma que la misma cota valga en la ley ordinaria. La prueba usa los máximos traspuestos sin promediar sobre su constante vertical, para mantener el signo de su evolución conjunta. Conviene controlar todo el tercio central del tiempo $t$.

### 5.1. Oscilación espacial uniforme en un tramo temporal interior

Trabajamos con cualquier pendiente $r$ a distancia $O(H/P)$ de la del récord y usamos $\xi=2/3$, $c=v'(r)$. Un perfil directo ordinario se corre durante $[0,t]$. También consideraremos una máscara ordinaria corrida en sentido inverso desde $t$ hasta cero por las marcas traspuestas. En cada caso la entrada, anclada en cero, es independiente de los relojes del período. Para la máscara se mide el avance hacia la izquierda. En las dos orientaciones las alturas corregidas $U_i$ son $h_i+ri$ o $b_i-ri$, respectivamente. La inclinación del premio de un camino de $n$ avances es $+rn$.

Para todo $\varepsilon>0$ y $\pi>0$ existen $\delta>0$ y dos eventos $E^+,E^-$, de probabilidad conjunta de unión a lo sumo $\pi$ para todo récord suficientemente avanzado, de modo que fuera de su unión
$$
\sup_{s\in[t/3,2t/3]}
\max_{i,\ |d|\le 3\delta P}|U_{i+d}(s)-U_i(s)|\le \varepsilon H.
\tag{ModuloInterior}
$$
A entradas fijas, $E^+$ es creciente y $E^-$ decreciente al añadir marcas. Se admite una cantidad fija de perfiles por unión. La cota es uniforme en las pendientes indicadas, sin pedir el control simultáneo sobre todas ellas.

**Escalas y estimaciones utilizadas.** Aplicamos [cruces.md](cruces.md) §§2–3, que sólo requiere $P\asymp\sqrt{tH}$ para las estimaciones de losas, el rango y la validez de los puentes. La selección mediante una diferencia de velocidades allí no se usa. Las pendientes $r$ consideradas entran en el margen de esa prueba, pues $H/P=O(\sqrt{H/t})=O(t^{-1/4})$. Para duraciones $t^{1/4}\le w\le\kappa t$, con $\kappa>0$ suficientemente pequeña y fija, usamos $B_w=\min(\sqrt w,H(w/t)^{1/3})$, $R_w=\sqrt{wB_w}$. Tenemos $P/R_w\le C(t/w)^{3/4}$. Para cualquier pendiente $r'=r+O(t^{-3/16})$, las cotas siguientes rigen en cada losa de duración $w$.

1. El exceso sobre $w v(r')$ del premio inclinado de cualquier camino, en el máximo sobre el período, se controla con $O(1+P/R_w)$ ventanas y costo $C_q B_w$ en norma $q$ por ventana, para todo $q$ fijo. En la versión traspuesta se invierte toda la losa para medir el máximo global. Esta es la aplicación de (VenN) y (Clon) en la prueba citada.
2. Con el mismo número de ventanas y el mismo costo por ventana, salvo falta de acceso de probabilidad menor que cualquier potencia inversa de $w$, se controlan los déficits de **todos** los puentes con $|n-wv'(r')|\le C_0 R_w$, en ambas orientaciones, para una constante $C_0$ fija. Para cada ventana de orígenes de longitud $R_w$ elegimos un sitio a mitad de losa, desplazado en $\lfloor wv'(r')/2\rfloor$ desde el centro. Aplicamos los puentes simultáneos de [cruces.md](cruces.md) §3 desde ese sitio hacia los orígenes en el primer tramo invertido y hacia los destinos en el segundo tramo. Las tolerancias necesarias son $O_{C_0}(R_{w/2})$. Se usa la uniformidad en pendientes de [cruces.md](cruces.md) §2 para las perturbaciones iniciales $O(t^{-3/16})$. Se detiene la malla que sigue en $w\ge 2t^{1/4}$ para admitir las dos mitades. Se concatenan los dos tramos. Los fallos se definen usando los mejores premios de los propios relojes, sin auxiliares.

La oscilación corregida de entrada cuesta $C_qH$ en norma $q$ por (Rango). Para toda la duración $t$, el máximo y el mínimo corregidos de salida menos $tv(r)$ también cuestan $C_q H$. En efecto se divide el tiempo en un número fijo de partes de duración entre $\kappa t/2$ y $\kappa t$. Se usa 1 para la cota superior y 2 para escoger desde cualquier destino un puente casi característico hacia atrás para la inferior, usando el camino vertical si falla el acceso, con pérdida determinista de orden $t$ y probabilidad de orden arbitrariamente pequeño. Se suma el rango de entrada. Se obtiene asimismo que, salvo probabilidad tan pequeña como se quiera,
$$
\sup_{0\le s\le t}\operatorname{osc}U(s)\le C_* H.
\tag{RangoInterior}
$$
Para esto último basta el control de todos los subintervalos en [cruces.md](cruces.md) §3 en cada parte, con umbrales $C H2^{-b/6}$ en el nivel diádico $b$ y $C$ suficientemente grande. Se aplican 1 y 2 como allí, tomando para la cota inferior sólo desplazamientos casi característicos. Las excepciones están incluidas en eventos de exceso de premio, de déficit de puente o de rango excesivo de la entrada. Son crecientes, decrecientes o independientes de los relojes, respectivamente.

**Malla fina y elección de pendiente.** Tomamos $\delta=2^{-j}$ pequeña, $W=\delta t$ y $R_W=\sqrt{W B_W}$, con $B_W=\delta^{1/3}H$ a $\delta$ fija para récords grandes. Para una constante $C_1$ fija usaremos pendientes de la forma
$$
r'=r+a R_W/W,\qquad a\in\mathbb Z,\qquad |a|\le C_1\delta^{-1/6}+2 .
$$
Se incluyen también $r\pm \sqrt{H/W}$. Para $\delta$ fija son perturbaciones $O_\delta(t^{-1/4})$ y entran en las cotas anteriores. En las celdas de la malla de paso $W$ y sus subdivisiones diádicas de duración $w=W2^{-b}\ge 2t^{1/4}$, imponemos simultáneamente 1 y 2 con umbral
$$
e_b=H\delta^{1/6}2^{-b/6}.
$$
La probabilidad de fallo tiende a cero al pasar primero al límite superior en el récord y después hacer $\delta\downarrow0$. En efecto $e_b/B_w\ge\delta^{-1/6}2^{b/6}$ y los números de pendientes, celdas y ventanas son de orden polinómico en $\delta^{-1}2^b$. Se suman las cotas de Markov con momento suficientemente alto. Las excepciones de acceso, también sumables, se pagan con una potencia inversa grande de $t^{1/4}$. Los fallos tienen los signos de monotonía ya indicados.

Consideremos un intervalo que comienza en un corte de paso $W$ y tiene longitud $u\in[W,2W]$. Las cotas implican para toda trayectoria del intervalo y cada pendiente de la lista
$$
\text{premio}+r'n\le u v(r')+C H\delta^{1/6}.
$$
Se usa una celda inicial de paso $W$ y la expansión diádica del resto. El último tramo de longitud $O(t^{1/4})$ se completa verticalmente hasta el extremo de su celda y el centrado extra es $O(t^{1/4})=o(H)$ a $\delta$ fijo. Hay también una cota inferior $u v(r')-C H\delta^{1/6}$ para el mejor premio inclinado entre **cualesquiera** extremos con $|n-u v'(r')|\le C_2 R_W$, con $C_2$ fijo. Para ello se usan en las celdas posteriores a la inicial desplazamientos redondeados de $w v'(r')$ y un último tramo vertical. La suma de los errores de desplazamiento es $O(\log t+t^{1/4})=o(R_W)$. La celda inicial toma el resto del desplazamiento, permitido en 2 al fijar $C_0>C_2+2$. Se suman los $e_b$. Los argumentos valen para las dos orientaciones. Las marcas en cortes deterministas no se presentan casi seguramente. Para los extremos variables puede incluirse o excluirse la última marca porque las prolongaciones para la cota superior y las esperas para la inferior siguen siendo legales, tomando el último resto vertical incluso si hace falta detener las celdas completas una antes.

Fijado ahora el tiempo final $s$ del tercio central, medido en el sentido de la evolución correspondiente, partimos del corte de la malla de paso $W$ para el que $u\in[W,2W)$. Para un óptimo hasta un destino arbitrario, su desplazamiento $n$ en ese intervalo satisface
$$
|n-cu|\le C_3\sqrt{WH}.
$$
En efecto se usan las cotas superiores en $r\pm\sqrt{H/W}$ y (CU), y como competidor el puente de desplazamiento $\lfloor cu\rfloor$ al mismo destino. Se paga $C_*H$ por el cambio de origen usando (RangoInterior). Así $\sqrt{H/W}|n-cu|\le (C_*+C)H$. El valor de $C_3$ se puede fijar antes de $C_1$. Por (CU) elegimos en la malla una pendiente $r'$ con $|n-u v'(r')|\le C_4R_W$ y $|r'-r|\le C_5\sqrt{H/W}$, tomando $C_1$ grande en función de $C_3$ y las constantes de curvatura. Esto usa $\sqrt{WH}/R_W=\delta^{-1/6}$. Si el destino se mueve en $|d|\le3\delta P$, el nuevo desplazamiento desde **el mismo origen** todavía entra en la tolerancia $C_2R_W$ fijando $C_2$ grande, pues $\delta P/R_W=O(\delta^{1/3})$. El uso del mismo $r'$ para la cota superior del óptimo original y la inferior del nuevo puente da, comparando en las dos direcciones,
$$
|U_{i+d}(s)-U_i(s)|\le C H\delta^{1/6}+3C_5\sqrt{H/W}\,\delta P
\le C' H(\delta^{1/6}+\sqrt\delta).
$$
Las constantes se fijan primero escogiendo la probabilidad de fallo de (RangoInterior), luego $C_1,C_2,C_0$ y finalmente $\delta$. Esto prueba (ModuloInterior), con la cobertura por eventos de los signos enunciados.

### 5.2. Una desigualdad de proyección para funciones no crecientes en el tiempo

Fijemos el sistema de $P$ relojes directos en $[0,t]$. Hay datos iniciales independientes, algunos revelados al comienzo y otros que se mantienen ocultos. Sea $\mathcal F_s$ la información inicial revelada y los relojes hasta $s$. Para cualquier función $V_s$ del experimento completo, escribimos $\Delta_{i,s} V_s$ para la variación al insertar una marca en $(i,s)$. No se pide adaptación de $V$. Supondremos que $s\mapsto V_s$ es de escalones, continua a derecha, sólo puede cambiar en las marcas y es no creciente en cada realización. El valor en la marca usa el estado **posterior**. Con $V^*=\sup_{0\le s\le t}|V_s|$, si $\|V^*\|_2<\infty$ se cumple
$$
\boxed{\displaystyle
\left(\mathbb E\int_0^t\sum_i
  \left|\mathbb E[\Delta_{i,s}V_s\mid\mathcal F_{s-}]\right|^2ds\right)^{1/2}
\le 5\|V^*\|_2.}
\tag{ProyeccionVuelta}
$$
Se usan versiones medibles en el tiempo, integrando sobre los relojes futuros y datos ocultos.

**Prueba.** Para una prueba previsible acotada $r_i(s)$ formemos $N_s=\sum_i\int_0^s r_i(u)(dN_i(u)-du)$ con los conteos de los relojes. La fórmula de inserción de Poisson, que también se obtiene condicionando en el número de marcas y sus posiciones uniformes, da
$$
\mathbb E\int_0^t\sum_i r_i(s)\Delta_{i,s} V_s\,ds
=\mathbb E\left[\sum_{\tau\le t}V_\tau\Delta N_\tau
-\int_0^t V_s\sum_i r_i(s)\,ds\right]
=\mathbb E\left[V_tN_t-\sum_{\tau\le t}N_{\tau-}\Delta V_\tau\right].
$$
La última igualdad es por partes, trayectoria a trayectoria. El módulo en esperanza está acotado por $\|V^*\|_2(\|N_t\|_2+2\|\sup_s|N_s|\|_2)$, pues la variación de $V$ no supera $2V^*$. Doob, la isometría de Poisson y dualidad en norma dos prueban la cota. Basta empezar con pruebas simples y usar densidad. El uso de $V_\tau$ en vez de $V_{\tau-}$ es indispensable.

### 5.3. Aplicación a los marcadores levantados sin promediar

Fijamos $0<\lambda<1/10$ y $m=n=\lfloor\lambda H\rfloor$. Tomamos $K=k_0-m$, $L=k_0+m$, $k=K-m$ y $l=L+n$. Así $G=2m$, y todo el intervalo $[K_0,L_0]$ del teorema cabe en $[K,L]$ para el récord suficientemente avanzado. Anclamos los directos en cero al inicio y las máscaras en cero al final. Usamos los directos con los relojes comunes, y para estudiar **cada** proyección usamos la máscara correspondiente construida desde el extremo final con esos mismos relojes en orden temporal inverso. El valor $b(s)$ incluye las marcas de $(s,t]$. Los perfiles directos iniciales son los datos revelados y las máscaras finales son independientes y ocultas. En cada tiempo determinista, la máscara de una proyección tiene ley estacionaria en diferencias, independiente del directo hasta ese tiempo. No se necesita que las máscaras de las dos proyecciones sean conjuntamente independientes después de trasponer relojes.

Escribimos $U_s^A=G^{-1}\sum_{z=1}^m\beta_s(X_z(s))$ y $U_s^B=-G^{-1}\sum_{w=1}^n\beta_s(Y_w(s))$ como en §1, omitiendo ahora la esperanza en las máscaras. Se usan las alturas absolutas. Ambas funciones son no crecientes en el tiempo. En efecto al cruzar una marca la máscara pierde la actualización traspuesta y el directo gana la suya. Precisamente las dos últimas igualdades de §1 dan saltos $-G^{-1}\sum_z e_{i,z}I_{i,z}$ y $-G^{-1}\sum_w g_{i,w}J_{i,w}$. En cambio la variación $\Delta_{i,s} U_s^A$ al **insertar** una marca al tiempo de evaluación usa la misma máscara posterior en ambas realizaciones, y actualiza sólo los directos en la segunda. Es la suma de los pesos de §3 antes de los recortes, y lo mismo para $B$. La variación por inserción y el salto temporal son objetos distintos.

Para $U=U^A$ sea $C=t v(k/P)$ y para $U=U^B$ sea $C=t v(l/P)$. Para cualquier $q$ fijo,
$$
\left\|\sup_{0\le s\le t}|U_s-C|\right\|_q\le C_q H
\tag{ExtremosVuelta}
$$
con constantes uniformes en $\lambda$. Por monotonía basta comprobarlo en cero y en $t$. Para $A$, al anclar los dos directos y la máscara en cero en el instante de observación, el argumento de bloques de §2 sin promediar muestra que el valor anclado está acotado en módulo por $3m$ más los rangos corregidos del directo $K$ y de la máscara $k$. Para devolver las constantes se suma
$$
(1+m/G)h_0^K(s)-(m/G)h_0^L(s)+b_0^k(s).
$$
En cero se aplica la cota de crecimiento de la máscara de §5.1. En $t$ se usa la de los directos y
$$
\left|(1+m/G)v(K/P)-(m/G)v(L/P)-v(k/P)\right|
\le C m(G+m)/P^2
$$
por (CU), con $t m(G+m)/P^2=O(H)$. Para $B$ se invierten las masas $K,L$ y se usan $n,l$. Esto prueba (ExtremosVuelta).

Denotemos por $R_{i,s}$ la suma de los pesos positivos recortados de la lista en estudio, como en §3, y por $N_{i,s}^-$ la suma de los módulos de los negativos antes del recorte de distancia. Se tiene
$$
R_{i,s}\le (\Delta_{i,s}U_s)^++N_{i,s}^-,
\qquad
(\Delta_{i,s}U_s)^-\le N_{i,s}^- .
$$
En la lista $B$ no hay pesos negativos. En la lista $A$ el cálculo del final de la prueba de (Fracciones) da
$$
\mathbb E\int_0^t\sum_i
\mathbb E[N_{i,s}^-\mid\mathcal F_{s-}]^2\,ds
\le t\,m^2(c_0-c_-)/P\le C\lambda^2 H^2 .
\tag{NegativoVuelta}
$$
En efecto la suma de niveles no cambia al sumar constantes enteras a las alturas o máscaras, por permutación de los niveles y traslación por períodos. Las secantes están a distancia $O(H/P)$ entre sí por [objetivo.md](objetivo.md) §14.3.

Sea $E$ un evento del experimento, creciente o decreciente en los relojes directos a datos iniciales y terminales fijos, con $\mathbb P(E)\le\pi$. Para cada $R\ge1$ afirmamos
$$
\left(\mathbb E\int_0^t\sum_i
\mathbb E[R_{i,s}\mathbf1_E\mid\mathcal F_{s-}]^2\,ds\right)^{1/2}
\le C' H\left((1+R)\pi^{1/4}+R^{-1}+\lambda\right).
\tag{RaroVuelta}
$$
Para $E$ creciente ponemos $C_*=C-RH$ y tomamos
$$
V_s=(U_s-C_*)^+\mathbf1_E,\qquad W_s=-(C_*-U_s)^+ .
$$
Para $E$ decreciente usamos $C_*=C+RH$ y
$$
V_s=-(C_*-U_s)^+\mathbf1_E,\qquad W_s=(U_s-C_*)^+ .
$$
Cada función es no creciente en el tiempo. En los dos casos se tiene, con $E$ evaluado **antes de la inserción**,
$$
\mathbf1_E(\Delta_{i,s}U_s)^+\le
\Delta_{i,s}V_s+\Delta_{i,s}W_s+(\Delta_{i,s}U_s)^- .
$$
En efecto permitir que el indicador cambie al insertar la marca sólo aumenta la diferencia de $V$ por el signo del factor multiplicado. Con el indicador fijo en uno la suma de diferencias es $\Delta U$. Si vale cero, la diferencia de $W$ es al menos $-(\Delta U)^-$ por monotonía y Lipschitz de su función. La norma de $\sup_s|V_s|$ en orden dos se acota por $C(1+R)H\pi^{1/4}$ usando (ExtremosVuelta) con $q=4$. La de $\sup_s|W_s|$ es a lo sumo $C H/R$ por el mismo momento. Aplicando (ProyeccionVuelta) y (NegativoVuelta) a la desigualdad después de promediar y tomando normas se obtiene (RaroVuelta).

### 5.4. Cobro de los dos lados

En el tercio central llamamos malo a cada par de perfiles de una lista cuando en alguno de ellos se viola la cota espacial de (ModuloInterior) en el instante $s$, con $\varepsilon=\lambda/100$. Por (ModuloInterior) la unión de esos fallos está cubierta por dos eventos de probabilidad a lo sumo $\pi$ y de los signos requeridos en (RaroVuelta), tomando $\delta$ suficientemente pequeño en función de $\lambda,\pi$. Se reduce además $\delta$ para que $3\delta<1/10$.

En cada tiempo determinista las proyecciones condicionales sobre el pasado de $R_{i,s}$ y de $R_{i,s}$ restringido al mal par son funciones sólo de los directos en ese instante. Se denotan $a_i,a_i^{\rm mal}$ en la lista $A$ y $b_i,b_i^{\rm mal}$ en la lista $B$. En efecto se promedia sobre la ley estacionaria de la máscara en gradientes y se pueden ignorar las constantes verticales. Su segunda norma en los directos es independiente del tiempo. Por lo tanto (RaroVuelta) en ambas listas, dividiendo por $\sqrt{t/3}$ y usando $D_0\ge cH^2/t$, da
$$
\|a^{\rm mal}\|+\|b^{\rm mal}\|
\le C\sqrt{D_0}\big((1+R)\pi^{1/4}+R^{-1}+\lambda\big).
$$
Se puede volver ahora al experimento de **máscaras independientes** para calcular productos de esas proyecciones.

Con perfiles buenos, si $a_{i,z}=1$ levantamos $i=X'_z$. En la lista $Q=h^K+b^k$, la diferencia $|Q_{i+2d}-Q_i|$ es a lo sumo $2\varepsilon H+2\delta m$ por el desfase de pendientes. La subida de la marca no supera $1+|K/P|+\varepsilon H$. Así $Q_{i+2d-P}=Q_{i+2d}+m\ge z$ para récords grandes. Por consiguiente $X_z\ge i+2d-P$ y la igualdad $\beta'_i-\beta(X_z)=G$ obliga a $\beta(i+2d)=\beta(i)$. Análogamente si $b_{i,w}=1$, en la segunda lista se usa el candidato $i-2d+P$ con $i=Y'_w$. Entonces $Y_w\le i-2d+P$ y $\beta(Y_w)-\beta'_i=G$ fuerza $\beta(i-2d)=\beta(i-1)$. En ambos casos queda vacío uno de los dos tramos para las unidades entre $K,L$ y también para las del subintervalo $[K_0,L_0]$. Es el argumento de [marcadores.md](marcadores.md) §8.2 a escala proporcional al período.

Como en (NormaContacto) de esa nota, por (Fracciones) y la continuidad en segunda norma en la ventana,
$$
\|a-u^{k_0}\|+\|b-u^{k_0}\|
\le C\lambda(1+\log(1/\lambda))\sqrt{D_0}+o(\sqrt{D_0}).
$$
En particular $\|a\|+\|b\|\le C\sqrt{D_0}$. En el suceso de unidades a ambos lados la contribución de los buenos pares se paga por (Parciales), con cota $C\lambda^2 D_0$. El resto se acota por $\|a^{\rm mal}\|\|b\|+\|a\|\|b^{\rm mal}\|$. Al sustituir $a_i b_i$ por $(u_i^{k_0})^2$ se concluye
$$
\limsup_{\rm récord}\mathbb Q(\mathcal B_\delta(I))
\le C\left(\lambda(1+\log(1/\lambda))+(1+R)\pi^{1/4}+R^{-1}\right).
$$
La constante no depende de los tres parámetros. Se elige $\lambda$ pequeño, $R$ grande y $\pi$ pequeña antes de fijar $\delta$, y la probabilidad no aumenta si se reduce $\delta$. Esto demuestra (HuecoPeriodo).

## 6. El hueco a ambos lados, incluyendo el sitio observado

**Teorema condicional al fallo.** Con las hipótesis y la ley $\mathbb Q$ de §5, podemos reforzar (HuecoPeriodo) a
$$
\boxed{\displaystyle
\lim_{\delta\downarrow0}\limsup_{\rm récord}
\mathbb Q\left\{\sum_{|j-I|\le\lfloor\delta P\rfloor}
   (\eta_j^{L_0}-\eta_j^{K_0})>0\right\}=0 .}
\tag{HuecoBilateral}
$$
Los subíndices se levantan desde $I$. La prueba evita sumar una estimación por cada unidad del bloque. Para ello se observa durante un tiempo corto una trayectoria que sigue la primera de las unidades situadas después de un corte. Una segunda trayectoria sigue la última unidad antes de otro corte. Las trayectorias pueden cambiar de etiqueta. Los cortes se eligen en una malla fija y se usa (HuecoPeriodo) para que alguno de ellos esté en el hueco del lado opuesto. Al final se trata la posibilidad de que varias unidades coincidan en $I$.

### 6.1. Movimiento de los cortes

Abreviamos $K=K_0$, $L=L_0$ y suponemos $K<L$. Acoplamos las masas enteras intermedias en orden. Cada clase entre $j-1,j$ tiene una única unidad en el período, que en una marca de su sitio $x$ avanza a $x+1$ si $\eta_x^{j-1}\ge0$. En particular las unidades en el levantamiento siguen la regla
$$
\chi^-(h^K)=\mathbf1_{\{\eta_x^K>0\}}\le d_x\le
\mathbf1_{\{\eta_x^L\ge 0\}}=\chi^+(h^L)
\tag{ReglaCorte}
$$
en una marca en $x$, donde $d_x$ es su avance. Se usa sólo el valor en el sitio actual y las unidades no se mueven en otras marcas. El mínimo o el máximo de una lista fija de ubicaciones levantadas sigue también (ReglaCorte), pues sólo avanzan un sitio por vez y todas las unidades que empatan en el extremo cumplen la regla.

Fijamos $T=\tau t$ con $0<\tau<1/4$. Abreviamos $c=v'(K/P)$. Para todo $a,\pi>0$ fijos podemos elegir $\tau$ suficientemente pequeña de modo que, con probabilidad al menos $1-\pi$ para récords suficientemente avanzados,
$$
|p(s)-p(0)-cs|\le aP,\qquad 0\le s\le T
\tag{CarrilCorte}
$$
simultáneamente para **todas** las trayectorias que siguen (ReglaCorte), desde cualquier sitio inicial. Además en tiempo $T$ el máximo de esas desviaciones tiene norma de todo orden fijo $O_\tau(P)$.

En efecto, se encierran esas trayectorias entre las que siempre siguen uno u otro extremo de (ReglaCorte) desde el mismo origen. Tras coincidir no pueden cruzarse en sentido indebido porque entonces su avance en la marca está ordenado. La trayectoria inferior en $h^K$ es la frontera entre los destinos cuyos caminos óptimos elegidos se originan antes de $p(0)$ y los que se originan en $p(0)$ o después. Se toma el primer destino de esta segunda clase, con los empates decididos a favor de quedarse en la rama del mismo sitio. Inicialmente es $p(0)$, y la frontera sólo avanza cuando se actualiza allí y se elige la rama anterior. Lo mismo vale para el extremo superior usando $h^L$ y desempate a favor de la rama anterior.

Para cada pendiente $r$ de esos dos directos, controlamos todos los orígenes de óptimos desde la entrada a tiempo cero hacia todos los destinos y tiempos $s\le T$. Usamos la prueba de §5.1 en una losa de duración $T$, con los controles en $r,r\pm\sqrt{H/T}$ en sus celdas diádicas. Se puede tomar $\tau$ diádica. Salvo fallo tan pequeño como se quiera al elegir $\tau$ pequeño, el premio inclinado máximo hacia cada destino desde la recta en las tres pendientes tiene exceso a lo sumo $C H$ sobre su centrado, y en $r$ se dispone del minorante con el mismo error. La cota inferior usa desde cada destino puentes sucesivos de desplazamientos característicos en las celdas completas hasta el último resto, que se recorre verticalmente. La entrada tiene rango corregido $\le C_\pi H$ salvo fallo de probabilidad arbitrariamente pequeña. Comparando los premios del óptimo de desplazamiento $n$ en esas tres pendientes resulta
$$
\sqrt{H/T}\,|n-sv'(r)|\le C_\pi H
$$
por (CU), como en §5.1. En el tiempo fijo $T$ la misma comparación da la cota en norma a cualquier orden por los momentos de 1 y 2 de §5.1 y (Rango). La pérdida si falla el puente para el minorante se paga directamente con el camino vertical. Al pasar del desplazamiento a la frontera se puede perder un sitio por redondeo. Esto da (CarrilCorte) porque $\sqrt{TH}=O(\sqrt\tau P)$ y $T|v'(L/P)-c|=o(P)$. Por el mismo argumento de tiempo fijo, para una máscara traspuesta con pendiente a distancia $O(H/P)$ de $K/P$, los desplazamientos de óptimos en duración $T$ desde el perfil estacionario hacia un sitio dado, medidos a la izquierda, difieren de $cT$ en $O_\tau(P)$ en toda norma fija. La diferencia adicional de velocidades cuesta $O(T H/P)=O(P)$.

### 6.2. Ganancia de un máximo con corte móvil

Sea $p(s)$ una trayectoria adaptada a los datos iniciales de los directos, auxiliares independientes revelados al principio y relojes directos hasta $s$, con $|p(0)|\le 3P$ y regla (ReglaCorte). Usaremos mínimos y máximos de unidades de una lista elegida inicialmente. Fijamos $\lambda\in(0,1/10)$, $m=\lfloor\lambda H\rfloor$, $k=K-m$, $l=L+m$. Hay dos pruebas. La primera usa el directo $h^K$ y la máscara $b^k$, la segunda el directo $h^L$ y la máscara $b^l$. En cada caso se acopla una segunda máscara de la misma masa que el directo, ordenada con la máscara de la prueba y con ambas entradas terminales ancladas en cero. Evolucionan hacia atrás desde $T$ a cero con los mismos relojes que los directos, como en §5.3. Están ocultas al promediar condicionalmente en $\mathcal F_{s-}$. Usamos las letras $h,b,\widehat b$ para el directo, la máscara de prueba y la de su misma masa, respectivamente. Todas las alturas se levantan a la recta con sus torsiones. Definimos
$$
U_s=\max_{p(s)\le j<p(s)+P}(h_j(s)+b_j(s)),\qquad
M_s=\max_{0\le j<P}(h_j(s)+\widehat b_j(s)).
$$
El proceso $M_s$ es constante en toda la trayectoria por trasposición, y $U_s$ es no creciente. Para esto último se puede usar §5.3 con
$$
\beta_s(x)=\left\lfloor(x-p(s))/P\right\rfloor.
$$
Tiene torsión uno y su cambio en una marca en el sitio de la unidad es $-d_x$. La prueba de no crecimiento sólo necesita (ReglaCorte) para los signos de $e,g$ de §1. En la primera lista se tiene exactamente $\sum_{z=1}^m\beta_s(X_z)=U_s-m$, porque $X_z$ pertenece al bloque de índice $\lfloor(U_s-z)/m\rfloor$ contando desde el corte. En la segunda $-\sum_{w=1}^m\beta_s(Y_w)=U_s-m$, por la cuenta con índice $\lceil(w-U_s)/m\rceil$.

Se tiene para todo orden fijo $q$,
$$
\left\|\sup_{0\le s\le T}
\left|U_s-M_s-\sigma m c T/P\right|\right\|_q\le C_{\tau,q}m ,
\qquad \sigma=-1\ \text{en la primera prueba},\quad \sigma=+1\ \text{en la segunda}.
\tag{CentrarCorte}
$$
Por monotonía basta considerarlo en los extremos temporales. A tiempo $T$ la diferencia entre las máscaras en el sitio $j$ difiere de $\sigma m j/P$ en a lo sumo $m$ por orden de los gradientes y anclaje. En todo el intervalo del máximo difiere por tanto de $\sigma m c T/P$ en $O_\tau(m)$ en norma $q$ por §6.1. A tiempo cero basta controlar las máscaras en el sitio cero pues $|p(0)|\le3P$ y sus diferencias siguen siendo ordenadas y de torsión $\sigma m$. En ese sitio su diferencia está entre las diferencias de las dos entradas terminales evaluadas en los orígenes de los dos óptimos hacia cero. Ambas ubicaciones son $cT+O_\tau(P)$ en norma $q$ por §6.1, así que la misma estimación se aplica en ese extremo. Las constantes son uniformes en $\lambda$.

Escribimos $\Delta=\Delta_{i,s}$ por la variación al insertar una marca al tiempo de observación en el sitio $i$. Sea $R_{i,s}=(\Delta U_s)^+$, $N^-_{i,s}=(\Delta U_s)^-$. A continuación usamos la norma $\|v\|_T^2=\mathbb E\int_0^T\sum_i v_{i,s}^2\,ds$ y $u_i(h(s-))$ para la ganancia armónica de la masa del directo. Afirmamos
$$
\left\|\left(\mathbb E[R_{i,s}\mid\mathcal F_{s-}]-u_i(h(s-))\right)_{i,s}\right\|_T
\le C_\tau m.
\tag{RespuestaCorte}
$$
Aplicando (ProyeccionVuelta) al proceso de (CentrarCorte) queda este resultado para $\Delta U_s$ en lugar de $R_{i,s}$, ya que la proyección de $\Delta M_s$ es $u_i(h(s-))$. Para ver el costo de la parte negativa, en un salto temporal en $i$ la pérdida de $U$ es la nueva altura máxima con el signo cambiado más el máximo del perfil directo anterior con la máscara traspuesta por la marca en $i$, usando el corte anterior. Ese último máximo es al menos el de los directos anteriores con la máscara sin trasponer esa marca, también con el corte anterior. Por tanto la pérdida temporal en la realización con la marca domina $N^-_{i,s}$ de la inserción. Además $N^-_{i,s}\le m$, ya que el corte avanza a lo sumo una posición y la copia del sitio retirado difiere de él en $\pm m$. Por inserción de Poisson y (CentrarCorte),
$$
\mathbb E\int_0^T\sum_i (N^-_{i,s})^2 ds
\le m\,\mathbb E(U_0-U_T)\le C_\tau m^2.
$$
Usando Jensen se concluye (RespuestaCorte).

Para un evento $E$ creciente o decreciente en las marcas y de probabilidad $\le\pi$, la prueba de (RaroVuelta) da ahora
$$
\left\|\left(\mathbb E[R_{i,s}\mathbf1_E\mid\mathcal F_{s-}]\right)_{i,s}\right\|_T
\le C_\tau H\left((1+R)\pi^{1/4}+R^{-1}+\lambda\right),\qquad R\ge1 .
\tag{RaroCorte}
$$
En efecto se usa para $U_s$ el centro $T v(r)+\sigma m c T/P$ con $r$ la pendiente del directo. Por (CentrarCorte), (Rango) y el crecimiento del directo a tiempo $T$ el supremo del módulo del error tiene cuarta norma $O_\tau(H)$. El costo de las variaciones negativas ya se estimó en la prueba de (RespuestaCorte).

### 6.3. Una zona prohibida para la trayectoria vista desde el sitio sesgado

Usaremos la probabilidad sobre las historias directas, con tiempo y sitio elegidos conjuntamente según
$$
\mathbb Q_T(F)=\frac{3}{TD_0}
\mathbb E\int_{T/3}^{2T/3}\sum_i
  (u_i^{k_0}(h^{k_0}(s-)))^2\mathbf1_{F(i,s)}\,ds .
$$
Su marginal de directos y sitio al tiempo elegido es $\mathbb Q$ por estacionariedad. Si se añade una selección de clases por azar independiente al comienzo, su ley sigue siendo independiente de los directos y del tiempo y sitio elegidos, pues el peso no usa esa selección.

Primero, (CarrilCorte) se puede exigir con probabilidad $1-\pi_0$ para esta ley, con $a,\pi_0>0$ fijos y $\tau$ suficientemente pequeña. Justificamos el orden de los parámetros para no perder uniformidad en $\tau$. Sea $Z_s$ la martingala de [multilineas.md](multilineas.md) §24.1 para la masa $k_0$, en **todo el período temporal $[0,t]$** de un proceso estacionario. Por §5.1 y el rango de las entradas $\|Z_t\|_4\le C H$, pues al centrar por la media el costo en cuarta norma es a lo sumo el doble del costo con centrado $tv(k_0/P)$. Por las desigualdades de martingalas,
$$
\left\|\int_0^t\sum_i (u_i^{k_0}(h^{k_0}(s-)))^2\,ds\right\|_2\le C H^2 .
\tag{EnergiaCorte}
$$
En detalle la suma de saltos al cuadrado $[Z]_t$ tiene segunda norma $\le C\|Z_t\|_4^2$ por Burkholder–Davis–Gundy y Doob. Su diferencia con el corchete predecible tiene segunda norma al cuadrado igual a la esperanza de la integral de las cuartas potencias de los saltos posibles, acotada por $C\mathbb E[Z]_t$ por (MasaTres).

Para una realización estacionaria en ese horizonte, se aplica la prueba de (CarrilCorte) simultáneamente a los bloques de duración $T=\tau t$ de una partición diádica de $[0,t]$. Con $a$ fijo la probabilidad de que falle en algún bloque se hace arbitrariamente pequeña al elegir $\tau$ pequeña y después avanzar en el récord. En efecto (RangoInterior) en todo $[0,t]$ controla los rangos de las entradas de todos los bloques por la misma constante $C_\pi H$, y la unión sobre los bloques de los demás fallos se paga con las mallas finas de §5.1 tomando $\delta=\tau$, con las dos pendientes adicionales allí indicadas para cada directo. En la comparación de desplazamientos la cota sigue siendo $C_\pi\sqrt\tau P+o(P)$. Por estacionariedad el valor de $\mathbb Q_T$ del fallo de un solo bloque es igual al promedio de los valores de esa probabilidad sobre los bloques trasladados, iniciando en cada uno todas las trayectorias posibles. Al sumar los numeradores se usa (EnergiaCorte) y Cauchy–Schwarz sobre la unión de fallos. El denominador conjunto es $tD_0/3\ge c H^2$. Se prueba así la afirmación, sin un factor $1/\tau$.

Ahora fijamos $\tau$ y una regla de corte como en §6.2. Dados un sitio $i$ y un tiempo $s$ del tercio central, usamos el corte previo a la inserción. Sea $d=\lfloor\delta P\rfloor$. Consideremos las dos condiciones siguientes, usando representantes de $p(s-)$ en la recta respecto de $i$.
$$
\begin{aligned}
F^-(i,s):\ &p(s-)\in[i+1,i+d]\quad\text{o}\quad
p(s-)=i\ \text{y el corte avanza al insertar la marca en }i,\\
F^+(i,s):\ &p(s-)\in[i-d,i-1]\quad\text{o}\quad
p(s-)=i\ \text{y el corte no avanza al insertar la marca en }i .
\end{aligned}
$$
Estas condiciones se leen sólo en la información directa previa y la regla elegida para la marca. Se verifican
$$
\lim_{\delta\downarrow0}\limsup_{\rm récord}
\mathbb Q_T(F^-(I,s))=
\lim_{\delta\downarrow0}\limsup_{\rm récord}
\mathbb Q_T(F^+(I,s))=0 .
\tag{EvitarCorte}
$$
El resultado es uniforme en las reglas de §6.2. Para la primera condición usamos la primera prueba de esa sección. En (ModuloInterior) pedimos el módulo $\lambda H/100$ en los perfiles de la prueba para el tercio central de $[0,T]$. La demostración es la misma con $\delta<\tau/10$ y $\tau$ fija, pues sólo usa la disponibilidad de una losa anterior de longitud entre $\delta t$ y $2\delta t$ en el sentido de cada perfil. Podemos elegir el fallo cubierto por dos eventos de signos opuestos de probabilidad $\le\pi$.

En el éxito del módulo, $F^-$ implica $R_{i,s}=0$. En efecto trasladamos el representante de $i$ de modo que $i\le p(s-)\le i+d$ y el corte nuevo sea estrictamente mayor que $i$. La única copia actualizada en el intervalo nuevo es entonces $i+P$, cuyo valor posmarca es el de $i$ menos $m$ por la torsión de la lista. El sitio $i+d+1$ del intervalo anterior tenía valor mayor, pues sus dos alturas corregidas difieren de las de $i$ en a lo sumo $\lambda H/100$ cada una, la corrección de pendiente cuesta $(d+1)m/P$, y la subida de $i$ es $\le1+|K/P|+\lambda H/100$. Todos los demás competidores nuevos pertenecían al intervalo anterior. En la segunda prueba, $F^+$ deja el corte en $[i-d,i]$ sin movimiento, por lo que la copia actualizada es $i$ y el competidor anterior $i-d-1+P$ usa la torsión $+m$. Esto prueba la misma afirmación para $F^+$.

En consecuencia en la condición correspondiente, la proyección de $R_{i,s}$ se acota por la suma de sus dos proyecciones restringidas a los fallos crecientes y decrecientes. Usamos (RaroCorte) y (RespuestaCorte). Además $\|u^K-u^{k_0}\|+\|u^L-u^{k_0}\|=o(\sqrt{D_0})$ por (NormaContacto). Dividiendo la norma integrada en el tercio central por $\sqrt{TD_0/3}\ge c\sqrt\tau H$ queda
$$
\limsup_{\rm récord}\mathbb Q_T(F^\pm)^{1/2}
\le C_\tau\left((1+R)\pi^{1/4}+R^{-1}+\lambda\right).
$$
Para cada $\tau$ fijo se pueden tomar $R$ grande, $\lambda$ y $\pi$ pequeños y luego $\delta$ pequeño. Esto prueba (EvitarCorte).

### 6.4. Selección de las trayectorias y sitio de coincidencia

Fijemos una tolerancia $\epsilon>0$ pequeña. Por (HuecoPeriodo) elegimos $0<\rho<1/10$ fijo de modo que, salvo probabilidad $\le\epsilon$ en $\mathbb Q_T$ para récords avanzados, al menos uno de los dos tramos de longitud $\lfloor\rho P\rfloor$ a cada lado de $I$ está libre de unidades. El sitio $I$ está excluido de los tramos. Elegimos $\tau$ fija suficientemente pequeña de modo de exigir (CarrilCorte) con $a=\rho/100$ salvo probabilidad $\le\epsilon$ en $\mathbb Q_T$.

El número de unidades en $I$ está ajustado en esa ley. En efecto es a lo sumo $|\eta_I^K|+|\eta_I^L|$. Para cada uno de esos dos perfiles se usa [objetivo.md](objetivo.md) §17.2 (DirectoDos) bajo su propio sesgo y se vuelve al sesgo de $k_0$ por (NormaContacto) y Cauchy–Schwarz, con error $o(1)$ en probabilidad. Podemos excluir la presencia de más de $J$ unidades en $I$ con costo $\le\epsilon$ para un entero fijo $J$ suficientemente grande.

Seleccionamos cada clase del bloque con probabilidad $1/2$ independientemente, con las mismas decisiones para todas las copias periódicas de cada unidad. Elegimos una malla determinista de $O(1/\rho)$ sitios $y$ en $[0,P)$ con separación máxima cíclica menor que $\rho P/20$. Para cada $y$ tomamos las ubicaciones levantadas de las unidades seleccionadas en $[y,y+P)$ al tiempo cero y las seguimos sin volver a reducir módulo $P$. Sus mínimos y máximos en cada tiempo son los cortes de §6.2. Si no hay unidades seleccionadas se puede usar la trayectoria inferior de (ReglaCorte) desde $y$ como convención. Para $d=\lfloor\delta P\rfloor$ con $\delta<\rho/10$, por (EvitarCorte) la probabilidad de que en alguna de las trayectorias de esta lista finita se dé alguna de las dos condiciones $F^\pm$ tiende a cero en el doble límite del teorema.

Consideremos primero una unidad en $[I+1,I+d]$. En los éxitos ya pedidos, el tramo de longitud $\lfloor\rho P\rfloor$ a la izquierda está vacío. Con probabilidad al menos $2^{-J-1}$ en la selección se elige una unidad dada del tramo derecho corto y ninguna de las que estén en $I$. Se elige un $y$ de la malla tal que $y+cs$ quede, módulo $P$, entre $I-3\rho P/4$ e $I-\rho P/4$. Por (CarrilCorte), los representantes de las unidades seleccionadas que se iniciaron en $[y,y+P)$ son exactamente los que a tiempo $s$ están en $[y+cs,y+cs+P)$. En efecto toda discrepancia entre esos dos conjuntos de representantes exigiría una unidad a distancia $\le \rho P/100$ de un extremo de ese último intervalo, en la zona vacía. Elegimos el levantamiento de $I$ que queda justo después de $y+cs$ en el sentido positivo. Entonces el mínimo de los representantes seleccionados está en $[I+1,I+d]$. Esto exige $F^-$. El caso de una unidad en $[I-d,I-1]$ se trata con un $y+cs$ entre $I+\rho P/4$ e $I+3\rho P/4$ módulo $P$, y el máximo de los representantes seleccionados en el intervalo que termina en ese corte módulo $P$, dando $F^+$. La elección según $I,s$ sólo se usó para detectar una de las condiciones de la unión finita.

Al dividir por $2^{-J-1}$ la probabilidad de la unión en la ley con selección, se concluye que en el doble límite la presencia de unidades en cualquiera de los dos tramos cortos, sin incluir $I$, cuesta a lo sumo $3\epsilon$. En particular, como $\epsilon$ es arbitrario,
$$
\lim_{\delta\downarrow0}\limsup_{\rm récord}
\mathbb Q\left\{\sum_{1\le |j-I|\le\lfloor\delta P\rfloor}
(\eta_j^L-\eta_j^K)>0\right\}=0.
$$

Para tratar $I$ mismo, elegimos ahora $\rho$ de modo que **ambos** tramos de longitud $\lfloor\rho P\rfloor$ estén vacíos salvo probabilidad $\le\epsilon$, por lo recién probado. Se repite la elección de $J,\tau$ y la malla. Si hay entre una y $J$ unidades en $I$, con probabilidad al menos $2^{-J}$ se selecciona exactamente una de las presentes allí. El mínimo desde un corte situado en el hueco izquierdo y el máximo desde un corte situado en el derecho representan esa misma unidad en $I$. Al ser la única elegida en el sitio, los dos cortes siguen su avance en la marca de prueba. Si la unidad avanza se cumple $F^-$ para el mínimo, y si no avanza se cumple $F^+$ para el máximo. Se concluye nuevamente por (EvitarCorte), dividiendo el costo de la unión finita por $2^{-J}$ y dejando $\epsilon$ tender a cero. Esto completa (HuecoBilateral).

**Alcance.** El resultado sigue siendo una consecuencia necesaria del fallo bajo un sesgo por $u_i^2$. La ausencia de unidades incluye el sitio elegido. No se ha obtenido una contradicción con los momentos de las discrepancias en el equilibrio ordinario.

## 7. Control directo de los recorridos espaciales

Este apartado usa la integración diádica de [rival_movil.md](rival_movil.md) §§2–3. Mejora la cuenta de §3 en otra dirección. Ya no se requiere un segundo perfil directo para observar el cambio de marcador, y se controla la distancia en el ciclo sin tener que estimar cuántas clases hay en cada arco.

Usamos las escalas y las leyes ordinarias de [rival_movil.md](rival_movil.md) §1, tanto las de récord como las de una potencia de partida bajo (CU). El período es $P\asymp\sqrt{tH}$, la masa central entera es $K$, la pendiente $r=K/P$, $c=v'(r)$. El directo tiene masa $K$ y la máscara independiente masa $K+\sigma m$, donde $1\le m\le H$ es entero y $\sigma=\pm1$. Como en [marcadores.md](marcadores.md) §6, $Z_z$ es el primer representante que alcanza el nivel $z$ desde la derecha si $\sigma=-1$ o desde la izquierda si $\sigma=+1$. Escribimos $Z'_z$ para la posición al insertar una marca directa en $i$, manteniendo la máscara. Cuando cambia el representante nuevo tiene residuo $i$. Sea
$$
d_{i,z}=-\sigma(Z'_z-Z_z)\ge0,
\quad
A_i=\mathbb E_b\sum_{z=1}^m d_{i,z}/P,\qquad
B_i=\mathbb E_b\sum_{z=1}^m \operatorname{dist}(d_{i,z}/P,\mathbb Z).
$$
Los desplazamientos se calculan sin reducir módulo $P$, con el mismo levantamiento del nivel antes y después. Se tiene
$$
\boxed{\displaystyle
\|A-u^K\|^2+\|B\|^2\le C m^2/t.}
\tag{DistanciaVuelta}
$$
Por tanto para $0<\epsilon<1$,
$$
\left\|\left(\mathbb E_b\sum_{z=1}^m
(d_{i,z}/P)\mathbf1_{\{d_{i,z}\le (1-\epsilon)P\}}\right)_i\right\|^2
\le C\epsilon^{-2}m^2/t.
$$
En el récord con $D_K\ge c_0 H^2/t$ y $\log P\ll m\ll H$, los recorridos del intervalo $((1-\epsilon)P,P)$ por sí solos aproximan $u^K$ con error $o(\sqrt{D_K})$ en norma dos para cada $\epsilon$ fijo. En efecto los recorridos de al menos $P$ se retiran por la prueba de (Fracciones) aplicada al desplazamiento en sitios, usando $d_{i,z}/P\le1+f(\eta_i^K)/m$. No se deduce una cota mejorada de $D_K$.

### 7.1. Regularidad temporal de los representantes

Usamos $T=\kappa t$ y el experimento de [rival_movil.md](rival_movil.md) §3 en $[0,3T]$. Los perfiles están anclados al comienzo en su orientación respectiva. Corremos junto a la máscara de prueba una máscara $\widehat b$ de masa $K$ con los mismos relojes, ordenadas al tiempo terminal. Tomamos $M=\max_j(h_j(s)+\widehat b_j(s))$, independiente del corte $s$. Definimos $Z_z(s)$ con las alturas absolutas del directo y la máscara de prueba. Por (RamaNivel) en una marca temporal cada $Z_z(s)$ avanza cero o un sitio, y el avance sólo puede ocurrir al sonar el sitio de llegada. A diferencia de la inserción en un corte fijo, esta regla de movimiento temporal no depende del lado de la búsqueda.

Para $T\le s<s+w\le2T$ con $w=w_j=T2^{-j}\ge H^{9/10}$, se cumple
$$
\left\|\max_{1\le z\le m}|Z_z(s+w)-Z_z(s)-cw|\right\|_2
\le C P\,2^{-7j/12}.
\tag{TrayectoriaVuelta}
$$
En efecto, desde el sitio $Z_z(s)$ se sigue un óptimo hacia la máscara. Su destino al tiempo $s+w$ alcanza el nivel en la suma de los perfiles allí, porque el directo puede usar ese tramo. Desde el sitio $Z_z(s+w)$ se sigue hacia atrás un óptimo directo, que de modo análogo alcanza el nivel en $s$. Para la búsqueda desde la derecha el primer camino da una cota inferior para $Z_z(s+w)-Z_z(s)$ y el segundo una superior. Para la búsqueda desde la izquierda se invierten las dos comparaciones. Se aplica (SecanteMovil) de la nota citada a los dos experimentos de duración $T$, con máscara a $s+T$ y entrada directa a $s+w-T$. El cambio de velocidad en el primero cuesta $O(wm/P)\le C P2^{-j}$ por (CU). Se incluyen todos los sitios y niveles en la misma comparación, sin pagar $m$ en la probabilidad. Para $1\le w_j<H^{9/10}$ basta la cota de norma dos $C(w_j+\log(2P))$ por la cadena más rápida en las $P$ posiciones posibles. También vale en cada celda fija de longitud entre uno y dos para el desplazamiento total de los representantes.

### 7.2. Proyección de la posición y de sus modos de Fourier

Consideramos en el tercio central los procesos
$$
V_s=-\frac{\sigma}{P}\sum_{z=1}^m Z_z(s)-M-\frac{\sigma m c(3T-s)}{P},
\qquad
F_s^q=\sum_{z=1}^m \exp\{2\pi {\rm i}q(Z_z(s)-cs)/P\},\quad q\ge1
$$
con $q$ entero. Se tiene $\|V_{2T}\|_2\le C m$. En efecto la cuenta de bloques de §6.2 en el corte espacial cero da
$$
\left|-\frac{\sigma}P\sum_z Z_z(s)
 -\max_{0\le j<P}(h_j(s)+b_j(s))\right|\le 2m .
$$
En el sitio cero a tiempo $2T$ la diferencia $b_0-\widehat b_0$ difiere de $\sigma m c T/P$ en $O(m)$ en segunda norma. Se comparan las entradas terminales en los dos orígenes de los óptimos en la máscara como en (CentrarCorte), usando (SecanteMovil) con $j=0$ y el ajuste de velocidad $O(m/P)$. En todos los sitios de $[0,P)$ el costo adicional simultáneo es a lo sumo $m$ por orden. Esto prueba la cota de $V_{2T}$. Para $F^q$ basta $|F_s^q|\le m$.

Sea $\mathcal P W$ el vector con entradas $\mathbb E[\Delta_{i,s}W_s\mid\mathcal F_{s-}]$ y $\|\cdot\|_*$ la norma de probabilidad por tiempo integrado en $[T,2T]$ y conteo en los sitios. Las máscaras terminales no se revelan. Para variables complejas se puede operar con sus dos componentes reales. Probaremos
$$
\|\mathcal P V\|_*\le C m,\qquad
\|\mathcal P F^q\|_*\le C m(q^{6/7}+q H^{-1/20}).
\tag{ModosVuelta}
$$
Repetimos la prueba de (ProyeccionMovil) usando una martingala $N$ de prueba y las celdas diádicas hasta $w_J\in[1,2)$. El último paso hasta el instante exacto se detalla abajo. Para $V$ las cotas de las diferencias en las celdas son $C m2^{-7j/12}$ y $C m(w_j+\log(2P))/P$ en los dos rangos de §7.1. En la suma de diferencias de la prueba citada se multiplican por $2^{(j-1)/2}\|N_{2T}\|_2$. Para $F^q$ se usa $C m\min(1,q2^{-7j/12})$ en el primer rango y $C m q(w_j+\log(2P))/P$ en el segundo. Las sumas se controlan por
$$
\sum_{j\ge1}2^{j/2}\min(1,q2^{-7j/12})\le C q^{6/7},
\qquad
\frac{\sqrt t}{P}\left(H^{9/20}+\log(2P)\right)\le C H^{-1/20}.
$$
La primera se corta en $2^j\asymp q^{12/7}$ y la segunda usa $P\asymp\sqrt{tH}$, $t\le H^3$.

Para completar el paso al instante exacto, sea $W=V$ o $W=F^q$. Como en §5.2 se usa la inserción de Poisson con $W_s$ posterior al salto y se integra por partes trayectoria a trayectoria. En cada celda final $(a,b]$ la diferencia entre el producto de prueba exacto en esperanza y $\mathbb E[W_b(N_b-N_a)]$ es
$$
-\mathbb E\int_{(a,b]}(N_{s-}-N_a)\,dW_s .
$$
Los dos procesos tienen variación total finita a período fijo. La segunda norma de la variación de $W$ en una celda final es a lo sumo $C m q\log(2P)/P$, tomando $q=1$ para $V$. Se usa que los $Z_z$ no retroceden y la última cota de §7.1, además de la variación de la fase determinista. Por Doob en cada celda y Cauchy–Schwarz al sumarlas, el módulo del error total es a lo sumo
$$
C m q\frac{\sqrt t\log(2P)}{P}\,\|N_{2T}\|_2.
$$
Así no se paga el número de sitios al estimar las celdas finales. Por dualidad en la norma integrada se concluye (ModosVuelta).

### 7.3. Regreso a las posiciones espaciales

Por inserción a tiempo $s$, con la máscara calculada en $(s,3T]$, $\mathcal P V$ vale $A-u^K$ en el directo al tiempo $s-$, pues el promedio sobre las máscaras se puede hacer en gradientes. En particular los cambios de ancla entera sólo permutan los niveles, con traslaciones por períodos. Para $F^q$, se multiplica la componente $i$ de la proyección por $\exp\{-2\pi {\rm i} q(i-cs)/P\}$ y se toma la parte real. El resultado es
$$
B_i^q=\mathbb E_b\sum_{z=1}^m (1-\cos(2\pi q d_{i,z}/P)).
$$
En efecto todo cambio de representante termina en el sitio $i$ módulo $P$. Por estacionariedad y (ModosVuelta),
$$
\|A-u^K\|\le C m/\sqrt t,\qquad
\|B^q\|\le C m(q^{6/7}+q H^{-1/20})/\sqrt t.
$$
Usamos la serie absolutamente convergente
$$
\operatorname{dist}(x,\mathbb Z)=\frac{2}{\pi^2}
 \sum_{q\ge1\ {\rm impar}}\frac{1-\cos(2\pi qx)}{q^2},
$$
obtenida integrando los coeficientes en los dos tramos lineales. Hasta $q\le H^4$ la desigualdad triangular cuesta $C m/\sqrt t$, pues $H^{-1/20}\log(2H)$ está acotado. En la cola se usa $0\le B_i^q\le2m$, a costo $C\sqrt P\,m H^{-4}\le C m/\sqrt t$. Esto demuestra (DistanciaVuelta).
