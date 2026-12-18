# Segunda lectura independiente de I.1 y sus consecuencias

14 de diciembre de 2026, hora de Santiago. Lectura de las demostraciones fuente. Identifico las notas por los nombres de la tabla final y doy números de línea de esas versiones. La etiqueta I.1 corresponde a `varianza.md`. Uso la ley ordinaria estacionaria de gradientes enteros, observada en un sitio y tiempo deterministas, con relojes futuros independientes. Todas las estimaciones asintóticas son uniformes en un compacto de pendientes interiores, con una ampliación fija donde se usa una pendiente auxiliar. La pendiente es $r$, la dirección $c=v'(r)$ y $0<\inf c\le\sup c<1$. Para un camino inviable uso $H=-\infty$ en las comparaciones. Sólo empleo $H^+=0$ en ese caso para estimar momentos o trabajar con las interpolaciones especificadas.

## Dictamen

| Afirmación | Resultado de esta lectura |
|---|---|
| I.1 (3) y (4), incluida la corrección de borde | Verificadas las identidades con los insumos de extinción y momentos que se precisan abajo. La retirada del extremo remoto admite una prueba alternativa sin (CU) y sin momentos uniformes del costo total de inserción. |
| I.1 (1), (2) y (VarEntera) | Favorable bajo los insumos indicados. El exponente $2/77$ y el mejorado $1/8-\epsilon$ son correctos. La ruta original requiere estimaciones de presión y geometría que no se desprenden de las identidades. |
| Piso espacial $v/c$ sin (CU) | Verificada la deducción de (ConvexoColas) y un error característico $o(\sqrt t)$. Para el piso en primera norma de III basta el orden convexo para el valor absoluto y ese error en primera norma. |
| Fórmula con masas antes de (CU) | Hay una versión con resto de potencia si se dispone de (DifusivoLibre), (EscalaPropia), (Reloj) y de la comparación de orígenes de `mezcla.md`. No intervienen la identificación browniana, la presión cúbica ni $w_h\asymp h$. |
| (Rugosidad), (VarCorriente), (AleL), (VentL) y (RuF) | Favorable en las implicaciones revisadas de `consecuencias.md`, con las hipótesis explícitas de §5 de esta lectura. Las últimas implicaciones de campo requieren resultados adicionales de compacidad y composición. |

Esta revisión verifica los pasos indicados desde sus insumos. No certifica en bloque las demostraciones previas de la teoría de forma, la cota superior de presión, el teorema de puentes ni la compacidad del campo.

## 1. Signo, extremo final y simetría

En las dos versiones, líneas 7–47, $T_i=\eta_i-r$, $\eta_i=h_{i-1}-h_i$, $f_i=1+\eta_i^+$, $v=\mathbb E f_i$, $M=\mathbb E f_i^2$, $X_n=\sum_{i=1}^n(f_i-v)$, $Y_n=\sum_{i=1}^n T_i$, $V_n=\mathbb E Y_n^2$. Pongo $a_j=\operatorname{Cov}(f_0,\eta_j)$, $C_m=\sum_{j=1}^m a_j$, $D_m=C_m+(M-v)/2$. La masa de contacto es $M_m=v/2+D_m$, distinta de $M$.

**Inserciones.** Contrasté las líneas 49–78 de las dos versiones con `prueba_objetivo.md` 139–232 y `prediccion_bit.md` 710–736. Para $F=h_0(0),G=h_m(0)$ con ancla común previa, $Q=F-G-mr$, sean $A_i^F,A_i^G$ los aumentos al insertar en $(i,u)$, $u<0$, y $L^F=\sum_i A_i^F$. Escribo $x=A_{i+1}^F-A_i^F$, $y=A_{i+1}^G-A_i^G$ y $d,e$ para las ventajas del orden $i,i+1$ frente al inverso en $F,G$. Al deslizar la prueba hacia el presente, la contribución a $Q L^F$ de una marca real en $i$ tras Mecke es $d(Q+A_i^F-A_i^G)$ y la de una real en $i+1$ es $-d(Q+A_{i+1}^F-A_{i+1}^G)$. La suma vale $d(y-x)$. Reemplazar $Q$ por el valor sin la marca en ambos términos perdería toda la contribución.

Para $P=\sum_i\Psi(A_i^F,A_i^G)$ la diferencia por arista es
$$
 \mathcal D\Psi=\Psi(x^++d,y^++e)-\Psi(x^+,y^+)
 -\Psi(x^-+d,y^-+e)+\Psi(x^-,y^-).
$$
A horizonte finito basta truncar el soporte, contabilizando ambos vecinos de cada sitio de prueba. En la cola del cono la influencia exige al menos la distancia menos dos avances ordinarios, con cola factorial. Una o dos inserciones cambian cada altura a lo sumo en la suma de los costos locales originales por monotonía y conmutación con constantes. Con momentos locales de cuarto orden se integran los valores absolutos, también para el producto con $Q$ a $m$ fijo.

Sea $b_i'=1+\max(h_i,h_{i-1})$ en el corte, $A=b_i'+H(i,F)-F$, $B=b_{i+1}'+H(i+1,F)-F$, $\tau=1+b_i'-b_{i+1}'$. Entonces $x=B^+-A^+$ y $d=(\tau+B-\max(0,A,B))^+$, con análogos $A',B'$ para $G$. Si $x>0$, $d=\tau^+\ge e$. Si $d>e$, necesariamente $y\le0$ por saturación en $G$. En el caso $y<0$ tendríamos $A'>\max(0,B')$ y $B$ finito por $d>0$. Al permutar las colas de las dos rutas cruzadas se obtienen los cuatro accesos y $A-B\ge A'-B'>0$. Así $d\le(\tau-(A'-B'))^+=e$, absurdo. Este argumento trata también la falta de alguno de los accesos.

Con $\Phi(l)=l^+(l^+-1)/2$ y $\Psi(a,b)=(b^2-a^2)/2-\Phi(b-a)$, la diferencia $d(y-x)-\mathcal D\Psi$ es la suma orientada desde $0$ hasta $e-d-1$ de
$$
 -y+(y^+-x^++z)^+-(y^--x^-+z)^+.
$$
Para $e<d$ se resta una suma nula en $e-d\le z<0$ porque $y=0$. Para $e>d$ se tiene $x\le0$ y el sumando es $\min(x^-,y^-+z)$. Llamo $D_{0m}(i,u)$ a la suma resultante. En el presente $m\ge1$ separa las dos inserciones terminales. Sólo contribuyen $\Psi(f_0,0)=-f_0^2/2$ y $\Psi(0,f_m)=f_m/2$. Se obtiene exactamente
$$
 D_m=\int_{-T}^0\mathbb E\sum_i D_{0m}(i,u)\,du
      +\mathbb E[Q L^F(-T)-P(-T)] .
 \tag{A}
$$
Para el potencial $(b-a)^+$ se obtiene en cambio el integrando $B_{0m}=\min((e-d)^+,(x^--y^-)^+)$ y borde final de media $v$. El área continua $I_{0m}$ es $D_{0m}+B_{0m}/2$ por telescopar la regla de trapecios exacta en intervalos enteros. Ésta reproduce I.1, 190–197. El término $v/2$ es indispensable.

**Simetría.** I.1, 80–101 y 199–203, y `borde_actividad.md` 43–53. La estacionariedad del cuadrado de $\eta_0$ da $a_0-a_1=M$. La del producto $\eta_0\eta_1$ da $a_2-a_1+a_0-a_{-1}-M=0$ a causa del salto conjunto $-f_0^2$. Así $a_2=a_{-1}$. Para $j\ge2$ se anula $a_{j+1}-a_j+a_{1-j}-a_{-j}$ y se propaga $a_{-j}=a_{j+1}$ sin necesitar mezcla. En la suma $\mathbb E X_nY_n$ queda, además de $nM$, el coeficiente $2(n-j)+1$ de $a_j$ para $1\le j\le n$. Por tanto
$$
 \mathbb E X_nY_n=nM+2\sum_{m=1}^n C_m-C_n
       =nv+2\sum_{m=1}^n D_m-C_n .
 \tag{B}
$$
En $n=1$ el lado derecho es $M+C_1=a_0$. La simetría extendida erróneamente hasta $a_0=a_1$ perdería el ruido local.

## 2. Retirada del corte remoto sin (CU)

La vía original de `prueba_objetivo.md` 234–288 es correcta desde (MomentosCorte), extinción y la realización por relojes pasados de A, línea 224. Se interpola la diferencia de respuestas en primera norma con los momentos del costo total. Al aproximar $Q$ por su proyección en $(-u,0]$ se toma primero $T\to\infty$ a $u$ fijo y finalmente $u\to\infty$. Para esta vía es importante la cota de orden mayor que dos del costo total. Su mera media constante no autoriza aquel paso.

**Variante por traslaciones.** Hay un retiro más temprano para (A). Supónganse (GradExp), (LateralesExp), (Asignar) y una extinción $\mathbb E\sup_y U_y(T)\le C T^{-\zeta}$ de la respuesta a una marca, con cualquier $\zeta>0$. Son los insumos en `encaje.md` 19–23, 62–84, `conectores.md` 24 y `densidad.md` 17–23, 97–104, donde se propone $\zeta=1/12$. Del argumento de extinción sólo se usa la cota con una potencia positiva. Para $L_y=\sum_i A_i^y(-T)$ se tiene
$$
 \mathbb E L_y=v,\qquad \|L_y\|_p\le C_p(1+T),\qquad
 \mathbb E\sum_i|A_i^y-A_i^z|\le C|y-z|T^{-\zeta}.
$$
La primera igualdad también se obtiene deslizando una sola respuesta de potencial lineal, pues se cancelan los dos órdenes. Para la segunda se condiciona en el cono futuro, de tamaño a lo sumo uno más un conteo de Poisson, y se suman las normas de las actividades independientes del cono. En la tercera, tras trasladar cada inserción al origen, la suma para vecinos es la variación espacial total de su respuesta. Cada supernivel entero positivo sigue siendo un intervalo acaso vacío, por lo que la variación vale dos veces el máximo. Véase `dos_bloques.md` 47–52, 75–81.

Como $|\Psi(a,b)|\le C(1+a+b)|a-b|$, en los dos conos truncados a tamaño $4T+4$ se impone $\max f_i\le C_A\log(2+T)$ a costo $O_A(T^{-A})$ aumentando la constante. En la excepción se usa $|P|\le C(1+L_0+L_m)^2$ y Hölder. Así $\mathbb E|P|\le C m\log(2+T)T^{-\zeta}+O(T^{-10})$. Para el potencial $(b-a)^+$ basta la tercera cota sin logaritmo.

Para $R$ entero y $Q_y=\sum_{k=1}^m T_{y+k}(0)$, por traslación
$$
 \left|\mathbb E[QL_0]-\mathbb E\left[L_0\,\frac{1}{R}\sum_{y=1}^R Q_y\right]\right|
 \le C m\big(R T^{-\zeta}\log(2+T)+T^{-10}\big).
 \tag{C}
$$
Se reemplaza $L_y$ por $L_0$ en cada $\mathbb E Q_y L_y$ truncando cada $T_{y+k}$ por separado a $C\log(2+T)$. El costo restante por sitio se hace $O(T^{-10})$ por (GradExp) y la segunda norma cruda.

El promedio interior es suma de $m$ medias de bloques de largo $R$. Para cada $\varepsilon>0$ fijo, (LateralesExp) y continuidad uniforme de la inversa $r(c)$ dan
$$
 \mathbb P\left(\left|R^{-1}\sum_{y=1}^R T_{y+k}\right|>\varepsilon\right)
 \le C_\varepsilon e^{-d_\varepsilon R}.
$$
En efecto se fija $\delta$ para que las dos pendientes de encaje estén a distancia $\le\varepsilon/2$ y se pone $z=R\varepsilon/2$. En el éxito cada media multiplicada por $L_0$ cuesta en esperanza a lo sumo $v\varepsilon$. El fallo cuesta $C_\varepsilon(1+T)e^{-d'_\varepsilon R}$ por Hölder con las cuartas normas. Tomando $R=\lceil T^{\zeta/2}\rceil$, primero $T\to\infty$ con $m$ fijo y después $\varepsilon\downarrow0$, se anula (C) y el término del producto. Monotonía en (A) da la identidad entera, $D_m\ge0$ e $\int B_{0m}\,d\lambda=v$ antes de usar el régimen difusivo.

Cuando se dispone además de $\|Y_R\|_p\le C_p\sqrt R\log^{3/2}(2+R)$ para todo orden fijo, como en `momentos_espacio.md` 3–17, 41–48, el retiro tiene tasa. Se interpola $\|L_0\|_{p/(p-1)}\le C_p(1+T)^{2/p}$ entre primera y segunda norma. Con $R=\lceil T^{2\zeta/3}\rceil$ en (C) el error total del borde de (A) es
$$
 O_{K,\epsilon}\big(m T^{-\zeta/3+\epsilon}\big)
$$
para todo $\epsilon>0$ fijo y $0<\zeta\le1$, aumentando $p$ antes de $T$. Este retiro puntual o cuantitativo no prueba por sí solo la acotación uniforme de $D_m$.

## 3. Qué basta para el piso cuantitativo

Hay una vía independiente de la actividad espacial. Sean $J=J_0(t)-tv$, $Q_n=h_{-n}(0)-h_0(0)-nr$ y $t=n/c$ sin redondear. $Q_n$ tiene la ley de $Y_n$. El error es $Z=J-Q_n=h_0(t)-h_{-n}(0)+nr-tv$, de media cero.

**Comparación temporal.** Uso (ConvexoColas) de `limite_colas.md` 57–73. Comprobé el paso desde el tándem de `poisson.md` 25–96. En la arista la amplitud extra $d$ está saturada en toda coordenada con $U>0$. En la parametrización discreta de $U+d$ los niveles positivos de $U$ se recorren antes que los de $d$, aun si una de las coordenadas es nula. Al restar el segundo recorrido, las dos alturas relativas del destino $G$ antes del salto de $F$ son las de 79–85. Con $d_G\ge d_F$ la primera es menor o igual, para $z<0$ por monotonía del máximo y para $z\ge0$ por $d_G-d_F+z\ge0$. Con $d_G<d_F$, el cruce a tiempo cero da $X_G=0$ y coinciden. La diferencia hacia adelante de una función convexa es no decreciente y da el signo correcto. En el cruce por el tiempo cero sólo se retira una respuesta no negativa de $G$. La prueba con diferencia constante uno da masa total $j$ y la respuesta en la entrada, de tasa $j$, la agota al retroceder indefinidamente porque ambos óptimos salen de ella en tiempos finitos. La ecuación hacia atrás del Poisson independiente convierte la cota de generador en orden convexo. Para pasar a la recta se requiere (PromedioColas), líneas 45–55 de `limite_colas.md`, con convergencia de primeros momentos para cada desplazamiento fijo. Los tests convexos Lipschitz pasan por integrabilidad uniforme. Para el cuadrado centrado sirven sus prolongaciones por tangentes a $\pm L$, crecientes hacia el cuadrado. No se necesita un control uniforme de las segundas normas en los tándems aproximantes.

Con esta comparación a $m=0$, si $P$ es Poisson de media $tv$,
$$
 \|J\|_2\ge\sqrt{tv},\qquad \mathbb E|J|\ge\mathbb E|P-tv|.
$$
También hay una comprobación del signo de $D_m$ independiente del retiro de §2. Para $m\ge1$ se tiene $\operatorname{Var}(Y_m+J)\ge V_m+tv$. La derivada derecha en cero de la izquierda vale $M+2C_m$. En efecto por compensación el integrando es $M+2\mathbb E[(Y_m+J)(f_0(t)-v)]$, continuo en cero por continuidad derecha y momentos locales de cuarto orden. Resulta $2D_m\ge0$. Esta prueba de signo no identifica el valor de la integral de contacto.

**Error de comparación.** Si $\|Z\|_2\le\sqrt n\,e_n$ con $e_n=o_K(1)$,
$$
 \sqrt{V_n/n}\ge \sqrt{v/c}-e_n,\qquad
 V_n/n\ge v/c-O_K(e_n).
 \tag{D}
$$
Antes de (CU), en `bandas.md` 29–52 basta la primera variable de (AhorroCaracteristico). La comparación usa el origen $y-\lfloor cs\rfloor$ y, en $s=t$, da exactamente $Z$ tras traslación de los relojes. Las bandas de radio $R_s$ separadas por $4R_s$ son disjuntas. Dos máximos confinados iid a distancia $\le4a_s$ salvo excepción tienen cada uno distancia a la mediana $\le4a_s$ salvo una probabilidad a lo sumo dos veces la excepción. El centrado, las segundas normas crudas $O(s)$ y Cauchy–Schwarz fijan el desplazamiento de la mediana. Para convertir el éxito de (AhorroCaracteristico) en una segunda norma basta la cuarta norma cruda $O(t+n)$ y un fallo menor que cualquier potencia inversa. Así $e_n\le C\exp(-d\sqrt{\log(2+n)})$, como en `difusivo.md` 63–70. Esto requiere la localización y las estimaciones de bloques anteriores a las bandas. No requiere las estimaciones de contactos de tiempos arbitrarios usadas en `difusivo.md` 21–61.

**Versión más débil suficiente para la curvatura.** Para `potencia_v.md` 130–137 e `inmovilidad.md` 62–75 basta $\mathbb E|Z|=o_K(\sqrt n)$. En efecto,
$$
 \frac{\mathbb E|Y_n|}{\sqrt n}\ge
 \sqrt{\frac{2v}{\pi c}}-o_K(1).
 \tag{E}
$$
Se usa la ley normal límite del Poisson con uniformidad de primeros momentos por la cota de segunda norma. Equivale también a usar $\mathbb E|P-\lambda|=2\lambda\mathbb P(P=\lfloor\lambda\rfloor)$ a media $\lambda$ y Stirling. Las dos partes positiva y negativa reciben la mitad por centrado, incluso al invertir la orientación del bloque. Este piso no precisa interpolar con una cuarta norma. La misma hipótesis en primera norma ya da el coeficiente completo del límite inferior en (D), sin tasa prescrita. Basta usar el test convexo del cuadrado truncado por sus tangentes a $\pm L$ sobre $J/\sqrt n$ y $Q_n/\sqrt n$, con costo $2L\mathbb E|Z|/\sqrt n$. A $L$ fijo se pasa al límite normal en toda subsucesión de pendientes convergentes y luego se toma $L\to\infty$.

Si se requiere un piso $d_K\sqrt n$ para **todos** los enteros $n\ge1$, los tamaños acotados admiten una prueba uniforme. En la unidad siguiente, con probabilidad $(1-e^{-1})e^{-1}$ suena la fila cero y no suena la fila $n$. Entonces $Y_n(1)-Y_n(0)\ge1$. La estacionariedad da $2\mathbb E|Y_n|\ge(1-e^{-1})e^{-1}$ para todo $n\ge1$, que se combina con (E) a partir de un umbral uniforme. Por centrado vale también en ambos signos con la mitad de la constante. Esto justifica aplicar el piso a la longitud aleatoria de un intervalo elegido por las losas posteriores, siempre que el perfil de la entrada sea independiente de la elección. Para $n=0$ la cota es trivial.

Bajo (CU), la versión en primera norma sólo necesita que la pérdida esperada del puente a desplazamiento $n$ y duración $n/c$ sea $o_K(\sqrt n)$. En el acceso ese puente controla $Z^-$. En el fallo, la permanencia en cero da $Z^-\le tv+|Q_n|$, de costo exponencialmente pequeño por independencia de la entrada y los relojes posteriores, y por primeros momentos locales uniformes. Como $\mathbb E|Z|=2\mathbb E Z^-$, basta [F] (Pu), líneas 168–197, con una cota uniforme $\Delta_a=o(a^2)$ en la ampliación. En efecto $b=t^{-1/2}$ y $M_b=1+\sup_{z,\ b\le a\le a_0}\Delta_a(z)/a^3$ dan $M_b=o(1/b)$ separando $a$ pequeño de un intervalo alejado de cero. Luego $tM_b b^3=o(1)$ y $(M_b t)^{1/3}=o(\sqrt t)$. Con (Transporte) a potencia tres la vía de segunda norma da directamente el error $O_K(n^{-1/6})$ en (D), más fuerte para el minorante solo que el resto en (VarEntera).

## 4. Del flujo a las masas y a la varianza

**Insumos bajo (CU).** En I.1, 105–131 y 205–216, se requiere algo más que la cota de presión tomada en una pendiente. En una ampliación interior, para $2<p\le3$, supónganse la cota de potencia y las conclusiones (Pu), (EspP) de [F], líneas 168–197, 667–697. Pongo $U=t^{1/p}$, $R=\sqrt{tU}=t^\xi$, $\nu=2/(p+1)$, $R^\nu=U$. Se obtiene $\|Y_l\|_q\le C_q l^\nu$ y el mismo orden para el máximo de los módulos de los incrementos desde un origen hasta largo $l$, por subdivisión diádica en norma mayor que $1/\nu$.

A tiempo $t\ge1$, $a=\lfloor ct\rfloor$, se usa $Z_i(t)=h_i(t)-h_{i-a}(0)-tv+ra$. Para su parte negativa se aplica el puente con corte $b_*=\varepsilon/U$ y coeficiente $M_*=C b_*^{p-3}$, pues $tM_*b_*^3=C\varepsilon^p\le1$ y $(M_* t)^{1/3}=O(U)$, y se usa el argumento del fallo de §3 con normas altas. La tangente a distancia $O(1/t)$ cuesta $O(1)$ por (CU). Para la positiva y para localizar orígenes, el candidato desde $i-a+j$ queda acotado tras centrar por
$$
 U_* + C U + |h_{i-a+j}(0)-h_{i-a}(0)+rj|-(U/R)|j|,
$$
con $U_*$ el máximo de las partes positivas de los dos premios lineales centrados a $r\pm U/R$. La pérdida determinista cuesta $O(t(U/R)^2+U/R)$ por (CU), y $\|U_*\|_q=O_q(U)$ por la cota exponencial del máximo afín a parámetro $1/U$ y supermultiplicatividad. En la corona $2^k R\le |j|<2^{k+1}R$ el máximo del término de entrada tiene norma $q'$ a lo sumo $C_{q'}2^{k\nu}U$. Tras restar $2^k U$ la potencia $q$ del exceso se acota en esperanza por $C U^q 2^{k(q-q'(1-\nu))}$. Tomar $q'$ suficientemente alto demuestra $\|Z_i(t)\|_q\le C_q(1+t)^{1/p}$. El mismo cálculo con el piso del ganador da probabilidad $O_q(D^{-q})$ de que algún origen se aleje más de $DR$ para $D\ge1$. Las duraciones acotadas se incluyen por los momentos locales.

Para comprobar la cota sobre $X_l$ de I.1, 115–116, 214, y `prueba_objetivo.md` 523–532, a distancia $l$ grande se usan $s=\lfloor l^{1/\xi-\delta}\rfloor$, $\lambda=l^{-(1-\nu)+\delta}$, con $\delta>0$ suficientemente pequeño. Tanto $l/s^\xi$ como $s\lambda/s^\xi$ son de orden $l^{\xi\delta}$, porque $1/\xi=2-\nu$. En los dos extremos, la cota de origen para cada duración entera entre 1 y $s$ da confinamiento en radio $l/5$ con fallo menor que toda potencia inversa de $l$. Basta aumentar el orden antes de la unión sobre $O(s)$ tiempos y usar monotonía de la trayectoria entre enteros. Todo tramo retrocedido es óptimo con el perfil del corte. Esto alcanza para el uso de [G] (TubM), líneas 2243–2282, sin necesitar el control del tubo para radios relativos fijos.

Condicionando en todo el pasado hasta $-s$, se mantiene en cada observación el tubo de radio $l/4$ y se reemplaza el resto por copias independientes, distintas en los dos cálculos. Los productos se alteran en esperanza por menos que toda potencia inversa por los tubos y las cuartas normas. Las dos observaciones modificadas son independientes **dado el pasado**. Para cada una, los comparadores estacionarios de pendientes $r\pm\lambda$ con entradas independientes del pasado comparten los relojes futuros de esa observación. Los centros de origen auxiliares distan al menos $\kappa s\lambda-1$ del original aun comparando vecinos. El intercambio acota el gradiente y su actividad entre los de los comparadores fuera de un fallo rápido. Las medias condicionales auxiliares son $v(r\pm\lambda)$, de modo que por Jensen y Hölder la media condicional de la actividad centrada tiene segunda norma $O(\lambda)$. El producto de estas dos normas da
$$
 |\operatorname{Cov}(f_0,f_l)|\le C l^{-2(1-\nu)+2\delta},
 \qquad \|X_l\|_2\le C_\delta l^{\nu+\delta}.
$$
La separación inferior entre características es el uso crucial de (CU) en este paso. En $p=11/4$, $\nu=8/15$ y $\delta=2/165$ se obtiene $6/11$ y exponente de covarianza $-10/11$. En $p=3$ se obtiene cualquier pérdida positiva sobre $1/2$.

**Primitiva y suavizado.** I.1, 133–184, 218–241. En la ley estacionaria, sean $R_n(t)=\int_0^t(X_n-cY_n)\,du$ y $G_{n,m}=m^{-1}\sum_{q=0}^{m-1}\tau_qY_n$ para la traslación espacial $\tau_q$. Supónganse
$$
 \|Y_l\|_2\le C l^b,\quad \|X_l\|_2\le C l^a,
 \quad \|Z_i(t)\|_2\le C(1+t)^\theta,
 \qquad 1/2\le b\le a<1,\quad 0<\theta<1/2.
$$
Con $1\le t_*\le n$,
$$
 \sup_{u\le t_*}\|R_n(u)\|_2\le C n t_*^\theta.
$$
En efecto, al compensar la suma de corrientes el costo es $\sqrt{nuM}$ por ortogonalidad de martingalas de relojes distintos, pues las amplitudes se leen por izquierda. La sustitución de las corrientes por $\sum_{i=1}^n\sum_{d=0}^{\lfloor cu\rfloor-1}T_{i-d}(0)$ cuesta $Cn(1+u)^\theta$. Del otro lado
$$
 Y_n(s)=\sum_{i=1}^n T_{i-\lfloor cs\rfloor}(0)+Z_0(s)-Z_n(s).
$$
La integral de la primera suma con factor $c$ da la misma suma doble más el bloque de longitud $n$ a desplazamiento $\lfloor cu\rfloor$ multiplicado por $\{cu\}$. Ese resto cuesta $O(n^b)$ y los dos errores integrados $O(t_*^{1+\theta})$.

Se tiene $\|G_{n,m}\|_2\le C n^b$, $\|G_{n,m}-Y_n\|_2\le C m^b$ y $\|\mathcal L G_{n,m}\|_2\le C m^{a-1}$ porque $\mathcal L G_{n,m}=m^{-1}\sum_{q=0}^{m-1}(f_q-f_{n+q})$. En la regla del producto de $R_n G_{n,m}$ no hay corchete mixto. La martingala de la integral tiene media cero a tamaño fijo por cuartas normas locales, Cauchy–Schwarz y el número finito de sitios. Por estacionariedad, al dividir por $t_*$ y retirar el promedio sólo en el segundo factor,
$$
 |\mathbb E X_nY_n-c V_n|\le C\left(
 n^{1+b}t_*^{\theta-1}+n t_*^\theta m^{a-1}+n^a m^b\right).
 \tag{F}
$$

* Con $t_*=n$, $m=\lceil n^{6/7}\rceil$, $(a,b,\theta)=(6/11,1/2,4/11)$, las tres potencias son $19/22,75/77,75/77$. En (B), $|C_n|\le C n^b$ por Cauchy–Schwarz. Resulta (1) en cuanto a la igualdad con resto. El piso (2) ya se sigue de $D_m\ge0$. La cota superior puntual se cita en `prueba_objetivo.md` 1146–1162 y la cota de presión cúbica en 1187–1194.
* Aun sin la potencia tres, $p=11/4$ permite tomar $b=8/15$, con $a=6/11$, $\theta=4/11$. Con $t_*=n$ y $m=\lceil n^{5/6}\rceil$ se obtienen $148/165,65/66,98/99$. Así la fórmula con resto $O_K(n^{-1/99})$ y el minorante siguen vigentes. Este cálculo aislado no da la acotación uniforme de $D_m$.
* Con $b=1/2$ y $a=1/2+\epsilon$, tomar $t_*=n$ y $m=\lceil n^{1/2+\theta}\rceil$ en (F) da $o(n)$ si $\epsilon<(1/2-\theta)/2$. Esto vale también antes de (CU) tomando $\theta=\Theta<1/2$ de `escalas.md` 27–45, el tránsito de `inmovilidad.md` 12–29 y las dos cotas de bloques de `difusivo.md` 3–9 y `mezcla.md` 3–14, 55–69. La última se obtiene con $B=l^{1/2-\gamma}$, $a_*=B^\gamma$ y pendientes $r\pm a_*/B$. La comparación de orígenes allí usa los radios relativos y (EntreDos). El cuadrado de $a_*/B$ es $l^{-1+3\gamma-2\gamma^2}$, suficiente al sumar. Sólo se necesita que $\gamma>0$ pueda tomarse arbitrariamente pequeño. La aplicación del mismo cálculo en `forma/contactos.md` 57–83 sólo requiere la primitiva y $\epsilon<1/2-\Theta$.

**Cota superior alternativa.** Cuando $V_n\le Cn$ y (F) da $O(n)$, (B) implica $\sum_{k\le n}D_k\le Cn$. Para pasar a $D_n$ individual sirve la desigualdad triangular de `contactos.md` 15–21, 28–60, de prueba determinista. En sus símbolos $X_a=x_a^-$ y $W_a=X_a+d_a$. Si la contribución para $a<e$ es positiva, $X_a>0$ y $d_e>d_a$. Un origen ganador del valor con la inserción derecha hacia $b$ intermedio es $\le i$ o $\ge i+1$. Intercambiar su cola con la ruta de $i$ hacia $a$ o la de $i+1$ hacia $e$, respectivamente, da $X_b\ge X_a$ o $X_b+d_b\ge X_e+d_e$. Para $r'=d_e-d_a$, $s'=d_b-d_a$, en el primer caso la lista $be$ cubre el comienzo de $ae$ hasta longitud $\min(r',(r'-s')^+)$ y $ab$ paga el resto con $X_a$. En el segundo, $X_b\ge X_e+r'-s'$. Si $0\le s'\le r'$, se cubre primero $[0,r'-s')$ con $be$ y luego el resto con $ab$ trasladando el índice por $r'-s'$. Si $s'<0$ basta $be$ y si $s'>r'$ se traslada $ab$ al intervalo $[s'-r',s')$. Al integrar queda $D_n\le D_k+D_{n-k}$. Luego
$$
 (n-1)D_n\le 2\sum_{k<n}D_k\le Cn \qquad(n\ge2).
$$
En $n=1$ bastan los momentos locales. Esta deducción evita invocar (ActividadAcotada) como insumo separado si ya se conoce la cota difusiva por otra vía. No sustituye la prueba de los momentos difusivos cuando dependen a su vez de una cota sobre la actividad.

**Mejora del resto.** Con los $D_k$ uniformemente acotados y $b=1/2$, por simetría y sumas parciales $|\mathbb E X_n T_j|\le C$ para todo $j$. Cada desplazamiento de $q$ filas del segundo bloque cuesta $O(q)$ en la esperanza mixta. En el término cuadrático el costo exacto con signo es $-\|\tau_qY_n-Y_n\|_2^2/2=O(q)$. Se cambia así el último sumando de (F) por $m$. A $a=6/11$, $\theta=4/11$, $t_*=n$, $m=\lceil n^{15/16}\rceil$ resulta el resto relativo $O(n^{-1/16})$. A $a=1/2+\epsilon$ se puede tomar
$$
 t_*=n^{5/(6-2\theta)},\qquad m=\lceil n^{(2+\theta)/(3-\theta)}\rceil.
$$
Ambos exponentes son menores que uno. Tras dividir por $n$, el error es $O_{K,\epsilon}(n^{-(1-2\theta)/(3-\theta)+\epsilon})$. A $\theta=1/3$ se recobran $15/16$, $7/8$ y (VarEntera). A $\theta=\Theta$ queda una potencia estricta sin (CU). Si además se verifica la comparación de masas a tamaños entre $n$ y $2n$ con pérdida $O_p(\log^{-p-2}(2+n))$, sumar en la serie diádica y después comparar cada entero con el diádico inferior da $M_n\to M_\infty$ uniformemente. El promedio de Cesàro hereda el resto $O_p(\log^{-p}(2+n))$ al separar $k<\sqrt n$. Entonces $\chi=2M_\infty/c\ge v/c$, como en `browniano.md` 7–46. El paso de comparación de masas requiere su propia prueba. En `forma/browniano.md` 31–42, 87–99 hay una vía de identificación de la varianza por convergencia de momentos que prescinde de (VarEntera).

## 5. Alcance de las consecuencias

**Perfil y corriente.** `OSBD_2_varianza.md` 186–192, `consecuencias.md` 5–32. Para la interpolación del perfil $B_n(k/n)=(h_k-h_0+rk)/\sqrt n$, basta $\|Y_m\|_q\le C_q\sqrt m$ a todo orden fijo y el piso uniforme. En una celda $d\sqrt n\le\sqrt d$ para $d\le 1/n$, y en dos o más se separan fragmentos extremos y bloque entero. Se obtiene ajuste por Kolmogórov e integrabilidad uniforme de los cuadrados. Para todo límite a $r_n\to r$ las segundas normas al cuadrado están entre $(v/c)|x-y|$ y $C|x-y|$. La primera norma se acota por abajo interpolando con la cuarta o usando (E). La media cero y Cauchy–Schwarz dan probabilidades positivas uniformes para los dos signos por separado. Esto no implica independencia de incrementos.

La comparación temporal tiene el signo $B_n(-cs)$ porque $h_{-m}-h_0-rm=\sum_{i=1-m}^0 T_i$. Con (Transporte) de I.1 a potencia tres, la unión sobre tiempos enteros da error $O(n^{-1/6+1/q})$ en norma $q>6$. La monotonía de la corriente y los momentos locales en una unidad, junto con la interpolación espacial, añaden $O(n^{-1/2+1/q})$. Una norma objetivo menor se controla con una mayor. Para tiempos negativos se traslada el instante inicial al mínimo de la lista, luego se resta la lectura en el antiguo origen. La equivalencia en ley con [G] 1811–1818 respeta esta distinción entre realización y distribución. Para $m=\lfloor ct\rfloor$ el error de varianzas en (VarCorriente) cuesta $O(t^{5/6})$ antes de normalizar, por el producto de $O(\sqrt t)$ y $O(t^{1/3})$. Al volver a (VarEntera), $m/(ct)=1+O(1/t)$ y el resto de potencia domina. Sin (CU), (D) y la cota difusiva bastan para el equivalente con error $o(1)$ cuando se dispone de la versión correspondiente de (VarEntera). Para la convergencia conjunta con el perfil en tiempos positivos sin (CU), con ahorro subpolinómico en el transporte, se prueba primero el ajuste por los momentos difusivos de los incrementos y luego la coincidencia en el límite en cada malla fija.

**No degeneración del campo.** `consecuencias.md` 34–65, [G] 2650–2750, 2885–2933. Verifiqué la deducción desde las cotas de incremento, localización y puentes citadas. En la transferencia de (IncL) a la interpolación se suma $2^{-j(1/16-4/q)}$ con $q>64$, y en el último nivel el cociente escala de puente sobre tolerancia es $O(T^{-1/120})$. Una unión sobre $O(T^4)$ pares discretos exige $Q>480$. La composición se pasa primero con máximo en compacto, luego se usa (LocBl) para cada corte racional y (ColL) para alcanzar el máximo y extender por continuidad. La independencia corresponde a los interiores temporales disjuntos. No he vuelto a demostrar en esta lectura las hipótesis (IncL) y (LocBl).

Si el límite fuese determinista, la invariancia por traslaciones lo reduce a $K_s(z)$. Con la forma reescalada $q$ de `consecuencias.md` 43–53, el error $O(s^{1/3})$ en (FormaL) tiene constante independiente de $s,z$ después del límite a puntos fijos. Componer $n$ tramos idénticos da $K_s(z)\le-sq(z/s)$. Toda desigualdad estricta implica un mínimo positivo del defecto respecto de la tangente en $z$, por continuidad y la cota inferior $(u-z)^2/(2\Gamma s)$. Sumar en una partición óptima da una pérdida lineal en $n$, imposible. Para el campo rígido resultante, en equilibrio desde el origen el competidor cero y la media cero dan convergencia de la altura centrada normalizada a cero en primera norma. El competidor a $\lfloor T^{2/3}\rfloor$ da $\mathbb E X(1)^+\le s q(-1/s)\le1/(2\kappa s)$ para todo $s$ fijo, contradicción al crecer $s$. Basta el piso de primera norma. El fallo de acceso se descarta antes de tomar el límite, con los momentos y su probabilidad exponencial.

**Ventana de presión.** `consecuencias.md` 67–104. La negación del enunciado uniforme permite ventanas $A_b\to\infty$ y cocientes superiores $\epsilon_b\downarrow0$ a lo largo de una sucesión con $A_b b\to0$. Para $B=l_b/b$, $T=B^3$ y $l_b\to\infty$ lento, por convexidad $T\Delta_{\theta/B}\le\theta\epsilon_b l_b^2\to0$ a $\theta$ fijo. El centrado dual exacto cae en la ventana para cada cuádrupla fija. Se pasa al límite en la cota exponencial y después $\theta\to\infty$, por lo que el déficit frente a la forma es no negativo simultáneamente por continuidad. Si es positivo en una caja con probabilidad $\pi>0$, un óptimo de déficit $\le\delta n$ obliga a variación total $O(n\sqrt\delta)$ del desplazamiento respecto de la recta. El redondeo con tolerancia $a_0/2$ y paso $a_0/4$ consume $\ge3a_0/8$ por cambio. El conteo $2^m\binom{n+m}{m}$ para $m\le C n\sqrt\delta$ cuesta $\exp(o_{\delta\downarrow0}(1)n)$, menor que la ganancia de Chernoff en cada lista determinista. Descontando los cambios, quedan al menos $\pi n/4$ defectos de tamaño $h$, contradicción para $\delta$ pequeño por (FormaL). No se condiciona en una trayectoria óptima. Las secantes de $P(b,\cdot)$ de paso $b$ y la cota cúbica en una ampliación dan Lipschitz $O(b^2)$ para $\Delta_b$. El agujero en la ventana asegura el límite superior casi por doquier, incluso a lo largo de una sucesión fijada, sin forzar un inferior central para toda pendiente.

**Ruido de los relojes futuros.** `consecuencias.md` 106–151. Los predictores tienen el signo correcto, pues $h_{-m}(0)-h_0(0)$ se estima por $rm+J_{-m}(-m/c,0]-vm/c$. Si la varianza condicional media de la corriente fuera $o(T^{2/3})$ en una subsucesión, dos futuros independientes desde la misma entrada coincidirían en altura centrada normalizada en segunda media. El segundo campo de precios es independiente del primer valor y del perfil. Por ello en el límite, para racionales $z$, el supremo esencial de $\mathcal L(-z,0;0,1)$ está dominado por $Y-X(-z)$ casi seguramente. Es finito al ser la cota aleatoria finita e independiente del campo. Su opuesto $D(z)$ es no negativo por centrado. De $Y-X(-z)+D(z)\ge0$ y la análoga en $w$ se obtiene
$$
 d\sqrt{|z-w|}\le\mathbb E|X(-z)-X(-w)|\le2(D(z)+D(w)).
$$
Así una sucesión minimizante permanece acotada y todo punto límite $z_*$ da $D(z)\ge d\sqrt{|z-z_*|}/4$. Las traslaciones y la continuidad dan la restricción simultánea para los tramos unitarios.

El control $\mathbb E e^{U_{i,j}}\le C e^{-d(j-i)^2}$ se obtiene a $i,j$ fijos con la tangente dual y la pérdida cuadrática, admitiendo $O(|j-i|)$ por los dos bloques unitarios. El máximo sobre destinos de la recta auxiliar se prolonga con una losa independiente a un destino fijo próximo a la característica auxiliar. El puente desde el destino elegido en la primera losa cumple el piso de costo $CB$ con probabilidad condicional al menos $1/2$ por (Pu), y la presión exponencial de la recta prolongada cuesta $2T\Delta_{1/B}=O(1)$. Para pasar al límite se trunca la exponencial y se descarta el fallo de acceso antes de retirar el truncamiento. Después se suma sobre las etiquetas enteras, usando independencia entre losas.

Para un óptimo a desplazamiento $nw$, $0<|w|\le1$ fijo, se obtienen con probabilidad tendiente a uno las cotas de los promedios de $u_l^2$ por una constante y de $|u_l-z_*|^{1/2}$ por $C w^2$. Hölder con pesos $2/3,1/3$ fuerza $|w-z_*|\le C |w|^{4/3}$, imposible al acercarse a cero. El traslado de este minorante a $K_m$ usa $T=m/(c+\varepsilon)$ y la proyección sobre el pasado y los relojes de filas $\le-m$ a todo tiempo. Esta información contiene la trayectoria bilateral de entrada por causalidad unilateral y la realización por relojes pasados. La restricción del origen a $[-m+1,0]$ cambia la proyección en segunda norma menos que toda potencia inversa por el control de orígenes a desviación $\varepsilon T$. La ley de varianza total da entonces $\mathcal V(T)\le K_m+O_q(T^{-q})$. Es un resultado promediado sobre la entrada.

## 6. Decisión para el grafo de la prueba

1. Para el piso que se usa en la demostración de curvatura elegir (ConvexoColas) más (AhorroCaracteristico), fórmulas (D)–(E). No emplear (CU), (IB) ni las consecuencias de campo. Si sólo se necesita primera norma, basta la comparación con el valor absoluto del Poisson.
2. Para la identificación del coeficiente existen dos rutas. Con la comparación de masas y las hipótesis de (F) se puede identificar la varianza sin la identificación browniana previa. Con la prueba del perfil de III se puede pasar por convergencia de momentos sin la fórmula con resto de I.1.
3. Si se omite la tasa en la retirada del corte remoto, la identidad (A) con $m$ fijo basta para identificar cada masa. El control de errores uniformes en $m$ y el reemplazo del peso de contacto contra funciones del perfil son tareas distintas. El signo o la acotación de las masas no bastan para la convergencia de sus medias, para la factorización ni para la ley de la semilla.

## 7. Versiones leídas

Fechas locales de modificación en Santiago, con SHA-256 del contenido de cada fuente de prueba. Rutas desde la raíz.

| Fuente | Fecha local | SHA-256 |
|---|---|---|
| `OSBD_2_varianza.md` | 2026-12-13 16:23:50 -0300 | `522db04e76f312d006b5938cb7fb3acda97641375b92276438be88413044fc9c` |
| `avances/objetivo_2/varianza.md` | 2026-12-13 16:41:47 -0300 | `58c822c68ea19fe469ca784dbf17554ddb04b48bc911ccc5740b5b271f16bead` |
| `avances/objetivo_2/consecuencias.md` | 2026-12-13 16:45:56 -0300 | `e446e9b6bb401f6b9555982e3757732d98c35f52c349a19e4e38155991ef64da` |
| `avances/prueba_objetivo.md` | 2026-12-13 16:11:21 -0300 | `7aee037f6303ef625d33f477aef0583e097a15064e3c36035fb7d0b648c66991` |
| `avances/prediccion_bit.md` | 2026-12-13 16:08:41 -0300 | `ae9b6d301cbbb3ebb554625940809be373de2e1413edcc8da52d9edd04171587` |
| `avances/borde_actividad.md` | 2026-12-13 10:36:38 -0300 | `653bb0b97c5b45efc881f92c2ceb275a18b8d918104fc7087d32674e45611da8` |
| `avances/objetivo_2/contactos.md` | 2026-12-13 17:13:15 -0300 | `c276975949f18464f802f0ef25b7f60dabb817973ef171552666779e276a03ef` |
| `avances/objetivo_2/browniano.md` | 2026-12-13 21:10:03 -0300 | `3cb7f390c5d9f2dedd17420553a305a978d9fe22592f8773484789ccb7497aa0` |
| `notas/A/OSBD_integrabilidad_bulk.md` | 2026-12-12 18:36:08 -0300 | `0ee03802ef56c913eb9dccceeb131bc878d53747e5b022954ef9f3be946dd197` |
| `notas/F/OSBD_Bernstein_apertura.md` | 2026-12-12 18:36:08 -0300 | `f9f0033dcfd40ca4e2480600b81e59afe80a9ef5c6e2cd7884f4a2cb77160ecb` |
| `notas/G/OSBD_RepQ_mejora_polinomica.md` | 2026-12-12 18:36:08 -0300 | `4c3522746b7ad563c730bf0e3bb303b169d20a1a81d6444fb2e99cd5bd708079` |
| `avances/objetivo_2/forma/poisson.md` | 2026-12-13 23:40:06 -0300 | `669cca7bf0230a086590cd08389aebc14b61a550ec8485ae14b76c91245edfb3` |
| `avances/objetivo_2/forma/limite_colas.md` | 2026-12-13 21:30:53 -0300 | `e0074de208a575f187541ca9c281b07faec482e9d14d45867b2c9268817abcbb` |
| `avances/objetivo_2/forma/conectores.md` | 2026-12-13 21:34:40 -0300 | `144225f6a4723edf7619a14a86f16d6901a28bd7527dacb4a3d2417dffa21312` |
| `avances/objetivo_2/forma/encaje.md` | 2026-12-13 21:46:53 -0300 | `4bc97e36d6e365bb1bf5bb04a7de0496d63acd34a09d672db325e6b142075ed9` |
| `avances/objetivo_2/forma/densidad.md` | 2026-12-13 21:51:06 -0300 | `ecdaedf2562a14000b33e0d1a9a1253470ae46a12dee2161b6487cfbec7e9124` |
| `avances/objetivo_2/forma/dos_bloques.md` | 2026-12-13 23:31:07 -0300 | `9b14d01745efaf160e316900a519a95332824ce62c3bc7beb650952fcd9577d5` |
| `avances/objetivo_2/forma/momentos_espacio.md` | 2026-12-13 22:05:04 -0300 | `89e70757d0cc8e8782227839ff48aa1d5aaa52ec8a852a83df297ef84572e9bb` |
| `avances/objetivo_2/forma/orden.md` | 2026-12-13 22:31:07 -0300 | `9c958e85d965ce308e9778cb87cf59802ab6ad6e826f4bb041fc02552698a8cd` |
| `avances/objetivo_2/forma/bandas.md` | 2026-12-13 22:31:35 -0300 | `c1f2a5c5bc97894f45c68651c1c537d3ddb817a5d6aad5db9d0524c9e2772cab` |
| `avances/objetivo_2/forma/difusivo.md` | 2026-12-13 22:41:07 -0300 | `028a437bd4957c861413b60c2eaac9fac04aceb9a63b2465d9a9bf82b46c0bff` |
| `avances/objetivo_2/forma/potencia_v.md` | 2026-12-13 22:44:18 -0300 | `b084356abe480c047822bfee72a0b4d0354b42341a762ab45d6639c2bfbdde03` |
| `avances/objetivo_2/forma/inmovilidad.md` | 2026-12-13 22:51:55 -0300 | `d9eb4e8520842e303bfc252b1388734eafbe1e9fe75d877deb9e0e3e0d0aee14` |
| `avances/objetivo_2/forma/escalas.md` | 2026-12-13 22:55:34 -0300 | `f3f338a66790d4be63cc30ea566f0068fe909527ae7b410b98ca7f784c8aa356` |
| `avances/objetivo_2/forma/mezcla.md` | 2026-12-13 23:01:10 -0300 | `77e5c985894014df7da86d0a8b330e031b075978bf389a7f05cae547d3aa6e74` |
| `avances/objetivo_2/forma/contactos.md` | 2026-12-13 23:05:29 -0300 | `e6c88bf2828441a9333095afe8407c50adb503435c9761bcdb6daf315d0506ca` |
| `avances/objetivo_2/forma/browniano.md` | 2026-12-13 23:32:23 -0300 | `344ed0f16f3154e187ba072526a048b940792a816bf4791feeb130a16e19d938` |
