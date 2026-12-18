# 072 · El sesgo tiene la escala de la concentración logarítmica

14 de diciembre de 2026, versión 1. Modelo bilateral clásico con adhesión lateral, relojes ordinarios de Poisson de tasa uno en $\mathbb Z$. Usamos 001 v2 §1, 002 v2 §§1,4, 003b v2 §2, 010 v2 introducción, 012 v2 §§1,4, 013 v2 §§2–4, 015 v2 §§1–2 y 051 v1 §1. Se agrupan posiciones según el error respecto de una tangente y se prolonga el ganador de cada grupo. Las dos estimaciones de sesgo se cierran juntas, también en la vertical.

## 1. Enunciado

Sean $\ell(t)=\log(2+t)$, $B(t)=\sqrt{t/\ell(t)}$ y $t\ge2$. Para la recta de entrada $-ri$ y la semilla de valor cero en $x$ con $-\infty$ en el resto, se tiene
$$
 \begin{aligned}
     0\le t v(r)-m_r(t)&\le C B(t),\\
     \left|t g(c)-\mathbb E H^+_{0,t}(x,y)\right|&\le C B(t),
                         \qquad c=(y-x)/t .
 \end{aligned}
 \tag{441}
$$
Las cotas son uniformes en compactos de $|r|<r_*$ y de $c\in\mathcal I$ respectivamente. El piso es sólo al leer. Se tiene también en la segunda línea, con cualquier $p$ fijo entre $\sup |R(c)|$ del compacto y $r_*$,
$$
                0\le t g(c)-\mu_t^p(y-x)\le C B(t).
 \tag{442}
$$
Aquí $\mu_t^p(n)$ es la media del premio $P^p_{0,n}$ con entrada $-p|i|$ de 015. Por (67), (74), al centrar las tres lecturas por sus respectivos valores de forma el error en norma $a$ es $O_a(B(t))$ para todo $1\le a<\infty$. Los centros y los extremos de esas estimaciones son deterministas. No se toma la norma de un máximo sobre todos ellos.

Fijemos $0<b_0<b_1<b_2<p<r_*$ de modo que $b_0$ cubra en módulo los precios $r$ y $R(c)$ deseados. Los $c$ con $|R(c)|\le b_2$ forman un compacto interior de $\mathcal I$ por el orden de $R$. Escribimos
$$
    D(t,r)=t v(r)-m_r(t),\qquad
    E(t,n)=t g(n/t)-\mu_t^p(n).
$$
Ambas cantidades son no negativas y $O(\sqrt t)$ en los compactos indicados por (76) y (83). Por (73), en las mismas direcciones la media de $H^+$ difiere de la de $P^p$ a lo sumo en una constante.


## 2. Tamaño de los grupos y cambios de precio

Fijemos $\eta=1/256$, $\delta=1/16$. Tomemos $t$ grande, $B=B(t)$, $|r|\le b_2$ y $d\in\partial v(r)$. Todos los apoyos están en $(-1,1)$ con $R(d)=r$ por 002 y 003b. Consideremos
$$
    C_r(a)=v(r)-g(a)-ra,\qquad
    I_t(r)=\{a\in[-1,1]: C_r(a)\le B/t\},
       \qquad w=|I_t(r)|,\qquad h=B/(tw).
$$
El intervalo incluye todos los apoyos. Está en un compacto de $\mathcal I$ con $|R|<p$ uniformemente para $t$ grande, por compacidad y continuidad. Por (302) en un compacto algo mayor, para ciertas constantes $C,\gamma>0$,
$$
   \sup_{a\in I_t(r)} |R(a)-r|\le C\ell(t)^{-\gamma}.
 \tag{443}
$$
En efecto las dos secantes de $C_r$ a distancia $t^{-1/4}$ estiman $C_r'(a)=R(a)-r$ a error $O(\ell(t)^{-\gamma})$. Por no negatividad de $C_r$, la secante izquierda es a lo sumo $t^{1/4}B/t$ y la derecha al menos su opuesto. Esto prueba (443). Como $C_r$ crece de cero al nivel $B/t$ en el intervalo, $h\le C\ell(t)^{-\gamma}$ y $tw$ tiende a infinito. La misma cota de proximidad vale si $C_r(a)\le C'/\sqrt t$ con $C'$ fijo, por el mismo razonamiento.

Para ambos signos,
$$
              v(r\pm h)\le v(r)\pm d h+B/t.
 \tag{444}
$$
En el intervalo basta $h|a-d|\le B/t$. En cada lado exterior la convexidad da $C_r(a)\ge h|a-d|$ al comparar con el borde correspondiente. Esto implica (444) por dualidad.


En una losa de duración $s=t$ o $s=(1-\eta)t$ y destino $y$ pongamos
$$
                L(z)=H(z,y)+r(y-z).
$$
Agrupamos los $z$ por $j=\lfloor |y-z-sd|/(tw)\rfloor$, $j\ge0$, y dentro de cada nivel por intervalos $J$ de diámetro $\le\eta tw/2$. Bastan $C_\eta$ grupos por nivel. Se tiene simultáneamente
$$
         L(z)\le s v(r)-jB+(1+U)B,\qquad \|U\|_4\le C.
 \tag{445}
$$
En efecto se usa $W_s(r\pm h;y)$ para el signo del desvío, (444), $m_q(s)\le s v(q)$ y (71) en los dos precios. El $U$ puede tomarse no negativo. En adelante toda variable $U$ de error en unidades de $B$ tendrá cuarta norma uniformemente acotada. La concentración (67) o (74) centrada en la media proporciona ese control a duraciones $t,(1-\eta)t,\eta t$. También se admite un extremo elegido en otra losa independiente, usando la media condicional. Para errores $U_J$ por grupo, sin independencia mutua, se tiene
$$
        \mathbb E\sup_{j,J}(U_J-\delta j)^+\le C
 \tag{446}
$$
por la suma de las esperanzas, usando $\mathbb E(U_J-\delta j)^+\le C j^{-3}$ para $j\ge1$.

Denotemos por $E_*(t,r)$ el máximo de $E(\eta t,m)$ sobre los enteros $m$ con $m/(\eta t)\in I_t(r)$. En cada $J$ se puede elegir un sitio entero fijo $z_J$ de modo que simultáneamente para $z\in J$, $(z_J-z)/(\eta t)\in I_t(r)$. También se puede hacer una elección análoga con el signo opuesto. Basta trasladar el intervalo aprovechando $\eta tw/2\ge2$. Para esas prolongaciones de duración $\eta t$, el premio de semilla con piso o el penalizado, más $rm$ por su desplazamiento $m$, tiene media al menos
$$
                 \eta t v(r)-\eta B-E_*(t,r)-C .
 \tag{447}
$$
Esto usa $C_r(m/(\eta t))\le B/t$ y (73). La falta de acceso para la semilla cuesta $C e^{-d_1 t}$ por (10).


## 3. Dos tramos de recta

Tomemos una primera losa de duración $(1-\eta)t$ y una segunda de duración $t$ con destino $y$. Sea $A_z=W_{(1-\eta)t}(r;z)$ en la primera y sea $L(z)$ de (445) en la segunda, con máximo $W$ sobre $z$. Para cada grupo $J$,
$$
          \max_{z\in J}A_z
               \le m_r(t)-\eta t v(r)+E_*(t,r)+U_J B.
 \tag{448}
$$
Para verlo elegimos por la primera losa el primer $z$ que alcanza el máximo. Lo conectamos con el $z_J$ de (447) usando las primeras $\eta t$ unidades de la segunda losa. En acceso la suma de $A_z$ y el premio con la corrección de desplazamiento queda por debajo de $W_t(r;z_J)$ en el intervalo prolongado. La estimación de la lectura de llegada usa (67) sin condicionar y la de la conexión usa (447) y (74) condicionalmente en la primera losa. Si no hay acceso se añade a $U_J$ el coste de la desigualdad fallida en ese evento, dividido por $B$. Tiene cuarta norma acotada por Cauchy, (10) y el cono de 001, pues se maximiza a lo sumo sobre $O(t)$ destinos con momentos de orden ocho de crecimiento polinómico. No hace falta independencia entre las pruebas y el premio $W$.

Ahora $W-L(z)\ge0$ y por (445) y (67) también
$$
         W-L(z)\ge jB-D(t,r)-(1+U')B .
$$
Usamos esta segunda cota con peso $\delta$ y la primera con peso $1-\delta$. Por composición,
$$
  W_{(2-\eta)t}(r;y)
          =W+\max_z\{A_z-(W-L(z))\}.
$$
Insertando (448), tomando esperanza con (446) y reordenando,
$$
         (2-\delta)D(t,r)
               \le D((2-\eta)t,r)+E_*(t,r)+C B.
 \tag{449}
$$
La prolongación dentro de la segunda losa permite que las dos medias del lado izquierdo tengan exactamente la misma duración.


## 4. Volver de la recta a la semilla

Sea $c=n/t$ con $|R(c)|\le b_1$. Tomemos $r$ de módulo a lo sumo $p$ según 015 §1 de modo que
$$
          \mu_t^p(k)+r k\le\mu_t^p(n)+r n\qquad(k\in\mathbb Z).
$$
Se tiene $C_r(c)\le C/\sqrt t$. En efecto (83) da
$$
       t v(r)-C\sqrt t
               \le\mu_t^p(n)+r n\le t g(c)+r n.
$$
Para la primera cota se ensaya el entero más próximo a $t d$ para $d\in\partial v(r)$ y se usa la constante Lipschitz de $g_p$, con $g_p(d)+rd=v(r)$. Para la segunda usamos $g_p(c)=g(c)$. Como en (443) por secantes en $c$ se tiene $|R(c)-r|\le C\ell(t)^{-\gamma}$, en particular $|r|\le b_2$ a $t$ grande.

Trabajemos con $L(z)$ de (445) en la losa final de duración $(1-\eta)t$. En cada grupo elegimos un $z$ que lo maximice, medible por esa losa. Elegimos ahora el sitio fijo $x_J$ tal que $(z-x_J)/(\eta t)\in I_t(r)$ para todo el grupo. La composición da
$$
    L(z)+P^{p,\mathrm{in}}_{x_J,z}+r(z-x_J)
                      \le P^p_{x_J,y}+r(y-x_J).
$$
Aquí el premio con superíndice se toma en la primera losa de duración $\eta t$ y el otro en la duración $t$. Si no hay acceso en la losa final el máximo del grupo puede ser $-\infty$ y la cota es trivial. Por (447) y el soporte discreto anterior, con (67) para los dos términos penalizados,
$$
     \max_{z\in J} L(z)
         \le \mu_t^p(n)+rn-\eta t v(r)+E_*(t,r)+U_J B.
$$

Se da a esta cota peso $1-\delta$ y a (445) peso $\delta$. Tomamos el máximo y luego la esperanza. Por (446), redefiniendo $U_J$ si hace falta, obtenemos
$$
    (1-\delta)\big(E(t,n)+t C_r(c)\big)
             \le D((1-\eta)t,r)+(1-\delta)E_*(t,r)+C B.
 \tag{450}
$$
En efecto la media del máximo de los $L(z)$ es $m_r((1-\eta)t)$ y $t v(r)-\mu_t^p(n)-rn=E(t,n)+t C_r(c)$. Se conservó el signo favorable del último error de apoyo.

## 5. Contracción

Para $a\le b_1$, sea $M(t,a)$ el máximo de
$$
       \sup_{|r|\le a}\frac{D(t,r)}{B(t)},\qquad
         \frac34\sup_{\substack{|n|<t\\ |R(n/t)|\le a}}
                         \frac{E(t,n)}{B(t)}.
$$
Se permite evaluar también con $a\le b_2$ en el miembro derecho de las desigualdades. Por (443), la estimación del precio en §4 y (449)–(450), para $t$ suficientemente grande y $\xi(t)=C_0\ell(t)^{-\gamma}$ con $C_0$ fijo grande,
$$
   M(t,a)\le C+\kappa\!
      \max_{s\in\{(2-\eta)t,(1-\eta)t,\eta t\}}
                                  M(s,a+\xi(t)),
              \qquad \kappa=9/10 .
 \tag{451}
$$
En efecto la razón $B(\alpha t)/B(t)$ tiende a $\sqrt\alpha$ para cada factor fijo. Las sumas de coeficientes tienen límites
$$
     \frac{\sqrt{2-\eta}+(4/3)\sqrt\eta}{2-\delta},
                  \qquad
     \frac{3\sqrt{1-\eta}}{4(1-\delta)}+\sqrt\eta ,
$$
ambos menores que $9/10$.


Partimos de $M(T,b_0)$ e iteramos $N=\lceil10\log\ell(T)\rceil$ veces. Para $T$ grande todas las duraciones quedan en $[\sqrt T,T^2]$ y la suma de los ensanches en cualquier rama es $O(N\ell(T)^{-\gamma})=o(1)$. Así las entradas siguen bajo $b_1$. La estimación inicial de §1 da $M\le C\sqrt{\ell(T)}$ en las hojas. Por tanto
$$
        M(T,b_0)\le C/(1-\kappa)+C\kappa^N\sqrt{\ell(T)}
                         \le C'.
$$
Ajustando constantes a tiempos acotados y usando (73) se concluye (441)–(442), con uniformidad en los compactos fijados. El uso del ancho completo del intervalo $I_t(r)$ en §2 evita requerir que las anchuras a izquierda y derecha del apoyo sean comparables.
