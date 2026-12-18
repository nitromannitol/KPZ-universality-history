# 089 · Orden de la varianza y no degeneración en escalas adaptadas

15 de diciembre de 2026, versión 1. BD bilateral clásico en $\mathbb Z$, con adhesión lateral, retornos en el mismo ambiente y relojes independientes de Poisson de tasa uno. Las pendientes, los tiempos reales y los extremos de las lecturas son deterministas. En la lectura estacionaria la ley minimizante es independiente de todos los relojes de la losa. No hay condicionamiento en el camino elegido.

Se usan 001 v2 §§1–4, 002 v2 §4, 007 v2 §§1–2, 010 v2 §§1–2, 013 v2 §2, 015 v2 §1, 032 v1 §2, 046 v1 §1, 085 v1 §6, 086 v1 §13, 087 v1 §§1–3 y 088 v1 §§1, 2 y 6. El punto de partida es la fijación de revisiones/fijacion_fpp.md v1, con la adenda de revisiones/potencia_angular.md del 15 de diciembre. La fijación y la suma por partes tienen como antecedente [Fluctuations and curvature in planar first-passage percolation, líneas 1395–1482](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T145302Z/planar.tex). Aquí el precio terminal, la regla de pares y la ganancia de la marca de cambio permiten trabajar con un radio fijo de localización. La asociación se aplica tanto al pasar de un rectángulo a un solo par como al maximizar sobre orígenes.

## 1. Tres lecturas

Sea $q$ en un compacto $K\Subset(-r_*,r_*)$, $c=c(q)=v'(q)$ y $A_0$ fijo no negativo. Admitimos ampliaciones compactas con margen y sus reflexiones. Usamos (620), en la notación
$$
       h=h_T(q),\quad B=1/h,\quad L=B^2=T U(q,h).
$$
Para $T$ suficientemente grande consideremos cualquiera de las lecturas $Y$ siguientes.
* La semilla $H^+_{0,T}(x,y)+q(y-x)$ para $|y-x-cT|\le A_0 L$.
* La recta $W_T(q;y)$, en particular el plano $B_T$ cuando $q=0,y=0$.
* El tránsito en equilibrio $h_y(T)-h_{x_0}(0)+q(y-x_0)$ con $x_0=y-\lfloor cT\rfloor$.

Escribimos $\mathcal G$ para la información de entrada, trivial en los dos primeros casos. Hay constantes uniformes tales que
$$
 \begin{aligned}
  \|Y-Tv(q)\|_p &\le C_{p,A_0} B &&(1\le p<\infty),\\
  \inf_{b\ \mathcal G\text{-medible}}\mathbb E|Y-b|
        &\ge d_{A_0} B,\\
  d_{A_0}^2 B^2\le\mathbb E\operatorname{Var}(Y\mid\mathcal G)
        &\le\operatorname{Var}Y\le C_{A_0}B^2 .
 \end{aligned}
 \tag{622}
$$
También para toda $\gamma>0$ fija se tiene en un conjunto de entradas de probabilidad $\ge1-\gamma$
$$
      \inf_{s\in\mathbb R}\mathbb E(|Y-s|\mid\mathcal G)
                                  \ge d_{A_0,\gamma} B .
 \tag{623}
$$
La esperanza se calcula integrando los relojes con la entrada fija. Para la semilla se aplica el piso cero sólo al leer. Se puede usar como centro $Tg((y-x)/T)$ para la altura de semilla sin la corrección afín. En efecto por (619)–(621) la diferencia de centros, compensado el término lineal, es $O_{A_0}(B)$.

Primero, uniformemente,
$$
 \begin{aligned}
   U(q,s)&\ge d s^2 &&(0<s\le s_0),\\
   d T^{1/4}\le B &\le C T^{1/(2+\alpha)},\qquad L=o(T).
 \end{aligned}
 \tag{624}
$$
La cota superior es de 088. Las escalas divergen uniformemente. En (609) con paso $h$ se cumplen las condiciones de radio para $T$ grande y se tiene coste $2B$ y radio $2L$. Esto ya prueba la primera línea de (622) para recta y equilibrio. El argumento de (183) da $C B^2\ge d T/L$ para la recta. En efecto, con probabilidad al menos $1/2$ toda óptima se queda a distancia $\le C L$ de su característica. El conteo compensado en esa franja determinista tiene varianza $\le C T L$ y su covarianza con la lectura es $\ge T/2$ por Mecke. A cada instante fuera de las marcas una inserción en el sitio de la ruta gana al menos uno y todas las otras inserciones tienen ganancia no negativa. Cauchy da la desigualdad. Por tanto $B^4\ge d T$, y usando $T=1/(s^2 U(q,s))$ se obtiene la primera línea de (624). La elección vale para todo radio pequeño, pues $T$ es real.

## 2. Dos pendientes móviles

Escribimos $H_T=H_{0,T}$ y
$$
    Z_T(x,y)=H_T^+(x,y)+q(y-x).
$$
Además de la cota superior de (622) probaremos para $|y-x-cT|\le A_0 L$ y $1\le l\le L$ que
$$
 \begin{aligned}
  &\left\|\max_{|i-x|\le l}|Z_T(i,y)-Z_T(x,y)|\right\|_p\\
  &\qquad +\left\|\max_{|j-y|\le l}|Z_T(x,j)-Z_T(x,y)|\right\|_p
                                       \le C_{p,A_0}\sqrt l .
 \end{aligned}
 \tag{625}
$$

Para $b_0\le b\le T^{1/10}$, sea $q'=q\pm bh$ y $u_b=U(q,bh)$. Todos los precios se mantienen en la ampliación por (624). De (612), (614) y (619),
$$
 \begin{aligned}
  |c(q')-c|&\ge d u_b,\qquad u_b\ge d b^\alpha U(q,h),\\
  U(q',h)&\le C b^{-\alpha}U(q',bh)\le C' b^{-\alpha}u_b .
 \end{aligned}
 \tag{626}
$$
La última comparación usa la inclusión en el intervalo de centro $q$ y radio $2bh$ y duplicación. Aplicando (609) a $q'$ con paso **$h$**, el radio cuesta
$$
               L+T U(q',h)\le C b^{-\alpha}T u_b .
$$
Por ello, si $T-L\le t\le T$ y $|y'-x'-ct|\le(A_0+6)L$, todo óptimo desde la recta a precio $q'$ hacia $y'$ nace en un $i$ con $(q'-q)(i-x')<0$, salvo probabilidad $\le C_m b^{-m}$ para todo $m$ fijo. Basta tomar $b_0$ suficientemente grande, pues $t\ge T/2$, y usar la cola en (609) con argumento proporcional a $b^\alpha$ y orden mayor que $m/\alpha$. Esto vale también con $q,c$ reemplazados por $-q,-c$.

Para acotar la variación en el destino, sea $g^\pm$ el perfil desde la recta de precio $q\pm bh$ a tiempo $T$. En el buen suceso de la comparación hacia $y$, para $j<y$ se cruza una ruta de $x$ a $j$ con una óptima desde la izquierda de $x$ hacia $y$, de precio $q+bh$. Intercambiando las continuaciones se obtiene
$$
               H_T(x,j)-H_T(x,y)\le g^+_j-g^+_y .
$$
Para $j>y$ se usa $g^-$. Las desigualdades son simultáneas en los respectivos semiejes con acceso, porque las rutas óptimas hacia $y$ son las mismas. Se puede hacer la comparación opuesta hacia una referencia determinista $j$ en vez de $y$. El fallo de acceso para los sitios de (625) es exponencial en $T$ por (10). Por (559) las oscilaciones de $g^\pm$ centradas por sus pendientes en radio $l$ cuestan $C_m\sqrt l$ en norma de orden $m$, sin condicionar en los orígenes de sus óptimos. La diferencia de pendiente cuesta $bhl\le b\sqrt l$. Por tanto para un par fijo de destinos a distancia $l\le L$, aplicando la comparación desde cada uno, el incremento centrado supera en módulo $C b\sqrt l$ con probabilidad $\le C_m b^{-m}$.

Para variar el origen usamos la última marca $\tau$ de $y$ en la losa, que satisface $\tau\ge T-L$ salvo error $\le e^{-L}$. Por (54) de 010, dado $\tau$, el campo anterior invertido es ordinario y, denotando por $\widehat H_\tau$ su núcleo desde $y$,
$$
           H_T(i,y)=\max_{|j-i|\le1}
                     (\widehat H_\tau(y,j)+\mathbf1_{\{j=i\}}).
 \tag{627}
$$
La fórmula requiere que haya marca, como hemos exigido. La independencia es la del pasado de la última marca condicionado en su instante, obtenida por Mecke con silencio posterior en $y$. Usamos la comparación anterior en tiempo $\tau$ a precio base $-q$, con destino de referencia $x$. El margen $|x-y+c\tau|\le(A_0+1)L$ es suficiente. Si $|i-x|\le l$, al restar en (627) basta usar en $x$ el candidato $j=x$ y en $i$ se paga a lo sumo $|q|$ por cambiar la coordenada del vecino en la corrección afín. Se requiere la oscilación hasta $l+1$, y en la lectura para un par se invierten también los papeles de $i,x$. Así el mismo control de cola vale para los incrementos en el origen.

Integrar hasta $b=T^{1/10}$ da la cota $C_p\sqrt l$ para cualquier incremento puntual. El resto se paga por Cauchy, la cota cruda $C_p T$ en orden $2p$ del cono y el fallo en ese extremo con $m$ arbitrariamente grande. Para obtener los máximos en (625) se descompone cada intervalo en mitades sucesivas. En el nivel $k$ hay $O(2^k)$ incrementos de longitud $\le C l 2^{-k}$ hasta llegar a unidades. En orden $m>\max(p,2)$ la norma de su máximo cuesta $C_m 2^{k/m}\sqrt{l 2^{-k}}$. Se suma en $k$, con el margen $A_0+2$ para las referencias.

Falta el valor absoluto de la semilla. Por (609) a precio $q$ y paso $h$, salvo probabilidad $\le C_m b^{-m}$, hay un ganador de la recta hacia $y$ en radio $C b L$ de $x$ y $W_T(q;y)\ge Tv(q)-b B$ ajustando constantes. En esa ventana se usa la comparación **unilateral** desde la referencia $x$ en (627). Las dos rectas invertidas tienen oscilación centrada hasta $C b L+1$ de orden $\sqrt b B$ en toda norma fija. El cambio de pendiente cuesta $C b^2 B$. Por tanto, salvo fallo $\le C_m b^{-m}$,
$$
          H_T(i,y)-H_T(x,y)-q(i-x)\le C b^2 B
                         \qquad(|i-x|\le C b L)
$$
en todos los sitios accesibles. Sólo se requiere acceso en la referencia y no se ha supuesto $b L=o(T)$. Tomar el ganador de la recta da la cota inferior $Z_T(x,y)\ge Tv(q)-C' b^2 B$. La parte positiva se controla por la recta en acceso. Se integra como antes, incluyendo el coste del fallo de acceso por los momentos crudos. Esto completa el techo de (622).

## 3. La regla de pares y un destino penalizado

Sea $m$ entero con $|m-cT|\le A_0 L$ y $w$ entero entre $T^{1/3}$ y $L$. Si existen $b_*\in\mathbb R$ y $D\ge0$ con
$$
       \mathbb P\{|Z_T(i,a)-b_*|\le D\}\ge0.99
             \qquad(|i|\le2w,\ |a-m|\le2w),
 \tag{628}
$$
entonces, con una constante uniforme,
$$
                        D\ge d\sqrt w .
 \tag{629}
$$
Las probabilidades de (628) son individuales, con un centro común. Supongamos por contradicción que hay una sucesión que cumple (628), con $T\to\infty$ y $D=o(\sqrt w)$. Todos los pares del rectángulo tienen direcciones en un compacto de $\mathcal I$ pues $L=o(T)$.

Denotemos por $P_T$ el núcleo de la regla de pares de 046 en los mismos relojes y $P_T^+$ su lectura con piso. Para los pares indicados,
$$
                        \mathbb E|P_T^+(i,a)-H_T^+(i,a)|\le C .
 \tag{630}
$$
En efecto por (275) tenemos
$$
        \max\{H_T(i,a),H_T(i,a-1)-1\}
                       =\max\{P_T(i,a),P_T(i+1,a)-1\}.
$$
Así el exceso de $P_T^+$ sobre $H_T^+$ cuesta $C$ por (625) con margen ampliado. Para el otro signo sea $s$ la primera marca en $i$. En la regla de pares, después de esa marca el perfil iniciado en $i$ domina al dato $0$ en $i$, $-1$ en $i+1$ y $-\infty$ fuera. Por (275) en el resto de la losa se tiene $P_T^+(i,a)\ge H^+_{s,T}(i,a)$ dando valor cero a la derecha si $s>T$. Por espera la última lectura es también $\le H_T^+(i,a)$. Basta comparar $\mathbb E H_T^+$ con la mezcla de medias a tiempos $T-s$ con $s\le T$. Dado $s$, los relojes posteriores son ordinarios e independientes. No se condiciona en $s$ la primera media.

Para $s\le\delta T$ con $\delta>0$ fijo pequeño, las dos direcciones tienen margen interior y por (73) se sustituyen las dos medias con coste constante por las de la entrada $-p|j-i|$ con $\sup |R|<p<r_*$ en el compacto ampliado. Estas últimas difieren en $O(s)$. En efecto, en los mismos relojes los gradientes están entre los de las dos rectas de precios $\pm p$ por 007, y los de esas rectas tienen primeros momentos acotados uniformemente por (559). Se integra la tasa media de ganancia en el sitio $a$, con ganancia $\max(1,\eta_a,-\eta_{a+1})$ justo en la marca, por compensación en el intervalo determinista. Para $s>\delta T$ bastan los momentos crudos de orden uno en las medias y la cola de la exponencial. Esto prueba (630) al integrar.

La regla de pares satisface Monge sin piso
$$
             P_T(i,a)+P_T(j,y)\ge P_T(i,y)+P_T(j,a)
                          \qquad(i<j,\ a<y).
 \tag{631}
$$
En un encuentro se intercambian las continuaciones. Si el cruce intercambia vecinos en una sola marca, se reemplazan los dos saltos por dos permanencias, que ganan en total una unidad, y se permutan los sufijos. En el rectángulo hay acceso simultáneo para los dos núcleos salvo error exponencial. Para el de pares basta esperar las marcas exteriores sucesivas en la dirección requerida, una suma de exponenciales de tasa uno por independencia de los relojes. Se usa una unión sobre $O(T^2)$ pares.

Fijemos $\lambda>0$ pequeño, dentro del margen de 087 para $r=-q$. Lo elegiremos abajo según (601). Para $a$ entero definamos
$$
 \begin{aligned}
  F_i(a)&=\max_y\{P_T(i,y)+q(y-i)-\lambda|y-a|\}-b_*,\\
  I&=[-w/2,-w/4]\cap\mathbb Z,\qquad J=[m-w,m+w]\cap\mathbb Z .
 \end{aligned}
$$
El máximo existe por el cono desde $i$. Para $i\in I\cup\{0\}$ y $a\in J$ hay una constante $M$ entera, fija según $\lambda$ y los compactos, tal que con probabilidad al menos $0.998$, para todo $T$ grande, todos los ganadores satisfacen $|y-a|\le M$ y
$$
         0\le F_i(a)-[P_T(i,a)+q(a-i)-b_*]\le M .
 \tag{632}
$$
Este control también es por par determinista.

Para verlo escribimos
$$
  V_p(y)=\max_j\{P_T(j,y)+p(y-j)\}
        =W_T(p;y)+(\eta_y^p(T)-1)^+-(p-1)^+
$$
por (273)–(274), con gradiente de la recta en la regla original. Por (609) a la escala propia de cada $p$ y (559), $V_p(y)=Tv(p)+o_{L^1}(T)$ uniformemente. También
$$
   \left\|\max_{|z|\le n}|V_p(a+z)-V_p(a)|\right\|_2\le C\sqrt n
                                 \qquad(n\ge1).
$$
Para la corrección se suman las segundas potencias en los $2n+1$ sitios.

Con $p_\pm=q\pm\lambda/2$, salvo probabilidad $o(1)$ todos los orígenes de $V_{p_-}(a)$ están a la derecha de cero y los de $V_{p_+}(a)$ a la izquierda de $-w/2$. En efecto las ofertas del lado prohibido son respectivamente $\le V_q(a)-\lambda a/2$ y $\le V_q(a)+\lambda(a+w/2)/2$. Como $a=cT+O_{A_0}(L)$, la brecha a los centros de $V_{p_\pm}$ es lineal positiva por (619), con constante según $\lambda$ y uniforme en el compacto. La fluctuación es $o(T)$ en primera media.

En el buen suceso anterior para $y>a$ intercambiamos con un óptimo de $V_{p_-}(a)$ por (631). Entonces
$$
 P_T(i,y)-P_T(i,a)+q(y-a)-\lambda|y-a|
             \le V_{p_-}(y)-V_{p_-}(a)-\lambda|y-a|/2 .
$$
Para $y<a$ se usa $p_+$. Por la segunda norma maximal la probabilidad de que algún lado derecho sea no negativo en $|y-a|>M$ es a lo sumo $C\sum_{j\ge0}(\lambda^2 2^j M)^{-1}$. Dentro de ese radio superar $M$ cuesta $C/M$ en probabilidad. Estas estimaciones y la admisibilidad de $y=a$ prueban (632).

## 4. Suma en la posición del destino

Sea $N=w^{1/4}$ y $A=8(D+N+M+1)=o(\sqrt w)$. Para $i\in I$ fijo la función
$$
                   y\longmapsto P_T(i,y)-P_T(0,y)
$$
es entera y no creciente en $[m-2w,m+2w]$ en acceso simultáneo por (631). Su variación allí es $\le4(D+N)$ con probabilidad $\ge0.96-o(1)$, usando (628), (630) y Markov en los cuatro pares extremos de estas dos filas. El término afín en la diferencia es constante. A lo sumo $4(2M+1)(D+N)=o(w)$ posiciones $a\in J$ pueden tener variación en $[a-M,a+M]$ en ese suceso. Para las demás, cuando se cumplen las dos localizaciones de (632), las funciones maximizadas en ese intervalo difieren en una constante. Tienen por ello un destino óptimo común. Para cada $a$ las dos cotas adicionales en (628) y (630) para las filas $i,0$ y la columna $a$ cuestan probabilidad de fallo $\le0.02+o(1)$ al tolerar $D+N$. Al promediar en $a$ se concluye
$$
 \frac1{|J|}\sum_{a\in J}
 \mathbb P\left\{
 \begin{array}{c}
 F_i(a),F_0(a)\ \text{tienen un destino óptimo común},\\
 |F_i(a)|,|F_0(a)|\le A/4
 \end{array}\right\}\ge0.9 .
 \tag{633}
$$
Se usaron además $2\cdot0.002$ por (632) y el error exponencial en el acceso.

Con $\phi$ el recorte a $[-A,A]$ sea
$$
                 K_A(u,v)=\int_{-A}^A\phi(\max(u,v+z))\,dz .
$$
En el evento de (633) el intervalo $1/8<F_i(a)-F_0(a)-z<1/4$ está incluido en $[-A,A]$. Aplicamos (600) y (601) con $\zeta=0.1$, $r=-q$, promediando en $a$ uniforme en $J$. El valor $\epsilon$ de (601) es uniforme en $\lambda$ suficientemente pequeña. Fijamos de entrada $\lambda$ de modo que $2\lambda^2<\epsilon/2$ y luego $M$ como en (632). Como $|i|\ge w/4$ crece, para todo $i\in I$ se obtiene
$$
 \frac1{|J|}\sum_{a\in J}\mathbb E\big[
    K_A(F_{i-1}(a-1),F_0(a))-K_A(F_i(a),F_0(a))\big]\ge\epsilon .
 \tag{634}
$$
Cada término se lee con una sola ley ordinaria. La dependencia del acoplamiento en el precio integrado no afecta a las marginales y el integrando es acotado.

Para $k=i-1$ comparemos el primer término con $K_A(F_k(a),F_0(a))$. Sea
$$
         D_a=\phi(F_k(a)),\quad
         \Lambda_a=\int_{-A}^A\mathbf1_{\{F_k(a)\ge F_0(a)+z\}}\,dz .
$$
Por $|F_k(a-1)-F_k(a)|\le\lambda$ la diferencia es $\Lambda_a(D_{a-1}-D_a)+e_a$ con $|e_a|\le2\lambda^2$. Basta examinar los precios donde cambia el ganador, intervalo de longitud a lo sumo $\lambda$ en que el error puntual es $\le2\lambda$, aun si se cruza un nivel de recorte.

La diferencia $F_k(a)-F_0(a)$ es no creciente en $a$. Dados $a<a'$, tomemos los destinos $y,z$ ganadores de $F_k(a')$ y $F_0(a)$. Si $y\le z$ se permutan las posiciones de fijación conservando esas rutas y la suma de distancias no aumenta. Si $y>z$ se intercambian los destinos por (631), conservando $z$ asociado a $a$ e $y$ a $a'$. La suma de las correcciones afines no cambia en ninguno de los casos. Así $\Lambda_a$ es no creciente y toma valores en $[0,2A]$. Para $J=[a_1,a_2]\cap\mathbb Z$,
$$
 \sum_{a\in J}\Lambda_a(D_{a-1}-D_a)
   =\Lambda_{a_1}D_{a_1-1}-\Lambda_{a_2}D_{a_2}
                  +\sum_{a=a_1}^{a_2-1}(\Lambda_{a+1}-\Lambda_a)D_a .
$$
El módulo es $\le4A^2$. Con posiciones de fijación iguales, al promediar (634) sobre los $i$ consecutivos la suma telescópica restante cuesta $\le4A^2/|I|$ porque $|K_A|\le2A^2$. En conclusión
$$
           \epsilon\le4 A^2/|J|+2\lambda^2+4 A^2/|I| .
$$
Esto contradice la elección de $\lambda$ y $A=o(\sqrt w)$. Queda probado (629).

## 5. Del rectángulo a dos extremos prescritos

Sea $m$ como en §3 y $f(k)=\mathbb E Z_T(0,k)$. Por §2, $|f(k)-Tv(q)|\le C B$ en $|k-m|\le L$. Por (73) de 013 y la concavidad de 015 §1, $f$ en esa ventana dista una constante de una función cóncava discreta. Basta usar la altura media desde $-p|j|$ para un $p$ con margen como en (630), más $qk$. Al tomar secantes hasta los extremos enteros de la ventana vemos que todas las diferencias adyacentes de la función cóncava en la mitad central cuestan $C B/L=C/B$. Comparando sólo en las dos puntas obtenemos
$$
               |f(m+s)-f(m)|\le C(1+|s|/B),\qquad |s|\le L/4 .
 \tag{635}
$$

Para $0<s\le L/4$ entero en el mismo ambiente definamos
$$
 U=Z_T(0,m),\quad V=Z_T(s,m+s),\quad X=Z_T(0,m+s),\quad Y'=Z_T(s,m).
$$
Por cruce en la regla original $G=U+V-X-Y'\ge0$ en acceso de los cuatro pares. Fuera, Cauchy, los momentos crudos y (10) dan $\mathbb E G^-\le C e^{-dT}$. Por (635),
$$
        \mathbb E|G|=\mathbb EG+2\mathbb E G^-\le C(1+s/B).
$$
Sea $D_0=\mathbb E|U-\mathbb E U|$. Como $U,V$ tienen la misma ley, se sigue
$$
              \mathbb E|X+Y'-\mathbb E(X+Y')|
                                 \le 2D_0+C(1+s/B).
$$
Esta última primera norma domina la de cada sumando centrado. En efecto al retirar las medias y denotar los resultados por $\bar X,\bar Y'$,
$$
   \mathbb E|\bar X+\bar Y'|
       \ge \mathbb E[\operatorname{sgn}(\bar X)(\bar X+\bar Y')]
       \ge \mathbb E|\bar X|.
$$
En la segunda desigualdad usamos asociación, pues añadir marcas sólo mejora el premio. Para verificarla se condiciona en las cuentas de una partición finita en celdas dentro de una caja. Las medias condicionales de las funciones crecientes son crecientes en las cuentas, por acoplamiento añadiendo una marca uniforme. Para las cuentas independientes la covarianza es no negativa por inducción, usando en una variable el producto de diferencias entre dos copias. Se agota el campo con particiones diádicas anidadas y se pasa al límite por convergencia en segunda norma. El mismo argumento vale para pares de funciones decrecientes.

Se aplica lo mismo a $\bar Y'$. Junto con (635) y traslación esto da
$$
  \mathbb E |Z_T(i,a)-f(m)|\le2D_0+C(1+|s|/B)
                  \quad(s=a-i-m,\ |s|\le L/4).
$$
Elegimos $w=\lfloor\delta L\rfloor$ con $\delta$ pequeño fijo y $4w\le L/4$. Por (624) se cumple $w\ge T^{1/3}$ para $T$ grande. Markov con factor $100$ habilita (628) con $D=100(2D_0+C(1+4w/B))$. Por (629),
$$
                     d\sqrt w\le D_0+C(1+w/B).
$$
Primero tomamos $\delta$ suficientemente pequeño para absorber el coste $C\delta B$ frente a $d\sqrt{\delta/2}B$, y después $T$ grande. Como $\mathbb E|U-z|\ge D_0/2$ para todo $z$,
$$
       \inf_z\mathbb E|Z_T(0,m)-z|\ge d_{A_0}B .
 \tag{636}
$$
La primera y la última líneas de (622) para la semilla resultan ahora de §2 y (636).

## 6. Optimizar la entrada conserva la fluctuación

Para la recta o el tránsito sea $x_0=y-\lfloor cT\rfloor$, $S_x=h_x(0)-h_{x_0}(0)+q(x-x_0)$ y $b=\mathbb E(Y\mid\mathcal G)$. Ahora se usa el núcleo con $-\infty$ en el fallo de acceso, de modo que
$$
             Y=\max_x\{ H_T(x,y)+q(y-x)+S_x\}.
$$
Escribimos $\mathbb E_0,\mathbb P_0$ para la ley condicional a entrada fija. Elegimos $0<\gamma\le1/2$. En un conjunto de entradas de probabilidad $\ge1-\gamma$ se tiene, para constantes fijas en el orden enunciado,
* $\mathbb E_0|Y-Tv(q)|^2\le C_1^2 B^2$, luego $|b-Tv(q)|\le C_1 B$.
* Con probabilidad condicional al menos $1/2$ todas las ofertas de $|x-x_0|>A_1 L$ son menores que $Tv(q)-(C_1+1)B$.
* $\max_{|x-x_0|\le A_1 L}|S_x|\le C_2 B$.

Para la primera condición usamos (609), Markov y Jensen y para la segunda la segunda línea de (609) con $d=h$ y parámetro grande según $C_1,\gamma$. En efecto el origen exterior fuerza gran desvío, y se usa Markov para la probabilidad de fallo dada la entrada. La tercera es (607). Se disponen los tres errores por debajo de $\gamma/3$ cada uno.

Fijemos una entrada de ese conjunto y dividamos el intervalo restante en a lo sumo $N=N(A_1,\delta)$ bloques de diámetro $\le\delta L$, con $\delta>0$ pequeño fijo. En cada bloque sea $x_*$ un maximizador de $S_x$ y sea
$$
                      V=\max_{x\ \text{del bloque}}\{Z_T(x,y)+S_x\}.
$$
La oferta con piso en $x_*$ está por debajo de $V$, y por (625) la diferencia cuesta en primera norma condicional $\le C_{A_1}\sqrt\delta B$. Aquí $x_*$ es determinista para los relojes. Por (636) con margen $A_1+2$, tomando $\delta$ pequeño,
$$
                  \mathbb E_0|V-b|\ge d B,\qquad
                  \mathbb E_0((b-V)^+)^2\le C B^2
 \tag{637}
$$
en cada bloque, con $d>0$ uniforme. Para la segunda cota basta la oferta en $x_*$ y la primera de (622). En los sitios del intervalo interior el acceso es simultáneo salvo fallo exponencial bajo $\mathbb P_0$. Por tanto $\mathbb E_0(V-Y)^+\le C T e^{-d'T}$. En efecto las ofertas con piso inaccesibles son $\le C T$ por las condiciones sobre $S$. Para el término de $Y$ se usa Cauchy en el fallo con la segunda norma condicional de la primera condición y se reduce $d'$ si hace falta.

Si $\mathbb E_0|Y-b|<dB/4$, entonces $\mathbb E_0(V-b)^+\le dB/3$ para $T$ grande. Por (637) resulta $\mathbb E_0(b-V)^+\ge dB/2$. Separando el umbral $d_1 B$ con $d_1=\min(1,d/4)$ y aplicando Cauchy,
$$
                          \mathbb P_0(V\le b-d_1 B)\ge d_2>0 .
$$
Estos sucesos y el de exclusión exterior son decrecientes en los relojes. Por asociación bajo la ley ordinaria a entrada fija, todos ocurren con probabilidad $\ge d_2^N/2$ reduciendo $d_2\le1$. Las ofertas verdaderas están por debajo de las que tienen piso y la barrera exterior es $\le b-d_1 B$. Por tanto $\mathbb E_0|Y-b|\ge d_1 d_2^N B/2$. Si fallaba la hipótesis de primera norma pequeña ya había un piso. Usando $\mathbb E_0|Y-z|\ge\mathbb E_0|Y-b|/2$ para cada $z$ se obtiene (623) y después (622) por integración y varianza total.

## 7. Alcance

Por (622) toda sucesión de las lecturas centradas por $Tv(q)$ y divididas por $B$ es ajustada y todo límite subsecuencial es no degenerado, con convergencia de los momentos fijos en la subsucesión. En efecto hay integrabilidad uniforme en cada orden fijo y la varianza es acotada por debajo. Se admiten variaciones de $q$ en el compacto y de los extremos en el rango señalado. En particular para el plano
$$
       d T^{1/2}\le d' \sigma_T(0)^2
           \le\operatorname{Var} B_T
           \le C \sigma_T(0)^2\le C' T^{1-\epsilon}.
 \tag{638}
$$

Las consecuencias a escala de potencia pura se leen de la igualdad
$$
                  \frac{\sigma_T(q)^3}{T}
                           =\frac{U(q,h_T)}{h_T}.
 \tag{639}
$$
En una pendiente fija, $U(q,s)\asymp s$ da el orden $T^{2/3}$ para las tres varianzas y no degeneración en escala $T^{1/3}$. Si $U(q,s)/s\to0$, esa última normalización con el centro de tangente tiende a cero en toda norma fija. Como cada radio pequeño corresponde a un $T$, las cotas uniformes superior e inferior de orden $T^{2/3}$ para cualquiera de las tres varianzas equivalen respectivamente a las cotas superior e inferior de $U(q,s)/s$. La duplicación (614) sola no demuestra la positividad y finitud de la densidad de la medida en la vertical, ni su positividad en Lebesgue casi toda pendiente. Queda por determinar la curvatura.
