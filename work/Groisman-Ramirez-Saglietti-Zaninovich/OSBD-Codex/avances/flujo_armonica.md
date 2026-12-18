# Una cota sublineal para el error de transporte de la primera armónica

**13 de diciembre de 2026. Resultado parcial bajo (CU).** Tomamos $2<p\le3$ con cota de presión de orden $p$ disponible en una ampliación del compacto. Se puede tomar alguna $p>2$ por [G] (Pol). Usamos las convenciones de [armonica_anillo.md](armonica_anillo.md) §§1 y 6, con $P$ par y gradientes ordinarios en el anillo,
$$
 r=k/P,\quad c=v'(r),\quad f(a)=1+a^+,\quad
 \theta=2\pi/P,\quad \zeta=e^{\mathrm i\theta},\quad
 \nu=2/(p+1),\qquad \xi=1/(2-\nu)=(p+1)/(2p).
$$
Sean $G_P=\sum_x\zeta^x(\eta_x-r)$, $F_P=\sum_x\zeta^x f(\eta_x)$, $S_P=\mathbb E|G_P|^2$, $L_P=\mathbb E[\overline{G_P}F_P]$. Mostramos para todo $\epsilon>0$
$$
 \boxed{\displaystyle
 \|F_P\|_2\le C_\epsilon P^{\nu+\epsilon},\qquad
 |L_P-c S_P|\le C_\epsilon P^{3\nu-1+\epsilon}.}
\tag{ErrorTransporte}
$$
La primera cota se admite con cualquier función $1$-Lipschitz en vez de $f$. La segunda mejora el $O(P)$ de (FlujoArmonica) para $\epsilon<2-3\nu$. Como consecuencia de la identidad exacta de esa nota, para $P>2$,
$$
 \operatorname{Im}L_P=\tan(\pi/P)\big(P\mathbb E f(\eta_0)^2-cS_P\big)
             +O_\epsilon(P^{3\nu-2+\epsilon}).
\tag{FaseTransporte}
$$
El error aquí tiende a cero con esa elección de $\epsilon$. En §5 eliminamos $\epsilon$ en la cota cruzada para todo $2<p\le3$, y en la de $F_P$ cuando $p<3$. El término de $S_P$ sigue sin estar controlado al orden requerido para la potencia tres.

## 1. Preparación con rectas a distintas duraciones

En el levantamiento, toda altura de pendiente $a$ tiene torsión $-Pa$. En la recta inicial de pendiente $a$ usamos altura $-ax$ a cualquier entero $x$. La identificación de marcas de filas congruentes preserva todas las comparaciones de caminos por intercambio de tramos en el levantamiento. En particular se pueden comparar rectas de pendientes no múltiplos de $1/P$ sin redondearlas.

Partimos de un directo ordinario a un tiempo suficientemente negativo, con los relojes posteriores independientes. Para $s>0$, $h^{[s]}(v)$ es la altura a tiempo $v\ge0$ desde la recta de pendiente $r$ a tiempo $-s$, usando los **mismos** relojes. Escribimos $h$ para el directo ordinario, $\eta$ para sus gradientes y usamos el mismo superíndice para los de cada altura auxiliar. Las comparaciones de gradientes se harán a tiempo cero.

Usamos un $\delta>0$ arbitrariamente pequeño y fijo, por ejemplo $0<\delta<1/1000$, y
$$
                       P^{8\delta}\le s\le S=(P/K)^{1/\xi},
                       \qquad D_s=s^\xi,
$$
con $K$ grande fijo. Los eventos de error de este apartado tienen probabilidad $\le C_{\delta,N}P^{-N}$ para cada $N$ fijo. Sólo se piden cotas para familias deterministas de cardinal polinómico en $P$, permitiendo la unión sobre ellas. El valor de $N$ para cada estimación individual puede aumentarse según ese polinomio.

**Control en rectas.** En un tramo de duración fija $s$ en el rango indicado, el máximo hacia cualquier destino desde una recta de pendiente $a$ corregido sumando $ax$ difiere de $s v(a)$ en a lo sumo $P^\delta s^{1/p}$ salvo esos errores. Vale uniformemente en el compacto ampliado, también en las perturbaciones auxiliares interiores de la prueba. Para el mayorante incluso sobre todos los extremos se aplica (Clon) a la indicadora de excedencia, luego (VenN) de [multilineas.md](multilineas.md) §3 sobre $O(1+P/s^\xi)$ ventanas. Para el minorante basta un puente (Ban) con desplazamiento $\lfloor sv'(a)\rfloor$ por destino, con momentos de todo orden a escala $s^{1/p}$ salvo fallo de acceso menor que cualquier potencia inversa de $s$. Al tomar $K$ suficientemente grande lo mismo vale para las duraciones entre $s$ y $2s$ que aparezcan al prolongar una recta, incluso si $s=S$. El mayorante para cualquier duración determinista menor que $s$ con el mismo error $P^\delta s^{1/p}$ es de nuevo (VenN), incluida la duración cero. Se permite cambiar la constante del error por un múltiplo fijo.

Para todo óptimo hacia cualquier destino desde tal recta de horizonte $s$, el desplazamiento $m$ de su tramo final de longitud $b$ satisface
$$
          |m-bv'(a)|\le C P^\delta D_s
                \quad(0\le b\le s).
\tag{TuboRecta}
$$
En efecto para $b$ entero se acota el premio anterior por el mayorante a pendiente $a$ y el posterior por las dos pruebas a pendientes $a\pm s^{\xi-1}$. Se resta el minorante de la recta para todo el trayecto. Por (CU), como $s(s^{\xi-1})^2=s^{1/p}$, resulta la cota deseada. Para los valores intermedios basta monotonía del desplazamiento y agregar $b=s$ a la malla. Si un salto tiene lugar justo en un extremo aleatorio se admiten sus dos lados. Se usa también (TuboRecta) con horizontes entre $s$ y $2s$.

**Encaje de gradientes.** Sea
$$
 a_s=P^\delta s^{\xi-1},\qquad
 h^{[s],\pm}=\text{altura desde la recta de pendiente }r\pm a_s
             \text{ a tiempo }-s .
$$
Como $1-\xi\ge1/4$, se tiene $a_s\le P^{-\delta}$. Para todo $s\le s'\le S$ en el rango y con las familias deterministas indicadas,
$$
 \boxed{\displaystyle
 \eta_i^{[s],-}(0)\le
 \eta_i^{[s']}(0),\ \eta_i(0)
 \le\eta_i^{[s],+}(0)\quad\text{para cada }i .}
\tag{EncajeTransporte}
$$
Esta notación significa que ambos perfiles centrales están entre las mismas dos cotas.

Lo demostramos mediante el intercambio de (Orden) de [palm_unidades.md](palm_unidades.md) §2 y [cortes_duales.md](cortes_duales.md) §2.1, aplicado ahora directamente en el levantamiento del anillo. Tomamos un factor $L$ grande fijo. En un horizonte $u\ge s$ se compara la recta corta de pendiente $r+\sigma a_u$, $\sigma=\pm1$, con la recta más larga de horizonte $U\in[u,Lu]$ y pendiente $r+\sigma a'$, $0\le a'\le\vartheta a_u$, donde $\vartheta>0$ es pequeña fija. Por (CU) hay $k_0,K_0>0$ que acotan inferior y superiormente la separación de la tangente dividida por el cuadrado de la perturbación. El desplazamiento $n$ del óptimo corto satisface
$$
                 \sigma(n-cu)\ge k_0 a_u u/2 .
$$
En efecto se usan el mayorante a $r$ y el minorante a $r+\sigma a_u$, con errores $O(P^\delta u^{1/p})=o(u a_u^2)$. Para el desplazamiento $n'$ del último tramo de duración $u$ del óptimo largo, se acota la parte anterior a su pendiente y el último tramo a pendientes $r+\sigma a'\pm\vartheta a_u$. Al comparar con el minorante de la recta larga se obtiene
$$
 \vartheta a_u|n'-cu|
 \le 4K_0\vartheta^2 u a_u^2+O_L(P^\delta u^{1/p}).
$$
Elegimos $\vartheta$ pequeña para que $|n'-cu|\le k_0 a_u u/4$ para $P$ suficientemente grande. Con $\sigma=+1$ se compara el óptimo corto hacia $i$ con el largo hacia $i-1$. Con el signo negativo se invierten los destinos. Como $a_u u=P^\delta u^\xi$, los dos caminos se encuentran en el levantamiento en el tramo común. Intercambiando colas se obtiene la dominación del gradiente corto sobre el largo en el signo positivo y la desigualdad inversa en el negativo.

Elegimos $L$ con $L^{\xi-1}\le\vartheta$ y enlazamos horizontes $s,Ls,\ldots$ hasta el mayor $u\le s'$ de la lista. Se termina con la recta de horizonte $s'$ y $a'=0$. Para terminar con el directo ordinario se usa la misma lista hasta el mayor $u\le S$, tomando el último horizonte $U=S$ con entrada ordinaria. El rango corregido de esa entrada es $\le P^\delta P^\nu$ salvo las mismas probabilidades por (GlobalN) de [multilineas.md](multilineas.md) §16.1. Como $u\ge S/L$, este rango es $O_{K,L}(P^\delta u^{1/p})$, absorbible en la comparación del último tramo con $a'=0$. Se paga el rango al comparar el máximo del perfil inicial y el de la recta. Esto prueba (EncajeTransporte).

Hay dos consecuencias que usaremos. En primer lugar, para todo intervalo $I$ de longitud $\le C P^\delta D_s$ en el levantamiento se tiene
$$
 \sum_{i\in I}(\eta_i^{[s],+}(0)-\eta_i^{[s],-}(0))
       \le C' P^{2\delta}s^{1/p}.
\tag{BloqueTransporte}
$$
Se telescopa y se usa el control de las dos rectas en ambos extremos, con costo $2|I|a_s+O(P^\delta s^{1/p})$. La suma mide también un mayorante de la suma de las diferencias absolutas de cualesquiera dos de los perfiles intermedios sobre el intervalo.

En segundo lugar, si $P^{8\delta}\le w\le s$, para cualquier óptimo hacia $x+d$ a tiempo $w$, con $d=\lfloor c w\rfloor$, desde $h(0)$ o $h^{[s]}(0)$, su origen $y$ en el levantamiento con destino fijado satisface
$$
                     |y-x|\le C P^\delta w^\xi .
\tag{OrigenTransporte}
$$
Para verlo se aplica (EncajeTransporte) a escala $w$. Entre dos alturas con gradientes ordenados, hacia el mismo destino, el origen de todo óptimo del perfil intermedio está entre el mínimo origen óptimo del perfil de gradientes mayores y el máximo origen óptimo del de gradientes menores. En efecto la diferencia de los premios que proceden de las entradas es monótona en el origen. Si un ganador intermedio estuviera más allá del extremo correspondiente, sería también ganador del comparador y lo contradiría. Los óptimos de cada comparador se prolongan hacia atrás hasta la recta inclinada a tiempo $-w$. Aplicando (TuboRecta) en horizonte $2w$ al tramo final y $|v'(r\pm a_w)-c|\le C a_w$ se obtiene (OrigenTransporte).


## 2. Sumas de Fourier de observables locales

En las aplicaciones a $F_P$ restamos primero la constante $f(0)$, que desaparece al sumar en la primera frecuencia. Podemos pues suponer $|f(a)|\le |a|$ para la estimación de la norma. Ponemos
$$
                     Q_s(x)=f(\eta_x^{[s]}(0)).
$$
Si $s\le s'\le2s$ y $s'\le S$, para cualquier intervalo de longitud $\le C P^\delta D_s$,
$$
 \sum_{x\in I}|Q_{s'}(x)-Q_s(x)|
     \le C' P^{2\delta}s^{1/p}
\tag{SumaSector}
$$
por (BloqueTransporte). El mismo mayorante vale al reemplazar el perfil largo por el ordinario, aunque para éste no afirmamos independencia entre sectores.

**Independencia en bandas.** Para las dos rectas hay versiones locales de los campos que coinciden con los originales salvo un fallo menor que cualquier potencia inversa de $P$, simultáneamente en los sitios pedidos. Para cada $x$ se usan sólo las marcas a tiempos $v\in[-s',0]$ dentro de una banda de radio $M=C_1P^\delta D_s$ centrada en $x+c v$ en el ciclo. Se restringen a esa banda los caminos de la recta hacia $x$ y $x-1$ para cada altura que define el gradiente. Basta (TuboRecta) y tomar $C_1$ fijo suficientemente grande. La definición se hace en el levantamiento conservando la torsión, con las filas de los caminos a distancia a lo sumo $M$ del centro levantado y controlando los dos lados de los saltos. Si algún conjunto de candidatos es vacío se devuelve cero en la variable local. La definición es covariante bajo traslaciones enteras en $x$ al corregir cada altura por su pendiente. Las variables locales tienen media constante en $x$.

Los errores de sustitución son despreciables en toda norma fija, incluso después de una suma polinómica de términos. En efecto a horizonte $\le 2S$ todo valor desde la recta corregido en el destino tiene valor absoluto acotado por $C$ veces el número de marcas del anillo en ese horizonte para las trayectorias existentes, pues las cantidades de avances y cobros se acotan por ese número. Tiene momentos de crecimiento a lo sumo polinómico. Para la altura ordinaria usaremos diferencias de valores corregidos acotadas por el rango corregido inicial más una constante por el número de marcas. Así basta Hölder con el orden de fallo elegido suficientemente grande. Lo mismo vale al estimar los errores de todos los sucesos de §1, sin exigir que sean medibles en la banda local.

Partimos el período en $O(1+P/M)$ intervalos de longitud a lo sumo $M$, todos de longitud comparable a $M$ si $M<P$, con un solo intervalo si $M\ge P$. Las sumas por intervalo de las variables locales multiplicadas por $\zeta^x$, una vez centradas, son independientes para intervalos a distancia cíclica $>2M+2$. Es suficiente la independencia por pares a esa distancia, porque cada intervalo tiene sólo $O(1)$ vecinos a distancia menor o igual. La independencia sigue de la disjunción a cada tiempo de las bandas, incluso si dan muchas vueltas durante el horizonte. Si $B$ mayoriza las segundas normas de las sumas locales por intervalo antes de centrar, la segunda norma de la suma completa es $\le C (1+P/M)^{1/2} B$, desarrollando el cuadrado de la suma centrada y usando Cauchy–Schwarz. El centrado desaparece de la suma completa por la media constante de los campos y $\sum_x\zeta^x=0$.

Con (SumaSector) y la sustitución anterior, resulta
$$
 \left\|\sum_x\zeta^x(Q_{s'}(x)-Q_s(x))\right\|_2
 \le C_\delta (P/D_s)^{1/2} P^{2\delta}D_s^\nu
 \le C_\delta P^{\nu+2\delta},
$$
porque $D_s\le P$ y $\nu\ge1/2$. Si $s=S$ y se compara con el directo ordinario, basta (SumaSector) en $O_K(1)$ intervalos sin requerir independencia. En el horizonte inicial $s_0=P^{8\delta}$ el valor absoluto de $Q_{s_0}(x)$ cuesta a lo sumo $C P^{5\delta}$ en segunda norma, usando el control de la recta en dos sitios de §1. Aplicando la estimación por bandas con $M=C_1 P^\delta D_{s_0}$, resulta una segunda norma de la suma de Fourier en ese horizonte $\le C_\delta P^{1/2+10\delta}$, pues $M=O(P^{7\delta})$. Sumando las diferencias para horizontes que se duplican desde $s_0$ y acaban en $S$ se obtiene
$$
                       \|F_P\|_2\le C_\delta P^{\nu+11\delta}.
\tag{ActividadTransporte}
$$
Esta prueba vale para cualquier función $1$-Lipschitz y utiliza la pendiente $r$ sólo en el flujo de los perfiles.

## 3. Promediar los incrementos sobre los mismos sectores

Para $P^{8\delta}\le w\le S$, $d=\lfloor c w\rfloor$ y $w\le s\le S$ ponemos
$$
 Y_s(x)=h_{x+d}^{[s]}(w)+rd-h_x^{[s]}(0)-w v(r).
$$
Se define $Y(x)$ con el perfil ordinario. Fijado $w$, escalamos el horizonte pasado $s$ y dejamos fijos los relojes en $[0,w]$. En la comparación $s\le s'\le 2s$ del apartado anterior, la fórmula de máximo y (OrigenTransporte) muestran
$$
 |Y_s(x)-Y_{s'}(x)|
 \le\sum_{|i-x|\le C_2 P^\delta w^\xi}
              |\eta_i^{[s]}(0)-\eta_i^{[s']}(0)|.
$$
En efecto en cada dirección se evalúa en el otro perfil el camino ganador del primero. Al restar las alturas en $x$ al tiempo cero, sólo queda la diferencia entre los incrementos de la entrada desde $x$ al origen de dicho camino. Para intervalos $I$ como en (SumaSector), sumando y aplicando (BloqueTransporte) al intervalo ensanchado se obtiene
$$
           \sum_{x\in I}|Y_s(x)-Y_{s'}(x)|
            \le C P^{3\delta}w^\xi D_s^\nu .
\tag{SumaTemporal}
$$
También aquí se admite en el lado izquierdo reemplazar el horizonte largo por el directo ordinario.

La sustitución por versiones locales en la comparación de las dos rectas vale como antes porque $h^{[s]}(w)$ es el resultado desde la recta de horizonte $s+w\le2s$. La banda se prolonga hasta $w$ con el mismo centro $x+c v$ y radio $M=C_1 P^\delta D_s$, aumentando $C_1$ si hace falta. Para $s'$ se usa $s'+w\le 2s'\le4s$ y (TuboRecta) con su propia escala $s'$. Por (SumaTemporal) se concluye entonces
$$
 \left\|\frac1P\sum_x\zeta^x(Y_s(x)-Y_{s'}(x))\right\|_2
 \le C_\delta P^{-1}(P/D_s)^{1/2}P^{3\delta}w^\xi D_s^\nu
 \le C_\delta P^{\nu-1+3\delta}w^\xi .
$$
La última comparación entre $S$ y el perfil ordinario se hace sin independencia, con el mismo costo. En el primer horizonte $s=w$ el control de la recta a horizontes $w,2w$ da directamente $|Y_w(x)|\le C P^\delta w^{1/p}$ salvo el fallo admitido. Por sectores su suma de Fourier dividida por $P$ cuesta en segunda norma
$$
 C_\delta P^{2\delta} w^{1/p}\sqrt{D_w/P}
 \le C_\delta P^{\nu-1+2\delta} w^\xi ,
$$
pues $w^{1/p}=D_w^\nu$ y $D_w\le P$. Al sumar en los horizontes que se duplican desde $w$ y terminan en $S$, estas estimaciones dan
$$
 \left\|\frac1P\sum_x\zeta^x Y(x)\right\|_2
     \le C_\delta P^{\nu-1+4\delta}w^\xi .
$$
Como en (GiroArmonica) se pasa al gradiente por el factor $P(\zeta-1)$ y se reemplaza $d$ por $cw$ en la fase al costo $O(P^{\nu-1})$ por (GlobalN). Con $Z(w)=e^{-\mathrm i\theta cw}G_P(w)$ resulta
$$
                \|Z(w)-Z(0)\|_2
       \le C_\delta P^{\nu-1+4\delta} w^\xi
                 \quad(P^{8\delta}\le w\le S).
\tag{GiroTransporte}
$$

## 4. Cálculo a tiempo cero

Usamos $f(a)=1+a^+$. Por el generador la deriva del proceso $Z$ es
$$
 A(s)=e^{-\mathrm i\theta c s}
      \big((\zeta-1)F_P(s)-\mathrm i\theta c G_P(s)\big),
$$
de norma dos $\le C_\delta P^{\nu-1+11\delta}$ por (ActividadTransporte) y (GlobalN). La variación cuadrática media de su martingala compensada por unidad de tiempo es $|\zeta-1|^2P\mathbb E f(\eta_0)^2\le C/P$ por (MomN). Para $w\le P^{8\delta}$ se tiene pues
$$
 \|Z(w)-Z(0)\|_2\le C_\delta\big(P^{\nu-1+11\delta}w+\sqrt{w/P}\big).
$$
En particular en todo $1\le w\le S$ se cumple (GiroTransporte) con $20\delta$ en vez de $4\delta$.

Retomamos $g(w)=\mathbb E[\overline{Z(0)}(Z(w)-Z(0))]$ y la identidad exacta de [armonica_anillo.md](armonica_anillo.md) §6.2. Para $w$ diádico en $[1,S]$,
$$
 \left|\frac{g(2w)}{2w}-\frac{g(w)}w\right|
    \le C_\delta P^{2\nu-2+40\delta}w^{2\xi-1}.
$$
Como $2\xi-1>0$, sumar hasta $S$ cuesta a lo sumo $C_\delta P^{3\nu-2+40\delta}$, usando $S^{2\xi-1}=O(P^\nu)$. En el mayor diádico $w\le S$, $\left|g(w)/w\right|\le 2S_P/w\le C P^{3\nu-2}$ por (GlobalN). Hacia cero se reemplaza en el producto de incrementos el segundo por la integral de la deriva, por ortogonalidad de la martingala futura. La suma para diádicos $w<1$ cuesta
$$
 C_\delta\sum_{w<1}
 \big(P^{\nu-1+11\delta}w+\sqrt{w/P}\big)P^{\nu-1+11\delta}
 \le C_\delta P^{2\nu-2+22\delta}.
$$
Por continuidad en segunda norma de la deriva a período fijo se obtiene
$$
 \big|(\zeta-1)L_P-\mathrm i\theta c S_P\big|
       =|g'(0)|\le C_\delta P^{3\nu-2+40\delta}.
$$
La corrección de $\mathrm i\theta/(\zeta-1)$ a uno cuesta $O(S_P/P)=O(P^{2\nu-1})$ en la ecuación para $L_P$. Basta elegir $\delta<\epsilon/41$ para concluir (ErrorTransporte).

La estimación usa el orden de los caminos y el acoplamiento de todos los horizontes por las mismas marcas, como en [sincronizacion.md](sincronizacion.md) §§5 y 7. No usa el evento de sincronización ante el fallo ni presupone su exclusión. El control obtenido aproxima la covarianza por la contribución de la velocidad característica. Aún falta controlar $S_P$ sin asumir la potencia buscada.


## 5. Eliminar la pérdida de potencia en la covarianza

Refinamos la estimación por bandas. Para una potencia disponible $2<p\le3$ se obtiene
$$
 \boxed{\displaystyle
 |L_P-c S_P|\le C P^{3\nu-1},\qquad
 \operatorname{Im}L_P=\tan(\pi/P)\big(P\mathbb E f(\eta_0)^2-cS_P\big)
              +O(P^{3\nu-2}) .}
\tag{TransporteExacto}
$$
Para $2<p<3$ también se obtiene $\|F_P\|_2\le C P^\nu$, con la misma extensión a funciones $1$-Lipschitz. Las constantes pueden depender de $p$. No obtenemos la cota de $F_P$ sin pérdida en el caso $\nu=1/2$.

### 5.1. Tolerancias según la escala

Sea $n_s=P/D_s\ge K$ en el rango de §1. Mantendremos un $\delta$ pequeño fijo para el corte $P^{8\delta}$, y elegiremos $0<\beta<\delta/4$. Denotamos $\lambda_s=n_s^\beta$. En cada comparación a escala $s$ de §1, podemos usar un factor $a$ en vez de $P^\delta$ en todas las tolerancias de ese apartado, incluyendo la definición de la perturbación $a u^{\xi-1}$ en **todos** los horizontes $u\ge s$ de los enlaces que parten de $s$. Tomamos $a_0\le a\le P^\delta$ con $a_0$ suficientemente grande fijo. Para una comparación entre $s$ y $s'\in[s,2s]$ o entre $s$ y el directo ordinario, el error de probabilidad es a lo sumo
$$
              C_Q n_s^2 a^{-Q}+ C_N P^{-N}
\tag{ColaTransporte}
$$
para cada $Q,N$ fijos. La afirmación incluye todos los sitios y los controles de (TuboRecta) para las rectas de horizontes $s,s'$, y de horizontes $s+w,s'+w$ para un $w\le s$ fijo. También incluye (OrigenTransporte) a escala $s$ para un horizonte pasado $s'\ge s$ arbitrario hasta $S$, o para el perfil ordinario.

Para probarlo, en un horizonte $u\ge s$ de los enlaces, los minorantes de las rectas **para todos los destinos** se pagan con $O(1+P/u^\xi)$ ventanas usando la versión directa de (SimN) de [multilineas.md](multilineas.md) §§12.2 y 16.1. Para cada ventana de tamaño $\lceil u^\xi\rceil$ se toma un origen característico de su centro redondeado. El costo uniforme en la ventana tiene momentos de todo orden a escala $u^{1/p}$, salvo error menor que cualquier potencia inversa de $u$. La unión de estos últimos errores es admisible porque $u\ge P^{8\delta}$. Se usa Markov en el umbral $a u^{1/p}$. Para el mayorante sobre todos los extremos se usa (VenN) como antes. En el último enlace con el perfil ordinario se usa (GlobalN) con factor $a$. Los errores de premios en los enlaces son $O_L(a u^{1/p})$, frente a la separación $a^2u^{1/p}$. Se aumenta $a_0$ según $L,K$ y las constantes de (CU). El número de enlaces desde $s$ está acotado por $C(1+\log n_s)$.

Para (TuboRecta) se evita la unión sobre los tiempos enteros. En un horizonte $u$ comparable a $s$ se exigen los mayorantes de las tres pendientes en celdas diádicas de duración $u_l=u2^{-l}\ge1$ con tolerancia $a u^{1/p}2^{-l/(2p)}$. Como en [sincronizacion.md](sincronizacion.md) §11.2, la suma de errores de probabilidad vale a lo sumo
$$
 C n_s\sum_{l\ge0}2^{(1+\xi)l}\exp(-c a2^{l/(2p)})
    \le C_Q n_s a^{-Q}.
$$
Para celdas de duración acotada se puede usar (VenN) con un horizonte de comparación acotado suficientemente grande. Se descompone cada tramo en a lo sumo dos celdas por nivel y dos restos de largo acotado, prolongados verticalmente a sus respectivas celdas completas. Esto da el mismo mayorante para todo subintervalo con costo $C a u^{1/p}$. La comparación con perturbaciones $\pm u^{\xi-1}$ alrededor de la pendiente correspondiente da el tubo. Se obtiene así (ColaTransporte).

### 5.2. Segundas normas de las sumas por intervalos

Se toma como radio determinista de las bandas
$$
                      M=C_1 a_0\lambda_s D_s .
$$
Para las comparaciones de $s$ con $s'\in[s,2s]$, sean $X_I$ las sumas complejas en los intervalos de §2, con pesos $\zeta^x$, antes de dividir por $P$. Usamos $X_I^Q$ para las diferencias de $Q$ y $X_I^Y$ para las de $Y$, con $P^{8\delta}\le w\le s$. Se tiene para cualquier $q$ fijo
$$
 \|X_I^Q\|_q\le C_{\beta,q}\lambda_s^2 D_s^\nu,\qquad
 \|X_I^Y\|_q\le C_{\beta,q}\lambda_w^3 w^\xi D_s^\nu.
\tag{NormaSector}
$$
Las cotas valen también para el paso de $S$ al ordinario.

En efecto se ensayan las tolerancias $a=2^j a_0\lambda_s$ hasta $P^\delta$ y se toma la primera exitosa, sin exigir monotonía de los sucesos. Al dividir esa tolerancia por $\lambda_s$ tiene momentos de todo orden fijo en el éxito, por (ColaTransporte) tomando $Q$ grande según $\beta,q$. El fallo de la última tolerancia es menor que cualquier potencia inversa de $P$ y se paga con las cotas polinómicas de §2. Para (OrigenTransporte) en la comparación temporal se hace aparte la misma selección a escala $w$ para los dos perfiles, con tolerancia $a'=2^{j'}a_0\lambda_w$. Con los controles elegidos, (BloqueTransporte) se verifica en la ventana ensanchada de largo $\le M+C a' w^\xi$, con costo
$$
 C\big(a D_s^\nu+(M+C a'w^\xi)a s^{\xi-1}\big)
          \le C'(a^2+aa')D_s^\nu .
$$
Para las sumas espaciales basta el término de $a^2$ sin ensanchar. Para las temporales se multiplica este mayorante por $C a'w^\xi$ según §3. Como $\lambda_s\le\lambda_w$, Hölder da (NormaSector).

Para la primera suma temporal, en $s=w$ sin diferencia, las mismas cotas de rectas con tolerancia elegida dan
$$
 \left\|\sum_{x\in I}\zeta^x Y_w(x)\right\|_q
           \le C_{\beta,q}\lambda_w^2 D_w^{1+\nu}.
\tag{InicialSector}
$$

### 5.3. Mantener la independencia y sumar

Con esta sustitución de tolerancias no bastaría pagar el fallo de localización por el número total de marcas. Para cada intervalo $I$ sustituimos $X_I$ por la **esperanza condicional** dada la restricción de los relojes a la unión de las bandas de radio $M$ correspondientes a sus sitios. Para el paso al ordinario en $S$ no se hace esta sustitución. Para estimar el error de los demás términos copiamos independientemente todos los relojes fuera de esa unión, manteniendo los de adentro. La suma $X'_I$ calculada con esa copia difiere de $X_I$ con probabilidad $\le C_B n_s^{-B}$ para todo $B$ fijo. En efecto basta que las dos realizaciones satisfagan (TuboRecta) con tolerancia $a_0\lambda_s$ y tomar $C_1$ grande para que los máximos restringidos a las bandas reproduzcan los dos resultados. Se usa (ColaTransporte) en cada realización ordinaria, con $Q$ elegido según $\beta,B$. Se siguen usando aquí sólo trayectorias desde la recta. En particular para la suma temporal es suficiente la localización de los horizontes largos $s+w,s'+w$ y de $s,s'$.

Por Jensen y Hölder, la segunda norma de la diferencia con la esperanza condicional es a lo sumo $\|X_I-X'_I\|_2\le C_B n_s^{-B/4}\|X_I\|_4$. Sumando esos errores sobre a lo sumo $C n_s$ intervalos se absorben en las cotas de abajo. Las esperanzas condicionales conservan la media de cada suma, y por tanto la suma de las medias es cero. Son independientes a distancia $>2M+2$, de modo que se aplica la estimación de §2 con $O(n_s)$ intervalos. Resultan, para las diferencias completas,
$$
 \begin{aligned}
 \left\|\sum_I X_I^Q\right\|_2
     &\le C_\beta \sqrt{n_s}\lambda_s^2 D_s^\nu,\\
 \left\|\frac1P\sum_I X_I^Y\right\|_2
     &\le C_\beta P^{-1}\sqrt{n_s}\lambda_w^3 w^\xi D_s^\nu .
 \end{aligned}
$$
Para el paso al ordinario basta $n_S=K$ fijo. El término inicial temporal de (InicialSector), ya dividido por $P$ y sumado, cumple la segunda desigualdad con $s=w$.

Cuando $\nu>1/2$ tomamos $\delta$ con $10\delta<\nu-1/2$ y $2\beta<\nu-1/2$. La primera cota se suma sobre los horizontes de §2 porque el término es $C_\beta P^\nu n_s^{1/2-\nu+2\beta}$ y el inicial de §2 está absorbido. Esto prueba la afirmación sobre $F_P$.

En la segunda cota, para todo $\nu\ge1/2$ basta contar $O(1+\log n_w)$ horizontes ya que $\sqrt{n_s}D_s^\nu\le P^\nu$. Así,
$$
               \|Z(w)-Z(0)\|_2
         \le C_\beta P^{\nu-1}w^\xi n_w^{4\beta}
                   \qquad(P^{8\delta}\le w\le S).
$$
Se paga la corrección de fase como en §3. En el cálculo de §4, la contribución de estos $w$ diádicos se suma con $2\xi-1-8\beta\xi>0$ y da $O(P^{3\nu-2})$. Para los tiempos menores que $P^{8\delta}$ bastan las cotas anteriores de §4, de costo total a lo sumo $C_\delta P^{2\nu-2+48\delta}$, absorbible porque $48\delta<\nu$. En particular para $\nu=1/2$ no se necesita eliminar la pérdida de (ActividadTransporte). Esto concluye (TransporteExacto). El argumento aporta sólo una aproximación al término cruzado. Con la potencia disponible $p<3$ el término principal en (FaseTransporte) puede seguir creciendo en módulo al orden $P^{2\nu-1}$.


**Corolario.** Bajo (CU), para $2<p<3$ cada una de las condiciones $\|F_P\|_2=O(P^\nu)$ y $\|D_P^{\rm neg}\|_2=O(P^\nu)$ es equivalente a la potencia $p$ de presión, localmente en compactos interiores. La necesidad para ambas se acaba de ver con las funciones $1+x^+$ y $(-x)^+$. Para la suficiencia se aplica (FlujoArmonica) o (TransporteExacto) a una potencia inicial $p_0>2$ y se usa Cauchy–Schwarz. En el primer caso $c S_P\le C P^\nu\sqrt{S_P}+CP$ y en el segundo $(1-c)S_P\le C P^\nu\sqrt{S_P}+CP$, pues $F_P-G_P=D_P^{\rm neg}$. Se concluye por [armonica_anillo.md](armonica_anillo.md) §1. La suficiencia vale también para $p=3$.

