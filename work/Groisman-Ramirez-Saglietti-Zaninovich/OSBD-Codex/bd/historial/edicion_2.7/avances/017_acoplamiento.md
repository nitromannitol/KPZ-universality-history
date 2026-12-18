# 017 · Tasa de orden y atracción por comparación de flujos

14 de diciembre de 2026, versión 2. BD bilateral clásico en la recta con ruido común ordinario de tasa uno. Se usan 001 v2 §4, 002 v2 §1, 003b v2 §2, 007 v2 y 013 v2 §4. Este argumento cuantifica la comparación entre mínimos y máximos de 007 sin presuponer tasas de coalescencia ni curvatura.

## 1. Dos datos y un defecto de orden

Sean $r_1\le r_2$ en un compacto de $(-r_*,r_*)$. Para cada uno se admite como entrada el equilibrio minimizante $\nu^{r_i}$ o la recta de esa pendiente, incluida la redondeada con fase uniforme de 007 §1. El acoplamiento inicial ha de ser conjuntamente invariante por traslaciones espaciales e independiente de los relojes frescos. En particular se admite el producto. Las pendientes resultantes se denotan por $\eta(t),\xi(t)$ en ese orden. Definimos
$$
     a(t)=\mathbb E(\eta_0(t)-\xi_0(t))^+,\qquad
     \Gamma(h)=v(r_1-h)+v(r_2+h)-v(r_1)-v(r_2),\quad h\ge0.
$$
Por conservación y (4), $a(t)$ es no creciente, con
$$
    \mathbb E|\eta_0(t)-\xi_0(t)|=r_2-r_1+2a(t).
$$
Sea $h_0>0$ tan pequeño que las pendientes del compacto ampliado en $h_0$ sigan siendo interiores. Hay una constante $C$ uniforme tal que para $T\ge4$ y enteros $1\le N\le T/4$
$$
           \Gamma(a(T)\wedge h_0)
             \le C\sqrt{N/T}+\frac{C}{N}\,a(T/2).
 \tag{93}
$$
La función $\Gamma$ es no decreciente por convexidad. Es positiva en $(0,h_0]$. En efecto una igualdad a valor positivo daría un tramo afín de $v$ en el intervalo ampliado por ese valor, en contradicción con la unicidad del minimizador de $v(r)-cr$ para la pendiente $c$ del tramo. Se tiene $|c|<1$ porque los valores de $r$ son interiores a $(-r_*,r_*)$. En este intervalo toda subpendiente de $v$ es una dirección interior, por la monotonía de los pares duales y la existencia de direcciones interiores para pendientes a ambos lados.

## 2. Correcciones al tomar extremos después de una actualización

Sea $l(t)=\eta(t)\wedge\xi(t)$ y $u(t)=\eta(t)\vee\xi(t)$ en gradientes. Sus medias valen $r_1-a(t)$ y $r_2+a(t)$. En esta nota llamaremos $b_i(w)=\max(1,w_i,-w_{i+1})$ a la actividad del campo $w$. Sea $T_i$ la actualización en el par $i,i+1$. Por orden, justo en una marca, los dos vectores de corrección del par son no negativos,
$$
   e^-=(T_i\eta\wedge T_i\xi)-T_i l,\qquad
   e^+=T_i u-(T_i\eta\vee T_i\xi).
$$
Sus sumas de coordenadas son iguales a un mismo número $d_i\ge0$ por conservación. Sumando en la coordenada $i$ las actualizaciones de $\eta,\xi$ y comparando con las de $l,u$ se obtiene
$$
            |b_i(l)+b_i(u)-b_i(\eta)-b_i(\xi)|\le 2d_i .
$$
Al compensar los dos relojes que tocan una coordenada del mínimo y usar traslación, la parte de actualización $T_i l$ tiene cambio medio agregado nulo por conservación en el par. Las correcciones tienen media agregada $\mathbb E d_0$. Por lo tanto
$$
            \int_s^{s+L}\mathbb E d_0(t)\,dt=a(s)-a(s+L).
 \tag{94}
$$
Las funciones se evalúan antes de cada marca. En la integral de las esperanzas se toman edades deterministas. Las operaciones son integrables por los primeros momentos locales de 001 y 007.

Para $s$ fijo evolucionemos desde $l(s),u(s)$ con los mismos relojes posteriores y sin tomar de nuevo extremos, obteniendo $\widehat l(t),\widehat u(t)$ para $t\ge s$. Siempre $\widehat l(t)\le l(t)$ y $\widehat u(t)\ge u(t)$ por orden. Por conservación de las medias de las evoluciones ordinarias y las fórmulas de medias de $l,u$,
$$
 \mathbb E|l_i(t)-\widehat l_i(t)|
   =\mathbb E|u_i(t)-\widehat u_i(t)|=a(s)-a(t).
$$
La actividad tiene constante Lipschitz uno en norma uno del par. Aplicando (94) resulta para $L\ge1$
$$
 \begin{aligned}
 &\int_s^{s+L}\mathbb E[b_0(\widehat l(t))+b_0(\widehat u(t))]\,dt\\
 &\quad\le\int_s^{s+L}\mathbb E[b_0(\eta(t))+b_0(\xi(t))]\,dt
                       +6L[a(s)-a(s+L)] .
 \end{aligned}
 \tag{95}
$$
Aquí el costo de comparar las evoluciones ordinarias con los extremos actuales es a lo sumo $4L[a(s)-a(s+L)]$ y el del intercambio en cada marca es a lo sumo dos veces el lado derecho de (94).

## 3. De la comparación de flujos a la tasa

Separamos $[T/2,T]$ en $N$ bloques de largo $L=T/(2N)\ge2$. Por composición y Jensen en el perfil al inicio de cada bloque, el lado izquierdo de (95) está acotado por debajo por
$$
                    m_{r_1-a(s)}(L)+m_{r_2+a(s)}(L).
$$
Sólo se usa la media por traslación del perfil anclado, como en (37), y la independencia del ambiente del bloque. La función $r\mapsto m_r(L)$ es convexa. La suma no decrece con $a(s)$, luego se puede sustituir éste por $a(T)\wedge h_0$. Por (76) la cota inferior resultante es
$$
       L\big(v(r_1)+v(r_2)+\Gamma(a(T)\wedge h_0)\big)-C\sqrt L .
$$
Las integrales del primer término a la derecha de (95) se suman a las corrientes medias durante toda la media ventana. Para el equilibrio se conocen exactamente. Para la recta son $m_{r_i}(T)-m_{r_i}(T/2)$ y el redondeo cuesta a lo sumo dos por la comparación uniforme de alturas. Por (76), cada una se acota por $(T/2)v(r_i)+C\sqrt T$. Finalmente los errores de (95) suman a lo sumo $6L a(T/2)$ por telescopía. Se divide por $T/2$ y se obtiene (93).

## 4. Consecuencias uniformes y condicionales

Por primeros momentos uniformes $a(0)\le C$. Elegir $N$ del orden de $T^{1/3}$ da $\Gamma(a(T)\wedge h_0)\le C T^{-1/3}$. En particular $a(T)<h_0$ para $T$ grande uniformemente por compacidad y positividad de la brecha. Sea $h=a(T)$, supongamos $h>T^{-1/6}$ y elijamos $c_1\in\partial v(r_1)$ y $c_-\in\partial v(r_1-h/2)$. Por convexidad,
$$
       0\le c_1-c_-\le 2\Gamma(h)/h\le C T^{-1/6}.
$$
En efecto en el intervalo izquierdo de longitud $h/2$ de $[r_1-h,r_1]$ la derivada es a lo sumo $c_-$, y a la derecha de $r_2$ es al menos $c_1$. Todas las direcciones consideradas están en un compacto interior. Puesto que $R(c_1)-R(c_-)=h/2$, la estimación (13c) da sin hipótesis adicionales
$$
          a(T)\le C\,[\log\log(\mathrm e^{\mathrm e}+T)]^{-1/11}.
 \tag{96}
$$

Si $c_i\in\partial v(r_i)$ y $D=c_2-c_1>0$, se obtiene la cota más fuerte
$$
                   a(T)\le C D^{-3/2}(1+T)^{-1/2}.
 \tag{97}
$$
Para $T$ grande uniforme se tiene $\Gamma(a(T))\ge D a(T)$. En (93) tomamos $N=\lceil C_0/D\rceil$ con $C_0$ fijo grande, quedando
$$
         a(T)\le C' D^{-3/2} T^{-1/2}+\tfrac14 a(T/2)
$$
cuando $T\ge4N$ y supera ese umbral uniforme. Se itera, usando la cota $a(0)\le C$ en el rango restante, donde $D^{-3/2}(1+T)^{-1/2}$ está separado de cero pues $D\le2$ y el umbral combinado es $O(1+1/D)$. Esto prueba (97). El resultado vale incluso con $r_1=r_2$ si hay dos direcciones distintas de apoyo a esa pendiente. En ese caso es una afirmación bajo la hipótesis de cara, sin suponer que ella exista.

Más generalmente, si para algún $\kappa\ge1$ y $b>0$ se tiene $\Gamma(h)\ge b h^\kappa$ hasta $h_0$, entonces
$$
                a(T)\le C_b(1+T)^{-1/(3\kappa-1)} .
 \tag{98}
$$
Para que la constante sea uniforme aun si $\kappa\downarrow1$, seguimos el ajuste del dictamen de la primera versión. Para $\kappa=1$ se repite el cálculo anterior con $b$ en lugar de $D$. Para todos los $\kappa\ge1$ se puede tomar $N=\lceil A_b T^{(\kappa-1)/(3\kappa-1)}\rceil$ en (93) para $T$ grande, con umbral uniforme ya que el exponente es a lo sumo $1/3$. Con $\gamma=1/(3\kappa-1)\le1/2$, la inducción en bandas diádicas se cierra porque $a(T/2)\le M(T/2)^{-\gamma}$ da $a(T)^\kappa\le (C'_b+M/2)T^{-\gamma\kappa}$ eligiendo $A_b$ grande. Se puede tomar $M\ge\max(1,2C'_b)$ que cubra los tiempos iniciales. No se usa esta condición como un resultado probado para todas las pendientes.

Para dos copias de igual pendiente la distancia en primera media es $2a(T)$. Al comparar la recta con el equilibrio, la cota se transmite al flujo medio multiplicada por cuatro por la constante Lipschitz de la actividad. Para entradas enteras se acota también la probabilidad de desacuerdo en una arista y por unión el error de acoplamiento en un bloque finito. Las cotas sobre parejas se refieren a la misma realización de los relojes futuros.
