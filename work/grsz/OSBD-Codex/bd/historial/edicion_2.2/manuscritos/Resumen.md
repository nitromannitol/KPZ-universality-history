# Resumen

Consideremos el modelo de deposición balística en $\mathbb Z$, con una familia de relojes de Poisson independientes de tasa uno. En cada anillo de la columna $i$ cambia sólo su altura mediante
$$
            h_i\gets\max\{h_{i-1},h_i+1,h_{i+1}\}.
$$
Desde $h(0)=0$, sea $B_T=h_0(T)$ a tiempo real determinista, bajo la ley ordinaria. El premio de una permanencia es uno y el de un salto a una columna vecina es cero. Conservamos el reloj de cada columna en todas las visitas.

**Resultado principal.** Existen $c,C,\epsilon>0$ tales que para todo $T$ suficientemente grande
$$
          c\,T^{1/2}\le\operatorname{Var} B_T\le C\,T^{1-\epsilon}.
$$
La varianza se centra en la media verdadera. Se calcula su orden mediante un incremento de la derivada de la velocidad. El piso explícito usa además la identidad de Poisson en una franja. El techo se deduce de la comparación de dos rectas con un mismo equilibrio. Ambas cotas incluyen las entradas afines de pendiente interior, uniformemente en compactos.

**Geometría.** Para el dato $h_i(0)=-ri$ sea $v(r)$ la velocidad. La forma puntual $g(c)=\inf_r(v(r)-rc)$ es de clase $C^1$ en $(-1,1)$. Sean $R(c)=-g'(c)$ y $r_*=\lim_{c\uparrow1}R(c)>0$. En las direcciones con $|R(c)|<r_*$ la forma es estrictamente cóncava. Para $|r|<r_*$ la derivada $c(r)=v'(r)$ es localmente Hölder. En particular
$$
       c_*=\max\{c\in[0,1]:g(c)=g(0)\}=0,\qquad v'(0)=0.
$$
La exclusión de la faceta horizontal ya resulta de 079 y 082. Las notas se conservan en orden histórico, incluidas las consecuencias de hipótesis después descartadas.

**Semilla y concentración.** Para una semilla en $x$ y lectura en $y$, se usa $H^+=\max(0,H)$ con $H=-\infty$ en inaccesibilidad. Para $F$ plano o de semilla con $|R((y-x)/T)|<r_*$, localmente en dirección, $\ell(T)=\log(2+T)$, $\delta>0$ y $|\theta|\le T^{-\delta}$,
$$
    \log\mathbb E e^{\theta(F-\mathbb E F)}
                    \le C_\delta\theta^2 T/\ell(T).
$$
Por 072 el sesgo respecto de la forma y la norma de cualquier orden fijo con ese centro son $O(\sqrt{T/\ell(T)})$. Los sitios y tiempos se fijan antes del muestreo.

**Equilibrio.** Se construyen leyes estacionarias de gradientes distintas, ordenadas y mezclantes, con atracción en relojes comunes. La velocidad instantánea media del plano converge a $v(0)$. En equilibrio a pendiente interior toda modificación finita de las alturas se extingue casi seguramente. Las sumas de gradientes centrados tienen tamaño $\sqrt n$ en $n$ aristas, también a pendiente cero.

**Método.** La representación de la varianza por dos futuros usa dos copias condicionalmente independientes dado el pasado de Poisson. En 008 un promedio de traslaciones y la hipercontractividad dan ya una cota $CT/\ell(T)$ para la varianza. La mejora de potencia requiere además el control espacial del equilibrio, la comparación en franjas y una desigualdad entre incrementos de $v'$.

**Alcance.** Manuscrito de investigación con revisión adversarial interna. El exponente vertical $2/3$, las amplitudes, las leyes GOE y GUE y la convergencia al paisaje dirigido siguen abiertos.

## Fluctuaciones según la pendiente

Para la entrada afín $h_i(0)=-ri$, escribimos $W_T(r;y)=h_y(T)+ry$. Un precio $r$ positivo favorece los desplazamientos a la derecha. En las pendientes interiores $|r|<r_*$ la dirección $c=c(r)$ satisface $g(c)=v(r)-rc$.

**Resultado a pendiente típica.** Para Lebesgue casi toda pendiente interior $r$, con $n$ el entero más próximo a $cT$ y $p\ge1$ fijo, las notas 056 y 057 dan
$$
  \begin{aligned}
     \|W_T(r;y)-Tv(r)\|_p
              +\|H^+_{0,T}(y-n,y)-Tg(n/T)\|_p
                     &\le C_{r,p} T^{1/3},\\
     c_r T^{1/3}
         \le \operatorname{Var} F &\le C_r T^{2/3} .
  \end{aligned}
$$
Aquí $F$ es cualquiera de las dos lecturas, a tiempo real determinista suficientemente grande. Se admite también el tránsito en equilibrio $h_y(T)-h_{y-\lfloor cT\rfloor}(0)+r\lfloor cT\rfloor$ con centro $Tv(r)$. La parametrización por pendientes no implica la misma afirmación para casi toda dirección.

**Todas las pendientes interiores.** Sea $S_k^r=h_0-h_k-rk$ a una edad determinista desde la recta o en la ley minimizante de pendiente $r$. Para cada compacto de pendientes interiores hay constantes positivas tales que
$$
 \mathbb E\exp\left(\frac{a}{\sqrt n}\max_{0\le k\le n}|S_k^r|\right)
         \le C \qquad(n\ge1).
$$
En equilibrio $\mathbb P(\pm S_n^r\ge b\sqrt n)\ge d$ para cada signo y $n$ grande. El control superior de 085 y 086 utiliza un precio entre dos destinos y un cambio de los relojes en un tubo. El inferior de 087 usa la lectura inversa de la marca de cambio de ganador.

**Escalas adaptadas.** Escribamos $U(r,s)=c(r+s)-c(r-s)$. Hay $\kappa\ge1$ finito y $\alpha>0$ tales que para $0<s\le S$ pequeños
$$
 C^{-1}(s/S)^\kappa\le U(r,s)/U(r,S)\le C(s/S)^\alpha,\qquad
 v(r\pm s)-v(r)\mp s c(r)\asymp s U(r,s).
$$
Definamos $h_T$ por $T h_T^2 U(r,h_T)=1$ y $\sigma_T=1/h_T$. Por 088 y 089, para cada una de las tres lecturas anteriores y cualquier pendiente interior, incluso para semilla con $|n-cT|\le A\sigma_T^2$ a $A$ fijo,
$$
        \operatorname{Var} F\asymp\sigma_T^2,\qquad
        \sigma_T^3/T=U(r,h_T)/h_T.
$$
Todo límite subsecuencial con centro de tangente en unidades de $\sigma_T$ es no degenerado. Para la recta y la semilla el centro excede la media en orden $\sigma_T$ por 092. Para el tránsito es la media exacta. Una cota $U(r,s)\le Cs$ equivale al techo de varianza $CT^{2/3}$. La duplicación obtenida en 088 aún permite densidad nula, infinita u oscilante.

## Perfiles locales y ruido de Poisson

**Desde el plano.** Escribamos $\psi(u)=\sup\{z\ge0:v(z)-v(0)\le u\}$. La convexidad estricta en pendientes interiores garantiza $\psi(u)\to0$ cuando $u\downarrow0$. En la evolución desde cero, el gradiente en una arista y el de una muestra de equilibrio de pendiente cero con los mismos relojes discrepan en primera media a lo sumo en $C\psi(T^{-1/2})$. Éste es también un control del error de la velocidad instantánea media.

Para un intervalo de enteros $J$ que contiene al origen, se pueden acoplar todos los incrementos $h_j(T+s)-B_T$ con los incrementos correspondientes en equilibrio, en $j\in J$ y simultáneamente para $0\le s\le b$, con probabilidad de fallo
$$
                         \le C(|J|+b)\,\psi(T^{-1/2}).
$$
Por (506) se aplica ahora (185) en cero. En particular $v(z)-v(0)\ge c|z|^3\ell(1/|z|)^{-6}$ cerca de cero y $\psi(T^{-1/2})\le C T^{-1/6}\ell(T)^2$ por inversión.

**Dos extremos de semilla.** En ventanas espaciales $I,J$ alrededor de un origen y un destino en la vertical, y en ventanas temporales de duraciones $a,b$ en las dos puntas, las diferencias del núcleo se pueden representar como una suma de dos evoluciones de equilibrio independientes, con fallo a lo sumo $C(|I|+|J|+a+b)\psi(T^{-1/2})$. La evolución en el extremo inicial se lee hacia atrás y se le aplica a todas las columnas la transformación
$$
                     (\mathcal B f)_i=\max(f_{i-1},f_i+1,f_{i+1}).
$$
Esta corrección proviene del premio en la primera marca. La regla de crecimiento sigue actualizando una sola columna por vez. En ventanas fijas, tanto en el plano como en la semilla vertical, los incrementos se separan asintóticamente del valor central en el sentido de (254), uniforme en sus umbrales.

**Error de predicción.** Observemos un perfil de equilibrio de pendiente $r$ anclado en cero. Damos al predictor todas las alturas de los sitios $i\le0$ o $i\ge2n$, incluyendo las dos puntas. Si $V_n$ es el menor error cuadrático medio al predecir $h_n$ con cualquier función medible de esos datos, y $p_n$ la mejor probabilidad de acertar exactamente la altura,
$$
       \liminf_{n\to\infty}\frac{V_n}{\log n}\ge\frac{v(r)^2}{D},\qquad
       \limsup_{n\to\infty}p_n\sqrt{\log n}\le\sqrt{\frac{D}{2\pi}},
              \qquad D=|\partial v(r)|.
$$
La primera constante vale infinito si $D=0$. Además, para Lebesgue casi toda pendiente interior se tiene $V_n\ge c_r\sqrt n/\log^{3/2}(2+n)$ y $p_n\le C_{r,\epsilon} n^{-1/4+\epsilon}$. Quedan sin observar gradientes a ambos lados del sitio central.

**Desviaciones.** Para la recta y la semilla a pendiente típica, sea $F$ la lectura menos su centro de tangente y $B=T^{1/3}$. Para $T$ grande y $a\ge1$,
$$
 \begin{aligned}
     \mathbb P\{F>a B\}&\le C_r\exp\{-d_r\min(a^{3/2},aB)\},\\
     \mathbb P\{F<-a B\}&\le C_r\exp\{-d_r\min(a^3,aB)\}.
 \end{aligned}
$$
Para la segunda cola se abren corredores disjuntos en los tramos intermedios. La ausencia de marcas finales en el destino da el piso $d'_r e^{-C'_r aB}$ cuando $a$ es suficientemente grande y $aB\le\epsilon_r T$.

## El núcleo y los recorridos

**Discrepancias.** Con los mismos relojes, acoplemos los tres equilibrios de pendientes $-h,0,h$ para $h>0$ interior. Llamamos primera y segunda clase a las diferencias no negativas de gradientes entre los dos primeros y los dos últimos. En un mismo sitio la segunda clase va delante de la primera. El número esperado de adelantamientos de la segunda a la primera por columna y unidad de tiempo es exactamente
$$
                       2h\,[v(h)-v(0)].
$$
En el modelo bilateral dos unidades pueden moverse en sentidos opuestos al sonar un solo reloj. La fórmula (265) cuenta ese cruce una vez. La transformación $g_i=\max(h_i,h_{i-1}-1)$ produce una regla simétrica de pares de alturas. En los gradientes transformados una unidad, muestreada ponderando por la población local, da al menos $t/3$ pasos en media en un tiempo $t$. Esta movilidad admite retornos.

**Cuatro coordenadas.** Para Lebesgue casi toda pendiente interior $r$, sea $c=v'(r)$. Usamos las escalas de 061, con constantes según la pendiente,
$$
       B\asymp T^{1/3},\qquad h=1/B,\qquad
       R=B/h,\qquad Q=B/\delta ,
$$
donde $\delta$ es la mayor distancia a $r$ en el subnivel de altura $B/T$ del error de la tangente a $v$ en $r$. Se tiene $Q\le R$. En un mismo ambiente se pueden mover el origen y el destino de la semilla a lo largo de la característica, recortando hasta $T/8$ de tiempo en cada extremo y desplazando cada posición hasta una fracción fija de $Q$ en la transversal. Al restar la tangente a la forma y dividir por $B$, las interpolaciones de ese campo son ajustadas en el cubo de las cuatro coordenadas normalizadas. Se controlan en toda norma fija los módulos de Hölder de exponentes
$$
              \gamma<1/4\quad\text{en el tiempo},\qquad
              \zeta<1/2\quad\text{en el espacio}.
$$
Si se añade un piso cuadrático bilateral para el error de la tangente, $Q$ es comparable con $R$ y se admite $\gamma<1/3$. El primer par de exponentes no requiere ese piso.

**Geometría.** Para los resultados de 049 y 050 se recalculan las escalas anteriores con $B\asymp T^{1/3}L^2$, $h\asymp T^{-1/3}L$ y $L=\log(2+T)$ como en 047. En la caja resultante, todos los óptimos, incluidos los empates, se encuentran en una franja de radio $M Q$ alrededor de la recta de referencia. Para cada óptimo con posición $i(u)$, escribamos $\xi(u)=i(u)-cu$. Se tiene simultáneamente
$$
      |\xi(u)-\xi(w)|\le M R \left(\frac{1+|u-w|}T\right)^{1/2} .
$$
El factor aleatorio común $M$ tiene todas las normas fijas acotadas uniformemente en $T$ para esa pendiente.

También se acota la variación de orden $p>3/2$ del desplazamiento transversal dividido por $R$, y de orden $q>3$ del premio centrado acumulado dividido por $B$. Las sumas se pueden tomar sobre tramos elegidos por el ambiente. Las cotas incluyen caminos con retornos.

**Direcciones interiores.** Con las unidades $\sigma_T,\sigma_T^2$ de 088 hay ajuste conjunto en compactos y composición exacta para todo límite por 091. Para el plano, la recta y el equilibrio la desviación típica de cada origen extremo es comparable a $\sigma_T^2$ y todo límite en esa escala tiene densidad acotada por 092. Por 093 la geodésica límite es única casi seguramente para cada par prefijado de extremos.

## Pérdidas grandes y última marca

**Vertical.** Sea $G_T$ la altura del plano en cero o el premio de semilla entre cero y cero. En ambas lecturas, con $v_0=v(0)$ y $e_T=(T/\ell(T))^{2/3}$,
$$
 \begin{aligned}
  \log\mathbb E e^{-\lambda G_T}
        &=-T\min(\lambda v_0,1)+O(e_T) && (\lambda\ge0),\\
  \log\mathbb P(G_T\le v_0 T-x)
        &=-x/v_0+O(e_T) && (0\le x\le v_0T).
 \end{aligned}
$$
Si $x/e_T\to\infty$, al condicionar por este déficit, el tiempo desde la última marca de cero dividido por $x$ converge a $1/v_0$ en toda norma fija. Al pesar por $\exp(-\lambda G_T)$ con $\lambda>1/v_0$, la altura y el tiempo de la última marca quedan acotados en probabilidad. Su ley límite se expresa en términos de la primera vez que una actualización en cero superaría el nivel dado.

**Rectas.** Para una recta inicial de pendiente de gradiente $r\ge0$, la altura en cero es $W_T(r;0)$. Su presión negativa, con signo cambiado y $\lambda\ge0$, es
$$
 \lim_{T\to\infty}\frac{-\log\mathbb E e^{-\lambda W_T(r;0)}}T
  =\min\left\{1,\ \min_{0\le q\le r}
           \big[\lambda v(q)+1-e^{-\lambda(r-q)}\big]\right\}.
$$
Su transformada de (399) da la tasa $J_r$ para los déficits. La simetría espacial cubre las pendientes negativas.


**Semilla.** Para $F=H^+_{0,T}(0,n)$, $c=|n|/T\le1$, $I(c)=1-c+c\log c$ con extensión continua en cero, se tiene uniformemente en $w,\lambda\ge0$
$$
 \begin{aligned}
       -T^{-1}\log\mathbb P(F\le wT)
            &=\inf_{r\ge0} J_r(w+rc)+o(1),\\
       -T^{-1}\log\mathbb E e^{-\lambda F}
            &=\min\{\lambda g(c), I(c)\}+o(1).
 \end{aligned}
$$
Para $0<c<1$ la tasa de la primera línea es $I(c)$ en un intervalo inicial de alturas dado por (412). La segunda línea usa el piso cero en el fallo de acceso. En compactos de $(0,1)$, hay un único precio $\lambda_T$ que iguala las masas de acceso y de fallo bajo el peso exponencial. Se tiene $\lambda_T=I(c)/g(c)+o(1)$. Al inclinar con $\lambda=\lambda_T+z/T$ la probabilidad de acceso es $(1+e^{zg(c)})^{-1}+o(1)$ para $z$ acotado. Se precisa el centro a tiempo finito porque $T(\lambda_T-I(c)/g(c))\to\infty$.
