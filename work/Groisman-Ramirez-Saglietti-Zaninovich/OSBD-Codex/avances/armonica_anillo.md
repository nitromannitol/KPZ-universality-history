# Basta controlar la primera armónica espacial en el anillo

**13 de diciembre de 2026. Equivalencia bajo (CU).** En [predictor_anillo.md](predictor_anillo.md) §6 se reduce la potencia de presión a correlaciones temporales usando pruebas de Fourier en la entrada. Aquí probamos un criterio estático con **un solo modo** de los gradientes ordinarios, a frecuencia $2\pi/P$. También basta el ajuste de la diferencia de alturas corregidas entre los dos lados opuestos de un anillo par. La prueba usa una banda de puentes altos de [objetivo.md](objetivo.md) §18, seguida de una segunda losa que permite observar una altura alta en todo un arco en esperanza condicional. La estimación crítica de ese modo espacial queda abierta.

## 1. Enunciado

Sea $P$ par y $r=k/P$, $k$ entero. El perfil $h$ tiene torsión $-k$ y gradientes enteros $\eta_i=h_{i-1}-h_i$ en el equilibrio ordinario del anillo, invariante por rotación e independiente de los relojes futuros. Ponemos $U_i=h_i+ri$ y
$$
 C_P=\frac1P\sum_{x=1}^P U_x \exp(2\pi\mathrm i x/P),\qquad
 G_P=\sum_{x=1}^P(\eta_x-r)\exp(2\pi\mathrm i x/P).
$$
Estas variables no dependen del anclaje de las alturas. Como $\eta_x-r=U_{x-1}-U_x$, se cumple $G_P=P(\exp(2\pi\mathrm i/P)-1)C_P$.

**Teorema.** Sea $2<p\le3$, $\nu=2/(p+1)$. Bajo (CU) son equivalentes, localmente en compactos interiores de pendientes,

1. $\Delta_b(r)=O(b^p)$ para todas las pendientes reales.
2. $G_P/P^\nu$ es una familia ajustada.
3. $(U_{P/2}-U_0)/P^\nu$ es una familia ajustada.

En 2 y 3 se puede pedir, en lugar del ajuste, una cota de cualquier momento fijo positivo. En 3 se admite reemplazar $P/2$ por cualquier elección determinista $d_P$ con $d_P/P$ acotado en un compacto de $(0,1)$. En particular para (Objetivo) basta la estimación de segundo momento
$$
 \boxed{\displaystyle
 \mathbb E\left|\sum_{x=1}^P(\eta_x-r)\exp(2\pi\mathrm i x/P)\right|^2
 \le C_K P,\qquad k/P\in K .}
 \tag{PrimeraArmonica}
$$
La necesidad de 2 y 3 con todas las cotas de momentos se sigue de (GlobalN) de [multilineas.md](multilineas.md) §16.1, pues $|C_P|\le\operatorname{osc} U$. Para $p=3$ el retorno a la distancia de la primera discrepancia es por [I] (Vacio), con los márgenes de compactos de [objetivo.md](objetivo.md) §18.6.

## 2. Escalas e insumos

Suponemos que falla la potencia $p$ y tomamos la selección de [multilineas.md](multilineas.md) §2 y [cruces.md](cruces.md) §2. Las cantidades siguientes corresponden al récord,
$$
 H\to\infty,\quad 2<p_-<p_0<p,\quad
 c_0 H^{p_0}\le t=o(H^p),\quad R=\sqrt{tH},\qquad
 \rho\ \text{pendiente del récord}.
$$
Se fija primero un entero grande $J$. Usamos
$$
 A=J^{7/6},\quad P=2\lceil AR/2\rceil,\quad
 k=\lfloor P\rho+1/2\rfloor,\quad r=k/P,\quad c=v'(r),\qquad V=v_P(r).
$$
Las cotas usadas para elegir $J$ tendrán constantes independientes de $J$ al avanzar suficientemente en el récord para cada $J$ fijo. Abreviamos $\nu_-=2/(p_-+1)<2/3$. Usamos los siguientes insumos.

* Por (EscalaAnillo) de [objetivo.md](objetivo.md) §18.3,
$$
 \mathbb E\operatorname{osc} U\le C A^{\nu_-} H,\qquad
 0\le v(r)-V\le C A^{-2(p_--1)/(p_-+1)} H/t .
 \tag{BordesArmonica}
$$
La prueba allí usa $A=J^{6/5}$ para las aplicaciones posteriores, pero las dos cotas se obtienen para todo $A$ grande fijo, usando $w=t(A/K_1)^{2p_-/(p_-+1)}$ en los puentes. Se redondea aquí el período al par siguiente. Como en (Rango) de [cruces.md](cruces.md) §3, para cada $A$ fijo además $\|\operatorname{osc} U\|_2\le C_A H$.
* Para $w/t$ fijo, o $t^{1/4}\le w\le t$, sean
$$
 B_w=\min\{\sqrt w,\ H\max((w/t)^{1/p},(w/t)^{1/p_-})\},\qquad R_w=\sqrt{wB_w}.
$$
El máximo $W_w(y)$ del premio más $y$ por el desplazamiento sobre todos los caminos de una losa de duración $w$ en el anillo satisface
$$
 \mathbb P\{W_w(y)>wv(y)+a B_w\}\le C(1+P/R_w)e^{-a},\qquad a\ge0 .
 \tag{SuperiorArmonica}
$$
Es (TodoAnillo) de la misma sección, con la uniformidad de [cruces.md](cruces.md) §2. Vale también en las pendientes $y=r+O_J(R/t)$ usadas más abajo, con constante uniforme una vez dentro del margen del récord. El control usa el desdoblamiento de los relojes en funciones crecientes del máximo y la cota por ventanas de destinos de largo $R_w$. No requiere una cota inferior sobre $P/R_w$.
* Si $P\ge K_1 R_w$, con $K_1$ suficientemente grande fijo, el puente de desplazamiento $m=wv'(y)$ entero entre dos sitios fijados puede realizarse con premio inclinado a $y$ al menos $wv(y)-D$, con $D\ge0$ de primera media $\le C B_w$, salvo un fallo de probabilidad menor que cualquier potencia inversa de $w$. Es (Ban) en la extensión de [cruces.md](cruces.md) §2. Se pide aquí en la dirección exacta de $y$, por lo que $K_1$ no crece con el desvío del desplazamiento respecto de la dirección de $r$.

Anclamos $h_0(0)=0$, de modo que $\mathbb E U_x(0)=0$ en todo sitio del levantamiento por rotación de los gradientes y masa fija. Escribimos $U_x(s)=h_x(s)+rx$ sin reanclar. Así $\mathbb E U_x(s)=sV$ a tiempo ordinario.


## 3. Forzar una elevación sobre un arco

Por [objetivo.md](objetivo.md) §18.4 (PuenteAlto) hay $u=\tau t$, $n=cu+O(R)$ entero, $z>0$, $\pi_*>0$ y $D_*>0$ fijos en sus respectivos órdenes tales que en duración $u$ desde un sitio dado hay probabilidad al menos $\pi_*$ de un puente con desplazamiento $n$ y premio inclinado a $r$ al menos $uv(r)+zH$, dentro de la banda de radio $D_*R$ alrededor de la recta entre sus extremos. Aquí se usa el confinamiento del puente de la recta y su transferencia a la banda periódica, de ancho menor que el período, así como el error $O(t/P)=o(H)$ por redondeo de la pendiente. La perturbación de la velocidad en $n$ cuesta $O(t/P)=o(R)$.

Ponemos $T=Ju$. Durante $[0,T]$ pedimos estos $J$ éxitos sucesivos desde $0,n,\ldots,(J-1)n$ y denotamos su intersección por $E$. Cada éxito se formula como existencia de un camino en su banda, que a conveniencia ampliamos dos filas. Es creciente al agregar marcas y sólo consulta los relojes de su banda. Los $J$ sucesos son independientes y $\mathbb P(E)\ge\pi_*^J$. La altura corregida en $Jn$ a tiempo $T$ es al menos $T v(r)+zJH$ en $E$.

Sea $x_*=Jn+\lfloor cT\rfloor$ y consideremos la salida a tiempo $2T$. Definimos
$$
 a_x=\mathbb E[U_x(2T)-2TV\mid E].
$$
Para toda $x$, $a_x\ge0$ por asociación de Poisson entre $E$ y la altura, creciente en todas las marcas para cada entrada. La entrada es independiente de $E$. Se puede usar la aproximación por celdas de [sincronizacion.md](sincronizacion.md) §2, primero para recortes crecientes de la altura, y después pasar al límite por integrabilidad a tiempo y período fijos.

Afirmamos que para $\theta>0$ fija suficientemente pequeña y todo $J$ suficientemente grande,
$$
 a_x\ge (z/2)JH\qquad\text{si}\qquad d_P(x,x_*)\le\theta J R,
\tag{ArcoAlto}
$$
donde $d_P$ denota la distancia en el ciclo al usarse con dos argumentos. En la segunda losa $[T,2T]$, para cada uno de esos destinos elegimos el desplazamiento $m=\lfloor cT\rfloor+d$ desde $Jn$, con $|d|\le\theta J R$ entero. Tomamos $y$ con $v'(y)=m/T$. Por (CU) existe en la ampliación de pendientes, a distancia $O((|d|+1)/T)=O(R/t)$ de $r$. Por (CU) también,
$$
 T v(y)+(r-y)m\ge T v(r)-C (|d|+1)^2/T .
$$
Se aplica el puente de §2, porque $B_T=H(J\tau)^{1/p_-}$ y $R_T=R(J\tau)^{(p_-+1)/(2p_-)}$ para $J$ grande fijo y $P/R_T$ crece al elegir $J$. En la falta de acceso de ese puente usamos $U_x(2T)\ge U_x(0)$, de media cero incluso en ese fallo, que sólo usa la segunda losa y posibles auxiliares independientes. Se obtiene
$$
 a_x\ge zJH-C' \theta^2 JH-C B_T-o_J(H).
$$
Aquí $o_J(H)$ tiene cociente por $H$ tendiendo a cero en el récord con $J$ fijo. El costo por falta de acceso se absorbe multiplicando su probabilidad por $O_J(t)$, y $2T(v(r)-V)\ge0$. Basta elegir $\theta$ pequeña y luego $J$ grande. Este argumento calcula cada esperanza por separado y no exige que todos los puentes de prolongación estén presentes a la vez.

## 4. Un arco lejano apenas responde en media

Mostraremos que, uniformemente en $d_P(x,x_*)\ge P/4$,
$$
 \lim_{J\to\infty}\ \limsup_{\rm récord}
 \ \max_{d_P(x,x_*)\ge P/4}\frac{a_x}{H J^{5/6}}=0 .
 \tag{ArcoBajo}
$$
Separamos los caminos que evitan todas las bandas de $E$ y los que visitan alguna. En los saltos se cuentan como visitas los dos lados si corresponde. Para los que evitan las bandas, la parte positiva del mejor premio inclinado menos $2Tv(r)$, definida como cero si no existen, es independiente de $E$. En efecto para comprobar la existencia de un camino que las evita se pueden enumerar listas de cobros como en [objetivo.md](objetivo.md) §18.5. Las marcas de las bandas no intervienen cuando la trayectoria entera las evita. La esperanza condicional de esa parte positiva se acota por
$$
 \mathbb E(W_{2T}(r)-2T v(r))^+\le C H J^{1/p_-}\log(2+A)
$$
mediante (SuperiorArmonica).

Si un camino que termina en $x$ a tiempo $2T$ visita una banda en $s\in[0,T]$, y su desplazamiento después de esa visita es $m$, entonces
$$
 |m-c(2T-s)|\ge P/8
\tag{DesvioArmonica}
$$
para $J$ grande. En efecto su posición en $s$ dista en el ciclo a lo sumo $D_*R+O(1)$ de $(n/u)s$. Al avanzar desde allí con velocidad $c$ hasta $2T$, la posición prevista dista de $x_*$ en el ciclo a lo sumo
$$
 D_*R+O(1)+|n/u-c|(T-s)\le C J R=o_{J\to\infty}(P).
$$
Así el desplazamiento real difiere de esa extrapolación en al menos $P/8$ en el levantamiento, incluso si el camino efectuó muchas vueltas.

Ponemos $b=\epsilon P/T$ para $\epsilon>0$ pequeña fija. Se usa la prueba de (SubBanda) de [objetivo.md](objetivo.md) §18.5 en las $2J$ losas de largo $u$ con $y=r,r+b,r-b$. En el acierto cualquier tramo de duración $v_0$ de cualquiera de esas losas, a cualquiera de las tres pendientes, tiene premio inclinado a lo sumo
$$
 v_0 v(y)+ C J^{1/5}H .
$$
Para recordar el costo, se controla cada celda completa diádica de duración $w=u2^{-l}\ge t^{1/4}$ por (SuperiorArmonica) con tolerancia $J^{1/5}H2^{-l/(2p)}$. Se tiene $B_w\le C H2^{-l/p}$ y $P/R_w\le C A 2^{3l/4}$, también si $\tau>1$, ajustando constantes por ese múltiplo fijo. Se aplica unión sobre las celdas y las tres pendientes. El fallo por losa sólo consulta sus relojes, por lo que al condicionar en $E$ cuesta a lo sumo un factor $1/\pi_*$ en cada una de las primeras $J$ losas. El costo total condicional se acota por
$$
 C J(1+A)\sum_{l\ge0} 2^{7l/4}
   \exp(-c_1 J^{1/5}2^{l/(2p)}) ,
$$
menor que toda potencia inversa de $J$. Para cada tramo se suman a lo sumo dos celdas completas de cada nivel y dos restos de largo $O(t^{1/4})$. Se prolongan los restos verticalmente a la celda final respectiva, sin disminuir el premio, a costo $O(t^{1/4})=o_J(H)$ en el centrado. Se incluyen así los tiempos aleatorios de visita, incluso si una marca debe asignarse sólo a uno de los dos tramos.

Usando $r$ hasta la visita y $r+b\operatorname{sign}(m-c(2T-s))$ después, (CU) y (DesvioArmonica) acotan el premio total a pendiente $r$ por
$$
 2T v(r)+ C J^{6/5}H+C' T b^2-b P/8
 \le 2T v(r)+ C J^{6/5}H-c_2 P^2/T
 \le 2T v(r).
$$
Se elige primero $\epsilon$ pequeña y luego $J$ grande, porque $P^2/T\asymp J^{4/3}H$. En el fallo el exceso positivo se acota por la suma de los $2J$ excesos positivos de los máximos en las losas de largo $u$. Por (SuperiorArmonica), la norma dos condicional de esa suma es a lo sumo $C J H\log(2+A)$. En cada losa la segunda media se condiciona al costo de a lo sumo $1/\pi_*$. Multiplicar por la raíz de la probabilidad de fallo da $o_{J\to\infty}(H)$ en primera media condicional.

Finalmente a ambos tipos de caminos se les añade a lo sumo el rango de la entrada y se cambia el centrado a $2TV$. Por (BordesArmonica), $a_x/H$ a distancia al menos $P/4$ queda mayorado por
$$
 C \left(A^{\nu_-}+ J A^{-2(p_--1)/(p_-+1)}
        +J^{1/p_-}\log(2+A)\right)+o_{J\to\infty}(1)
$$
al tomar el límite superior en el récord. Los dos primeros exponentes en $J$ son a lo sumo $7/9$ y $2/9$, respectivamente, y $1/p_-<1/2$. Esto prueba (ArcoBajo).


## 5. Cobro en la primera frecuencia

Sobre el arco de (ArcoAlto) se tiene $\cos(2\pi(x-x_*)/P)\ge1/2$ para $J$ grande, pues $JR/P\asymp J^{-1/6}$. El coseno sólo puede ser negativo en el arco lejano de (ArcoBajo). Usando además $a_x\ge0$ en todo sitio, obtenemos para $J$ suficientemente grande fijo y luego todo índice suficientemente avanzado del récord
$$
 \frac1P\sum_x a_x\cos(2\pi(x-x_*)/P)
 \ge c_3\frac{J^2 R}P H-\max_{d_P(x,x_*)\ge P/4}a_x
 \ge c_4 J^{5/6}H .
$$
La constante $c_3>0$ procede del arco de longitud al menos $\theta JR$ con el exceso de (ArcoAlto). El primer miembro es la parte real, después de rotar por una fase determinista, del coeficiente $C_P$ de la salida promediado condicionalmente en $E$, porque el centrado constante desaparece. Por estacionariedad de los gradientes y $\mathbb P(E)\ge\pi_*^J$ concluimos en la ley ordinaria
$$
 \mathbb E |C_P|\ge c_4 \pi_*^J J^{5/6}H,\qquad
 \|C_P\|_2\le C_A H .
\tag{ModoAlto}
$$
En particular hay probabilidad separada de cero de que $|C_P|\ge c_5 H$, con constantes que pueden depender del $J$ ya fijado. Pero
$$
 H/P^\nu\asymp_A (H^p/t)^{1/(p+1)}\longrightarrow\infty .
$$
Esto excluye el ajuste de 2.

Por último, para todo desplazamiento entero $d$,
$$
 |1-\exp(2\pi\mathrm i d/P)|\,|C_P|
 \le \frac1P\sum_x |U_{x+d}-U_x| .
$$
Se traslada la suma de Fourier y se usa la desigualdad triangular. Si $d/P$ está acotado en un compacto de $(0,1)$, por rotación y (ModoAlto) se tiene $\mathbb E|U_d-U_0|\ge c_6 H$, mientras su segunda norma es $\le C_A H$ por el rango. De nuevo por Cauchy–Schwarz se excluye el ajuste de 3. Esto termina la prueba.

**Límite del argumento.** La primera frecuencia crece en el fallo por una realización de puentes altos de probabilidad fija respecto de la sucesión asintótica. El resultado no compara los modos altos uno a uno con el primero. Falta acotar el primer modo en el equilibrio ordinario sin suponer la potencia buscada.


## 6. Covarianza con la actividad instantánea

**Otra equivalencia bajo (CU).** Sea $\theta=2\pi/P$, $\zeta=\exp(\mathrm i\theta)$ y en la ley ordinaria de §1 pongamos
$$
 F_P=\sum_{x=1}^P\zeta^x f(\eta_x),\qquad
 D_P^{\rm neg}=\sum_{x=1}^P\zeta^x(-\eta_x)^+,\qquad
 S_P=\mathbb E|G_P|^2,\qquad L_P=\mathbb E[\overline{G_P}\,F_P].
$$
Se tiene $F_P=G_P+D_P^{\rm neg}$ pues $\sum_x\zeta^x=0$. Para $c=v'(r)$ afirmamos que
$$
 \boxed{\displaystyle
 |L_P-c S_P|\le C_K P,\qquad
 \operatorname{Im} L_P
   =\tan(\pi/P)\left(P\,\mathbb E f(\eta_0)^2-\operatorname{Re} L_P\right).}
 \tag{FlujoArmonica}
$$
La segunda fórmula se entiende para $P>2$. La primera sólo requiere la potencia de partida $p_0>2$ de [G], que no se pretende mejorar por sí sola con esta estimación. Deducimos que para $2<p\le3$ la potencia $p$ equivale, con la misma uniformidad que en §1, a cualquiera de las siguientes cotas
$$
 \operatorname{Re}L_P\le C_K P^{2\nu},
 \qquad -\operatorname{Im}L_P\le C_K P^{2\nu-1} .
\tag{CruzadaArmonica}
$$
Aquí $\nu=2/(p+1)$. En particular para la potencia tres basta una cota inferior constante para la parte imaginaria de la covarianza **sin normalizar**. Alternativamente, un mayorante $C_K P$ para el segundo momento de cualquiera de $F_P$ y $D_P^{\rm neg}$ sería suficiente, por Cauchy–Schwarz y $0<\inf_K c\le\sup_K c<1$. Para la segunda de esas alternativas se aplica Cauchy–Schwarz a $L_P-S_P$. No se ha demostrado ese mayorante.

### 6.1. Incrementos después de descontar la velocidad de transporte

Trabajamos en la evolución estacionaria. Sean
$$
 Z(s)=e^{-\mathrm i\theta c s}G_P(s),\qquad
 g(s)=\mathbb E[\overline{Z(0)}(Z(s)-Z(0))].
$$
La ley de $Z$ después de trasladar el tiempo adquiere una fase común determinista. En particular sus incrementos en segunda norma y sus covarianzas hermitianas son invariantes bajo esa traslación. Sea $2<p_0<3$ una potencia de partida disponible en una ampliación compacta fija por [G] (Pol), y $\nu_0=2/(p_0+1)$, $\xi_0=(p_0+1)/(2p_0)$. Para $1\le w\le(P/2)^{1/\xi_0}$ se tiene
$$
 \|Z(w)-Z(0)\|_2\le C w^{1/p_0}.
\tag{GiroArmonica}
$$

En efecto, para $d=\lfloor cw\rfloor$,
$$
 \left\|U_{x+d}(w)-U_x(0)-wV\right\|_2\le C w^{1/p_0}
$$
en cualquier sitio fijo por [multilineas.md](multilineas.md) §18.1 (TiempoMascara) aplicado a una máscara sobre un único residuo, con la extensión de [cortes_duales.md](cortes_duales.md) §1 para $w$ pequeños. Precisamos el rango. La restricción $P\le400w$ de (TiempoMascara) sólo entra al pagar la falta de puente en el déficit. Cuando $P>400w$ se cumple $P\ge K w^{\xi_0}$ para $w$ grande y en el fallo de acceso del puente hacia $x+d$ el déficit es a lo sumo $wV+|U_{x+d}(0)-U_x(0)|$ por la trayectoria vertical. Su segunda norma sin el indicador de fallo es $O(w)$ por (MomN) y telescopado sobre $d$ gradientes. El fallo usa sólo los relojes futuros y tiene probabilidad menor que toda potencia inversa de $w$ por (Ban). El control de la cola positiva de (TiempoMascara) es independiente de la condición $P\le400w$, como se detalla en §1 de la otra nota. Esto incluye el intervalo entre $\sqrt P$ y $P/400$ si no es vacío. Los tiempos acotados se pagan con los momentos de $f$ por compensación y (MomN).

Multiplicamos por $\zeta^x/P$ y sumamos en $x$. La constante temporal desaparece, y la desigualdad triangular da el control de $\zeta^{-d}C_P(w)-C_P(0)$ por $C w^{1/p_0}$ en segunda norma. La corrección de la fase de $d$ a $cw$ cuesta $\le (2\pi/P)\|C_P\|_2\le C P^{\nu_0-1}$ por (GlobalN). La relación entre $C_P$ y $G_P$ en §1 da (GiroArmonica).

### 6.2. Regreso al tiempo cero

Por traslación temporal con fase,
$$
 g(2w)-2g(w)
 =-\mathbb E\left[\overline{(Z(w)-Z(0))}(Z(2w)-Z(w))\right] .
$$
Para $w\ge1$ en el rango de (GiroArmonica) la diferencia entre $g(2w)/(2w)$ y $g(w)/w$ tiene módulo a lo sumo $C w^{2/p_0-1}$. La suma a lo largo de $w$ diádicos es finita uniformemente porque $p_0>2$. En el mayor diádico $w\le(P/2)^{1/\xi_0}$,
$$
 |g(w)|/w\le 2 S_P/w\le C P^{2\nu_0-1/\xi_0}\le C ,
$$
ya que $2\nu_0-1/\xi_0=3\nu_0-2<0$. Luego $|g(1)|\le C$.

Para llegar a cero usamos la dinámica. En una marca de $x$, el cambio de $G_P$ es $(\zeta-1)\zeta^x f(\eta_x)$. Por lo tanto la deriva de $Z$ es
$$
 A(s)=e^{-\mathrm i\theta c s}
    \left((\zeta-1) F_P(s)-\mathrm i\theta c G_P(s)\right).
$$
Por (MomN) y la desigualdad triangular, $\|A(s)\|_2\le C$ uniformemente. La martingala compensada tiene variación cuadrática media por unidad de tiempo $|\zeta-1|^2 P\,\mathbb E f(\eta_0)^2\le C/P$. Para $0<w\le1$ tenemos así
$$
 \|Z(w)-Z(0)\|_2\le C(w+\sqrt{w/P}) .
$$
En la identidad de $g(2w)-2g(w)$ se puede reemplazar el **segundo** incremento por la integral de su deriva, por ortogonalidad a la martingala futura. Entonces
$$
 \left|\frac{g(2w)}{2w}-\frac{g(w)}w\right|
 \le C(w+\sqrt{w/P}),
$$
también sumable en los diádicos hacia cero. A período fijo $\lim_{w\downarrow0}g(w)/w=\mathbb E[\overline{G_P(0)}\,A(0)]$ por continuidad en segunda norma de la deriva, usando estacionariedad y los momentos de (MomN). Resulta
$$
 |(\zeta-1)L_P-\mathrm i\theta c S_P|\le C .
$$
Como $|\zeta-1|\asymp1/P$, $|\mathrm i\theta/(\zeta-1)-1|\le C/P$ y $S_P\le C P^2$, obtenemos la primera cota de (FlujoArmonica).

Finalmente por estacionariedad del módulo al cuadrado,
$$
 2\operatorname{Re}((\zeta-1)L_P)+
       |\zeta-1|^2 P\,\mathbb E f(\eta_0)^2=0.
$$
Separando las partes real e imaginaria y usando $(1-\cos\theta)/\sin\theta=\tan(\theta/2)$ se obtiene la segunda identidad de (FlujoArmonica). Esto demuestra (CruzadaArmonica) por §1 y $2\nu\ge1$. En particular el criterio de la potencia tres también puede escribirse
$$
 \operatorname{Im}\mathbb E[\overline{F_P}\,D_P^{\rm neg}]\ge-C_K
$$
pues $G_P=F_P-D_P^{\rm neg}$. Es el término cruzado de las dos partes del gradiente. La identidad de estacionariedad no determina su signo.

