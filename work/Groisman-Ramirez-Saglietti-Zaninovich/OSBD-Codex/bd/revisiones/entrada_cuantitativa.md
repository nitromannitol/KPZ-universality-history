# Una entrada en una losa finita de BD bilateral

2026-12-15 04:42:00 -0300, Santiago. **Propuesta para revisión adversarial.** La primera etapa requiere (H), ahora disponible por [127 v1 §§1–4](../avances/127_tasa.md). No uso la identificación cualitativa de BD ni una tasa de convergencia del núcleo. La aproximación se hace con la losa de BD todavía discreta y en una dirección determinista. En los §§1–6 se compara la ley de las visitas en variación total sólo después de suavizar los incrementos internos.

**Guía de resultados, 05:04 −03.** (E3) da una potencia para el equilibrio reanclado y el flujo bajo entrada browniana. (E9) compara masas de dos barreras con una potencia, sin límite de cardinalidad de las listas. (E19) y (E26) son acoplamientos en una ventana para entrada compacta y para recta o equilibrio. La adenda §13 usa directamente (E9). Prueba cotas de potencia para máximos y vectores de tamaño fijo en equilibrio, y da en (E31) un acoplamiento de los perfiles inicial y final en una ventana, conservando el nivel temporal.

El diseño procede de [finito_entrada](../../avances/auditoria_kpz/alternativas/finito_entrada.md) §§1–4 y [finito_visitas](../../avances/auditoria_kpz/alternativas/finito_visitas.md) §§1–4 del programa de densidad fija, SHA-256 inicial `1c10fb64b78c` y `51eec9270283` respectivamente. Rehago aquí los pasos necesarios, incluida la independencia adaptativa. Cambian el costo de encerrar trayectorias, la acción en presencia de retornos y el argumento de sustitución por equilibrio. La potencia obtenida en la aproximación de equilibrio se gasta **una sola vez** en cada prueba de precisión fija.

## 1. Hipótesis y convenciones

Tomo BD clásico en $\mathbb Z$ con relojes de Poisson independientes de tasa uno. Al sonar $i$ se reemplaza $h_i$ por $\max(h_i+1,h_{i-1},h_{i+1})$. En $H_{a,b}(i,j)$ la lista va de $i$ a $j$ en $(a,b]$, con cobro de uno al quedarse usando la marca en la propia fila, de cero al cambiar a la vecina cuando ésta suena, y esperas libres. Puede retornar. El valor sin acceso es $-\infty$. Véase [001 v2 §1](../avances/001_insercion.md).

En cada compacto interior de precios se trabaja uniformemente, con un compacto interior algo mayor para cambios de precio. Entra el equilibrio minimizante a precio $r$ con gradiente medio $\mathbb E(h_{i-1}-h_i)=r$, estacionario en incrementos de espacio y tiempo, independiente de los relojes posteriores al corte inicial, y $\mathbb E(h_i(S)-h_i(0))=Sv(r)$. De [007 v2 §1](../avances/007_equilibrio.md), [085 v1 §§4–6](../avances/085_exterior.md) con [086 v1 §13](../avances/086_activacion.md), uso además (559), que acota en cada norma $p$ el máximo de incrementos espaciales centrados a distancia a lo sumo $n$ de un ancla fija por $C_p\sqrt n$.

**(H).** A toda fecha determinista, el perfil linealmente interpolado
$$
 Z_n(i/n)=\frac{h_i-h_0+ri}{\sqrt n}
$$
se puede acoplar a un browniano bilateral estándar $\mathcal W$ de modo que
$$
 \mathbb E\|Z_n-\sqrt{\chi(r)}\,\mathcal W\|_{[-1,1]}
       \le C n^{-\kappa},\qquad n\ge1,
$$
con $\kappa>0$ común al compacto. Aquí y abajo la norma de funciones es uniforme. La candidata [(B41), §16](curvatura_browniana.md), SHA-256 inicial `023d8d4aa110`, implica (H) tomando cualquier $\kappa<d/7$ de esa nota. No se necesita un acoplamiento simultáneo en $n$ ni entre pendientes.

Por [106 v1 §3](../avances/106_compresibilidad.md) (775)–(776), [108 v1 §§1,5](../avances/108_curvatura.md) (782) y [109 v1 §§2,6](../avances/109_exponentes.md) (793), (795), (801), son positivas y acotadas por ambas caras $\chi,v''$, Hölder de exponentes $\eta,\gamma\in(0,1]$. Ponemos
$$
 c=v'(r),\quad \sigma^3=\tfrac12v''(r)\chi(r)^2,\qquad
 \tau=2\sigma^2/\chi(r),\quad \tau^2=2\sigma v''(r),\qquad
 D_S=\sigma S^{1/3},\quad L_S=\tau S^{2/3}.
$$
Las escalas $B,R$ de [091 v1 §§1–4](../avances/091_tramos.md) son comparables con $D_S,L_S$ uniformemente. Las velocidades están en un compacto de $(-1,1)$.

Para $S\ge1,\theta\in[0,1)$ deterministas sea
$$
 \Delta=L_S^{-1},\quad i(x)=\lfloor\theta+L_Sx\rfloor,\quad
 j(y)=\lfloor\theta+cS+L_Sy\rfloor,\quad
 P(x;y)=\frac{H_{0,S}(i(x),j(y))+r(j(y)-i(x))-Sv(r)}{D_S}.
 \tag{E1}
$$
Admitimos un corrimiento entero común de filas y temporal real determinista. La segunda opción para $P$ será la referencia $R(x;y)=\mathcal L(x,0;y,1)$, sección del paisaje dirigido, independiente de BD. Sus propiedades (827)–(831) están en [113 v1 §§1–2,4–5](../avances/113_referencia.md).

Escribimos $Ph(y)=\sup_x(h(x)+P(x;y))$, $X_h=Ph-h$, $X=X_\beta$, $Y=P\beta$, con $\beta$ browniano bilateral anclado en cero, varianza dos por unidad, independiente del núcleo. Para (E1) se respeta cada celda semiabierta de la fila de origen al tomar el supremo. En perfiles continuos se obtiene el mismo valor en el cierre. Un compacto de destinos tiene un número finito de filas y cada fila sólo puede ver casi seguramente un conjunto finito de orígenes por los conos de [001]. La espera vertical es posible. Los perfiles escalonados en un compacto usan una partición finita determinista, lo que también da medibilidad en norma uniforme.

Usaremos $l\to\infty$ auxiliar. La notación $\simeq$ entre números significa que para todo $m>0$ la diferencia se acota en módulo por $C_m l^{-m}$ si $l\ge l_m$ y $S\ge l^{a_m}$, con $a_m$ finito. Llamo rápido al error así acotado. En $R$ no se pide la condición sobre $S$. Se admiten ventanas, cantidades de datos y costos de tests acotados por una potencia fija de $l$ con $a_m,C_m,l_m$ dependientes de tales potencias. Se pueden sumar errores en cantidad polinómica, elevarlos a potencia positiva fija o pagar potencias de $l$. No se pueden pagar potencias arbitrarias de $S$ contra errores sólo rápidos en $l$.


## 2. Corriente y confinamiento sin (H)

En toda ventana $I=[y_*,y_*+1]$ y para $p\ge1$,
$$
 \Big\|\sup_{y\in I}|X_h(y)|\Big\|_p+\|D_*(I)\|_p\le C_p. \tag{E2}
$$
Para (E1), $D_*$ es el supremo del diámetro transversal de todos los caminos con oferta, incluida la entrada, a distancia a lo sumo uno del supremo en algún $y\in I$. La coordenada de una fila $k$ a tiempo $t$ es $(k-\theta-ct)/L_S$, contando ambas caras de cada salto. Para $R$ se considera sólo el supremo de $|x-y|$ entre las ofertas análogas. Se permite $h=\beta+g$ con $g$ determinista de Lipschitz dos. En (E1) también se admite la altura inicial de equilibrio de otro precio interior $r'$ centrada a ese precio en las filas $i(x)$ y dividida por $D_S$, con deriva adicional de oscilación entre $x,y$ a lo sumo $2(|x-y|+2\Delta)$.

En lo que sigue $V\ge1$ puede aumentar y tiene todas las normas fijas acotadas uniformemente. Por (655) con extremo final en $I$, todo camino de diámetro $D$ tiene puntuación corregida en unidades de (E1) a lo sumo $V-kD$, con $k>0$. Para la deriva hace falta un segundo descuento. Cambiemos el precio a
$$
 z=r\pm J D_S/L_S
$$
con $J$ arbitrario fijo y $S$ bastante grande. En la aplicación de (655) al nuevo precio se traslada el eje para anclar su extremo final en la misma ventana física. La escala de esa ventana sigue acotada. La diferencia entre las puntuaciones, de $r$ menos $z$ y dividida por $D_S$, vale
$$
 -(z-r)(j-i-cS)/D_S+S(v(z)-v(r)-c(z-r))/D_S.
$$
El segundo término es $O_J(1)$ por (782). Se toman ambos signos y se elige el favorable según el desplazamiento. Promediando este techo con el anterior obtenemos
$$
          V_J-\tfrac k2D-\tfrac J2|x-y|.
$$
La corrección de las celdas es $O_J(\Delta)$. En el tramo acotado restante de $S$ se reabsorbe el descuento en el máximo de longitudes de listas hacia las filas finales, con cola exponencial por [001].

El incremento de entrada suma a lo sumo $2(|x-y|+2\Delta)+V(1+D)^{3/4}$ por las cotas de máximos brownianos o (559) en anillos diádicos. Con $J>8$ se obtiene $V-kD/4$. Para el piso se usa la parte de conexión libre de (655) hacia **cada** fila de la ventana. La conexión tiene puntuación $\ge -V$ y diámetro $\le CV$, por la propia desigualdad para $-U$ sumada con el techo universal para $U$. Cualquier representante de su fila de origen da la cota requerida tras cambiar $V$. Esto da simultáneamente las dos afirmaciones de (E2), sin exigir el acceso de un origen prescrito. Para $R$, (831) con ambas anclas en $y_*$ y el piso de $x=y$ dan la misma conclusión.

**Localización conjunta en una lista.** En BD y a entrada browniana limitamos para cada centro $y$ tanto los orígenes como las trayectorias completas al intervalo transversal $[y-D,y+D]$, $D\ge1$. Damos corriente cero sin candidato y truncamos a $\pm D$ en otro caso. Basta $D$ mayor que una constante para cubrir los redondeos, por debajo se puede dar cero y agrandar constantes. El resultado $\widehat X(y)$ se obtiene de los incrementos brownianos en el intervalo y los relojes en el recinto. La exigencia se comprueba en la lista misma y en sus esperas. Los retornos no exigen mirar fuera para decidir la admisibilidad. La igualdad con $X(y)$ falla con probabilidad $\le C_jD^{-j}$ para cada $j$ por (E2), aproximando los supremos cuando no se realizan. Los campos de relojes de grupos separados más de $2D$ son conjuntamente independientes. La misma construcción, con recorte sólo de orígenes, sirve para ambas leyes y las entradas de (E2) si se renuncia a la independencia entre grupos. Para $R$ y $\beta$ se usa (830) para la localización con independencia, en un acoplamiento único para toda lista determinista fijada de antemano. Sus auxiliares en conjunto son independientes de la entrada.


## 3. Entrada y salida a distancia de potencia bajo (H)

Escribimos $g_u=\beta+2u\,\mathrm{id}$, $|u|\le1$. Para $I$ intervalo compacto de longitud $L\ge1$, $y_0\in I$, escribimos $f^\circ=f-f(y_0)$ y $W_1^I$ con costo uniforme en $I$. Vale para algún $\omega>0$
$$
 \left|\mathbb E X_{g_u}(y_0)-u^2\right|
 +\frac{W_1^I\big(\operatorname{Ley}((Pg_u)^\circ),\operatorname{Ley}(g_u^\circ)\big)}{1+L}
       \le C S^{-\omega}.
 \tag{E3}
$$
En $R$ el lado izquierdo es cero por (829) e invariancia espacial. En BD la uniformidad en $u,y_0,I,\theta$ está fuera de la esperanza. Podemos trasladar el ancla a cero. En (E1) ello cambia la fase a $\{\theta+L_S y_0\}$ y traslada ambas filas por el mismo entero. Las leyes reancladas de las entradas se conservan con el correspondiente cambio de fase.

Para $S$ grande cambiamos el precio de equilibrio a $r'=r-2uD_S/L_S$. Definimos
$$
 B_{r'}(x)=(h_{i(x)}(0)-h_{i(0)}(0)+r(i(x)-i(0)))/D_S.
$$
Se acopla en $[-K,K]$, $K\ge1$, a $g_u$ con error medio en supremo a lo sumo
$$
 C\left[\sqrt K n^{-\kappa}+\sqrt K S^{-\eta/3}+(1+K)\Delta^{1/4}\right],
 \qquad n=\lceil(K+1)L_S\rceil .
 \tag{E4}
$$
En efecto, aplicar (H) en las abscisas $(i(x)-i(0))/n$ y multiplicar por $\sqrt n/D_S\le C\sqrt K$ deja un browniano de varianza $\tau\chi(r')/\sigma^2=2\chi(r')/\chi(r)$, más deriva $2u$, ambos leídos en $(i(x)-i(0))\Delta$. Cambiar el coeficiente usando el mismo browniano cuesta el segundo término por (776). Reemplazar por las abscisas reales cuesta el tercero por la seminorma browniana de exponente $1/4$ en intervalos de longitud tres, sumada sobre los centros enteros. Esa seminorma tiene primer momento por encadenamiento con octavos momentos. Se extiende el acoplamiento a las rectas por distribuciones condicionales y se muestrea la losa de relojes independientemente.

Sea $\omega_0=\min(2\kappa/3,\eta/3,1/6,\gamma/3)$ y $A=S^{\omega_0/2}$. Aplicar (E4) con $K=L+A$ cuesta $C(1+L)S^{-\omega_0/2}$. En cada unidad de $I$ donde ambas entradas dan el mismo resultado que restringiendo los supremos a $[-K,K]$, la diferencia entre las salidas es a lo sumo el supremo de la diferencia de entradas allí. El fallo en esa unidad cuesta probabilidad $\le C_p A^{-p}$ por (E2). Aun en el fallo, la diferencia de salidas se controla por el mismo supremo más las dos corrientes en la unidad. Sumando **sólo** los términos de corrientes sobre los fallos y usando Cauchy–Schwarz se paga $C_p(1+L)A^{-p/2}$. Podemos comparar así salidas completas y reancladas, y en la comparación de medias en el ancla basta $L=1$.

En equilibrio los incrementos de $PB_{r'}$ tienen la ley de los de $B_{r'}$ con fase $\{\theta+cS\}$. Aplicando otra vez (E4) y usando que en el ancla
$$
 \mathbb E PB_{r'}(0)
 =\frac{S(v(r')-v(r))-(r'-r)(j(0)-i(0))}{D_S}
 =u^2+O(S^{-\gamma/3}+S^{-2/3}),
$$
obtenemos (E3) con $\omega=\omega_0/2$. Para la última igualdad se usó el resto Hölder de (782), el error de redondeo de menos de una fila y $2\sigma v''=\tau^2$. Para $S$ acotado basta (E2).

**Tres consecuencias.**

1. La ley de los incrementos de $Y$ en ventanas polinómicas se puede sustituir por la de los incrementos de $\beta$ con error rápido frente a todo test acotado Lipschitz de costos polinómicos. También se lo puede multiplicar por un polinomio de grado fijo de incrementos de la misma ventana con costos polinómicos, sustituyendo ambos factores. En efecto los supremos reanclados tienen normas $p$ de costo $\le C_p(1+L)^2$ por (E2) y los incrementos brownianos. Se truncan a una potencia estrictamente mayor del crecimiento en $l$, se usan momentos arbitrariamente altos para los restos y (E3) para el test truncado.
2. Si $a\le1,b>0$ son de inversas a lo sumo polinómicas y $b/\sqrt a$ crece al menos como una potencia positiva de $l$, el máximo de $|Y(x)-Y(x')|$ para $|x-x'|\le a$ en la ventana es $\le b$ salvo probabilidad rápida. Basta el test que interpola linealmente entre $b/2$ y $b$ sobre ese máximo, y reflexión browniana en un cubrimiento de paso $a$. Se incluyen límites laterales tomando distancias algo mayores.
3. En BD, para $|x-x'|\le\Delta$ tenemos $\|X(x)-X(x')\|_p\simeq0$ para todo $p$ fijo, sobre la misma muestra. Aplicar 2 a distancias $l^{-2m-2}\ge\Delta$ y umbral $l^{-m}$ para $m$ arbitrario, y pagar el fallo por (E2) a orden $2p$. La ley conjunta de $X$ y los incrementos de $\beta$ es invariante por traslaciones en $\Delta\mathbb Z$. Los momentos mixtos de grado fijo de corrientes y de incrementos de entrada de longitudes polinómicas cambian sólo en un error rápido ante cualquier traslación común. Para la diferencia de hasta una fila se usa la cota recién probada, el momento browniano $O_p(\sqrt\Delta)$ de cada extremo trasladado, y Hölder.


## 4. Cálculo formal de los saltos y los dos huecos

Toda longitud grande en esta sección y la siguiente pertenece a $[l^a,l^b]$ para exponentes fijos $0<a<b$. En series formales $\simeq$ se entiende coeficiente por coeficiente a grado fijo. Los costos por coeficiente son polinómicos por (E2), así que se puede multiplicar y dividir por series de término constante uno. El argumento extiende el cálculo de [114 v1 §§1–2](../avances/114_corrientes.md) manteniendo todos los tiempos finitos.

Escribiendo $\beta_{a,b}=\beta(b)-\beta(a)$ y tomando $L$ grande, definimos
$$
 T_{x,L}(p,q)=e^{p\beta_{x-L,x}+q\beta_{x,x+L}-L(p^2+q^2)},\qquad
 H_L(p,q;z)=\mathbb E[T_{0,L}(p,q)e^{zX(0)}],\qquad
 J_L(p,q)=H_L(p,q;p-q).
$$
Vale $H_L(p,q;0)=1$. Podemos mover el centro por §3.3 y reemplazar $L$ por $L/8$ con error rápido en cada coeficiente. Basta recortar corriente y orígenes a radio $L/8$, sin limitar los relojes. Las inclinaciones normalizadas exteriores tienen media uno con los datos restantes fijos. Se restituye la corriente por (E2) y Hölder.

Afirmo
$$
 \partial_zH_L(u,u;0)\simeq u^2,\qquad
 J_L(p,q)\simeq \exp((p^3-q^3)/3).
 \tag{E5}
$$
Para lo primero tomamos $u$ real de módulo a lo sumo uno. El factor $T_{0,L}(u,u)$ agrega deriva $2u$ en $[-L,L]$ y cero fuera, manteniendo el ancla. Esto sale de las densidades de los dos incrementos extremos y la independencia de los puentes.
 La entrada con esa deriva y la de deriva global coinciden en el radio $L$ al usar el mismo browniano. Por (E2) y (E3),
$m_L(u)=\mathbb E[T_{0,L}(u,u)X(0)]\simeq u^2$ uniformemente. A $L$ fijo se puede derivar a todo orden por los momentos gaussianos y Hölder. La derivada de la densidad dividida por ella es, a orden fijo, un polinomio en $L$ y $\beta_{-L,L}-4Lu$, variable de ley normal centrada de varianza $4L$ en la ley inclinada. En ésta $X(0)$ tiene las normas de (E2). Así $\sup_{[-1,1]}|m_L^{(j)}|$ crece a lo sumo polinómicamente para cada $j$. Para recuperar la derivada $j$ en cero usamos diferencias progresivas de paso $l^{-B}$ divididas por $l^{-jB}$. El error se acota por $C_j l^{-B}\sup|m_L^{(j+1)}|$ integrando la derivada en el cubo correspondiente. A cada precisión se elige primero $B$ grande y después se absorbe $l^{jB}$ en el error rápido de valores. Esto da la primera identidad formal.

Para $k=1,2$ inclinamos los incrementos de **salida** en $k$ intervalos consecutivos de largo $8L$, con parámetros $p_1,\ldots,p_k$ y normalización browniana. Su media formal es $\simeq1$ por §3.1. Con $p_0=p_{k+1}=0$, la diferencia respecto de la inclinación de entrada es el factor
$\prod_{i=0}^k e^{(p_i-p_{i+1})X(x_i)}$
en las fronteras $x_0,\ldots,x_k$. Localizamos a radio $L$ las corrientes de esas fronteras. Cada frontera usa sólo su auxiliar y los incrementos de la entrada a distancia $\le L$, con independencia entre grupos.
 Las inclinaciones normalizadas entre esos intervalos se integran a uno. Restituimos por (E2), con error rápido desde el recorte conjunto hasta cada factor por separado. Queda
$\prod_{i=0}^k J_L(p_i,p_{i+1})\simeq1$.
Tomando $D_L(p)=J_L(p,0)$, los casos de uno y dos intervalos dan $J_L(p,q)\simeq D_L(p)/D_L(q)$. La derivada formal en $p$ seguida de $p=q=u$ es $\partial_z H_L(u,u;0)$ porque $H_L(p,q;0)=1$. Por tanto $(\log D_L)'(u)\simeq u^2$. Integrar término a término y usar $D_L(0)=1$ da (E5).

Sea ahora $\mathcal Y$ una lista de puntos ordenados distintos en $[a,b]$ con los dos extremos, admitiendo un solo punto si $a=b$. Su longitud y $b-a$ se acotan por potencias de $l$. Sean
$$
 U=Y(a)-\beta(a-L),\quad V=\beta(b+L)-Y(b),\quad
 W=(Y(y)-Y(a))_{y\in\mathcal Y}
$$
y $W_0$ con $\beta$ en lugar de $Y$. Para un test $\phi$ de módulo y constante Lipschitz polinómicos en norma uniforme se tiene
$$
 \mathbb E[e^{uU+wV}\phi(W)]
       \simeq e^{L(u^2+w^2)+(u^3-w^3)/3}\mathbb E\phi(W_0).
 \tag{E6}
$$
Inclinamos los incrementos de salida en $[a-L,a]$ y $[b,b+L]$ con parámetros $u,w$. Contra $\phi(W)$ la media normalizada es $\simeq\mathbb E\phi(W_0)$ por §3.1 e independencia browniana. El integrando es
$$
 e^{uU+wV-L(u^2+w^2)}\phi(W)\,
 e^{-uX(a-L)+wX(b+L)} .
$$
En la lista ampliada con los dos centros exteriores localizamos simultáneamente a radio $L/8$. Separamos los incrementos de entrada de cada hueco en las dos partes vecinas a sus extremos, de largo $L/8$, y la parte sobrante. La inclinación normalizada de cada parte sobrante se integra a uno. Los dos grupos exteriores y el central son independientes con sus incrementos locales. En cada factor se pueden volver a completar las inclinaciones hasta longitud $L$ con incrementos frescos independientes, pues las corrientes ahora usan sólo las partes locales. Al restituir la ley original en cada factor, los exteriores dan $J_L(0,u)J_L(w,0)$ y el central la media de $e^{uU+wV-L(u^2+w^2)}\phi(W)$. Los errores son rápidos por unión en la lista, (E2) y Hölder, tanto antes como después de separar. Despejar con (E5) da (E6). La lista unitaria usa un único grupo central aun si los dos huecos comparten un extremo.


## 5. Ley de una visita

Sea $Q$ grande, $L=\sqrt Q$, $D=L/8$. Tomemos $\widehat Y=\beta+\widehat X$ para la localización conjunta de §2 en cualquier lista que contenga $\mathcal Y$. Sean $\widehat W$ definido con $\widehat Y$ y $\Gamma(v)=(v_{i+1}-v_i)_{1\le i<|\mathcal Y|}$. Sean $N_\epsilon$ uniformes independientes en $[-\epsilon,\epsilon]$ en cada componente, independientes de todo lo demás, con $\epsilon^{-1}$ a lo sumo polinómico en $l$. El vector es vacío si $a=b$. La distancia en variación total, definida mediante tests borelianos de módulo uno o menor, entre la ley de
$$
 \big(\widehat Y(a)-\beta(a-Q),\ \Gamma(\widehat W)+N_\epsilon,\
                               \beta(b+Q)-\widehat Y(b)\big)
$$
y el producto
$$
  \rho_Q\otimes\operatorname{Ley}(\Gamma(W_0)+N_\epsilon)
                  \otimes\check\rho_Q
 \tag{E7}
$$
es rápida. Aquí $\rho_Q$ es la misma en BD y en la referencia y $\check\rho_Q$ es su reflejada por cambio de signo.

En efecto, sean $Z_1,Z_2$ independientes, de ley $R\beta(0)-\beta(-L)$ en el sentido $(R\beta)(0)-\beta(-L)$, independientes de $W_0$. Por (E6) para la lista unitaria, la serie formal de momentos de cada uno es $\simeq e^{Lu^2+u^3/3}$. Luego (E6) compara los momentos mixtos de los extremos contra el test del centro en las ternas $(\widehat U,\widehat W,\widehat V)$ y $(Z_1,W_0,-Z_2)$, con $\widehat U,\widehat V$ a largo $L$ usando la salida localizada.
 El cambio de la salida verdadera por ésta cuesta un error rápido por la cota de fallo conjunta y truncación a $\pm D$. En particular no hay que compatibilizar acoplamientos para listas diferentes.

Alargar ambos huecos desde $L$ a $Q$ agrega a los extremos dos normales independientes de varianza $2(Q-L)$, independientes de la terna por localización. Hacemos lo mismo al producto, de modo que $\rho_Q=\operatorname{Ley}(Z_1)*N(0,2(Q-L))$. Para $g$ la densidad conjunta de las dos normales, expandimos $g(z-v)$ en $v$ a orden $m-1$ con $v$ la pareja de extremos de cualquiera de las ternas a longitud $L$. Por integración del resto y escala de las derivadas, el error en $L^1(dz)$ es $\le C_m Q^{-m/2}|v|^m$. Como $\mathbb E|v|^m\le C_m L^{m/2}$ por los incrementos brownianos, (E2) y el recorte, el resto medio es $\le C_m Q^{-m/4}$.

Contra un test boreliano $\Psi$ de la terna con $|\Psi|\le1$ el coeficiente que multiplica un monomio de grado $j<m$ ensaya el centro mediante
$$
 v_0\longmapsto\int_{\mathbb R^2} \partial^\alpha g(z)
       \mathbb E\Psi(z_1,\Gamma(v_0)+N_\epsilon,z_2)\,dz,\qquad |\alpha|=j,
$$
salvo constantes. Su módulo es $\le C_j Q^{-j/2}$ y su constante Lipschitz $\le C_j Q^{-j/2}|\mathcal Y|/\epsilon$, telescopando las densidades uniformes trasladadas y usando $\|\Gamma\|\le2$. Elegimos $m$ para la precisión requerida y usamos (E6) a esos finitos grados y costos polinómicos. Se obtiene (E7), también tras proyecciones o cambio simultáneo de signos.

## 6. Lectura adaptativa

Tomemos $d\downarrow0$, $\ell=d^{2/3}$, $l=1/\ell$, $S=dT$ y
$$
 q=\ell^{0.99},\qquad Q=L_0=\ell^{-0.01},\qquad
 x_0=-q\lceil L_0/q\rceil,\qquad M=L_0^2 .
$$
En coordenadas originales sean $\beta_d(x)=\sqrt\ell\,\beta(x/\ell)$, $Y_d(x)=\sqrt\ell\,Y(x/\ell)$. Para $w$ uniforme en $[-M,M]$, independiente, comparamos dos pares de columnas
$$
 \begin{array}{ll}
 +\ \text{(BD)}&
 (h,h')=(w+\beta_d-\beta_d(x_0),\ w+Y_d-\beta_d(x_0)),\\
 -\ \text{(referencia)}&
 (h,h')=(w-Y_d+Y_d(x_0),\ w-\beta_d+Y_d(x_0)).
 \end{array}
 \tag{E8}
$$
En ambos la primera columna es un browniano de varianza dos por unidad iniciado en $w$ en $x_0$ hacia la derecha, por (829) en el segundo caso.

Se entrega $w$ y se avanza de izquierda a derecha en $N=2\lceil L_0/q\rceil$ celdas de largo $q$. En cada frontera se admite parar, permanecer en la columna actual leyendo incrementos **consecutivos** de los $\lceil q/\ell^{10}\rceil$ subintervalos iguales de la próxima celda, o cambiar de columna saltando esa celda. Cada incremento consecutivo se entrega con ruido uniforme independiente de radio $\sqrt\ell\,\ell^{30}$. En un salto se entrega la diferencia verdadera entre el nuevo y el último valor verdadero, sin ruido. Se reconstruyen niveles sumando siempre al valor presentado, inicialmente $w$. Ningún nivel presentado difiere del verdadero por más de $C\ell^{-10.01}\sqrt\ell\,\ell^{30}\le\ell^{10}$.

**Conclusión.** Para cualquier procedimiento boreliano común que use sólo los datos entregados y parámetros independientes de los pares y ruidos con ley común, la distancia en variación total entre las leyes de los historiales presentados es rápida, uniformemente en el procedimiento. Como intermediario, se sortean $w$ e incrementos brownianos independientes más ruido cuando se permanece en una columna. En cada salto se sortea una variable fresca multiplicada por $\sqrt\ell$, de ley $\rho_Q$ al pasar de $h$ a $h'$ y de ley $\check\rho_Q$ al volver.

En efecto localizamos de una sola vez todos los valores de $Y_d$ en la submalla, incluido $Y_d(x_0)$ en ambos términos en la orientación inversa. El costo es $\le C_j\ell^{-10.01}(\sqrt Q/8)^{-j}$ para todo $j$, pues $D=\sqrt Q/8$ en unidades de la losa. En un itinerario fijo agrupamos cada visita a la columna que usa $Y_d$, desde el salto de llegada al punto $a_0$ procedente de $a_0-q$, hasta el último punto $b_0$ allí, incluido el salto de retorno hacia $b_0+q$ si lo hay. Los datos nuevos son exactamente los de (E7) en la malla entre $a_0/\ell$ y $b_0/\ell$ con $\epsilon=\ell^{30}$, en unidades de altura $\sqrt\ell$. En la orientación inversa se niegan todos los signos. La simetría de los ruidos e incrementos brownianos conserva el bloque central y el signo de los saltos intercambia las leyes exteriores, como requiere el intermediario. Si la visita comienza en $x_0$ en sentido inverso se omite el primer escalar. Si termina con una parada se omite el último. Ambas omisiones y $a_0=b_0$ están permitidos.

En cada itinerario fijo los incrementos de entrada usados en la visita pertenecen a $[a_0-q,b_0+q]$ y los de afuera sólo pueden tocar sus extremos. Los centros auxiliares de la visita están en $[a_0,b_0]$, los de otras visitas fuera de $(a_0-2q,b_0+2q)$. Al faltar un salto inicial o final no hay datos anteriores, salvo $w$, o posteriores, respectivamente. Puesto que $2\ell D<q$, los grupos son independientes por localización y por los interiores disjuntos de los intervalos de incrementos. Las lecturas en la columna que usa $\beta_d$ tienen exactamente la ley del intermediario. El corrimiento por $Y_d(x_0)$ desaparece al tomar diferencias y el primer nivel es siempre $w$.

Para permitir decisiones según los valores presentados se fija el prefijo numérico al entrar en una visita. Para cada final posible se restringe la ley de los datos del bloque fijo a las decisiones que llevan a ese final. El costo de comparación por submedida está acotado por (E7) sin dividir por la probabilidad de llegar al final. La decisión de retornar se toma **antes** de leer el retorno. La suma sobre finales da un núcleo de probabilidad porque la lista localizada es única y el intermediario también permite sortear por adelantado los datos de todas las decisiones. El producto de esos núcleos y los de las lecturas de $\beta_d$ da la ley de todo el historial. Basta restringir a cada itinerario fijo y usar la independencia ya probada con los indicadores de decisión. Se pagan a lo sumo $2(N+1)$ comparaciones por visita y $N+2$ núcleos por contracción de variación total, completando con la identidad al parar. Se conserva el error rápido y se comparan las dos leyes a través del mismo intermediario.

Esto completa la adaptación de las dos primeras notas a BD. Para cualquier precisión fija $l^{-m}$ basta tomar $d$ del orden de $T^{-\lambda}$ con $0<\lambda<(1+2a_m/3)^{-1}$. El resultado se refiere a la información presentada. El control de una salida de perfil prescrito exige aún un argumento de barreras y una inversión de probabilidades.


## 7. Una potencia para las masas

**Segunda fase.** 2026-12-15 04:52:44 -0300, Santiago. Ahora (H) está disponible por [127 v1 §§1–4](../avances/127_tasa.md) (927) con $D=1$, SHA-256 inicial `265d88708f4d`, que revisé separadamente. Así los §§1–6 pueden usarse sobre los resultados numerados. Continúo la candidata a partir de [finito_barreras](../../avances/auditoria_kpz/alternativas/finito_barreras.md) §§1–4, versión `2b3b6fbb6157`. Para la cuenta de contactos doy una prueba con pérdida diminuta por Hölder como en [115 v1 §§3–4](../avances/115_barreras.md). Basta desplazar una sola barrera. En la composición el término de descuento en (655) tiene un coeficiente fijo cualquiera.

Para $0\le s<t\le1$, $h_T=1/L_T$, ponemos
$$
 i_s(x)=\lfloor\theta+cTs+x/h_T\rfloor,\qquad
 A_{s,t}(x;y)
 =\frac{H_{Ts,Tt}(i_s(x),i_t(y))+r(i_t(y)-i_s(x))-T(t-s)v(r)}{D_T}.
$$
Escribimos $A=A_{0,1}$. Sea $R_{s,t}=\mathcal L(\cdot,s;\cdot,t)$, también para fechas negativas, independiente de $A$, con $R=R_{0,1}$. Cada núcleo a tiempo igual opera por identidad. La composición es exacta por el mismo redondeo en la fila intermedia y la suma de los centrados. A duración $d$ de §6 las coordenadas se dividen por $\ell$ en espacio, las alturas por $\sqrt\ell$, para recuperar (E1) con fase $\{\theta+cTs\}$ al trasladar las filas por el mismo entero.

Sea $\mu$ la imagen de $dz\,d\mathbb P$ por $z+\beta$. Para dos listas finitas no vacías $f,-g$ de valores reales en puntos reales, extendidas por $-\infty$ fuera, y $P=A,R$, definimos
$$
 K(P;f,g)=\mathbb E\mu\{h\ge f,\ Ph\le g\}
 =\mathbb E\left[\inf_y\{g(y)-P\beta(y)\}
                       -\sup_x\{f(x)-\beta(x)\}\right]_+ .
$$
Se obtiene al integrar el nivel. Es finita por (E2) y los momentos de los incrementos brownianos.

**Propuesta.** Para cierto $\zeta>0$ dependiente sólo del compacto, a $T$ grande,
$$
       |K(A;f,g)-K(R;f,g)|\le C T^{-\zeta}
 \tag{E9}
$$
uniformemente en precios, fases y listas con posiciones y alturas de módulo $\le T^\zeta$, sin cota del número de elementos. La uniformidad es exterior. El resto de §§7–9 prueba (E9). Sólo para $R$ usaremos (852) de [116 v1 §§1–3](../avances/116_transicion.md) con dos copias de esa referencia, esto es $K(R;f,g)=K(R;-g,-f)$.

### 7.1. La comparación local a barreras fijas tras un promedio

Trabajamos con $m$ entero, $d=1/m$, las notaciones de §6 y
$$
        \alpha=\ell^{0.49},\qquad \delta=\ell^{0.01},\qquad h_T\le q .
$$
La última desigualdad vale en cuanto $S=dT\ge l^a$ con $a$ suficientemente grande. Sean $F_0,-G_0$ de soporte activo en $[-L_0/2,L_0/2]$, formas continuas restringidas a un compacto intervalar, escalonadas en una partición finita o listas de puntos, admitiendo valores inactivos $-\infty$.
 Se conservan ambos lados que corresponda en las celdas físicas semiabiertas, incluidos puntos aislados. Se admite inactividad total. Sea $\mathbb E_*$ el promedio sobre $b$ uniforme en $h_T\mathbb Z\cap[-\delta,\delta]$ y $v$ uniforme en $[-\delta,\delta]$ independientes entre sí y de las demás variables. Usamos $F=F_0$ y $G=G_0(\cdot-b)+v$. Sea $K_M^\pm$ la masa $2M$ por la probabilidad de $h\ge F,h'\le G$ en (E8) con la losa correspondiente, las formas y traslaciones fijas. Los eventos son medibles por intersección de las particiones, y por listas densas en cada tramo continuo con sus propios extremos. Probaremos
$$
      \mathbb E_*\big| K_M^+-K_M^-\big|\le C\ell^{1.8}
 \tag{E10}
$$
para $S\ge l^a$, con $a$ fijo finito. El resultado permite formas aleatorias independientes conjuntamente de la losa, entradas, ruidos y traslaciones, por condicionamiento.

### 7.2. Cuenta de contactos

Con $B$ browniano bilateral de varianza dos, para $U=F_0$ o $U=-G_0$ y $J_x=[x,x+2q]$ ponemos $S_U(x)=\sup_{J_x} U$. Sea $p_U(x)$ la probabilidad del evento
$$
 S_U(x)>-\infty,\qquad
 B(y)-B(x)\ge U(y)-S_U(x)-5\alpha\quad\text{para todo }y .
$$
Para $p>1$ fijo, $C_*=C_p(1+L_0/\alpha^2)^{1/p}$ y $x_j=x_0+jq$,
$$
       \sum_{0\le j<N}p_U(x_j)\le C_*(1+\alpha^2/q),\qquad
       \sup_x\mathbb E_b p_U(x-b)\le C_*\alpha^2/\delta .
 \tag{E11}
$$

Usamos el mismo $B$ para todas las probabilidades. La oscilación desde $x$ en $J_x$ supera $\alpha$ con probabilidad $\le Ce^{-c\alpha^2/q}$, rápida porque $\alpha^2/q=\ell^{-0.01}$. En la suma pagamos $N$ veces ese error y en la media sobre $b$ sólo su supremo, incluso si la malla horizontal tiene tamaño arbitrariamente grande respecto de $l$. Sin ese fallo la condición obliga a que $J_x$ toque el conjunto de puntos a distancia vertical $\le7\alpha$ del máximo global de $\overline U-B$, usando la envolvente semicontinua superior de $U$. Basta aproximar $S_U(x)$ a error $\alpha$. El supremo global frente a $B$ no cambia por continuidad de $B$.

Si la forma está activa, cubrimos el compacto de su soporte por intervalos cerrados adyacentes $I$ de largo $\alpha^2$. Para cada uno sea $\varphi_I$ igual a $8\alpha$ sobre $I$, cero fuera de la unión $I^+$ de $I$ con sus dos vecinos y afín en estos últimos. Si $I$ contiene un punto como el anterior, al sustituir $B$ por $B-\varphi_I+\varphi_I(0)$ todo máximo de la diferencia queda en $I^+$. El cambio de ley tiene densidad de norma $p$ a lo sumo $\exp(32(p-1))$, pues $\int|\varphi_I'|^2=128$ y la varianza por unidad es dos. Esto se calcula multiplicando los cocientes de las densidades normales de los incrementos en los tramos afines, partidos en cero si hace falta. Los puentes y los incrementos externos se conservan.
 Por Hölder la probabilidad de tocar el conjunto en $I$ es $\le C_p\mathbb P(\xi\in I^+)^{1-1/p}$ para $\xi$ la primera posición del máximo de $\overline U-B$. La posición es medible por máximos en compactos de restricciones deterministas de una función semicontinua superior contra una trayectoria continua. El solapamiento de los $I^+$ es acotado. Sumando se obtiene una media $\le C_p(1+L_0/\alpha^2)^{1/p}$ del número de intervalos con tales puntos. Cada intervalo sólo puede ser tocado por $J_x$ en un rango de abscisas de longitud $\alpha^2+2q$. Éste contiene a lo sumo $C(1+\alpha^2/q)$ centros de la primera malla, y $C(1+\alpha^2/h_T)$ de la segunda. En esta última se divide por al menos $\delta/h_T$ y se usa $h_T\le q\le\alpha^2$. Se obtiene (E11), trivial con formas inactivas.

Cuando se piden las dos condiciones de incrementos a la vez con $F_0$ frente a $B$ y $-G_0(\cdot-b)$ frente a $-B$, su probabilidad a $x,b$ fijos es a lo sumo $p_{F_0}(x)p_{-G_0}(x-b)$. En efecto son condiciones de signos opuestos en los incrementos independientes de las dos ramas orientadas desde $x$ hacia afuera. Para un conjunto finito de puntos, la asociación en una coordenada se obtiene multiplicando las diferencias de las dos funciones contra una copia independiente y tomando esperanzas. Sigue por inducción sobre el resto de coordenadas. Para pasar a todas basta una lista numerable densa por tramos con los extremos activos, por continuidad de $B$. Las probabilidades marginales sólo usan estacionariedad y simetría de los incrementos.


## 8. Prueba de la losa

En ambas orientaciones, salvo probabilidad rápida, los valores verdaderos de las dos columnas en cada par de celdas consecutivas tienen diámetro conjunto $\le\alpha/2$. En cada subintervalo fino la oscilación de cada columna es $\le\ell^3$. Para el primer control pedimos oscilaciones individuales $\le\alpha/8$ en el par de celdas y distancia $\le\alpha/4$ de las dos columnas en el extremo izquierdo. Esta diferencia en cada norma $p$ cuesta $C_p\sqrt\ell$ por (E2), con $\alpha/\sqrt\ell=\ell^{-0.01}$. Para las oscilaciones se usa §3.2 y reflexión browniana, con cocientes de umbral a raíz del paso de orden $\ell^{-0.005}$ y $\ell^{-2}$. No cambian con la normalización de la losa. Se suma sobre la malla determinista completa, de tamaño polinómico en $l$.

Usamos sólo niveles presentados. En $x_j$ con valor actual $z_j$ se llama segura la restricción de la primera columna en una celda si allí $z_j>\sup F+2\alpha$, y la de la segunda si $z_j<\inf G-2\alpha$. La celda posterior a la última es vacía.
 
1. Si la restricción de la otra columna en la celda siguiente es segura, leemos la presente en la columna actual. En cada subintervalo cerrado comparamos el valor presentado en su extremo izquierdo con el supremo de $F$ o ínfimo de $G$ en el subintervalo, según toque. Rechazamos si no cumple.
2. Si la seguridad anterior falta, exigimos la de la columna actual en las dos celdas. Si no se cumple rechazamos, y si se cumple pasamos a la otra columna saltando la presente.
3. Se acepta al acabar sin rechazo.

Al inicio de cada celda la restricción de la otra columna ya está certificada allí. Al principio es por vacío, luego por la regla de seguridad de la decisión anterior. En el suceso bueno las seguridades son válidas en los perfiles verdaderos, pues el error de presentación es $\le\ell^{10}$. Aceptar implica las restricciones relajadas en $2\ell^3$, y bajo ambas restricciones con margen $2\ell^3$ no hay rechazo del primer tipo. El paso entre las dos condiciones cuesta $O(\ell^3)$ en la masa de nivel, pues independientemente de las decisiones hay sólo dos umbrales globales de $w$ que se desplazan, y se puede intersectar su intervalo con $[-M,M]$.

Bajo ambas restricciones verdaderas y buenas oscilaciones, un rechazo del segundo tipo en $x=x_j$ implica que para $S_x=\sup_{J_x}F_0$, $I_x=\inf_{J_x}G_0(\cdot-b)$ se tiene
$$
 I_x+v-2\alpha\le z_j\le S_x+2\alpha,\qquad
                         |h(x)-z_j|\le\alpha ,
$$
con ambos extremos finitos. Para $B_1=h-w$ se deduce
$$
 \begin{aligned}
   S_x-B_1(x)-\alpha&\le w\le S_x-B_1(x)+3\alpha,\\
   w+B_1(x)-I_x-\alpha&\le v\le w+B_1(x)-I_x+3\alpha .
 \end{aligned}
$$
Aquí las dos restricciones verdaderas se usaron en todo $J_x$. La última celda no puede dar rechazo del segundo tipo. En el resto de la ventana también $h\ge F_0$ y $h\le G+\alpha$, luego se verifican las dos condiciones de incrementos de §7.2 para $B_1,-B_1$, independientes de $w,v$. El ancla de $B_1$ no afecta estas probabilidades.

Olvidando las decisiones, a $b,B_1$ fijos la masa en $dw\,dv/(2\delta)$ está acotada por $C\alpha^2/\delta$ por celda. Por asociación y (E11), sumando,
$$
 \frac{C\alpha^2}{\delta}\sum_j p_{F_0}(x_j)\mathbb E_b p_{-G_0}(x_j-b)
 \le C_p\frac{\alpha^4}{\delta^2}(1+\alpha^2/q)
                      (1+L_0/\alpha^2)^{2/p}
 \le C\ell^{1.8}.
$$
Con $p=64$ el exponente es $1.96-0.02-0.01-1.98/64>1.8$. Esta cuenta ya incluye la masa del nivel. Los fallos de oscilación y el costo de comparar la aceptación por §6 llevan el factor $2M$ y siguen rápidos. Esto prueba (E10).


## 9. Composición, retiro de cortes y suma

Escribo $P^\top f(x)=\sup_y(P(x;y)+f(y))$. Supongamos posiciones y alturas de las listas de módulo $\le D_0=l^{0.001}$. Para $s=0,d,\ldots,1$ ponemos
$$
 J(s)=\mathbb E\mu\{R_{-s,0}^\top f\le h\le -A_{s,1}^\top(-g)\}.
$$
Entonces $J(0)=K(A;f,g)$, $J(1)=K(R;-g,-f)$. Para $s<1$ sean $F_1=R_{-s,0}^\top f$, $G_1=-A_{s+d,1}^\top(-g)$. Escribimos $K^\pm$ a duración $d$ para (E8) con los dos niveles completos, es decir con $dw$ en toda la recta. Por cambio de variable del nivel a muestra fija son las masas de las restricciones sobre
$$
 (z+\beta,\ z+A_{s,s+d}\beta),\qquad
 (-z-R_{-s-d,-s}\beta,\ -z-\beta)
$$
respectivamente, usando un browniano independiente de cada núcleo. La primera condición sobre la segunda columna equivale a $z+\beta\le-A_{s,s+d}^\top(-G_1)$, y en la segunda presentación la condición sobre la primera columna es $-z-\beta\ge R_{-s-d,-s}^\top F_1$. La negación preserva $\mu$. De la composición y la independencia de las losas, como en (849)–(850), resulta
$$
 J(s)-J(s+d)=\mathbb E[K^+(F_1,G_1)-K^-(F_1,G_1)] .
$$
Para $g_*=g(\cdot-b)+v$, a traslaciones fijas la sustitución en $J_*$ equivale en ley a poner $G_*=G_1(\cdot-b)+v$ en el segundo miembro. Basta que $b/h_T$ sea entero, de modo que se trasladan todas las filas juntas.

### 9.1. Costo de cada corte

Recortamos $F_1,-G_1$ a $[-L_0/2,L_0/2]$ antes de trasladar y exigimos $|h(x_0)|\le M$ en la primera columna presentada. Los perfiles exteriores recortados pertenecen a los tipos del §7.1, incluso en tiempo nulo. Con $V\ge1$ independiente del nivel $z$ y de todas las normas fijas uniformemente acotadas,
$$
 \begin{aligned}
 F_1(x),\ -G_*(x)&\le C D_0+V(1+D_0+|x|)^{1/4}
                                -k(|x|-C D_0)_+,\\
 |\beta(x)|+|P_d\beta(x)|&\le V(1+|x|)^{3/4},
 \end{aligned}
 \tag{E12}
$$
donde $P_d$ es cualquiera de las dos losas centrales. Para la primera línea basta (831) en unidades originales en $R$ y (655) sobre el horizonte $T$ hacia una punta de la lista en BD. El diámetro transversal domina el desplazamiento salvo los dos errores de fila en unidades de $L_T$. El coeficiente mínimo de descuento es positivo también en tramos cortos. El peso de (655) lleva exponente menor que $1/4$. Para tiempo nulo basta la propia lista. Para la segunda línea se usa (E2) en $O(1/\ell)$ ventanas de escala $\ell$ por intervalo unitario. Tras volver a las unidades originales el costo del máximo de corrientes en norma $p>2$ es $O_p(\sqrt\ell\,\ell^{-1/p})$ por unidad. Se divide por el peso y se suman las potencias grandes. El crecimiento browniano admite el mismo control por radios diádicos.

Elijamos sendos sitios deterministas $x_f,y_g$ de las listas. Entonces
$$
 F_1(x_f)\ge-CD_0-V(1+D_0)^{1/4},\qquad
 -G_*(y_g+b)\ge-CD_0-V
$$
salvo fallo de acceso de probabilidad $\le Ce^{-c_1 dT}$ para la segunda cota. La primera viene de la diagonal en (831). Para duración exterior positiva $S'=(1-s-d)T$ en BD se usa la pareja con coordenadas $y_g,y_g$ en las unidades originales, cuyo desplazamiento físico es $cS'$ salvo una fila. Por [089 v1 §§1–2](../avances/089_fijacion.md) (622), el déficit corregido dividido por $D_{S'}$ tiene todas las normas en acceso. La cota con $H^+$ coincide allí con la de $H$. En unidades de $T$ el costo trae el factor $(S'/T)^{1/3}$. El alcance Poisson y el margen de $c$ a los bordes de $(-1,1)$ pagan el fallo. A duración cero sirven los puntos originales sin excepción.

En acceso esos dos puntos se conservan tras el recorte espacial y obligan a
$$
           |z|\le CD_0+C V(1+D_0)^{3/4}
$$
en ambas presentaciones. Si $V\le l^{0.001}$ se deduce $|z|\le C l^{0.002}$ y el descuento lineal de (E12) domina los términos restantes en $|x|\ge L_0/2-1$, pues $0.001<0.01/4$. Las restricciones omitidas quedan automáticas y $|h(x_0)|\le C(l^{0.002}+l^{0.0085})<M$. En el complemento con acceso se paga por momentos de $V$ en la cota del nivel admisible.

En fallo la masa recortada está acotada por $2M$. Para la masa completa se conserva $x_f$ y se usa en $-G_*$ el punto $y_g+b+cS'h_T$. La fila de origen coincide con la terminal y el premio sin corregir es al menos cero. Por (E12) y el centrado el módulo de un nivel admisible queda acotado por una variable de norma dos $\le C(1+D_0+T^{2/3})^2$. Cauchy–Schwarz y la cota $Ce^{-c_1dT}$ dan un costo rápido incluso para $S=dT\ge l^a$ sin cota superior, pues $T=l^{3/2}S$. El mismo argumento sin paso central prueba la finitud de $J(s)$.

### 9.2. Resultado de la suma

Condicionamos sobre las formas exteriores y aplicamos (E10) tras recortarlas. Las estimaciones anteriores dan
$$
 \max_{s=0,d,\ldots,1-d}\mathbb E_*|J_*(s)-J_*(s+d)|\le C\ell^{1.8}.
$$
Sumar $m=\ell^{-3/2}$ pasos con las mismas traslaciones y usar (852) para la referencia cuesta $C\ell^{0.3}$. Para volver a $g$ la fórmula de $K$ da un costo en cada ley de a lo sumo
$$
 \delta+\mathbb E\sup_{\substack{|y|,|y'|\le D_0+1\\|y-y'|\le\delta}}
                           |P\beta(y)-P\beta(y')|.
$$
El umbral $\delta^{1/4}=\ell^{0.0025}$ cuesta a lo sumo eso en el evento bueno y se supera con probabilidad rápida por §3.2 a horizonte completo. El fallo se paga con momentos polinómicos en $l$ por (E2). En definitiva el costo es $\le C\ell^{0.0025}$ a $S\ge l^a$ con un $a$ fijo finito.
 Se fija primero una precisión finita para los errores rápidos, incluidos el orden de Taylor y los exponentes de los costos de los tests. Después se elige $a$, luego $0<\lambda<(1+2a/3)^{-1}$ y $m=\lfloor T^\lambda\rfloor$. Con $0<\zeta<2\lambda/3000$ se cumple $T^\zeta\le D_0$ a $T$ grande. Esto demuestra (E9). La existencia de una potencia se refiere a masas de nivel completo.


## 10. Ventana espacial con fallo exponencial

**Tercera fase.** 2026-12-15 04:56:56 -0300, Santiago. Adapto [semilla_tasa](../../avances/auditoria_kpz/alternativas/semilla_tasa.md) §§1–3 y [finito_perfil](../../avances/auditoria_kpz/alternativas/finito_perfil.md) §§1–4, versiones `f20b88b06ecd` y `886cded1f8c9`. Se obtiene abajo el costo $D u^2\epsilon^{-2}$ en el exponente de la inversión de masas mediante una sola malla común en el intervalo activo, ahorrando un factor $u$ sobre la cuenta con una malla diádica por espiga.

Tomemos
$$
 u_0\le u\le\sqrt{\log T},\quad w=\sqrt u,\quad
 \delta_0=2^{-\lceil u/\log 2\rceil},\qquad b(s)=w(\sqrt s+s).
$$
En esta sección $b$ es un módulo espacial. Aumentamos $u_0$ y el umbral de $T$ según el compacto interior de precios. Para $P=A,R$ se tiene en cada ley con fallo $\le C e^{-d_1u}$
$$
 \begin{aligned}
 P(x;y)&\le C u-k w|x| && (x\in\mathbb R,\ |y|\le2w),\\
 |P(x;y)|&\le C u &&(|x|,|y|\le2w),\\
 |P(x;y)-P(x';y')|&\le C b(s\vee\delta_0)
         && (s=|x-x'|+|y-y'|).
 \end{aligned}
 \tag{E13}
$$
La tercera línea vale en el cuadrado de la segunda. La segunda incluye acceso completo allí. En las dos últimas podemos ampliar el cuadrado por cualquier factor fijo con cambio de constantes.

### 10.1. Premio entre dos filas de BD

Escribo $B=T^{1/3}$, $N=B^2$ sólo en esta sección, $c_z=v'(z)$ y $Z_z(i,j)=H_{0,T}(i,j)+z(j-i)-Tv(z)$. Sean $z$ en el compacto ampliado y $z'=z\pm w/B$ en una nueva ampliación con margen. Para un intervalo determinista de $O(wN)$ filas en uno de los cortes, con fallo $\le Ce^{-d_1u}$, simultáneamente en todas las parejas con ese extremo en el intervalo,
$$
 \frac{Z_z(i,j)}B\le C u-w\frac{|j-i-c_zT|}N .
 \tag{E14}
$$
En efecto (656) a los dos precios da $Z_{z'}\le C u B$ en $O(1+w)$ celdas del extremo prescrito. Con el signo del desplazamiento, el cambio del centro cuesta
$$
 -(z'-z)(j-i-c_zT)/B+T[v(z')-v(z)-c_z(z'-z)]/B,
$$
cuyo segundo término es $O(u)$ por (782). Esto vale también con el extremo inicial fijo y el final libre. Para $z=r$ y los redondeos de (E1) da la primera línea de (E13). Se admite falta de acceso en (E14).

Para la segunda línea usamos [124 v1 §§1–4](../avances/124_ventanas.md) (908). Sean $\mathcal I,\mathcal J$ intervalos deterministas de radio $C_0 w N$ centrados respectivamente en $\theta,\theta+cT$, con $C_0$ fijo para incluir todas las filas a controlar. Las velocidades físicas de todas las parejas distan $\le 2C_0w/B$ de $c$. Se cubren con $O(1+w)$ velocidades $c'$ de paso $1/B$ y se toman precios duales $z$ tales que $c_z=c'$ y $|z-r|\le C w/B$ por el piso de (782).
 Por cada velocidad basta una malla de $O(1+w)$ centros a paso $N$ en la entrada. Para cada pareja hay un centro y velocidad de modo que ambas puntas están en el radio transversal $3N$ en el eje de esa velocidad. Por (908) a nivel $u$, separación relativa $1/2$ y en todo el producto de mallas, hay acceso y $|Z_z|\le C B u^{2/3}$ para las parejas de sus ventanas, con costo total $Ce^{-d_1u}$ reduciendo $d_1$. El cambio de centro a $r$ cuesta $C(w+w^2)B$ por la fórmula precedente y $|j-i-c_zT|\le N$ en la velocidad elegida. Así $|Z_r|\le C u B$ en todo el cuadrado. Este argumento también da un piso $-C B u^{2/3}$ para una pareja característica de cualquier precio interior, con la misma probabilidad, directamente por (908).

### 10.2. Dos orientaciones estacionarias y sus ganadores

Para cada $z$ que se use, realizamos $h^z$ desde el equilibrio de gradiente medio $z$ independiente de la losa, y $\check h^{-z}$ desde un equilibrio de gradiente medio $-z$ independiente de la losa usando las mismas marcas en orden inverso. Definimos
$$
 (\mathcal D f)_i=\max(f_i,f_{i-1}-1,f_{i+1}-1),\qquad
 g^z(T)=\mathcal D\check h^{-z}(0),\qquad
 g^z(0)=\mathcal D\check h^{-z}(T).
$$
Por [046 v1 §1](../avances/046_vecinas.md) (273), $\mathcal D=RL$ en la notación de esos operadores, y $\mathcal D U_i=U_i^*\mathcal D$. Por composición en orden inverso y conos finitos,
$$
 h^z_j(T)=\max_i(h^z_i(0)+H_{0,T}(i,j)),\qquad
 g^z_i(0)=\max_j(H_{0,T}(i,j)+g^z_j(T)).
 \tag{E15}
$$
Es la versión de dos fechas de (HM15)–(HM16) de [horizonte_multiple §7](horizonte_multiple.md), `7d173e1e3997`. Las fechas son deterministas sin marcas en ellas casi seguramente. No se postula que BD sea reversible. Las pendientes espaciales medias de las alturas son $-z$ en $h^z$ y $+z$ en $g^z$.

Para $U_i=h_i^z(t)+zi$ o $U_i=g_i^z(t)-zi$, $t=0,T$, $a$ fila determinista, $M'\ge T^{1/2}$ entero y $\lambda\ge2$,
$$
 \mathbb P\{\max_{|i-a|\le M'}|U_i-U_a|>\lambda\sqrt{M'}\}
         \le C e^{-c_1\lambda^2}+C T^{-\rho},\qquad \rho>0 .
 \tag{E16}
$$
En el perfil directo basta (927) a escala $M'$, el máximo browniano por reflexión y Markov para el error. En el inverso el incremento centrado de $\mathcal D$ está controlado por el doble del máximo de incrementos de la entrada centrada correspondiente en radio $M'+1$ más $2(1+|z|)$. Se ajusta la constante del exponente y la cota en niveles acotados. Se usan sólo leyes marginales a cortes deterministas.

Para $j$ fijo en (E15) sea $i_0=j-\lfloor c_zT\rfloor$ en el primer máximo. Para $i$ fijo sea $j_0=i+\lfloor c_zT\rfloor$ en el segundo. En ambos casos todos los ganadores están en radio $C_*wN$ de la fila libre de referencia, salvo probabilidad $\le Ce^{-d_1u}$, uniformemente en la punta fija y $z$. Para verlo, restamos el nivel centrado de la punta libre de referencia en el perfil correspondiente. La comparación del máximo se hace entre las cantidades
$$
  Z_z(i,j)+U_i-U_{i_0},\qquad
  Z_z(i,j)+U_j-U_{j_0}
$$
respectivamente, donde $U$ se toma a tiempo $0$ en la primera y $T$ en la segunda. El candidato de referencia aporta el piso de §10.1. Por (E14), en las coronas $aN\le|i-i_0|\le2aN$ o sus análogas en $j$, con $a=2^m C_*w$ y $m\ge0$, el premio corregido es $\le (Cu-wa+w/N)B$. La contribución de perfil en toda la corona es $\le waB/2$ con fallo $\le C e^{-c_1 u a}+CT^{-\rho}$ por (E16) con $\lambda=c_2w\sqrt a$ y $c_2$ pequeño. Se descartan por [001] alcances superiores a $4T$ con falla $Ce^{-c T}$, de modo que se suman a lo sumo $O(1+\log T)$ términos. Como $u\le\sqrt{\log T}$ la suma de errores de potencia también es $\le Ce^{-d_1u}$. Elegir $C_*$ grande excluye todas las coronas. No se ha condicionado ninguna cola al lugar de un ganador.

Aplicamos este resultado con $z_\pm=r\pm A_0 w/B$, a las dos puntas extremas enteras de $\mathcal J$ en el primer máximo y de $\mathcal I$ en el segundo. Se fija $A_0$ después de $C_*,C_0$, de modo que
$$
 |c_{z_\pm}-c|T>(C_*+2C_0+10)wN
$$
por (782). Por cruce se pueden escoger de forma no decreciente los menores ganadores al variar la punta fija en cualquiera de los dos sentidos. En efecto, si hubiera un descenso estricto se cruzarían las dos listas y el intercambio de continuaciones daría dos óptimas con un ganador menor para la primera punta. En particular para todo $j\in\mathcal J$ se tienen orígenes directos a la derecha de $\mathcal I$ en $z_-$ y a la izquierda en $z_+$. Para todo $i\in\mathcal I$ se tienen terminales inversos a la derecha de $\mathcal J$ en $z_+$ y a la izquierda en $z_-$.

### 10.3. Módulo simultáneo de las dos puntas

Para $j<j'$ y $i<i'$ en las ventanas, con $H=H_{0,T}$, se sigue
$$
 \begin{aligned}
  h^{z_+}_{j'}(T)-h^{z_+}_{j}(T)
    &\le H(i,j')-H(i,j)
       \le h^{z_-}_{j'}(T)-h^{z_-}_{j}(T),\\
  g^{z_-}_{i'}(0)-g^{z_-}_{i}(0)
    &\le H(i',j)-H(i,j)
       \le g^{z_+}_{i'}(0)-g^{z_+}_{i}(0).
 \end{aligned}
 \tag{E17}
$$
Para el techo directo se cruza una ruta de $i$ a $j'$ con una óptima de la derecha a $j$ y se compara la nueva llegada a $j'$ con el máximo de (E15). El piso directo usa la óptima de la izquierda a $j'$. En el techo inverso se cruza la ruta de $i'$ a $j$ con la óptima de $i$ hacia la derecha, en el piso la de $i$ a $j$ con la de $i'$ hacia la izquierda. Como los caminos cruzados tienen los accesos necesarios, no se resta ningún infinito.

A cada paso diádico $s$ entre $\delta_0$ y un tamaño que cubra la ventana fijamos $O(1+w/s)$ intervalos de radio $O(sN)$ que cubran todos los pares de filas a distancia $\le 1+\tau Ns$, en ambas ventanas. Los radios pueden tomarse $\ge T^{1/2}$ porque $\delta_0 N\gg T^{1/2}$. Aplicamos (E16) con $\lambda=C_3\sqrt u$ en todos esos intervalos y los cuatro perfiles centrados. Son $O(u^2 e^u)$ consultas en total, de costo $\le Ce^{-d_1u}$ para $C_3$ suficientemente grande usando $u\le\sqrt{\log T}$. De (E17) al centrar en $r$ y dividir por $D_T$ se obtiene $C(w\sqrt s+w s)$, el segundo término por $|z_\pm-r|=A_0 w/B$. Separando las dos coordenadas, con el siguiente tamaño de malla que contenga el desplazamiento o con $\delta_0$ para distancias menores, resulta (E13) en BD.

Se puede prescindir del error $T^{-\rho}$ en (E16) en el rango de niveles usado para el módulo si se dispone de (941) de [129 v1 §1](../avances/129_bernstein.md). No interviene esa mejora en la prueba.

### 10.4. Referencia

La fuente primaria es [Dauvergne, Ortmann y Virág, *The directed landscape*, v7, §10, corolario 10.7](https://arxiv.org/pdf/1812.00309v7#page=59). Para $K_0(x,y)=R(x;y)+(x-y)^2$ ese corolario da, salvo probabilidad $Ce^{-d_1u}$, simultáneamente
$$
 |K_0(x,y)|\le C u^{2/3}\log^2(3+|x|+|y|).
$$
Con $|y|\le2w$ el último miembro es $\le C'u+\tfrac12(x-y)^2$, usando $\log^2(3+t)\le C(1+t)^{2/3}$ y Young. Esto implica las dos primeras cotas de (E13). Para la tercera usamos [la desigualdad (104) de la misma fuente, p. 57](https://arxiv.org/pdf/1812.00309v7#page=57). En las aristas horizontales y verticales de paso $s_n=4w 2^{-n}$ en el cuadrado local los incrementos de $K_0$ quedan acotados por $C_4\sqrt{(u+n)s_n}$ con fallo por arista $Ce^{-c C_4^2(u+n)}$. La unión de $O(4^n)$ aristas por nivel se paga eligiendo $C_4$ grande. Para puntos a distancia $\le s\vee\delta_0$ se encadena desde una malla de paso comparable, cuyo nivel inicial es $O(u)$, hasta los puntos por continuidad. Las series geométricas dan $C\sqrt{u(s\vee\delta_0)}$. Se agrega el costo $Cws$ de la parábola. Esto da (E13) sin usar una identificación del límite de BD.


## 11. Una sola entrada arbitraria de soporte compacto

**Propuesta cuantitativa.** Hay $c_0,c_1,C>0$ uniformes en el compacto de precios tales que para $D\ge1$, $0<\epsilon\le1/2$ y
$$
       u\ge C(D^2+\log(1/\epsilon)),\qquad
                 D u^2\epsilon^{-2}\le c_0\log T
 \tag{E18}
$$
se tiene lo siguiente. Dada cualquier entrada determinista $f$ activa en un subconjunto no vacío de $[-D,D]$ con $|f|\le D$ allí y extendida por $-\infty$ fuera, hay un acoplamiento de los dos núcleos ordinarios tal que con probabilidad al menos $1-Ce^{-c_1u}$ se accede en todo $[-D,D]^2$ y
$$
              \sup_{|y|\le D}|Af(y)-Rf(y)|\le\epsilon .
 \tag{E19}
$$
Cada $f$ admite su propio acoplamiento. En particular se admite una semilla de altura cero. No se exige que los supremos se realicen ni regularidad de la entrada. Para BD basta en el compacto la lista de supremos de $f$ en las celdas reales de la partición. Para $R$ basta tomar el cierre compacto de la gráfica activa de $(x,f(x))$ y usar continuidad del núcleo. Esto garantiza medibilidad de las lecturas y de la comparación en supremo sobre los destinos. La probabilidad de falta de acceso se carga al fallo.

### 11.1. Una malla compartida por toda la entrada

Elegiremos las constantes de (E18) por aumento de $C$ y disminución de $c_0$. Se tiene $D\le w/4$ y $u_0\le u\le\sqrt{\log T}$. Tomemos
$$
     \tfrac12 \vartheta\epsilon^2/u<h\le\vartheta\epsilon^2/u
$$
diádico, con $\vartheta>0$ pequeño fijo, de modo que $b(h)\le2\sqrt\vartheta\,\epsilon$.
 Se cumple $\delta_0\le h$ para la constante $C$ de (E18) bastante grande, ya que $\log(1/h)\le C_\vartheta+\log u+2\log(1/\epsilon)$. Pongamos $D'=h\lceil D/h\rceil$ y $J=\lceil w\rceil$. La malla $\mathcal M$ consta de
$$
   h\mathbb Z\cap[-D',D'],\qquad
    \pm(D'+2^j h)\ \ (j\ge0,\ D'+2^j h<J),\qquad \pm J.
$$
Incluye cero. Todos los huecos tienen longitud $\ge h$, pues $J$ es entero y $h$ es diádico. Su número de nodos $M_1$ satisface
$$
 M_1\le C(1+D/h+\log(J/h))\le C_\vartheta D u\epsilon^{-2}.
 \tag{E20}
$$

Asignamos cada punto activo de $f$ a su nodo central más próximo, con elección por la izquierda en empate. Sean $a_i$ los nodos así ocupados y $f_i$ los supremos de los valores que les corresponden. En el evento (E13) para $P=A,R$, con $|y|\le D$,
$$
   \left|Pf(y)-Y_P^0(y)\right|\le C b(h),\qquad
   Y_P^0(y)=\max_i(f_i+P(a_i;y)).
$$
Para la desigualdad inferior se usan puntos activos aproximantes al supremo de la celda. Para $|y-y'|\le h$ en la ventana de salida, $|Pf(y)-Pf(y')|\le C b(h)$ por la misma cota del núcleo.

Usaremos dos propiedades de todo intervalo $[z,z']$ de la malla y cada nodo ocupado $a_i$. Con $l'=z'-z$, $x\in[z,z']$, $d_i=|x-a_i|$, valen
$$
 l'\le d_i\vee h,\qquad
 \min(|z-a_i|,|z'-a_i|)\ge d_i/2\quad\text{si }d_i>h.
 \tag{E21}
$$
Si $l'=h$, el nodo $a_i$ no es interior al intervalo y, para $d_i>h$, tampoco es un extremo. Entonces el extremo más próximo dista al menos $h$ de $a_i$ y la segunda relación sigue porque ese mínimo más $h$ acota $d_i$. Si $l'>h$, estamos en una prolongación diádica y la distancia mínima a cualquier nodo central es al menos $l'$, incluso al truncar la última celda en $J$ o $-J$. Esto da las dos propiedades. Así los anillos diádicos sólo se añaden a los dos extremos del intervalo global. No se paga una copia de cada anillo por cada punto ocupado.

### 11.2. Costo del condicionamiento

Fijemos $M_2$ suficientemente grande según las constantes de (E13). Definamos
$$
 g_*(x)=\max_i(f_i-M_2 b(|x-a_i|)),\qquad
 E=\{g_*(z)\le H_0(z)<g_*(z)+\sqrt h,\quad z\in\mathcal M\}
$$
bajo la medida $\mu$ del perfil $H_0$. El nivel en cero tiene medida de Lebesgue y los incrementos entre nodos consecutivos tienen densidades normales independientes de varianza $2l'$. En las filas negativas se leen en orden contrario y se cambian los signos, sin afectar la densidad. Denotemos $p_E=\mu(E)$. Para cada par consecutivo, las diferencias de los niveles permitidos son de módulo $\le M_2 b(l')+\sqrt h$ por subaditividad y monotonía de $b$. El costo en el exponente de la densidad de incremento es a lo sumo
$$
 \frac{(M_2 b(l')+\sqrt h)^2}{4l'}\le C_{M_2}(u+u l').
$$
El costo logarítmico adicional por el factor de normalización y el ancho $\sqrt h$ de cada nodo es a lo sumo $C_{M_2}u$ por (E18), pues $h\le l'\le2J$. Sumando los largos de los huecos, $2J\le C\sqrt u$, resulta
$$
   \exp(-C M_1 u-C u^{3/2})\le p_E\le\sqrt h,\qquad
   p_E\ge\exp(-C' D u^2\epsilon^{-2}).
 \tag{E22}
$$
Las constantes pueden depender de $\vartheta,M_2$. Las alturas de los extremos de todos los intervalos verticales son de módulo $O_{M_2}(u)$ porque $D'\le w/3$ para $u_0$ grande y $J\le2w$.

### 11.3. Volver de la entrada condicionada

En cada ley sorteamos $H_0$ según $\mu(\cdot\cap E)/p_E$ independientemente de $P$. Sea $V_P=P H_0$. A niveles de los nodos fijos, los puentes en cada hueco de largo $l'$ se apartan de su cuerda a lo sumo $\sqrt{u l'}$ salvo probabilidad $Ce^{-d_2u}$ por hueco. Por ejemplo basta restar a un browniano su cuerda y usar reflexión. En éxito conjunto, para $|x|\le J$,
$$
 H_0(x)\le \max_i\{f_i-(M_2/2-1)b(|x-a_i|)\}
                              + C_{M_2} b(h).
$$
En efecto se acota la cuerda por el máximo de sus dos extremos. Para cada término con $d_i>h$, (E21) da $b(\min(|z-a_i|,|z'-a_i|))\ge b(d_i)/2$ y el error de puente cuesta $\le b(d_i)$. Si $d_i\le h$ el costo completo de la estimación se absorbe en $C_{M_2}b(h)$. Por (E13), tomando $M_2$ grande, toda oferta desde $|x|\le J$ da a lo sumo $Y_P^0(y)+C_{M_2}b(h)$ para $|y|\le D$. De abajo se tiene $H_0(a_i)\ge f_i$ en cada nodo ocupado.

En los extremos $|x|=J$ vale $H_0(x)\le D-(M_2/2)u+\sqrt h$ porque $J-D'\ge w/2$. En cada semieje exterior, los incrementos son brownianos libres independientes de los nodos condicionados. Para todo recorrido de longitud $s\ge0$ desde su extremo, su aumento no supera $u+(k/2)s$ salvo probabilidad $e^{-ku/2}$, por la martingala exponencial del movimiento de varianza dos con parámetro $k/2$.
 El techo global de (E13), con $w\ge1$, y el piso $Y_P^0(y)\ge-D-Cu$ excluyen todas esas ofertas aumentando $M_2$ una última vez.

De esta forma, con fallo en la ley de núcleo y entrada condicionada a lo sumo $C(1+M_1)e^{-d_2u}$, valen simultáneamente (E13) y
$$
  \|V_P-Pf\|_{[-D,D]}\le C_{M_2} b(h),\qquad
  \|V_P\|_{[-D,D]}\le C_5 u .
 \tag{E23}
$$
Se fija primero $M_2$, después $\vartheta$ para que el primer miembro y el módulo de $Pf$ a distancia $h$ tengan cotas $\le\epsilon/16$, y por último las constantes de (E18). La condición de entrada sólo usa los niveles. Por tanto ni la excepción geométrica marginal del núcleo ni los fallos de puente o semieje se dividen por $p_E$.



### 11.4. Comparación en rectángulos y acoplamiento

Sea $\mathcal Y_0$ una malla de $[-D,D]$ de paso $\le h$ que incluya los extremos y tenga $M_3\le C_\vartheta D u\epsilon^{-2}$ nodos. Para un vector $a$ en esos nodos, de módulo máximo $\le 3 C_5 u$, la diferencia entre las probabilidades de $V_A\le a$ y $V_R\le a$ allí, cada una con la entrada condicionada anterior, es a lo sumo
$$
                  C T^{-\zeta}2^{M_1}/p_E .
 \tag{E24}
$$
En efecto en cada nodo de $\mathcal M$ se resta el indicador de superar o igualar el extremo superior al de superar o igualar el inferior. Al multiplicar se obtienen $2^{M_1}$ términos de la forma de (E9), pues en cada término se exige una cota inferior finita de entrada en toda $\mathcal M$ y superior de salida en $\mathcal Y_0$. Las posiciones y alturas son de módulo $\le T^\zeta$ para $T$ suficientemente grande por (E18). Se divide sólo esta diferencia de masas por $p_E$.

Codificamos ambos vectores de salida de las entradas condicionadas en cajas semiabiertas de lado $\le\epsilon/4$ dentro de un cubo de radio $2 C_5 u$, con margen respecto de (E23). Usamos intervalos abiertos a izquierda y cerrados a derecha. Se necesitan a lo sumo $(C_6u/\epsilon)^{M_3}$ cajas, con costo $2^{M_3}$ por inclusión y exclusión en (E24) para cada una. Por tanto la suma de diferencias absolutas de probabilidades es
$$
 \le C T^{-\zeta}\exp(C M_1 u+C u^{3/2}+M_3\log(C_7u/\epsilon))
 \le C T^{-\zeta}\exp(C_8 D u^2\epsilon^{-2})
 \le C T^{-\zeta/2}.
$$
 Se usó $\log(u/\epsilon)\le C u$ y se elige $c_0$ al final según $C_8,\zeta$.

En cada caja se empareja el mínimo de ambas masas mediante el producto de las dos leyes de muestra completa condicionadas a esa caja, omitiendo las de mínimo nulo. Los restos se acoplan por producto normalizado. La probabilidad de no compartir caja se acota por la última suma y la masa fuera del cubo en una de las leyes. Al conservar las marginales se pagan los fallos de (E23) una sola vez por ley, aun después de construir este acoplamiento. Por (E18) con $C$ grande,
$$
 C T^{-\zeta/2}+C(1+M_1)e^{-d_2u}\le C'e^{-c_1u}.
$$
En éxito, en cada nodo el error entre $Af$ y $Rf$ cuesta $\le\epsilon/4+2\epsilon/16$. Extender a toda la ventana por los dos módulos suma a lo sumo $2\epsilon/16$. Se obtiene (E19) al descartar los perfiles condicionados del acoplamiento. También cabe la interpolación espacial de $A$ en la rejilla física y el piso de $H^+$ en el mismo evento. En el cuadrado ampliado hay acceso entre los vértices vecinos y el error adicional por interpolación es $\le C b(h)$ porque $2/L_T\le h$ para $T$ grande. Si se usa interpolación se reduce $\vartheta$ de antemano para que ese costo quepa en el margen.


## 12. Alcances, plano y equilibrio

En (E18)–(E19) se puede permitir $|f|\le u$ en el conjunto activo. En (E22) la cota de diferencias de $g_*$ no depende de las alturas y la de los niveles de la caja sigue siendo $O_{M_2}(u)$. En §11.3 se reemplaza $D$ por $u$ en los dos aportes de altura, en los extremos y en el piso de $Y_P^0$. Basta aumentar $M_2$ desde el principio. La cantidad de nodos sigue dependiendo de la longitud $2D$ del soporte espacial, no de este nuevo techo vertical.

Para $D$ fijo y cada $m>0$, con $u=C_m\log\log T$ a $T$ bastante grande y $\epsilon=C'_{m,D}u/\sqrt{\log T}$, se obtiene (E19) con fallo $\le C_{m,D}(\log T)^{-m}$. En efecto $\log(1/\epsilon)\le(\log\log T)/2$ para $T$ grande y se satisfacen ambas condiciones de (E18) eligiendo primero $C_m$ y después $C'_{m,D}$. Esto da el mismo orden de error en medias de pruebas acotadas Lipschitz de una salida, con cualquier relleno medible en las inaccesibilidades. Con $D\le C l^b,\epsilon=l^{-j}$ y $b,j$ fijos positivos basta elegir $u=l^{2b+1}$, $T\ge\exp(l^a)$ para todo $a>5b+2+2j$ y $l$ suficientemente grande. El fallo es menor que toda potencia inversa de $l$.

Para parámetros aleatorios fijados por información exterior independiente, las desigualdades de medias se aplican en valor absoluto a las esperanzas condicionales, con la medibilidad de las operaciones que definen esas pruebas. La selección de un acoplamiento simultáneo en los parámetros no se necesita para esto. Para entradas continuas o escalonadas en particiones deterministas y restringidas a un compacto, la construcción de §11 también permite realizar un acoplamiento medible en los datos.
 En efecto se obtienen los supremos de celda por densos con los extremos que correspondan y los puntos de salto. Las leyes en cada caja se definen integrando el indicador de las restricciones medibles contra el producto de la medida de entrada y la ley del núcleo, y dividiendo por su masa positiva. En cajas con masa nula se omite la contribución. El mínimo de masas y la distribución del resto son medibles por las mismas razones. Al proyectar, cada marginal de núcleo condicionada a los datos sigue siendo su ley ordinaria.

### 12.1. Salida absoluta a partir de recta o de equilibrio

Sea $D\ge1$ y sea $F_A$ en unidades de (E1) la entrada cero o bien la entrada $B_r$ de §3 a $S=T$ y $u=0$ en la fórmula de inclinación. En el primer caso la condición física es la recta $-ri$, en particular el plano en $r=0$. En el segundo es el equilibrio minimizante de gradiente medio $r$. Para $F_R$ tomamos respectivamente cero o un browniano bilateral de varianza dos, anclado en cero. Hay constantes $C,c_0,c_1$ tales que
$$
 v_0\ge C(D^2+\log(1/\epsilon)),\qquad
              v_0^{5/2}\epsilon^{-2}\le c_0\log T,\qquad
                  0<\epsilon\le 1/2
 \tag{E25}
$$
implican un acoplamiento con
$$
      \mathbb P\{\|AF_A-RF_R\|_{[-D,D]}>\epsilon\}
                       \le C e^{-c_1 v_0}.
 \tag{E26}
$$
Los dos perfiles corresponden a su propia entrada independiente del núcleo respectivo y la salida conserva el **nivel** relativo al ancla inicial. Es una estimación distinta de (E3) para la forma reanclada, donde se obtiene una potencia de $T$. La letra $v_0$ es un parámetro de cola, independiente del flujo $v(r)$.

Tomamos $u=v_0$ en (E13), $w_0=\sqrt{v_0}$. Sobre ese evento el candidato inicial $x=0$ da piso $-C_2v_0$ en todos los destinos de $[-D,D]$. La primera cota de (E13) excluye simultáneamente todas las ofertas desde $|x|>K_0 w_0$ para una constante $K_0$ suficientemente grande, siempre que $F_P(x)\le(k/2)w_0|x|$ allí. En la recta esto es inmediato. En el browniano, para $a=2^m K_0 w_0$, $m\ge0$, basta pagar $Ce^{-c v_0a}$ por la cola del supremo en $[-2a,2a]$ al umbral $(k/2)w_0 a$.

Para el equilibrio discreto se excluyen primero los $|x|>C_3 T^{1/3}$ usando el cono hacia atrás en las $O((1+D)T^{2/3})$ filas de llegada, con error exponencial en $T$ por [001]. Se elige $C_3$ grande respecto de las unidades y de la velocidad. En las coronas anteriores hasta ese radio basta (E16) con $M'=\lceil 2aL_T\rceil+2$ y $\lambda=c_4 w_0\sqrt a$, $c_4$ pequeño para que el umbral en altura física sea a lo sumo $(k/2)w_0 a D_T$. El costo es $C e^{-c v_0a}+CT^{-\rho}$ por corona. La suma sobre $O(1+\log T)$ coronas es $\le Ce^{-d v_0}$ por (E25). Tanto para el browniano como para el equilibrio, en el intervalo de radio $D'=K_0 w_0$ el supremo del módulo de la entrada queda además acotado por $K_1v_0$ con ese mismo costo, por las estimaciones del primer radio, eligiendo $K_1$ grande.

Acoplamos las entradas por (E4) con $K=D'$ y sin deriva, o usamos cero en ambas. El costo de que difieran en más de $\epsilon/2$ en ese intervalo es $\le C(1+D')T^{-\omega_0}/\epsilon$ por Markov, que cabe en $Ce^{-d v_0}$ por (E25). Con las dos entradas ya dadas, aplicamos (E19) a una única entrada en ambas leyes, $F_R$ limitada en valor a $\pm K_1 v_0$ dentro del intervalo y $-\infty$ fuera. Tomamos allí $u=K_2 v_0$ con $K_2$ grande después de $K_0,K_1$, radio $D'$ y tolerancia $\epsilon/2$. Por la extensión vertical del comienzo del §12, (E18) se satisface a partir de (E25) disminuyendo $c_0$ al final. Esta aplicación es medible por la observación anterior y deja los núcleos marginalmente independientes de las dos entradas. Las condiciones de recorte se pueden imponer al costo antes calculado. La contracción del supremo en el perfil discreto aporta el error restante de $\epsilon/2$, lo que demuestra (E26).

En el caso de la recta física la entrada corregida de (E1) es exactamente cero. Así, para $r=0$, $AF_A$ es en cada destino la altura desde plano menos $Tv(0)$ dividida por $D_T$. En equilibrio el mismo cálculo da $[h_{j(y)}(T)-h_{i(0)}(0)+r(j(y)-i(0))-Tv(r)]/D_T$. Para $D$ fijo y todo $m>0$ en (E26) podemos tomar $\epsilon=C_{m,D}(\log\log T)^{5/4}/\sqrt{\log T}$ y obtener fallo $\le C_{m,D}(\log T)^{-m}$, fijando $v_0$ como un múltiplo grande de $\log\log T$.

### 12.2. Cambio de escala

A duración macroscópica $d=t-s\in[l^{-b'},1]$ con $b'$ fijo, se usa el tiempo físico $Td$ con fase $\{\theta+cTs\}$. La entrada transformada es $d^{-1/3} f(d^{2/3}\cdot)$, la ventana de salida se divide por $d^{2/3}$ y la tolerancia por $d^{1/3}$. Se vuelve a comprobar (E18) o (E25) en esas unidades, truncando la tolerancia superior a $1/2$ si se necesita. Los factores en los tamaños son polinómicos en $l$ y para cubrirlos basta aumentar el exponente de $l$ en la cota inferior de $\log T$ del §12. La referencia sigue la misma escala en ley. Se usa el núcleo físico sin interpolar para la composición exacta.


## 13. Adenda independiente. Potencia para lecturas conjuntas de equilibrio

2026-12-15 05:03:34 -0300, Santiago. Esta consecuencia necesita sólo (E2)–(E4) y (E9), sin usar (E13), cajas de aproximación de perfiles ni un teorema de densidades. La altura de salida incluye el nivel respecto del ancla inicial. Escribo las dos parejas
$$
 (\mathcal F_A,\mathcal Y_A)=(B_r,A B_r),\qquad
 (\mathcal F_R,\mathcal Y_R)=(\beta,R\beta),
$$
con $B_r$ de §3 a $\theta$ arbitraria, $S=T$ e inclinación cero. En cada ley el núcleo es independiente de su entrada. La uniformidad sigue siendo exterior. En la ley de BD volvemos temporalmente a la pareja $(\beta,A\beta)$. En efecto por (E4) y la demostración de (E3) podemos acoplar las dos parejas de BD en los mismos relojes con
$$
 \mathbb E\Big(\|\mathcal F_A-\beta\|_{[-D,D]}
        +\|\mathcal Y_A-A\beta\|_{[-D,D]}\Big)
                 \le C(1+D)T^{-\omega}
 \tag{E27}
$$
para $D\ge1$. Aquí se usa la comparación previa a reanclar, que ya controla la diferencia de los niveles. El acoplamiento se puede prolongar a cualquiera de las dos leyes conjuntas por distribución condicional. Todos los datos se generan en espacios borelianos estándar mediante relojes, perfiles en mallas deterministas y funciones continuas. También se puede retener la variable $B_r$ en las muestras de BD al realizar los emparejamientos finitos de abajo.

### 13.1. Rectángulos con un solo nivel de suavizado

Para cualquier lista finita determinista de posiciones de entrada $x_i$ y una lista no vacía de salida $y_j$, sea
$$
 V_P=\big((-\beta(x_i))_i,\ ((P\beta)(y_j))_j\big),\qquad
 e=(-\mathbf1_{\rm entrada},\mathbf1_{\rm salida}).
$$
Tomemos $U$ uniforme en $[0,\delta]$ independiente, $0<\delta\le1$. Para $a=(a_i)_i$, $b=(b_j)_j$, sean $f_t$ las espigas de alturas $-a_i$ en $x_i$ y $t$ en cero, y $g$ de alturas $b_j$ en $y_j$. En repeticiones se toma el mayor umbral inferior o el menor superior. Integrando el nivel $z$ en $[0,\delta)$ se obtiene exactamente
$$
 \Pr(V_P+U e\le (a,b))
       =\delta^{-1}[K(P;f_0,g)-K(P;f_\delta,g)] .
$$
El ancla de $\beta$ es cero. La cota inferior de entrada equivale a $-\beta(x_i)-z\le a_i$ y la de salida a $(P\beta)(y_j)+z\le b_j$. También sirve si se ha incluido $x_i=0$ o si no se incluyó ningún punto inicial. Así, para posiciones y umbrales de módulo $\le T^\zeta$, la diferencia absoluta entre las dos probabilidades de ortante es
$$
                        \le C T^{-\zeta}/\delta .
 \tag{E28}
$$
El precio de esta regularización en norma uniforme de todos los niveles es $\le\delta$. No se está multiplicando la constante de (E28) por la dimensión.

### 13.2. Máximos arbitrarios y vectores de tamaño fijo

Existen $\rho,\eta>0$ tales que en toda lista de posiciones de módulo $\le T^\rho$ como en §13.1 y con premios deterministas finitos $p$ sin restricción de tamaño, las dos leyes de
$$
   M_P=\max\left\{\max_i(p_i-\mathcal F_P(x_i)),
                       \max_j(p'_j+\mathcal Y_P(y_j))\right\},
         \qquad P=A,R ,
$$
satisfacen
$$
            W_1(\operatorname{Ley}(M_A),\operatorname{Ley}(M_R))
                        \le C T^{-\eta}.
 \tag{E29}
$$
No hay cota en el número de premios. Para una lista vacía en la entrada se conserva sólo la salida.

En efecto, restamos el máximo de todos los premios y tomamos $B_*=T^{\zeta/4}$, $\delta=T^{-3\zeta/8}$, $0<\rho<\min(\zeta/32,\omega/4)$. En las parejas de §13.1 el máximo en módulo de las coordenadas tiene norma $p$ a lo sumo $C_p(1+T^\rho)^2$, por (E2) y el supremo browniano, para todo $p$ fijo. En el evento de norma uniforme $\le B_*/2$, reemplazar los premios inferiores a $-4 B_*$ por ese nivel no afecta el máximo, con o sin el suavizado. En su complemento el costo medio es menor que toda potencia inversa de $T$, porque los dos máximos tras la resta del premio común quedan acotados en módulo por la misma norma uniforme más uno. Igual costo tiene limitar el máximo al intervalo $[-B_*,B_*]$.

Para un umbral común en ese intervalo los premios truncados dan umbrales individuales de módulo $\le5 B_*$. Así (E28) compara uniformemente las funciones de distribución de los máximos suavizados. En la recta se puede usar el mismo uniforme para ambos cuantiles. La media de la distancia entre ellos es la integral de la diferencia absoluta de las funciones de distribución, pues en cada nivel los dos eventos de no superarlo son intervalos iniciales del mismo uniforme. El costo de transporte sobre $[-B_*,B_*]$ queda acotado por $C B_*T^{-\zeta}/\delta$. Se agrega $2\delta$ por los suavizados y el error de (E27). Esto prueba (E29) con $\eta=\min(3\zeta/8,\omega/2)$. Se puede integrar la cota condicional en listas y premios aleatorios independientes de los perfiles y núcleos. Para restar esperanzas de máximos se pide integrabilidad o se resta primero el premio máximo común.

Para un vector de tamaño fijo $m$ en ventana fija $D\ge1$, se tiene además transporte en norma máxima de la pareja completa leída en la lista, con costo
$$
                         C_{m,D}T^{-\min(\omega,\zeta/(2m+3))}.
 \tag{E30}
$$
Aquí $m$ es el total de posiciones de entrada y salida. En efecto sea $b_0=\zeta/(2m+3)$, $B_*=T^{b_0}$, $\delta=T^{-b_0}$. Se parte $(-B_*,B_*]^m$ en $O_m(T^{2mb_0})$ cajas semiabiertas de diámetro uniforme $\le\delta$. Por (E28) e inclusión y exclusión el error en cada una cuesta $\le C2^m T^{-\zeta}/\delta$ para los vectores suavizados. Emparejando el mínimo en cada caja como en §11.4 se cubre la parte común a costo $\le\delta$.
 El costo interior restante está acotado por $C_m B_*T^{2mb_0-\zeta}/\delta\le C_m T^{-b_0}$ más el gasto de la masa exterior. Esta última contribución, incluida la eventual pareja interior de una muestra exterior, se controla por los primeros momentos en cola de las dos normas al umbral $B_*$ y por lo tanto por cualquier potencia inversa de $T$. Se deshace el suavizado, se usa (E27) y se cambia el signo de las alturas iniciales. En particular (E30) da una potencia también para las corrientes observadas en un conjunto fijo de posiciones.

### 13.3. Mejor costo funcional en equilibrio

Para todo $D\ge1$ y $p>0$ fijos existe un acoplamiento de las parejas completas tal que, con fallo $\le C_{D,p}(\log T)^{-p}$,
$$
 \|\mathcal F_A-\mathcal F_R\|_{[-D,D]}
       +\|\mathcal Y_A-\mathcal Y_R\|_{[-D,D]}
 \le C_{D,p}\sqrt{\frac{\log\log T}{\log T}}.
 \tag{E31}
$$
Se obtiene el mismo orden en primera media fijando $p$ grande. Para este resultado no se pretende comparar el plano.

Tomemos $m=\lfloor c_2\log T\rfloor\ge2$ pequeño en el sentido de elegir $c_2>0$ después, una malla regular de $m$ puntos que incluya $-D,D$ en cada columna y
$$
 \delta=C_{D,p}'\sqrt{\frac{\log m}{m}},\qquad B_*=\log T .
$$
Usamos las parejas de §13.1 con un solo $U$ compartido **dentro de cada muestra**. Salvo costo $O_{D,p}(m^{-p})$, ambas columnas tienen oscilación $\le\delta$ en cada intervalo de malla y están dentro de $(-B_*,B_*]$ incluso con la traslación de $Ue$.
 Para la cota de amplitud bastan los momentos por (E2). Para el módulo se usa reflexión sobre la malla, con $C_{D,p}'$ grande, y (829) para la salida de referencia. En la salida finita basta (E3) reanclada con Markov a umbral $\delta/4$, que cuesta $O_D(T^{-\omega}/\delta)$. El corrimiento uniforme en cada columna no afecta su oscilación.

Partimos $(-B_*,B_*]$ en intervalos iguales de longitud entre $\delta/2$ y $\delta$. En cada columna la primera casilla admite a lo sumo $C B_*/\delta$ posibilidades. Cada casilla sucesiva tiene a lo sumo nueve posibilidades dadas las anteriores si dos valores sucesivos distan $\le\delta$. Consideramos las cajas con estos índices admisibles, sin imponer a la probabilidad de cada caja ningún condicionamiento de regularidad. Su cantidad es $\le C(B_*/\delta)^2 9^{2m}$. Fuera de su unión la masa ya es $O_{D,p}(m^{-p})$. En los $2m$ ejes la inclusión y exclusión y (E28) dan por caja un error $\le C 2^{2m}T^{-\zeta}/\delta$. La suma es $\le C T^{-\zeta/2}$ para $c_2$ suficientemente pequeño.

Acoplamos las muestras completas compartiendo caja como antes y dejamos el resto por producto. En cada nodo el costo de las posiciones reales al retirar el suavizado es $\le3\delta$ cuando se comparte caja. Los módulos verdaderos de las dos muestras para interpolar entre nodos sólo se cargan una vez por marginal. En el lado de BD se añade la pareja con entrada de equilibrio por (E27), a costo de fallo $\le C_D T^{-\omega}/\delta$ al umbral $\delta$. Esto prueba (E31). La afirmación de primera media sigue por Cauchy–Schwarz y (E2), con $p\ge2$.

