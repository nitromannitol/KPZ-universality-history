# Una ecuación de transporte para ventanas finitas

Trabajamos a un tiempo determinista con gradientes de ley $\mu_r$ y constantes locales en $r$. En un intervalo $A$ de $\ell\ge1$ enteros escribimos
$$
       Y(A)=\sum_{k\in A}(\eta_k-r),\qquad
       X(A)=\sum_{k\in A}(f_k-j),\qquad c=v'(r),\quad j=v(r).
$$
El exponente $\Theta<1/2$ proviene de (Reloj).

## Intervalo y observaciones en movimiento

Sea $g_i=h_i(0)+ri$ en el proceso de equilibrio desde cero y sea $\Phi$ una función de una lista finita de los $g_i$, invariante por adición de constantes. Supongamos costos Lipschitz $L_i$ para las coordenadas. Para $\epsilon>0$,
$$
 \left|\mathbb E[(X(A)-cY(A))\Phi(g)]\right|
 \le C_\epsilon\left(\ell^\Theta\|\Phi(g)\|_2+
            \ell^{\Theta+1/2+\epsilon}\sum_i L_i\right).
 \tag{Transporte}
$$
La lista, sus posiciones y los costos pueden variar con $\ell$.

Para $q(t)=\lfloor ct\rfloor$, $T=\ell/c$ y $t_k=k/c$ definamos
$$
 g_i(t)=h_{i+q(t)}(t)+r(i+q(t))-jt,\qquad
 Z_i(t)=g_i(t)-g_i .
$$
Por (Tránsito-propio) y (Reloj), $\|Z_i(t)\|_2\le C\ell^\Theta$ para cada $0\le t\le T$. Usamos (Cruda) a tiempos menores que uno. Al sumar los cambios de $g_i(t)$ en $A=(a,b]\cap\mathbb Z$ obtenemos
$$
 \sum_{i\in A} Z_i(T)=\int_0^T X(A+q(t),t)\,dt
              +\mathcal M(T)-\sum_{k=1}^\ell Y(A+k,t_k).
$$
Aquí el segundo argumento indica la época de lectura. En efecto, cada traslado de $q$ aporta $-\eta_{i+k}(t_k)+r$ al sitio móvil. Se incluye el traslado en $T$ y no hay anillos en esos instantes deterministas. En los tramos se compensan los anillos de cada fila con su amplitud $f_{i+q(t)}(t-)$, dando la martingala $\mathcal M$ iniciada en cero. Es de cuadrado integrable por (Gradiente) y la finitud de las filas y el plazo.

Multiplicamos por $\Phi(g)$ y tomamos esperanza. La martingala no contribuye. Se cumple $Y(A+k,t_k)-Y(A,0)=Z_a(t_k)-Z_b(t_k)$. Así, tras dividir por $T$, la suma de la izquierda y el error al sustituir $Y(A+k,t_k)$ por $Y(A,0)$ cuestan en conjunto $\le C\ell^\Theta\|\Phi(g)\|_2$. El factor de $Y(A,0)$ es $\ell/T=c$.

En la integral sustituimos $\Phi(g)$ por $\Phi(g(t))$. La segunda norma de la diferencia es $\le C\ell^\Theta\sum_i L_i$. Por (Actividad-intervalo), el factor $X(A+q(t),t)$ tiene segunda norma $\le C_\epsilon\ell^{1/2+\epsilon}$. Después del cambio la esperanza del producto no depende de $t$, por invariancia ante constantes y estacionariedad espacial y temporal de los gradientes. Cauchy–Schwarz da (Transporte). Sólo se usaron normas en instantes deterministas.

## Sustitución contra funciones del perfil

Con centros izquierdos enteros $a_i$ que pueden repetirse, $1\le i\le m$, y escala $n\ge1$, ponemos
$$
 A_i=(a_i,a_i+\ell]\cap\mathbb Z,\qquad
 Q_i=\frac{1}{\ell\sqrt n}\sum_{k\in A_i}(h_k+rk),\qquad
 T_i=-\frac{\sqrt n}{\ell}Y(A_i).
 \tag{Ventanas}
$$
El ancla para las alturas puede fijarse al comenzar la evolución. Sea $\phi\in C_b^2(\mathbb R^m)$ invariante por traslación común. Escribimos $C_0=\|\phi\|_\infty$, $C_1=\sum_i\|\partial_i\phi\|_\infty$ y $C_2=\sum_{i,j}\|\partial_{ij}\phi\|_\infty$. Para cada $\epsilon>0$ y cualquier $A$ de longitud $\ell$ se cumple
$$
   \left|\mathbb E[(X(A)-cY(A))\phi(Q)]\right|
     \le C_\epsilon\left(\ell^\Theta C_0+
        \frac{\ell^{\Theta+1/2+\epsilon}}{\sqrt n}C_1\right).
 \tag{Sustitución}
$$

Es (Transporte) porque al sumar los costos en todas las filas cada media $Q_i$ aporta a lo sumo $\|\partial_i\phi\|_\infty/\sqrt n$.

## Flujo antisimétrico entre ventanas

Para $a,b\in\mathbb Z$ distintos introducimos las variables del ambiente ordinario
$$
 \mathcal I_{ab}=\int_{-\infty}^0\sum_k I_{ab}^\circ(u,k)\,du,\qquad
 \mathcal A_{ij}=\frac1{\ell^2}\sum_{a\in A_i,\ b\in A_j}
                         \operatorname{sgn}(b-a)\mathcal I_{ab},
$$
con $\mathcal I_{aa}=0$. Existen en primera norma por (Masas). Las letras caligráficas $\mathcal D_{ab}$ y $\mathcal U_{ab}$ designarán la misma integración de $D$ y $B$, respectivamente, con la pareja ordenada y valor diagonal cero. Por (Mitad), $\mathcal I=\mathcal D+\mathcal U/2$.

Se tiene
$$
 \begin{aligned}
 c\,\mathbb E[T_i\phi(Q)]
     &=\sum_{j'=1}^m\mathbb E[\mathcal A_{ij'}\,\partial_{j'}\phi(Q)]
                   +\mathcal R_i,\\
 |\mathcal R_i|&\le C_\epsilon\left(
  \sqrt n\,\ell^{\Theta-1} C_0+
  (\ell^{\Theta-1/2+\epsilon}+\ell^{-1})C_1+
  n^{-1/2}C_2\right).
 \end{aligned}
 \tag{Campo-finito}
$$

En efecto aplicamos (Sustitución) y luego (Flujo) a $\phi(Q)$ en cada $a\in A_i$ con multiplicador $-\sqrt n/\ell$. Para el término terminal a sitio $a$ reemplazar la integral de $\phi(Q)$ al subir la altura por $f_a\phi(Q)$ cuesta en media a lo sumo $\mathbb E[f_a^2] C_1/(2\ell\sqrt n)$. Los costos de segundo orden en (Flujo), sumando en ambas coordenadas de alturas, son a lo sumo $C C_2/n$, pues cada derivación de $Q_{j'}$ suma $1/\sqrt n$ en las filas. El término de primer orden lleva para cada $b\in A_{j'}$ el factor $1/(\ell\sqrt n)$. El signo cambia de $\operatorname{sgn}(a-b)$ a $\operatorname{sgn}(b-a)$, dando la fórmula. Todas las constantes son independientes del número de filas y de las repeticiones.

En particular a $\delta>0$ fijo y $\ell=\lfloor\delta n\rfloor$, para $0<\epsilon<1/2-\Theta$ y costos fijos el error tiende a cero. Si $a_i=\lfloor nx_i\rfloor$ y (Perfil) converge en ley a $X$, entonces, restando a todas las medias el ancla $h_0/\sqrt n$, las parejas $(Q_i,T_i)$ convergen conjuntamente a
$$
 Q_\delta(x_i)=\frac1\delta\int_{x_i}^{x_i+\delta}X(u)\,du,\qquad
 Q_\delta'(x_i)=\frac{X(x_i+\delta)-X(x_i)}{\delta}.
 \tag{Perfil-promediado}
$$
Se usan sumas de Riemann en compactos de perfiles continuos y la identidad de los dos extremos para $T_i$. Para cada $\delta$ fijo hay integrabilidad uniforme por (Difusivo). En el miembro derecho de (Campo-finito), en cambio, el peso $\mathcal A$ y el perfil se calculan en el mismo ambiente. Se deberá controlar su dependencia.
