# 038 · Dos perfiles locales independientes en los extremos

14 de diciembre de 2026, versión 1. BD lateral bilateral sobre $\mathbb Z$, relojes ordinarios de tasa uno. Usamos 001 v2 §§1, 2 y 4, 002 v2 §1, 007 v2 §§2–3, 010 v2 §1, 016 v1 §1, 025 v2, 030–032 v1, 033 v2 §§1–4 y 037 v1 §§1 y 4. Para dos ventanas pequeñas de extremos se construye un acoplamiento exacto en el buen evento. La suma de los dos perfiles resultantes representa las diferencias del núcleo, sin especificar la ley de su valor en el centro.

## 1. El perfil que corresponde al origen

Para una altura $f$ sea
$$
       (\mathcal B f)_i=\max\{f_{i-1},f_i+1,f_{i+1}\}.
$$
Esta aplicación simultánea a todas las columnas sólo define un perfil auxiliar. Denotemos por $U_i$ la actualización genuina de una sola columna. Su traspuesta para el máximo de sumas es $U_i^*$, que aumenta en uno la coordenada $i$ y lleva las dos vecinas al máximo con el antiguo valor en $i$, dejando las demás fijas. Para cada $i$ se tiene
$$
                   \mathcal B U_i= U_i^*\mathcal B .
 \tag{219}
$$
En la columna central ambos lados dan $(\mathcal B f)_i+1$, pues $(\mathcal B f)_i$ ya domina las alturas vecinas. En $i\pm1$ se toma el máximo de $(\mathcal B f)_{i\pm1}$ con $(\mathcal B f)_i$. En el resto no cambia $\mathcal B f$.

Para una losa $[0,t]$ y su ambiente invertido en el tiempo con núcleo $\widehat H$, se sigue
$$
 \max_{m\in\mathbb Z}\{H_{0,t}(x,m)+(\mathcal B f)_m\}
       =\max_{|l|\le1}\left\{\mathbf1_{\{l=0\}}
                 +\max_j(f_j+\widehat H_{0,t}(j,x+l))\right\}.
 \tag{220}
$$
Se trasponen las actualizaciones en orden inverso y se utiliza (219). A entrada finita en cada coordenada se justifica por los conos en los dos sentidos. Para cada coordenada $x$ sólo se consultan listas en una caja finita aleatoria y su vecindad. La identidad vale también para entrada $-\infty$ salvo en un sitio $j$. Por consiguiente si $m$ es óptimo a la izquierda de (220) y $j$ da el máximo de $(\mathcal B f)_m$, entonces $|m-j|\le1$ y $j$ es origen óptimo de al menos una de las tres lecturas interiores del lado derecho. En efecto conservar sólo $f_j$ deja invariante el máximo izquierdo y, por igualdad, también el derecho. Esto controla incluso los empates.

Para una altura con gradientes de ley $\nu^{-r}$, la ley de diferencias de $\mathcal B f$ será la del perfil local en el origen. La ley correspondiente al destino es la de diferencias de una altura con gradientes $\nu^r$. Las dos referencias tienen sentidos opuestos y en la primera interviene (219).

## 2. Afirmación y escala de separación

Trabajamos bajo (188) en los compactos y con $x_0,y_0,\mathcal D$ de 037 §1. Elegimos dos intervalos enteros $I,J$ que contienen a $x_0,y_0$ respectivamente, con $I\times J\subset\mathcal D$, y ponemos $l=|I|+|J|$. Para $a\ge1$, definimos un radio de pendiente por
$$
 \begin{aligned}
  \rho_\pm(u)&=v(r\pm u)-v(r)\mp cu,\\
  d(a)&=\min\{u\ge\delta:\ \min(\rho_+(u),\rho_-(u))/u
                                    \ge K_0 a Q/T\}.
 \end{aligned}
 \tag{221}
$$
Se elige $K_0$ suficientemente grande, fijo según los compactos. Tomamos $a\le a_0 T/Q$ con $a_0$ suficientemente pequeño. El mínimo existe y está en un intervalo pequeño prefijado, pues los cocientes de convexas son no decrecientes y en el extremo de ese intervalo son uniformemente positivos por (185). Se usa (189) para incluir $\delta$. Ambas razones a distancia $\delta$ son al menos $Q/T$ y la menor es exactamente ese valor. Con $K_0>1$ hay igualdad en (221). En particular
$$
     \delta\le d(a)\le C\sqrt{a Q/T}\,L^3 .
 \tag{222}
$$
Para esto se aplica (185) a la menor razón, usando $d(a)\ge h\ge L^3/\sqrt T$. Si se tiene $\rho_\pm(u)\ge b u^2$ en ambos lados a distancias pequeñas fijas, entonces $d(a)\le C a Q/T$ para $a_0$ ajustado.

Existe un acoplamiento del ambiente del núcleo con dos alturas $f,g$ de gradientes **independientes entre sí**, de leyes $\nu^{-r},\nu^r$ respectivamente, tal que salvo probabilidad
$$
                         C_p a^{-p}+ C l\,d(a)
                    \qquad\text{para cada }p\ge1,
 \tag{223}
$$
hay acceso en toda la caja y simultáneamente para $x\in I,y\in J$,
$$
       H_{0,T}(x,y)-H_{0,T}(x_0,y_0)
              =(\mathcal B f)_x-(\mathcal B f)_{x_0}+g_y-g_{y_0}.
 \tag{224}
$$
Las comparaciones valen también para $H^+$ en ese evento. El acoplamiento puede depender de $a$. No se declara independencia entre el valor central del núcleo y estos dos campos. La prueba utiliza las dos mitades disjuntas de los relojes.

## 3. Posición al corte central y ley de los comparadores

Sea $t=T/2$ y $m_0=x_0+ct$. Con probabilidad de fallo $\le C_p a^{-p}$ toda pareja de la caja tiene acceso y todos sus sitios óptimos a tiempo $t$ están en
$$
                     |m-m_0|\le C_* a Q.
 \tag{225}
$$
La primera condición sale de los frentes, por unión sobre un número polinómico de parejas a distancia interior del frente. Para la segunda se aplica 037 §4 a las esquinas inferior izquierda y superior derecha y se usa el orden de los sitios óptimos extremos al corte. Con origen fijo este orden en el destino es el de 016 §1, usando el perfil a tiempo $t$ como precios. Con destino fijo se intercambian prefijos de dos rutas cruzadas y se preserva la suma de sus premios. Al invertir un orden estricto de los sitios al corte, los dos nuevos recorridos deben seguir siendo óptimos. Esto prueba monotonía de mínimos y máximos también en el origen. Se pueden mover las dos coordenadas sucesivamente porque todas las parejas tienen acceso. El desajuste entre los centros $y-ct$ y $m_0$ se absorbe en $C_*$.

Describamos una comparación para una losa de duración $t$ y velocidad $c_0$, con pendiente base $p_0$ igual a $r$ o a $-r$, y $c_0=c$ o $-c$ respectivamente. Para $p_0=-r$ se utiliza la paridad, que intercambia las dos razones de (221). Para cada signo elegimos $q=p_0\pm\lambda$, $\lambda\in[d(a),2d(a)]$ con maximal de (179) a lo sumo $C M$, como en 033 §3. Esto es posible porque $d(a)\ge h$ y se controla la masa de todos los intervalos centrados en $p_0$ desde ese radio en adelante. Para radios menores que $d(a)$ se aplica (179) con la medida restringida al intervalo de radio $3d(a)$ como allí. Se fija de antemano el tope de $d(a)$ para que esos precios pertenezcan al margen disponible.

Para un destino $z$ determinista del comparador, queremos que los óptimos desde el equilibrio a precio $q$ partan estrictamente a la izquierda de $z-c_0t-C' aQ$ si $q>p_0$ y estrictamente a la derecha de $z-c_0t+C'aQ$ si $q<p_0$. Tomamos $C'=C_*+10$. Se exige esto en una cantidad fija de destinos. Para cada uno, tomemos como punto de comparación $u$ el entero inferior a la primera frontera o el entero superior a la segunda. Sea
$$
       G=v(q)-v(p_0)-c_0(q-p_0),\qquad b=TG/B .
$$
Por (221) y el orden de las secantes, $b\ge K_0 a\lambda Q/B\ge K_0 a$. Así, eligiendo $K_0\ge 8(C'+1)$,
$$
       tG-(q-p_0)(z-u-c_0 t)\ge TG/4 .
 \tag{226}
$$
Por (191), $|v'(q)-c_0|\le C\sqrt{MG}$. Si $g^q$ es la altura del comparador desde un equilibrio independiente de los relojes de la losa, se tiene
$$
 \begin{aligned}
 \|g^q_z(t)-g^q_u(0)-t v(q)+q(z-u)\|_s
      &\le C_s(B+\sqrt{1+a Q+T\sqrt{M G}}\,L^{3/2})\\
      &\le C_s B\sqrt b .
 \end{aligned}
$$
Se aplican (180) y (168), como en (192), usando $Q\le B^2/L^3$ y $T\sqrt{MG}=B^2\sqrt b/L^3$. El máximo sobre orígenes del lado incorrecto, restado $g^q_u(0)$, está acotado por la lectura de recta de precio $p_0$ menos $p_0(z-u)$ más el supremo con deriva de (193) a partir de $u$. El coste de este último es $C_s B$ por $\lambda\ge h$ y el error de la recta respecto de $tv(p_0)$ cuesta lo mismo por (182) a horizonte $T$. Por (226), Markov a orden alto da la posición deseada, salvo probabilidad $C_p a^{-p}$, incluyendo todos los empates.

## 4. Dos losas disjuntas

En la última mitad, de $t$ a $T$, iniciemos tres equilibrios con gradientes ordenados a las pendientes $q_-<r<q_+$ de §3 y un mismo futuro. Se pueden acoplar por 007 §§2–3, tomando por ejemplo el mismo pasado auxiliar independiente. El orden se mantiene por 001 §4. Llamemos $g^-,g,g^+$ a las alturas al final. Aplicamos §3 a los dos extremos de $J$. Por monotonía de los orígenes extremos en el destino, en todo $J$ los óptimos del precio alto nacen a la izquierda de la banda (225), y los del precio bajo a la derecha. Se usa $|y-ct-m_0|\le Q/512+1$. Para cualquier $x\in I$ y destinos consecutivos $y,y+1\in J$, cruzando en esta mitad como en (216),
$$
     g^+_{y+1}-g^+_y\le H_{0,T}(x,y+1)-H_{0,T}(x,y)
                                 \le g^-_{y+1}-g^-_y .
 \tag{227}
$$
Los sitios al corte del núcleo original se comparan con los de los dos equilibrios mediante (225). Los precios de entrada de las dos rutas intercambiadas se conservan en la suma.

En la primera mitad, de cero a $t$, tomamos los relojes invertidos en el tiempo. Se usan tres equilibrios de pendientes $q_-<-r<q_+$ elegidas ahora con $p_0=-r$, con otra entrada ordenada independiente de todo lo anterior y de estos relojes. Sean $f^-,f,f^+$ las alturas al final de esa evolución invertida. La identidad (220) convierte los dos perfiles exteriores después de aplicar $\mathcal B$ en máximos con precios al corte $t$ para el núcleo original. Para cada extremo $x$ de $I$ aplicamos §3 a los tres destinos invertidos $x-1,x,x+1$. Como $|x+l+ct-m_0|\le Q/512+1$ para $|l|\le1$, todos los sitios óptimos al corte para los precios altos están a la izquierda de (225), y los de precios bajos a la derecha, aun pagando la distancia uno entre $m$ y $j$ de (220). Por monotonía de los sitios extremos también vale en todo $I$. Intercambiando prefijos en la primera mitad, para cada $y\in J$ se tiene
$$
 \begin{aligned}
  (\mathcal B f^+)_{x+1}-(\mathcal B f^+)_{x}
          &\le H_{0,T}(x+1,y)-H_{0,T}(x,y)\\
          &\le(\mathcal B f^-)_{x+1}-(\mathcal B f^-)_{x}
                      \qquad(x,x+1\in I).
 \end{aligned}
 \tag{228}
$$
En efecto, para la primera desigualdad el camino desde $x+1$ del precio alto termina al corte a la izquierda del que parte de $x$ hacia $y$. Las dos rutas se encuentran antes del corte y el intercambio da un competidor del precio alto desde $x$ y otro desde $x+1$ hacia $y$.

Las excepciones de §3 y del acceso en toda la caja cuestan en total $C_p a^{-p}$. Las cotas se aplicaron en un número fijo de sitios, salvo la unión de fallos exponenciales para el acceso. Por orden, integridad y diferencia de medias, en cada arista la probabilidad de que los gradientes de los dos precios exteriores difieran es a lo sumo $q_+-q_-\le4d(a)$. Esta afirmación usa las marginales estacionarias sin condicionar en los cruces. Por unión, salvo coste $C l\,d(a)$ los tres perfiles finales de la segunda mitad tienen los mismos incrementos en $J$, y los tres de la mitad invertida los mismos en $I$ ampliado por un sitio en cada extremo. Las diferencias sucesivas de sus imágenes por $\mathcal B$ coinciden entonces en $I$ pues sus alturas difieren por constantes en la ampliación. Por (227) y (228), sumando incrementos se obtiene (224). Los perfiles centrales $f,g$ dependen de dos entradas independientes y de dos conjuntos de relojes disjuntos. Esto prueba la independencia de las diferencias, aun cuando en (224) se utilice el mismo núcleo completo para ambas comparaciones.

## 5. Alcance a pendiente típica

Para una pendiente fija con $M(r)<\infty$ y (168) en su entorno, se toma $M=M(r)$ en (188). Por (189) se tiene $Q\le C_r T^{2/3}L$, de modo que $d(a)\le C_r\sqrt a\, T^{-1/6}L^{7/2}$ por (222). Así, si
$$
                   |I|+|J|=o(T^{1/6}/L^{7/2}),
 \tag{229}
$$
la ley del campo de diferencias de $H^+$ de (224) dista en variación total $o(1)$ de la ley de la suma indicada. Basta tomar $a$ fijo grande y pasar primero al límite en $T$, luego en $a$. Se conserva el requisito $I\times J\subset\mathcal D$, automático a tiempo grande bajo (229) por $Q\ge T^{1/3}$ y el anclaje en el centro. Esto incluye Lebesgue casi toda pendiente interior.

Si además $\rho_\pm(u)\ge b u^2$ localmente, entonces $Q$ es comparable con $T^{2/3}L$ y $d(a)\le C_r a T^{-1/3}L$. En ese caso se puede ampliar (229) a $o(T^{1/3}/L)$. Sobre el buen evento se anulan todas las diferencias mixtas del núcleo en el rectángulo. La ley del valor de anclaje y su posible dependencia de las dos ventanas quedan abiertas.
