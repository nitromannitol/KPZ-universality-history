# Las leyes del logaritmo iterado en OSBD

## 1. Datos y normalizaciones

Fijemos una pendiente interior $\rho$ bajo (CU), $c=v'(\rho)$ y las constantes $\sigma,\tau$ de [campo](campo.md). A tiempo cero y desde el sitio fijo cero tomamos el **equilibrio ordinario** en la recta, con su altura anclada en cero. Sea
$$
         X(i)=h_i^\rho(0)-h_0^\rho(0)+\rho i,\qquad
                   j_t=\lfloor ct\rfloor.
$$
En los mismos relojes futuros ordinarios independientes, para $b\ge0$ y la semilla $*$ definimos
$$
 \begin{aligned}
       Y_b(t)&=\frac{\sup_{i\in\mathbb Z}
               \{b X(i)-\rho i+H_{0,t}(i,j_t)\}
                              +\rho j_t-t v(\rho)}{\sigma t^{1/3}},\\
       Y_*(t)&=\frac{H^+_{0,t}(0,j_t)+\rho j_t-t v(\rho)}{\sigma t^{1/3}}.
 \end{aligned}
 \tag{Rayo}
$$
Dentro del supremo una conexión ausente vale $-\infty$. El cono de dependencias de la observación es casi seguramente finito. A $b=1$ es la evolución de equilibrio con altura inicial restada en cero. A $b=0$ es el plano de pendiente $\rho$. Para las demás amplitudes se define la evolución a partir del perfil indicado, sin hipótesis de invariancia. Admitimos redondear a enteros las alturas iniciales con error acotado por una constante determinista uniformemente en las filas y las amplitudes de un compacto. En ese caso las afirmaciones sobre lecturas individuales requieren sólo ese control, y para las integrales de visitas se usan reglas de redondeo conjuntamente medibles.

En el acoplamiento de [equilibrio fuerte](lejos.md), para $S_t$ de [escalas](escalas.md) y $A$ fijo, salvo probabilidad $\le C_A S_U^{-d}$,
$$
          \sup_{j\in\{*\}\cup[0,A]}
                     |Y_j(t)-X_j(t)|\le S_t^{-1}
                      \qquad(t\ge U)
 \tag{RayoFuerte}
$$
donde las $X_j(t)$ son las del [tiempo logarítmico](logaritmo.md) con $B(x)=V_0(x,0)/\sqrt2$, independiente del paisaje de tiempos positivos por construcción desde el pasado. La construcción es para cada pendiente, con constantes locales uniformes. Los índices de amplitud se pueden usar a la vez.

## 2. Recorte discreto en tiempos reales

Sea $T$ diádico, $N_T=\tau T^{2/3}$ y $D=S_T^{1/5000}$. Afirmamos que salvo costo $\le C_A (1+T)e^{-d_A D^3}$, para todo $T\le t\le2T$ y toda amplitud $b\le A$ todos los orígenes de máximos de (Rayo) satisfacen
$$
                           |i|\le C_A D N_T .
$$
Para $m=\lfloor t\rfloor$ el destino $j_t$ está a distancia acotada de $cm$ y de $c(m+1)$. A tiempo final $m+1$ hacia cada uno de esos posibles destinos usamos (TechoRecta) de [techos](../cuantitativo/techos.md) con parámetro $D$. A tiempo final $m$ pedimos el piso desde cero por (PisoCaja), incluido acceso. Al ampliar o reducir el tiempo desde cero a filas fijas, el precio crudo es no decreciente. Por tanto, pagando $O(1)$ por el cambio del centrado temporal y cambiando constantes, para todo $t$ en la banda y con el costo declarado,
$$
 \begin{aligned}
    H_{0,t}(i,j_t)+\rho(j_t-i)-tv(\rho)&\le
                    T^{1/3}(C D^2-kD |i|/N_T),\\
    H_{0,t}(0,j_t)+\rho j_t-tv(\rho)&\ge -C D^2T^{1/3}.
 \end{aligned}
$$
Esto incluye la semilla que da acceso simultáneo desde cero. Los techos a filas inaccesibles se interpretan con $-\infty$.

Por (Ventanas) de [coeficiente §2](../coeficiente.md) podemos pedir
$$
       A |X(i)|\le T^{1/3}(D^2+(k/2)D |i|/N_T)
                              \qquad(i\in\mathbb Z)
$$
con costo $\le C_A e^{-d_A D^3}$. Se usan radios $\lceil 2^l D N_T\rceil$ con umbrales proporcionales a $2^l D^2 T^{1/3}$, $l\ge0$. En cada uno el exponente de Bernstein es al menos $d_A 2^l D^3$ pues $D\le T^{1/3}$. Comparando con el piso, incluso con error acotado de redondeo, se deduce el recorte.

## 3. Comparar todos los valores

Para la referencia en la misma banda imponemos (RecorteLog) con radio $D$ y unidades de tiempo de $T$. Con el recorte anterior podemos usar en ambos problemas un intervalo común $|x|\le C'_A D$ en posiciones normalizadas por $\tau t^{2/3}$ para OSBD y $t^{2/3}$ para la referencia, eligiendo $C'_A$ con margen para cubrir filas completas. A cada $t$ la versión cruda lee $i=\lfloor \tau t^{2/3}x\rfloor$. El precio normalizado en (Rayo) a ese origen es exactamente la suma de $b$ veces la lectura inicial de (EquilibrioFuerte) y la lectura del núcleo de (PaisajeFuerte) desde $(x,0)$ a $(0,1)$, usando acceso. La referencia usa las mismas coordenadas. Como $C'_A D<S_t^{1/2000}$, en los éxitos de ambos acoplamientos el error en toda la suma, también tomando el supremo en $x$, es
$$
                    \le A S_t^{-3}+S_t^{-4}+O_A(t^{-1/3})
                    \le S_t^{-1}.
$$
Para la semilla basta el término del núcleo en $x=0$.

Se toma la unión sobre $T\ge U/2$ diádicos. Puesto que $S_T^{3/5000}/\log T\to\infty$, los costos de los recortes son sumables incluso multiplicados por potencias fijas de $T$. En las otras excepciones se aplican directamente (EquilibrioFuerte) y (PaisajeFuerte) desde $U/2$. Resulta (RayoFuerte).

## 4. Límites y visitas

En particular **casi seguramente** y simultáneamente para $j=*$ y $j=b\ge0$,
$$
 \begin{aligned}
    \limsup_{t\to\infty} \frac{Y_j(t)}{(\log\log t)^{2/3}}
                &=
            \begin{cases}
             (3/4)^{2/3},&j=*,\\
             (3\sqrt{1+3b^4}/4)^{2/3},&j=b,
            \end{cases}\\
    \liminf_{t\to\infty} \frac{Y_j(t)}{(\log\log t)^{1/3}}
                &=\begin{cases}
                    -12^{1/3},&j=*\text{ o }j=b>0,\\
                    -6^{1/3},&j=b=0 .
                   \end{cases}
 \end{aligned}
 \tag{IteradoOSBD}
$$
En especial a equilibrio el límite superior es $(3/2)^{2/3}$ y en la semilla usar $tg(c)$ en vez de $tv(\rho)-\rho j_t$ no cambia la conclusión. La elección de amplitud variable de (IteradoVariable) se transfiere íntegramente, incluida (Profundidad) de [energía](energia.md) simultáneamente en el prefactor crítico. Basta el evento de aproximación eventual y las conclusiones de [iterado](iterado.md). En particular la continuidad del límite superior en la amplitud y la discontinuidad del inferior en cero se refieren a esos observables en el mismo modelo.

Para (Visitas) en tiempo logarítmico y para cada elección determinista medible fijada de antemano de índices en $\{*\}\cup[0,A]$, umbrales y signos de [tiempo logarítmico §3](logaritmo.md), las cuentas con $Y$ y con $X$ difieren casi seguramente en una cantidad acotada en todo el rango de conteo. En efecto a cada $s$ determinista suficientemente grande la probabilidad de desacuerdo de los dos indicadores es $\le C S_{e^s}^{-d'}$ con $d'>0$ por (RayoFuerte) y (BandaLog). Su integral y su suma son finitas, de modo que la medida total de desacuerdos es integrable por Tonelli. Así en (Visitas) para OSBD se puede usar la esperanza de la cuenta en el paisaje o la propia esperanza. Esto cubre por ejemplo las frecuencias de las excedencias de §2 de [iterado](iterado.md) por debajo de cada valor crítico. El evento de probabilidad uno para el control de las cuentas puede depender de la elección de los umbrales, signos e índices.

El mismo resultado vale con una entrada browniana genuina $X(i)=\sqrt\chi\, B_1(i)$ independiente del futuro. En este caso se toma $B(x)=B_1(\tau x)/\sqrt\tau$ independiente del acoplamiento del campo futuro. La igualdad de constantes $\sqrt{\chi\tau}/\sigma=\sqrt2$ da el perfil correcto en los nodos. En todo el recorte de la banda diádica el costo entre posiciones reales y nodos antes de normalizar es $\le C_A\sqrt{\log T}$ salvo fallo $T^{-3}$ por reflexión sobre los intervalos unitarios hasta radio $C_A D N_T$. Esa cota reemplaza (EquilibrioFuerte) en la demostración y se usa reflexión también para el control de entrada de §2.
