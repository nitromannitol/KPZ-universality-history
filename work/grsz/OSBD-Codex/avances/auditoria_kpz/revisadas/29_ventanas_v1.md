# Una ecuación de transporte para ventanas finitas

Trabajamos a un tiempo determinista con gradientes de ley $\mu_r$ y constantes locales en $r$. En un intervalo $A$ de $\ell\ge1$ enteros escribimos
$$
       Y(A)=\sum_{k\in A}(\eta_k-r),\qquad
       X(A)=\sum_{k\in A}(f_k-j),\qquad c=v'(r),\quad j=v(r).
$$
El exponente $\Theta<1/2$ proviene de (Reloj).

## Primitiva en una losa corta

Consideremos el proceso estacionario de gradientes a partir de la época cero. Se tiene
$$
   R_A(t)=\int_0^t [X(A)-cY(A)](u)\,du,\qquad
   \sup_{0\le t\le\ell}\|R_A(t)\|_2\le C\ell^{1+\Theta}.
   \tag{Primitiva}
$$
En efecto, si $A=(a,a+\ell]\cap\mathbb Z$, $q(t)=\lfloor ct\rfloor$, ponemos
$$
         Z_i(t)=h_i(t)-h_{i-q(t)}(0)+rq(t)-jt .
$$
Por (Tránsito-propio), $\|Z_i(t)\|_2\le C\ell^\Theta$ en este intervalo de tiempo. La diferencia entre la integral de $X(A)$ y la suma de corrientes centradas es una martingala de segunda norma $\sqrt{\ell t\,\mathbb E f_0^2}$ porque las marcas de filas distintas no son simultáneas. Ahora
$$
 \begin{aligned}
  \sum_{i\in A}\big(h_i(t)-h_i(0)-jt\big)
      &=\sum_{d=0}^{q(t)-1}Y(A-d)(0)+\sum_{i\in A} Z_i(t),\\
  Y(A)(u)&=Y(A-q(u))(0)+Z_a(u)-Z_{a+\ell}(u).
 \end{aligned}
$$
Al integrar la segunda igualdad con factor $c$ se reproduce la suma en $d$ más una fracción de un bloque de norma $\le C\sqrt\ell$ por (Difusivo). La suma y las dos integrales de errores de tránsito cuestan en total $O(\ell^{1+\Theta})$, como se pedía.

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
        \frac{\ell^{\Theta+1/2+\epsilon}}{\sqrt n}C_1+
        \frac{\ell^\Theta}{n}C_2\right).
 \tag{Sustitución}
$$

En una marca en $k$ cada $Q_i$ cambia en $f_k\mathbf1_{\{k\in A_i\}}/(\ell\sqrt n)$. En el término de primer orden del generador la parte común $j/\sqrt n$ se anula por invariancia. Por (Actividad-intervalo), Taylor y la cuarta norma de $f_k$,
$$
 \|\mathcal L\phi(Q)\|_2\le
 C_\epsilon\frac{\ell^{-1/2+\epsilon}}{\sqrt n}C_1+\frac{C}{\ell n}C_2 .
$$
En efecto para cada par de ventanas hay a lo sumo $\ell$ sitios en su intersección. El proceso $R_A$ es continuo de variación finita. Por la fórmula del producto, compensación y estacionariedad de las cantidades invariantes,
$$
 \begin{aligned}
 \ell\,\mathbb E[(X(A)-cY(A))\phi(Q)]
     &=\mathbb E[R_A(\ell)\phi(Q(\ell))]\\
     &\quad-\int_0^\ell\mathbb E[R_A(u)\mathcal L\phi(Q(u))]\,du .
 \end{aligned}
$$
La parte martingala tiene integral centrada, por acotación del test, cantidad finita de filas y (Primitiva). Cauchy–Schwarz termina la prueba.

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
  n^{-1/2}(1+\ell^{\Theta-1})C_2\right).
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
