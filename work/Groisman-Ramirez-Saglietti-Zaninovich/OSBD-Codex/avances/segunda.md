# Tres clases de discrepancias y el tiempo previo a un adelantamiento

**12 de diciembre de 2026.** Hay una desigualdad de Monge para la pérdida de dos óptimos. Combinada con los controles de récord de [I], da otro criterio para (Objetivo). Se puede muestrear por los adelantamientos de [A] y mirar hacia atrás hasta que aparezca una partícula de una clase intermedia entre las dos que se adelantaron. La escala de tiempo crítica de este experimento es $\delta^{-3}$. Sigue abierta la estimación en dicha escala.

## 1. Las tres clases y el muestreo

Trabajamos bajo (CU), localmente uniformemente en la pendiente, en el acoplamiento bilateral de equilibrios enteros por los mismos relojes. Antes de cualquier selección de escalas ampliamos el compacto dentro del intervalo abierto de (CU), dejando margen también hacia afuera del compacto ampliado. Tomamos

$$
a<a'<b<b',\qquad
a'-a=b-a'=b'-b=\delta.
$$

Las discrepancias de las tres clases son

$$
L_i=\eta^{a'}_i-\eta^a_i,\quad
G_i=\eta^b_i-\eta^{a'}_i,\quad
D_i=\eta^{b'}_i-\eta^b_i.
$$

Denotamos sus transferencias en una marca de $i$ por $A_i,C_i,B_i$, respectivamente, sustituyendo cada $\eta$ por $f(\eta)=1+\eta^+$. En cada sitio, de delante hacia atrás, ordenamos $D,G,L$, y dentro de cada clase las unidades que llegaron antes van delante. Se transfieren las unidades delanteras. Si viaja una unidad de una clase, viajan todas las de prioridad estrictamente mayor en ese sitio. Esto se deduce directamente de la función $f$.

En un salto de $i$ contamos **un cruce por cada par** de una unidad $D$ que salta y una unidad $L$ que estaba en $i+1$. La intensidad de cruces por fila y unidad de tiempo es

$$
\theta=\mathbb E[B_0L_1]
=\delta^2(u_D-u_L)\asymp\delta^3,
\quad u_D=\frac{v(b')-v(b)}{\delta},
\quad u_L=\frac{v(a')-v(a)}{\delta}.
\tag{1}
$$

En efecto [A] (Ad) se aplica primero con las clases $L$ y $G+D$ y luego con $L$ y $G$. Restamos las dos identidades, usando la aditividad de las corrientes. La comparación final se obtiene integrando las cotas de (CU). Para comprobar el uso de (Ad), los perfiles tienen densidad determinista y corrientes deterministas por [A] §3 y la ley de grandes números en equilibrio. La fórmula de compensación aplica a las transferencias y multiplicidades evaluadas justo antes de la marca, predecibles para la filtración de la configuración inicial y los relojes hasta ese instante. La prueba de [A] cuenta cada cambio de orden una sola vez y usa las velocidades de etiquetas en una caja macroscópica. La integrabilidad se puede justificar aquí también con los segundos momentos locales de [F] (EspP) para $p=2$.

La probabilidad de Palm $\mathbb P_\times$ toma todos los cruces con fila de **salida** cero y tiempo en $(0,1]$, suma el observable trasladado al cruce y divide su esperanza por $\theta$. El par queda etiquetado. Un salto con $B_0L_1$ pares contribuye $B_0L_1$ sumandos, posiblemente distintos.

Llamamos **activo** a un par etiquetado $D,L$ en sitios $i<j$ si no hay unidades $G$ en los sitios estrictamente intermedios. Las de los extremos quedan fuera del par por prioridad. Una vez activo, el par lo sigue siendo hasta su cruce. Una $G$ que estaba detrás de $D$ no puede adelantarla, y $L$ no puede adelantar a una $G$ que estuviera delante. Justo antes del cruce el par está activo, pues $j=i+1$. Bajo $\mathbb P_\times$ escribimos $U$ para la duración de la actividad inmediatamente anterior al cruce.

Estos intervalos son finitos casi seguramente. Para cada unidad fija de cada clase, la posición $X(s)$ satisface $X(s)/s\to u$ en ambos sentidos temporales al menos en probabilidad, con $u$ la velocidad secante correspondiente. En efecto, fijamos etiquetas en el instante cero y escribimos las fronteras de etiquetas como en [A] (Eti). En $\lfloor xs\rfloor$ a tiempo $s$, la frontera es la de cero, determinada por la corriente, más una suma espacial con la ley estacionaria. Al dividir por $s$ se obtiene en probabilidad la densidad de la clase por $x-u$. Para $s<0$ se usa estacionariedad bilateral de las corrientes. Dos valores de $x$ a ambos lados de $u$ y la monotonía en el espacio dan la afirmación sobre $X$. Una subsucesión común en ambos sentidos da los límites casi seguros para todas las etiquetas, por numerabilidad. Como $u_L<u_G<u_D$, un par activo se cruza en el futuro y en el pasado lejano de esa subsucesión hay incluso una $G$ prefijada estrictamente entre sus dos unidades. Son propiedades simultáneas de todas las etiquetas, por lo que pasan al muestreo de cruces.

## 2. Una fórmula exacta de ocupación

Escribimos
$$
E_m=\{G_1=\cdots=G_{m-1}=0\},\qquad
K_m=\mathbb E[D_0 L_m\mathbf1_{E_m}],\qquad m\ge1,
$$
con $E_1$ seguro. Las esperanzas de la derecha se toman desde un sitio ordinario en un instante fijo. Para un par activo a tiempo cero sea $T$ su tiempo futuro de cruce. Para cualquier función medible $w\ge0$,

$$
\boxed{\displaystyle
\mathbb E\!\sum_{\substack{\text{pares activos a tiempo cero}\\D\text{ en cero}}} w(T)
=\theta\,\mathbb E_\times\int_0^U w(s)\,ds .
}
\tag{2}
$$

En efecto, a cada instante de actividad enviamos desde la posición de la unidad $D$ una masa con densidad $w(T)$ hacia el cruce del par en espacio y tiempo. El total esperado enviado desde una fila en un intervalo temporal unitario coincide con el recibido en una celda del mismo tamaño. Se descompone según el desplazamiento entre celdas de $\mathbb Z\times\mathbb Z$, se traslada y se aplica Tonelli. La estacionariedad en tiempo continuo identifica el lado izquierdo con la observación en cero. La identidad incluye el valor infinito.

En particular, para $J_G=\inf\{m\ge1:G_m>0\}$,

$$
\theta\,\mathbb E_\times U
=\sum_{m\ge1} K_m
=\mathbb E\left[D_0\sum_{m=1}^{J_G} L_m\right].
\tag{3}
$$

El extremo $J_G$ se incluye. Se mide masa de clase baja en el hueco de la clase central desde una unidad alta. Esto difiere tanto del sitio ordinario de (Vacio) como de las unidades de llegada de (PalmQ).

## 3. Monge para la pérdida

Por ahora las cuatro pendientes sólo necesitan $a<a'<b<b'$. Para dos pendientes $r<s$ usamos $Q_i(r,s)$ de [I] §9, y para el pasado finito $Q_i^{[T]}(r,s)$ de (PerDos), hacia los destinos $i,i+1$. La siguiente propiedad no requiere (CU) si se dispone de las alturas ordenadas y, para el límite, de (PerDos).

$$
\boxed{M_i=Q_i(a',b)-Q_i(a,b)-Q_i(a',b')+Q_i(a,b')\ge0.}
\tag{4}
$$

La misma afirmación vale para $Q^{[T]}$. Para probarla, tomamos dos parejas disjuntas óptimas, una con pendientes iniciales $(b,a')$ y la otra con $(b',a)$ en orden espacial de izquierda a derecha. Formamos una nueva pareja tomando los mínimos de las posiciones de ambos caminos izquierdos y de ambos derechos, y otra tomando los dos máximos. Como cada pareja original tenía separación espacial de al menos uno, las dos resultantes la tienen también. Los mínimos y máximos son caminos válidos, con conservación del premio total de las marcas. En cada marca los dos caminos de un mismo lado conservan el multiconjunto de posiciones posteriores y retroceden sólo en el sitio de la marca hacia el pasado. La regla es válida también en los empates.

Asignamos al par de mínimos las pendientes $(b',a')$ y al de máximos $(b,a)$. Para $x\le y$ y $r<s$ se cumple $h_x^s+h_y^r\ge h_y^s+h_x^r$ por orden de gradientes a tiempo $-T$. Luego la suma de premios iniciales no decrece. Para las cuatro pérdidas las alturas finales se cancelan al formar (4). Se obtiene (4) a tiempo finito y se pasa al límite creciente en cada pareja por (PerDos).

Definimos
$$
\Phi_i^r=Q_i(r,b)-Q_i(r,b'),\qquad
\Psi_i^s=Q_i(a',s)-Q_i(a,s).
$$
Son no negativas por (IncQ), y $M_i=\Phi_i^{a'}-\Phi_i^a=\Psi_i^b-\Psi_i^{b'}$. En particular las esperas de transporte de las mismas llegadas $D$ aumentan al subir la base de $a$ a $a'$. Con la disciplina FIFO de [I] el retiro de cada unidad común se retrasa en sentido débil. En efecto, antes de cada sitio con $G$ positivo ambas listas están vacías, y desde allí el acumulado retirado es el acumulado de llegadas menos $\Phi$.

Hay dos cotas deterministas complementarias. Si $j_-\le i<j_+$ son los sitios con $G>0$ más próximos a cada lado del corte $i$, entonces

$$
0\le M_i\le
\min\left\{\sum_{k=j_-}^i D_k,\ \sum_{k=i+2}^{j_+} L_k\right\}.
\tag{5}
$$

En efecto $M_i\le\Phi_i^{a'}$, y $\Phi_k^{a'}-\Phi_{k-1}^{a'}\le D_k$ con $\Phi_{j_--1}^{a'}=0$ por (TransQ). Por la otra orientación $M_i\le\Psi_i^b$ y
$$
\Psi_k^b-\Psi_{k-1}^b
=-L_{k+1} + S_k^{a'-b}(b)-S_k^{a-b}(b)\ge-L_{k+1}.
$$
Aquí usamos (PrefDos), el intercambio (PermK) y el orden de los gradientes de segunda línea a base $b$ fija. Sumamos hasta $j_+-1$ donde $\Psi_{j_+-1}^b=0$. La identidad con el índice $k+1$ proviene de que la envolvente izquierda usa $R_{k+1}-r_k$. Para verificar el reinicio en ambas orientaciones basta observar que $G_j>0$ obliga a $Q_{j-1}(a',b)=0$ por la caída estricta de la envolvente y domina las otras tres esperas por (IncQ). Así, las dos sumas de (5) cuentan unidades que forman todos los pares cruzados activos entre ambas listas.

## 4. Criterio de cruce

Sea $2<p\le3$, $\gamma=(p+1)/(p-1)$ y $z=1+\gamma=2p/(p-1)$. Volvemos a las tres clases de igual ancho. Bajo (CU), con uniformidad en todo compacto interior, se tienen las equivalencias

$$
\boxed{\begin{aligned}
\Delta_u(r)=O(u^p)
&\iff \{\delta^z U\}_{\delta\downarrow0}
\text{ es ajustada bajo }\mathbb P_\times\\
&\iff \mathbb E_\times U\le C\delta^{-z}
\iff \sum_{m\ge1}K_m\le C\delta^{2-\gamma}.
\end{aligned}}
\tag{6}
$$

De la presión se deducen momentos uniformes de $\delta^zU$ de todo orden finito. En la dirección difícil basta un cuantil de error fijo suficientemente pequeño en el compacto ampliado. Para $p=3$ se pide $\mathbb E_\times U\le C\delta^{-3}$ o simplemente acotar $\sum_m K_m$ por una constante. El argumento no da una cota inferior de ese orden.

### 4.1. Presión a duración

Suponemos la cota de presión. Sean $\alpha=2/(p+1)$ y $\xi=(p+1)/(2p)$, con $\gamma(1-\alpha)=1$ y $z(1-\xi)=1$. Para cada uno de los tres conteos de clase en un bloque de longitud $n$, [F] (EspP) da norma $q$ a lo sumo $C_q(n\delta+n^\alpha)$ para todo $q$ finito. Se aplica a las dos sumas ordinarias cuya diferencia es el conteo. La misma cota marginal implica $\mathbb P(J_G>n)\le C e^{-c n\delta^\gamma}$ porque, en ausencia de discrepancias, al menos una suma se aparta en $n\delta/2$ de su media.

Para $n\ge\delta^{-\gamma}$, por traslación y Hölder,
$$
\sum_{m=n}^{2n-1}K_m
\le C n\delta^2 e^{-c n\delta^\gamma}.
\tag{7}
$$
En efecto promediamos la posición de $D$ en $1,\ldots,\lfloor n/4\rfloor$ y exigimos la ausencia de $G$ en el subintervalo común $[\lfloor n/4\rfloor+1,n]$. Las cantidades de $D$ y $L$ se mayoran por los totales en $[1,3n]$. Sus normas cuatro son $O(n\delta)$ y dividimos por el número de posiciones de partida.

Tomemos $s=y\delta^{-z}$ con $y$ grande y $n=\lfloor c_0\delta s\rfloor$, donde $c_0>0$ es mucho menor que la cota inferior de curvatura en (CU). Para separaciones $m\ge n$ usamos (7) en bloques diádicos. Para $m<n$ y $T>s$ promediamos la posición inicial de $D$ en $1,\ldots,n$. Todas las partículas involucradas parten en $[1,2n]$. En el corte
$$
x=\left\lfloor \tfrac12(v'(a')+v'(b))s+n\right\rfloor
$$
a tiempo $s$, salvo un evento de probabilidad $C_q y^{-q}$, todas esas $D$ ya están estrictamente a la derecha de $x$ y todas esas $L$ a la izquierda o en $x$. Para verlo, el origen ganador hacia $(x,s)$ para la pendiente $b$ está estrictamente a la izquierda de $1$, y el de $a'$ está a la derecha de $2n$, salvo ese error. Las holguras son de orden $\delta s$. Aplicamos [I] (TubDos), pues $\delta s/s^\xi=y^{1-\xi}$ y se puede aumentar el orden del momento. La comparación de etiquetas se detalla debajo. Por Hölder y los dos conteos de norma cuatro $O(n\delta)$, la contribución de los pares con $m<n$ y $T>s$ al lado izquierdo de (2) para $w=\mathbf1_{(s,\infty)}$ es a lo sumo $C_q n\delta^2 y^{-q}$, aumentando los órdenes primero.

En consecuencia $\theta s\,\mathbb P_\times(U>2s)\le\theta\mathbb E_\times(U-s)^+\le C_q n\delta^2 y^{-q}$. Por (1) y $n\le c_0\delta s$ resulta la cota de cualquier momento. (3) da el enunciado sobre $K_m$.

**Comparación de etiquetas usada aquí y abajo.** Para la clase entre pendientes $r<s'$ escribimos $F_i(0)-F_{i-1}(0)=\eta^{s'}_i(0)-\eta^r_i(0)$ y $F_i(t)=F_i(0)-(I_i^{s'}(t)-I_i^r(t))$, donde $I_i^r$ es el aumento de altura en la fila $i$. Las etiquetas en $i$ son $(F_{i-1}(t),F_i(t)]$. Si $o_r,o_{s'}$ son orígenes ganadores hacia $(x,t)$, entonces
$$
F_{o_{s'}}(0)\le F_x(t)\le F_{o_r}(0).
\tag{8}
$$
En efecto la diferencia de alturas iniciales en una fila $j$ es una constante menos $F_j(0)$. Evaluar el ganador de cada pendiente en la otra da las desigualdades. De esta forma bastan dos orígenes en un corte para controlar todas las etiquetas de dos bloques. No hace falta un máximo de errores sobre las partículas.

### 4.2. Un fallo de presión fuerza masa rectangular grande

Separamos explícitamente los insumos de [I] de la deducción nueva. Usamos de [I] (RecBi), (EsperaRec), (QB), (EspBi) y (TubBi) en las escalas de contradicción. Estos lemas tienen como insumos la potencia previa de [G] (Pol), los controles de los puentes y la separación de los dos óptimos. No se usa (Objetivo), ni se aplica (MomQ) con la potencia que está fallando. El uso de (QB) es sólo en un número finito de múltiplos **fijos** de la escala seleccionada.

En detalle, si falla la potencia $p$, elegimos $2<p_0<p$ disponible por [G] y los récords de [I] §7. Escribimos
$$
H=1/u,\quad m_*=\Delta_u(\rho)/u^p\to\infty,\quad
t=H^p/m_*,\quad R=\sqrt{tH},\quad d=H/R=R/t\to0 .
$$
Hay constantes $\lambda,c_1,\pi>0$ tales que
$$
\mathbb P\{Q_0(\rho,\rho+\lambda d)\ge c_1H\}\ge\pi.
\tag{9}
$$
Esta es (EsperaRec) absorbiendo la constante temporal de esa prueba en $\lambda$. Por (QB), para cada $K$ grande fijo las esperas
$$
Q_0(\rho-Kd,\rho+\lambda d),\qquad
Q_0(\rho,\rho+(\lambda+K)d)
$$
tienen esperanza a lo sumo $C H/(K+\lambda)^{2/(p-1)}$, con $C$ independiente de $K$ al avanzar la sucesión. En efecto el tiempo de (QB) es $t/(K+\lambda)^z$, con $B=H/(K+\lambda)^{2/(p-1)}$ y radio $R/(K+\lambda)^\gamma$ en (EscBi). La rama $B=(m_* t/(K+\lambda)^z)^{1/p}$ es aplicable porque $H/\sqrt t\to0$. Los desplazamientos de pendiente por cualquier múltiplo fijo de $d$ caben en los márgenes de (RecBi) pues $d\lesssim\sqrt u$ y la distancia al borde es al menos una constante por $u^{1/10^8}$. Estas verificaciones permiten elegir $K$ después de las constantes de (9).

Fijamos $K=N\lambda$ con $N$ entero grande. Por Markov y (9), el rectángulo de (4) con lados de pendientes $[\rho-Kd,\rho]$ y $[\rho+\lambda d,\rho+(\lambda+K)d]$ tiene masa al menos $c_1H/2$ con probabilidad al menos $\pi/2$. Dividimos cada lado en $N$ segmentos de longitud $\lambda d$. Por telescopio y unión, algún rectángulo determinista de la partición tiene masa al menos $c_1H/(2N^2)$ con probabilidad al menos $\pi/(2N^2)$. La elección puede variar con el índice. Conservamos los extremos interiores $a',b$ de ese rectángulo y prolongamos los lados hacia afuera hasta que ambos midan $\delta=b-a'$. Esto es lícito por (4) y aditividad, y da tres clases de igual ancho. En resumen, con constantes positivas uniformes,
$$
\lambda d\le\delta\le (2N+1)\lambda d,\qquad
\mathbb P\{M_0\ge c_2 H\}\ge\pi_2.
\tag{10}
$$

### 4.3. Muchos pares activos con tiempo de cruce comparable a $t$

Por (EspBi) hay una constante $C_2$ grande, fija, para la que con error menor que $\pi_2/8$ se tiene $-C_2R\le j_-\le0<j_+\le C_2R$ en (5). Para comprobarlo, la cantidad de $G$ en un intervalo de longitud $\lfloor C_2R\rfloor$ tiene media al menos $(\lambda C_2-o(1))H$. El error centrado tiene primera norma a lo sumo $C C_2^{2/3}H$ por (EspBi) aplicada a ambas pendientes y (EscS) con $l=C_2R$. Se usa una ventana a cada lado. Además por la esperanza de los conteos $D$ y $L$, fijando $h>0$ suficientemente pequeño, con error menor que $\pi_2/8$ la masa de cada clase en $[-hR,hR]$ es menor que $c_2H/2$. En combinación con (5) y (10), con probabilidad al menos $3\pi_2/4$ hay al menos $c_2H/2$ unidades $D$ en $[-C_2R,-hR]$ y otras tantas $L$ en $[hR,C_2R]$ **tales que cada una de las primeras forma un par activo con cada una de las segundas**. Sólo contamos las unidades entre $j_-$ y $j_+$, inclusive.

Ponemos $c_*=(v'(a')+v'(b))/2$. Miramos en dos tiempos $s=\epsilon t$ y $s=Ft$, con $\epsilon>0$ pequeño y $F$ grande fijos, los cortes $x_s=\lfloor c_* s\rfloor$. En cada tiempo usamos sólo dos orígenes ganadores hacia $(x_s,s)$.

- A tiempo $\epsilon t$, el origen para $b'$ está a la derecha de $-hR$ y el de $a$ a la izquierda de $hR$. En efecto, los centros distan de cero a lo sumo $C\epsilon R+1$ por (CU) y (10), y (TubBi) da un error espacial a lo sumo $D\epsilon^{2/3}R$ salvo probabilidad $C_q D^{-q}$ por origen.
- A tiempo $Ft$, el origen para $b$ está a la izquierda de $-C_2R$ y el de $a'$ a la derecha de $C_2R$. Los centros respectivos tienen esa orientación con distancia a cero al menos $\kappa\lambda FR/2-1$, mientras que el error es a lo sumo $DF^{3/4}R$ con el mismo control.

Las potencias usadas para el radio se siguen de (EscBi). Elegimos primero $D$ para que el error total de los cuatro orígenes sea menor que $\pi_2/4$, luego $\epsilon$ y $F$. El índice de la sucesión se hace grande al final. Por (8), en el primer corte todas las $D$ elegidas quedan a la izquierda o en el corte y todas las $L$ a la derecha. En el último corte las posiciones se invierten. Como un par cambia de orden a lo sumo una vez, **todos** esos pares tienen $\epsilon t<T\le Ft$. El argumento no condiciona los tubos en la selección de los pares.

Hemos obtenido, con probabilidad al menos $\pi_2/2$, un mínimo de $c_2^2H^2/4$ pares activos con esas propiedades. Sumamos sobre los posibles sitios iniciales de $D$ y usamos estacionariedad espacial. El lado izquierdo de (2) para $w=\mathbf1_{(\epsilon t,Ft]}$ es al menos $c_3 H^2/R$. El lado derecho es a lo sumo $\theta Ft\,\mathbb P_\times(U>\epsilon t)$. Como
$$
\theta t\asymp d^3 t=H^2/R,
\qquad
\delta^z t\asymp d^z t=m_*^{1/(p-1)}\longrightarrow\infty,
$$
queda una probabilidad de Palm acotada inferiormente por una constante positiva en una escala que excede $\delta^{-z}$ por un factor divergente. Esto contradice el ajuste, incluso un cuantil suficientemente exigente. Por Markov y (3) se completa (6).

## 5. La diferencia de dos flujos y el obstáculo

Se puede localizar exactamente el paso que no cubre (Ad). Sean
$$
P_m=\mathbb E[B_0 L_m\mathbf1_{E_m}],\qquad
N_m=\mathbb E[D_0 A_m\mathbf1_{E_m}],\qquad N_0=0.
$$
Son las tasas de reducción y aumento de la separación en $m$ de un par que ya está activo. Sea $V$ la separación del par justo al empezar su actividad, en el muestreo de cruce. Entonces
$$
\boxed{P_m-N_{m-1}=\theta\,\mathbb P_\times(V\ge m).}
\tag{11}
$$

En efecto cada par, desde su activación hasta el cruce, tiene saltos unitarios de separación. Los descensos de $m$ a $m-1$ menos los ascensos inversos suman $\mathbf1_{\{V\ge m\}}$. Contamos el salto final de $1$ a cero y excluimos el eventual salto que lo activó. Se transportan los saltos por separado al cruce del par, como en (2). Las tasas de ambos sentidos son $P_m,N_{m-1}$ por compensación, porque la actividad y los lotes justo antes de la marca se determinan por el estado izquierdo.

**Una estimación previa al exponente crítico.** Con $c=v'(a')$ y algún $e>0$, bajo (CU) ya se cumple
$$
\boxed{\begin{aligned}
\sum_{m\ge1}P_m&=c\sum_{m\ge1}K_m+O(\delta^e),\\
\sum_{m\ge1}N_m&=c\sum_{m\ge1}K_m+O(\delta^e),\\
\theta\,\mathbb E_\times V
&=\sum_{m\ge1}|P_m-N_{m-1}|=O(\delta^e).
\end{aligned}}
\tag{12}
$$
El error es absoluto aunque la cota previa para la suma de $K_m$ pueda divergir. La afirmación usa la potencia $p_0>2$ de [G], sin tomarla arbitrariamente próxima a tres.

**Demostración.** Sean $Y_D,Y_L$ los números de saltos de las dos unidades entre su activación y el instante inmediatamente anterior al cruce, excluyendo el eventual salto de activación. Por el mismo transporte que en (11),
$$
\sum_m P_m=\theta\mathbb E_\times(Y_D+1),\qquad
\sum_m N_m=\theta\mathbb E_\times Y_L.
$$
Las sumas son finitas por $P_m,N_m\le K_m$ y (6) a potencia $p_0$.

Primero en tiempo ordinario, para las unidades $D$ en cero y $L$ en uno, seguimos sus posiciones hacia el pasado. Si una unidad de la clase entre $r<s'$ está en $x$ a tiempo cero, su posición a tiempo $-n$ está entre $o_{s'}(x-1)+1$ y $o_r(x)$, donde los orígenes son los de los óptimos desde $-n$ hacia los sitios indicados en cero. Esto se sigue de (8) porque su etiqueta pertenece a $(F_{x-1}(0),F_x(0)]$. La comparación vale simultáneamente para todas las unidades de ese sitio. Por [I] (TubDos) a potencia $p_0$, para
$$
\xi_0=\frac{p_0+1}{2p_0}<\nu<\frac34
$$
hay un $Z\ge1$ con momentos de todo orden uniformes bajo la ley ordinaria tal que esos cuatro orígenes en cada $n\ge1$ se apartan a lo sumo $Zn^\nu$ de sus centros característicos. En efecto para la cola del supremo se suman las cotas $C_j u^{-j} n^{-j(\nu-\xi_0)}$, con $j$ arbitrariamente grande. Por monotonía temporal de las posiciones de las unidades, se interpola entre enteros, absorbiendo un error acotado.

El mismo $Z$ calculado justo antes del cruce satisface
$$
\theta\mathbb E_\times Z^q=\mathbb E[B_0L_1 Z^q]\le C_q
$$
para todo $q$ finito. Para esta fórmula se agrega la marca en cero por la identidad de Mecke del reloj de la fila cero. Todos los datos de $Z$ se toman en el pasado estricto, con alturas evaluadas en el límite izquierdo, sin incluir esa marca. Se puede elegir siempre el origen más a la izquierda. La cota usa Hölder y los momentos locales de los gradientes ordinarios. Así se conserva explícitamente el sesgo de Palm.

Evaluando los desplazamientos retrospectivos en $U$ obtenemos para cada $Y=Y_D,Y_L$
$$
|Y-cU|\le C\delta U+C Z(1+U)^\nu.
$$
En el instante de activación se toma la posición posterior a la marca que la produjo. Sean $\gamma_0=(p_0+1)/(p_0-1)$ y $K=\sum_m K_m=\theta\mathbb E_\times U\le C\delta^{2-\gamma_0}$ por (6). Por Hölder con la medida de masa $\theta$ y $q$ grande,
$$
\begin{aligned}
\theta\mathbb E_\times |Y-cU|
&\le C\delta K+C_q\theta^{1-\nu-1/q}(\theta+K)^\nu\\
&\le C\delta^{3-\gamma_0}
+C_q\delta^{3-(1+\gamma_0)\nu-3/q}.
\end{aligned}
$$
Ambos exponentes son positivos pues $\gamma_0<3$ y $\nu<3/4$. Esto da las dos primeras afirmaciones de (12), absorbiendo también el salto final. La tercera resulta de (11) y la suma de las diferencias con signo conocido.

**Qué falta.** Por (6), (12) y la separación de $c$ respecto de cero, bajo (CU) la estimación (Objetivo) equivale a
$$
\sum_{m\ge1}\mathbb E\left[D_0 A_m\mathbf1_{\{G_1=\cdots=G_{m-1}=0\}}\right]\le C.
\tag{13}
$$
También equivale a la misma cota con $B_0L_m$ en el integrando. (11) controla la diferencia de las dos tasas desplazadas y (12) prueba que su suma de diferencias es incluso pequeña en valor absoluto. Falta acotar la tasa acumulada de los saltos que **aumentan** la separación. Cada uno requiere luego un salto extra que la reduzca, por lo que esta contribución se cancela en (11). Por ahora la cota de (6) con $p_0$ para (13) es $C\delta^{2-\gamma_0}$. Las identidades anteriores permiten localizar la pérdida, pero no dan una mejora del exponente de la primera discrepancia.

## 6. Versión temporal en una sola fila, sin seguir etiquetas

En la fila cero consideramos los tres aumentos de corriente de discrepancias en cada marca $s$, denotados por $A(s),C(s),B(s)$ en las clases $L,G,D$. Se cuentan las multiplicidades y a tiempo común se ordenan las unidades primero $D$, después $G$ y luego $L$. Consideremos la intensidad
$$
Z_{\rm fila}=\mathbb E\!
\sum_{\substack{t\in N_0\cap(0,1]\\s\in N_0,\ s<t}}
 A(s)B(t)\,
 \mathbf1_{\{\sum_{u\in N_0\cap(s,t)} C(u)=0\}} .
\tag{14}
$$
Es importante que el intervalo sea **abierto**. Las $G$ simultáneas con $L$ se ordenan antes de ésta y las simultáneas con $D$ después de ella. La suma no incluye $s=t$, ya que en tal caso $D$ va antes de $L$.

Se cumple el encaje exacto
$$
\boxed{\sum_{m\ge1}N_m\le Z_{\rm fila}\le\sum_{m\ge1}P_m.}
\tag{15}
$$

Para la cota inferior tomamos cada salto de una unidad $L$ desde cero cuando forma un par activo con una $D$ estrictamente a su izquierda. Sea $s$ su tiempo. La unidad $D$ saldrá de cero en algún $t>s$ por su velocidad positiva. Ninguna $G$ puede salir de cero entre esos dos instantes. Si estaba delante de $L$, ya había salido a tiempo $s$ a más tardar. Si estaba detrás de $D$, sólo puede salir en $t$ o más tarde. La actividad agota las posibilidades. Las unidades definen un par de salidas único, con inyección de los pares originales aun con multiplicidades. El cambio de celda temporal de $s$ a $t$ preserva la intensidad por traslación y Tonelli. La tasa de los pares iniciales es $\sum_m N_m$ por compensación y traslación espacial.

Para la cota superior, tomamos un par de (14). Justo antes de $t$, la unidad $L$ está en alguna fila $j\ge1$. Si hubiese una unidad $G$ en $1,\ldots,j-1$, habría salido de la fila cero antes de $t$, pues las velocidades hacia el pasado también son positivas. No pudo salir antes de $s$ ni en $s$, ya que entonces estaría delante de $L$ por prioridad. Esto contradice la condición de (14). El par está activo antes del salto de $D$, y de nuevo la correspondencia es inyectiva. Su tasa está acotada por $\sum_m P_m$.

Por (12), bajo (CU) ya se obtiene
$$
Z_{\rm fila}
=c\,\theta\mathbb E_\times U+O(\delta^e),\qquad
0\le \sum_mP_m-Z_{\rm fila}\le\theta\mathbb E_\times V.
\tag{16}
$$
En particular (Objetivo) equivale a $Z_{\rm fila}=O(1)$ localmente uniforme. Para ver el muestreo desde una transmisión, sea $\nu_D=v(b')-v(b)$ y tomemos Palm por unidad transmitida de clase $D$ en la fila. Por definición
$$
Z_{\rm fila}=\nu_D\,\mathbb E_{D,\rm fila}^*
\sum_{s\in N_0,\ S_G\le s<0} A(s),
\qquad
S_G=\sup\{u<0:u\in N_0,\ C(u)>0\}.
\tag{17}
$$
En este experimento el origen es la transmisión distinguida. Se incluye la marca $S_G$, aunque tenga clase central positiva. La cota buscada pide **a lo sumo $C/\delta$ unidades de la clase baja en media** en ese intervalo mirando hacia atrás. La ley de Palm se toma por unidad de la clase alta, sin pesar el intervalo por su duración. Por estacionariedad espacial la misma condición se formula con las entradas de una única cola de [A] §5. El reloj local de esa cola es independiente de todas las entradas, también bajo el sesgo que depende sólo de ellas. Esto no implica que las tres corrientes tengan incrementos independientes. La cota de partida es $C\delta^{1-\gamma_0}$ para la media en (17). Mejorarla a $C/\delta$ sigue abierto.

## 7. Una prueba corta de suficiencia si se admiten alas más anchas

Hay una variante de (14) que evita en el sentido difícil la segunda línea, el récord bilateral de [I] y la potencia previa de [G]. Pedimos $Z_{\rm fila}=O(1)$ para cada entero fijo $k\ge1$ al usar
$$
(a,a',b,b')=(\rho-k\delta,\rho,\rho+\delta,\rho+(k+1)\delta).
$$
La constante puede depender de $k$. Este requerimiento es necesario bajo la cota cúbica por la misma prueba de §4.1 y (15). Allí cada conteo lateral tiene media $kn\delta$, la intensidad de cruces es comparable a $\delta^3$ con constantes dependientes de $k$, y para los dos controles de los orígenes siguen usándose $a',b$.

**Suficiencia directa.** Si falla la potencia tres, usamos [la prueba por cruce de óptimos](auditoria_vacio.md) §§1–5. En sus escalas $t,H,R,d$, para $\delta=\lambda d$ y $\ell=\lfloor hR\rfloor$, con probabilidad al menos $\epsilon_*>0$ tenemos $G_i=0$ en $1\le i\le\ell$ a tiempo cero, por estacionariedad. Podemos reducir $h$ de modo que $h<1$.

Para cada múltiplo fijo $s-\rho=O(d)$ y cada bloque $I$ de longitud a lo sumo $R$, en la misma sucesión se cumple
$$
\mathbb E\left|\sum_{i\in I}(\eta_i^s-s)\right|\le C H
$$
con $C$ independiente del múltiplo al avanzar el índice. En efecto se aplica el argumento de (5) del archivo citado con radio $R$ y la característica **de $s$**. La cota de presión del récord allí seleccionado vale con el mismo factor $2$ en la ventana interior, y el desplazamiento fijo $O(d)$ cabe eventualmente con margen en esa ventana. Por el puente [F] (Pu), a tiempo $t$ un origen fijo a distancia a lo sumo $R$ del centro característico paga en media un déficit positivo $O(H+R^2/t)=O(H)$, usando $H^+$ y pagando la falta de acceso con la cola exponencial del cono. Al restar los dos incrementos estacionarios desde los extremos del bloque a un mismo destino, centrados por sus medias, obtenemos la cota indicada. Cada uno tiene media cero y por tanto primera norma igual al doble de la media de su parte negativa.

Elegimos entonces $k$ grande fijo. Los conteos de $D$ en el primer cuarto y $L$ en el último cuarto de $[1,\ell]$ tienen medias $(kh\lambda/4+o(1))H$ y desviaciones absolutas medias $O(H)$ con constante independiente de $k$. Por Markov, fuera de un error menor que $\epsilon_*/4$ hay al menos $c_4H$ unidades de cada tipo en los cuartos indicados, con $c_4>0$ fijo.

Observemos la fila $x=\ell$ y los tiempos $s_1=\ell/(2v'(\rho))$, $s_2=2\ell/v'(\rho)$. Con probabilidad tendiente a uno los orígenes ganadores hacia $(x,s_1)$ para $a,b'$ están en el tercio central de la ventana, y el origen para $b$ hacia $(x,s_2)$ es negativo. Esto sólo requiere localización con error $o(\ell)$ en probabilidad. Para verificarla uniformemente, el perfil inicial en una caja de radio $C\ell$ difiere de su recta anclada en $o(\ell)$ en probabilidad por la ley de grandes números espacial en una malla finita de pendientes, el orden de los gradientes y luego el refinamiento de la malla. El cono cabe en tal caja con alta probabilidad para $C$ grande. Para cada pendiente $s$ el ganador es por tanto casi óptimo para $W_{s_j}^x(s)$ a error $o(\ell)$. Comparando con las rectas $s\pm w$ para $w$ pequeño fijo, [C] (Gauss) y la cota superior de (CU) acotan el error de velocidad en $Cw+o_{\mathbb P}(1)/w$. Se hace $w\downarrow0$. Además $v'(s)-v'(\rho)=o(1)$ en las pendientes elegidas.

En consecuencia, por (8), a tiempo $s_1$ todas las unidades $L$ seleccionadas ya salieron de la fila $x$ y ninguna de las $D$ seleccionadas salió aún de ella. A tiempo $s_2$ todas salieron. En el evento de hueco inicial, cada $G$ estaba a la izquierda de todas las $D$ elegidas o delante de todas las $L$ elegidas. Las prioridades impiden que su salida de $x$ esté estrictamente entre la salida de una $L$ elegida y la de una $D$ elegida. Por lo tanto, con probabilidad al menos $\epsilon_*/2$ hay $\ge c_4^2H^2$ pares de (14) con el segundo tiempo en $(0,s_2]$. Por estacionariedad,
$$
s_2 Z_{\rm fila}\ge \tfrac12\epsilon_* c_4^2 H^2,
\qquad
H^2/R=\sqrt{H^3/t}\to\infty.
$$
Esto contradice la cota para ese $k$ fijo. La variante ilustra que el obstáculo ya aparece en la intensidad de pares en una sola fila incluso usando sólo la geometría de dos primeras líneas.
