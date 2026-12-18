# Una frontera que olvida y el perfil de su ley crítica

**Resultados condicionales a (CU).** Se caracteriza (Objetivo) de [I] mediante el **primer momento de un solo gradiente** en el semieje con una frontera móvil que descarta sitios. Las cotas son localmente uniformes en la pendiente. Se da aquí la prueba del criterio, sin afirmar que se haya demostrado la cota necesaria en el extremo.

Trabajamos a tiempo ordinario. En la recta $\mu_s$ es la ley de equilibrio de [A] en pendiente $s$, $\eta_i=h_{i-1}-h_i$, $k_i=1+\eta_i^+$, $v(s)=\mathbb E_{\mu_s}k_i$, $c_s=v'(s)$. El mismo símbolo $\mu_s$ se usa para la restricción a los sitios $i\ge1$. Las pendientes están en un compacto interior al intervalo de (CU) con margen para comparaciones, en particular $0<\inf c_s\le\sup c_s<1$.

## 1. El proceso de semieje

Sea $0<\beta<1$. Consideramos la dinámica $Q_t^\beta$ con marcas de Poisson de tasa uno en cada $i\ge1$, que transfieren $k_i$ de la coordenada $i$ a la siguiente, y un reloj independiente de tasa $\beta$ cuyas marcas olvidan la primera coordenada y renumeran las restantes desde uno. Es la versión con tasa variable de $Q_t$ en [cono inverso](cono_inverso.md) §6. La exploración de relojes físicos del borde usada allí a tasa uno se reemplaza aquí por el reloj independiente.

En una realización en filas físicas con conteo de olvidos $N_t$ e inicio $N_0=0$, las coordenadas actuales son las diferencias de alturas en las aristas que llegan a los sitios $N_t+i$, $i\ge1$. Todas las marcas en sitios estrictamente mayores que $N_t$ se aplican como en OSBD, y las demás se suprimen.
La altura del sitio que ocupa el borde permanece congelada entre olvidos. En cada olvido ese valor se reemplaza por la altura de la fila inmediata siguiente, así que el cambio es **menos** el gradiente en la primera arista antes de olvidarla. Esta realización es válida pues, dados los olvidos, los relojes de las filas físicas en los distintos intervalos tienen incrementos independientes y las distribuciones requeridas. El semigrupo se construye como en §1 de la referencia por prefijos finitos de largo aleatorio, añadiendo al prefijo consultado el número de olvidos hasta el horizonte.

El orden entre dos entradas se preserva con los mismos relojes. En particular, partiendo de $\mu_s$ se puede mantener simultáneamente el perfil físico completo en la recta, con las marcas suprimidas restituidas. El perfil de la derecha en coordenadas móviles en la recta domina al proceso del semieje. En las marcas de la fila que ocupa el borde sólo se añade en la recta una cantidad positiva al primer gradiente, y en las interiores la transferencia es monótona en las dos entradas. En un olvido se proyecta sobre el mismo sufijo en ambos procesos. El perfil de la recta renumerado tiene ley $\mu_s$ en cada tiempo por independencia de $N$ y traslación. En consecuencia
$$
                 \mu_s Q_t^\beta\le_{\rm est}\mu_s,
$$
y la ley de la izquierda decrece en orden estocástico con $t$ por semigrupo. También es creciente con $s$ por [A].

## 2. El límite a velocidad crítica

Fijamos $r$ en el compacto y $\beta=c_r$. Para cada $s$ en el intervalo mencionado se tiene un límite en cilindros
$$
                  \mu_s Q_t^\beta\ \longrightarrow\ \nu^\beta_s
                           \qquad(t\to\infty),
$$
invariante para $Q^\beta$. Sus momentos locales de cada orden fijo están acotados uniformemente en el sitio y en las pendientes del compacto. Se cumplen
$$
 \boxed{\begin{aligned}
      \mathbb E_{\nu^\beta_s}\eta_1
           &= \min(s,r)-v(\min(s,r))/\beta,\\
      \nu^\beta_s&=\nu^\beta_r\qquad(s\ge r).
 \end{aligned}}
 \tag{SaturacionFrontera}
$$
Llamamos $\nu_r=\nu_r^{c_r}$ a esta ley crítica. La caracterización usa pendientes interiores y no presupone unicidad entre todas las leyes invariantes del semieje.

### 2.1. Si $c_s<\beta$

Adaptamos (PerdidaCono) de [cono inverso](cono_inverso.md) §6, permitiendo por ahora constantes según la separación $\beta-c_s>0$. Se mira el perfil final a tiempo cero, con borde en la fila cero, y se toma la pared en la fila $-N_u$ a edad $u$, donde ahora $N$ es Poisson de tasa $\beta$ independiente de todos los datos de OSBD. Para duración $T$ se suprimen desde $-T$ todas las marcas en sitios menores o iguales al de la pared en cada tiempo. Comparando con la evolución completa de equilibrio, sea $D_j(T)$ la pérdida de altura a tiempo cero en el sitio $j\ge0$, con ancla inicial común. El perfil resultante a derecha tiene ley $\mu_s Q_T^\beta$ por §1 y traslación. Como en la referencia, $D_j(T)$ es no negativo, decrece en $j$ y crece con $T$.

Para cada $b,l\ge1$ se tiene
$$
                 \sup_T\|D_j(T)\|_b\le
                       C_{K,\beta-c_s,b,l}(1+j)^{-l}.
\tag{ParedRapida}
$$
En efecto en (EvitarCono), salvo probabilidad menor que cualquier potencia negativa de $j$, la pared se encuentra a la izquierda de $-\beta u+\epsilon(j+u)$ en todas las edades por Chernoff en enteros y monotonía.
Por [G] (TubM) en las duraciones $j,2j,4j,\ldots$ hasta cubrir $T$, un óptimo hacia $(j,0)$ permanece a la derecha de $j-c_s u-\epsilon(j+u)$. Se usa el óptimo de la duración mayor y se restringe, con la tolerancia $\epsilon x/4$ en cada duración $x$ y suma geométrica por la potencia previa de [G] (Pol). Tomando $4\epsilon<\beta-c_s$ no usa ninguna marca suprimida. En particular $\mathbb P(D_j(T)>0)\le C_l(1+j)^{-l}$. Para la magnitud, a la edad $a\ge1$ la pérdida en el sitio físico $j$ por las supresiones más antiguas es cero, salvo probabilidad $\le C_l\mathbb E(1+j+N_a)^{-l}\le C'_l(1+a)^{-l}$, por la misma cota aplicada en ese corte y la independencia de los olvidos anteriores en tiempo físico. En el evento bueno $D_j(T)\le h_j(0)-h_j(-a)$ por monotonía del crecimiento, también si $T\le a$. Se usa el momento de orden arbitrario $O_l(1+a)$ en norma de este incremento y $a=\sqrt y$ para el umbral $y\ge1$, exactamente como en §6.1 de la referencia. Se deduce (ParedRapida).

Se obtiene así el límite invariante como en §6.2 de esa nota. Los gradientes tienen medias tendiendo a $s$ y las tasas medias tienden a $v(s)$ al ir a la derecha. Por compensación de la suma de los primeros $j$ gradientes en la ley invariante,
$$
            \beta\,\mathbb E_{\nu_s^\beta}(\eta_{j+1}-\eta_1)
                        =\mathbb E_{\nu_s^\beta} k_j.
 \tag{MediaFrontera}
$$
Tomar el límite en $j$ demuestra la primera línea de (SaturacionFrontera) en este caso.

### 2.2. Entrada de pendiente $s\ge r$

Para todas las pendientes del compacto elegimos una pendiente menor fija en la ampliación con velocidad estrictamente menor que las velocidades del compacto. Por orden y (ParedRapida) se tiene una minoración estocástica por su ley límite, uniformemente en $T$. Por arriba basta $\mu_s$. Esto da los momentos uniformes y la existencia del límite por descenso estocástico. En detalle, las probabilidades de ortantes superiores de cada prefijo tienen límite y los momentos aseguran ajuste. Se obtiene convergencia en variación total en prefijos finitos. Para una duración adicional fija basta truncar el número de olvidos para pasar al límite y concluir la invariancia.

Por orden y §2.1 con pendientes que suben hacia $r$ desde abajo,
$$
              \mathbb E_{\nu^\beta_s}\eta_1\ge r-v(r)/\beta .
$$
Para la desigualdad opuesta tomamos el proceso de §1 empezando con $\mu_s$ y ancla cero en el sitio cero. Escribimos $h^Q$ para las alturas con supresiones. Por compensación de los olvidos,
$$
       \lim_{T\to\infty}\frac{\mathbb E h^Q_{N_T}(T)}{T}
                            =-\beta\mathbb E_{\nu^\beta_s}\eta_1 .
$$
Probaremos que este límite es al menos $v(r)-\beta r$. Fijemos $l<r$ cercano y $0<a<1$. En la recta iniciamos simultáneamente un perfil ordinario a pendiente $l$ y usamos los mismos relojes, sin supresiones. Basta una realización de ambos perfiles con las marginales correctas, independiente del futuro y del reloj del borde, y ambos con la misma ancla.

En duración $T'=(1-a)T$ hacia el sitio físico $N_T$ un óptimo de la recta de pendiente $l$ se mantiene estrictamente a la derecha de la pared con probabilidad que tiende a uno.
En efecto a tiempo $w\in[0,T']$ el centro es $N_T-c_l(T'-w)$, cuya diferencia con $N_w$ es al menos $\beta aT-o_{\mathbb P}(T)$ uniformemente por la ley de los grandes números y $\beta>c_l$. Condicionando en el reloj del borde se aplica (TubM) a un destino fijo. El origen $i$ cumple $i/T\to\beta-c_l(1-a)$ en probabilidad. Por [F] (EspP) en las dos entradas y el máximo sobre intervalos de longitud $O(T)$, el cambio de altura inicial en ese origen al pasar al perfil $s$ es $-(s-l)i+o_{\mathbb P}(T)$. Para la altura de equilibrio de pendiente $l$ en el destino se tiene
$$
             h^l_{N_T}(T')=T'v(l)-l N_T+o_{\mathbb P}(T)
$$
por (ViajeActividad), (EspP) y la independencia del reloj de olvidos. Ese mismo camino es admisible desde el perfil $s$ con supresiones y la altura del sitio físico no disminuye entre $T'$ y $T$. De aquí
$$
     \liminf_{T\to\infty}\frac{\mathbb E h^Q_{N_T}(T)}{T}
      \ge (1-a)v(l)-l\beta-(s-l)(\beta-c_l(1-a)).
$$
Se usó integrabilidad uniforme de la parte negativa normalizada, acotándola por la de la altura inicial en $N_T$, con segunda norma $O(T)$ para $T\ge1$. Primero hacemos $a\downarrow0$ y luego $l\uparrow r$. Esto prueba la fórmula de la media por continuidad de $v'$.

Las leyes límite a $s$ y $r$ admiten acoplamiento ordenado pasando al límite en las construcciones de §1. Se las evoluciona con los mismos relojes. Sus primeras coordenadas tienen que coincidir en cada tiempo fijo por orden e igualdad de medias.
Una desigualdad estricta inicial en la coordenada $j$ de probabilidad positiva se trasladaría a la primera en una unidad de tiempo con probabilidad positiva por el evento independiente de $j-1$ olvidos sin marcas interiores en las primeras $j$ posiciones móviles. No puede haberla, lo que concluye (SaturacionFrontera).

### 2.3. El déficit de la media

Para la ley crítica $ \nu_r$ sea
$$
               e_i(r)=r-\mathbb E_{\nu_r}\eta_i,\qquad
               A_n(r)=\sum_{i=1}^n e_i(r).
$$
Se tiene
$$
       e_1(r)=v(r)/c_r,\qquad
       e_{i+1}(r)=\frac{v(r)-\mathbb E_{\nu_r} k_i}{c_r},
       \qquad e_i(r)\downarrow0.
 \tag{PerfilFrontera}
$$
En efecto se aplica (MediaFrontera) y (SaturacionFrontera). Para la monotonía se acopla la evolución del semieje al proceso iniciado en su sufijo desde dos. El sufijo del primer proceso domina al segundo si se comparten los olvidos y las marcas interiores con el desplazamiento correspondiente, pues recibe además las transferencias de su primera arista. Al comenzar en $\mu_r$ el sufijo inicial también tiene ley $\mu_r$. Se pasa al límite. La convergencia a cero se obtiene por comparación con $\nu^\beta_l$ para $l<r$ y (ParedRapida), dejando al final $l\uparrow r$.

La convergencia es uniforme en el compacto porque para $l=r-\epsilon$ el margen de velocidad es al menos $\kappa\epsilon$ por (CU), y se puede fijar $\epsilon$ antes de hacer tender $i$ a infinito.


## 3. Un criterio de presión

Sea $2<p\le3$ y $\nu=2/(p+1)$, usando la letra sin subíndice para el exponente. Entonces bajo (CU) son equivalentes, con uniformidad en cada compacto interior,
$$
 \boxed{\begin{gathered}
     \Delta_b(r)\le C_K b^p\quad\text{para $b>0$ pequeño},\\
                A_n(r)\le C'_K n^\nu\quad(n\ge1),\\
                e_n(r)\le C''_K n^{\nu-1}\quad(n\ge1).
 \end{gathered}}
\tag{CriterioFrontera}
$$
Las últimas dos condiciones son equivalentes por monotonía y suma. Para $p=3$ se obtiene por (Vacio) de [I], con la revisión de [auditoría de vacío](auditoria_vacio.md), la equivalencia entre (Objetivo) y
$$
       0\le r-\mathbb E_{\nu_r}\eta_n\le C_K/\sqrt n.
$$
La ley crítica se puede construir desde una pendiente estrictamente mayor que $r$ por (SaturacionFrontera).

### 3.1. La presión acota el déficit

Suponemos la potencia $p$ en una ampliación compacta. Ponemos $\xi=(p+1)/(2p)$, $T=n^{1/\xi}$, $H=T^{1/p}=n^\nu$, $b_*=n/T$ y $\beta=c_r$. Tomamos $n$ grande. Partimos de $\nu_r$ en el semieje, con ancla cero, y usamos la notación de §2.2. Para $x=N_T+n$, por invariancia, (SaturacionFrontera) y compensación de los olvidos,
$$
       \mathbb E[h^Q_x(T)+r x-Tv(r)]=A_n(r).
$$
El valor medio inicial en cada sitio $i\ge0$ es $-ri+A_i(r)$, donde $A_0=0$. Condicionando en los relojes de la losa, la media de la altura final es al menos el premio desde ese perfil determinista de medias.
En efecto cualquier camino admisible que se elija sin mirar la entrada real da un minorante con esa media inicial. Se permiten datos auxiliares independientes de la entrada y no se requiere que el perfil de medias sea entero.

Vamos a elegir caminos con origen $i\ge2n$ que no consulten las marcas suprimidas y con costo medio $O(H)$ respecto de la recta de pendiente $r$. Para $D=D_0,2D_0,4D_0,\ldots$ hasta el mayor de la lista con $D b_*\le\delta_0$, tomamos una entrada auxiliar ordinaria a pendiente $l=r-D b_*$, en toda la recta. Las entradas auxiliares son independientes de los relojes y de la entrada real. Usamos los relojes físicos sin supresiones y tomamos un óptimo auxiliar hacia $(x,T)$. Elegimos $\delta_0$ pequeño para quedarnos en la ampliación y $D_0$ grande. Con $C_1$ uniforme suficientemente grande, salvo un fallo de probabilidad $\le C_a D^{-a}$ para cualquier $a$ fijo, se cumple
$$
    2n\le i\le C_1 D n,\qquad
     \text{el camino permanece a la derecha estricta del borde}.
\tag{CandidatoFrontera}
$$

Para demostrarlo, fuera de un error menor que cualquier potencia negativa de $T$ se tiene $\sup_{s\le T}|N_s-\beta s|\le n/8$, por Chernoff en enteros y monotonía pues $n=T^\xi$ con $\xi>1/2$. Condicionamos en $N$. El centro de la trayectoria a edad $u$ es $x-c_l u$, cuya distancia a la derecha del borde es al menos $3n/4+\kappa D b_*u$ por (CU). La distancia a edad $T$ es a lo sumo $5n/4+\Gamma Dn$ con $\Gamma$ la constante superior para las secantes de $v'$. 
En las duraciones $s_j=2^{-j}T$ hasta la última en $[1,2)$ usamos (TubM) de [G] a esta potencia con tolerancia $\epsilon(n+D b_*s_j)$, $\epsilon>0$ suficientemente pequeño según $\kappa$. La razón de tolerancia a $s_j^\xi$ es
$$
                  \epsilon\,2^{j\xi}(1+D\,2^{-j}).
$$
La suma sobre $j$ de las potencias negativas de orden $q$ de esa expresión es $O_q(D^{-q\xi})$, separando en $2^j\le D$ y $2^j>D$. Para cada edad se usa una duración entre esa edad y su doble o la última duración cuando la edad es menor que uno. Los tramos finales son óptimos con los perfiles ordinarios correspondientes, de modo que esto prueba (CandidatoFrontera), con $D_0$ suficiente para el extremo inicial.

En el éxito de (CandidatoFrontera) el costo del camino se estima en segunda norma. En la altura auxiliar $h^l_x(T)$ de ancla inicial cero, sustituimos su valor de entrada en $i$ por $-ri+A_i(r)$. El valor resultante más $r x-Tv(r)$ es al menos
$$
      A_{2n}(r)-E_D,\qquad
          \|E_D\|_2\le C_K D^2 H
\tag{CostoFrontera}
$$
en el sentido de que existe una variable de error no negativa con esa norma que sirve en el éxito. En efecto el cambio de pendiente en la parte lineal da
$$
            T(v(l)-v(r))+(r-l)(x-i).
$$
Vale en módulo $O(D^2 H)$ por (CU), $|x-c_r T|\le 2n$ y $i\le C_1Dn$, pues $n^2/T=H$. Incluimos en el éxito la cota del reloj de olvidos usada antes.
Los demás errores son la desviación durante el viaje de la característica a pendiente $l$, de segunda norma $O(H)$ por (ViajeActividad) de [borde de actividad](borde_actividad.md) §3, y las oscilaciones de la entrada auxiliar centrada en una caja de radio $C_2Dn$. En efecto el ancla característica $x-\lfloor c_l T\rfloor$ y el origen del camino están en esa caja. El destino aleatorio $x$ en la cota del viaje es independiente del proceso auxiliar. Por [F] (EspP) y el argumento diádico para el máximo, el costo de las oscilaciones es $O((Dn)^\nu)=O(D^\nu H)$.

Se elige el primer éxito. Después del primer $D$ la contribución de $E_D$ se multiplica a lo sumo por $C_a(D/2)^{-a/2}$ por Cauchy–Schwarz y el fallo anterior. No se pide independencia entre los ensayos. En ausencia de éxitos usamos el camino vertical desde $x$, de costo a lo sumo $Tv(r)+A_{2n}(r)$ respecto del minorante buscado desde las medias. Este costo es $O(T+n)$ por (PerfilFrontera) y la probabilidad es menor que cualquier potencia de $T^{-1}$ pues el último $D$ es de orden $T^{1-\xi}$. Resulta
$$
                    A_{2n}(r)-A_n(r)\le C_K n^\nu .
$$
La suma en $n$ diádicos y la monotonía de $A_n(r)$ prueban la dirección afirmada.


### 3.2. Señal a la izquierda de la frontera en caso de fallo

Supongamos ahora que falla la cota de presión a potencia $p$. Tomamos el récord bilateral de [I] (RecBi), con
$$
      H\to\infty,\qquad c_0 H^{p_0}\le t=o(H^p),\qquad
      R=\sqrt{tH},\qquad H/R^\nu\longrightarrow\infty,
$$
donde $2<p_-<p_0<p$ y $p_0$ es una potencia previa disponible. En esta parte $r$ es la pendiente del récord y $c=\beta=c_r$. Elegimos las ampliaciones desde el principio, de modo que el supuesto mayorante de $A_n$ sea aplicable en el compacto que contiene las pendientes seleccionadas.

Vamos a construir un evento $E$ de la losa de tiempo $[0,T]$ para $T$ un múltiplo fijo de $t$ tal que
$$
 \begin{gathered}
     \mathbb P(E)\ge p_*>0,\qquad
        E\text{ sólo lee marcas en }i\le c w-2R
                      \text{ a tiempo }w,\\
    \mathbb E[Y_0\mathbf1_E]\ge b_* H,\qquad
       Y_a=h_{a+q}(T)-h_a(0)+r q-v(r) T,\qquad q=\lfloor cT\rfloor ,
 \end{gathered}
 \tag{SenalFrontera}
$$
con $b_*>0$ fijo y $h$ la evolución ordinaria en la recta. Aquí el índice $a$ es espacial, y $b_*$ es una nueva constante. La restricción geométrica permitirá ocultar $E$ por completo al proceso crítico.

Usamos la versión en tubo de (PunQ) de [G] empleada en [objetivo.md](objetivo.md) §34.3, antes del argumento de Bessel. Existen $\tau,z,\pi,D$ positivos fijos y enteros $m$ con $|m-c\tau t|\le D R$ tales que en duración $\tau t$ hay, con probabilidad al menos $\pi$,
un camino entre extremos de desplazamiento $m$ con premio $\ge\tau t v(r)-r m+zH$ contenido en la banda de radio $D R$ alrededor del segmento entre los dos extremos. Esta elección se basa en [auditoría de vacío](auditoria_vacio.md) §3 y en el confinamiento previo a la proyección de [multilíneas](multilineas.md) §24.3. Se pide la existencia de un camino contenido en la banda, evento que sólo usa los relojes de ésta.

Tomemos $J$ entero grande fijo, $B=J^{3/2}$ y $T=(J\tau+B)t$. Partimos en
$$
                  i_0=-\left\lceil (JD+D+4)R\right\rceil .
$$
Concatenamos $J$ de esas bandas en intervalos consecutivos con desplazamiento $m$ y llamamos $E$ a la intersección de sus eventos. Las losas son independientes, de modo que su probabilidad es al menos $\pi^J$. Durante la concatenación la desviación del segmento con respecto a la recta de velocidad $c$ iniciada en $i_0$ es a lo sumo $JDR$. Por tanto todas las bandas quedan en la zona de (SenalFrontera).

Se conecta el extremo $i_J=i_0+Jm$ con $q$ en el plazo restante $Bt$. El desplazamiento $k=q-i_J$ cumple
$$
              |k-cBt|\le C_D J R\le C_D R_{Bt}
$$
por (EscBi), con constante independiente de $J$, ya que $R_{Bt}/R=B^{(p_-+1)/(2p_-)}\ge J$. Para $J$ fijo y el récord avanzado, $k/(Bt)$ pertenece a un compacto interior de $(0,1)$. El puente es independiente de $E$ y por (PuBi) su pérdida positiva con $H^+$ respecto de $Bt\,v(r)-r k$ tiene primera norma
$$
            \le C_D B_{Bt}=C_D H J^{3/(2p_-)}.
$$
La falta de acceso al desplazamiento $k$ tiene probabilidad exponencialmente pequeña en $Bt$ por el cono de Poisson. En el acceso se usa el puente verdadero, y en la excepción se usa directamente $Y_0$, de segunda norma $\le C_J H$ por (CarBi). Por independencia de la entrada de todas las marcas de la losa, la contribución de $h_{i_0}(0)-h_0(0)+r i_0$ en el acceso tiene media cero incluso con la indicadora de $E$. Así
$$
       \mathbb E[Y_0\mathbf1_E]
       \ge \mathbb P(E) H\{Jz-C_D J^{3/(2p_-)}\}-o_J(H).
$$
Fijamos $J$ suficientemente grande y después avanzamos en el récord. El exponente del costo es menor que uno y queda probado (SenalFrontera).

### 3.3. Del aumento de altura al perfil de medias

Ponemos $l=\lceil R\rceil$. Existe un entero $a$ entre $l$ y $C_*l$ para una constante fija $C_*$, con
$$
            \mathbb E[(Y_0-Y_a)\mathbf1_E]\ge b_* H/2 .
$$
En efecto para $a$ múltiplos de $\lceil C_1 R\rceil$ con $C_1>2D+4$ las traslaciones de $E$ por $-a$ son independientes, ya que sus bandas son disjuntas en cada tiempo. Por estacionariedad $\mathbb E[Y_a\mathbf1_E]$ es la covarianza de $Y_0$ con la indicadora del correspondiente evento trasladado, pues los $Y_a$ son centrados. Por Bessel la suma de sus cuadrados es a lo sumo $\|Y_0\|_2^2\le C_J^2 H^2$. Se elige un número fijo suficientemente grande de traslaciones para encontrar una con covarianza en módulo a lo sumo $b_* H/2$.
Por independencia de la entrada respecto de $E$, deducimos
$$
    \mathbb E\left[\mathbf1_E
                \sum_{i=1}^a(\eta_{q+i}(T)-r)\right]\ge b_* H/2.
$$
Tomamos un proceso $N_w$ de tasa $c$ independiente de la evolución y mantenemos la estimación con $N_T$ en vez de $q$, a costo $o(H)$. Para verlo, la diferencia de las sumas es la diferencia de dos sumas centradas de largo $|N_T-q|$. Se usa (EspP) con la potencia previa $p_0$ en el perfil ordinario a tiempo $T$, independiente de $N_T$. El costo en primera norma resulta $O_J(t^{\nu_0/2})$ con $\nu_0=2/(p_0+1)<2/3$, que es $o(H)$ pues $t=o(H^p)$ y $p\le3$.

Ahora iniciamos el proceso de semieje en $\nu_r$ acoplado por debajo de los gradientes de la recta desde uno, independientemente de los relojes futuros. Usamos la realización de §1 con los mismos $N$ y relojes físicos. Sean $\eta_i^Q(T)$ sus gradientes en coordenadas móviles. Por orden y las dos leyes marginales estacionarias,
$$
     \eta_{N_T+i}(T)-\eta_i^Q(T)\ge0,\qquad
     \mathbb E\sum_{i=1}^a(\eta_{N_T+i}(T)-\eta_i^Q(T))=A_a(r).
$$
Para $F=\sum_{i=1}^a(\eta_i^Q(T)-r)$ tenemos
$$
                  |\operatorname{Cov}(F,\mathbf1_E)|=o(H).
$$
En efecto los relojes consultados por $E$ están a la izquierda de la pared cuando $\sup_{w\le T}|N_w-cw|\le R$, condición que sólo depende de los olvidos. En cada una de esas realizaciones la entrada y las marcas usadas por el semieje son independientes del evento. Su probabilidad condicional sigue siendo $\mathbb P(E)$.
Por Chernoff en enteros y $R^2/T\asymp_J H$, la probabilidad de la excepción es $O_J(e^{-c_JH})$. Basta Cauchy–Schwarz con la segunda norma de $F$, que es $O_K(a)$ por §2.2.

En conclusión, aplicando las estimaciones a la covarianza con $\mathbf1_E$ y usando que el módulo de su versión centrada es a lo sumo uno,
$$
              A_a(r)\ge b_* H/2-o(H).
\tag{NecesarioFrontera}
$$
Como $a=O(R)$ y $H/R^\nu\to\infty$, esto contradice la segunda línea de (CriterioFrontera) y termina la prueba.

**Estado.** La reducción es a una ley de semieje generada desde cualquier pendiente interior por encima de la crítica. (MediaFrontera) y el orden del sufijo fijan su perfil medio en términos de las tasas, pero no se ha probado el decaimiento de orden $1/\sqrt n$ bajo (CU) sola. La potencia previa de [G] da $O(n^{-(p_0-1)/(p_0+1)})$.


## 4. Qué masa escapa al cambiar la tasa de olvido

**Resultado bajo (CU).** Se puede medir exactamente la masa de una perturbación del semieje que evita todos los olvidos. Se trabaja en la ley crítica $\nu=\nu_r$, con $\beta=c_r$. Denotamos por $U$ la traslación de un sitio sobre observables, de modo que $\nu U$ es la ley del sufijo desde la segunda coordenada. Por §2.3 se tiene $\nu U\ge_{\rm est}\nu$. Escogemos un acoplamiento ordenado de estas dos leyes, con el perfil de $\nu U$ arriba. La diferencia inicial $L_i$ de los gradientes en la coordenada $i$ cumple
$$
      \mathbb E L_i=e_i(r)-e_{i+1}(r),\qquad
      \mathbb E\sum_{i\ge j}L_i=e_j(r),\qquad
      \sum_{i\ge1}L_i<\infty\quad\text{casi seguramente}.
 \tag{MasaFrontera}
$$
En lo que sigue escribimos $e_i=e_i(r)$. El acoplamiento ordenado puede elegirse por la construcción con el sufijo en §2.3, pasando al límite en tiempos.

A partir del instante inicial damos a ambos perfiles los mismos relojes interiores y una lista común de olvidos de tasa $\gamma$ cercana a $\beta$, independiente de los perfiles. Escribimos $L_i(t)$ para las diferencias y $M_\gamma(t)=\mathbb E_\gamma\sum_{i\ge1}L_i(t)$. Esta función es decreciente en el tiempo. Sea $r_\gamma$ la pendiente con $v'(r_\gamma)=\gamma$, que existe localmente por (CU). Entonces
$$
  \boxed{\displaystyle
      M_\gamma(\infty)=
         \begin{cases}
          \dfrac{v(r)-v(r_\gamma)-\gamma(r-r_\gamma)}
                                    {\beta-\gamma},&\gamma<\beta,\\[2mm]
          0,&\gamma\ge\beta .
         \end{cases}}
\tag{EscapeFrontera}
$$
En particular $M_\gamma(\infty)\asymp_K(\beta-\gamma)^+$ con constantes positivas uniformes. Las expresiones no dependen de la elección del acoplamiento ordenado inicial.

### 4.1. Duhamel y la masa restante

En cada transferencia se desplazan de $i$ a $i+1$ tantas unidades de diferencia como la diferencia de las tasas $k_i$, entre cero y $L_i$. La única destrucción se produce al olvidar la primera coordenada. No hay escape a infinito en tiempo finito. En efecto podemos numerar de modo determinista las unidades iniciales y elegir en cada paso, por ejemplo, las de menor índice en la posición para avanzar. Cada una avanza con intensidad a lo sumo uno durante su vida y la cantidad inicial es finita. Por compensación,
$$
 M_\gamma(t)= e_1-\gamma\int_0^t
                         \nu(U-I)Q_w^\gamma \eta_1\,dw .
$$
Por otra parte, la identidad de Duhamel con $\nu$ invariante para $Q^\beta$ da
$$
       \nu Q_t^\gamma F-\nu F
                =(\gamma-\beta)\int_0^t
                         \nu(U-I)Q_w^\gamma F\,dw .
\tag{DuhamelFrontera}
$$
Para justificarla, si $\gamma>\beta$ se agregan olvidos independientes de tasa $\gamma-\beta$. Se telescopa por las épocas de esa lista, tomando antes de cada época la evolución de tasa $\beta$ y después la de tasa $\gamma$. Al comparar incluir o no el olvido en la época elegida, Mecke da la integral de $\nu Q_{t-w}^\beta(U-I)Q_w^\gamma F$. Para $\gamma<\beta$ la lista extra es de tasa $\beta-\gamma$ y se quita cada marca, dejando antes la evolución de tasa $\beta$. Así se obtiene el mismo integrando y el signo correcto. Este argumento sirve para $F$ acotada. Para $F=\eta_1$ usamos recortes simétricos, que son crecientes y de Lipschitz uno. En la diferencia de la integral basta la dominación por la masa inicial de discrepancias. En el primer miembro los momentos locales a tiempo finito existen. En un horizonte fijo, dada la cantidad de olvidos sólo se requieren las primeras $1+N_t$ coordenadas. Las transferencias aumentan la suma de valores absolutos en a lo sumo dos por marca, ya que $x-f(x)$ es $-1$ para $x\ge0$ y $x-1$ en otro caso. Los momentos de los conteos en ese prefijo y los momentos iniciales dan el resultado.

En particular para $\gamma\ne\beta$,
$$
             \nu Q_t^\gamma\eta_1
       = r-e_1+\frac{\gamma-\beta}{\gamma}
                              \big(e_1-M_\gamma(t)\big).
\tag{DerivaFrontera}
$$

### 4.2. Identificación del límite

El límite de la izquierda de (DerivaFrontera) existe por la fórmula. Para calcularlo basta su media temporal. Acoplamos las leyes iniciales $\nu\le_{\rm est}\mu_r$, con ancla cero y con los mismos relojes de tasa $\gamma$ en ambos semiejes. La altura en el borde $N_t$ sólo consulta las alturas iniciales de índices entre cero y $N_t$, porque los caminos sólo avanzan. La diferencia de estos dos valores finales tiene módulo a lo sumo la máxima diferencia inicial entre esos sitios. En media es a lo sumo
$$
                 \mathbb E_\gamma A_{N_t}(r)=o(t)
$$
por orden, independencia del reloj de olvidos, $A_l=o(l)$ y el primer momento del conteo. Por compensación del cambio del ancla en cada olvido,
$$
 \lim_{t\to\infty}\frac1t\int_0^t
                      (\nu Q_w^\gamma\eta_1-\mu_r Q_w^\gamma\eta_1)\,dw=0.
$$
Usamos (SaturacionFrontera) para el límite de la segunda media, ahora a velocidad crítica de la pendiente $r_\gamma$ y entrada $r$. Por tanto
$$
      \lim_{t\to\infty}\nu Q_t^\gamma\eta_1
          =\min(r,r_\gamma)-v(\min(r,r_\gamma))/\gamma .
$$
Sustituyendo en (DerivaFrontera) con $e_1=v(r)/\beta$ se obtiene (EscapeFrontera) para $\gamma\ne\beta$.

Para $\gamma=\beta$ la ley $\nu U Q_t^\beta$ decrece estocásticamente y domina a $\nu$. En efecto la evolución del sufijo domina a la iniciada desde el sufijo, como en §2.3, y la ley $\nu$ es invariante. Las cantidades $\mathbb E_\beta L_i(t)$ decrecen a límites no negativos y están dominadas por la sucesión sumable de (MasaFrontera). La primera de ellas tiende a cero por la fórmula de compensación de $M_\beta$. Para cualquier $j$ existe probabilidad positiva de $j-1$ olvidos sin marcas interiores en las primeras $j$ posiciones durante la unidad siguiente, independientemente de la información en $t$. En ese caso $L_1(t+1)=L_j(t)$. De aquí que todos los límites son cero. Por convergencia dominada $M_\beta(\infty)=0$. Finalmente la comparación con $(\beta-\gamma)^+$ es la cota por ambas parábolas de (CU) y las cotas de secantes de $v'$.

### 4.3. Una identidad para el tiempo de absorción

Tomamos la ley sesgada por una unidad inicial, normalizando la suma sobre las etiquetas por $e_1$. Escribimos $\mathbb P_\gamma^*$ para esa ley con los olvidos de tasa $\gamma$, y $\tau$ para el tiempo de absorción de la unidad elegida. Así
$$
    \mathbb P_\gamma^*(I\ge j)=e_j/e_1,\qquad
    \mathbb P_\gamma^*(\tau>t)=M_\gamma(t)/e_1,
$$
donde $I$ es la posición inicial. Se trata de un sesgo por unidad de la diferencia inicial de dos leyes del semieje. Las marcas futuras siguen ordinarias. Como la absorción sólo ocurre en un olvido, el cambio de medida en el reloj correspondiente da
$$
       \boxed{\displaystyle
       \mathbb E_\beta^*
          \big[(\gamma/\beta)^{N_\tau} e^{-(\gamma-\beta)\tau}\big]
                    =1-M_\gamma(\infty)/e_1 .}
\tag{InclinacionFrontera}
$$
En efecto $\tau<\infty$ casi seguramente para $\beta$. Primero se integra el cociente de verosimilitudes en $\tau$ contra la indicadora $\mathbf1_{\{\tau\le t\}}$, lo que da $\mathbb P_\gamma^*(\tau\le t)$ por parada acotada de la martingala exponencial. Se hace tender $t$ a infinito por monotonía. $N_\tau$ incluye el último olvido.

La masa que escapa es de orden $\beta-\gamma$ a la izquierda, mientras que la integral es uno en todo un intervalo a la derecha. Por ello el tiempo de absorción no puede tener momento exponencial positivo bajo $\beta$, ni siquiera para cada pendiente fija. En efecto si lo tuviera, $N_\tau$ también tendría alguno, separando para cada entero $k$ según $\tau> k/(2\beta)$ o $N_{k/(2\beta)}\ge k$. La esperanza en (InclinacionFrontera) sería derivable en $\beta$ por dominación, en contradicción con (EscapeFrontera).

**Pregunta abierta.** Aunque $I\le N_\tau$ trayectoria a trayectoria, la falta de retorno cambia al inclinar simultáneamente el conteo y la duración. Una estimación que implicaría el extremo sería $\mathbb P_{\beta-\epsilon}^*(\tau=\infty\mid I\ge \epsilon^{-2})\ge b$ con $b>0$ fijo, para $\epsilon>0$ pequeño siempre que el condicionamiento tenga probabilidad positiva. En efecto la marginal inicial no cambia de ley y se aplicaría (EscapeFrontera). No se dedujo esa estimación del cambio de medida.


## 5. Llegar a la pared con costo de la escala de altura

**Lema bajo (CU).** Esta sección prepara un criterio temporal a partir de (EscapeFrontera). Aplicaremos el lema en dos regímenes, con $T$ grande, $c=c_r$, y las siguientes elecciones para las escalas $B_u,R_u=\sqrt{uB_u},a_u=R_u/u$.

1. Si se dispone de la potencia $p\in(2,3]$ localmente, se utiliza $B_u=u^{1/p}$.
2. En el récord de fallo de §3.2 se utiliza (EscBi) y $T=\epsilon t$ con $0<\epsilon\le1$ fijo. En este régimen las constantes del lema son independientes de $\epsilon$, desde un índice suficiente que puede depender de él.

Sea $\gamma$ en un compacto interior de $(0,1)$, con $\gamma\ge c-a_T$, y $N$ de tasa $\gamma$ independiente de los relojes de las filas. Se consideran caminos desde tiempo cero hasta el sitio $N_T$ al tiempo $T$ en el proceso que suprime las marcas en sitios $\le N_w$ al tiempo $w$, como en §1. Para un perfil lineal inicial $-ri$, existe una selección de camino con origen $i\ge0$ y premio $L$ tales que
$$
 \boxed{\begin{aligned}
   \big\|(Tv(r)-r(N_T-i)-L)^+\big\|_q&\le C_{K,q} B_T,\\
   i&\ge(\gamma-c)T
          \qquad\text{salvo probabilidad } O_{K,q}(T^{-q})
 \end{aligned}}
 \tag{LlegarFrontera}
$$
para todo $q$ fijo. La selección utiliza sólo los relojes en esa duración, el conteo de la pared y variables auxiliares nuevas, sin consultar un perfil inicial aleatorio. El premio es el número de marcas ganadas, de modo que el valor desde la recta es $-ri+L$.

### 5.1. Separación en las edades diádicas

Probamos primero el lema en un ensayo con parámetro $D$, $D_0\le D\le T^{1/100}$, con $D_0$ fijo grande. Las edades $u=T-w$ se cuentan hacia atrás desde la llegada. Tomamos
$$
     u=T,\, T/2,\,T/4,\ldots,U,\qquad B_T\le U<2B_T ,
$$
con $U$ el último término de la lista antes de bajar de $B_T$. Para $U\le u\le T$ definimos
$$
      d_u=D R_T(u/T)^{5/8},\qquad
      x_u=N_T-cu+d_u.
$$
Aquí $x_u$ es un centro real, no necesariamente una fila entera. Las escalas satisfacen
$$
  d_u/R_u\ge D(T/u)^{1/24},\qquad
  d_u/u\le C D(B_T/T)^{1/8}\le C T^{1/100-1/16}.
 \tag{MargenFrontera}
$$
Se usan $R_u/R_T\le(u/T)^{2/3}$, $T^{1/3}\le B_T\le\sqrt T$. Pedimos al reloj de los olvidos que
$$
       |N_T-N_{T-u}-\gamma u|\le b\, d_{\max(u,U)}
                            \qquad(0\le u\le T)
$$
con $b>0$ suficientemente pequeño. El error es menor que toda potencia negativa de $T$, uniformemente en $D$. En efecto la cuenta hacia atrás tiene ley de Poisson y $d_u/\sqrt u\ge d_U/\sqrt U\ge C^{-1} T^{1/12}$ para $u\ge U$. Se aplica Chernoff en tiempos enteros y se cubren los intervalos intermedios por monotonía, absorbiendo la unidad con una tolerancia algo menor a los enteros.

Tomamos $j_U$ igual al entero más cercano a $x_U$. Con error menor que toda potencia negativa de $T$, podemos conectar desde $j_U$ a edad $U$ hasta $N_T$ a edad cero sin usar marcas suprimidas. En efecto el desplazamiento $N_T-j_U=cU-d_U+O(1)$ es positivo por (MargenFrontera). Usamos las primeras marcas sucesivas para avanzar de a una fila hasta el destino y allí permanecemos hasta el final. Dado $N$, el número de avances en tiempo $w$ de la cadena sin detener tiene ley de proceso de Poisson de tasa uno por independencia entre filas. Con el mismo costo de Chernoff anterior permanece por encima de $w-b d_U$ para $0\le w\le U$. Antes de la llegada su posición está por encima de la pared por un margen de al menos
$$
        d_U-1+(\gamma-c)U+(1-\gamma)w-2b d_U ,
$$
positivo por $a_T U\le d_U/D$. Al tiempo $U$ hay suficientes avances y el destino es la última fila de la pared, donde se puede esperar sin usar las marcas suprimidas. El costo de reemplazar el premio inclinado de este tramo por la forma es a lo sumo $C U$ por no negatividad del premio y el desplazamiento $O(U)$.

### 5.2. Construcción hacia atrás por losas independientes

Para cada $u$ de la lista, en el orden $2U,4U,\ldots,T$, elegimos una pendiente auxiliar $l_u$ por
$$
        v'(l_u)=c-\frac{d_u-d_{u/2}}{u/2}.
$$
Es posible por (CU) y (MargenFrontera), con $|l_u-r|\le C d_u/u$. En el segundo régimen esto se encuentra dentro del margen de (RecBi) porque $T\gtrsim_\epsilon H^{p_0}$ y $d_0$ de [I] es al menos una constante por $H^{-1/10^8}$. La duración $u/2\ge B_T$ también supera $H^{1/1000}$.

En la losa de edad entre $u/2$ y $u$, de duración $w=u/2$, iniciamos un perfil ordinario independiente de pendiente $l_u$ en toda la recta. Se usan los relojes de las filas sin suprimir marcas. Tomamos el origen $j_u$ de un óptimo auxiliar hacia el extremo ya elegido $j_{u/2}$. Este último es independiente de los datos de la nueva losa dados los olvidos, porque se decidió exclusivamente en las edades menores y con entradas auxiliares distintas. Se pueden elegir todos los caminos antes de verificar los éxitos.

En cada losa pedimos confinamiento a distancia $b' d_u$ de la recta de velocidad $v'(l_u)$ hacia $j_{u/2}$, con $b'$ pequeño fijo. El costo total de fallo es $\le C_q D^{-q}$ para todo $q$ fijo, por (TubM) en el primer régimen, (TubBi) en el segundo y suma geométrica con (MargenFrontera). El error $|j_u-x_u|$ queda acotado por $1+b'\sum_{v\le u}d_v\le d_u/8$ al tomar $b'$ suficientemente pequeño, donde la suma es sólo en edades diádicas. Entre los extremos de cada losa el margen del segmento de centros respecto de la línea $N_T-cv$ es al menos $d_{u/2}$ a toda edad $v\in[u/2,u]$. El error del camino respecto de esa interpolación es $\le d_{u/2}/8+b'd_u$. Por el buen evento de olvidos y $\gamma\ge c-a_T$, la pared supera la línea a lo sumo en $b d_u+a_T u\le (b+1/D)d_u$. Con las elecciones anteriores ningún camino de la lista toca la zona suprimida. Además
$$
       j_T\ge(\gamma-c)T+d_T/2,\qquad
       |j_T-(\gamma-c)T|\le 2D R_T .
\tag{OrigenFrontera}
$$

### 5.3. Costo inclinado

Para el premio $L_u$ en una losa exitosa afirmamos, a cada orden fijo $q\ge1$,
$$
 \left\|\mathbf1_{\{\text{éxito del ensayo}\}}
       \big(wv(r)-r(j_{u/2}-j_u)-L_u\big)^+\right\|_q
                     \le C_{K,q} d_u^2/u.
$$
El cambio de pendiente desde $l_u$ a $r$ cuesta $O(d_u^2/u)$ por (CU) y $|j_{u/2}-j_u-v'(l_u)w|\le b'd_u$. A pendiente $l_u$ el error es a lo sumo el valor absoluto del viaje característico desde la fila $j_{u/2}-\lfloor v'(l_u)w\rfloor$ y una oscilación del perfil auxiliar centrado desde esa fila hasta el origen $j_u$. Por la primera línea de [I] (TubDos) en el régimen de potencia y por [I] (CarBi) en el récord, el primer costo en norma de cada orden fijo es $O_q(B_u)$. Por (EspP) en cajas de radio $R_w$ en el primer régimen o (EspBi) en el segundo, subdividiendo la ventana de radio $b' d_u+2$, la oscilación máxima cuesta $O_q((1+d_u/R_u)B_u)$. Es suficiente por (MargenFrontera) y $R_u^2=uB_u$. Estos mayorantes se estiman sin el indicador tras acotar la oscilación por la máxima. La independencia de la elección del destino respecto de los datos de su losa permite aplicar las cotas ordinarias.

Sumando los costos anteriores y el último de §5.1 se obtiene $O_q(D^2 B_T)$ por
$$
          d_u^2/u=D^2 B_T(u/T)^{1/4}.
$$
Se prueba con $D=D_0,2D_0,4D_0,\ldots$ en el rango indicado y se usa el primer éxito. El costo en norma $q$ del ensayo posterior al primero se paga usando su norma $2q$ y la probabilidad de fallo en $D/2$ elevada a $1/(2q)$, lo que hace la serie sumable. Si todos fallan se usa el camino vertical en $N_T$. Su costo es $O_K(T)$ pero la probabilidad es menor que toda potencia negativa de $T$. Queda demostrado (LlegarFrontera). También se conserva la localización
$$
      \|i-(\gamma-c)T\|_q\le C_{K,q}R_T
\tag{DesvioFrontera}
$$
por (OrigenFrontera) y el mismo argumento, usando los momentos de $N_T$ en el fallo total.


## 6. Un criterio por la duración de la masa de un olvido

Sea $\zeta=(p-1)/(2p)$, $2<p\le3$. Bajo (CU) son equivalentes localmente,
$$
 \boxed{\displaystyle
       \Delta_b(r)\le C_K b^p
           \quad\Longleftrightarrow\quad
       M_\beta(T)\le C'_K(1+T)^{-\zeta},\qquad \beta=c_r.}
\tag{DuracionFrontera}
$$
La masa $M_\beta$ es la de (MasaFrontera), que se prepara desde la ley crítica de semieje. El extremo pide la cola $T^{-1/3}$ de la duración bajo sesgo por una unidad. También basta la cota equivalente del tiempo medio truncado $O(T^{2/3})$ para $T\ge1$.

### 6.1. Monotonía cuando cambia la tasa del reloj

A datos iniciales fijos en el experimento de §4, la masa restante decrece al agregar olvidos, usando los mismos relojes **en las filas físicas**. Para precisarlo, ordenamos las unidades iniciales de izquierda a derecha con desempate determinista dentro de cada sitio. En una transferencia que mueve $b$ unidades de diferencia se eligen las $b$ últimas unidades del sitio, que se ubican delante de las ya presentes en el sitio de llegada en el orden de izquierda a derecha, es decir con índices menores. Se conserva el orden.

Si $\gamma_1<\gamma_2$ acoplamos el segundo reloj mediante olvidos adicionales independientes. Los gradientes del perfil inferior en el sistema de tasa $\gamma_1$ dominan a los del perfil inferior de tasa $\gamma_2$ en el dominio físico común porque el primero recibe todas las marcas permitidas al segundo y las entradas desde la frontera más lejana. Esta afirmación vale después de cada marca por monotonía y en cada olvido por restricción al sufijo común.

Toda etiqueta viva con la tasa $\gamma_2$ sigue viva con $\gamma_1$ y en una fila física al menos tan a la derecha. Un olvido no puede estropearlo, pues el borde de tasa $\gamma_1$ nunca está más a la derecha. Sólo cabe revisar la transferencia de una etiqueta que ocupa la misma posición física en ambos sistemas. Si el gradiente inferior en el sitio es $x$ y la unidad tiene rango $a$ entre las diferencias allí, empezando en uno, se transmite exactamente cuando $x+a\ge1$. Su rango en el proceso de tasa $\gamma_1$ es al menos el del otro. En efecto las etiquetas anteriores que estaban en esa fila en el de tasa $\gamma_2$ deben estar al menos allí en el primero, y no pueden adelantar a la etiqueta común. Como también es mayor o igual el gradiente inferior se conserva el orden espacial de las dos versiones de la etiqueta. Esto demuestra la propiedad. Para justificar la inducción en tiempo finito basta restringirse a las posiciones de las unidades y sus prefijos de dependencia, casi seguramente finitos por §4.1 y la evolución dirigida. Por tanto
$$
                  M_{\gamma_1}(T)\ge M_{\gamma_2}(T).
 \tag{OrdenDuracion}
$$

### 6.2. La altura en la pared

Con la entrada inicial $\nu_r$ y la pared de tasa $\gamma$, (DerivaFrontera) y compensación de las alturas en los olvidos dan
$$
    \mathbb E h^Q_{N_T}(T)-T(v(r)-\gamma r)
                       =(\gamma-\beta)\int_0^T M_\gamma(w)\,dw .
\tag{CorrienteFrontera}
$$
Esta fórmula también vale en $\gamma=\beta$ por invariancia. Por el argumento de las medias iniciales de §3.1, al emplear el candidato de (LlegarFrontera), en ambos regímenes de §5 el lado izquierdo de (CorrienteFrontera) es al menos
$$
                         \mathbb E A_i(r)-C_K B_T
\tag{CotaCorriente}
$$
con $i$ el origen elegido. El término $r N_T$ del valor inclinado se ha promediado usando $\mathbb E N_T=\gamma T$.

Supongamos primero la potencia de presión. Para $T$ grande tomamos $\gamma=\beta-a_T$. Como $A_i\ge0$, resulta
$$
            a_T T M_\beta(T)
              \le a_T\int_0^T M_\gamma(w)\,dw\le C_K B_T,
$$
por (OrdenDuracion) y monotonía temporal. Así $M_\beta(T)\le C_K a_T=C_K T^{-\zeta}$. Para tiempos acotados basta $M_\beta(T)\le e_1$.

Recíprocamente, ante un fallo tomamos el mismo récord de §3.2. Por (NecesarioFrontera) existen $C_0,b_0>0$ fijos con
$$
                   A_{\lceil C_0R\rceil}(r)\ge b_0 H.
$$
Tomamos $T=\epsilon t$ y $\gamma=\beta+2C_0 R/T$. Con $\epsilon>0$ fijo la tasa permanece en el compacto de §5 para el récord avanzado. El origen de (LlegarFrontera) supera $\lceil C_0R\rceil$ salvo una probabilidad que tiende a cero. Como $B_T\le\epsilon^{1/3}H$ y las constantes de (CotaCorriente) son independientes de $\epsilon$, fijamos $\epsilon$ suficientemente pequeño. Resulta
$$
        \int_0^T M_\beta(w)\,dw
           \ge\int_0^T M_\gamma(w)\,dw
           \ge \frac{b_0 H}{2(\gamma-\beta)}
           \ge c_K' R ,
$$
donde la constante final puede depender de $\epsilon,C_0,b_0$. Si se tuviera la cota del criterio, el primer miembro sería $O(T^{1-\zeta})=o(R)$ pues $R=\sqrt{tH}$ y $t^{1/p}=o(H)$. La contradicción prueba (DuracionFrontera).


## 7. Momentos del déficit acumulado

**Resultado con una potencia $p$ disponible.** En la construcción de (ParedRapida), supongamos $d=\beta-c_s>0$, con $\beta=c_r$ y $s<r$ en compactos con margen. Bajo la cota de presión de potencia $p$, para cada $q\ge1$ fijo,
$$
   \boxed{\displaystyle
       \|D_0(\infty)\|_q
         =\left\|\sum_{i\ge1}(\eta_i^{\mu_s}-\eta_i^{\nu_s^\beta})
           \right\|_q
            \le C_{K,q}\, d^{-2/(p-1)} .}
\tag{CargaFrontera}
$$
La igualdad se entiende en el acoplamiento de §2.1, con $D_0(\infty)=\lim_{T\to\infty}D_0(T)$. En el caso crítico hay un acoplamiento ordenado para el que, simultáneamente en $n\ge1$,
$$
    \boxed{\displaystyle
      \left\|\sum_{i=1}^n
                  (\eta_i^{\mu_r}-\eta_i^{\nu_r})\right\|_q
          \le C_{K,q} n^{2/(p+1)} .}
\tag{MomentosFrontera}
$$
Esto mejora el control dado por la media. El exponente sigue siendo el de la potencia disponible.

### 7.1. Alejar el inicio de la losa

Usamos la realización de §2.1 a tiempo final cero y pared en la fila $-N_u$ a edad $u$, con parámetro $\beta$. Ponemos $\xi=(p+1)/(2p)$, $\zeta=1-\xi$, $T_0=d^{-1/\zeta}$. Partimos de $d$ pequeño, pues para $d$ separado de cero basta (ParedRapida). Para $L=2^m T_0$ con $m$ entero no negativo, afirmamos que
$$
          \sup_{T\ge0}\mathbb P(D_{\lceil dL\rceil}(T)>0)
                                 \le C_{K,a} 2^{-ma}
             \qquad\text{para cada }a>0.
\tag{LejosFrontera}
$$
En la prueba de (ParedRapida) se usan ahora duraciones $x=L,2L,4L,\ldots$ hasta cubrir $T$. En cada una tomamos tolerancia $dx/8$ tanto en (TubM) como para el máximo de las desviaciones de $N_u$ respecto de $\beta u$ hasta esa edad. Los costos se acotan por $C_b(dx^\zeta)^{-b}$ para cualquier $b$ fijo, por (TubM) en la potencia $p$ y por las cotas de momentos del máximo del Poisson centrado en $[0,x]$, de orden $O_b(\sqrt x)$ en norma. Aquí se usa que $\zeta<1/2$ y que para tolerancias menores que la escala natural basta ampliar la constante. Para edades $u\le L$ la distancia entre los centros del camino y la pared es $\ge dL$. Para $x/2<u\le x$ es $\ge dx/2$. Las tolerancias aseguran separación estricta y las probabilidades suman $O_b((dL^\zeta)^{-b})$. Esto prueba (LejosFrontera).

### 7.2. Elegir el último tramo libre de pérdidas anteriores

Para estimar $D_0(T)$ basta considerar $T=2^k T_0$ por monotonía. Ensayamos $L=2^mT_0$ con $m=0,\ldots,k$. Aplicamos (LlegarFrontera) con pendiente $s$, tasa de olvido $\beta$ y horizonte $L$, a la losa de edades de cero hasta $L$. Las coordenadas físicas se trasladan por $-N_L$ y las épocas de los olvidos leídas hacia adelante dentro del tramo forman un Poisson de la tasa indicada. Esta lista y la traslación son independientes de los relojes de las filas. Por (OrigenFrontera) salvo probabilidad $O_a(L^{-a})$ el origen físico $j$ es $\ge -N_L+\lceil dL\rceil$.

Si $L<T$, pedimos esa desigualdad y que la altura en $-N_L+\lceil dL\rceil$ a tiempo $-L$ no haya bajado por las supresiones de tiempos anteriores. Por (LejosFrontera) trasladada a ese corte, el costo total de fallo es $\le C_a 2^{-ma}$ para todo $a$. En efecto los olvidos hasta $-L$ en tiempo físico tienen incrementos independientes de los que fijan $N_L$, y el perfil ordinario y los relojes de filas se pueden trasladar por ese índice. Por el descenso de las pérdidas en el espacio, en el éxito tampoco bajó la altura en $j$. Para $L=T$ no se exige ninguna condición pues en ese corte la entrada es la misma.

En el éxito, escribiendo $C_L$ para el costo positivo de (LlegarFrontera), el candidato admisible da
$$
          D_0(T)\le C_L+
           \big|h_0(0)-h_j(-L)-L v(s)-s j\big|.
$$
El segundo sumando tiene norma de orden $q$ a lo sumo $C_{K,q} L^{1/p}$ sin el indicador de éxito. En efecto se usa la primera línea de [I] (TubDos) en el origen característico $-\lfloor c_s L\rfloor$. Por (DesvioFrontera) y los momentos del Poisson se tiene $\|j+\lfloor c_sL\rfloor\|_q\le C_{K,q} L^\xi$. El sitio $j$ es independiente del perfil ordinario en $-L$. Para las oscilaciones iniciales centradas entre los dos orígenes se aplica (EspP) condicionando en el desplazamiento, con costo $O_q(L^{2\xi/(p+1)})=O_q(L^{1/p})$. El primer sumando cumple la misma cota.

Al usar el primer éxito, por Hölder las normas de los aportes después del primer ensayo cuestan $\le C_{a,K,q} L^{1/p} 2^{-(m-1)a/(2q)}$. Se suman con $a$ grande y resulta $\|D_0(T)\|_q\le C_{K,q}T_0^{1/p}$ uniformemente.
Se pasa al límite por monotonía. La suma de diferencias de gradientes telescopa hasta $D_0(\infty)$, pues las pérdidas tienden a cero al avanzar a la derecha por (ParedRapida) para $d>0$ fijo. Esto demuestra (CargaFrontera).

### 7.3. El perfil crítico

Para $n$ grande sea $s_n=r-n^{-(p-1)/(p+1)}$. Acoplamos simultáneamente las entradas de equilibrio en $r$ y en las pendientes $s_n$ por [A], y usamos las mismas marcas y olvidos con $\beta=c_r$. Manteniendo la recta ordinaria y las versiones con supresiones desde un comienzo lejano se tiene
$$
         \eta^{\mu_r}\ge\eta^{\mu_{s_n}},\qquad
         \eta^{\mu_r}\ge\eta^{Q,r}\ge\eta^{Q,s_n},\qquad
         \eta^{\mu_{s_n}}\ge\eta^{Q,s_n}.
$$
Se pasa al límite en una subsucesión común, por ajuste coordenada a coordenada para la familia numerable y convergencia de las marginales por §2. En cada entrada $s_n$ la pareja con la recta puede tomarse con la ley límite de §2.1, pues se usó la misma construcción en todo horizonte. Por tanto, para $d_n=\beta-c_{s_n}\asymp_K r-s_n$,
$$
 \begin{aligned}
   0\le\sum_{i=1}^n(\eta_i^{\mu_r}-\eta_i^{\nu_r})
     &\le \sum_{i=1}^n(\eta_i^{\mu_r}-\eta_i^{\mu_{s_n}})
            +\sum_{i\ge1}(\eta_i^{\mu_{s_n}}-\eta_i^{\nu_{s_n}^\beta}).
 \end{aligned}
$$
El primer sumando cuesta $\le n(r-s_n)+C_{K,q} n^{2/(p+1)}$ por (EspP) en ambas pendientes. El segundo cuesta $\le C_{K,q} d_n^{-2/(p-1)}$ por (CargaFrontera), de igual orden. Para los $n$ acotados se usan los momentos de §2. Esto prueba (MomentosFrontera). Por orden y (EspP) también queda
$$
    \left\|\max_{1\le k\le n}
                \left|\sum_{i=1}^k(\eta_i^{\nu_r}-r)\right|
           \right\|_q\le C_{K,q} n^{2/(p+1)}.
$$
Se vuelve a requerir una mejora independiente para pasar al extremo cúbico.


## 8. Sensibilidad en la velocidad de la pared

**Resultado bajo (CU).** Fijamos una pendiente $s$ de entrada. La velocidad $\beta$ varía en la imagen por $v'$ del intervalo considerado, con $\beta>c_s$. Sea
$$
          \mathcal W(s,\beta)
               =\sum_{j\ge1}(s-\mathbb E_{\nu_s^\beta}\eta_j)
               =\mathbb E D_0(\infty)
$$
la carga media de (CargaPared) de [objetivo.md](objetivo.md) §54. Para las vidas $\tau_l$ de un solo lote de [objetivo.md](objetivo.md) §53, con ley ordinaria de la inyección, se tiene
$$
 \boxed{\displaystyle
     -\partial_\beta\mathcal W(s,\beta)
               =\tfrac12\,\mathbb E_{s,\beta}
                                  \sum_{l=1}^{b}\tau_l^2 .}
\tag{SensibilidadFrontera}
$$
La función de $\beta$ es decreciente, convexa y de clase $C^1$. No se necesita regularidad adicional de la familia de equilibrios. Se conserva la dependencia del lote $b=k_1$ respecto del sufijo.

También vale, para $\Gamma=(p+1)/(p-1)$ y $2<p\le3$,
$$
 \boxed{\displaystyle
       \Delta_a(s)\le C_K a^p
         \quad\Longleftrightarrow\quad
       \mathbb E_{s,\beta}\sum_{l=1}^{b}\tau_l^2
                   \le C'_K(\beta-c_s)^{-\Gamma} .}
\tag{SegundoFrontera}
$$
La equivalencia es localmente uniforme en todo compacto interior y se pide la desigualdad de la derecha para $0<\beta-c_s\le d_K$, con un margen $d_K>0$. En el caso cúbico la cota buscada para este lote es de orden $(\beta-c_s)^{-2}$.

### 8.1. Olvido del acoplamiento inicial en el lado de velocidad mayor

Para $\rho=\nu_s^\beta$, sean $M_{\gamma;\rho}(t)$ las masas de §4 con $\nu$ allí reemplazada por $\rho$. Tomaremos $\gamma>c_s$. Para cada $a>0$, con constantes uniformes si las velocidades se mantienen en compactos interiores con separaciones $\beta-c_s,\gamma-c_s$ acotadas por debajo por una constante positiva,
$$
 \begin{aligned}
     M_{\gamma;\rho}(t)&\le C_a(1+t)^{-a},\\
     \rho Q_t^\gamma \eta_i&\longrightarrow
                           \mathbb E_{\nu_s^\gamma}\eta_i
                                      \qquad(i\ge1).
 \end{aligned}
\tag{OlvidarFrontera}
$$
En efecto $\rho\le_{\rm est}\rho U\le_{\rm est}\mu_s$. Basta demostrar que al evolucionar la pareja ordenada de (ParedRapida) de leyes iniciales $\rho,\mu_s$ con olvidos de tasa $\gamma$ la masa media de diferencias cae con la rapidez indicada. Para el límite de la segunda línea se usa además §2 en $\mu_s$. Para la primera se aplica el orden de las tres leyes, sumando las diferencias de las medias a tiempo $t$.

Realizamos la pareja con alturas iniciales $h_i^{\rho}=h_i^{\mu_s}-D_i(\infty)$ para $i\ge0$. Las dos evoluciones se hacen con los mismos olvidos y las mismas marcas interiores a partir de ese instante. Las diferencias de alturas son no negativas y no crecientes al avanzar a la derecha, por orden de las alturas y de los gradientes. Se anulan en la cola para cada tiempo finito casi seguramente. De hecho al inicio se anulan fuera de un conjunto finito por (ParedRapida), y la propagación física de un cambio a la derecha está limitada por las sucesivas esperas exponenciales de las marcas en las filas siguientes.
Por telescopado la masa de diferencias al tiempo $t$ es la diferencia de alturas en el borde $N_t$ y está acotada por $D_0(\infty)$, de todos los momentos. Se anula si en la versión con entrada $\mu_s$ existe un óptimo hacia el borde que parte en un sitio sin diferencia inicial.

Pongamos $d=\gamma-c_s$. Afirmamos que salvo una probabilidad menor que toda potencia negativa de $t$ ningún origen de ese máximo está a la izquierda de $dt/2$. En la cota inferior de su valor usamos (LlegarFrontera) en la potencia previa $p_0>2$ de [G] (Pol), con tasa $\gamma$ y pendiente $s$. El valor inclinado con $sN_t$ y ancla inicial cero es al menos $tv(s)-o(t)$ en el siguiente sentido. Para cada tolerancia fija $\epsilon t$ el error de probabilidad es $O_{\epsilon,a}(t^{-a})$ para todo $a$. Al costo de la selección se suma sólo la oscilación centrada del perfil inicial ordinario entre cero y un origen $\le N_t$. Se estima en cualquier norma fija usando $N_t\le2t$ salvo probabilidad exponencial pequeña y (EspP). Ambos costos son sublineales en norma.

Para la cota superior restringimos a $0\le i\le dt/2$ y quitamos todas las supresiones. Salvo probabilidad exponencial pequeña $N_t-i\ge t(c_s+d/3)$ para estos $i$. Elegimos una pendiente $s+\alpha$ con $\alpha>0$ fija pequeña de modo que
$$
                 v(s+\alpha)-v(s)\le\alpha(c_s+d/6).
$$
Para el premio de cada camino desde esos sitios, al inclinar en $s$ en lugar de $s+\alpha$ se pierde al menos $\alpha t(c_s+d/3)$. 
En efecto, para todo premio $L$ de ese conjunto se tiene
$$
 L+(s+\alpha)(N_t-i)
       \le \widetilde h_{N_t}(t)+(s+\alpha)N_t
                    -\big(\widetilde h_i(0)+(s+\alpha)i\big)
$$
al usar como comparación una evolución ordinaria de la recta de pendiente $s+\alpha$ con los mismos relojes de filas, independiente del proceso de olvidos y con ancla cero al inicio. Por la primera línea de [I] (TubDos) a orden arbitrario y (EspP), el lado derecho es a lo sumo $t v(s+\alpha)+\epsilon t$ simultáneamente en esos $i$, con la misma convención sobre excepciones. Se paga asimismo el error de entrada inicial centrada en pendiente $s$, a lo sumo $\epsilon t$ salvo excepciones. Tomando $3\epsilon<\alpha d/6$ se excluyen todos esos orígenes.

Por (ParedRapida), $D_{\lfloor dt/2\rfloor}(\infty)=0$ salvo probabilidad $O_a(t^{-a})$ a todo orden fijo, por integralidad. Fuera de los errores la masa de diferencias es por tanto cero. Aplicando Cauchy–Schwarz con $D_0(\infty)$ se obtiene (OlvidarFrontera).

### 8.2. Pendientes secantes

Para $\beta,\gamma>c_s$ distintas tenemos la identidad
$$
 \boxed{\displaystyle
       \frac{\mathcal W(s,\beta)-\mathcal W(s,\gamma)}{\gamma-\beta}
                           =\int_0^\infty M_{\gamma;\nu_s^\beta}(t)\,dt.}
\tag{SecanteFrontera}
$$
En efecto aplicamos (DuhamelFrontera) a cada $\eta_i$ con la ley $\rho=\nu_s^\beta$ que es invariante para $Q^\beta$. Se hace tender el horizonte a infinito con (OlvidarFrontera) y se suma en $i$. Las diferencias en los integrandos son no negativas por orden y las dos cargas finitas.

La integral del lado derecho es no creciente en $\gamma$ por (OrdenDuracion) con el mismo acoplamiento inicial, lo que da la convexidad y el descenso de $\mathcal W$. Es continua al acercar $\gamma$ a $\beta$. En efecto para $t$ fijo las listas de los olvidos hasta $t$ se pueden hacer coincidir salvo probabilidad $O(t|\gamma-\beta|)$, y el número de unidades restantes está dominado por el inicial, integrable e independiente de los relojes futuros. Luego se aplica (OlvidarFrontera) con margen fijo para justificar el paso al límite en la integral. Así existe la derivada y vale
$$
       -\partial_\beta\mathcal W(s,\beta)
                           =\int_0^\infty M_{\beta;\nu_s^\beta}(t)\,dt .
$$
Es continua por convexidad y existencia de la derivada en el intervalo abierto.

Para identificar la última integral se usa [objetivo.md](objetivo.md) §53.3. Precisamente el conmutador $LU=UL+\partial_1 U$ del generador de $Q^\beta$, junto con $\rho L=0$, da la identidad integrada de medidas
$$
        \rho UQ_t^\beta=\rho U-
                     \int_0^t\rho\,\partial_1 U Q_w^\beta\,dw .
$$
La diferencia de evaluaciones $\partial_1 U$ añade $k_1$ al primer sitio del sufijo. Al aplicar a recortes crecientes del gradiente y tomar la diferencia entre los instantes $t$ e infinito se obtiene
$$
            M_{\beta;\nu_s^\beta}(t)=
                \mathbb E_{s,\beta}\sum_{l=1}^b(\tau_l-t)^+ .
$$
El paso al límite usa el orden en la inyección, la convergencia de $\rho U Q_w^\beta$ por comparación entre $\rho$ y $\mu_sQ_w^\beta$ y Tonelli al sumar las coordenadas. Integrando una vez más sale (SensibilidadFrontera).

### 8.3. La escala de la segunda potencia de la duración

Para $d=\beta-c_s>0$ pequeño, la convexidad y (CargaFrontera) con $q=1$ bajo la hipótesis de presión implican
$$
    -\partial_\beta\mathcal W(s,\beta)
              \le\frac{2}{d}\mathcal W(s,\beta-d/2)
              \le C_K d^{-1-2/(p-1)}=C_K d^{-\Gamma}.
$$
Recíprocamente si se cumple el mayorante de (SegundoFrontera), integramos (SensibilidadFrontera) desde $\beta$ hasta $c_s+d_K$, reduciendo $d_K$ para conservar el margen. En el extremo superior la carga está uniformemente acotada por (ParedRapida). Resulta $\mathcal W(s,\beta)\le C_K d^{1-\Gamma}$. Con $r$ tal que $\beta=c_r$, el orden entre entradas de §2 y la monotonía del déficit en el sitio dan directamente
$$
        e_n(r)\le (r-s)+\frac{\mathcal W(s,c_r)}n .
$$
Para cada $r$ y $n$ grande se usa $s=r-n^{-1/\Gamma}$ en una ampliación compacta. Por (CU), $d\asymp n^{-1/\Gamma}$. Obtenemos $e_n(r)\le C_K n^{-1/\Gamma}$ y se concluye por (CriterioFrontera). Esto termina (SegundoFrontera) sin invocar el mayorante de (CargaRapida) de [objetivo.md](objetivo.md) como una hipótesis.



## 9. Cuánta masa queda a la derecha de la máscara

**Resultado bajo (CU).** Consideramos la entrada $s\le r$, $\beta=c_r$, una máscara de pendiente $l<s$ y una tasa de evolución $\gamma=c_{r_\gamma}$, todas las pendientes en un intervalo compacto interior con margen. Se permite $s=r$. Ponemos $\nu=\nu_s^\beta$, $m=\nu(U-I)$ y
$$
              \epsilon=s-l,\qquad F_\gamma(x)=v(x)-\gamma x .
$$
Como en §4 tomamos al inicio dos perfiles de gradientes ordenados con leyes $\nu,\nu U$ y los evolucionamos con $Q_t^\gamma$ en los mismos relojes. Las unidades de diferencia en los gradientes tienen masa media inicial $v(s)/\beta$ y masa media superviviente $M_\gamma(t)$, omitiendo el subíndice de la ley inicial.

Usamos $a,b,M_i,Y_i,S,P$ de [objetivo.md](objetivo.md) §55. En particular $a$ es un perfil ordinario reflejado de pendiente $l$, independiente del experimento, $b_i=\max(a_i,a_{i+1})$ y $M_i=\max_{j\ge i}(g_j+b_j)$ para un perfil directo $g$ de semieje. Reservamos el argumento de tiempo para la masa $M_\gamma(t)$.

A tiempo $t$ anclamos las alturas directas $g^-,g^+$ de los dos perfiles de modo que
$$
            g_j^+-g_j^-=\sum_{i>j} L_i(t)\qquad(j\ge0)
$$
con $L_i(t)$ las unidades de diferencia. El perfil $+$ tiene los gradientes mayores. Definimos
$$
      R_{\gamma,l}(t)=
         \mathbb E\big[M_0(g^+,a)-M_0(g^-,a)\big].
$$
Es una parte de la masa media superviviente. En efecto intercalamos las unidades de diferencia de una en una en cualquier orden, aumentando en uno las alturas a la izquierda estricta de su sitio. Cada paso contribuye una unidad al aumento del máximo si y sólo si el primer índice ganador justo antes del paso queda estrictamente a la izquierda del sitio de la unidad, por la integralidad.

El resultado es que $R_{\gamma,l}(t)$ decrece en $t$ y
$$
 \boxed{\begin{aligned}
      R_{\gamma,l}(0)&=\epsilon-\mathbb E_{\nu,a}P,\\
      R_{\gamma,l}(\infty)
       &=\begin{cases}
         [F_\gamma(s)-F_\gamma(l)]/(\beta-\gamma),
                                             &\gamma<c_l,\\
         M_\gamma(\infty),                    &\gamma\ge c_l ,
           \end{cases}\\
      M_\gamma(\infty)&=\begin{cases}
         [F_\gamma(s)-F_\gamma(r_\gamma)]/(\beta-\gamma),
                                             &\gamma<c_s,\\
         0,                                  &\gamma\ge c_s .
           \end{cases}
 \end{aligned}}
 \tag{RepartoFrontera}
$$
Las fórmulas son independientes del acoplamiento ordenado inicial. En particular si $\gamma<c_l$ queda en el límite una parte positiva de la masa a cada lado. La parte complementaria vale exactamente $[F_\gamma(l)-F_\gamma(r_\gamma)]/(\beta-\gamma)$.

### 9.1. Un potencial en los gradientes del semieje

Para cada perfil directo definimos, integrando sólo la máscara,
$$
 V_l(g)=\mathbb E_a Y_0,\qquad p_l(g)=\mathbb P_a(S\ge0),\qquad
 B_l(g)=\mathbb E_a P,\qquad C_l^\gamma=p_l+\gamma B_l .
$$
Escribimos $g$ también como argumento de funciones de los gradientes, independientes de su ancla. Tanto $p_l$ como $B_l$ aumentan en los gradientes directos. Se tiene $0\le B_l(g)\le |\eta_1|+\mathbb E_a|a_1-a_0|$ por el competidor $j=1$. Al aumentar $l$, $p_l$ y $B_l$ disminuyen. Para verlo acoplamos ordenadamente los gradientes de las máscaras por [A]. La diferencia entre las dos alturas reflejadas es no decreciente en el índice. Lo mismo ocurre para las diferencias de las $b_j$, pues cada una queda entre las diferencias de las alturas en $j$ y en $j+1$.

Con $\partial_i$ la diferencia por una marca de fila $i\ge1$ y $\mathcal B^\gamma$ el generador del semieje, valen
$$
 \boxed{\begin{aligned}
   \sum_{i\ge1}\partial_i V_l&=v(l)-p_l,\qquad \partial_i V_l\ge0,\\
   (U-I)V_l&=\eta_1-l-B_l,\\
   \mathcal B^\gamma V_l&=F_\gamma(l)+\gamma\eta_1-C_l^\gamma .
 \end{aligned}}
 \tag{PotencialFrontera}
$$
La primera línea se obtiene manteniendo el perfil fijo y compensando $Y_0$ en los relojes reflejados. Las marcas interiores producen el mismo incremento del máximo que las directas, mientras que en cero el cambio de $Y_0$ es $\mathbf1_{\{S\ge0\}}-k_0^a$. La segunda línea se ve trasladando la máscara al tomar el sufijo como en §55.2 de la referencia, ahora a perfil directo fijo.

Para precisar la justificación, basta que $g_j/j\to-s$ y que los gradientes sean enteros. Esto vale a tiempo cero por (PerfilesContacto) y Borel–Cantelli, también para el sufijo. A tiempo fijo en una evolución de horizonte acotado sigue valiendo y hay control de momentos del máximo. En detalle anclamos inicialmente en cero. En cualquier horizonte fijo $T$ el aumento en la fila física $j$ es no negativo y se acota por el máximo de
$$
          |g_i(0)-g_j(0)|+\mathcal N_{[i,j]}(T),
                          \qquad 0\le i\le j,
$$
restringido a orígenes con acceso a $j$ antes de $T$, con $\mathcal N$ el número de marcas físicas en el intervalo. Al fijar $j-i=d$, el acceso tiene probabilidad $\le e^T2^{-d}$ por la cadena más rápida de avances en los relojes completos. El término mayorado tiene norma $2q$ a lo sumo $C_{T,q}(1+d)$ por los momentos de cada gradiente inicial. Cauchy–Schwarz y suma en $d$ dan momentos uniformes en $j$ de cada orden fijo para el aumento. Esto sigue siendo válido dado el reloj de olvidos usando los mismos mayorantes. Al trasladar por $N_t$ se usan además los momentos de $N_T$ y (PerfilesContacto). Así para $0\le t\le T$ los perfiles móviles admiten la cota de (PerfilesContacto) con constante según $T$, tomando cualquier potencia previa disponible. Por ejemplo para el máximo de los aumentos hasta $j$ se suman sus momentos de orden mayor que $q$ y que $1/\alpha$ con $\alpha$ el exponente de esa cota.

Para compensar en los relojes reflejados, truncamos el máximo en $n$, incluyendo $a_{n+1}$ en $b_n$. La marca adicional en $n+1$ tiene contribución que tiende a cero por el mismo argumento de §55.2. Para cada $g$ de pendiente asintótica $s$ basta la cota de momentos en la máscara y el margen lineal $(s-l)j+o(j)$ para $j$ grande. El incremento interior truncado en $i$ es a lo sumo $k_i$ directo y sólo interviene si
$$
             \max(g_i,g_{i-1})+1+b_i\ge g_0+a_0 .
$$
La probabilidad de ese evento decae más rápido que toda potencia negativa de $i$ por la misma comparación. Para $g$ fijo basta también $k_i=O_g(1+i)$. Al integrar en cualquiera de los perfiles del párrafo anterior se tiene decaimiento a todo orden uniforme en $[0,T]$, y todos los momentos locales acotados. De ahí las convergencias de las sumas de incrementos incluso en segunda norma. Los máximos truncados anclados y sus valores tras el olvido convergen igualmente en segunda norma, por suma de los momentos de las partes positivas en la cola. Esto permite compensar (PotencialFrontera) también al evolucionar el semieje sobre horizontes finitos, sin suponer que $V_l$ sea cilíndrica.

### 9.2. Reparto y cambio de tasa

Restando las anclas se obtiene
$$
     R_{\gamma,l}(t)=M_\gamma(t)+mQ_t^\gamma V_l .
$$
Esto da el valor inicial de (RepartoFrontera). Al compensar en tiempo y usar §4.1 para la masa total, los términos de $\eta_1$ se cancelan y queda
$$
          R_{\gamma,l}(t)
             =R_{\gamma,l}(0)-\int_0^t m Q_w^\gamma C_l^\gamma\,dw .
 \tag{CostoMascara}
$$
El integrando es no negativo por el orden. En particular $0\le R_{\gamma,l}(t)\le\epsilon$. También $R_{\gamma,l}(t)$ es no creciente en $l$, por el orden de las diferencias de las máscaras y la interpretación unidad por unidad.

Hay asimismo monotonía descendente en $\gamma$ a tiempo fijo. Usamos la comparación física de §6.1 para $\gamma_1<\gamma_2$ con la misma máscara sobre filas físicas, válida por traslación e independencia. Intercalamos las unidades de izquierda a derecha con las etiquetas de §6.1. Si una unidad contribuye con $\gamma_2$, existe un ganador $j$ anterior a ella en el perfil previo a intercalarla. La unidad está en $i_2>j$ y con la tasa menor está en $i_1\ge i_2$. Para comparar $j$ con cada $k\ge i_1$, la diferencia de alturas del perfil inferior en $j$ menos la de $k$ es mayor o igual con la tasa menor por el orden de los gradientes en el dominio común. Ninguna etiqueta ya intercalada modifica la altura en $k$, pues están a lo sumo en $i_2$ o $i_1$ respectivamente. Cada etiqueta anterior que ha subido la de $j$ en el segundo sistema también la ha subido en el primero, por el orden de las posiciones de §6.1. Luego en el primer sistema algún ganador es estrictamente anterior a $i_1$ y la unidad también contribuye.

Por (DuhamelFrontera), (CostoMascara) y (ContactoPared),
$$
      \nu Q_t^\gamma C_l^\gamma
               = F_\gamma(l)-F_\gamma(s)
                          +(\beta-\gamma)R_{\gamma,l}(t).
 \tag{ContactoMovil}
$$
En (DuhamelFrontera) se puede recortar $C_l^\gamma$ desde arriba y quitar el recorte por convergencia monótona en las diferencias de los dos procesos acoplados.

Pongamos $q=\min(s,r_\gamma)$. En prefijos finitos se tiene
$$
                   \nu Q_t^\gamma \longrightarrow \nu_q^\gamma .
$$
Si $\gamma\le\beta$ se intercala entre $\nu_s^\gamma$ y $\mu_s Q_t^\gamma$ por el orden en §55.1 de la referencia y la invariancia, aplicando §2. En efecto la construcción hacia atrás en filas físicas deja más marcas disponibles para la tasa de olvido mayor, que da una ley mayor en orden estocástico. Si $\gamma>\beta$, en el caso $c_s<\beta$ basta §8.1. En el caso $s=r$ y $\gamma>\beta$ se puede en cambio minorar la entrada $\nu$ por $\nu_{s'}^\beta$ para $s'<s$. Por §8.1 el límite de ese minorante es $\nu_{s'}^\gamma$, y por arriba se tiene el límite $\nu_s^\gamma$ de la evolución desde $\mu_s$. Cuando $s'\uparrow s$ la ley inferior tiende a la superior en todo prefijo por (LipschitzDeficit) de la referencia, pues la diferencia de medias en cada sitio es a lo sumo $s-s'$ y las leyes están ordenadas. 

La misma comparación da momentos locales uniformes en el horizonte, usando por abajo la ley de una pendiente $s'$ menor que $\min(q,s)$ con tasa $\min(\beta,\gamma)$. Si $q>l$ puede tomarse $s'>l$. Para la cota uniforme de la cola del máximo usamos esa ley inferior con la máscara independiente, pues los competidores en la cola sólo mejoran si disminuyen los gradientes directos manteniendo $g_0$ fijo. Así (PerfilesContacto) permite quitar el truncamiento espacial de $C_l^\gamma$ uniformemente en el tiempo. Obtenemos en este caso el límite de $\nu Q_t^\gamma C_l^\gamma$ por (ContactoPared) con entrada $q$. Si $q\le l$ basta mayorar $C_l^\gamma$ por $C_{l'}^\gamma$ con $l'<q$ y dejar que $l'$ tienda a $q$. En resumen,
$$
       \lim_{t\to\infty}\nu Q_t^\gamma C_l^\gamma
                =F_\gamma(\min(l,q))-F_\gamma(q).
$$
La convergencia de la primera media de gradiente identifica $M_\gamma(\infty)$ por (DerivaFrontera) con $r$ sustituido por $s$ y $e_1=v(s)/\beta$. Equivalentemente basta usar §4 a tasa crítica, §8.1 si ambas tasas son mayores que $c_s$ y la fórmula de deriva para las tasas restantes distintas. Para $\gamma=\beta$ se usa también $R_{\gamma,l}(t)\le M_\gamma(t)$. Esto termina la prueba de (RepartoFrontera).


### 9.3. Una segunda ley de duración y su transformada

Existe una probabilidad sobre $(T_*,J_*)\in[0,\infty)\times\mathbb Z_{\ge0}$ tal que, para $t\ge0$,
$$
       \epsilon\, \mathbb P(T_*>t)=R_{\beta,l}(t)
$$
y
$$
  \boxed{\displaystyle
  \mathbb E\left[(\gamma/\beta)^{J_*}
                       e^{-(\gamma-\beta)T_*}\right]=
   \begin{cases}
     \dfrac{F_\beta(l)-F_\beta(s)}{\epsilon(\beta-\gamma)},
                                     &\gamma<c_l,\\[2mm]
     1-M_\gamma(\infty)/\epsilon,    &\gamma\ge c_l .
   \end{cases}}
 \tag{InclinacionMascara}
$$
Esta ley usa la contribución del contacto y depende de $l$. Es distinta del sesgo por una unidad inicial en §4.3.

En efecto en el experimento con tasa $\beta$ denotemos por $\delta_t H$ la diferencia entre los valores de un observable $H$ en los perfiles superior e inferior a tiempo $t$. Definimos la medida por su acción sobre pruebas $\psi\ge0$,
$$
 \epsilon\,\mathbb E\psi(T_*,J_*)=
    \nu B_l\,\psi(0,0)+
    \int_0^\infty
      \mathbb E_\beta\!\left[
       (\delta_t p_l)\psi(t,N_t)
       +\beta(\delta_t B_l)\psi(t,N_t+1)\right]dt ,
$$
con $N_t$ el número de olvidos. La positividad es por orden, y la normalización y la cola se siguen de (CostoMascara) y (RepartoFrontera). Para la prueba exponencial, el cambio de intensidad en el reloj de olvidos hasta cada $t$ determinista da $\nu B_l+\int_0^\infty m Q_t^\gamma C_l^\gamma\,dt$. El $+1$ en la segunda cuenta cambia el factor $\beta$ por $\gamma$. Por (CostoMascara) la expresión es $\epsilon-R_{\gamma,l}(\infty)$, como se requería.

## 10. Dos pendientes en el potencial y la energía de los cambios interiores

**Criterio bajo (CU).** Tomamos la frontera crítica, $s=r$ y $\beta=c_s$. Para $\epsilon>0$ pequeña escribimos $l=s-2\epsilon$, $l'=s-\epsilon$ y usamos la ley ordinaria $\nu=\nu_s^\beta$. Ponemos
$$
 \begin{gathered}
  Z=V_{l'}-V_l,\quad D=C_l^\beta-C_{l'}^\beta,
  \quad B=B_l-B_{l'},\quad d=F_\beta(l)-F_\beta(l'),\\
  \mathcal E_\epsilon=\mathbb E_\nu
               \sum_{i\ge1}(\partial_i V_{l'}-\partial_i V_l)^2 .
 \end{gathered}
$$
En estas expresiones las máscaras **ya se promediaron** a perfil directo fijo. En particular para expresar $\mathbb E_\nu Z D$ como una sola esperanza se usarían máscaras independientes entre ambos factores. Por orden de las máscaras acopladas en pendientes, $Z,D,B\ge0$. Para $Z$ se usa que cada $b_i-a_0$ aumenta al subir la pendiente y, para $D,B$, la comparación de §9.1.

Entonces
$$
 \boxed{\displaystyle
 d\,\mathbb E_\nu Z
   = \mathbb E_\nu Z D+\tfrac12\mathcal E_\epsilon
              +\tfrac{\beta}{2}\mathbb E_\nu(B-\epsilon)^2 .}
 \tag{EnergiaMascara}
$$
En efecto, (PotencialFrontera) da
$$
      \mathcal B^\beta Z=D-d,\qquad (U-I)Z=B-\epsilon.
$$
Se compensa $Z^2$ por estacionariedad. Se puede proceder con las dos máscaras truncadas en $n$, cuyas medias se evalúan en el mismo perfil, y pasar al límite en la identidad cuadrática por las convergencias de §9.1. Se obtiene (EnergiaMascara).

Para cualquier $2<p\le3$ resulta la equivalencia localmente uniforme
$$
 \boxed{\displaystyle
    \Delta_a(s)\le C_K a^p
         \quad\Longleftrightarrow\quad
    \begin{cases}
       \mathcal E_\epsilon\le C'_K\epsilon^{\,2-2/(p-1)},\\
       \mathbb E_\nu ZD\le C'_K\epsilon^{\,2-2/(p-1)} .
    \end{cases}}
 \tag{DosCostosMascara}
$$
En efecto $d\asymp_K\epsilon^2$ por (CU) y $\mathbb E_\nu D=d$. Como $0\le\beta B\le D$ y $\nu B^3$ está uniformemente acotado por §9.1 y los momentos locales, Cauchy–Schwarz da $\nu B^2=O_K(\epsilon)$. El último sumando de (EnergiaMascara) tiene por tanto la cota necesaria incluso a $p=3$. Bajo la potencia indicada, (AlturaContacto) de [objetivo.md](objetivo.md) §55.3 da $\mathbb E_\nu Z\le C_K\epsilon^{-2/(p-1)}$, lo que prueba las dos cotas. A la inversa esas cotas y (EnergiaMascara) dan la de $\mathbb E_\nu Z$ y basta telescopar desde $\epsilon$ hasta una separación fija por duplicaciones sucesivas. El costo de la última separación es acotado por (PerfilesContacto) con la potencia previa, y la suma geométrica da (AlturaContacto).

En el extremo, la parte de energía que queda por controlar es exclusivamente la diferencia de los incrementos **interiores**. Se tiene la normalización puntual con signo
$$
      \sum_{i\ge1}\partial_i Z=v(l')-v(l)+p_l-p_{l'}\ge0,
      \qquad
      \mathbb E_\nu\sum_{i\ge1}\partial_i Z=O_K(\epsilon),
$$
por (PotencialFrontera) y (ContactoPared). La presentación como diferencia de incrementos no garantiza que cada uno tenga el signo de la suma. Tampoco la media de $D$ basta para sustituir $\mathbb E_\nu ZD$ por un producto de medias. Faltan ambas estimaciones uniformes.



## 11. Una caída por olvido y el siguiente máximo

**Resultado bajo (CU).** Conservamos $s=r$, $\beta=c_s$, $l=s-\epsilon$, $\nu=\nu_s^\beta$ y $m=\nu(U-I)$. Seguimos [objetivo.md](objetivo.md) §§57–58, con el perfil de semieje en el pasado y la máscara ordinaria reflejada construida en el futuro mediante los mismos relojes físicos. El olvido es independiente. A tiempo ordinario $u$ el máximo es
$$
 M(u)=\max_{i\ge N_u}\big(g_i(u)+b_i(u)\big).
$$
Es constante en las marcas interiores por trasposición y sólo puede bajar en una marca de la fila de la pared o en un olvido. A tiempo cero sea $J$ el último maximizador, $\mathcal T$ el tiempo hasta la siguiente caída positiva y $x_J$ la trayectoria de (DesempateMascara). El perfil $g$ en las fórmulas sin tiempo es el inicial. Para $T\ge0$ escribimos
$$
          q_T(g)=\mathbb P_g(\mathcal T>T)
$$
integrando todos los relojes futuros, incluida la máscara. Sea $H_T$ el mínimo de la lista formada por los valores
$$
    x_J(u)-N_u,\quad 0\le u\le T,\qquad
    x_J(u-)-N_{u-}-1
       \quad\text{si en }0<u\le T\text{ suena la fila }x_J(u-) .
$$
Hay casi seguramente un número finito de valores por (PrimerCortePared) y su construcción. En particular $\mathcal T>T$ equivale a $H_T\ge0$. El $-1$ adicional recoge la causa de caída distinta del olvido.

Sea $\lambda_{\rm o}=\beta\,\mathbb P(S>0)$ la intensidad por eventos de las caídas por olvido. Denotemos por $G$ la distancia temporal desde una caída a la caída positiva siguiente, de cualquier tipo. En Palm por caídas por olvido se tiene
$$
 \boxed{\displaystyle
  \lambda_{\rm o}\mathbb P^*_{\rm o}(G>T)
        =\beta\big(\mathbb P(H_T=0)+m q_T\big),\qquad
        0\le -m q_T\le R_{\beta,l}(0)-R_{\beta,l}(T) .}
 \tag{PalmFrontera}
$$
Como en el resto de la sección, cada producto de una intensidad por una probabilidad de Palm representa la medida de tasa correspondiente, con valor cero si la intensidad es nula. Los $R$ se refieren a los marcadores de §9, con la misma ley inicial sin ningún sesgo por masa.

**Prueba.** Insertamos un olvido a tiempo cero. Antes del olvido el candidato en cero es el único ganador si y sólo si $S>0$, equivalente a $J=0$. Ése es el evento de caída. Después se usan desde el comienzo la pared $N+1$ y las mismas alturas iniciales en $j\ge1$. El nuevo ganador es el último maximizador de $g_j+b_j$ en ese sufijo. Si $J>0$, sigue siendo $J$, y se sobrevive hasta $T$ exactamente si $H_T\ge1$. Recíprocamente $H_T\ge1$ implica $J>0$ por la restricción en el instante cero. Por Mecke y traslación, la probabilidad de sobrevivir tras la inserción sin pedir que ésta produzca caída es $\nu U q_T$. Resulta
$$
       \lambda_{\rm o}\mathbb P^*_{\rm o}(G>T)
             =\beta(\nu Uq_T-\mathbb P(H_T\ge1)).
$$
Usando $\nu q_T=\mathbb P(H_T\ge0)$ se obtiene la identidad.

Para el signo y la cota comparamos de otro modo, desde las leyes ordenadas $\nu,\nu U$ con **la misma** pared $N$ y los mismos relojes, anclando como en §9. El sistema superior pierde en cada época al menos la masa que pierde el inferior. En efecto al olvidar el sobrepaso $P$ es mayor o igual por orden de los gradientes directos, y en las marcas de la pared ocurre lo mismo con la indicadora de contacto evaluada tras retirar la marca en la máscara. Si el inferior sobrevive y el superior cae se acumula por tanto una pérdida adicional de al menos uno en el superior. El caso inverso es imposible. Las esperanzas de la diferencia de máximos son $R_{\beta,l}(0)$ y $R_{\beta,l}(T)$ al inicio y al final, pues en ambos cortes la máscara es independiente del directo y las diferencias de altura siguen siendo las colas de masa. Esto da la segunda parte de (PalmFrontera).

Para las caídas por marca física en la pared, la inserción en tiempo cero no altera el directo futuro ni la máscara posterior. Se produce caída si y sólo si $S\ge0$ en los datos posteriores. Sumando las dos medidas de tasa se obtiene
$$
    \lambda_{\rm caida}\mathbb P^*_{\rm caida}(G>T)
         =\mathbb P(S\ge0,\ H_T\ge0)
                        +\beta\big(\mathbb P(H_T=0)+m q_T\big).
 \tag{ProximaFrontera}
$$
En el primer término se incluyen los empates incluso cuando el último maximizador está lejos del borde. No se usó independencia entre el contacto y la duración posterior.



## 12. Una familia estacionaria de paredes paralelas

**Resultado bajo (CU).** La comparación al insertar olvidos da un sistema conservativo de masas enteras no negativas, estacionario tanto en el tiempo como en la etiqueta espacial de la pared. Conservamos $s=r$, $\beta=c_s$, $l=s-\epsilon$, $\nu=\nu_s^\beta$. El proceso de olvidos bilateral $N$ tiene tasa $\beta$ y $N_0=0$. La pared de etiqueta $i$ ocupa la fila física $N_u+i$ a tiempo $u$. Las paredes usan los mismos olvidos y los mismos relojes de filas físicas.

Denotamos por $g^{(i)}$ las alturas directas con supresión a la izquierda de la pared $i$ y en la propia pared. Indicamos las propiedades de su construcción en §12.1. En cada corte temporal fijo tienen gradientes de ley $\nu$ en coordenadas de su propia pared. En los dominios comunes, al aumentar $i$ disminuyen tanto las alturas como los gradientes directos. Con la máscara de §11 ponemos
$$
 \begin{aligned}
 G_i(u)&=g^{(i)}_{N_u+i}(u),\\
 \mathcal M_i(u)&=\max_{j\ge N_u+i}
                  \{g^{(i)}_j(u)+b_j(u)\},\\
 B_i(u)&=\mathcal M_i(u)-\mathcal M_{i+1}(u).
 \end{aligned}
$$
En esta sección $B_i$ lleva índice entero y designa una diferencia de máximos. Las alturas absolutas se entienden salvo una única constante común para el directo y una para la máscara. En particular,
$$
   \boxed{\displaystyle
        B_i\in\mathbb Z_{\ge0},\qquad
        \mathbb E(G_i-G_{i+1})=s,\qquad \mathbb E B_i=\epsilon .}
 \tag{Paralelas}
$$

### 12.1. Acoplamiento por restricción desde el pasado

Comenzamos con la pared cero y su evolución directa de gradientes en equilibrio $\nu$, bilateral en tiempo. Se puede construir primero en coordenadas móviles mediante las leyes compatibles obtenidas iniciando con $\nu$ en tiempos enteros cada vez más antiguos. Se incluyen todos los relojes físicos, también los de filas suprimidas. Al trasladar a filas físicas fijando $N_0=0$ hay que tener cuidado con los tiempos negativos. En cada corte determinista, en las coordenadas trasladadas por la posición actual de la pared cero, el pasado directo es independiente de los incrementos posteriores de los olvidos y de los relojes físicos posteriores expresados en esas coordenadas. En efecto, dado todo $N$, pasar de los relojes móviles a los físicos en cada intervalo entre olvidos es una permutación de relojes independientes de igual tasa y se usan incrementos disjuntos por intervalos. En un corte basta centrar en la posición actual, de modo que el cambio de coordenadas en el pasado sólo usa incrementos pasados. Fijamos una única ancla para las alturas directas y las prolongamos a todo tiempo por la regla de §1. Al usar la independencia mencionada se toman diferencias de alturas que no consultan el ancla futura.

Fijemos $k\ge1$. En un corte inicial comenzamos la pared $k$ por restricción de $g^{(0)}$ al dominio desde esa pared, sin mover verticalmente los valores. Su ley inicial de gradientes es $\nu U^k$. El orden de alturas y gradientes en el dominio común se conserva. En efecto, en la frontera adelantada se suprime además una marca que podría elevar la altura de la frontera y aumentar el gradiente que llega al sitio siguiente. En los sitios interiores funcionan las reglas monótonas habituales y al olvidar se restringe al nuevo dominio. Por ello al alejar el corte inicial hacia el pasado ambas cantidades, alturas y gradientes del perfil restringido en el corte final, sólo pueden disminuir.

Para controlar el límite consideramos $m_k=\nu(U^k-I)$ y
$$
        A_k=\sum_{i=1}^k e_i(s),\qquad
        M_{[k]}(t)=\sum_{j\ge1} m_k Q_t^\beta\eta_j .
$$
Por orden del sufijo y telescopado, $M_{[k]}(0)=A_k$. En un acoplamiento ordenado las discrepancias son finitas casi seguramente y
$$
      M_{[k]}(t)=A_k-\beta\int_0^t m_kQ_w^\beta\eta_1\,dw .
$$
Además $M_{[k]}(t)\to0$. En efecto $\nu U^k Q_t^\beta$ decrece en orden estocástico porque el sufijo del proceso estacionario recibe las entradas del sitio inmediatamente a su izquierda, que no recibe el proceso desde el sufijo. Esto da $\nu U^k Q_t^\beta\le_{\rm est}\nu U^k$, y se itera por semigrupo. Entre $\nu$ y $\mu_s Q_t^\beta$ el límite de cada media es la correspondiente en $\nu$. Se concluye por convergencia dominada en la suma.

En una construcción de duración $t$ sea $G_k^{[t]}$ el valor de la pared adelantada al final, y $G_0$ el de la pared original. Al inicio la diferencia de alturas entre las dos paredes tiene media $ks-A_k$ en el sentido pared cero menos pared $k$. Al evolucionar sólo se cambian las alturas de las paredes en los olvidos, cada una por menos su primer gradiente. Por compensación
$$
           \mathbb E(G_0-G_k^{[t]})=ks-M_{[k]}(t).
 \tag{AnclaParalela}
$$
En particular la pérdida media en la fila de la pared $k$ frente al valor del perfil de la pared cero en **esa misma fila** al final es $A_k-M_{[k]}(t)$. Las pérdidas en las filas siguientes son menores por el orden de gradientes. Por convergencia monótona las pérdidas límite son finitas casi seguramente en todo sitio y convergen en primera media.

El perfil $g^{(k)}$ resultante tiene gradientes de ley $\nu$ en su coordenada móvil, por la convergencia en los prefijos ya demostrada. Se construye simultáneamente en los tiempos enteros y se usa la evolución entre ellos. Las construcciones coinciden porque para calcular cualquier prefijo al final de un intervalo fijo bastan casi seguramente finitas coordenadas al inicio. La misma observación prueba que la construcción coincide con el límite desde cualquier sucesión determinista de cortes que tienda a $-\infty$. Se obtiene así la estacionariedad temporal de las diferencias en las coordenadas móviles.

Hay consistencia al restringir de nuevo. Para $0\le i<k$ el límite de la pared $k$ iniciado en el pasado desde $g^{(i)}$ es menor o igual al iniciado desde $g^{(0)}$ por el orden. Al repetir (AnclaParalela) desde $i$, su diferencia media de altura con $G_i$ es $(k-i)s$. El ya construido cumple la misma igualdad por diferencia de las medias frente a $G_0$. Luego coinciden casi seguramente en el sitio del borde. Coinciden en las filas siguientes por el orden de los gradientes y el de alturas. En efecto la diferencia de alturas, no negativa, es no creciente al avanzar por el dominio común.

Así la familia desde cualquier etiqueta $i\ge0$, usando las filas relativas a esa etiqueta, tiene la misma ley de diferencias que la familia iniciada en cero. Se usa que el proceso bilateral de gradientes de $g^{(i)}$ y sus relojes tiene la misma ley que el de $g^{(0)}$. Esto resulta de la marginal $\nu$ en cada corte y la independencia de sus relojes posteriores. El procedimiento de restricciones sucesivas no necesita los relojes anteriores de filas exteriores al dominio inicial de esa familia. Se puede entonces extender en ley a etiquetas $i\in\mathbb Z$ por consistencia, incluyendo los relojes y la posición relativa de las paredes. En cada corte la familia de perfiles directos en diferencias es independiente de la máscara en diferencias, que se construye con los relojes futuros.

Finalmente $\mathcal M_i\ge\mathcal M_{i+1}$ por orden y restricción. Las variables $\mathcal M_i-G_i-a_{N_u+i}$ tienen la misma ley integrable por §55.1 de la referencia. Al restar dos consecutivas se obtiene $\mathbb E B_i=s-l$ por (AnclaParalela) y la pendiente de la máscara. Esto demuestra (Paralelas).

Denotemos por $J_i$ la posición del último maximizador de $\mathcal M_i$ **relativa a la pared cero**. Así $J_i\ge i$. Se tiene $J_i\le J_{i+1}$ porque en las filas comunes el puntaje de la pared $i$ supera al de la pared $i+1$ en una cantidad no creciente en la fila. A tiempo cero, para $j\ge i+1$,
$$
        D_i(j)=g^{(i)}_j-g^{(i+1)}_j
              \quad\text{cumple}\quad
        \mathbb E D_i(j)=e_{j-i}(s).
$$
Para $j=i+1$ esto sigue de (AnclaParalela) y la media del primer gradiente. Al adelantar $j$ se telescopan las medias de los gradientes en cada perfil. En particular $D_i(j)\downarrow0$ casi seguramente. Así las diferencias de gradientes en el dominio común constituyen precisamente un acoplamiento de los marcadores de §4 con leyes $\nu U$ y $\nu$. Desde la fila $j$ las unidades estrictamente posteriores suman $D_i(j)$.


### 12.2. La masa en cada etiqueta y los dos mecanismos de transporte

Para la pared $i$ denotemos por $S_i$ el puntaje en su borde menos el máximo sobre los sitios estrictamente posteriores, $P_i=S_i^+$. Se evalúan en su propio perfil y en la máscara común. Se tiene la descomposición a tiempo fijo
$$
 \boxed{\displaystyle
 B_i=P_i+
   \left(\max_{j\ge N_u+i+1}\{g^{(i)}_j+b_j\}
                                  -\mathcal M_{i+1}\right).}
 \tag{MarcadoresParalelos}
$$
Los dos términos son no negativos. El segundo es el número de unidades de los marcadores del dominio común que contribuyen al máximo, como en §9. Su media es $R_{\beta,l}(0)=\epsilon-\mathbb E P_i$, puesto que el acoplamiento construido en §12.1 tiene las leyes necesarias y está anclado por la cola de diferencias. En particular en tiempo cero, para $n\ge k\ge1$,
$$
   \mathbb E\left[\mathbf1_{\{J_0\ge n\}}
                      \sum_{i=0}^{k-1} B_i\right]
       \le\sum_{i=0}^{k-1}e_{n-i}(s).
 \tag{GanadorParalelo}
$$
En efecto en ese evento $J_i\ge n$ para cada $i<k$. Al usar en la pared $i+1$ el ganador de la pared $i$ obtenemos $B_i\le D_i(J_i)\le D_i(n)$.

El proceso $(B_i)_{i\in\mathbb Z}$ conserva masa mediante transferencias entre etiquetas consecutivas. Las reglas son las siguientes.

- Si suena una marca física en $N_u+i$, sólo $\mathcal M_i$ puede bajar. Su caída es $A_i=\mathbf1_{\{S_i\ge0\}}$ evaluada con la máscara posterior. Se transfieren $A_i$ unidades de $B_i$ a $B_{i-1}$.
- Si suena un olvido, para **cada** $i$ baja $\mathcal M_i$ en $P_i$ evaluado en los datos anteriores. Se transfieren simultáneamente $P_i$ unidades de $B_i$ a $B_{i-1}$, es decir $B_i$ pasa a $B_i-P_i+P_{i+1}$.

En efecto una marca de la fila $N_u+i$ es interior para todas las etiquetas menores y está fuera del dominio de todas las mayores. La trasposición conserva el máximo en los dos casos. Para la propia pared y para los olvidos se aplican las reglas de §57.1 de la referencia. Se tiene $A_i\le B_i$ justo antes de la marca por la no negatividad posterior. Para los olvidos vale incluso $P_i\le B_i$ antes del salto por (MarcadoresParalelos). Cada regla es local en las etiquetas que intervienen en el balance y en un intervalo acotado hay casi seguramente un número finito de transferencias por arista. No se afirma que las tasas condicionales dadas sólo las masas definan una evolución de Markov.

Por inserción de Poisson, la corriente media de unidades desde una etiqueta a la anterior es
$$
            f_l=\mathbb P(S\ge0)+\beta\mathbb E P
                            =F_\beta(l)-F_\beta(s).
$$
Para la marca física se calcula en los datos posteriores de la máscara, sin condicionar en el estado de las masas justo antes. La intensidad por eventos en esa arista es $\mathbb P(S\ge0)+\beta\mathbb P(S>0)$.

Se pueden ordenar las unidades en cada etiqueta y mover hacia la izquierda las primeras de la fila, poniéndolas detrás de las que ya permanecen en el destino. La regla se interpreta en paralelo al olvidar. No hay trayectorias que crucen infinitas etiquetas en tiempo finito en ninguno de los dos sentidos temporales. En un intervalo acotado hay finitos olvidos, y entre ellos la cadena que atraviesa tantas etiquetas como es posible desde un sitio fijo está acotada por la cadena de los sucesivos primeros relojes físicos en cada fila, también en tiempo inverso. Basta tomar los tramos con un olvido o un extremo racional como inicio y la unión numerable de filas, condicionando en los olvidos. Por tanto, bajo el sesgo de una unidad de $B_0$ a tiempo cero, el desplazamiento medio hacia la izquierda hasta tiempo $T$ vale
$$
              \mathbb E^*_{B_0}\big[\#\text{saltos en }(0,T]\big]
                         =T\, f_l/\epsilon .
 \tag{VelocidadParalela}
$$
Para verlo se envía una unidad contable desde cada etiqueta inicial a la etiqueta de partida de cada salto que hacen sus unidades en el intervalo. Por traslación espacial y Tonelli, la media de lo enviado desde cero es la media recibida en cero, $T f_l$. Se divide por $\mathbb E B_0=\epsilon$. En particular la velocidad media por unidad está entre dos múltiplos positivos de $\epsilon$.

Para varias pendientes $l<s$ se pueden construir las máscaras en los mismos relojes con el orden de [A]. Entonces $B_i$ es no creciente en $l$, porque se compara un máximo sobre la lista de la pared $i+1$ con el de esa lista elevada en cantidades no crecientes en el índice y con un competidor adicional a la izquierda. En detalle el ganador de la lista elevada en la pendiente mayor queda a la izquierda o en el mismo sitio que el de la lista original en esa misma pendiente. Para comparar los aumentos de máximos entre pendientes también se puede interpolar el cambio de puntajes. En cada tramo de derivabilidad la derivada de la lista elevada es menor o igual a la de la otra por el orden de ganadores y las diferencias no decrecientes de las máscaras. Bastan listas finitas pues a ambas pendientes los puntajes tienden a $-\infty$, uniformemente en la interpolación por convexidad entre extremos. Los tamaños de los dos tipos de transferencia también son no crecientes en $l$ por el orden de los contactos. Por consiguiente las diferencias entre dos campos acoplados son igualmente un sistema conservativo no negativo.


### 12.3. Margen mínimo de la trayectoria antes de una caída

Desde el corte cero, además de las paredes estacionarias iniciamos la pared $k\ge1$ por simple restricción del perfil de la pared cero, sin el pasado anterior. Denotemos por $\widetilde{\mathcal M}_k(T)$ su máximo a tiempo $T$. Con la misma máscara y los mismos relojes físicos se cumple
$$
       \mathcal M_k(T)\le\widetilde{\mathcal M}_k(T)
                                     \le\mathcal M_0(T).
$$
Además
$$
 \boxed{\begin{aligned}
  \mathbb E[\mathcal M_0(T)-\widetilde{\mathcal M}_k(T)]
      &=k\epsilon-R_{[k],l}(T),\\
  \mathbb P(0\le H_T<k)&\le k\epsilon-R_{[k],l}(T)
                                      \le k\epsilon .
 \end{aligned}}
 \tag{MargenParalelo}
$$
Aquí $R_{[k],l}(T)$ es el número medio de unidades que contribuyen al máximo en §9 cuando se usa $m_k=\nu(U^k-I)$ en vez de $m$. Es no negativo y a lo sumo $M_{[k]}(T)$. Para la primera igualdad se puede comparar la pared adelantada de inicio restringido con la pared adelantada estacionaria. En su dominio común al tiempo cero el primer perfil es mayor, con diferencia de alturas decreciente en la fila que se anula en la cola. En efecto se suman las diferencias $D_i(j)$ de §12.1 para $i=0,\ldots,k-1$. Los gradientes tienen leyes $\nu U^k,\nu$. Por tanto, al evolucionar ambos con los mismos relojes, la media de la diferencia de sus máximos a tiempo $T$ es $R_{[k],l}(T)$. Se usa (Paralelas) para la comparación entre las paredes estacionarias. Se obtiene también directamente por (AnclaParalela) y la fórmula de §9.2 con $m_k$.

Para la segunda línea, en $\{H_T\ge0\}$ sigue vigente el máximo inicial de la primera pared. Si al restringir a la pared $k$ ya se pierde ese máximo en el instante inicial, se mantiene la pérdida por (RegistroPared). En caso contrario el último ganador $J$ sigue disponible. La prueba de (PrimerCortePared) da que el máximo restringido conserva ese nivel hasta $T$ si y sólo si $H_T\ge k$. En efecto basta cambiar $N$ por $N+k$ sin cambiar la trayectoria de la máscara desde $J$. Esta aplicación de la prueba usa sólo la trasposición en el intervalo finito. El perfil restringido tiene las cotas de cola necesarias por la comparación con los dos perfiles estacionarios y el margen de pendientes. Por integralidad, sobre $\{0\le H_T<k\}$ la diferencia de la primera línea es al menos uno y fuera de ese evento es no negativa. Esto prueba (MargenParalelo).

**Alcance.** El margen mínimo tiene un control unilateral uniforme en $T$ para $k$ pequeño frente a $\epsilon^{-1}$. La condición de §58.4 para la ley de Palm de una caída requiere además la escala temporal $\epsilon^{-3}$ en el extremo. En (PalmFrontera) la cota sobre $\mathbb P(H_T=0)$ por sí misma no mide la cancelación con $m q_T$. La velocidad media de (VelocidadParalela) tampoco identifica la duración de un intervalo ordinario sin transferencia.



## 13. Actividad entre dos olvidos y cantidad de caídas físicas

Mantenemos la pared con supresión completa de §12, en una sola pendiente $l<s$. Escribimos $\lambda_{\rm f}=\mathbb P(S\ge0)$ para la intensidad por eventos de las caídas por marca física en una etiqueta fija. En Palm de **todos los olvidos**, sin exigir caída, sea $K$ el número de caídas por marca física de esa etiqueta entre el olvido elegido y el siguiente. Entonces
$$
 \boxed{\begin{aligned}
    \mathbb E^* K&=\lambda_{\rm f}/\beta,\\
    \mathbb E^*\binom K{j+1}&\le\lambda_{\rm f}/\beta^{j+1}
                                       &&(j\ge0),\\
    \mathbb E^*[(1+z)^K-1]
         &\le \lambda_{\rm f}z/(\beta-z) &&(0\le z<\beta).
 \end{aligned}}
 \tag{FisicasFrontera}
$$
En particular la ley ponderada por $K$ tiene cola exponencial uniforme en el compacto, incluso cuando se anula la frecuencia de caídas al acercar las pendientes.

### 13.1. Actividad en el interior de un intervalo

Sea $P_i$ el sobrepaso de la pared $i$ en §12, y $S_i$ la diferencia antes de tomar la parte positiva. Entre olvidos $S_i$ no aumenta. Baja en uno en cada marca de su propia fila, tanto si causa caída como si no, y sólo puede bajar además en las marcas de la fila siguiente.

En efecto, en una marca propia el candidato en el borde disminuye en uno al retirar de la máscara la marca que estaba por ocurrir. El máximo de los demás no cambia. En una marca en la fila siguiente, el candidato del borde no aumenta y el máximo de los demás no baja. Para esta última afirmación basta omitir del máximo las trayectorias que llegan a esa fila desde el borde, pues con esa omisión se conserva exactamente el anterior máximo sobre el sufijo por trasposición. En todas las otras marcas físicas ambas cantidades permanecen constantes.

Por tanto las marcas propias que causan caída son un prefijo, posiblemente vacío, de las marcas propias en ese intervalo. Justo antes de cada una de ellas $P_i\ge1$. Esto permite también distinguir las dos partes de (MarcadoresParalelos) en el transporte de unidades. Llamemos activas a las primeras $P_i$ unidades en la etiqueta $i$, según el orden de §12.2. Cada transferencia por marca propia envía una activa y reduce $P_i$ en uno. En cada transferencia recibida por marca física se añade una unidad al final y $P_i$ no aumenta. Así ninguna unidad llegada por transferencia física vuelve a saltar hasta que ocurra algún olvido. En particular cualquier unidad de la ley de (VelocidadParalela) realiza a lo sumo $2N_T+1$ saltos en $(0,T]$. Esta es una cota por trayectoria, sin suponer tasas condicionales de sus movimientos.

### 13.2. Conteo desde la caída

Sea $A$ la edad desde el olvido precedente en un corte ordinario. Es exponencial de tasa $\beta$. Dada $A=a$ el perfil de la pared tiene ley de gradientes $\nu U Q_a^0$. En efecto el reloj de olvidos es independiente de los datos previos y deja después un intervalo de longitud $a$ sin nuevos olvidos. El olvido inicial actúa sobre $\nu$ por $U$. Esto se puede justificar integrando en el instante del olvido previo mediante Mecke con el indicador de no más olvidos hasta el corte. La máscara posterior es independiente. La función
$$
             p(a)=\nu U Q_a^0 p_l
$$
es no creciente. Basta construir el directo desde $\nu U$ sin olvidos y usar la máscara reflejada ordinaria en sentido inverso en los mismos relojes. En cada tiempo fijo la ley producto da $p(a)$ como la probabilidad de $S_i\ge0$, y §13.1 da el orden por trayectorias. La justificación de la trasposición en todo intervalo finito desde $\nu U$ es la de §9.1 y §57.1 de [objetivo.md](objetivo.md), pues la pendiente asintótica del directo no cambia.

Para cada caída por marca física propia se cuentan las $j$-tuplas sin orden de las caídas físicas anteriores del mismo intervalo. La intensidad de esa cuenta es $\beta\mathbb E^*\binom K{j+1}$ por transporte al comienzo de cada intervalo. Al insertar la marca que causa la última caída de la tupla ampliada, todas las marcas propias anteriores del intervalo cuentan, por la propiedad de prefijo. Condicional en $A=a$, el número de esas marcas es Poisson de parámetro $a$ e independiente del evento de caída en la inserción. En efecto ninguna de ellas se aplica en el directo por la supresión y la máscara posterior no las consulta. Usando Mecke,
$$
             \beta\mathbb E^*\binom K{j+1}
                 =\mathbb E\left[\frac{A^j}{j!}\,p(A)\right]
                 \le \beta^{-j}\mathbb E p(A)
                 =\beta^{-j}\lambda_{\rm f}.
$$
La desigualdad usa la monotonía opuesta de los factores, y para $j=0$ hay igualdad. Sumar en $j$ con el peso $z^{j+1}$ prueba (FisicasFrontera). La duración entre intervalos diferentes con caída sigue sin controlar.



## 14. Restaurar los cobros verticales de la pared tiene costo total finito

**Resultado bajo (CU).** Conservamos la velocidad $\beta=c_r$, y tomamos $s\le r$ en un compacto interior con margen. En la fila física que ocupa la pared autorizamos ahora, de manera independiente con probabilidad $\lambda\in[0,1]$ en cada marca de esa fila, un aumento de **una unidad** de su altura. No se consulta la fila anterior. En los gradientes es un incremento unitario en la primera coordenada, a tasa $\lambda$. Los olvidos y las marcas interiores son los de §1. Denotamos el semigrupo por $Q_t^{\beta,\lambda}$, la ley límite desde $\mu_s$ por $\nu_s^{\beta,\lambda}$ y los déficits de las medias por $e_i^\lambda(s)$ omitiendo la tasa fija $\beta$. En particular $\lambda=0$ corresponde al semieje de §1.

Con $p_0>2$ una potencia previa disponible, de [G] (Pol) por ejemplo, sea $\omega=(p_0-1)/(p_0+1)$. Probamos uniformemente
$$
 \boxed{\displaystyle
     0\le \sum_{i\ge j}\big(e_i^0(s)-e_i^1(s)\big)
                 \le C_K\, j^{-\omega}\log(2j),\qquad j\ge1 .}
 \tag{VerticalFrontera}
$$
Así en cualquier acoplamiento ordenado de las dos leyes, la masa de discrepancias tiene media acotada hasta en el caso crítico $s=r$. Por contraste, el control de cada uno de los déficits acumulados por separado alcanza aquí sólo $O(n^{1-\omega})$ sobre los $n$ primeros sitios a dicha potencia previa. Se puede usar la variante $\lambda=1$ para estudiar el criterio de medias, o la duración hasta perder el máximo. En esta variante el máximo sólo cae en los olvidos.

### 14.1. Ley límite y conmutador

El proceso de cada $\lambda$ desde $\mu_s$ queda entre el de $\lambda=0$ y el ordinario de la recta, pues en la fila del borde el ordinario recibe al menos uno con cada marca. Se conserva el orden en los gradientes al acoplar el parámetro $\lambda$ por inclusión. Como en §§1–2 hay descenso estocástico en el tiempo desde $\mu_s$, límite invariante y momentos locales uniformes en las pendientes, sitios y $\lambda$. Por la comparación de los dos extremos, el gradiente medio y la media de $k_i$ tienden respectivamente a $s,v(s)$ al ir a la derecha. Al compensar los primeros $j$ gradientes se obtiene
$$
       \beta\,\mathbb E(\eta_{j+1}-\eta_1)=\mathbb E k_j-\lambda,
               \qquad e_1^\lambda(s)=(v(s)-\lambda)/\beta .
$$
Para el orden del sufijo $\nu_s^{\beta,\lambda} U\ge_{\rm est}\nu_s^{\beta,\lambda}$, se acopla el nuevo reloj del borde del proceso iniciado desde el sufijo por adelgazamiento de la primera marca interior del original, es decir del reloj completo de su fila uno en coordenadas móviles. La transferencia de esa fila siempre manda al menos uno al sufijo. Se procede como en §2.3.

Escribimos en esta subsección $\rho=\nu_s^{\beta,\lambda}$, $Q_t=Q_t^{\beta,\lambda}$ y $\mathcal I$ para la operación de añadir uno al primer gradiente, actuando sobre funciones. Para el generador $L^\lambda$ se cumple
$$
              L^\lambda U-U L^\lambda
                       =\partial_1 U-\lambda U(\mathcal I-I).
$$
En particular la diferencia de los efectos en el sufijo corresponde a añadir $b=k_1$ unidades y descontar con peso $\lambda$ el efecto de añadir sólo la primera. 

Dado el perfil inicial $\eta$ de ley $\rho$, iniciamos los procesos con el sufijo y con $a=0,\ldots,b$ unidades agregadas en la nueva fila uno. Sean $Z_a(t)$ para $a\ge1$ las posiciones de las diferencias unitarias entre $a$ y $a-1$, poniéndolas en cero al morir. Se usan los mismos relojes futuros y el mismo adelgazamiento del borde para todos los procesos. Entonces
$$
 \boxed{\displaystyle
  e_j^\lambda(s)
     =\int_0^\infty \mathbb E\!\left[
                (1-\lambda)\mathbf1_{\{Z_1(t)\ge j\}}
                       +\sum_{a=2}^b\mathbf1_{\{Z_a(t)\ge j\}}
                                   \right]dt .}
 \tag{LoteVertical}
$$
En efecto la fórmula integrada del conmutador da
$$
          \rho U F-\rho U Q_T F
              = \int_0^T \rho[\partial_1 U-\lambda U(\mathcal I-I)]
                                      Q_t F\,dt .
$$
La justificación sobre cilindros acotados es la de [objetivo.md](objetivo.md) §53.1. El generador en una función de las primeras $m$ filas sigue dando una función de las primeras $m+1$ de norma uniforme a lo sumo $2(m+2)$ veces la original. Por la fórmula iterada del generador el resto de orden $n$ queda acotado por $(2T)^n\binom{m+n+1}{n}$ veces la norma inicial y tiende a cero para $T<1/2$. Esto permite diferenciar a tiempo pequeño la serie para $\rho U Q_T F$ y usar $\rho L^\lambda=0$ en cada término. La identidad integrada se extiende a funciones medibles acotadas por clase monótona y se itera por semigrupo. 

Aplicamos la identidad al recorte creciente de la coordenada $\eta_i$ en $[-m,m]$. Por la descomposición en $b$ diferencias ordenadas, con peso $1-\lambda$ en la primera, se quita el recorte por convergencia monótona en el integrando. Al tender $T$ a infinito $\rho U Q_T$ tiene las mismas medias límite que $\rho$, por comparación con $\rho$ y $\mu_s Q_T$. Así queda $e_i^\lambda-e_{i+1}^\lambda$ en el primer miembro y el integrando cuenta posiciones exactamente en $i$. Se suma en $i\ge j$ por Tonelli y se usa que el déficit tiende a cero.

Como en (OrdenLote) de §53.2 de la referencia, al subir la pendiente de la entrada la posición de cada unidad común aumenta en un acoplamiento. Los aumentos en la marca de borde son comunes, y para una unidad en un sitio dado el avance en una marca interior ocurre si el gradiente inferior allí es no negativo. El peso de la primera unidad en (LoteVertical) es el mismo en ambas pendientes. Junto con el orden directo queda
$$
     0\le e_i^\lambda(s_2)-e_i^\lambda(s_1)
                      \le s_2-s_1,\qquad s_1\le s_2\le r .
 \tag{PendienteVertical}
$$
Además, por el orden del sufijo, la primera unidad en (LoteVertical) está al menos tan a la derecha en orden estocástico como una unidad añadida a un perfil de ley $\rho$ en la misma fila uno. Si $\widehat Z(t)$ es la posición de esta última, con valor cero después de morir, para $\lambda<1$ se obtiene
$$
    \int_0^\infty \mathbb P_\rho(\widehat Z(t)\ge j)\,dt
                         \le e_j^\lambda(s)/(1-\lambda).
 \tag{UnidadVertical}
$$


### 14.2. Un mayorante de vida con deriva estricta

Sea $s<r$, $d=\beta-c_s>0$ y $\xi=(p_0+1)/(2p_0)$. Existe un mayorante $H_d(t)$ para la probabilidad de que la unidad añadida en la fila uno siga viva en $t$, a cualquier $\lambda\in[0,1]$ y con toda ley inicial dominada por $\mu_s$, tal que
$$
              \int_0^\infty H_d(t)\,dt\le C_K d^{-1/(1-\xi)}.
 \tag{VidaVertical}
$$
Para verlo construimos una evolución completa ordinaria de pendiente $s$ desde una entrada que domina en gradientes a la del semieje. Insertamos una unidad en ambos sistemas en su primera arista y seguimos la diferencia con las evoluciones sin unidad. El movimiento físico de la unidad del semieje hasta su muerte queda a la izquierda, en sentido amplio, del de la unidad de la recta. En efecto los gradientes inferiores permanecen ordenados en el dominio común y se aplica la regla de avance por marca propia. La unidad de la recta no se mata.

En la recta insertar la unidad equivale a subir en uno todas las alturas de sitios $\le0$ a tiempo inicial. Si la posición de la unidad a tiempo $t$ es mayor que $N_t$, la altura en $N_t$ aumenta en uno por la inserción. Esto exige un óptimo ordinario hacia ese destino con origen $\le0$ por integralidad. Se puede usar el extremo de origen más a la izquierda. El destino depende sólo del reloj de olvidos, independiente de la recta. Si $N_t\ge c_s t+dt/2$, el origen se desvía al menos $dt/2$ de la característica.

Por Chernoff y [G] (TubM), para $t\ge1$ y todo $q$ fijo positivo basta
$$
       H_d(t)=\min\{1,\ C e^{-c d^2t}
                          +C_{K,q}(d t^{1-\xi})^{-q}\}
$$
y para duraciones menores se toma uno. Se elige $q>1/(1-\xi)$. La integral cumple (VidaVertical), pues $1/(1-\xi)>2$.

### 14.3. Derivación por el reloj de cobros en la pared

A $s<r$ fijo y para $n\ge j$ se cumple
$$
 \sum_{i=j}^n(e_i^0(s)-e_i^1(s))
     =\int_0^1\!\int_0^\infty
           \mathbb P_{\nu_s^{\beta,\lambda}}
                  (j\le\widehat Z(t)\le n)\,dt\,d\lambda ,
 \tag{IntegrarVertical}
$$
donde la unidad se sigue con la misma tasa $\lambda$ de marcas de borde.

Partimos de $\mu_s$ en ambas evoluciones con un horizonte $T$. Se deriva la esperanza de la suma de gradientes finales desde $j$ hasta $n$ por la intensidad del reloj independiente de cobros unitarios. Esta derivación se aplica en coordenadas móviles, donde el reloj de la pared es independiente de los interiores y de los olvidos. La inserción de una marca tiene efecto exactamente igual a la indicadora de que la unidad insertada termina en ese intervalo. La derivada se justifica por la serie del conteo de Poisson de parámetro $\lambda T$ con épocas uniformes condicionales. Al agregar $m$ marcas la función aumenta entre cero y $m$, y la media sin marcas de borde es finita. Se integra desde $\lambda=0$ hasta $\lambda=1$. Queda la identidad con medias a horizonte $T$ y con integral en $0\le t\le T$ usando como ley inicial de la unidad $\mu_s Q_{T-t}^{\beta,\lambda}$.

Para $t,\lambda$ fijos la probabilidad del integrando converge por la convergencia en prefijos y el truncamiento del número de olvidos en el tramo final. En efecto para el efecto de la inserción en el intervalo indicado basta consultar las primeras $n+N_t$ posiciones al comienzo de ese tramo. La ley a la época de inserción está dominada por $\mu_s$, por lo que (VidaVertical) permite tomar el límite por dominación. Éste es el punto en que se usa $s<r$.

### 14.4. Pasar al crítico por bloques

Para $j$ suficientemente grande aplicamos (IntegrarVertical) con $n=2j-1$, reemplazando la pendiente por $s'=s-j^{-2}$, en el margen interior. El costo de este cambio en el primer miembro es a lo sumo $2/j$ por (PendienteVertical). En esa pendiente $d'=\beta-c_{s'}\ge\kappa j^{-2}$ por (CU). Elegimos $a>2/(1-\xi)+1$ fijo. Para $1-j^{-a}\le\lambda\le1$ la contribución al segundo miembro es $O(j^{-1})$ por (VidaVertical). En el resto basta (UnidadVertical) con
$$
        e_j^\lambda(s')\le e_j^0(r)\le C_K j^{-\omega}
$$
por orden en $\lambda$, (PendienteVertical) y (CriterioFrontera) a la potencia previa. El costo integrado es $O_K(j^{-\omega}\log j)$. Sumamos ahora las cotas en los bloques de comienzos $j,2j,4j,\ldots$ y usamos los momentos locales para los índices acotados. Esto prueba (VerticalFrontera). En particular no se ha necesitado uniformidad en el paso al límite de tiempo de (IntegrarVertical) al acercar la pendiente al crítico.


### 14.5. Qué ocurre con las unidades seleccionadas por la máscara

Fijemos $l=s-\epsilon$ en la ampliación, $\epsilon>0$ pequeño. Para un perfil de gradientes sobre el semieje, sea $V_l$ el potencial de §9.1. En un acoplamiento ordenado con leyes $\nu_s^{\beta,0},\nu_s^{\beta,1}$ elegimos las alturas de modo que
$$
         g^1_j-g^0_j=\sum_{i>j}(\eta_i^1-\eta_i^0).
$$
Por (VerticalFrontera) estas diferencias son finitas, no negativas y casi seguramente nulas para $j$ suficientemente grande. Con la misma máscara independiente de pendiente $l$ escribimos
$$
        D_l=\max_{j\ge0}(g^1_j+b_j)-\max_{j\ge0}(g^0_j+b_j)
                                      \ \ge 0 .
$$
Entonces, uniformemente,
$$
               \boxed{\mathbb E D_l
                          \le C_K\epsilon\log(2/\epsilon).}
 \tag{VisibleVertical}
$$
No es necesario que el acoplamiento sea estacionario en el tiempo para esta cota. De hecho la media es la diferencia de las evaluaciones de $V_l$ más la media de la diferencia de anclas.

**Prueba en el caso de deriva estricta.** Para dos entradas ordenadas $X\le X'$ en gradientes con diferencia de suma finita, definimos
$$
   \mathcal D_l(X,X')
       =\sum_{i\ge1}(X'_i-X_i)+ V_l(X')-V_l(X).
$$
Es la media del número de unidades que aumentan el máximo con el anclaje indicado. Para una sola unidad en $i$, $\mathcal D_l$ es la probabilidad de que el **primer** ganador para $X$ esté estrictamente antes de $i$. Por tanto aumenta tanto al subir $X$ como al adelantar la unidad a la derecha, y se toma cero cuando muere. En general $\mathcal D_l$ es aditiva al intercalar perfiles entre los dos, por la propia fórmula.

Usamos $\rho=\nu_s^{\beta,\lambda}$ y $Q_t=Q_t^{\beta,\lambda}$ como antes. Sea $r_l(s,\lambda,t)$ la media de $\mathcal D_l$ a tiempo $t$ en el experimento de $\widehat Z$ iniciado en $\rho$. Aplicando el conmutador como en (LoteVertical), esta vez para la suma de gradientes y el potencial juntos, obtenemos
$$
    (1-\lambda)\int_0^\infty r_l(s,\lambda,t)\,dt
            \le e_1^\lambda(s)+\rho (U-I)V_l
             =s-l-\rho B_l\le s-l .
 \tag{UnidadVisible}
$$
En efecto, hasta duración $T$, el primer miembro de la identidad integrada, después de sumar en las coordenadas y añadir el término del potencial, es
$$
   e_1^\lambda(s)+\rho(U-I)V_l
        -\left(\sum_{i\ge1}\rho(U-I)Q_T\eta_i
                                +\rho(U-I)Q_T V_l\right).
$$
El paréntesis es no negativo por la interpretación como $\mathcal D_l$ en el par ordenado desde $\rho,\rho U$. Para justificar el cálculo se puede pasar primero al límite separado en los términos de coordenadas por (LoteVertical) y Tonelli. Para el término $V_l$ se recorta en valor, se aplica la identidad de §14.1 y se usa convergencia dominada en las diferencias en la integral de horizonte finito, por el lote inicial $b$ y el hecho de que el potencial varía a lo sumo en uno por unidad. Los valores de $V_l$ son integrables por la comparación de las entradas desde $\rho,\rho U$ con $\rho$ y las cotas de §55.1. En particular este razonamiento no requiere integrabilidad de una suma infinita de gradientes sin centrar.

El segundo miembro de la identidad integrada cuenta unidades visibles, con peso $1-\lambda$ en la primera y uno en las restantes. Por el orden del sufijo, la primera desde $\rho U$ tiene probabilidad de visibilidad al menos $r_l(s,\lambda,t)$, usando simultáneamente la comparación de posiciones y la de perfiles inferiores. Luego se hace crecer $T$ y se usa (PotencialFrontera) para el valor de $\rho (U-I)V_l$. Esto prueba (UnidadVisible), incluso si $s=r$.

Para $s<r$ se obtiene además
$$
                 \mathbb E D_l
                    =\int_0^1\!\int_0^\infty
                                r_l(s,\lambda,t)\,dt\,d\lambda .
 \tag{IntegrarVisible}
$$
En (IntegrarVertical) sumamos hasta infinito por Tonelli para la diferencia de anclas. Aplicamos la misma derivación al potencial en el perfil final de duración $T$. La inserción en el borde cambia el potencial en módulo a lo sumo en la indicadora de que la unidad sigue viva. Así (VidaVertical) permite la dominación en $t$ al pasar al límite. Para el límite puntual de la esperanza de ese efecto, las leyes iniciales en el tramo final de longitud $t$ convergen en prefijos como en §14.3. Se puede truncar el potencial espacialmente, pues los perfiles antes y después de la inserción dominan en orden estocástico a $\rho$ y la cola de los competidores por encima del candidato en cero queda acotada por la de $\rho$ con máscara ordinaria. La cota integrable a separación fija se sigue de §55.1. Lo mismo justifica el paso al límite en el propio valor del potencial. Sumando ambas fórmulas se verifica (IntegrarVisible).

**Uniformidad hasta el crítico.** Fijemos $\Gamma_0=(p_0+1)/(p_0-1)$ y un $b>\Gamma_0$. Sea $n=\lceil\epsilon^{-b}\rceil$, $s'=s-\epsilon^{b+2}$. Para pasar del cálculo de $\mathbb E D_l$ a pendiente $s$ al de la pendiente $s'$ mantenemos la misma máscara $l$ y la misma $\beta$. La contribución de la diferencia de anclas cambia en $O_K(\epsilon)$ como máximo. En efecto hasta $n$ basta (PendienteVertical), y a partir de $n$ usamos (VerticalFrontera) en las dos pendientes, con $b\omega>1$.

Para comparar las medias de $V_l$ en un mismo $\lambda\in\{0,1\}$ a las dos pendientes, restringimos a los candidatos $0\le j\le n$. El costo del cambio en la media del máximo truncado es a lo sumo $n(s-s')$ por el orden de las dos entradas y (PendienteVertical). El costo medio de truncar es $O_K(\epsilon)$ por (PerfilesContacto) a la potencia previa y la cota de las dos entradas por abajo mediante el perfil de supresión completa. En detalle, en los intervalos $[m,2m]$ con $m=2^a n$ el exceso positivo de los competidores sobre la altura anclada tiene media a lo sumo
$$
       C_{K,q} m^{1-\omega}(\epsilon m^\omega)^{1-q}
$$
pues $s'-l\ge\epsilon/2$. Se elige $q$ suficientemente grande antes de sumar, lo que es posible por $b\omega>1$.

Ahora en $s'$ el margen de deriva es al menos $\kappa\epsilon^{b+2}$. Aplicamos (IntegrarVisible) en $s'$ hasta $\lambda=1-\epsilon^a$ usando (UnidadVisible), con costo $a\epsilon\log(1/\epsilon)$. En el intervalo restante usamos (VidaVertical) como en §14.4, con costo $O_K(\epsilon)$ tomando $a>1+(b+2)/(1-\xi)$. Esto prueba (VisibleVertical) uniformemente hasta $s=r$.


### 14.6. La próxima caída se puede medir sólo contra el reloj de olvidos

Tomamos $s=r$. Acoplamos en orden ambos semiejes, con $\lambda=0,1$, y con los mismos olvidos y relojes físicos. Se puede iniciar el par con cualquier acoplamiento ordenado de las leyes límite, independiente de los relojes futuros. Mantenemos el anclaje de §14.5 al inicio, y evolucionamos las alturas sin renormalizar. En cada corte fijo posterior sigue habiendo diferencias de alturas iguales a las colas de las diferencias de gradientes. En efecto el orden se preserva y las diferencias en alturas son nulas suficientemente a la derecha. Esta última propiedad usa la propagación finita desde el último sitio de diferencia inicial y las marcas nuevas de la frontera, en número finito en todo intervalo acotado.

Escribimos $\mathcal M^\lambda(u)$ para el máximo con ese directo y la máscara de §11, $D_l(u)=\mathcal M^1(u)-\mathcal M^0(u)$ y $\mathcal T^\lambda$ para la primera caída en tiempo positivo. En ambos procesos hay estacionariedad de cada marginal de gradientes y, en cada corte, independencia de la máscara. Por tanto (VisibleVertical) se aplica en todos esos cortes sin precisar estacionariedad conjunta. Si se desea la ley conjunta estacionaria se obtiene tomando límites de medias temporales en los prefijos. La invariancia se verifica por truncamiento del número de olvidos como en §2 y el límite sigue siendo ordenado con las mismas marginales. En el acoplamiento estacionario se determina la diferencia de anclas por las colas, como antes, para tener también $D_l$ estacionario.

En el proceso de parámetro uno, en cada marca de la fila del borde se eleva en uno la altura directa de esa fila y baja en uno la máscara en ella. Se conserva el puntaje, sin cambios en los otros competidores. Luego $\mathcal M^1$ sólo baja al olvidar. En particular
$$
              \beta\,\mathbb E P^1=F_\beta(l)-F_\beta(s).
 \tag{SoloOlvidos}
$$

Aquí $P^\lambda$ denota el sobrepaso en el directo correspondiente. Para la media basta tomar la deriva de $V_l$ en el proceso estacionario de parámetro uno. Frente a (PotencialFrontera) se suma el término del incremento unitario de borde, $p_l-1$, y la media del primer gradiente es $s-(v(s)-1)/\beta$. La justificación por truncamiento de §9.1 se mantiene, pues los errores en la cola del máximo se dominan por el perfil de supresión completa y los cobros de borde cambian $V_l$ en módulo a lo sumo en uno.

Así $D_l$ aumenta en una unidad en cada caída física de $\mathcal M^0$, disminuye en $P^1-P^0\ge0$ en cada olvido y no cambia en las demás marcas. Para **todo** horizonte determinista $T\ge0$ se tiene
$$
  \boxed{\displaystyle
  \mathbb P\{\mathcal M^1(0)-\mathcal M^1(T)
                  \ne\mathcal M^0(0)-\mathcal M^0(T)\}
                \le C_K\epsilon\log(2/\epsilon) .}
 \tag{CompararCaidas}
$$
En efecto en los dos cortes el margen $D_l$ es entero no negativo y con la media de (VisibleVertical). Si es nulo en los dos, las pérdidas totales son iguales. Es un control uniforme en el horizonte elegido, sin afirmar coincidencia de las épocas individuales.

Sea $J^1$ el último maximizador inicial de $\mathcal M^1(0)$. Usando la trayectoria $x$ de (DesempateMascara),
$$
  \boxed{\displaystyle
     \mathcal T^1=\inf\{u>0:\ N_u>x_{J^1}(u)\}.}
 \tag{CarreraVertical}
$$
La trayectoria completa es independiente de $N$ en tiempo positivo. En efecto sólo requiere la máscara y los relojes físicos futuros, más el perfil directo inicial. El argumento de (PrimerCortePared) de la referencia se mantiene sin la segunda causa de caída, pues una marca física en el borde no cambia ni el puntaje de ese sitio ni los de sus competidores. La trayectoria de la máscara tampoco se mueve en esa actualización si el ganador está en la pared. El control por listas finitas en intervalos acotados usa las pendientes asintóticas de los perfiles y el argumento de §57.1 de la referencia, igualmente válido para la supresión parcial.

Por (CompararCaidas) se puede sustituir $\mathcal T$ por $\mathcal T^1$ en la tercera condición de (DuracionContacto) de [objetivo.md](objetivo.md) §58, a cualquier potencia de ese enunciado. En efecto los indicadores de supervivencia hasta el horizonte sólo pueden diferir si las pérdidas totales difieren. También se puede usar directamente el orden de los tres últimos maximizadores iniciales
$$
                       J^{\rm ord}\le J^1\le J^{\rm m}
$$
en una realización ordenada de los gradientes, aplicando las dos pruebas de §58. En particular en el extremo cúbico basta y es necesario que la duración en (CarreraVertical), con origen ordinario, sea ajustada a escala $\epsilon^{-3}$. Aunque el reloj es independiente de la trayectoria completa, la elección de $J^1$ depende de la máscara.

La construcción de paredes paralelas de §12 se repite para $\lambda=1$ con los nuevos déficits $e_i^1(s)$. En §12.1 el sufijo de un perfil recibe al menos el cobro vertical en su borde, y la media de la diferencia entre las alturas de los dos bordes evoluciona como antes, pues ambos ganan uno a tasa uno en marcas propias. Las diferencias entre alturas iniciales y las pérdidas en el dominio común conservan por tanto las mismas fórmulas con los nuevos déficits. Así las masas $B_i^1$ de (Paralelas) quedan **constantes entre olvidos** y en cada uno pasan simultáneamente a
$$
                  B_i^1-P_i^1+P_{i+1}^1,\qquad 0\le P_i^1\le B_i^1 .
$$
A lo largo de cada intervalo sin olvido $P_i^1$ sólo puede disminuir, por el mismo cálculo para la fila siguiente que en §13.1 y la conservación del puntaje del borde en una marca propia. Por (SoloOlvidos) y (Paralelas), en un olvido insertado a tiempo ordinario la fracción media que se traslada bajo sesgo por una unidad previa es exactamente
$$
           \frac{\mathbb E P_i^1}{\mathbb E B_i^1}
                    =\frac{F_\beta(l)-F_\beta(s)}{\beta\epsilon}.
$$
Esto simplifica la dinámica de transporte pero todavía se necesita un control sobre las rachas largas de olvidos sin transferencia.



## 15. Una cola en una fila física y dos corrientes independientes

**Resultado bajo (CU).** Seguimos con las paredes paralelas de parámetro $\lambda=1$ del final de §14.6, $\beta=c_s$, $l=s-\epsilon$. En lugar de acompañar una etiqueta de pared, nos quedamos en la fila física cero. El índice de pared que ocupa esa fila en el instante $u$ es $i(u)=-N_u$. Omitimos el superíndice de $\lambda$. Sea
$$
 \begin{aligned}
 A(u)&=G_{i(u)}(u),\\
 X_l(u)&=a_1(0)-a_1(u),\\
 W_l(u)&=\mathcal M_{i(u)}(u)-A(u)-a_1(u).
 \end{aligned}
$$
Se usa la máscara ordinaria reflejada construida en los mismos relojes físicos hacia el pasado, en la convención de §11. La variable $W_l$ es no negativa por el candidato en la fila cero, ya que $b_0\ge a_1$. Es estacionaria. En efecto al trasladar el origen temporal y recentrar los índices de pared puede iniciarse la familia en la pared que ocupa la fila física cero. Esto se justifica como en §12.1 en coordenadas de la pared, con una precisión sobre la traslación aleatoria que damos abajo.

En un olvido en el instante $u$, escribimos $i=i(u-)$ y usamos los datos anteriores para definir
$$
 \begin{aligned}
 D(u)&=g^{(i-1)}_0(u-)-g^{(i)}_0(u-),\\
 R_l(u)&=B_{i-1}(u-)-P_{i-1}(u-).
 \end{aligned}
$$
Son respectivamente la masa de marcadores en el dominio común de las etiquetas $i-1,i$ y la parte de esa masa que aumenta el máximo en la máscara de pendiente $l$. El dominio común empieza en la fila física cero. En particular $0\le R_l(u)\le D(u)$.

Para la traslación aleatoria observemos que la invariancia por traslación de las etiquetas de §12.1 incluye el reloj de olvidos completo, que se deja fijo, y la traslación correspondiente de las filas físicas. Por tanto se conserva con cualquier desplazamiento entero determinado por los olvidos, descomponiendo según cada valor del desplazamiento. Así al cambiar el origen a tiempo $u$ se puede compensar la posición de la pared cero con la traslación $-N_u$. La misma justificación se aplica en una inserción en un instante fijo de un olvido usando la posición anterior, y al trabajar con cantidades que consultan la máscara posterior. La construcción incluye en el dato de cada corte todas las alturas relativas de la familia directa y en el dato futuro los relojes físicos. No se precisa que la familia directa sea independiente del pasado de los olvidos.

### 15.1. Balance por trayectoria

Para todo $T\ge0$,
$$
 \boxed{\begin{aligned}
 A(T)-A(0)&=\Pi_0(0,T]+\sum_{u\in N\cap(0,T]}D(u),\\
 W_l(T)-W_l(0)&=X_l(T)-(A(T)-A(0))
                             +\sum_{u\in N\cap(0,T]} R_l(u).
 \end{aligned}}
 \tag{ColaFisica}
$$
Aquí $\Pi_0$ es el reloj de la fila física cero. La corriente $A$ en incrementos es independiente de $X_l$ y las tasas medias son $v(s)$ y $v(l)$, respectivamente. En la ley de un olvido insertado en tiempo estacionario,
$$
   \beta\,\mathbb E D=v(s)-1,\qquad
   \beta\,\mathbb E R_l=v(s)-v(l).
$$
El último sumando de (ColaFisica) es la parte de servicio que no se descuenta del contenido. No se supone que sólo aparezca cuando el contenido llega a cero.

En efecto entre olvidos $\mathcal M_i$ permanece constante y $A$ recibe las marcas unitarias en cero. Al olvidar, la pared de índice $i-1$ ocupa el lugar físico cero y su altura allí pasa a ser la que ya tenía en esa fila. El incremento de $A$ es $D$. Para el máximo, la diferencia $\mathcal M_{i-1}-\mathcal M_i$ previa vale $B_{i-1}$ y se descuenta la pérdida $P_{i-1}$. Esto da las dos identidades. Para cada $T$ todo el incremento de $A$ se determina con los perfiles directos iniciales, el reloj de olvidos y los relojes físicos posteriores de filas $\le0$ por el sentido de las transferencias. La trayectoria de $X_l$ en ese intervalo se puede obtener de un perfil ordinario reflejado independiente al final y los relojes físicos de las filas $\ge1$ del intervalo. Por tanto las dos corrientes son independientes. La misma prueba desde cualquier corte vale para los procesos de incrementos por estacionariedad. Las medias de $D,R_l$ se calculan por las identidades de §12 en la versión de §14.6, usando $e_1^1(s)=(v(s)-1)/\beta$ y (SoloOlvidos). Las tasas medias siguen de compensación e inserción, o en $X_l$ directamente del equilibrio reflejado.

Para indicar qué cantidad exige el control crítico, se tiene
$$
           \mathbb E W_l=\mathbb E_{\nu_s^{\beta,1}} V_l-l .
$$
Por (VerticalFrontera) esta media difiere de $\mathbb E_{\nu_s^{\beta,0}}V_l$ en una cantidad uniformemente acotada. Por tanto $\mathbb E W_l\le C_K/\epsilon$ equivale al extremo de (AlturaContacto). Aunque $\mathbb E R_l$ tiende a cero, la independencia en (ColaFisica) no incluye al proceso de las $R_l$.


### 15.2. El servicio visto por dos pendientes

Para $l=s-2\epsilon$, $l'=s-\epsilon$ ponemos
$$
      d_v=v(l')-v(l),\qquad d_F=F_\beta(l)-F_\beta(l')
                        =\beta\epsilon-d_v .
$$
Así $d_v\asymp_K\epsilon$ y $d_F\asymp_K\epsilon^2$. Promediamos ahora la máscara en los máximos. En un corte ordinario escribimos $X$ para los gradientes del directo de la pared situada en la fila física cero con $\lambda=1$, y $X'$ para los gradientes en el sufijo del directo de la pared inmediatamente anterior, restringida desde esa misma fila. En particular $X'\ge X$ y $\mathcal L(X')=\mathcal L(X)U$. Usamos las variables
$$
  Z(X)=V_{l'}(X)-V_l(X),\qquad
  Z=Z(X),\quad Z'=Z(X'),\qquad
  r=Z-Z' .
$$
Por (MarcadoresParalelos), $r$ es la diferencia entre los promedios de $R_l$ y $R_{l'}$ de §15.1 al insertar un olvido ahora. Se tiene
$$
                   0\le Z'\le Z,\qquad
                   \mathbb E r=d_v/\beta .
$$
En efecto $Z$ es no negativo y decrece al aumentar los gradientes del directo. Para esta última propiedad se pueden intercalar las unidades en la diferencia finita de gradientes de $X$ y $X'$. La probabilidad de que el primer ganador esté antes de la posición de la unidad baja al subir la pendiente de la máscara. Se aplica la interpretación de $\mathcal D_l$ en §14.5. La media sigue de (ColaFisica).

Elegimos el corte con sesgo $r/\mathbb E r$ y un nivel $Y$ uniforme entre $Z'$ y $Z$ en ese corte. Así
$$
                \mathbb E_* f(Y)
                   =\frac{\beta}{d_v}\mathbb E\int_{Z'}^Z f(y)\,dy.
$$
Es un sesgo por masa **promediada** de servicio no usado al pasar de una pendiente a otra en la ley de un olvido. El nivel elegido es real. Para todo $h\in\mathbb R$ se tiene
$$
     \boxed{\displaystyle
          \mathbb P(Z>h)\ \le\ \mathbb P_*(Y>h)
             \ \le\ \frac{\beta}{d_v}\int_0^\epsilon
                                   \mathbb P(Z>h+x)\,dx
             \ \le\ (1+d_F/d_v)\mathbb P(Z>h).}
 \tag{NivelServicio}
$$
La razón de los dos extremos difiere de uno en $O_K(\epsilon)$ cuando la cola es positiva. En particular para $x\ge0$,
$$
        \mathbb P(h<Z\le h+x)
                     \le C_K(x+\epsilon)\mathbb P(Z>h).
 \tag{IntervaloServicio}
$$
Para $x=\epsilon/2$ esto sigue al comparar las dos mitades de la integral con $\mathbb P(Z>h)$ y $\mathbb P(Z>h+\epsilon/2)$. Se obtiene la cota $2d_F/(\beta\epsilon)$ para el factor relativo. Se cubre cualquier otro intervalo por $\lceil2x/\epsilon\rceil$ intervalos de ese tamaño.

**Prueba de (NivelServicio).** Para $f\ge0$ medible acotada tenemos de hecho la identidad de medidas
$$
 \frac{d_v}{\beta}\mathbb E_* f(Y)
    =\mathbb E\int_{Z-\epsilon}^{Z} f(y)\,dy
       -\mathbb E\int_{Z-\epsilon}^{Z-\epsilon+B} f(y)\,dy,
     \qquad B=B_l(X)-B_{l'}(X)\ge0 ,
 \tag{DosServicios}
$$
con $B_l$ la media del sobrepaso en la notación de §9. En efecto (PotencialFrontera) da $Z(UX)=Z-\epsilon+B$. Por la ley marginal de $X'$, basta sustituir $Z'$ por $Z(UX)$ al evaluar en media la primitiva de $f$ en el extremo inferior, aceptando integrales orientadas. La identidad da la segunda desigualdad de (NivelServicio), y la tercera sigue de monotonía.

La primera desigualdad usa la estación en la **fila física fija**. Con $F_h(z)=(z-h)^+$, sea $w_j=p_j^{l'}-p_j^l$ para $j\ge0$, con $p_0^l=p_l(X)$ para la marca propia y $p_j^l=\partial_j V_l$ para $j\ge1$. Tenemos $\sum_{j\ge0} w_j=d_v$ puntualmente por (PotencialFrontera). Al sonar la fila física $j\ge0$, la variable $Z$ del observador cambia en $w_j$. Al olvidar, cambia a $Z'$. Compensando las diferencias de $F_h$ se obtiene
$$
   d_v\big(\mathbb P_*(Y>h)-\mathbb P(Z>h)\big)
     =\mathbb E\sum_{j\ge0}
         \big(F_h(Z+w_j)-F_h(Z)-w_j\mathbf1_{\{Z>h\}}\big).
 \tag{DiferenciaServicio}
$$
Cada término en la derecha es no negativo por convexidad, incluido el caso $Z=h$.

Para la compensación se puede truncar el máximo que define cada potencial al prefijo de posiciones $0,\ldots,m$. La marca en cero se evalúa directamente y para las demás se usan las dominaciones de §9.1. En concreto la ganancia en $j\ge1$ queda acotada al promediar por la media de $k_j$ directo multiplicado por el indicador de que el candidato posterior en $j$ alcanza el puntaje $g_0+a_0$. Es sumable en primera media por las cotas de perfiles a separación fija. En el cambio por olvido ambos potenciales convergen en primera media, también en el perfil $X'$ porque es un sufijo de la misma ley. La función $F_h$ es de Lipschitz uno. En las fórmulas truncadas sólo se necesitan los relojes futuros ordinarios y los perfiles directos iniciales, pues las máscaras están integradas. Por tanto se puede compensar respecto de la filtración directa y pasar al límite. Esto justifica (DiferenciaServicio).

Al integrar (DiferenciaServicio) en $h\ge0$, cada término del segundo miembro aporta $w_j^2/2$ por no negatividad tanto de $Z$ como de $Z+w_j$. Resulta
$$
   \boxed{\displaystyle
      \mathbb E_*Y-\mathbb E Z
                  =\frac1{2d_v}\mathbb E\sum_{j\ge0}
                                  (p_j^{l'}-p_j^l)^2 .}
 \tag{ExcesoServicio}
$$
Por [energía en una corona](energia_corona.md) §§1–5, el extremo cúbico equivale a que esta diferencia de medias sea $O_K(1)$. En efecto allí se demuestra que basta el costo en diferencias de los vectores de respuestas, también para la variante de cobros verticales. (NivelServicio) por sí sola da un mayorante de orden $\epsilon\,\mathbb E Z$, insuficiente con la potencia previa.

