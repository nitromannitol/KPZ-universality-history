# Resumen

Consideremos el modelo de deposición balística en $\mathbb Z$, con una familia de relojes de Poisson independientes de tasa uno. En cada anillo de la columna $i$ cambia sólo su altura mediante
$$
            h_i\gets\max\{h_{i-1},h_i+1,h_{i+1}\}.
$$
Desde $h(0)=0$, sea $B_T=h_0(T)$ a tiempo real determinista, bajo la ley ordinaria. El premio de una permanencia es uno y el de un salto a una columna vecina es cero. Conservamos el reloj de cada columna en todas las visitas.

**Resultado principal.** Existen constantes positivas $c,C$ tales que para $T$ suficientemente grande, con $\ell(T)=\log(2+T)$,
$$
          c\,\frac{T^{1/6}}{\ell(T)^2}
           \le\operatorname{Var} B_T\le C\,\frac{T}{\ell(T)}.
$$
La varianza se centra en la media verdadera. La cota superior de 008 vale desde $T=2$. La inferior de 082 procede de trasladar una de dos semillas en la regla simétrica de pares y estimar la mejora al cambiar de ganador. Vale también para la altura a partir de una recta de pendiente interior, con constantes uniformes en compactos.

**No hay faceta horizontal.** Para el dato $h_i(0)=-ri$ sea $v(r)$ la velocidad. La forma puntual $g(c)=\inf_r(v(r)-rc)$ es de clase $C^1$ en $(-1,1)$. Si hubiera una faceta horizontal de anchura positiva, 079 daría $\mathbb E|B_T-Tv(0)|\le C_\gamma T^\gamma$ para cada $\gamma>0$. La cota de 082 en primera norma lo impide. Por tanto
$$
    c_*=\max\{c\in[0,1]:g(c)=g(0)\}=0,\qquad v'(0)=0.
$$
Las notas se conservan en orden histórico. Los resultados que presuponen $c_*>0$ forman parte de la investigación de la alternativa descartada.

**Semilla y concentración.** Sean $R(c)=-g'(c)$ y $r_*=\lim_{c\uparrow1}R(c)>0$. Para una semilla en $x$ y lectura en $y$, se usa $H^+=\max(0,H)$ con $H=-\infty$ en inaccesibilidad. La misma cota superior de varianza vale localmente en $|R((y-x)/T)|<r_*$. En la semilla vertical la varianza dividida por $\log T$ tiende a infinito por 014 y 082. Para $F$ plano o de semilla en esas direcciones, $\epsilon>0$ y $|\theta|\le T^{-\epsilon}$,
$$
    \log\mathbb E e^{\theta(F-\mathbb E F)}
                    \le C_\epsilon\theta^2 T/\ell(T).
$$
Por 072 el sesgo respecto de la forma y la norma de cualquier orden fijo con ese centro son $O(\sqrt{T/\ell(T)})$. Los sitios y tiempos se fijan antes del muestreo.

**Equilibrio.** Se construyen leyes estacionarias de gradientes distintas, ordenadas y mezclantes, con atracción en relojes comunes. La velocidad instantánea media del plano converge a $v(0)$. En equilibrio a pendiente interior toda modificación finita de las alturas se extingue casi seguramente. La estimación espacial uniforme de 081 incluye la vertical sin condicionar en la forma. En el plano todo intervalo de longitud $O(\sqrt{\log T})$ tiene masa que tiende a cero uniformemente en su posición.

**Método.** La representación por dos futuros da una identidad exacta y un piso de varianza. Para la cota superior, una desigualdad sobre la distribución de los apoyos permite comparar entradas afines a distintas edades. De allí surgen controles locales que se pueden sumar sobre una trayectoria elegida después de observar el ambiente. El promedio de traslaciones y la hipercontractividad ahorran el factor logarítmico. Un argumento separado con tiras próximas a los frentes trata la alternativa de forma constante. Una segunda prueba por contradicción excluye esa alternativa mediante una modificación de la intensidad de Poisson.

**Alcance.** Se trata de un manuscrito de investigación con revisión adversarial interna. La tasa $T^{2/3+o(1)}$, las amplitudes, las leyes GOE y GUE y la convergencia del núcleo al paisaje dirigido siguen abiertas para el bilateral. Las fórmulas de la reducción al absurdo no se usan como estimaciones del modelo real.

## Fluctuaciones según la pendiente

Para la entrada inicial $h_i(0)=-ri$, escribimos $W_T(r;y)=h_y(T)+ry$. El precio $r$ favorece el desplazamiento a la derecha si es positivo. La dirección $c$ está en $\partial v(r)$ cuando $g(c)=v(r)-rc$. Las pendientes interiores son $|r|<r_*$. La condición sobre la pendiente en la estimación siguiente es importante. No se ha probado para $r=0$.

**Resultado a pendiente típica.** Para Lebesgue casi toda pendiente interior $r$, existe $c=v'(r)$. Con $n$ el entero más próximo a $cT$ y $p\ge1$ fijo, se obtiene
$$
  \begin{aligned}
     \|W_T(r;y)-Tv(r)\|_p
              +\|H^+_{0,T}(y-n,y)-Tg(n/T)\|_p
                     &\le C_{r,p} T^{1/3},\\
     c_r T^{1/3}
         \le \operatorname{Var} F &\le C_r T^{2/3} .
  \end{aligned}
$$
Aquí $F$ es cualquiera de las dos lecturas, a tiempo real determinista suficientemente grande. Se admite también el tránsito en equilibrio $h_y(T)-h_{y-\lfloor cT\rfloor}(0)+r\lfloor cT\rfloor$ con centro $Tv(r)$. La cota superior de segundo momento vale además al integrar en compactos interiores alejados de cero. La parametrización por pendientes no implica la misma afirmación para casi toda dirección.

**De la corriente a las fluctuaciones.** En las pendientes típicas, el coste de los contactos de dos marcas vecinas tiene cola exponencial. Esto da momentos de la corriente centrada a escala $\sqrt T$. Al comparar las rutas que cruzan una columna con las que permanecen de un lado se obtiene el mismo control espacial a distancia $T$.

**Todas las pendientes interiores.** Sea $S_k^r=h_0-h_k-rk$ a una edad determinista desde la recta o en la ley minimizante de pendiente $r$. Para cada compacto de pendientes interiores, $p\ge1$ fijo y $n\ge1$,
$$
              \left\|\max_{0\le k\le n}|S_k^r|\right\|_p
                    \le C_p\sqrt n\,\ell(n)^{3/2}.
$$
En equilibrio $\mathbb E |S_n^r|\ge c\sqrt n/\ell(n)$ para $n$ grande. El control superior de 081 se obtiene integrando un precio relativo entre dos destinos, con un coste por marca que se paga mediante los aumentos de dos máximos. El inferior de 082 emplea una comparación entre orígenes y el paso de edad finita a equilibrio.

**Comparación en franjas.** Un cambio de pendiente en un tramo final controla el coste de abandonar una franja. Dos destinos con franjas disjuntas permiten comparar las alturas cambiando sólo los relojes exteriores. Así, una cota sobre la rugosidad del perfil estacionario da una desigualdad entre las fluctuaciones a tres pendientes próximas. Al iterarla se llega al resultado anterior cuando la separación de $v$ respecto de su tangente está acotada superiormente por una cuadrática. Para la semilla, dos perfiles de comparación en el tiempo invertido permiten imponer un origen exacto.

**Forma.** La inserción a lo largo de la franja da la cota opuesta. La combinación implica en compactos de direcciones con $|R(c)|<r_*$ por (506) y (186) el módulo
$$
       |R(c)-R(d)|\le C |c-d|^{1/2}\log^3(2+1/|c-d|),\qquad c\ne d.
$$
Sigue abierta la posibilidad de tramos afines oblicuos de $g$.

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

El ajuste por sí solo admite que las fluctuaciones normalizadas se anulen. Para la vertical queda especialmente pendiente retirar los logaritmos del control espacial de la ley de equilibrio y determinar la curvatura en la pendiente cero.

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
