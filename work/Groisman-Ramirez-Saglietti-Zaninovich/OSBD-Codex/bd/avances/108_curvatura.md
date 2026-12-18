# 108 · Curvatura clásica a partir del equilibrio espacial

15 de diciembre de 2026, versión 1. BD bilateral en $\mathbb Z$ con adhesión lateral, relojes de Poisson unitarios, entrada de equilibrio minimizante de cada pendiente independiente del futuro. Usamos 001 v2 §§1–4, 002 v2 §1, 007 v2 §§1–3, 084 v1 §8, 085 v1 §6 con 086 v1 §13, 088 v1 §§1 y 6, 090 v1 §6, 106 v1 §3 y 107 v1 §§1–3. Se desarrolla revisiones/curvatura_browniana.md §§4–7, con las precisiones de revisiones/control_curvatura.md y revisiones/control_tasa_browniana.md del 15 de diciembre. Se abrevia la prueba del piso mediante (640). Antecedentes del argumento, las notas 284 §§2–4, 285 §3 y 325 §§2–4 de ../eje/avances/ y [Fluctuations and curvature in planar first-passage percolation](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T145302Z/planar.tex), líneas 2849–3027.

## 1. Afirmación y escalas

Para todo intervalo compacto $K$ del interior de pendientes hay $d,C,\beta>0$ tales que en $K$
$$
 \begin{gathered}
       v\in C^{2,\beta},\qquad d\le v''(q)\le C,\\
       g\in C^{2,\beta}\text{ en }c(K),\qquad
           g''(c(q))=-1/v''(q),\qquad c(q)=v'(q).
 \end{gathered}
 \tag{782}
$$
En particular los resultados abarcan un entorno de la pendiente cero. Para la prueba se amplía $K$ sucesivamente a dos intervalos compactos interiores $K_1,K_2$ con margen. El argumento local usará $q\in K_1$ y todas las pequeñas variaciones dentro de $K_2$, con margen adicional en los insumos. Tomamos el $\tau$ de (778) en $K_2$ y $\omega=\tau/4$.

Al principio sólo sabemos que $c$ es continuo estrictamente creciente y su variación en pequeños intervalos cumple (619). Para $n$ entero grande sea
$$
 B=\sqrt n,\quad H=1/B,\quad u=U(q,H)=c(q+H)-c(q-H),
 \quad T=n/u,\quad m=\lfloor Tc(q)\rceil .
$$
El redondeo es al entero más próximo con criterio fijo. Se tiene $B=\sigma_T(q)$ y $n=w_T(q)$ por (620). En una losa ordinaria de duración determinista $T$ ponemos, para $y_i=i/n$,
$$
 \begin{aligned}
    A_i&=[H_{0,T}(i,m)+q(m-i)-Tv(q)]/B,\\
    Q(z)&=[v(q+Hz)-v(q)-Hzc(q)]/(Hu).
 \end{aligned}
 \tag{783}
$$
La letra $H$ sin subíndices es un paso de pendiente. Se mantiene $-\infty$ en inaccesibilidad. Hay sólo un número finito de orígenes viables casi seguramente y al menos uno por espera.

Para $|z|\le1$ tomamos $p=q+Hz$ y $Z_p(i)=h_i(0)-h_0(0)+pi$ del equilibrio de pendiente $p$. Sea
$$
             X(z)=\max_i\{A_i+Z_p(i)/B-z y_i\}.
$$
La media de la altura en $m$ a fecha $T$, desde ese equilibrio anclado en cero, es $Tv(p)-pm$ por la igualdad de (37) y estacionariedad. Al restituir los términos lineales resulta
$$
               Q(z)=\mathbb E X(z)+z(m-Tc(q))/n.
 \tag{784}
$$
No es necesario acoplar las entradas de pendientes distintas.

## 2. Sustituir todas las entradas por un solo browniano

Con un browniano bilateral estándar $\mathcal W$ independiente de la losa ponemos
$$
 \gamma=\sqrt{\chi(q)},\qquad
 M(z)=\max_i\{A_i+\gamma\mathcal W(y_i)-z y_i\},\qquad f(z)=\mathbb E M(z).
$$
Probaremos
$$
             \sup_{|z|\le1}|Q(z)-f(z)|\le C n^{-\omega}.
 \tag{785}
$$
Para verificar la localización, a $s$ fijo usamos
$$
 \begin{aligned}
    D_s&=[W_T(q+sH;m)-Tv(q+sH)]/B,\\
    \max_i(A_i-s y_i)&=D_s+Q(s)+s(Tc(q)-m)/n .
 \end{aligned}
$$
Por (609) en $q+sH$ con el mismo paso $H$, $\|D_s\|_l\le C_l(1+U(q+sH,H)/u)$ para cada $l\ge1$ fijo. El cociente es acotado para $s$ fijo por inclusión de intervalos y (619). También $0\le Q(s)\le |s|U(q,|s|H)/u$ por integración. Se cumplen las condiciones de paso pues $TH=\sqrt n/u$ diverge. Con $s=\pm4$ obtenemos simultáneamente
$$
                A_i\le D-4|y_i|
$$
con $D\ge0$ de momentos de todo orden acotados uniformemente. Con $s=0$ hay un ganador $I$ con $A_I=D_0$ y $4|y_I|\le D-D_0$.

Para cada uno de los perfiles $P_i=Z_p(i)/B$ o $\gamma\mathcal W(y_i)$, $E=\sup_i(|P_i|-|y_i|)^+$ tiene momentos de todo orden uniformes. En radio uno sirve (559) o el máximo browniano. En $2^j\le|y_i|\le2^{j+1}$ la media de la potencia $l$ del exceso se estima usando en ese radio la norma $b>2l$ del máximo del perfil. Se obtiene $C_{b,l}2^{jb/2-j(b-l)}$, sumable. Para $|z|\le1$ todas las ofertas tienen techo $D+E-2|y_i|$ y en $I$ hay piso $D_0-E-2|y_I|$. Por tanto los máximos y las posiciones de todos sus ganadores tienen momentos de todo orden uniformes.

Para $R\ge1$ restringimos a $|y_i|\le R$ agregando al máximo el piso constante $-R$, y denotamos los resultados por $X_R,M_R$. Entonces para $l,a\ge1$ fijos
$$
       \|X(z)-X_R(z)\|_l+\|M(z)-M_R(z)\|_l\le C_{l,a} R^{-a}.
 \tag{786}
$$
En efecto el recorte sólo afecta al valor si falla la localización o el máximo completo es menor que $-R$. El error se acota por el módulo del máximo completo más $R$. Se usan Markov y Hölder con órdenes suficientemente altos.

Tomamos $R=\lfloor n^\tau\rfloor$. Condicionamos en la losa y en las filas viables del recorte usamos los premios $B(A_i-z y_i)$ en (778) a pendiente $p$. Incluimos en cero el piso $-BR$, combinando premios por máximo si hace falta. Al dividir por $B$ y usar escala browniana, el error es $\le C n^{-\omega}$ y la amplitud de la comparación es $\sqrt{\chi(p)}$. Cambiarla a $\gamma$ cuesta en esperanza $\le C\sqrt R\,n^{-d_0/2}$ por (775)–(776) y el máximo browniano. Esto queda dentro del error anunciado porque $\tau\le d_0/20$. Absorbiendo (786) y el redondeo de (784), queda (785). Se trata de una estimación uniforme de expectativas, con una sola función $f$ para todo el intervalo de $z$.


## 3. Suavidad y piso de la segunda derivada

Mostraremos, uniformemente en $n$ grande y $q\in K_1$, que para cada entero $j\ge1$ fijo
$$
            \sup_{|z|<1}|f^{(j)}(z)|\le C_j,
                  \qquad f''(0)\ge d_1>0.
 \tag{787}
$$
Sea $f_R=\mathbb E M_R$ para $R\ge2$ y $W_R=-(\mathcal W(R)-\mathcal W(-R))/\gamma$. Por desplazamiento de una normal
$$
       f_R(z+t)=\mathbb E\big[M_R(z)
                    \exp(tW_R-Rt^2/\gamma^2)\big].
$$
En efecto $\operatorname{Var} W_R=2R/\gamma^2$ y $\operatorname{Cov}(\gamma\mathcal W(y),W_R)=-y$ en el intervalo. Basta descomponer las coordenadas gaussianas en sus proyecciones sobre $W_R$ y el complemento independiente, y completar el cuadrado en la densidad normal. El piso está en cero y queda fijo. La losa es independiente del browniano.

Cada multiplicador derivado $j$ veces en cero tiene norma segunda $\le C_j R^{j/2}$ por escala normal. A radio fijo la derivación bajo la integral se justifica por Cauchy y los momentos exponenciales de la normal, usando (786) y la segunda norma del máximo. Se puede usar el mismo $W_{2R}$ para los dos radios $R,2R$, luego por (786)
$$
          \sup_{|z|\le1}|f_{2R}^{(j)}(z)-f_R^{(j)}(z)|
                       \le C_{j,a} R^{j/2-a}.
$$
Como $a$ es arbitrario, sumamos en radios diádicos desde dos. Las funciones y todas las derivadas de orden fijo convergen uniformemente. La función límite es $f$ y esto da las cotas superiores de (787).

### 3.1. Dos ofertas separadas

En la misma losa, por (640) con radio tres y nivel uno, existe $p_0>0$ fijo tal que
$$
           \mathbb P\{A_{-2n}\ge1,\ A_{2n}\ge1\}\ge p_0.
 \tag{788}
$$
En efecto las posiciones de referencia son $0$ y $m$, y $B^2=n$. Podemos agregar la condición $D\le C_0$ por §2 con $C_0$ grande fijo pagando a lo sumo $p_0/4$. Así hay un techo lineal para todos los competidores y dos ofertas útiles en $y=-2,2$, con probabilidad fija. Se usa un suceso conjunto de la losa y se conserva su independencia de la entrada browniana.

### 3.2. Una coordenada gaussiana

Denotemos por $Y_R$ la posición ganadora $y_i$ en $M_R(0)$, incluyendo la posición cero para el piso y usando la mayor posición en un empate. A argumento fijo, dadas las marcas, no hay empate entre posiciones distintas casi seguramente, por la densidad de cada diferencia normal. Por convergencia dominada a radio fijo la derivada de $f_R$ es la media del opuesto de la posición ganadora al precio en cuestión. Aplicando el desplazamiento normal a esa posición,
$$
                     f_R''(0)=\mathbb E[(-Y_R)W_R].
$$
Tomemos $R>2$ e índices $I$ iguales a $[-1,1]$ y a $[-R,R]\setminus[-1,1]$. En cada uno formamos $G_I$ como la suma de incrementos de $\mathcal W$ de izquierda a derecha sobre las componentes, dividida por $-\sqrt{|I|}$. Son normales estándar independientes y
$$
          W_R=\sum_I\frac{\sqrt{|I|}}{\gamma}G_I .
$$
El coeficiente de $G_I$ en la oferta de posición $y$ es
$$
             -\frac{\gamma}{\sqrt{|I|}}\int_0^y\mathbf1_I(t)\,dt .
$$
Es no creciente en $y$, incluido el piso en cero. Fijados los datos ortogonales y la losa, la posición ganadora es no creciente en $G_I$. Esto se ve sumando las dos desigualdades de optimalidad para dos valores de esa coordenada, usando el desempate común en coeficientes iguales. Si $G'_I$ es una copia independiente y $Y_R'$ el ganador al cambiar esa sola coordenada, entonces
$$
          \mathbb E[(-Y_R)G_I]
             =\tfrac12\mathbb E[(Y_R'-Y_R)(G_I-G'_I)]\ge0 .
$$

Para el intervalo central ese coeficiente es $-\gamma\max(-1,\min(1,y))/\sqrt2$. Retiremos de las ofertas su proyección sobre $G_I$. Con probabilidad fija positiva respecto de los datos restantes las ofertas así obtenidas tienen techo fijo y las de $-2,2$ tienen piso fijo, simultáneamente para $R>2$. Para verificarlo se intersecta el evento de (788) y $D\le C_0$ con cotas suficientemente grandes sobre $|G_I|$, los dos valores brownianos en $\pm2$ y el supremo de $\gamma|\mathcal W(y)|-|y|$ en toda la recta. Esas variables tienen primeras normas uniformes por (775) y el cálculo de §2. El cambio por quitar la proyección está acotado por $C|G_I|$ en todas las posiciones. Esto prueba una cota inferior de probabilidad para una propiedad que se formula sólo sobre las ofertas restantes y por tanto es independiente de $G_I,G'_I$.

Sobre dicha propiedad, con $G_I\ge M_0$ el ganador está a la izquierda de $-1/2$ y con $G_I'\le-M_0$ a la derecha de $1/2$ para $M_0$ fijo grande, por el margen uniforme de los coeficientes en (775). Las dos condiciones normales tienen probabilidad conjunta fija positiva. Esto da una contribución estrictamente positiva uniforme de la coordenada central, y el resto no puede cancelarla. Pasando al límite por las estimaciones de derivadas obtenemos (787).


## 4. Comparación de radios

Definamos las segundas diferencias
$$
       D_h^{\rm sim}(q)=\frac{v(q+h)+v(q-h)-2v(q)}{h^2}.
$$
La prueba con $k=1$ a continuación basta para (782). Incluimos el argumento para entero $k\ge1$ fijo a fin de conservar casi todo el exponente en el módulo de continuidad. Sean $\alpha_j$ los pesos de interpolación en cero en los nodos $1^2,\ldots,k^2$, es decir
$$
       \alpha_j=\prod_{\substack{1\le i\le k\\i\ne j}}
                         \frac{-i^2}{j^2-i^2},\qquad
       a_h(q)=\sum_{j=1}^k\alpha_j D_{jh}^{\rm sim}(q).
$$
Por interpolación de polinomios de grado $<k$, los pesos suman uno y $\sum_j\alpha_j j^{2l}=0$ para $1\le l<k$.

Para $h>0$ pequeño elegimos una sola escala de comparación para todos los radios entre $h/2$ y $h$. Tomamos
$$
       b=\frac{\omega}{k+1+\omega},\qquad
       n=\lfloor h^{-2(1-b)}\rfloor,\qquad r=h/H\asymp h^b.
$$
Aquí $r$ es sólo una razón de radios. Con $kr<1$ y $1/2\le l\le1$, por (783), (785) y (787),
$$
 \begin{aligned}
    \frac{H}{u}a_{lh}(q)
      &=\sum_{j=1}^k\alpha_j
            \frac{Q(jlr)+Q(-jlr)-2Q(0)}{(jlr)^2}\\
      &=f''(0)+O_k(r^{2k}+n^{-\omega}/r^2)\\
      &=f''(0)+O_k(h^{2kb}).
 \end{aligned}
 \tag{789}
$$
Se desarrolló $f$ hasta el término de grado $2k+1$ con resto por la derivada de orden $2k+2$. Los términos impares desaparecen por simetría de la diferencia y los pares de grados cuatro a $2k$ por los pesos. La elección de $b$ da $2(1-b)\omega-2b=2kb$.

El piso en (787) prueba que $a_{lh}>0$ para todos estos radios, incluso si algunos pesos son negativos. La misma escala y el mismo $f$ aparecen para todo $l$. Como consecuencia
$$
       \sup_{1/2\le l\le1}|\log a_{lh}(q)-\log a_h(q)|
                           \le C_k h^{2kb}.
$$
En una primera banda compacta de radios suficientemente pequeños y positivos hay cotas superior e inferior uniformes por continuidad y positividad. Sumando hacia cero en divisiones por dos y un último paso de razón intermedia, los logaritmos convergen uniformemente y quedan acotados. Para cierta función continua $a$ en $K_1$,
$$
            d\le a(q)\le C,\qquad
            \sup_{q\in K_1}|a_h(q)-a(q)|\le C_k h^{2kb}.
 \tag{790}
$$


## 5. Identificación y regularidad

En la integral de $a_h$ contra un test suave de soporte compacto en el interior de $K_1$, trasladamos las diferencias simétricas al test. Cada una converge uniformemente a su segunda derivada y los pesos suman uno. Se sigue $v''=a$ en distribuciones. Integrando dos veces la función continua $a$, la diferencia con $v$ tiene segunda derivada distribucional nula y por tanto es afín. Esto último también se ve por regularización en cualquier subintervalo compacto y paso al límite. Queda identificada la derivada clásica.

La estimación de (790) da el mismo exponente como módulo de continuidad de $a$ en $K$. Cada $D_{jh}^{\rm sim}$ es la convolución de $a$ con el núcleo triangular $(jh-|x|)^+/(jh)^2$ de masa uno. La derivada del núcleo integra cero y tiene primera norma $2/(jh)$. Se puede así acotar la derivada de la convolución por $2/(jh)$ veces la oscilación de $a$ en el intervalo usado. Para un intervalo $I$ de longitud $s$ con centro en $K$ tomemos $h=M_1s$, $M_1\ge2$ fijo, y ampliemos $I$ concéntricamente a $I'$ de longitud $(1+2kM_1)s$. Mientras las consultas queden en $K_1$ y a radios pequeños,
$$
       \operatorname{osc}_I a
          \le 2C_k(M_1s)^{2kb}
                        +\frac{C_k'}{M_1}\operatorname{osc}_{I'}a .
$$
Como $2kb<2\omega<1$, elegimos $M_1$ con $(C_k'/M_1)(1+2kM_1)^{2kb}<1/2$. Iteramos hasta una longitud fija pequeña cubierta por el margen de $K_1$. La serie geométrica y la cota de la oscilación final por una constante dan $\operatorname{osc}_I a\le C_k''s^{2kb}$. Así se admite cualquier exponente $\beta<2\omega$ positivo eligiendo $k$ suficientemente grande.

Por la dualidad de 084 y 088, $R=-g'$ es la inversa de $c=v'$ en el interior. Por el piso positivo de $a$ la inversa es localmente Lipschitz y diferenciable con $R'(c(q))=1/a(q)$. La función $g''$ conserva por tanto el mismo módulo Hölder en $c(K)$ con signo negativo. Esto prueba (782). Se usaron la regularidad de primer orden y las secantes de (619) antes de obtener el control clásico, y el recorte del browniano fue en la escala adaptada de (620), sin imponerle de antemano un orden $T^{1/3}$.

