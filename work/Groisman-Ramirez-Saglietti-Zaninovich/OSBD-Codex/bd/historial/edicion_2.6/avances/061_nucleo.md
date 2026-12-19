# 061 · Cuatro variables a escala de altura sin logaritmos

14 de diciembre de 2026, versión 1. BD bilateral de adhesión lateral, tasa uno y ley ordinaria de los relojes en la recta. Una semilla de valor cero, inaccesibilidad en el resto, lectura con piso cero. Usamos 001 v2 §§1–3, 002 v2 §4, 007 v2, 038 v1 §1, 047 y 048 v1, 055 v1 §4 y 056 v1 §§1–4. El refinamiento por duplicación unilateral retoma la adenda B del dictamen de 047.

## 1. Resultado

Mantengamos las hipótesis y la notación de 056, con (282) en $r\ne0$ y los márgenes allí indicados. Sean $c=v'(r)$,
$$
 \begin{aligned}
   \theta&=1/(2+\alpha),\qquad \beta_0=1/(2(1+\alpha)),\\
   B_a&=(C_0 a)^\theta,\quad h_a=1/B_a,\quad
   Q_a=B_a/\delta_a,\qquad D_a=\delta_a/h_a\ge1,
 \end{aligned}
$$
con $\delta_a$ la raíz mayor de 056 §2 en módulo. Abreviamos $B=B_T,h=h_T,\delta=\delta_T,Q=Q_T,D=D_T$. Con el único ambiente, coordenadas $P=(s,t,i,j)$, campo $V$ y distancias de 048 §1, definimos $\mathcal D_T$ tomando $0\le s,t\le T/8$ y $|i|,|j|\le\epsilon_1 Q$. El desplazamiento inicial de referencia dista de $cT$ a lo sumo uno. Entonces para $m\ge1$, $0<\zeta<1/2$ y $0<\gamma<\beta_0$,
$$
 \left\|\sup_{P\in\mathcal D_T}|V(P)|\right\|_m+
 \left\|\sup_{P,P'\in\mathcal D_T}
       \frac{|V(P)-V(P')|}{d_t(P,P')^\gamma+d_x(P,P')^\zeta}
                                      \right\|_m
                          \le C_{m,\gamma,\zeta} B .
 \tag{368}
$$
Hay acceso simultáneo salvo fallo $\le C e^{-d T}$. Las interpolaciones de $V/B$ de 048 §5 son ajustadas en la norma uniforme. Para Lebesgue casi toda pendiente interior se tiene así escala $T^{1/3}$ y exponente temporal menor que $1/4$.

Se admite $\gamma<\theta$ cuando $D$ está acotado y también cuando se cumple la condición de duplicación siguiente para ambos signos y algún $s_*>0$, $C_d<\infty$,
$$
 \begin{aligned}
     \rho_\sigma(l)&=v(r+\sigma l)-v(r)-\sigma c l,\\
     \rho_\sigma(2l)&\le C_d\rho_\sigma(l)
                         \qquad(0<l\le s_*,\ \sigma=\pm1).
 \end{aligned}
 \tag{369}
$$
Las constantes dependen de las cotas supuestas. En cambio $\epsilon_1>0$ se puede tomar numérica aumentando el umbral de $T$. En particular se permite aumentar $C_0$ sin reducir $\epsilon_1$.

## 2. Comparadores de un incremento temporal

Para la orientación directa o la traspuesta usamos $(p,c_0)=(r,c)$ o $(-r,-c)$ y la pareja $K_t,K_w$ de 047 §1 con $u=t-w$ y $y'=y-k$. Para $T/2\le w\le t\le 3T/2$, $|y-x-c_0t|\le\epsilon Q$ y $|k-c_0u|\le2$, probaremos
$$
 \begin{aligned}
       Y&=K_t^+(x,y)-K_w^+(x,y')-uv(p)+pk,\\
       \|Y\|_m&\le C_m B((1+u)/T)^{\beta_0}.
 \end{aligned}
 \tag{370}
$$
En los dos casos adicionales del §1 probaremos $\|Y\|_m\le C_m B_{1+u}$. Por comparabilidad de niveles y convexidad de los errores, los cocientes de los radios $Q_a/Q$ para $a/T\in[1/3,2]$ están entre dos constantes numéricas. Esto también se ve directamente como en (354).

Tomemos $1\le A\le T^{1/100}$, y en los dos lados del precio $p$ apliquemos la elección de 047 §2 con $B,h$ de esta nota. Para un lado $\sigma$ escribamos $\rho(l)=v(p+\sigma l)-v(p)-\sigma c_0 l$. Si $b_j=2^j A$, $\rho(\lambda_j)=b_jB/T$ y $s_j=A^2 h/b_j$, el primer $j$ con $\lambda_{j+1}-\lambda_j\ge s_j$ da
$$
            q=p+\sigma\lambda,\quad \lambda=\lambda_j+s_j/2,
                \quad H=s_j/(8A),\quad b=b_j .
$$
La prueba de (284) sólo usa $\rho(h)\le B/T=C_0 h^{1+\alpha}$ para la primera raíz, el coste $1/h=B$ para el paso, y la comparación por secantes. Da
$$
 \begin{aligned}
   h\le\lambda_0\le\lambda\le\lambda_0+2Ah,\quad
       &\lambda_0\le A\delta,\qquad A\le b\le C A^2 D^{\alpha/2},\\
   bB/T\le\rho(\lambda)\le2bB/T,\quad
       &1/H+TH\mu([q-H,q+H])\le C b B/A .
 \end{aligned}
 \tag{371}
$$
En particular $H=Ah/(8b)\ge c h^{1+\alpha/2}/A\ge4/T$ por $D\le1/h$. Para $c_q\in\partial v(q)$ se tiene $|c_q-c_0|\le C bB/(T s_j)$ por la misma secante.

Como $|q-p|+H\le4A\delta\le T^{-1/10}$ a $T$ grande, el equilibrio $P^q$ de 047 §3 cumple (285) salvo fallo $\le C_m A^{-m}$ para todo orden fijo. Detallamos las sustituciones. Se usa (335) con paso $H$ y horizonte $2T$ en lugar de (182), a coste $C_m bB/A$. Cambiar la referencia en el perfil inicial cuesta en norma $m$, por (333),
$$
      C_m\sqrt{1+Q+T|c_q-c_0|}\le C'_m bB/A .
$$
En la comparación del lado equivocado con la recta a precio $p$ basta la distancia $12T$ por el cono, añadiendo un fallo exponencial. El máximo con descuento $\lambda$ cuesta $C_m/\lambda\le C_m B$ por la suma de 056 §3 con $\lambda\ge h$, usando (333) hasta $24T$. Todas las comparaciones espaciales de orden polinómico en $T$ en este argumento usan (333) con horizonte $T^6$ y exponente de proximidad $1/100$. Para la orientación traspuesta se pasa a los tres sitios de (220) como en 047 §3. La separación de centros para los dos sentidos sigue siendo $\ge bB/4$ por $\lambda\le3b\delta$, ajustando $\epsilon$ numéricamente. Esto prueba la afirmación incluso con las ampliaciones de 047 §3 a $w,t\in[T/3,2T]$, $u\le T$ y $|k-c_0u|\le3$. En el éxito se dispone de ambas comparaciones (286).

## 3. Dos escalas para el precio del intervalo corto

Sea $u_0\le u\le T$, con $u_0$ grande fijo y $l=T/u$. En el primer procedimiento de 047 §4 usamos en $q$ el paso
$$
              h'=\min(h_u,h\sqrt{l/D^\alpha})
                 =\min(h_u,(C_0 u\delta^\alpha)^{-1/2}).
$$
Se tiene $h'\ge4/u$ y $h'+|q-p|\le u^{-1/12}$ eligiendo $u_0$ suficientemente grande. Por (335) a horizonte $u$ y por (282) la norma $m$ del error de tránsito, a velocidad $c_q$, está acotada por
$$
        C_m(1/h'+ u h' \mu([q-h',q+h']))
                       \le C'_m A(B_u+B\sqrt{D^\alpha/l}).
$$
La segunda línea de (286) necesita también el cambio de referencia de velocidad, de coste $\le C_m\sqrt{1+u C_0(3A\delta)^\alpha}$ por (333) y (282). Se incluyen las dos actividades de la traspuesta, de norma acotada uniformemente. El término de centro es a lo sumo $C A^2(1+B D^{\alpha/2}/l)$ por (371). Por tanto para $D\le l^{1/(1+\alpha)}$ se obtiene el coste $C_m A^2 B l^{-\beta_0}$. Si $D$ está acotado se obtiene $C_m A^2 B_u$ para todo $l$ porque $B/\sqrt l\le B_u$.

Para $D>l^{1/(1+\alpha)}$ usamos la primera línea de (286). Salvo fallo $\le C_m A^{-m}$ todos los óptimos accesibles de la pareja larga pasan a duración $w$ por sitios $i$ con $|i-y'|\le C A Q$. En efecto el argumento con el precio a media raíz en 056 §4 da esa cota usando (339) con umbral $A B$ y (335) con parámetro $C A B/B'$. El cambio de velocidad y el cambio de extremo que centra el tubo en la traspuesta cuestan $O(Q)$. En ese radio la oscilación respecto de la pendiente $q$ en el perfil final de duración $w$ cuesta $C_m\sqrt{A Q}=C_m\sqrt A\,B/\sqrt D$ por (333) y, en la traspuesta, (220).

Para el sufijo de duración $u$ pongamos $H'=h\sqrt D$. Si $\lambda_0<4H'$ usamos $z=p$ y paso $h_u$. En el otro caso usamos $z=p+\sigma(\lambda_0-2H')$ y paso $H'$. En este caso
$$
       uH'>T h D^{-1/2-\alpha}\ge T h^{3/2+\alpha}\to\infty,
 \qquad |z-p|+H'\le A\delta\le u^{-1/12}.
$$
La masa en el intervalo de este último paso es $\le C A B/(T H')$ por la secante hacia $\lambda_0$. Así (335) da (288) con coste $C_m(B_u+B/\sqrt D+A B/l)$ en los dos casos, también tras aplicar (220) a la recta en la traspuesta. La sustitución del precio para el desplazamiento $i-y'$ cuesta a lo sumo
$$
                 C A Q |q-z|\le C A Q(2A h+4H')
                                    \le C' A^2 B/\sqrt D .
$$
El centro cuesta $C(1+A B/l)$ adicional. Como $D^{-1/2}<l^{-\beta_0}$, se ha probado (287) en las escalas presentes para todos los rangos de $D$.

La parte negativa de $Y$ tiene coste $C_m B_u$ concatenando el tramo corto como en 047 §5 con (339). En efecto, en fallo de ese acceso, si $u>\epsilon Q$ usamos la cota cruda de norma doble $C_m T$ y la probabilidad exponencial en $u$, con $Q\ge T^{1/3}$. Si $u\le\epsilon Q$ usamos espera y (340) a duración $w$ con las dos posiciones de destino separadas a lo sumo por $u+3$, de coste $C_m(1+u)$ en norma doble. Al multiplicar por la raíz de la probabilidad de fallo se obtiene una constante. El fallo de los accesos largos se controla por el cono y (10).

En los costes positivos se aplica Markov a orden arbitrario y se integra hasta $A=T^{1/100}$ como en 047 §4, usando la cota cruda y Cauchy para el fallo en el extremo. Las duraciones $u<u_0$ se cubren por diferencia de dos incrementos de longitud entre $u_0$ y $2u_0$ como en 047 §5 con los márgenes del §2. Esto demuestra (370) y el refinamiento para $D$ acotado.

## 4. Duplicación y paso al supremo

Bajo (369), para $\kappa=\max(2,\log_2 C_d)$ y $u_0\le u\le T$ se tiene
$$
    \sup_{|z-q|\le3h_u}\{v(z)-v(p)-c_0(z-p)\}
                             \le C A^\kappa B_u/u .
 \tag{372}
$$
Si $\lambda<3h_u$ se usa (282) en $p$ hasta $6h_u$. En el otro caso todos los puntos están en un mismo semieje. Sea $\delta_\sigma$ la raíz en ese semieje para $p$ a nivel $B/T$. Como $\rho(A\delta_\sigma)\ge A B/T$, vale $\lambda\le3A\delta_\sigma$. En $s'=\max(h_u,\delta_\sigma)$ la cota para el error es $B_u/u$ por (282) y $B/T\le B_u/u$. Si hace falta se duplica hasta alcanzar $\lambda+3h_u\le6A s'$. La última longitud antes de duplicar es menor que $3 T^{1/100}\delta+3h_{u_0}$ y se puede usar (369) por elección de $u_0$ y luego de $T$, también por reflexión. Queda (372).

En $|z-q|\le h_u$ las pendientes laterales de $v$ distan de $c_0$ a lo sumo $C A^\kappa B_u/(u h_u)$ por secantes de longitud $h_u$. De (335) a precio $q$ con paso $h_u$ resulta un coste $C_m A^\kappa B_u$ a duración $u$. El cambio de referencia por (333) cuesta $C_m\sqrt{1+A^\kappa B_u/h_u}\le C'_m A^{\kappa/2} B_u$. El cambio de centro se estima por (372). Usamos entonces la segunda línea de (286) y la misma integración del §3. Esto justifica la mejora adicional de (370).

Para concluir, en la malla de 048 §3 se usa (370) en lugar de (283) y (340) en lugar de (214). Se admiten los márgenes con $\epsilon_1$ numérica por la comparación de radios de §2 y los márgenes numéricos de (339) y (340). En el nivel $j$ con los cuatro exponentes $a_e$ de esa malla, la norma $q$ de la máxima oscilación vecina queda acotada por
$$
         C_q B\,2^{-j(\min(\beta_0/\gamma',1/(2\zeta'))
                                          -q^{-1}\sum_e 1/a_e)}.
$$
Se suma con peso $2^j$ para $q$ grande. En las celdas temporales, los cambios de hasta cuatro sitios siguen teniendo coste $C_m$ por (340). El coste del máximo entre las esquinas de comparación de 048 §4 es así $C_q B T^{4/q-\beta_0}$, pues $B T^{-\beta_0}\ge1$ y $Q\le T$ a $T$ grande. Se escoge $4/q<\beta_0-\gamma$. Para la mejora se hace lo mismo sustituyendo $\beta_0$ por $\theta$. La acotación del ancla por (339), el acceso por (10) y la interpolación de 048 §5 terminan la prueba de (368) y del ajuste.
