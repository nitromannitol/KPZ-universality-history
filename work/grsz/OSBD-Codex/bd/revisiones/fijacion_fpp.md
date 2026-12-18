# Fijación del destino y oscilación con dos extremos prescritos

Propuesta independiente para revisión, versión 1. Santiago de Chile, 2026-12-15 01:21:33 -0300. BD clásico de adhesión lateral en $\mathbb Z$, relojes ordinarios independientes de tasa uno, tiempos reales deterministas y retornos en el mismo campo de Poisson. El núcleo $H_T(i,y)=H_{0,T}(i,y)$ parte de altura cero en $i$ y $-\infty$ fuera. El piso $H_T^+=\max(0,H_T)$ se aplica sólo al leer. Usamos $\ell(t)=\log(2+t)$, $L=\ell(T)$, la recta de alturas iniciales $-pj$ con lectura corregida $W_T(p;y)$ y $g,v,R$ de 002_afin.md v2 §1. La dirección $c$ pertenece a un compacto de $\mathcal I$, con margen en el intervalo de 010_semilla.md v2 §1. Es decir $p=R(c)$ permanece en un compacto de $(-r_*,r_*)$ y $c\in\partial v(p)$. Admitimos varias direcciones de apoyo a un mismo precio. Los centros y extremos de las estimaciones de probabilidad se fijan antes del muestreo.

La inspiración es la fijación del destino y la suma por partes en [Fluctuations and curvature in planar first-passage percolation, manuscrito archivado del 13 de diciembre](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T145302Z/planar.tex), líneas 1395–1482. Aquí la regla de pares, el premio de adhesión lateral, los accesos, los empates y la preservación de una ganancia en el acoplamiento son propios de BD. El promedio en la posición del destino nos permite exigir **igualdad exacta** de los maximizadores de dos funciones después de restar una constante. Además pasamos a un único par de extremos mediante asociación de funciones crecientes de Poisson. No se importa ningún teorema del preimpreso.

Los insumos locales son 001_insercion.md v2 §§1–4, 002_afin.md v2 §1, 007_equilibrio.md v2 §§1–2 y 010_semilla.md v2 §§1–2 para el acceso, los conos y los gradientes, 013_penalizacion.md v2 §2 y 015_sesgo.md v2 §1 para la aproximación por entradas penalizadas, 032_apoyos.md v1 §3 para (185), 046_vecinas.md v1 §1 para (273)–(275), 072_centrado.md v1 §1 para (441), 081_separacion.md v1 §1 para (506) y 082_hueco.md v1 §§3–5 para la separación de un sitio. Se usa (506) también al habilitar (185) en un entorno de cero. El apartado de mejoras con insumos locales de tangencia usa 033_semilla.md v2 §1 o 056_potencias.md v1 §§1–4 según se indique. Toda conclusión que use una nota pendiente de revisión queda sujeta a ella. En particular no se usa la exclusión de faceta de (517) ni la probabilidad de coalescencia de (519).

## Resultados propuestos

Sea $m$ cualquier entero a distancia a lo sumo uno de $cT$. Fijemos $0<\beta<1$ y una constante $\kappa>0$ suficientemente pequeña según el compacto de direcciones. Para $T$ grande, $T^\beta\le w\le\kappa T$ entero y cualquier $b\in\mathbb R$, si
$$
 \mathbb P\big\{|H_T^+(i,a)+p(a-i)-b|\le D\big\}\ge0.99
         \quad (|i|\le2w,\ |a-m|\le2w),
$$
entonces
$$
                  \boxed{\quad D^2\ge d\,w/L^2 .\quad}                  \tag{A}
$$
La hipótesis es puntual para cada par entero con un único centro común. No hay máximo dentro de la probabilidad ni se exige independencia entre pares. Se puede reemplazar por la cota superior $D$ para las primeras normas, cambiando $d$ mediante Markov.

Para $B=\sqrt{T/L}$ definamos $\delta_+,\delta_->0$ y $\delta,Q$ por
$$
     T[v(p\pm\delta_\pm)-v(p)\mp c\delta_\pm]=B,\qquad
        \delta=\max(\delta_+,\delta_-),\qquad Q=B/\delta .
$$
Obtenemos
$$
 \boxed{\begin{aligned}
    \inf_{b\in\mathbb R}\mathbb E |H_T^+(0,m)-b|
                      &\ge d/(\delta L^2),\\
    \operatorname{Var} H_T^+(0,m)
                      &\ge d/(\delta^2 L^4)
                        \ \ge d'\,T^{1/3}L^{-23/3}.
 \end{aligned}}                                                    \tag{B}
$$
La constante de (B) es uniforme en el compacto anterior. Con las escalas de 056 v1, a precios no nulos con curvatura finita positiva en los dos lados, se alcanza $d\,T^{2/3}L^{-4}$ como piso de la varianza. Se precisan abajo las hipótesis. Se trata de la semilla con ambos extremos prescritos. El paso a una lectura desde la recta exige un argumento adicional.

## Coste de pasar de la semilla clásica a la de pares

Sea $P_T(i,y)$ el núcleo que actualiza $(x,y)\mapsto(\max(x+1,y),\max(x,y))$ en la arista de cada marca. Conservamos el $-\infty$ en las celdas inaccesibles al componer. Por (275) de 046 v1 §1,
$$
    \max(H_T(i,y),H_T(i,y-1)-1)
                   =\max(P_T(i,y),P_T(i+1,y)-1).
$$
En el mismo ambiente y en todos los compactos de direcciones antes descritos vale
$$
                    \mathbb E|P_T^+(i,y)-H_T^+(i,y)|\le C.           \tag{C}
$$
Para la diferencia positiva en ese orden se usa directamente (275) y (57) de 010 v2 §2. Para el otro signo sea $s$ la primera marca de la arista $i$ en la regla de pares. Si $s\le T$, tras esa marca el perfil desde $i$ domina el dato de altura cero en $i$, $-1$ en $i+1$ y $-\infty$ fuera. Por (275) en el tiempo restante,
$$
                      P_T(i,y)\ge H_{s,T}(i,y).
$$
Por espera $H_T^+(i,y)\ge H_{s,T}^+(i,y)$, con la convención de poner cero a la segunda lectura si $s>T$. Basta acotar la diferencia de sus medias. Condicionalmente en $s\le T$ y su valor, los relojes posteriores son ordinarios e independientes. Para $s\le\epsilon T$ con $\epsilon$ pequeño fijo, las dos direcciones $(y-i)/T$ y $(y-i)/(T-s)$ están en un compacto interior algo mayor. En él (73) de 013 v2 §2 permite reemplazar sus dos medias por $\mu_T^b(y-i),\mu_{T-s}^b(y-i)$ de 015 v2 §1, con coste constante y precio fijo $b$ estrictamente mayor que el máximo módulo de las pendientes de ese compacto y menor que $r_*$.

La diferencia de estas últimas medias es $\le Cs$. En efecto para la entrada $-b|j-i|$ todos los gradientes anteriores a la marca del sitio $y$ quedan entre los de las rectas $\pm b$ en los mismos relojes por orden de gradientes de 007 v2. La ganancia instantánea es $\max(1,\eta_y,-\eta_{y+1})$. Por compensación en la ventana de longitud $s$ y los primeros momentos uniformes de 010 v2 §2, su media integrada es $\le Cs$. Así el coste en la diferencia de medias es $\le C(1+s)$ en este rango. Para $s>\epsilon T$ se integran las cotas crudas $C(1+T)$ con la cola exponencial de la primera marca. Aquí se comparan $\mathbb E H_T^+$ con la mezcla de medias posteriores a $s$ sin condicionar el primer sumando. Esto prueba (C).

La regla de pares tiene además acceso simultáneo en los $O(T^2)$ pares del rectángulo salvo error exponencial. Para alcanzar un extremo a distancia $d$, esperar las $d$ marcas exteriores en el orden debido requiere suma de $d$ exponenciales de media uno. En los pares considerados $d/T$ está separado de uno. La desigualdad de Monge
$$
                P_T(i,a)+P_T(j,y)\ge P_T(i,y)+P_T(j,a)
            \qquad (i<j,\ a<y)
$$
rige sin piso. Si son posibles las dos rutas cruzadas, se intercambian en su encuentro. El único cruce sin coincidencia de sitios consiste en intercambiar los dos sitios de una misma arista en la misma marca. Las dos permanencias dan un premio total de uno en lugar de cero y permiten permutar los sufijos. El resto de la prueba no requiere usar Monge sobre entradas con piso.

## Localización del destino penalizado

Para demostrar (A) basta excluir una sucesión con $T\to\infty$, $D=o(\sqrt w/L)$ y la concentración supuesta. Por reflexión de la regla clásica podemos suponer $p\le0$. No se invoca simetría espacial de la regla de pares. En esa regla fijemos
$$
  \lambda=L^{-3},\qquad M=\lceil L^{16}\rceil,\qquad
  F_i(a)=\max_{y\in\mathbb Z}
        \{P_T(i,y)+p(y-i)-\lambda|y-a|\}-b .
$$
A partir de aquí $b$ es el centro común del enunciado. El máximo es finito y alcanzado por el cono desde la semilla. Usamos
$$
      I=\mathbb Z\cap[-w/2,-w/4],\qquad
      J=\mathbb Z\cap[m-w,m+w].
$$
Para $j\in I\cup\{0\}$ y $a\in J$, salvo probabilidad $o(1)$ uniforme en cada par determinista, afirmamos que todos los destinos óptimos distan a lo sumo $M$ de $a$ y
$$
     0\le F_j(a)-[P_T(j,a)+p(a-j)-b]\le L^{12}.                    \tag{D}
$$
Los poderes de logaritmo sólo sirven para que los errores sean despreciables a todas las escalas $w\ge T^\beta$.

Sea $Z_q(y)=\max_k\{P_T(k,y)+q(y-k)\}$. Por (273)–(274) de 046,
$$
        Z_q(y)=W_T(q;y)+(\eta_y^q(T)-1)^+-(q-1)^+
$$
en los mismos relojes. Por (441) junto con las normas indicadas en 072 §1 y los momentos de los gradientes, $Z_q(y)=Tv(q)+O_{L^1}(\sqrt T)$ para los precios utilizados. Por (506) de 081 y la misma identidad,
$$
    \left\|\max_{|z|\le N}|Z_q(a+z)-Z_q(a)|\right\|_2
                          \le C\sqrt N\,\ell(N)^{3/2}\quad(N\ge1).
$$
Para los incrementos negativos se aplica (506) desde el extremo izquierdo y se usa la desigualdad triangular. Para la corrección basta la suma de los cuadrados sobre $2N+1$ sitios con norma uniforme.

Pongamos $q_\pm=p\pm\lambda/2$. Salvo un fallo $o(1)$, todo origen de $Z_{q_-}(a)$ está estrictamente a la derecha de $0$ y todo origen de $Z_{q_+}(a)$ estrictamente a la izquierda de $-w/2$. Hay dos verificaciones.

* Si $w\le T^{3/4}$, los orígenes prohibidos para $q_-$ tienen premio a lo sumo $Z_p(a)-\lambda a/2$. Para $q_+$ tienen a lo sumo $Z_p(a)+\lambda(a+w/2)/2$. Restando estas cotas a $Z_{q_\pm}(a)$ la diferencia está acotada inferiormente por
$$
         d_1 T\lambda^3\ell(1/\lambda)^{-6}
                          -C\lambda(w+1)-E,\qquad \mathbb E|E|\le C\sqrt T .
$$
Se usó (185) de 032 con precio $p$ y subpendiente $c$, habilitado por (506). La diferencia es positiva salvo error $o(1)$.

* Si $w>T^{3/4}$, probamos directamente los candidatos $k=w$ para $q_-$ y $k=-w$ para $q_+$. En efecto $|b-Tv(p)|\le D+C\sqrt T$. Esto se sigue en el par $(0,m)$ por la concentración supuesta, el control (441) con el redondeo del centro y Markov. También
$$
         P_T(k,a)+p(a-k)\ge b-D-L^2
$$
salvo probabilidad $\le0.01+o(1)$ por (C) y acceso. Este último error constante puede mantenerse y dar (D) con fallo $0.02+o(1)$, suficiente abajo. Para obtener incluso $o(1)$ observamos que el control de 072 §1 en primera norma para cada uno de los dos pares, combinado con la concentración supuesta, da
$$
          |Tg((a-k)/T)+p(a-k)-b|\le D+C\sqrt T .
$$
Por (C) se tiene entonces $P_T(k,a)+p(a-k)\ge b-D-o_{\mathbb P}(\lambda w)$, puesto que $\sqrt T=o(\lambda w)$. Al introducir $q_\pm$ el candidato gana al menos $\lambda w/4$ frente a las cotas de los orígenes prohibidos, salvo $o_{\mathbb P}(\lambda w)$ y $O(D)$, que son despreciables. Esto prueba la afirmación.

Si $y>a$, tomemos un óptimo $k>0$ de $Z_{q_-}(a)$. Por Monge, para $j\in I\cup\{0\}$,
$$
 \begin{aligned}
    P_T(j,y)-P_T(j,a)+p(y-a)-\lambda|y-a|
          &\le P_T(k,y)-P_T(k,a)+q_-(y-a)-\lambda|y-a|/2\\
          &\le Z_{q_-}(y)-Z_{q_-}(a)-\lambda|y-a|/2 .
 \end{aligned}
$$
Si el lado izquierdo es finito los accesos necesarios siguen también del cruce. Para $y<a$ se usa $q_+$ y un origen a la izquierda de $j$. Por la norma maximal de $Z$, la probabilidad de superar o igualar cero en algún radio $|y-a|\ge M$ sobre el buen evento es a lo sumo
$$
      C\sum_{d\ge0}
          \frac{\ell(2^{d+1}M)^3}{\lambda^2 2^d M}
                          \ \le\ C\frac{\ell(M)^3}{\lambda^2 M}=o(1).
$$
Hasta radio $M$, la misma norma es $O(L^8\ell(M)^{3/2})=o(L^{12})$. Tomando el candidato $y=a$ para la cota inferior queda demostrado (D).

## Igualdad del destino para la mayoría de las posiciones de fijación

Para evitar confusión con los núcleos denotemos por $A=8(D+2L^{12})$ la altura de recorte. Se tiene $A=o(\sqrt w/L)$ y $A\to\infty$. Fijemos $i\in I$. En el acceso simultáneo, la diferencia
$$
                      y\longmapsto P_T(i,y)-P_T(0,y)
$$
es entera y no creciente en todo $[m-2w,m+2w]$ por Monge. Con probabilidad al menos $0.96-o(1)$ su variación total allí es $\le4(D+L^2)$. Basta usar la concentración supuesta y (C) en los cuatro pares de las filas $i,0$ y las columnas extremas. La corrección afín a la diferencia es constante en $y$. El número de posiciones $a\in J$ donde la diferencia no es constante en $[a-M,a+M]$ es a lo sumo
$$
                   4(2M+1)(D+L^2)=o(w)
$$
en ese evento, ya que cada salto consume al menos una unidad y afecta a lo sumo $2M+1$ posiciones. Aquí se usa el carácter entero de los premios del núcleo de pares. El margen del intervalo es suficiente porque $M=o(w)$.

En los demás $a$, cuando vale la localización (D) en las dos filas, las funciones maximizadas en ese intervalo son idénticas salvo una constante y por tanto tienen el mismo conjunto de destinos óptimos. Por (C), la concentración puntual de los premios en las dos filas y (D), el suceso
$$
     \mathcal A_{i,a}=
       \{F_i(a),F_0(a)\text{ tienen un destino óptimo común},\
                            |F_i(a)|,|F_0(a)|\le A/4\}
$$
satisface
$$
                   \frac1{|J|}\sum_{a\in J}\mathbb P(\mathcal A_{i,a})
                                  \ge 0.9                                      \tag{E}
$$
a $T$ suficientemente grande, uniformemente en $i\in I$. Sólo se promedian las probabilidades, por lo que no se necesita localización simultánea en toda la caja.

## Conservación de la ganancia al desplazar una semilla

Escribamos $\operatorname{clip}_A(x)=\max(-A,\min(A,x))$ y
$$
             K(u,v)=\int_{-A}^A\operatorname{clip}_A(\max(u,v+z))\,dz .
$$
El parámetro $z$ es un precio relativo. Para cada $z\notin-pi+\mathbb Z$ se usa la construcción de 082_hueco.md v1 §§3–5 con $r=-p$. Las dos alturas iniciales son $-pi$ en $i$ y $z$ en cero. El precio terminal común es $py-\lambda|y-a|-b$. Al separar A una unidad a la izquierda se usa $-p(i-1)$ en $i-1$ y se mueve su fijación a $a-1$. La segunda semilla conserva posición, precio inicial y fijación. El acoplamiento de 082 §3 se decide con los valores anteriores a las marcas, sin utilizar el precio terminal. En el nuevo campo de ley ordinaria, indicado con prima, rige
$$
         U'_z=\max(F'_{i-1}(a-1),F'_0(a)+z)
                 \ \ge\ U_z=\max(F_i(a),F_0(a)+z) .
$$
En efecto cada ruta ganadora de la primera semilla se desplaza con su premio, su corrección afín total y su penalización invariantes. Cada ganadora de la segunda se conserva. Sólo se requiere que los precios terminales **antiguos** sean comunes para garantizar que las rutas ganadoras permanecen en su clase ganadora en los cortes.

En $\mathcal A_{i,a}$ tomemos el menor destino óptimo común $y$ y $\Delta=F_i(a)-F_0(a)\in-pi+\mathbb Z$. Los precios tales que
$$
                       1/8<g_0=\Delta-z<1/4
$$
forman un intervalo de longitud $1/8$ incluido en $[-A,A]$. El máximo antiguo es $F_i(a)$. En una ruta de la segunda semilla hacia $y$, elegida al retroceder con desempate por el menor predecesor óptimo para esa semilla, ocurre el único cambio de clase de 082 §4. En efecto la diferencia de las dos alturas a lo largo de la ruta es no decreciente y termina en $g_0$. Sus valores finitos pertenecen a $g_0+\mathbb Z$. Desde el primer valor positivo se mantiene en $g_0$ y el sufijo es óptimo para la primera semilla. Al sonar la marca de cambio de arista $k$ al tiempo $u$, los sitios anteriores $k,k+1$ son de las clases primera y segunda, y la arista se envía a $k-1$. Con silencio previo de $k-1,k,k+1$ durante $\tau$ y dos marcas del auxiliar en el intervalo de silencio se transporta la segunda ruta de $k+1$ a $k$, se cobra uno y se sigue el sufijo trasladado de la primera. La ruta mejorada **sale de la segunda semilla**, de modo que su destino $y-1$ sigue pagando la fijación en $a$. La ganancia respecto del máximo antiguo es al menos
$$
            1-g_0-p+\lambda(|y-a|-|y-1-a|)
                         \ge 1-g_0-p-\lambda\ge 1/2 .
$$
Se usa $p\le0$. Como $|U_z|\le A/4$ en el evento anterior, la ganancia recortada también es al menos $1/2$ para $T$ grande.

Precisemos la transferencia del silencio a este caso. Antes del recorte en el tiempo y en el sitio, la integral en $[-A,A]$ de la probabilidad de marca distinguida en el evento anterior es $\mathbb P(\mathcal A_{i,a})/8$ por unicidad. Exigir $u\ge1$, $|k|\le C T$ pierde $o(1)$ en esa integral, uniformemente para los $i,a$ considerados. En el primer fallo los conos de dos semillas a distancia $\ge w/4$ deben acercarse a distancia uno en la primera unidad de tiempo. En el segundo alguna abandona la caja de tamaño $CT$. También exigir que las antecesoras de la terna en la unidad anterior sean a lo sumo $l=\lceil C_1 L\rceil$ pierde $o(1)$. En efecto, antes de mirar la marca elegida el número esperado de marcas en la caja con más de $l$ antecesoras es $\le CT^2 e^{-dl}$ por Mecke y 082 §5. En cada caso la longitud de integración por ambiente es como máximo $1/8$.

A marca impuesta $(k,u)$ se comprimen sólo las antecesoras en $(u-1,u)$ con factor $1-\tau$, $\tau=1/(1+l)$. La aplicación inyectiva de 082 §5 preserva los dos perfiles justo antes de la marca, esa marca y el futuro. Conserva por tanto las lecturas penalizadas, el desempate terminal, la condición de recorte y el cambio en esa marca, con coste de densidad $\le e$. No hace falta que conserve los eventos auxiliares utilizados para demostrar (D) y (E). Se usa el evento $\mathcal A_{i,a}$ tal como está definido. Al deshacer Mecke se sigue contando a lo sumo una marca por precio y ambiente. Dada la configuración antigua con el silencio, el auxiliar independiente da las dos marcas con probabilidad $\ge d_2 L^{-2}$. Estas operaciones se aplican antes de promediar en $a$. Por (E) y la no negatividad del cambio fuera de los éxitos,
$$
  \frac1{|J|}\sum_{a\in J}\mathbb E\left[
          K(F_{i-1}(a-1),F_0(a))-K(F_i(a),F_0(a))\right]
                          \ge d_3 L^{-2}
                           \qquad(i\in I).                            \tag{F}
$$
Cada término se lee en una única ley ordinaria, ya que cada $z$ tiene las marginales correctas aunque el acoplamiento dependa de $z$. La acotación $|K|\le 2A^2$ justifica todas las integraciones.

## Suma por partes en la posición del destino

Fijemos $k=i-1<0$. Antes de tomar esperanzas comparemos
$$
      K(F_k(a-1),F_0(a))-K(F_k(a),F_0(a)).
$$
Por la desigualdad triangular para la distancia, $|F_k(a-1)-F_k(a)|\le\lambda$. Si definimos
$$
      U_a=\operatorname{clip}_A(F_k(a)),\qquad
      \Lambda_a=\int_{-A}^A\mathbf 1_{\{F_k(a)\ge F_0(a)+z\}}\,dz ,
$$
la diferencia escrita es
$$
              \Lambda_a(U_{a-1}-U_a)+e_a,\qquad |e_a|\le 2\lambda^2 .
$$
El integrando de la resta coincide con el linealizado salvo en el intervalo de precios donde cambia la opción maximizante. Su longitud es $\le\lambda$ y el error allí es $\le 2\lambda$ incluso cuando se cruza un nivel de recorte.

La diferencia $F_k(a)-F_0(a)$ es no creciente en $a$. Para $a<a'$ elijamos maximizadores $y$ de $F_k(a')$ y $z$ de $F_0(a)$. Si $y\le z$ conservamos las rutas y permutamos las posiciones de fijación. La suma de distancias no aumenta. Si $y>z$ aplicamos Monge para intercambiar destinos dejando $a$ unido a $z$ y $a'$ a $y$. En ambos casos las correcciones afines se conservan en suma. Así $F_k(a)+F_0(a')\ge F_k(a')+F_0(a)$. Por tanto $\Lambda_a$ es no creciente y está entre $0$ y $2A$. Para $J=[a_1,a_2]\cap\mathbb Z$,
$$
 \begin{aligned}
   \sum_{a\in J}\Lambda_a(U_{a-1}-U_a)
        &=\Lambda_{a_1}U_{a_1-1}-\Lambda_{a_2}U_{a_2}
                        +\sum_{a=a_1}^{a_2-1}(\Lambda_{a+1}-\Lambda_a)U_a .
 \end{aligned}
$$
El módulo es $\le 4A^2$ usando la monotonía y $|U_a|\le A$. Reemplazar $a-1$ por $a$ en la primera coordenada de (F) tiene coste promedio a lo sumo $4A^2/|J|+2\lambda^2$. Con las dos fijaciones iguales, al promediar sobre los $i$ consecutivos de $I$ la suma telescópica restante tiene módulo $\le4A^2/|I|$. En conclusión
$$
             d_3 L^{-2}\le C A^2/w+2\lambda^2 .
$$
Esto contradice $A=o(\sqrt w/L)$ y $\lambda=L^{-3}$. Queda probado (A) en la forma propuesta.

## Concentrar un único par concentraría todos los pares de un rectángulo

Sea $f_T(n)=\mathbb EH_T^+(0,n)+pn$. Supongamos que para ciertos $B,Q$ y $b_*$ se dispone de
$$
            |f_T(n)-b_*|\le C_0 B
                       \qquad(|n-cT|\le Q/64).                     \tag{G}
$$
Suponemos $B\ge1$, $Q\to\infty$ y que las direcciones en esa ventana están en un compacto admisible. Si hiciera falta se puede reducir el radio multiplicándolo por una constante fija. Pongamos $\delta=B/Q$. Por (73) y la concavidad de 015_sesgo.md v2 §1, $f_T(n)$ está a distancia aditiva uniforme $C$ de la función cóncava $\mu_T^b(n)+pn$ para un precio fijo $b$ con margen superior. Tomar las secantes a los dos extremos enteros de la ventana acota los módulos de sus diferencias adyacentes por $C'\delta$ en la mitad central. Para $|s|\le Q/256$ y todo $m$ a distancia a lo sumo uno de $cT$ resulta
$$
                   |f_T(m+s)-f_T(m)|\le C(1+\delta |s|).             \tag{H}
$$
La constante aditiva se paga en los dos extremos, una única vez.

Para $0<s\le Q/256$ entero, en un único campo de BD clásico escribamos $Z(x,y)=H_T^+(x,y)+p(y-x)$ y
$$
    U=Z(0,m),\quad V=Z(s,m+s),\qquad X=Z(0,m+s),\quad Y=Z(s,m).
$$
El déficit $G=U+V-X-Y$ es no negativo en acceso por el cruce de las rutas hacia los extremos invertidos. Para la regla clásica los saltos entran en el único sitio que suena, así que el encuentro es en un sitio. En el fallo de acceso los segundos momentos crudos $O((1+T)^2)$ y la cola exponencial dan $\mathbb EG^-\le C e^{-d T}$. Usando (H) y traslación,
$$
            \mathbb E|G|=\mathbb EG+2\mathbb EG^-
                                      \le C(1+\delta s).
$$
Las variables $U,V$ tienen la misma ley. Si $D_0=\mathbb E|U-\mathbb EU|$, se sigue
$$
         \mathbb E|X+Y-\mathbb E(X+Y)|
                             \le 2D_0+C(1+\delta s).                 \tag{I}
$$

Por asociación de funciones crecientes del proceso de Poisson,
$$
  \mathbb E|(X-\mathbb EX)+(Y-\mathbb EY)|
      \ge\mathbb E[\operatorname{sgn}(X-\mathbb EX)
                        ((X-\mathbb EX)+(Y-\mathbb EY))]
      \ge\mathbb E|X-\mathbb EX|.
$$
Lo mismo rige para $Y$. Para comprobar la asociación aquí, añadir marcas sólo mejora el máximo de una semilla, pues los movimientos adicionales se pueden omitir. Se condiciona primero en las cuentas de una partición finita en celdas espacio-temporales de medida finita, independientes y con las posiciones interiores uniformes. Las esperanzas condicionales de las dos funciones crecientes $\operatorname{sgn}(X-\mathbb EX)$ e $Y$ son crecientes en cada cuenta al realizar el aumento añadiendo una marca uniforme. La covarianza es no negativa por inducción en la cantidad de cuentas usando en una coordenada el producto de diferencias en dos copias. Se agotan las cajas con particiones diádicas anidadas que generan el campo y se pasa por convergencia de las esperanzas condicionales en segunda norma. Así se justifica el segundo paso de la desigualdad.

Combinando (H), (I) y el intercambio $X,Y$ se obtiene
$$
      \mathbb E|Z(i,a)-f_T(m)|\le 2D_0+C(1+\delta |s|)
                        \qquad (s=a-i-m,\ |s|\le Q/256).
$$
La traslación es de la ley de un solo par. Puesto que (A) sólo pide probabilidades puntuales, para $4w\le Q/256$ y $T^\beta\le w\le\kappa T$ resulta
$$
                   d\,\sqrt w/L\le D_0+C(1+\delta w).               \tag{J}
$$
Esta deducción desde (G) no exige ninguna cota de las covarianzas de dos premios.

## Elección de la ventana y pruebas de los pisos

Para probar (B) usamos $B=\sqrt{T/L}$ y $Q,\delta_\pm,\delta$ del enunciado. La convexidad estricta en un entorno del compacto se sigue también de (185), que garantiza para $T$ grande la existencia de las raíces positivas y da, con la cota Lipschitz de $v$,
$$
       B/(2T)\le\delta_\pm\le C (B/T)^{1/3}L^2
                                 = C T^{-1/6} L^{11/6}.
$$
En particular $Q\le 2T$ y $Q\to\infty$. Para $n$ en (G), la identidad de dualidad de 002 permite escribir
$$
        Tv(p)-Tg(n/T)-pn=
          \sup_u\{(n-cT)u-T[v(p+u)-v(p)-cu]\}.
$$
Para $u$ fuera de $[-\delta_-,\delta_+]$ el precio en corchetes multiplicado por $T$ es al menos $B|u|/\delta$ por convexidad y por las raíces. El supremo se alcanza dentro y el lado izquierdo está entre cero y $B/64$. Al restringir si es necesario a una fracción fija del radio $Q/64$ para retener el margen interior, (441) da (G) con $b_*=Tv(p)$. Se ajusta en (H)–(J) la fracción permitida de $Q$.

Tomamos
$$
                 w=\left\lfloor\frac{\epsilon}{\delta^2 L^2}\right\rfloor .
$$
Dado $\epsilon>0$ fijo y $T$ grande, $w\ge T^{1/4}$ por la cota superior de $\delta$, mientras
$$
                 \frac{w}{Q}\le\frac{\epsilon}{B\delta L^2}
                               \le\frac{2\epsilon}{L}=o(1).
$$
Así $w\le\kappa T$ y cabe en (J). El término $C\delta w$ es a lo sumo $C\sqrt\epsilon\,\sqrt w/L$. Se fija $\epsilon$ suficientemente pequeño para absorberlo, y después se toma $T$ suficientemente grande para absorber la constante aditiva. De (J) resulta
$$
                D_0\ge d_4/(\delta L^2).
$$
Para cualquier variable integrable $X$, $\mathbb E|X-\mathbb EX|\le2\inf_b\mathbb E|X-b|$ y la primera norma centrada es a lo sumo la desviación típica. Insertando la cota superior de $\delta$ se obtiene (B), pues $2\cdot11/6+4=23/3$.

Se pueden cambiar $B,Q$ sin alterar (J). Basta que se tenga (G), que $\epsilon/(\delta L)^2$ domine una potencia fija de $T$, que $B\delta L^2\to\infty$ y que $Q=O(T)$, con $\delta=B/Q$. La escala elegida de nuevo cabe en el margen y se absorbe el error igual que antes.

* Con (188)–(190) de 033 v2 §1 se usa $h=(L^3/(MT))^{1/3}$, $B=L^3/h$, y $\delta,Q$ definidos allí. La cota (190) da (G), $\delta\ge h$ garantiza $B\delta L^2\ge L^5$ y (189) da el resto. En particular si $v(p+u)-v(p)-cu$ está entre dos múltiplos positivos de $u^2$ en ambos lados para $|u|$ pequeño, entonces (188) vale con $M$ fijo. Para verlo, en $[p-h,p+h]$ la masa se acota por la segunda diferencia de paso $2h$ dividida por $h$, y en radios mayores se usa la masa total acotada. Aquí $B\asymp T^{1/3}L^2$ y $\delta\asymp T^{-1/3}L$, luego
$$
                  \operatorname{Var}H_T^+(0,m)\ge d T^{2/3}L^{-6}.
$$
Esta afirmación incluye $p=0$ **si** se verifican las dos condiciones cuadráticas indicadas.

* Con las hipótesis de 056_potencias.md v1 §§1–4, $p$ en compacto interior separado de cero, $\mu=v''$, $\mu([p-u,p+u])\le C_0 u^\alpha$ para $u>0$ y $0<\alpha\le1$, se usa $h=(C_0T)^{-1/(2+\alpha)}$, $B=1/h$ y $\delta,Q$ de (337). Entonces (339) da (G), $B\delta\ge1$ y se tiene $\delta\le C T^{-1/6}$. Se obtiene en esta escala el mismo piso $d/(\delta^2 L^4)$ para la varianza. Con los dos controles cuadráticos anteriores se puede elegir $\alpha=1$. Si $\mu$ tiene en $p$ densidades laterales finitas y estrictamente positivas sin átomo allí, esos controles siguen integrando el crecimiento lateral de la derivada. En cualquiera de estos casos $B\asymp T^{1/3}$ y $\delta\asymp T^{-1/3}$, con lo que
$$
                 \operatorname{Var}H_T^+(0,m)\ge d\,T^{2/3}L^{-4}.
$$
Las constantes son uniformes con los parámetros de 056 fijados y en el último caso con los dos controles cuadráticos y su radio fijados. La existencia de densidad positiva casi por doquier no se deduce de (179).

## Adenda. La ganancia necesaria para la recta y el tránsito de equilibrio

Esta adenda formula una implicación con una mejora aún pendiente del coste del contacto. Tomemos una función $1\le\Lambda(T)\le L$. Si se dispone de (F) con lado derecho $d_3/\Lambda(T)^2$ para los sucesos de (E), la prueba de (A) da $D^2\ge d\,w/\Lambda(T)^2$. La penalización, $M$ y los errores siguen usando $L$ y se absorben porque $w$ domina una potencia fija de $T$. En (J) se obtiene igualmente
$$
             d\sqrt w/\Lambda(T)\le D_0+C(1+\delta w).
$$
No se necesita la ganancia mejorada fuera de los acoplamientos con destino fijado y un intervalo de precios recortado.

Fijemos $p$ interior no nulo, $c=v'(p)$ y
$$
         d_5 u^2\le v(p+u)-v(p)-cu\le C_5 u^2
                         \qquad (|u|\le u_0)
$$
con $d_5>0$. Escribamos $B_0=T^{1/3}$, $R_0=B_0^2$, $\Lambda=\Lambda(T)$. Usamos de forma adicional 030_franjas.md v1 §1, 037_extremos.md v1 §3, 055_difusion.md v1 §1 y 056_potencias.md v1 §§1–4. Sea $Y$ bien $W_T(p;y_0)$ desde la recta, bien $Tv(p)+X_p(T,y_0;c)$ desde el equilibrio minimizante independiente de los relojes futuros, a destino $y_0$ fijo y con la referencia de (168) y 030 §1. Escribimos $\mathcal G$ para la entrada. Bajo la mejora postulada, afirmamos
$$
 \boxed{\quad
  \operatorname{Var}Y\ \ge\ \mathbb E\operatorname{Var}(Y\mid\mathcal G)
       \ \ge\ d_6\,T^{2/3}\exp\{-C_6\Lambda^4\log(2+\Lambda)\}.
       \quad}                                                      \tag{K}
$$
Así $\Lambda=O(1)$ basta para un piso puro. Con $\Lambda\le C\log\log(3+T)$ se alcanza $T^{2/3-o(1)}$. Con la ganancia inicial $\Lambda=L$, la fórmula (K) por sí sola no mejora (341).

### Una ventana de amplitud fija arbitraria

Dado un número fijo grande $A_1$, tenemos para $|m'-cT|\le A_1 R_0$
$$
   \inf_b\mathbb E|H_T^+(0,m')-b|\ge d_{A_1} B_0/\Lambda^2,\qquad
   \|H_T^+(0,m')+p m'-Tv(p)\|_2\le C_{A_1} B_0 .                     \tag{L}
$$
Para verlo se puede ampliar la constante $C_0$ fija en (282) con $\alpha=1$ cuanto sea necesario según $A_1$. Las dos cotas cuadráticas implican (282) y
$$
         B=C_0^{1/3}B_0,\qquad
         \delta\asymp C_0^{1/6}/B_0,\qquad Q\asymp C_0^{1/6}R_0
$$
para las escalas de 056 a tiempo suficientemente grande. Por tanto (339) y (340) son aplicables en todo $|m'-cT|\le (A_1+4)R_0$ con margen para los incrementos con un extremo fijo. En particular vale la segunda norma de (L). Para la primera desigualdad se reaplica (G)–(J) con centro $c'=m'/T$ y precio $p'=R(c')$. Se tiene $|p'-p|\le C A_1/B_0$ por la continuidad uniforme de $R$ y
$$
           d_5 |p'-p|^2\le v(p')-v(p)-c(p'-p)
                                       \le (c'-c)(p'-p).
$$
Así en radio $R_0$ alrededor de $m'$ se cumple (G) con centro $Tv(p)+(p'-p)m'$ y amplitud $C_{A_1} B_0$. Al aplicar la versión indicada de (J) a $w=\lfloor\epsilon R_0/\Lambda^2\rfloor$ se absorbe el error eligiendo $\epsilon$ fijo suficientemente pequeño y se obtiene (L).

Además, a destino fijo $y_0$, pongamos $Z_x=H_T^+(x,y_0)+p(y_0-x)$. Para cualquier intervalo de orígenes $I$ en esa ventana, de diámetro $d\le R_0$, y $x_*\in I$,
$$
                   \mathbb E\max_{x\in I}|Z_x-Z_{x_*}|
                                   \le C_{A_1}\sqrt d .              \tag{M}
$$
En efecto (340) cuesta $\le C_{A_1}\sqrt m$ por incremento de tamaño $m\le d$. La suma diádica de 037 §3 dentro de ese único intervalo da (M), pues a nivel $j$ la norma de orden cuatro del máximo entre $O(2^j)$ aristas es $\le C_{A_1}2^{-j/4}\sqrt d$. Se extiende al siguiente tamaño diádico por proyección. Para $d=0$ es inmediato.

### Asociación después de condicionar en el perfil

Pongamos $x_0=y_0-\lfloor cT\rfloor$ y $S_x=h_x(0)-h_{x_0}(0)+p(x-x_0)$, nulo desde la recta. El máximo que define $Y$ es el de $H_T(x,y_0)+p(y_0-x)+S_x$ **sin piso** sobre todos los $x$. Sea $b=\mathbb E(Y\mid\mathcal G)$. Por (338) existe $C_1$ fijo tal que $|b-Tv(p)|\le C_1 B_0$ salvo un conjunto de perfiles de probabilidad $\le1/8$. Además con probabilidad al menos $1-1/16$ no hay elección de $x$ fuera de
$$
                  D=\{x:|y_0-x-cT|\le A_1 R_0\}
$$
que alcance $Tv(p)-(C_1+1)B_0$. Se aplica la segunda línea de (335) con $d=1/B_0$, $z=p$, $B'\asymp B_0$, $R'\asymp R_0$, eligiendo primero $a$ fijo grande según $C_1$ y la probabilidad requerida y después $A_1$ suficientemente grande. Llamemos $\mathcal E$ al evento de que no se alcance ese umbral en el exterior. Por Markov, $\mathbb P(\mathcal E\mid\mathcal G)\ge1/2$ salvo probabilidad de perfiles $\le1/8$. Con $A_1$ ya fijado, (333) de 055 y traslación dan además $\max_D|S_x|\le C_2 B_0$ salvo probabilidad $\le1/8$. En conjunto tenemos una familia de perfiles de probabilidad $\ge1/2$ con las tres propiedades.

Fijemos uno de esos perfiles. Probabilidades y medias en lo que sigue son condicionales en él. Dividamos $D$ en a lo sumo $C_3\Lambda^4$ intervalos consecutivos $I$ de diámetro $\le\epsilon_1 R_0/\Lambda^4$, con $\epsilon_1$ fijo pequeño. En cada uno elijamos el menor $x_*$ que maximiza $S_x$ en $I$ antes de ver los relojes. Sea
$$
                   V_I=\max_{x\in I}(Z_x+S_x).
$$
En toda realización $0\le V_I-Z_{x_*}-S_{x_*}\le\max_I|Z_x-Z_{x_*}|$. Por (L) y (M), reduciendo $\epsilon_1$,
$$
      \mathbb E|V_I-b|\ge d_7 B_0/\Lambda^2,\qquad
      \|(b-V_I)^+\|_2\le C_4 B_0 .
$$
La segunda cota usa únicamente el candidato $x_*$ y los controles del perfil. En el acceso de todos los pares en $D$ se tiene $V_I\le Y$. En el fallo de acceso, de probabilidad exponencial independiente de la entrada, $\mathbb E(V_I-b)^+$ restringida al fallo es exponencialmente pequeña por el cono y las cotas sobre el perfil. Por tanto si $\mathbb E|Y-b|\ge d_7 B_0/(4\Lambda^2)$ ya hay un piso más fuerte que (K) para ese perfil. En otro caso
$$
                   \mathbb E(b-V_I)^+\ge d_7 B_0/(2\Lambda^2)
$$
para todo $I$ a $T$ grande. Por Cauchy y la cota de segunda norma, eligiendo $0<d_8\le\min(d_7/4,1)$,
$$
               \mathbb P(V_I\le b-d_8 B_0/\Lambda^2)
                                      \ge d_9\Lambda^{-4}.
$$

Estos eventos y $\mathcal E$ son todos decrecientes en los relojes futuros. La asociación de Poisson justificada antes de (J), aplicada a sus indicadores decrecientes por inducción, da probabilidad al menos $\tfrac12(d_9\Lambda^{-4})^{C_3\Lambda^4}$ para la intersección. En ella $Y\le b-d_8 B_0/\Lambda^2$, pues el exterior no supera $Tv(p)-(C_1+1)B_0\le b-B_0$ y las lecturas con piso dominan a las verdaderas en el interior. Se obtiene (K) al integrar el cuadrado sobre el evento, absorber factores en la exponencial y promediar sobre la familia de perfiles de probabilidad $\ge1/2$.

### Alcance y obstáculo restante

La parte no condicional a una mejora de (F) da (A)–(B), su versión con las escalas de (188) o (337) y el caso $\Lambda=L$ de (K). El resultado de orden $T^{2/3-o(1)}$ por esta vía para la recta y el tránsito, bajo los controles cuadráticos indicados, requiere que $\Lambda^4\log(2+\Lambda)=o(\log T)$ o una forma de reducir el número de bloques. El punto que exige la mejora es la probabilidad de las dos marcas auxiliares en la prueba de (F). La afirmación (K) no presupone regularidad de las fluctuaciones condicionales de un campo de Poisson en una entrada seleccionada después de observar el propio campo.

