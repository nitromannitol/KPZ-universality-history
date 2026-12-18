# 109 · Exponentes de altura y del origen en la vertical y el interior

15 de diciembre de 2026, versión 1. BD clásico en $\mathbb Z$ con adhesión lateral, actualización $h_i\gets\max(h_{i-1},h_i+1,h_{i+1})$ y procesos de Poisson independientes de tasa uno por columna. Los retornos usan los relojes originales. Usamos 001 v2 §§1–4, 002 v2 §§1 y 4, 007 v2 §§1–2, 010 v2 §1, 082 v1 §§1 y 6, 084 v1 §8, 088 v1 §§1 y 6, 089 v1 §§1 y 7 con la prueba de §§2–6, 091 v1 §§1–2, 092 v1 §§1 y 4–5, 106 v1 §3 y 108 v1 §§1 y 5. La regularidad de 108 requiere la comparación de máximos de 107. En esta nota se especifica el resultado de la cadena sin usar identificación previa de las leyes límite.

## 1. El modelo de perfil plano

Para el perfil inicial $h_i(0)=0$ en toda la recta y $B_T=h_0(T)$ a tiempo real determinista, hay constantes $d,C>0$ tales que, para $T\ge1$,
$$
                d\,T^{2/3}\le\operatorname{Var} B_T
                                      \le C\,T^{2/3}.
 \tag{791}
$$
Además, con $v_0=v(0)=g(0)$, para $T$ grande y todo $1\le p<\infty$ fijo,
$$
 \begin{aligned}
     dT^{1/3}\le Tv_0-\mathbb E B_T&\le C T^{1/3},\\
     \|B_T-Tv_0\|_p&\le C_p T^{1/3},\\
          \inf_{b\in\mathbb R}\mathbb E|B_T-b|&\ge d T^{1/3}.
 \end{aligned}
 \tag{792}
$$
En particular toda sucesión de las alturas centradas por la tangente $Tv_0$ y divididas por $T^{1/3}$ que converja en ley tiene límite no degenerado, con convergencia de todos los momentos fijos. Más abajo damos la versión para el centrado por la esperanza.

## 2. La forma y las unidades

Usamos el gradiente $\eta_i=h_{i-1}-h_i$ de media $q$ en equilibrio. Su recta de entrada es $-qi$ y al desplazamiento $y-x$ le corresponde la corrección $+q(y-x)$. La velocidad afín es $v(q)=\max_c(g(c)+qc)$, la característica $c(q)=v'(q)$ y la pendiente dual $R(c)=-g'(c)$. Por 010 y 084 la región interior de pendientes es $(-r_*,r_*)$ y la de direcciones es $\mathcal I=\{c\in(-1,1): |R(c)|<r_*\}$, con $r_*=\lim_{c\uparrow1}R(c)$. Las correspondencias son inversas crecientes. Ni aquí ni en los usos de 108 se incluye una dirección de borde por continuidad.

Tomamos $q$ en un compacto $K$ de pendientes interiores y permitimos ampliaciones con margen. Por (782) hay $\beta>0$ tal que $a(q)=v''(q)$ es localmente Hölder de exponente $\beta$ y está acotada superiormente y separada de cero en el compacto. Para $h,x$ suficientemente pequeños, uniformemente,
$$
 \begin{aligned}
     v(q+h)&=v(q)+c(q)h+\tfrac12 a(q)h^2+O_K(|h|^{2+\beta}),\\
     g(c(q)+x)&=g(c(q))-qx-\frac{x^2}{2a(q)}
                                       +O_K(|x|^{2+\beta}).
 \end{aligned}
 \tag{793}
$$
Basta integrar dos veces el módulo de las segundas derivadas. Se tiene así concavidad estricta de $g$ en $\mathcal I$. La simetría espacial implica que $v,g$ son pares, y $c(0)=0$. En particular,
$$
      v(r)-v(0)=\tfrac12 a(0)r^2+O(|r|^{2+\beta}),\qquad
      g(0)-g(c)=\frac{c^2}{2a(0)}+O(|c|^{2+\beta}).
 \tag{794}
$$
Esto incluye $c_*=0$. La cadena previa ya lo dedujo en 082, antes de (782). No se usó la nueva expansión para excluir la faceta en los insumos de la prueba.

De $U(q,h)=c(q+h)-c(q-h)$ resulta $U(q,h)=2h a(q)+O_K(h^{1+\beta})$. Para las escalas de (620) se sigue por (639)
$$
 \begin{aligned}
     \sigma_T(q)&=(2a(q)T)^{1/3}(1+O_K(T^{-\beta/3})),\\
     w_T(q)&=(2a(q)T)^{2/3}(1+O_K(T^{-\beta/3})).
 \end{aligned}
 \tag{795}
$$
En efecto $h_T=1/\sigma_T$ tiende uniformemente a cero por (620). Primero $\sigma_T^3/T=U(q,h_T)/h_T\asymp 1$, luego se sustituye $h_T=O_K(T^{-1/3})$ en el error. Éstas son las unidades por secantes. El factor $2a(q)$ de (795) no es la constante de varianza de la altura.


## 3. Tres lecturas con los mismos órdenes de fluctuación

Sean $A\ge0$ fijo, $x,y$ enteros deterministas y $T$ grande. Consideramos cualquiera de las variables $Y$ siguientes.

* Para la recta, $Y=W_T(q;y)=h_y(T)+qy$ desde $h_i(0)=-qi$.
* Para la semilla en $x$, $Y=H^+_{0,T}(x,y)+q(y-x)$ cuando $|y-x-Tc(q)|\le A T^{2/3}$. El núcleo $H$ vale $-\infty$ sin acceso en las composiciones. Sólo al leer la altura ponemos $H^+=\max(0,H)$. Se mantiene la ley ordinaria, sin condicionar en el acceso.
* Para el tránsito de equilibrio minimizante $\nu^q$, con entrada independiente de los relojes del intervalo y $x_0=y-\lfloor Tc(q)\rfloor$, usamos $Y=h_y(T)-h_{x_0}(0)+q(y-x_0)$. El ancla aditiva es arbitraria.

Sea $\mathcal G$ la información de entrada, trivial para recta y semilla. Para $T\ge T_0(K,A)$ y todo $p\ge1$ fijo se tiene
$$
 \begin{aligned}
      \|Y-Tv(q)\|_p&\le C_{K,A,p} T^{1/3},\\
      \inf_{b\ \mathcal G\text{-medible}}\mathbb E|Y-b|
                               &\ge d_{K,A} T^{1/3},\\
      d_{K,A}^2 T^{2/3}\le\mathbb E\operatorname{Var}(Y\mid\mathcal G)
                      &\le\operatorname{Var}Y\le C_{K,A} T^{2/3}.
 \end{aligned}
 \tag{796}
$$
Además para cada $0<\epsilon<1$ hay $d_{K,A,\epsilon}>0$ tal que en un conjunto de entradas de probabilidad $\ge1-\epsilon$
$$
          \inf_{z\in\mathbb R}\mathbb E(|Y-z|\mid\mathcal G)
                                \ge d_{K,A,\epsilon} T^{1/3}.
 \tag{797}
$$
Son (622)–(623) con (795), aumentando el radio permitido de la semilla en unidades de $w_T$ por una constante uniforme. En (797) puede aumentarse también el umbral de tiempo según $\epsilon$. La primera varianza de (796) está promediada en la entrada. La declaración condicional sobre un conjunto grande de entradas es (797).

Para la media, (661) y su consecuencia para la semilla dan en ambas lecturas $Tv(q)-\mathbb E Y\asymp T^{1/3}$ con el centro de tangente. Para el tránsito se tiene $\mathbb E Y=Tv(q)$ exactamente por (37) y estacionariedad. Estas afirmaciones y (796) prueban (791)–(792) para $T$ grande tomando $q=0$ en la recta. En $1\le T\le T_0$ hay cota de segundo momento por el cono de 001. El evento sin marcas en cero y el evento con al menos una allí dan respectivamente $B_T=0$ y $B_T\ge1$, ambos con probabilidad uniformemente positiva en ese intervalo. Por la fórmula de varianza con una copia independiente se tiene un piso positivo, y se ajustan las constantes de (791).

## 4. No degeneración y centro de forma

Para toda sucesión $T\to\infty$ se pueden variar la pendiente $q$ en el compacto y los sitios dentro del rango de §3. Entonces
$$
               \frac{Y-Tv(q)}{T^{1/3}},\qquad
               \frac{Y-\mathbb E Y}{T^{1/3}}
$$
son familias ajustadas, y en toda subsucesión que converja en ley convergen los momentos de cada orden fijo. En efecto los momentos superiores están uniformemente acotados por (796) y Jensen. En particular la varianza de cualquier límite es $\ge d_{K,A}^2$, lo que excluye las masas puntuales. Para la semilla, con $z=(y-x-Tc(q))/T^{2/3}$,
$$
    \frac{Tg((y-x)/T)+q(y-x)-Tv(q)}{T^{1/3}}
          =-\frac{z^2}{2a(q)}+O_{K,A}(T^{-\beta/3})
 \tag{798}
$$
por (793). Esto muestra cómo pasar del centro tangente al de forma. La lectura de la semilla conserva el mismo orden de momentos y piso de varianza al centrar $H^+$ por $Tg((y-x)/T)$. Por (10) la probabilidad de que la lectura use el piso por falta de acceso es exponencialmente pequeña. La variable de valor $-\infty$ conserva las conclusiones en ley en la recta extendida, sin atribuirle momentos finitos.


## 5. Radio del origen y tiempo de coalescencia

Para la recta, el plano y el equilibrio sea $I_y$ el menor origen ganador al corte inicial o el mayor, con una misma elección extrema para todos los destinos. Las estimaciones (668)–(670) y (795) implican
$$
 \begin{aligned}
    \|I_y-y+Tc(q)\|_p&\le C_p T^{2/3},\\
    \mathbb P\{I_y\in J\}&\le C |J|\,T^{-2/3},\\
                    \operatorname{Var} I_y&\asymp T^{4/3},
 \end{aligned}
 \tag{799}
$$
para todo intervalo determinista $J$ de sitios, con $|J|$ su cardinal. La primera cota sigue del confinamiento de todos los óptimos. La segunda acota también la probabilidad de quedar en un intervalo de radio $\delta T^{2/3}$ en torno a la media por $C(2\delta+T^{-2/3})$, de donde el piso de la tercera. Todo límite del origen centrado por $y-Tc(q)$ y dividido por $T^{2/3}$ tiene densidad acotada. Las conclusiones siguen vigentes si la recta tiene edad previa arbitraria determinista antes del corte en que se mide el origen.

En equilibrio prolongado hacia el pasado sea $A_n$ la edad de la separación de los dos elegidos hacia sitios del mismo tiempo a distancia $n$. Por (671) para $T\ge1$
$$
      \mathbb P(A_n>T)\asymp \min(1,n/T^{2/3}),\qquad
      \mathbb P(A_n\le T)\le C_p (T^{2/3}/n)^p .
 \tag{800}
$$
Para incluir un intervalo de tiempos acotados usamos las escalas extendidas de 091. Se obtiene así escala de separación $n^{3/2}$. El piso de fluctuación del origen en (799) concierne a la entrada libre. Para orígenes y destinos prescritos se requiere un estudio distinto en cortes intermedios.

## 6. Normalización de la parábola y del equilibrio

Para comparar con un campo de pérdida parabólica unitaria y equilibrio de varianza dos por unidad de espacio, definamos
$$
          s(q)=\left(\frac{a(q)\chi(q)^2}{2}\right)^{1/3},
                   \qquad l(q)=\frac{2s(q)^2}{\chi(q)} .
 \tag{801}
$$
Son las únicas constantes positivas que satisfacen $l^2=2a s$ y $l\chi=2s^2$. Con altura $s T^{1/3}$ y longitud transversal $l T^{2/3}$, la pérdida determinista de (798) para desplazamiento transversal $z l T^{2/3}$ es $-z^2+o(1)$ en unidades de altura. La varianza espacial del equilibrio en esa misma longitud transversal es $2|z|+o(1)$ en unidades de altura al cuadrado, por (775). En un tiempo macroscópico fijo $t>0$ la primera pérdida es $-z^2/t$ por la misma sustitución. Estos cálculos fijan las unidades candidatas para la identificación. La cota de varianza y la regularidad de segundo orden por sí solas no determinan las distribuciones.

