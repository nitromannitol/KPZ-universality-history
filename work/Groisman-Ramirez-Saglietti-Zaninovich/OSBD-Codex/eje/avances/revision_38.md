# Revisión adversarial de la probabilidad de intervalo

**13 de diciembre de 2026. Dictamen favorable a [38, (1)](38_probabilidad_intervalo.md)**, SHA-256 062889183f467e6a15abf45cd0509ade8e4788b102e63fa8f02c4adc5a9957c4. Verifiqué el umbral polilogarítmico de filas, las coordenadas de las dos mitades, la localización, el ensayo de una ventana y el paso a la hoja. La aplicación usa [30, (1)–(6)](30_caras_brownianas.md) y [31, (1), (2), (6)](31_pisos_en_el_maximo.md) con la ley de líneas de [28, §1](28_suavizado_browniano.md). Uso las pruebas anteriores para las identidades estacionarias y los costos de pisos. Examino aquí su dependencia en el número de filas. Las referencias a DOV son a Dauvergne, Ortmann y Virág, *The directed landscape*.

En §§1–4 verifico [38]. **Los §§5–7 son una propuesta adicional para revisión independiente.** Con varias ventanas obtengo una cota lineal $Cu$ y un umbral de filas absoluto. En particular propongo una cota uniforme de densidad para el máximo frente a dos perfiles arbitrarios en los compactos indicados.

## 1. Centro, cambio de escala y corte

Fijo el par de perfiles y el umbral, conjuntamente independientes del ambiente si son aleatorios. Basta condicionar en los tres. Sea $t_0$ el tiempo de referencia del enunciado y sean $X=(x-x_*)/t_0$, $Y=(y-y_*)/t_0$. La traslación y el escalamiento del ambiente dan como campos
$$
 P_m(x,y)\ \stackrel d=\ \sqrt{t_0}\,\widetilde P_m(X,Y)
 -m^{2/3}(1-\sqrt{t_0})^2
 +2m^{1/3}(\sqrt{t_0}-t_0)(Y-X).
$$
La recta se absorbe en los perfiles, separando los dos argumentos. Los cambios de coordenadas llevan ambos soportes a $[-1,1]$ y al dividir las alturas por $\sqrt{t_0}$ la anchura pasa a $u/\sqrt{t_0}$. Basta el caso de soportes en ese compacto. Se pueden ajustar constantes para anchuras separadas de cero. En lo sucesivo vuelvo a usar $f,g,u$ para los datos reducidos.

Escribo $m_1=\lfloor m/2\rfloor$, $m_2=m-m_1$, $t_j=m_j/m$, $b_j=t_j^{1/3}$. El corte es el salto de la fila $m_2+1$ a la $m_2$, en el instante $t_1+2zm^{-1/3}$. La composición entre filas distintas de [DOV, Lema 3.2, p. 19](https://arxiv.org/pdf/1812.00309#page=19) da la suma de dos caras independientes bajo el máximo. En la ventana donde todos los tiempos son admisibles se pueden escribir
$$
 \begin{split}
 H(z)&=\sup_x\{f(x)+b_1 P^{(1)}_{m_1}(x/b_1^2,z/b_1^2)\},\\
 C(z)&=\sup_y\{g(y)+b_2 P^{(2)}_{m_2}(-y/b_2^2,-z/b_2^2)\}.
 \end{split}
$$
Las filas de la segunda parte se invierten junto con el tiempo. El factor vertical es $m^{1/6}\sqrt{t_j}/m_j^{1/6}=b_j$, el centro constante de cada parte es $2b_jm_j^{2/3}=2t_jm^{2/3}$ y los lineales suman $2m^{1/3}(y-x)$. Para el máximo global se conservan las restricciones de tiempos sobre cada argumento. La maximización se alcanza por semicontinuidad superior y compacidad de los soportes y de las listas de saltos admisibles. La medibilidad con perfiles aleatorios se entiende como en [28, §1], por hipógrafos.

## 2. Uniformidad en las filas

Uso $N$ grande, $L=\log(2+N)$, y $K$ para factores acotados por $CL^c$ con potencias fijas. En este apartado $m$ puede ser el número de filas de cualquiera de las dos caras.

**Comparación estacionaria.** Los §§2–3 de [30] son identidades para cualquier número finito de filas con las derivas ordenadas. La positividad de las derivas físicas y el orden de los tiempos en el compacto exigen $m^{1/3}$ suficientemente mayor que $D+1+K_0$. En [30, §4] se puede tomar $D=C(1+K_0+L^2)$ con $C$ suficientemente grande. Para $d=x-y$, $t=1-2dm^{-1/3}$, la forma con deriva es
$$
 \eta d-4d^2/(1+\sqrt t)^2,\qquad \eta=\pm D .
$$
En $d=\eta/2$ es $\ge D^2/5$ para $Dm^{-1/3}$ pequeño. En el lado descartado $\eta d\le2DK_0$. En $1/2\le t\le2$ se tiene $m^{1/3}|\log t|\le C|d|$. Como en [revisión de 30, §3](revision_30.md), los errores superiores se absorben por la mitad de la penalización cuadrática y $C'(1+L^2)$. Cotejé [DOV, Teorema 2.5 y Proposición 2.7, p. 16](https://arxiv.org/pdf/1812.00309#page=16). Los dos controles valen uniformemente en las filas. El segundo es simultáneo en el tiempo y se aplica al proceso invertido para una salida fija.

Fuera de esa zona, al dividir el término lineal y los dos errores por $m^{2/3}(1+t)$ se obtiene la cota
$$
 C\left(\frac D{m^{1/3}}
    +\frac{L+\log(2+m)}{\sqrt m}
    +\frac{L^2+\log^{2/3}(2+m)}{m^{2/3}}\right).
$$
Se usan $|d|\le m^{1/3}(1+t)/2$ y la acotación de $\sqrt t\log^{2/3}(1+|\log t|)/(1+t)$ para $t>0$. En $t=0$ el incremento libre es cero. La cota se hace menor que una constante pequeña simultáneamente para todo $m\ge C L^c$ con $c$ grande, pues las potencias de logaritmo de $m$ divididas por potencias positivas de $m$ son eventualmente decrecientes. El ensayo puntual, el orden para todos los perfiles y el §5 de [30] no exigen otra tasa en $m$.

**Pisos.** En [31, §2.1] la convergencia y separación de [DOV, Teorema 2.1, p. 15](https://arxiv.org/pdf/1812.00309#page=15) sólo fijan una masa positiva en un intervalo fijo separado de cero y dos cuantiles para la primera brecha a tiempo uno. El umbral de filas para ello es absoluto. La densidad $x^2 F_m(x)$ con $F_m$ logcóncava da la cota cúbica para umbrales arbitrariamente pequeños y la logconcavidad de la supervivencia da una cola exponencial uniforme. Estas dos cotas provienen de la ley finita. Los tiempos físicos quedan en $[1/2,2]$. Para dos puntos a distancia $l\le2$, la interpolación angular de matrices usa $m^{1/6}\theta\le C\sqrt l$ y el cambio de centrado cuesta $C(1+K_0)l$. Ninguna malla requiere que $l$ exceda una escala mínima ligada a $m$.

El resto de [31] usa puentes exactos a tiempos interiores, las oscilaciones anteriores y la comparación estacionaria. Las excepciones pueden elegirse con potencia mayor que $4B$ y el margen necesario para las uniones si $r\ge N^{-B}$. Las desintegraciones no condicionan a un acierto de los auxiliares estacionarios. No interviene la convergencia en variación total de [28].

El cambio $h(z)\mapsto b h(z/b^2)$ preserva la varianza dos por unidad y divide las derivas por $b$. Se conservan el orden de incrementos, la recursión de últimos saltos y la ley de puentes. En las unidades de la cara probada, un horizonte fijo se modifica por $1/b^2$ y el umbral vertical por $1/b$. Con $b$ en un compacto de $(0,\infty)$ las constantes de [revisión de 31, §6](revision_31.md) son uniformes, tomando el horizonte corto por debajo de la mitad del menor disponible. También se puede cubrir una longitud acotada por intervalos de longitud $\le2$ para las oscilaciones. Se aumenta $B$ en uno si hace falta y para $r/b\ge1$ basta la cota uno. Para la otra cara sólo se necesitan los dos movimientos menores de [30, (4)] en las mismas coordenadas. Esto verifica el uso conjunto de [31, (6)] a $m_1,m_2$ finitos.

## 3. Localización y prueba fallida en una ventana

Escribo $Y=H+C$ y $\Lambda=\log(2+1/u)$. En el par diagonal $(x,y)=(d,d)$, trasladar el tiempo inicial a cero deja una duración uno. El tiempo relativo del corte es $t_1+2(z-d)m^{-1/3}$. La función del corte, salvo constantes y el factor vertical, tiene ley de suma de dos primeras líneas independientes, una invertida. En [DOV, Lema 9.3, p. 47](https://arxiv.org/pdf/1812.00309#page=47) el control es para todos los cortes óptimos a la vez y uniforme en el número de filas. En nuestras unidades el radio correspondiente a su parámetro $R$ es $R\min(t_1,t_2)^{1/3}/2$. La cola $Ce^{-cR^{3/4}}$ permite elegir
$$
 A=C_0\Lambda^{4/3}
$$
para localizar los cortes de las dos diagonales extremas en $[-A,A]$ salvo $O(u^{10})$.

La monotonía en ambos extremos de los tiempos de salto de la trayectoria derecha es determinista por [DOV, Lemas 3.5–3.6, pp. 19–20](https://arxiv.org/pdf/1812.00309#page=20). Se puede tomar la pareja de entradas ganadora y escoger su trayectoria derecha entre los dos controles diagonales. Esto da un máximo global en la ventana sin exigir unicidad. En $W=[-A-10,A+10]$ todas las entradas son admisibles para ambos grupos por el umbral de filas de §2.

Para una celda determinista $I$ de longitud $r^2$ sea $J=[a,e]$ su ampliación por $r^2$ a cada lado. Defino $G_I$ como el acierto de la primera cara en [38, §3], con margen $D_*r$ para una constante grande fija. Por [31, (1)], si $U=H-A_1$ aumenta, hay un punto de $J$ con $H=X_2$. Con $U$ constante, un fallo de la cuerda implica en algún punto
$$
 \min(A_1-A_2,H-X_2)\le D_*r+\operatorname{osc}_J A_1 .
$$
La oscilación es $\le Kr$ salvo fallo arbitrario, por §2. La presencia de un máximo global en la celda da el ensayo bilateral de [31, §1], pues el horizonte de una unidad cabe en $W$. Los dos testigos pertenecen a $J$ de longitud $3r^2$, con los márgenes de [31, (6)]. Por esa cota,
$$
 \Pr(G_I^c,\ \text{hay un máximo global en }I)\le Kr^4
$$
para $N=1/u$, $r\ge u$, $r$ pequeño. La probabilidad se refiere a la ley original. La suma sobre la cobertura cuesta $Kr^2$.

## 4. Una ventana que pasa y límite

Se fija la segunda cara completa y, en las líneas ordenadas de la primera, el exterior de la línea superior incluidas las puntas y desde la segunda línea en adelante todo el ambiente. Esto fija $X_2$ y $U(a)$ porque todas las entradas preceden a la ventana y un camino terminado en la segunda línea no ha visitado la primera. La prueba de la cuerda es exterior y la constancia equivale a $A_1\ge X_2-U(a)$ en $J$. Así, dadas la información exterior y $G_I$, el puente de la primera línea está condicionado por los dos pisos. La probabilidad de rechazo bajo el puente libre es a lo sumo $\exp(-D_*^2/3)$ por reflexión con varianza dos y duración $3r^2$. Para una cota superior de probabilidad se puede usar el puente libre con factor dos, poniendo $H=A_1+U(a)$ también en los rechazos.

Sea $B$ el puente libre centrado, con la cuerda restada. Si $l,h$ son las puntas de $I$, entonces
$$
 Z=\tfrac12(B(l)+B(h)),\qquad
 \operatorname{Var}Z=r^2,\qquad \operatorname{Cov}(B(z),Z)=r^2
                         \quad (z\in I).
$$
Se sustituye en la covarianza $2(\min(s,t)-st/(3r^2))$ en tiempos desde $a$. Por gaussianidad, $Z$ es independiente de $V(z)=B(z)-Z$ en toda la celda. Como $V(l)+V(h)=0$, $V$ se recupera de los incrementos de la celda. Se confirma la varianza condicional de [38, §4]. Dado $V$, el máximo local es una constante más $Z$, con costo de intervalo $\le Cu/r$. Se descartó la exigencia de máximo global antes de esta comparación y se usa la cota sólo para la probabilidad del acierto junto con el ensayo de intervalo. Sumando en las celdas, el costo total es $\le K(r^2+u/r^3)+O(u^{10})$ y $r=u^{1/5}$ da [38, (1)].

Para la hoja, [DOV, Teorema 1.3, pp. 3–4](https://arxiv.org/pdf/1812.00309#page=3) usa el mismo centro lineal de [28, (1)] y da convergencia uniforme sobre compactos en ley. Para perfiles fijos basta la continuidad Lipschitz del máximo en el núcleo y el teorema de Portmanteau para intervalos abiertos ligeramente ampliados. Cada par de centros fijos cumple la restricción de duración para todo $m$ suficientemente grande. El límite hereda la misma constante, por lo que se puede mezclar en las entradas. La cubierta por pares de intervalos cerrados de longitud $\le1$ cuesta $O(R^2)$ para $R\ge1$ con la hipótesis sobre los centros respectivos. El máximo restringido al par que contiene una pareja ganadora coincide con el total.

## 5. Propuesta adicional de cota lineal

Con los mismos perfiles y restricción sobre los centros de [38, §1], propongo constantes absolutas $m_0,C$ tales que para $m\ge m_0$ o $m=\infty$,
$$
 \sup_{v\in\mathbb R}\Pr\{f\star P_m\star g\in[v,v+u]\}\le C u.
 \tag{R1}
$$
La extensión a soportes de longitud $\le R$ mantiene el factor $C R^2$ de §4. Pruebo primero (R1) en el compacto reducido de §1 con $m\ge C\Lambda^c$ y después elimino la dependencia del umbral en $u$.

La pérdida de §4 proviene de pagar $u/r$ en todas las celdas del nivel elegido. En una familia anidada se puede pagar ese precio sólo en las celdas cuyo intervalo anterior falla cerca del máximo. Para obtener una constante absoluta, la regularidad y la localización se cobrarán a la escala de cada celda. En especial en las escalas grandes hace falta conservar el factor $u$ cuando el puente interior se aleja mucho de la cuerda.

### 5.1. Celdas y datos exteriores

Tomo $u<r_0=1/16$, $r_j=2^{-j}r_0$ hasta el primer $j_*$ con $r_{j_*}\le u$. En cada nivel se usan las celdas $I=[k r^2,(k+1)r^2]$ que intersectan $[-A,A]$, con $r=r_j$ y $A,W$ de §3. Cada celda tiene una madre $P$ de la malla anterior si $j>0$. Se toma la que contiene todo $I$, de longitud $4r^2$. Las ampliaciones $J_I,J_P$ de §3 están anidadas y $|J_P|=12r^2$. Se mantiene el mismo origen de referencia a la izquierda de las entradas en la transformación ordenada de la primera cara para todas las celdas.

Si hay un máximo global en $[-A,A]$, se toma una celda final que lo contenga y su cadena de ancestros. Si ninguna pasa el ensayo $G_I$ de §3, basta contar el fallo en la celda final. Por §3 su costo agregado es $\le C\Lambda^c u^2\le C' u$, usando allí $N=2/u$ para cubrir $r_{j_*}>u/2$. Si hay acierto se cuenta el primero desde el nivel cero. Basta exigir
$$
 S_I=G_I\cap G_P^c
$$
en los niveles positivos y $S_I=G_I$ en el cero. Estos sucesos en celdas deterministas pueden solaparse. Sólo se usará una unión.

Sea $\mathcal F_I$ la información exterior de §4 para $J_I=[a,e]$. Bajo $G_I$ el regulador es conocido en $J_I$, y para $z\ge e$ se reconstruye mediante
$$
 U(z)=\max\left(U(a),\ \sup_{e\le x\le z}(X_2(x)-A_1(x))\right).
$$
Por tanto sobre $G_I$ la constancia en $J_P$ se decide exteriormente. La cuerda y los pisos de la madre también se conocen, por tener puntas exteriores y valor inicial del regulador fijado. Esto es la desintegración de [35, §4.1](35_ventanas_de_primera_variacion.md) para una sola cara. Dadas $\mathcal F_I$ y $S_I$ queda el mismo puente condicionado de §4.

Escribo $\ell_I$ para la cuerda de $A_1$ en $J_I$ más $U(a)$, y
$$
 T_I=\max_{W\setminus\operatorname{int}J_I}Y,\qquad
 M_I=\max_{z\in I}(\ell_I(z)+C(z)).
$$
Ambos son exteriores sobre $G_I$, el primero por reconstrucción. Pongo
$$
 n=\lfloor |a|\rfloor,\qquad
 N_I=N_0 r^{-1}\exp(\sqrt{1+n}),\qquad L_I=\log(2+N_I)
$$
con $N_0$ grande fijo. Separo
$$
 E_I=S_I\cap\{T_I\le M_I+L_I^2r\},\qquad F_I=S_I\setminus E_I .
$$
Esta partición no modifica la ley de puente anterior.

### 5.2. Precio condicional, también cuando el exterior es alto

En $E_I$ basta cobrar el ensayo del máximo restringido a $I$ al precio $Cu/r$ de §4. En $F_I$ un máximo global en $I$ implica además $\sup_I B\ge L_I^2r$ para la diferencia $B=A_1-\text{cuerda de }A_1$. Al pasar al puente libre se mantiene esta condición necesaria. Con $B=Z+V$ de §4, si $\sup_I V\ge L_I^2r/2$, se integra primero en $Z$ y se obtiene el factor $Cu/r$. La probabilidad de esa desviación de $V$ es $\le Ce^{-cL_I^4}$ por $\|V\|\le\|B\|+|Z|$ en $I$ y las colas del puente y de $Z$. En el complemento se necesita $Z\ge L_I^2r/2$, cuya densidad en ese rango es $\le (C/r)e^{-cL_I^4}$. Así se conserva el factor de anchura también sobre $F_I$. Integrando en los datos verdaderos y absorbiendo el costo dos de los pisos, la contribución de $I$ queda acotada por
$$
 C\frac{u}{r}\left(\Pr(E_I)+e^{-c L_I^4}\right).
 \tag{R2}
$$
La cola de oscilación aparece multiplicada por el precio del intervalo aun en los niveles de radio fijo.

## 6. Costo del exterior y suma de escalas

En la ley previa a desintegrar pruebo, para alguna potencia $p$ fija,
$$
 \Pr(E_I)\le C L_I^p r^4,\qquad
 \Pr(E_I)\le C e^{-c\sqrt{1+n}} .
 \tag{R3}
$$

**Escala.** Se aplican [30, (1)] y [31, (6)] por separado para cada celda, con $N=N_I$. Los compactos necesarios para las pruebas locales caben en $[-C(n+20),C(n+20)]$ aun en las unidades propias de ambas franjas. Así se puede fijar $K_0=C'L_I^2$. Basta incluir los puntos de los ensayos locales, los orígenes y los soportes. El máximo sobre $W$ sólo se usa para implicar un ensayo local. Como $n\le C(1+\Lambda^{4/3})$ y $r>u/2$, se tiene $L_I\le C'\Lambda$. Se satisfacen los requisitos finitos de §2 aumentando una vez el exponente de $\Lambda$ en el mínimo de filas. Las potencias de las tolerancias son las mismas en todas las aplicaciones. No se precisa ningún acoplamiento simultáneo de los auxiliares para valores distintos de $N_I$.

Por [30, (1)] con derivas de módulo $\le C L_I^2$ según §2, la oscilación de $H,C,A_1$ sobre $J_P$ es $\le C L_I^2 r$ salvo probabilidad $\le C N_I^{-10}$. En el nivel cero se usa $J_I$. En efecto cada incremento está entre dos incrementos brownianos con esas derivas, el intervalo tiene longitud $\le12r^2$ y se aplica reflexión. Se necesita aquí la potencia explícita dos para la oscilación, mientras que en [31, (6)] basta cualquier potencia fija para el resultado.

Sobre $E_I$ y con dichas oscilaciones, $\ell_I$ es la cuerda de $H$ y tanto $M_I$ como $\max_{J_I}Y$ son $\le Y(a)+C L_I^2 r$. Por el control de $T_I$ resulta
$$
 \max_W Y\le Y(a)+C L_I^2 r .
 \tag{R4}
$$
En nivel positivo el fallo del ensayo de la madre implica por §3 una brecha $\le C L_I^2 r$ en algún punto de $J_P$. Aplicamos [31, (6)] en $J_P$ con el primer testigo $a$, $K_8=12$ y $r\ge N_I^{-1}$. Los márgenes bilaterales caben en $W$. Resulta la primera cota de (R3), pues $N_I^{-10}\le r^{10}$. En el nivel cero esa cota se obtiene aumentando la constante ya que $r_0$ es fijo.

**Posición.** Se tiene $L_I^2 r\le C(1+n)$ ya que $r\log^2(1/r)$ está acotado. Por (R4) se necesitaría $Y(a)\ge Y(0)-C(1+n)$. Para $n$ suficientemente grande,
$$
 \Pr\{Y(a)\ge Y(0)-C(1+n)\}\le C'e^{-c n^3}.
 \tag{R5}
$$
En efecto en la primera cara de §1, a salida fija $a$, se invierten tiempo y filas para usar la primera línea en función del tiempo
$$
 t=1+2(a-x)b_1^{-2}m_1^{-1/3},\qquad |x|\le1.
$$
Los tiempos están en $[1/2,2]$ y $m_1^{1/3}|\log t|\le C(1+n)$. La forma en las unidades de $H$ es
$$
 -4b_1\left((a-x)/b_1^2\right)^2/(1+\sqrt t)^2\le-c_1 n^2 .
$$
Por [DOV, Proposición 2.7, p. 16](https://arxiv.org/pdf/1812.00309#page=16), con parámetro $\epsilon n^2$, el error superior para **todas** las entradas es $\le C(\epsilon n^2+\log^{2/3}(2+n))$ salvo probabilidad $Ce^{-c_\epsilon n^3}$. Con $\epsilon$ pequeño resulta $H(a)\le\max f-c_2 n^2$. En $0$ basta ensayar una entrada que alcance $\max f$ y aplicar el Teorema 2.5 de la misma página, pues la forma allí es acotada. Se obtiene $H(0)\ge\max f-c_2n^2/2$ con el mismo tipo de excepción. Se repite para la cara inversa, usando $-a$ y las entradas $-y$. Esto da (R5). Al añadir $CN_I^{-10}$ por la regularidad y ajustar constantes para $n$ acotado queda la segunda cota de (R3).

**Suma.** Se elevan las dos cotas de (R3) a potencias $7/8,1/8$ y se multiplican. Así
$$
 \Pr(E_I)\le C L_I^p r^{7/2}e^{-c'\sqrt{1+n}}
$$
aumentando $p$ si hace falta. Para cada $n$ en un nivel hay $\le C r^{-2}$ celdas. La suma en $n$ de $L_I^p e^{-c'\sqrt{1+n}}$ es $\le C(1+\log(1/r))^p$. También $e^{-cL_I^4}\le C r^4 e^{-c'\sqrt{1+n}}$. Al sumar (R2), cada nivel cuesta a lo sumo
$$
 C u\, r^{1/2}(1+\log(1/r))^p.
$$
La suma diádica es $\le C'u$ aunque se prolongue hasta el infinito. Con el costo del nivel final sin acierto y el fallo de localización $O(u^{10})$ se obtiene (R1) para $m\ge C\Lambda^c$.

## 7. Umbral de filas absoluto

Todavía en el compacto reducido, para $m$ mayor que una constante, todas las trayectorias empiezan antes de $\alpha=1/4$ y terminan después de $\beta=3/4$. En los conductores originales $B_i$ de [28, (1)] tomemos
$$
 G=\frac1m\sum_{i=1}^m(B_i(\beta)-B_i(\alpha)),\qquad
 h(t)=\min\{1,\max\{0,(t-\alpha)/(\beta-\alpha)\}\}.
$$
Por proyección gaussiana, los procesos $B_i-hG$ conjuntamente son independientes de $G$. En efecto $\operatorname{Cov}(B_i(t),G)=h(t)\operatorname{Var}G$ y $\operatorname{Var}G=(\beta-\alpha)/m$. Sumar el camino común $hG$ a cada fila añade exactamente $G$ al peso de toda trayectoria por telescopado. Por tanto el máximo en las unidades de [28] es la suma de una variable y una gaussiana independiente de desviación
$$
 \sigma_m=\sqrt{\beta-\alpha}\,m^{-1/3}.
$$
Para la densidad gaussiana de desviación $\sigma$ se tiene
$$
 \phi_\sigma(t)\le \frac{C}{\sigma}\int_{t-\sigma}^{t+\sigma}\phi_\sigma(s)\,ds .
$$
Para $|t|\ge\sigma$ basta el medio intervalo hacia el origen, y para $|t|<\sigma$ se incluye $[0,\sigma]$ o $[-\sigma,0]$. La misma cota pasa a toda mezcla de traslaciones. En consecuencia la densidad del máximo está acotada por $C/\sigma_m$ multiplicado por la probabilidad máxima de un intervalo de anchura $2\sigma_m$.

La estimación de §6 ya se aplica a esa anchura para todo $m$ mayor que una constante absoluta, puesto que $m\ge C\log^c(2+1/(2\sigma_m))$ eventualmente. Se obtiene una cota de densidad absoluta, suficiente para (R1) a cualquier anchura con ese mismo umbral de filas. Al volver a los centros originales sólo se paga el factor acotado $1/\sqrt{t_0}$. Para la hoja se pasa al límite como en §4.

Esta propuesta adicional se limita a la ley libre o de la hoja, para cada par de perfiles y umbral con el condicionamiento especificado. No aporta por sí sola la independencia de las restricciones de tubos contemplada en [37, §2](37_plan_distancias.md) ni una cota de distancia entre leyes con recorte.
