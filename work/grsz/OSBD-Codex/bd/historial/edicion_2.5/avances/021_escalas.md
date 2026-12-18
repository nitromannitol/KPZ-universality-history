# 021 · Escalas de atracción, mezcla y extinción

14 de diciembre de 2026, versión 2. BD lateral de tasa uno en la recta con el muestreo ordinario de 017 v2 §1. Usamos además 001 v2 §1, 007 v2 §§2–3, 012 v2, 013 v2 §1, 016 v1 y 018 v1. Las estimaciones de esta nota desarrollan las adendas de los dictámenes de 017 y 018.

## 1. Lebesgue en direcciones

Fijemos un compacto $K\subset\mathcal I$ de direcciones. En $c\in K$ tomemos dos entradas admitidas por 017, de la misma pendiente $r=R(c)$. Escribamos $a(t;c)$ para el defecto medio de orden de esa nota. Para $0<d\le d_0$ con $d_0$ suficientemente pequeño, se tiene
$$
 a(t;c)\le
     \min\{R(c+d)-R(c),R(c)-R(c-d)\}
                      +C_K d^{-3/2}(1+t)^{-1/2}.
 \tag{117}
$$
En efecto se añade una tercera entrada de recta exacta con pendiente $q=R(c+d)$. Su gradiente a edad $t$ en cero es $\zeta$. Con $\eta,\xi$ las dos lecturas originales en esa arista,
$$
 (\eta-\xi)^+\le(\eta-\zeta)^++(\zeta-\xi)^+,\qquad
 \mathbb E(\zeta-\xi)^+=q-r+\mathbb E(\xi-\zeta)^+.
$$
Aplicamos (97) a las dos comparaciones. Para el otro lado se hace la comparación inferior con $R(c-d)$.

Por monotonía de $R$, integrando el primer incremento en la envolvente convexa de $K$, se obtiene para familias medibles de entradas
$$
           \int_K a(t;c)\,dc\le C_K(1+t)^{-1/5}.
 \tag{118}
$$
En efecto el incremento integrado es $O_K(d)$ y se toma $d=d_0(1+t)^{-1/5}$. Si uno de los incrementos es $O_c(d^\rho)$ con $\rho>0$ se obtiene puntualmente el exponente $\rho/(2\rho+3)$ eligiendo $d=d_0(1+t)^{-1/(2\rho+3)}$. En particular el exponente $1/5$ vale con constante puntual para casi toda dirección por la diferenciabilidad casi en todas partes de una función monótona. Esta conclusión se refiere a Lebesgue en las direcciones. El cambio a pendientes puede ser singular.

## 2. Lecturas locales del equilibrio

Consideremos ahora el acoplamiento de la recta exacta con la entrada estacionaria y su defecto $a(s)$ a pendiente fija en un compacto interior. El gradiente estacionario en $(i,t)$ se puede estimar por una función de los relojes en $[i-4s-4,i+4s+4]\times(t-s,t]$ redondeando al entero más próximo el gradiente procedente de la recta a edad $s$. La probabilidad de error es
$$
                         \le 4a(s)+C e^{-bs}.
 \tag{119}
$$
La falta de coincidencia del gradiente de caja con el de la recta requiere que el cono retrospectivo de uno de dos sitios toque el borde, con el costo indicado por 001 §1. En la coincidencia, equivocarse en el redondeo requiere una desviación al menos $1/2$ respecto del gradiente estacionario entero. Se aplica (39) con la tasa especificada por la identidad de primera distancia de 017.

Para dos grupos finitos de lecturas fijados antes del muestreo, con uniones disjuntas de las ventanas de estimación entre los grupos, las dos aproximaciones son independientes. La distancia en variación total de la ley conjunta al producto de las marginales es a lo sumo dos veces la suma de las cotas (119) de las lecturas. Basta comparar en ambas leyes con el mismo par de aproximaciones independientes. Se pueden incluir relojes de conjuntos deterministas en cada grupo si las uniones así ampliadas siguen siendo disjuntas entre grupos.

## 3. Sumas en una cara hipotética

Sea $S_n=\sum_{i=1}^n(\eta_i-r)$ bajo el equilibrio a pendiente $r$ y $n\ge1$. Si para la pareja recta exacta y equilibrio se dispone de $a(t)\le C(1+t)^{-\gamma}$, $0<\gamma\le1/2$, entonces
$$
       \|S_n\|_p\le C_p\,n^{1/(1+2\gamma)}
                  \log^{-\gamma/(1+2\gamma)}(2+n),\qquad
                      1\le p<1+2\gamma .
 \tag{120}
$$
Si $\partial v(r)$ contiene dos direcciones separadas por $D>0$, por (97) se obtiene en particular, con constantes uniformes sobre compactos de pendientes interiores,
$$
         \|S_n\|_p\le C_p D^{-3/4}\sqrt n\,
                           \log^{-1/4}(2+n),\qquad 1\le p<2 .
 \tag{121}
$$
Así, bastaría un piso de orden $\sqrt n$ en alguna de estas normas sobre una subsucesión para excluir una cara a esa pendiente. El piso de (109) tiene otro orden.

En el proceso estacionario de 007 §3, fijemos un tiempo final y sean $V_l$ las sumas centradas de los gradientes en las mismas aristas para rectas de pendiente $r$ iniciadas a edades $t_l=2^l t_0$, $l\ge0$, siempre con los mismos relojes. Escribamos $L_n=\log(2+n)$. Para (120) tomemos $t_0=2(n\sqrt{L_n})^{1/(\gamma+1/2)}$. Para (121) usamos $\gamma=1/2$ y $t_0=8D^{-3/2}n\sqrt{L_n}$. Si $B$ es el respectivo lado derecho sin constante,
$$
   \|S_n-V_l\|_1\le C B\,2^{-l\gamma},\qquad
              \|V_l\|_q\le C_q B\,2^{l/2}\quad(1\le q<\infty).
$$
La primera estimación sigue de sumar los errores de primera media. Para la segunda se telescopa a una diferencia de dos premios afines de igual media y se usa (67) a escala $\sqrt{t_l/\log(2+t_l)}$, válida para momentos fijos escogiendo el parámetro de Laplace inverso a esa escala. Se usa $D\le2$ para la uniformidad. Si $1<p<1+2\gamma$, en $1/p=\theta+(1-\theta)/q$ se elige $q$ grande para que $\theta\gamma>(1-\theta)/2$. Entonces
$$
        \|V_{l+1}-V_l\|_p
            \le C_p B\,2^{-l(\theta\gamma-(1-\theta)/2)}.
$$
La serie es sumable y el límite coincide en primera norma con $S_n$. En $p=1$ basta ya $l=0$. Esto prueba las dos cotas, sin incluir el exponente límite del momento.

Para las dos entradas estacionarias independientes de (99), en una cara de anchura $D$ se tiene además
$$
           \lambda(t)\le C D^{-1/4} t^{-1/4}
                                   \log^{1/6}(2+t),\quad t\ge2 .
 \tag{122}
$$
En efecto (97) da la primera distancia $\le C D^{-3/2}t^{-1/2}$ y (24) para la ley de equilibrio permite truncar el módulo de la diferencia a $C'\log(2+t)$ con error $O(t^{-2})$ en segundo momento. Se sustituye en (100).


## 4. Alturas logarítmicas de la modificación

Bajo la ley de equilibrio ordinaria, sean $P_{i,m}(t)$ la probabilidad del evento del lado izquierdo de (102) y $m\ge1$ entero. El mismo argumento de compresión de 018 §3 vale con $\delta=m/(m+n)\in(0,1)$, pues sólo utiliza la conservación del orden de las listas y el jacobiano. Así $(1-\delta)^{-n}\le e^m$ y $m!\delta^{-m}\le(m+n)^m$. Con $n=\lceil c_A\log(2+t)\rceil$ se obtiene la mejora
$$
          P_{i,m}(t)\le C_A(2+t)^{-A}
                  +[C_A(m+\log(2+t))]^m\lambda(t).
 \tag{123}
$$
En (103) se puede por tanto reemplazar $2\kappa$ por $\kappa$ en la hipótesis y en el exponente.

Para modificaciones mayores se dispone de constantes $\gamma_0,\rho_0>0$ uniformes en un compacto de pendientes interiores, tales que
$$
       P_{i,m}(t)\le C t^{-\rho_0},
                       \qquad 1\le m\le\gamma_0\log t .
 \tag{124}
$$
Para verlo construyamos el equilibrio partiendo de una entrada estacionaria a tiempo $-u$ con ancla allí, $u\ge1$. Sea $J_i=h_i(0)-h_i(-u)$. Por (72), con margen uno en la entrada y umbral $u$, y por el cono de longitud a lo sumo $C_1u$ salvo fallo exponencial, existen $C_0,d>0$ uniformes con
$$
                     \mathbb P(J_i>C_0 u)\le C e^{-du}.
$$
Por ejemplo $C_0=1+(2+\sup |r|)C_1$ sirve con $C_1$ suficientemente grande.

Reemplazamos las marcas de $i-1,i,i+1$ durante $(-u,0]$, imponiendo silencio en las vecinas y poniendo $b=\lceil C_0u\rceil+m$ puntos uniformes independientes en $i$. En el éxito $J_i\le C_0u$, el sitio modificado aumenta al menos $m$ en el corte y ninguna otra altura sube por la modificación. En efecto las vecinas conservan sus valores iniciales durante toda la ventana, y a cada lado del recinto las mismas actualizaciones preservan la comparación por el orden del dato de borde. Se verifica esto en cada cono finito. El evento de (102) vuelve a implicar en la configuración modificada que para algún destino la única opción óptima en el corte es $i$.

La imagen sin restringir al éxito tiene la ley ordinaria condicionada en los tres conteos dichos. Restringir sólo reduce esa medida. Así
$$
                P_{i,m}(t)\le C e^{-du}+e^{3u}b!u^{-b}\lambda(t).
$$
Para $m\le u$, $b\le(C_0+2)u$ y la segunda constante delante de $\lambda(t)$ es a lo sumo $\exp(Bu)$ con $B=3+(C_0+2)\log(C_0+2)$. Tomando $u=\gamma_0\log t$ con $\gamma_0=1/(6(B+d))$ se obtiene (124) con $\rho_0=d\gamma_0$ por (88). La comparación de 018 §4 admite todas las perturbaciones en cualquier conjunto determinista de cardinal $\le t^\alpha$ con $\alpha<\rho_0$, hasta esa altura, con probabilidad de alguna diferencia $\le Ct^{\alpha-\rho_0}$.
