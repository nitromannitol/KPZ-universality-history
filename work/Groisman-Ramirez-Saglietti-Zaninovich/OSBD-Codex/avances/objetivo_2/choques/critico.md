# La ventana de transición de la posición y el precio

## 1. Resultado conjunto

Sea $\rho_0=\bar\rho$, $c=v'(\rho_0)$, $s=\sigma T^{1/3}$, $N=\tau T^{2/3}$, $l=\delta N/(2s)$ y $S=S_T$ como en [entrada de la unidad](../microscopico/perfil.md). Usamos las variables de [seguir](seguir.md) y [precio en tiempos cortos](corto.md), incluyendo $\delta=0$. Para $0\le l\le A$ y $0\le t\le1$ escribimos
$$
            Z(t)=\frac{X(Tt)-bTt}{N},\qquad
            W(t)=\frac{Y(Tt)}{s}.
$$
Se tiene bajo (CU) en el acoplamiento de (SegundaClase), para $p\ge1$ fijo,
$$
 \boxed{\displaystyle
    \left\|\sup_{0\le t\le1}
      \left|(Z(t),W(t))-(\mathcal I_l(t),K_l(t)-l^2t/4)\right|\right\|_p
                           \le C_{p,A} S^{-\alpha_p}}
 \tag{ChoqueCritico}
$$
para algún $\alpha_p>0$ local uniforme. La ley de OSBD se toma bajo sesgo por unidad y el proceso continuo está definido en [transporte de niveles](../microscopico/transportar.md). El resultado se extiende por cambio de escala a cualquier intervalo $[0,B]$ fijo, con otras constantes. En particular la covarianza de los precios transportados se aproxima en la pendiente única a la de [precio en el paisaje](../microscopico/precio.md), y la covarianza entre cada posición y cada precio tiende a cero. No se deduce de esto independencia a separación crítica.

## 2. Centrado

Con $v$ localmente $C^{2,\alpha}$ por [curvatura](../tasas/curvatura.md) tenemos
$$
      \frac{T}{N}|b-c|\le C_A T^{-\alpha/3},\qquad
      \frac{T}{s}(\bar v-v(\rho_0))=\frac{l^2}{4}
                                           +O_A(T^{-\alpha/3}).
$$
Para la primera se usa la cancelación del término cuadrático entre los dos extremos en torno al punto medio. Para la segunda el término principal es $T v''\delta^2/(8s)=l^2/4$ por $\tau^2=2\sigma v''$. Así basta la posición centrada por $c$ y la altura centrada a $v(\rho_0)$ para comparar con $\mathcal I_l,K_l$ sin restar la media continua.

## 3. Precio en los tiempos de malla

En la prueba de [trayectoria §§2–3](../microscopico/trayectoria.md) se comparan por separado los máximos en ambos semiejes. Así en el mismo éxito el máximo conjunto desde $H^{K-1}(0)$ hacia
$j=\lfloor cTt+Ny\rfloor$, tras sumar $\rho_0 j$ y restar $Tt v(\rho_0)$ y dividir por $s$, difiere del máximo conjunto de la referencia en $\le C S^{-e}$. En efecto $H_0^{K-1}(0)=0$. Podemos usar simultáneamente todos los $y$ de la malla de paso $\le1/Q$ en $[-Q,Q]$ y $O(Q)$ tiempos deterministas en $[1/Q,1]$, con $Q=S^\zeta$ como en esa prueba, salvo fallo $\le C Q^{-2}$. Tomamos paso temporal $\le1/Q$ incluyendo los extremos. En el mismo éxito en cada tiempo hay un $y$ de la malla a distancia $\le2/Q$ de la posición de la interfaz y de la partícula en las coordenadas centradas por $c$.

Para mover el precio desde ese punto hasta la partícula en OSBD, se observa el entorno de $H^{K-1}$ desde $X(Tt)$, de ley estacionaria por (UnaUnidad). La altura en la partícula es $h^-_{X(Tt)}(Tt)$. En radio $\lceil 3N/Q\rceil$ el máximo de los incrementos de la altura desde ese sitio centrados por $\rho_0$ y divididos por $s$ tiene norma $q$ a lo sumo $C_{q,A} Q^{-1/2}$ por (ColaUnidad). El cambio de pendiente a la central sólo aporta $O_A(Q^{-1})$. Para el precio continuo, en el radio respectivo $3/Q$ desde la interfaz se usa (EntornoInterfaz) y la fórmula explícita del máximo de los dos perfiles. Reflexión y la deriva acotada dan $C_{q,A} Q^{-1/2}$ en norma $q$ también aquí. Esas cotas son marginales a cada tiempo. Con $q$ suficientemente grande, por Markov y unión, el costo de mover los precios a todos los tiempos de la malla es $\le C Q^{-1/4}$ salvo fallo $\le C Q^{-2}$. El argumento admite posiciones de malla elegidas en función del acoplamiento.

## 4. Completar la trayectoria

Por (MomentoCorto) y los incrementos estacionarios, interpolando el precio discreto a tiempos $k/T$ se tiene
$$
             \|\widehat W(t)-\widehat W(u)\|_q
                              \le C_{q,A}|t-u|^{1/3}
$$
por el argumento de interpolación de [escala difusiva §2](doble.md). El máximo de los sobrantes en los tiempos físicos unitarios dividido por $s$ cuesta $\le C_{q,A} T^{1/q-1/3}$ en norma $q$. El precio continuo satisface el mismo control de incrementos por (EscalaPrecio), los momentos de [precio §1](../microscopico/precio.md) y estacionariedad. Restar la deriva acotada no lo altera salvo la constante.

Por encadenamiento diádico ambos módulos a distancia $1/Q$ tienen norma $q$ a lo sumo $C_{q,A} Q^{-1/4}$ para $q>12$ como en [escala difusiva](doble.md). El máximo de los errores sobre la malla con cero agregado se extiende así a todo el intervalo al costo $C_A Q^{-1/8}$ con fallo $\le C Q^{-2}$, tomando $q$ suficientemente grande. Los mismos argumentos dan momentos uniformes de todo orden de los supremos de los dos precios. Se concluye por Cauchy–Schwarz en el fallo, §2 y (SegundaClase) para la posición.
