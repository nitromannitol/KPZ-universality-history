# 144 · Un solo índice para los dos lados de una banda de precios

15 de diciembre de 2026, versión 1. Usamos BD bilateral clásico en la recta, con los mismos relojes de Poisson unitarios en cada retorno, bajo la ley ordinaria. Las fuentes de las notas 144 y 145 son la segunda adenda de revisiones/135.md V.2–V.9, su extensión revisiones/bandas_potencia.md §§1–7 y la adenda A–D de revisiones/control_potencia_previa.md con el cotejo en revisiones/control_potencia_abreviada.md. Incorporamos también la alternativa de 143 v1 sin el argumento de pares. Los precios son deterministas y se permiten compactos interiores con ampliaciones, como en 143.

Usamos los conos, forma y concentración de 001 y 002 v2, $R=-g'$ de 003b v2 §2, los márgenes de 009 v2 o de 128 v1 §§1–6 y las herramientas de equilibrio de 007 v2 §§1–2 y 128 v1 §2. Basta la existencia de una ley minimizante al precio consultado. En 145 se usa el argumento de franjas de 132 v1 §§2–4. Estas partes se encuentran también en la reconstrucción, capítulos 01–04. Daremos dos rutas de entrada con dependencias diferentes.

## 1. Las dos hipótesis que llevaremos a contradicción

Sea $U_p(h)$ la longitud del intervalo de velocidades de precio en $[p-h,p+h]$, incluyendo todos los apoyos. En compactos interiores se quieren excluir las siguientes posibilidades.

* **H.** Falla toda cota $U_p(h)\le C h^\alpha$ con $\alpha>0$ uniforme en el compacto. Para esta contradicción usaremos sólo el piso (524) de 082 v1 §7 además de los insumos comunes.
* **V.** No hay $C,\epsilon>0$ tales que $\operatorname{Var} W_T(p;0)\le C T^{1-\epsilon}$ uniformemente para $T\ge2$ desde la recta de precio $p$. En esta ruta se usa 143 v1, que no requiere (524). Incluye en particular la hipótesis del fallo en el solo plano.

En cualquiera de los dos casos existen precios $p$ variables y enteros $K\to\infty$ tales que
$$
                         U_p(2^{-K-1})\ge 2^{-o(K)}.
 \tag{1041}
$$
En H se toman exponentes positivos que tienden a cero y se amplía cada radio a la potencia diádica inmediata. Los radios pueden tender a cero pues las longitudes son $\le2$. En V se eligen $T\to\infty$ tales que $\operatorname{Var} W_T(p;0)\ge T^{1-o(1)}$ y se usa (1039). En esta ruta $2^{2K}=T^{1+o(1)}$.

Sea $d$ el punto medio del intervalo de velocidades de (1041), $q=R(d)$. Así $|p-q|\le 2^{-K-1}$ y $d\in\partial v(q)$. Fijamos $q,d$ mientras varía $k$ entre $K/4$ y $K$. Sea
$$
    [d-A_k^-,d+A_k^+]=\{x\in(-1,1): |R(x)-q|\le\beta_k\},
       \qquad \beta_k=2^{-k},\qquad a_k=\min(A_k^+,A_k^-).
 \tag{1042}
$$
Todos esos intervalos contienen al de (1041). Las dos longitudes son no crecientes y $2^{-o(K)}\le a_K\le a_k\le1$. El extremo en el sentido $\sigma$ es apoyo de $q+\sigma\beta_k$ por monotonía y continuidad de $R$. Todas las velocidades de los intervalos están en un compacto de $(-1,1)$. Para $x$ en la banda de índice $k$,
$$
                 0\le v(q)-qx-g(x)\le\beta_k|x-d|
$$
por integración de $R-q$. No se comparan los dos lados entre sí ni se supone unicidad de velocidades al precio dado.

## 2. Una primera fecha

Abreviamos $a=a_k$, $\beta=\beta_k$. Para un desplazamiento entero $|n-ds|\le as/2+2$ tomamos el máximo de semilla de cero a $n$ en duración $s$ con el recinto
$$
                    |X(u)-du|\le100as+5,\qquad 0\le u\le s.
$$
Si la prueba empieza en otro lugar, se trasladan tanto el origen como el recinto. Denotemos por $H_k^+(s,n)$ el máximo con piso cero sólo al final de la lectura. Con $\gamma=1/4$ ponemos

$$
 \begin{aligned}
       D_k(s,n)&=(s v(q)-qn-H_k^+(s,n))^+,\\
         F_k(t)&=1+\sup_{0<s\le t,\ |n-ds|\le as/2+2}\mathbb E D_k(s,n),\\
    \widehat F_k(t)&=t^\gamma\sup_{1\le s\le t}F_k(s)/s^\gamma\quad(t\ge1).
 \end{aligned}
$$
Para $s\ge C a^{-2}$ la falta de acceso restringido tiene probabilidad $\le C a^{-1}e^{-c as}$ y para $t\ge1$
$$
    \widehat F_k(t)\le C\left(a^{-4}t^\gamma+
                     \sqrt{(t/a)\log(2+t)}+\beta at\right).
 \tag{1043}
$$
En efecto se divide $s$ en $\lceil1/a\rceil$ tramos de duración $u$ con $as/2\le u\le as$ y se redondean los cortes de la recta de desplazamiento $n$. Cada velocidad difiere en $O(1/u)$ de $[d-a/2,d+a/2]$ con margen interior uniforme. Por (10) y el cono de radio $20u$ desde cada partida, salvo fallo $\le Ce^{-cu}$ hay acceso y la óptima queda en ese cono. El radio basta por la cota factorial de 001. Después de restar la recta de velocidad $d$ los tramos quedan en el recinto por $as/2+3+21u\le100as+5$.

El defecto ordinario con piso de cada tramo tiene media $\le C\sqrt{u\log(2+u)}+\beta a u+C$ por (10), integración con probabilidades truncadas por uno y Lipschitz de $g$ al redondear. En éxito se suman los defectos como cota superior. En fallo se paga $C(1+s)$, con contribución media $\le C a^{-4}$, cota que sirve también para $s<C a^{-2}$. Así se obtiene (1043) tomando los supremos ponderados.

Sea $\Lambda$ grande fija, que se fijará en 145 antes de tomar límites, y sea $t_k$ la primera potencia de dos $t\ge1$ con $\widehat F_k(t)\le\Lambda\beta at$. Uniformemente en $k$,
$$
                          \log_2 t_k=2k+o(K).
 \tag{1044}
$$
En efecto para $\Lambda>2C$ en (1043), hay cruce a más tardar en $2^{2k+\epsilon K}$ redondeado hacia arriba, para cualquier $\epsilon>0$ fijo y $K$ grande, pues $a^{-1}=2^{o(K)}$. En V el otro sentido es (1040).

Para H, como $t_k\ge1/(\Lambda\beta a)$, basta probar cuando $2^{K/6}\le t\le2^{4K}$ que
$$
                      F_k(t)\ge c\sqrt{at}/\log(2+t).
 \tag{1045}
$$
Sea $N=\lceil t^8\rceil$. Existe $i\in[N,2N)$ entero tal que desde la recta de precio $q$ el aumento de la media durante $[it,(i+1)t]$ es $\le tv(q)+1$. Al promediar y telescopar el error por arriba es $\le C\sqrt{Nt\log(2+Nt)}/N=o(1)$ por (9). Elegimos ese $i$ sin usar las marcas. En los sitios $n_\pm$ más próximos a $(d\pm a/2)t$ tomamos
$$
       Y_n=h_n^q((i+1)t)-h_0^q(it)+qn-tv(q).
$$
Tienen media $\le1$. En acceso ordinario desde cero la parte negativa se acota por $D_k(t,n)$ en la última losa, aun si no hay conexión restringida. Si falla el acceso ordinario basta esperar desde el sitio final, con coste polinómico en media del perfil anterior independiente del fallo exponencial. Así $\mathbb E|Y_n|\le1+2\mathbb E Y_n^-\le C+2F_k(t)$. La diferencia es un incremento espacial compensado a distancia $at+O(1)$ y edad $(i+1)t\asymp t^9$, en el rango de (524) porque $a\ge2^{-o(K)}$. Esto prueba (1045) por triangularidad. Evaluar en $t_k$ prueba (1044) también en H.

## 3. Una elección de índice y de duración

Sea $L_K=\sqrt{K/(1+\log(1/a_K))}\to\infty$. Tomemos un índice $k$ que maximice
$$
                  t_k\,2^{-7k/4}(A_k^+ A_k^-)^{L_K}
                   \qquad(K/4\le k\le K).
 \tag{1046}
$$
Por (1044) el logaritmo en base dos del objetivo es $k/4+o(K)$ uniformemente, de modo que $k/K\to1$. Para $l\ge1$ fijo, $k'=k-l$, escribamos
$$
 \begin{aligned}
 G_0&=\max_\sigma A_{k'}^\sigma/A_k^\sigma,\qquad
 G=a_{k'}/a,\qquad H=2^lG,\qquad t_0=\lceil8G\rceil t_{k'},\\
 &\hspace{18mm}t_k/t_{k'}\ge 2^{7l/4}G_0^{L_K}.
 \end{aligned}
 \tag{1047}
$$
La desigualdad sigue de (1046), pues cada razón de lados es al menos uno y el producto domina al máximo. Además $1\le G\le G_0$.

Sea $s_*=t_k/2$. Como $\widehat F_k(s_*)/s_*^\gamma>\Lambda\beta a s_*^{1-\gamma}=2^{k/2+o(K)}$, se puede escoger en la banda un par $t,n$ con $1\le t\le s_*$ y
$$
             \mathbb E D_k(t,n)/t^\gamma
                           \ge \widehat F_k(s_*)/(2s_*^\gamma).
$$
En efecto la constante en $F_k$ y las edades menores que uno sólo aportan una constante al supremo de cocientes, y al tomar primero el supremo en edades anteriores a $s$ el divisor $s^\gamma$ sólo crece. Escribimos $Q=F_k(t)$. Se tiene
$$
 \begin{aligned}
      \mathbb E D_k(t,n)&\ge Q/3,&
      F_k(u)&\le4Q(u/t)^\gamma\qquad(1\le u\le t),\\
      Q&\ge(\Lambda/2)\beta a s_*^{3/4}t^{1/4},&
        t&=2^{2k+o(K)},\quad Q=2^{k+o(K)}.
 \end{aligned}
 \tag{1048}
$$

Las primeras estimaciones se leen de la elección y la definición de la envolvente. Si $t\le2^{2k-\epsilon K}$ para algún $\epsilon>0$ fijo, (1043) dividido por $t^\gamma$ sería despreciable frente al umbral elegido, imposible. Esto da la escala de $t$ y después la de $Q$ por ambas cotas. El techo de $F_k$ en (1048) sirve incluso hasta $u=1/M$ para $M=2^{o(K)}$ porque $Q/(Mt)^{1/4}\to\infty$ y $F_k(1)$ es acotado.

## 4. Transferir el techo de la fecha anterior

Para todo $M\ge1$ con $M=2^{o(K)}$,
$$
        F_k(u)\le C\Lambda H\beta a\big(u+t_0^{3/4}u^{1/4}\big)
                              \qquad(1/M\le u\le t).
 \tag{1049}
$$
Para cada duración $z\le u$ y desplazamiento de la definición de $F_k$, tomemos
$$
          J=\max\{\lceil8G\rceil,\lceil z/t_{k'}\rceil\},\qquad
                 b=z/J,\qquad a'=a_{k'} .
$$
Se interpola linealmente el desplazamiento y se redondean los cortes a enteros más próximos. Cada incremento difiere de $db$ en $\le ab/2+2/J+1\le a'b/2+2$. Cada partida corregida se aparta de cero a lo sumo $az/2+3$. El recinto de una parte alrededor de su partida añade $100a'b+5\le12.5az+5$ y cabe en el recinto original si $z\ge C a^{-3}$.

En este rango, cuando $J=\lceil8G\rceil$ se tiene $b\ge za/(9a')\ge(C/9)(a')^{-2}$. Así los accesos restringidos fallan con coste en primera media
$$
              \le C'(1+z)J(a')^{-1}e^{-c az}\le C''a^{-6}.
$$
En la otra alternativa $b\ge t_{k'}/2$ y el coste es $o(1)$ uniformemente, pues $a't_{k'}=2^{2k+o(K)}$ y $J\le C t$. Para $z<C a^{-3}$ basta el coste crudo $C(1+z)$.

En éxito de las conexiones, para $z$ en el rango grande, se suman los defectos de las partes. Por el cruce de $k'$ y $1\le b\le t_{k'}$, el coste medio es a lo sumo
$$
    JF_{k'}(b)\le\Lambda H\beta a (J t_{k'})^{3/4}z^{1/4},
                          \qquad Jt_{k'}\le t_0+2z .
$$
Se toma el supremo y se absorben $1+Ca^{-6}$ pues $\beta a t_0^{3/4} M^{-1/4}=2^{k/2+o(K)}$. Esto da (1049) con $C$ independiente de $l$ fijo para $K$ suficientemente grande.

Hay dos posibilidades al extraer subsucesión.

* **Cambio apreciable.** Para algún $l$ fijo se tiene $G_0\ge1+\epsilon_0$ a lo largo de una subsucesión, con $\epsilon_0>0$ fijo. Usamos ese $l$.
* **Estabilidad.** Para todo $l$ fijo $G_0\to1$. Elegimos $l$ fijo suficientemente grande, y por diagonal $J_K\to\infty$, $J_K\le\sqrt K$ tal que $A_{k-J_K}^\sigma/A_k^\sigma\to1$ para ambos signos.

Aplicando (1049) en $t$, la razón de la contribución del segundo sumando a $Q$ por (1048) es a lo sumo
$$
          C H(t_0/s_*)^{3/4}
                 \le C' 2^{-5l/16} G^{7/4} G_0^{-3L_K/4}
$$
por (1047). En el primer caso tiende a cero. En el segundo el límite superior es tan pequeño como se quiera con la elección de $l$. Absorbiendo y usando (1048),
$$
          Q\le C\Lambda H\beta a t,\qquad
                  t\ge c s_* H^{-4/3}.
 \tag{1050}
$$
Definamos $P=t/t_0$ en el primer caso y $P=2^{J_K}-1$ en el segundo. En el primero $P\ge c_l G^{-7/3}G_0^{L_K}$ por (1047) y (1050). Por tanto en los dos casos
$$
                   P\to\infty,\quad P=2^{o(K)},\quad H=P^{o(1)} .
 \tag{1051}
$$
En estabilidad $H$ queda incluso acotado y no se requiere comparar $P$ con $t/t_0$.


## 5. Construir los tramos de ensayo

Fijemos $0<\delta<1/100$. Elegiremos uno o dos tramos, de duraciones $s_i$ con velocidad $e_i\in\partial v(r_i)$, $|r_i-q|\le3\beta/2$, y para cada uno un vecino de precio $r_i+\sigma_i\kappa$ en sentido $\sigma_i=\pm1$. Sea
$$
             \epsilon_i=
       \frac{v(r_i+\sigma_i\kappa)-v(r_i)-\sigma_i\kappa e_i}{\kappa}.
$$
Pedimos las condiciones
$$
 \begin{aligned}
    \sum_i s_i&=(1-3\delta)t,\qquad s_i\ge c_\delta at ,\\
     \left|\sum_i(e_i-d)s_i-(n-dt)\right|&\le\delta at/10,\\
    \sum_i|e_i-d|s_i&\le4at,\qquad \epsilon_i s_i=o(at).
 \end{aligned}
 \tag{1052}
$$
Sea $x=(n-dt)/((1-3\delta)t)$, con $|x|\le0.6a$ por la banda y $at\to\infty$.

En el caso de cambio apreciable tomamos $\kappa=\beta P^{-1/4}$. En cada zona exterior $\beta<\sigma(r-q)<3\beta/2$ caben al menos $c P^{1/4}$ intervalos cerrados disjuntos de precio de radio $\kappa$. Por el orden de los apoyos, la suma de los diámetros de sus intervalos de velocidades es $\le A_{k'}^\sigma\le G_0 A_k^\sigma$. Elegimos uno con diámetro $\le C G_0 A_k^\sigma P^{-1/4}$. En la zona central $\beta/4<\sigma_0(r-q)<\beta/2$ del lado corto $A_k^{\sigma_0}=a$ hacemos lo mismo, con diámetro $\le C a P^{-1/4}$. Se usan los precios centrales de los intervalos escogidos y cualquier sentido hacia el vecino. Los diámetros acotan los correspondientes $\epsilon_i$ por convexidad. Cada apoyo exterior $e_\sigma$ cumple $\sigma(e_\sigma-d)\ge A_k^\sigma$, y uno central $e_0$ cumple $|e_0-d|\le a$.

Interpolemos $x$ entre $e_0-d$ y $e_\sigma-d$ con $\sigma$ el signo de $x-(e_0-d)$, usando sólo el centro si hay igualdad. Con las fracciones de tiempo correspondientes, la suma de desplazamientos en módulo es $\le(|x|+2|e_0-d|)t\le3at$. Si un ensayo dura menos de $\delta at/100$ lo fundimos con el otro usando sólo la velocidad del segundo. El desplazamiento y la suma de módulos cambian en $\le\delta at/50$. Para un exterior que se usa se tiene ahora $A_k^\sigma s_i\le4at$, de modo que $\epsilon_i s_i\le C G_0 P^{-1/4}at=o(at)$ por (1047) y (1050) en el caso de cambio apreciable. Para el centro basta $s_i\le t$. Así se cumple (1052).

En estabilidad tomamos $\kappa=\beta P$, $r_\sigma=q+\sigma\beta$ y $e_\sigma=d+\sigma A_k^\sigma$ con el vecino hacia el exterior. Interpolamos $x$ entre los dos desplazamientos $e_\sigma-d$. Cada fracción de tiempo es $\ge0.4a/(A_k^++A_k^-)\ge0.2a$. El desplazamiento en módulo del lado corto es $\le at$ y el del otro es $\le at+|n-dt|\le2at$. Los precios vecinos quedan en la banda de índice $k-J_K$. Así $\epsilon_i\le A_{k-J_K}^\sigma-A_k^\sigma=o(A_k^\sigma)$. Esto prueba (1052) también aquí.

## 6. Costes de la subdivisión

Para cualquiera de esos ensayos escribimos $s=s_i$, $y=t/s\ge1$ y
$$
 \begin{aligned}
  D_*&=\max_{r\in\{r_i,r_i+\sigma_i\kappa\}}
                 \{v(r)-v(q)-(r-q)d+|r-q|a\},\\
       M&=\lceil P y^{1/3}\rceil,\qquad
       E=\kappa at\,P^{-1/8}y^{-1/6}.
 \end{aligned}
$$
Tenemos $M=2^{o(K)}$ y $E=2^{k+o(K)}\ge s^{1/4}$ porque $y\le C_\delta/a$. Afirmamos
$$
       \sqrt M F_k(u/M)+(u/\sqrt M)D_*
                       \le E(u/s)^{1/4}\qquad(1\le u\le s).
 \tag{1053}
$$

En primer lugar $sD_*\le C(\beta+\kappa)at$. En efecto, evaluando $v(q)$ en $e_i$, el defecto en $r_i$ respecto de la tangente de pendiente $d$ es $\le |r_i-q||e_i-d|$. Al pasar al vecino se añade a lo sumo $\kappa(|e_i-d|+\epsilon_i)$. Se aplica (1052) y el término por el radio $a$ cuesta a lo sumo $(3\beta/2+\kappa)as$. Dividiendo por $\kappa at(u/s)^{1/4}$, la contribución de la inclinación en (1053) es
$$
                \le C(1+\beta/\kappa)P^{-1/2}y^{-1/6}.
$$

En el caso de cambio apreciable (1049) y $t_0=t/P$ dan
$$
 \begin{aligned}
 \frac{\sqrt M F_k(u/M)}{\kappa at(u/s)^{1/4}}
   &\le C\Lambda H\frac\beta\kappa
       \left(\frac{1}{y\sqrt M}+P^{-3/4}M^{1/4}y^{-1/4}\right)\\
   &\le C'\Lambda H P^{-1/4}y^{-1/6}.
 \end{aligned}
$$
En estabilidad basta el techo de (1048) hasta $1/M$ y (1050). El mismo cociente se acota por
$$
            C\frac Q{\kappa at}M^{1/4}y^{-1/4}
                       \le C'\Lambda H P^{-3/4}y^{-1/6}.
$$
Por (1051) la suma es en ambas ramas $\le P^{-1/8}y^{-1/6}$ para $K$ grande, como se afirmaba. Además
$$
       \frac{E}{\kappa at}\big(1+\log(Mt/s)\big)
                  \le C P^{-1/8}(1+\log P)=o(1)
 \tag{1054}
$$
porque $y^{-1/6}\log y$ está acotado para $y\ge1$. Esto permite cobrar el máximo sobre todos los cortes del ensayo incluso cuando $s/t\to0$.

