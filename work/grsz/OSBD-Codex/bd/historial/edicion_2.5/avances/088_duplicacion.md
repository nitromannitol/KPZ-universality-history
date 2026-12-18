# 088 · Potencia en la vertical y duplicación por un solo cruce

15 de diciembre de 2026, versión 1. BD bilateral con adhesión lateral y relojes unitarios independientes de Poisson en la recta. Trabajamos en compactos de pendientes interiores, con especial interés en la entrada plana. Se usan 001 v2 §§1–4, 002 v2 §§1–4, 007 v2 §§1–3, 030 v1 §§1–5, 032 v1 §§1–3, 056 v1 §1, 084 v1 §8 y las estimaciones espaciales (559), (599) y (606) de 085–087 v1. La comparación de §2 se obtuvo también por separado en revisiones/potencia_angular.md v1, con un redondeo equivalente. En revisiones/escalas_eje.md del 15 de diciembre se estudia la duplicación mediante muchas barreras. En §§3–5 damos una prueba con un único cruce y dos entradas inicialmente independientes.

## 1. Magnitudes y estimación local

Fijamos un compacto $K\Subset(-r_*,r_*)$ de pendientes y ampliaciones compactas con margen, incluidas sus reflexiones. Por (540) es continua $c(q)=v'(q)$ en el interior. Es estrictamente creciente por (184). Para $q$ interior y $s>0$ pequeño sea
$$
    \mu=v'',\qquad U(q,s)=\mu([q-s,q+s])=c(q+s)-c(q-s).
$$
La masa es positiva y no hay átomos. Usamos en equilibrio minimizante $\nu^q$ el gradiente de media $q$, con altura anclada en cero en el instante inicial e independiente de los relojes futuros. Escribimos $S_n^q=h_0-h_n-qn$ en el instante indicado. Por (559) tras (599), y por (606),
$$
 \begin{aligned}
 \left\|\max_{0\le k\le n}|S_k^q|\right\|_p&\le C_p\sqrt n
                   &&(n\ge1,\ 1\le p<\infty),\\
 \mathbb P\{\pm S_n^q\ge d_0\sqrt n\}&\ge d_1
                         &&(n\ge n_0,\ \text{cada signo}).
 \end{aligned}
 \tag{607}
$$
El máximo hacia el otro lado obedece a la primera cota por traslación y la desigualdad triangular. En particular
$$
   \mathbb E\sup_{k\in\mathbb Z}
         (|h_k(0)+q k|-\lambda |k|)\le C/\lambda
                                  \qquad(0<\lambda\le1).
 \tag{608}
$$
En efecto en radio $m=\lceil\lambda^{-2}\rceil$ basta la primera norma. Desde $2^j m$ hasta $2^{j+1}m$ se aplica la cuarta norma al máximo hasta el extremo mayor, con umbral $\lambda 2^j m$. Así la primera media del exceso cuesta $\le C(2^j m)^2/(\lambda 2^j m)^3\le C2^{-j}/\lambda$. No hay independencia supuesta entre las aristas.

A precio $p$ escribimos $W_t(p;y)$ para la altura desde la recta $-pi$ más $py$, y $X_p(t,y;c(p))$ para el tránsito estacionario de 030 §1, descontando la altura inicial de $y-\lfloor c(p)t\rfloor$ y centrando por $t v(p)-p\lfloor c(p)t\rfloor$. Sea $D(\pi)$ el mayor desvío de la ruta respecto de la línea de velocidad $c(p)$ trazada desde el destino. Para $[p-d,p+d]$ en el compacto ampliado, $4/T\le d\le d_*$ con $d_*$ pequeño fijo y $T\ge4$, ponemos
$$
          B(p,d,T)=1/d+Td\,U(p,d),\qquad R_0=B(p,d,T)/d .
$$
En $0<t\le T$ determinista, con $B=B(p,d,T)$ y $a\ge1$, se tiene
$$
 \begin{aligned}
    \|W_t(p;y)-t v(p)\|_m+\|X_p(t,y;c(p))\|_m&\le C_m B,\\
    \mathbb P\{\exists\pi:\ D(\pi)>C a R_0,\
                       Z_p(\pi)+S(\pi)\ge-a B\}&\le C_m a^{-m}.
 \end{aligned}
 \tag{609}
$$
Aquí $m\ge1$ es fijo, las rutas llegan a $(y,t)$ y $Z_p$ se define como en 084 §1. El término $S(\pi)$ es cero para la recta, y en equilibrio es la diferencia de alturas iniciales entre el origen y la referencia de $X_p$, corregida por $p$ veces esa diferencia de posiciones. También rige el control de desvío para todos los óptimos por la primera línea.

Precisamos la generalidad de esta aplicación de (335). En la prueba de 056 §1, la restricción en precios $T^{-\kappa}$ se usó para tener (333) en las comparaciones espaciales hasta longitud $T^6$. Por (607) ahora se dispone de ellas en todo el compacto ampliado y a todas las longitudes. En (170) el coste en radio $sR$ es $C\sqrt{sR}$. Al definir la escala $U_*$ de 030 §1 con paso $d'$ y coste $1/d'$ en vez de $\ell(T)^3/d'$, se tiene $\sqrt{U_*/d'}\le U_*$. Valen así (171)–(174) y la comparación de dos franjas de 030 §5 absorbe $C_a\sqrt{U_*/d'}$ por $C_{a,\epsilon}/d'+\epsilon U_*$. Se itera con pasos $d2^{-j-2}$ y factor $1/4$ hasta el paso menor que $1/T$ como en 032 §1. La suma de los costes es $\le C B$ y el resto se absorbe en $C/d$. Para la segunda línea se aumenta el nivel del primer paso a $C a B/U_*$ como en 056 §1. Así se obtiene (609) sin hipótesis de potencia en $\mu$.

## 2. Dos rectas y una pendiente central

Existe $A\ge2$ fijo tal que, uniformemente para $q\in K$ y $\beta>0$ pequeño,
$$
               U(q,4A^2\beta)\ge(1+A^{-2})U(q,\beta).
 \tag{610}
$$
Para probarlo, sea $u=U(q,\beta)$ y tomemos
$$
          d=A^2\beta,\qquad Q=A/d,\qquad T=Q^2/u,
                    \qquad p_\pm=q\pm2d .
$$
Si falla (610), ambos intervalos de centro $p_\pm$ y radio $d$ tienen masa $\le A^{-2}u$. Por tanto, para cualquiera de $p=p_\pm$,
$$
      B(p,d,T)\le 2/d,\qquad
      0\le (p-q)c(p)-v(p)+v(q)
                   \le \beta u+2d A^{-2}u .
$$
La segunda desigualdad integra $|s-q|$ contra $\mu$ entre $q$ y $p$. Los requisitos de (609) valen para $\beta$ suficientemente pequeño según el margen y $A$ porque $u\le2$.

Elegimos $y$ entero más próximo a $Tc(p)$ y un origen $I$ del máximo de la recta a $p$, por ejemplo el menor. Por (609) e integración de la cola a orden dos, $\mathbb E|I|\le C/d^2$. En la misma losa usamos el equilibrio inicial independiente a precio $q$. La lectura $Y_y=h_y^q(T)+qy-Tv(q)$ es centrada por estacionariedad y corriente media, y
$$
 Y_y\ge h_I^q(0)+qI+W_T(p;y)-Tv(p)
                        +T(v(p)-v(q))-(p-q)(y-I).
 \tag{611}
$$
El origen $I$ de la recta es independiente de la entrada, así que el coste de la primera diferencia es $\le C\mathbb E\sqrt{|I|}\le C/d$ por (607). La fluctuación de la recta cuesta $C/d$, como también $2d\mathbb E|I|$.
El coste determinista es a lo sumo $3/d+2d$ tras redondear. Se sigue $\mathbb E|Y_y|=2\mathbb E Y_y^-\le C/d$ con constante independiente de $A$.

Las dos lecturas $Y_{y_-},Y_{y_+}$ se hacen con el **mismo** perfil inicial y la misma losa. Su diferencia tiene la ley del incremento centrado $S^q_{y_+-y_-}$, y $y_+-y_-\ge Tu-1=Q^2-1$. Por (607) se tendría $d_0d_1\sqrt{Q^2-1}\le2C Q/A$, imposible al elegir primero $A$ grande y después $\beta$ pequeño. Esto prueba (610).

Iterando se obtiene para $0<s\le S\le S_0(K)$
$$
 U(q,s)\le C(s/S)^\alpha U(q,S),\qquad
                \alpha=\frac{\log(1+A^{-2})}{\log(4A^2)}>0 .
 \tag{612}
$$
Se itera el número entero de pasos de razón $4A^2$ que caben entre $s$ y $S$. Al tomar $S=S_0$ se obtiene (282) con constantes uniformes. En particular $|c(q+s)-c(q)|\le C|s|^\alpha$ localmente. En (609) elegimos $d=T^{-1/(2+\alpha)}$ de modo que $B\le C T^{1/(2+\alpha)}$. Quedan, para cada orden fijo $m\ge1$ y $T\ge2$,
$$
 \begin{aligned}
     \|W_T(q;0)-Tv(q)\|_m+\|X_q(T,0;c(q))\|_m
                              &\le C_m T^{1/(2+\alpha)},\\
      \boxed{\operatorname{Var}(B_T)\le C T^{1-\epsilon}},
                     &\qquad \epsilon=\alpha/(2+\alpha)>0 .
 \end{aligned}
 \tag{613}
$$
La segunda línea es para el plano $q=0$. Se cubren los tiempos acotados por los momentos crudos. La demostración de (613) termina aquí.

## 3. Dos intervalos a un lado y otro del precio

Probaremos ahora, para $q\in K$ y $h>0$ pequeño,
$$
 C^{-1}\mu([q-h,q])\le\mu([q,q+h])\le C\mu([q-h,q]).
 \tag{614}
$$
En particular $\mu$ es localmente duplicante. No usaremos (610)–(613) en la prueba.

Basta hallar un entero fijo $H\ge2$ tal que en un compacto ligeramente ampliado
$$
        u=\mu([q,q+h])\le H^2 D\,\mu([q-4Hh,q])
$$
para cierta constante $D\ge1$. En efecto se aplica a los $4H$ subintervalos consecutivos del intervalo derecho, de longitud $h/(4H)$, pues la extensión izquierda en cada aplicación está cubierta por el intervalo izquierdo original y los subintervalos ya tratados. Así se obtiene la segunda cota de (614) con constante a lo sumo $(1+H^2D)^{4H}$. Para la primera se refleja en el compacto reflejado.

Usaremos la duración $T=D/(h^2u)$ y escribiremos $Q=1/h$. Las constantes en las estimaciones siguientes, salvo indicación expresa, son independientes de $D,H,h$. Se fijará $D$ grande y después $H$ grande según $D$, antes de reducir $h$. Supongamos
$$
                   \mu([q-4Hh,q])\le u/(D H^2).
 \tag{615}
$$
El precio $r=q-2Hh$ tiene $B(r,Hh,T)\le2Q/H$. Tomemos $y_0$ entero más próximo a $T c(r)$, y sea $I$ el menor origen de la recta de precio $r$ hacia $y_0$. Entonces
$$
       \mathbb E|I|\le C Q^2/H^2,\qquad
         T\big((r-q)c(r)-v(r)+v(q)\big)\le 2Q/H .
$$
Se usa (609) y la masa unilateral de (615). Se toma $h$ suficientemente pequeño para absorber los redondeos.
Introduzcamos una entrada de equilibrio $g^q$ anclada inicialmente en cero e independiente de la losa. La ruta correspondiente a $I$ define la altura candidata
$$
          L_0=g_I^q(0)+H_{0,T}(I,y_0).
$$
Por (611) con $r$ en lugar de $p$, su lado derecho es exactamente $L_0+qy_0-Tv(q)$. El coste de cada término es $\le C Q/H$ por las dos estimaciones previas y (607), (609). Por traslación se obtiene, para todo entero $n$ y $y_1=y_0+n$,
$$
 \begin{aligned}
     \mathbb E|L_0+qy_0-Tv(q)|&\le C Q/H,\\
     \mathbb E|g^q_{y_1}(T)-g^q_n(0)+qy_0-Tv(q)|&\le C Q/H,\\
     \mathbb E|W_T(q;y_1)-Tv(q)|&\le C Q/H.
 \end{aligned}
 \tag{616}
$$
En la segunda línea se traslada a ambos extremos la comparación de la primera, y se usa que el valor óptimo centrado es de media cero. Para la tercera se usa como competidor la misma ruta trasladada en ley, ahora desde la recta de precio $q$, con término inicial compensado nulo. Su coste medio controla la parte negativa. La media de $W_T(q;y_1)-Tv(q)$ es no positiva por superaditividad, así que controla también la primera norma a factor dos. En ninguna comparación se afirma que un óptimo de la recta a $r$ sea óptimo para el equilibrio.

## 4. Encontrar una dirección a la derecha

Necesitamos un precio $p>q$ entre $q+2h$ y $q+3h$ cuyo óptimo de equilibrio a $y_1$ venga de la izquierda de $I$. Tomaremos $0\le n\le Q^2$. La masa a la derecha puede seguir creciendo rápidamente más allá de $q+h$. Para elegir $p$ definimos en $0\le s\le4$
$$
             J(s)=\frac{v(q+sh)-v(q)-sh\,c(q)}{hu}.
$$
Es convexa y no decreciente, $J(2)\ge1$ porque $c(q+h)-c(q)=u$. Existe un $s\in[2,3]$ con
$$
              R=J(s)\ge1,\qquad J(s+1/(4R))\le2R .
$$
Partimos de $s=2$ y mientras falle la segunda condición avanzamos $1/(4J(s))$. Al menos se duplica $J$ y la suma de avances es $\le1/2$, de manera que la continuidad impide una sucesión infinita.

Fijamos $p=q+sh$. Por convexidad, $0\le J'(z)\le16 R^2$ para $0\le z\le s+1/(8R)$. Tomamos $d=\eta h/R$ con $0<\eta<1/8$ fija pequeña. Entonces
$$
 \begin{aligned}
  c(p)-c(q),\ U(p,d)&\le 16 u R^2,\\
  B(p,d,T)&\le Q R(\eta^{-1}+16 D\eta).
 \end{aligned}
 \tag{617}
$$
Por ser $v$ 1-Lipschitz, $R\le6/u$, de donde $Td\ge D\eta/(6h)\ge4$ al reducir $h$. El radio de (609) es admisible aun si $R$ es grande.

Sea $g^p$ el equilibrio de precio $p$ iniciado con ancla cero, independientemente de $g^q(0)$ y de los relojes, y evolucionado en la **misma** losa. Por (609) y (607), la primera norma de $g^p_{y_1}(T)+py_1-Tv(p)$ es a lo sumo
$$
      C B(p,d,T)+C\sqrt{1+n+T|c(p)-c(r)|}
             \le C Q R(\eta^{-1}+D\eta+\sqrt D).
$$
En efecto la diferencia de anclas se paga por un incremento espacial a la distancia indicada y se usan (615), (617).
Para los orígenes $x\ge-Q^2$ el premio en $y_1$ con la entrada $g^p$ y sumando $py_1$ es a lo sumo
$$
 W_T(q;y_1)+(p-q)y_1+6Q+
               \sup_x\big(|g_x^p(0)+px|-h|x|\big).
$$
Se usó $-(p-q)x\le 6Q-h|x|$ en ese rango. El último término tiene media $\le C Q$ por (608). En los centros, en cambio,
$$
     T(v(p)-v(q))-(p-q)y_1
          =D Q R+(p-q)(T c(q)-y_1)\ge D Q R-4 Q,
$$
pues $c(r)\le c(q)$ y $n\le Q^2$. Por Markov y (616), para $D\ge32$,
$$
  \mathbb P\{\text{algún óptimo de }g^p\text{ a }y_1
                                      \text{ parte de }x\ge-Q^2\}
        \le C\big(\eta+1/(D\eta)+D^{-1/2}\big).
 \tag{618}
$$
Esta es una comparación de máximos. No condicionamos en el sitio que realiza ninguno de ellos.

## 5. El cruce con entrada independiente

Tomemos $n=\lfloor\delta Q^2\rfloor$ con $0<\delta<1$ tan pequeño que $3hn\le d_0\sqrt n/2$. Consideremos
$$
   Y=g^p_{y_0}(T)-g^p_{y_1}(T)-pn,\qquad
   Z=g^q_0(0)-g^q_n(0)-qn .
$$
Por (607), y porque la entrada $g^q(0)$ es independiente de la entrada $g^p(0)$ y de toda la losa, para $n\ge n_0$ se cumple
$$
          \mathbb P\{Y\le-d_0\sqrt n,\ Z\ge d_0\sqrt n\}
                                                 \ge d_1^2.
$$
Elegimos $\eta$ suficientemente pequeña y después $D$ grande para que (618) sea $<d_1^2/4$. Elegimos $H$ grande según $\delta,D$ para que con probabilidad de fallo $<d_1^2/2$ se tenga $I\ge-Q^2$ y la suma de los dos primeros módulos de (616) sea $\le d_0\sqrt n/2$. Basta Markov con las cotas de §§3–4. La elección de $h$ pequeño se hace al final, uniformemente en $q$.

Con probabilidad positiva suceden a la vez los dos signos indicados, los últimos controles y la exclusión de (618). En tal caso la ruta de $I$ a $y_0$ se cruza con una óptima desde la entrada de precio $p$ a $y_1$. En efecto la segunda parte estrictamente más a izquierda y termina a derecha. Los saltos son unitarios y en el modelo clásico sólo una columna recibe en cada marca. Intercambiamos las continuaciones en el encuentro. La ruta desde $I$ se cobra con la entrada $g^q(0)$ y la otra con $g^p(0)$. La suma de premios, incluidos los valores de partida, se conserva. Por definición de los máximos respectivos,
$$
 g^p_{y_0}(T)+g^q_{y_1}(T)
             \ge g^p_{y_1}(T)+L_0.
$$
Así $Y\ge Z-(p-q)n-d_0\sqrt n/2\ge0$, contradicción. Esto excluye (615) y demuestra (614). El cruce sólo empleó una candidata de la primera entrada y un óptimo de la segunda. La independencia se usó en dos tiempos diferentes, antes de intersectar con los sucesos de localización.

## 6. Escalas adaptadas
Del control (614) y (612), para $0<s\le S\le S_0$ reduciendo el radio,
$$
 \begin{aligned}
 C^{-1}(s/S)^\kappa\le U(q,s)/U(q,S)&\le C(s/S)^\alpha,\\
   |c(q\pm s)-c(q)|&\asymp U(q,s),\\
 v(q\pm s)-v(q)\mp sc(q)&\asymp s U(q,s).
 \end{aligned}
 \tag{619}
$$
Aquí $\kappa\ge1$ es finito, $\alpha\in(0,1)$ y todas las comparaciones son uniformes en $K$. La primera desigualdad se obtiene iterando la duplicación que resulta de (614) aplicada a la mitad exterior y la interior de cada lado. La segunda línea es (614) en el centro. La tercera integra la segunda entre $s/2$ y $s$ para la cota inferior y usa monotonía para la superior.

Definimos para $T$ suficientemente grande según el compacto
$$
     T h_T^2 U(q,h_T)=1,\qquad
         \sigma_T(q)=1/h_T,\qquad w_T(q)=\sigma_T(q)^2=T U(q,h_T).
 \tag{620}
$$
Tanto $\sigma_T$ como $w_T$ son deterministas. La ecuación tiene una única solución en $0<h_T\le S_0$ por continuidad y crecimiento estricto del producto. La masa de radio fijo tiene mínimo positivo por compacidad. De (619), comparando los productos a dos duraciones $T\ge t$ grandes, resulta
$$
     C^{-1}(T/t)^{1/(2+\kappa)}
         \le \sigma_T(q)/\sigma_t(q)\le C(T/t)^{1/(2+\alpha)} .
$$
En particular las escalas de altura y desplazamiento divergen con potencias positivas y la segunda es $o(T)$ uniformemente. 
En las variables duales, para $u=U(q,s)$ y cualquier sentido,
$$
             g(c(q))-g(c(q)\pm u)\mp qu\asymp s u .
 \tag{621}
$$
En efecto $R$ es la inversa de $c$. A distancia $u/2$ de $c(q)$ el cambio de $R$ es al menos una constante por $s$ usando (612) a un subradio suficientemente pequeño. A distancia $u$ cuesta a lo sumo una constante por $s$ por (619) y (612) aplicadas en un radio ampliado fijo. Integrar da (621). Esto identifica el mismo orden espacial al determinar la escala por segundas diferencias de $g$ y al usar las secantes de $v$. En particular, a $s=h_T$, el coste de forma en duración $T$ es comparable a $\sigma_T(q)$.

Por (609) con $d=h_T$ se tiene $B=2 \sigma_T(q)$ y $R_0=2w_T(q)$, con el control de momentos y localización de esa fórmula para entradas afines y de equilibrio. La varianza es a lo sumo $C \sigma_T(q)^2$. Para alcanzar el orden $T^{2/3}$ en esta fórmula se necesita $U(q,s)\le C s$. La duplicación por sí sola no da esta cota lineal.
