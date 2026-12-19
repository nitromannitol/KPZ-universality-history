# Expansión del ahorro positivo de dos vecinas

**14 de diciembre de 2026. Objetivo A.** El aporte de signo positivo a la interacción vecina tiene un coeficiente de orden cinco medios sin logaritmo. La prueba también da la primera variación de la parte negativa correspondiente al estado inicial $(0,0)$. No cubre aún los demás estados del signo negativo.

## 1. Enunciado y probabilidades a diferenciar

Escribimos $x=\mu-1$, $q=(1+x)^{-1}$, $0\le x\le1$ para las leyes de [294]. Sea $z^\pm_{0,0}$ de esa nota. Existen coeficientes $A_\pm,B_\pm$ dados por series convergentes de esperanzas en horizontes finitos tales que
$$
 \boxed{\displaystyle
        q^4 z^\pm_{0,0}(q)=A_\pm+B_\pm x+O(x^{1+1/16}).}            \tag{1}
$$
Con $Z_i$ en la pareja central $i=\lfloor M/2\rfloor$ de la raíz de $M=\lceil\ell^{120}\rceil$ filas de [160] y $J_*^+$ de [147], esto da
$$
   \mathbb E Z_i^+=\ell^{-2}J_*^+
                 +\ell^{-5/2} B_+ +O(\ell^{-5/2-1/32}).            \tag{2}
$$
El signo se toma **antes** de promediar. Como [265, (1)–(2)] suma la media de $Z_i$ al centro, en la forma el signo de este aporte es el de la expansión (2). El resultado separa una posible cancelación en [265] de las contribuciones que aún hay que desarrollar.

Trabajamos siempre con $a=b=0$ en [294], usando ambos semiejes independientes y la caída central sin etiqueta. Para enteros $k\ge1$, $0\le r,s\le k$, sea
$$
             \mathcal E_{r,s,k}=\{d'_1\ge r,\ d'_2\ge s,\
                                               d'_{12}\ge k\}.
$$
Escribimos $F_{r,s,k}(x)$ para su probabilidad. Demostraremos la siguiente afirmación, con constantes independientes de los tres umbrales. El coeficiente de primer orden se denota por $B_{r,s,k}^{\,0}$.
$$
 \begin{aligned}
    F_{r,s,k}(0)+|B_{r,s,k}^{\,0}|&\le C e^{-d k},\\
    |F_{r,s,k}(x)-F_{r,s,k}(0)-B_{r,s,k}^{\,0} x|
                         &\le C e^{-d k}x^{1+1/16}.                \tag{3}
 \end{aligned}
$$

## 2. Última visita a la capa baja

Omitimos los tres subíndices. Sean $\rho_-=k,\ \rho_+=k-1$. Para $u\ge1$ llamamos $F_u(x)$ a la probabilidad de $\mathcal E$ con la exigencia adicional de que en cada lado $j(t)\ge\rho_\pm$ en todo tiempo exterior $t\ge u$, es decir $J\ge k$ fuera de la ventana de radio $u$. Se tiene $F_u\uparrow F$ por [295, (2)] en su versión sin vaciado.

Bajo esa exigencia exterior, para verificar $\mathcal E$ basta usar las etiquetas de $[-u,u]$ en las reglas de [294, (8)], con mínimo vacío infinito, incluidas las opciones que cruzan el origen. En efecto para una sola obligación se usan los déficits en las etiquetas con el lado correcto, y para ambas cualquier pareja ordenada tiene costo al menos el déficit en cada una de sus dos etiquetas. En el término que cruza el origen se puede tomar mínimo vacío si falta la etiqueta de algún lado de la ventana. Una etiqueta exterior no permite violar ninguno de los tres umbrales.

Podemos integrar la exigencia exterior exactamente. En la cadena de un semieje de [294] con coordenadas $(i,j)$ la probabilidad de permanecer con $j\ge\rho$ para siempre al empezar en $(i,j)$ es
$$
        \frac{H_q(i,j-\rho)}{H_q(i,j)},                            \tag{4}
$$
extendiendo $H_q$ por cero en **todo** segundo argumento negativo. En efecto para la ley ordinaria en las tres letras con prohibición de bajar de $\rho$ el peso trasladado es armónico. Para la transformada, el proceso del cociente con indicador de no haber bajado es una martingala acotada. Los estados $i,j\ge0$ son alcanzables con probabilidad positiva desde el origen por $i+j$ letras $P$ seguidas de $i$ letras $N$, así que $j(t)\to\infty$ desde cualquier estado por [295, §4] y la propiedad de Markov. El cociente tiende a uno cuando $j\to\infty$, uniformemente en $i$ para $\rho$ fijo. Por [294, (3)] la pérdida relativa al quitar $\rho$ de $j$ es $\le C\rho/(1+j)$, pues la última suma geométrica tiene valor a lo sumo el doble de la central, y la parte que multiplica a $i$ tiene incrementos decrecientes. Se obtiene (4) por paso al límite.

En consecuencia para calcular $F_u$ se leen relojes ordinarios hasta $u$ en ambos lados, se exige supervivencia desde el inicio, se efectúa la prueba anterior con etiquetas y se multiplica por
$$
                      \prod_{\pm} H_q(i^\pm(u),j^\pm(u)-\rho_\pm). \tag{5}
$$
En efecto $H_q(0,0)=1$. La diferencia $A_u(x)=F_{2u}(x)-F_u(x)$ usa la misma regla en $2u$ pidiendo además un tiempo de $[u,2u]$ en algún semieje con $J<k$.

En ese tiempo una de las colas $i,y$ del semieje tiene que estar vacía. Si $i>0$, hubo un salto $N$ desde el inicio de esa mitad y el último salto de $Q$ hasta ese instante tiene etiqueta. Un salto sin etiqueta sólo se puede producir con $i=0$ y para volver a $i>0$ hace falta $N$. Si $y>0$ la primera $P$ posterior lleva etiqueta. Existe, pues antes de alcanzar $J\ge k$ se necesita un salto de $P$. Así las dos visitas se satisfacen en ese corte a costo $J<k$, contradiciendo $\mathcal E$. En el pasado se invierte el orden de las dos etiquetas al volver al tiempo físico. De [295, (2)] y [294, (6)] resulta
$$
          0\le A_u(x)\le
           \min\{C e^{-d k}, C(1+k)^C u^{-1/2}
                                         (u^{-1/16}+x^{1/8})\}.    \tag{6}
$$
La cota exponencial sola vale para todo $F_u,F$.

## 3. Variación de las tasas y suma de los errores

Las integrales en horizontes finitos de §2 se diferencian dos veces, usando la densidad de los relojes de tasas variables respecto de los de tasa uno. Las restricciones sobre las palabras son fijas. La validez a cada horizonte se sigue por los momentos exponenciales del número total de letras y los pesos polinomiales, tomando derivadas laterales en los extremos. Para $A_u$ pongamos $t=2u$ y $m$ el total de letras $P,E$ de ambos lados hasta $t$. El factor de cambio es $(1+x)^m e^{-4xt}$ y su derivada logarítmica es $m/(1+x)-4t$. Los polinomios de (5) en $q$ tienen coeficientes no negativos y grados a lo sumo las brechas $j^\pm(t)$. Sustituyendo $q=1/(1+x)$, el módulo de la derivada de orden $l=1,2$ del integrando completo queda acotado por el integrando sin derivar por $C_l W^l$, con
$$
         W=\sqrt t+|m-4(1+x)t|+j^-(t)+j^+(t)
$$
en la supervivencia. Esto incluye el término de segunda derivada logarítmica de módulo $\le m$ del factor de Poisson.

Para $p$ fijo grande, la integral de $W^{lp}$ con el mismo peso, sin las restricciones de las etiquetas, es a lo sumo $C_p u^{lp/2+2}$. En efecto en cada mitad $0\le i+j=P-E$ en supervivencia desde el vértice. De ahí que en (5) cada factor esté acotado por $C(1+|P-E|)^2$ y los momentos centrados de las cuentas de Poisson dan lo pedido por Hölder. Integrando con las restricciones y separando la probabilidad de la diferencia se deduce
$$
          |A_u^{(l)}(x)|\le C_p u^{l/2+2/p}
                              A_u(x)^{1-1/p},\qquad l=1,2 .        \tag{7}
$$
Para $F_1$ y sus dos derivadas basta $C e^{-dk}$ por el mismo cálculo a tiempo uno y el primer término de (6), reduciendo $d$.

Tomamos en (6) las dos cotas elevadas respectivamente a $1/128$ y $127/128$, y absorbemos el polinomio en $k$ en la exponencial. Si $x\le u^{-1/2}$, para $p=256$ se tiene
$$
           \frac9{16}\frac{127}{128}\frac{255}{256}
                     -\frac2{256}>\frac12+\frac1{32}.
$$
Luego
$$
       |A_u'(x)|\le C e^{-d k}u^{-1/32},\qquad
       |A_u''(x)|\le C e^{-d k}u^{1/2-1/32}.                       \tag{8}
$$
Por tanto el coeficiente de (3) está dado por la serie absolutamente convergente
$$
              B_{r,s,k}^{\,0}=F_1'(0)+\sum_{u=1,2,4,\ldots}A_u'(0).
                                                                    \tag{9}
$$
Para $0<x\le1$ aplicamos Taylor y (8) hasta $u\le x^{-2}$. El costo total es $\le C e^{-dk}x^2(x^{-2})^{1/2-1/32}$. La cola de las derivadas en cero multiplicada por $x$ se paga al mismo orden. La de los valores en $x$ y en cero se paga usando que para $u>x^{-2}$ ambas diferencias están acotadas por $C e^{-dk}(u^{-1/2}x^{1/8})^{127/128}$ por (6). El costo al sumar es $O(e^{-dk}x^{(9/8)(127/128)})$. Como el último exponente supera $1+1/16$, queda probado (3).

## 4. De las probabilidades a los signos

Para enteros $m,n\ge0$ y $d\ge\max(m,n)$,
$$
       (m+n-d)^+=\sum_{r=1}^m\sum_{s=1}^n
                                      {\bf1}_{\{d=r+s-1\}} .
$$
En efecto los índices permitidos $r$ van de $d+1-n$ a $m$ cuando el intervalo no es vacío. Por tanto la esperanza de $(Z')^+$ se obtiene sumando sobre $r,s\ge1$ la diferencia
$$
                  F_{r,s,r+s-1}(x)-F_{r,s,r+s}(x).
$$
Para la esperanza de $(Z')^-$ sumamos a la anterior las probabilidades de cola de $d'_{12}$ y restamos las de $d'_1,d'_2$, es decir añadimos
$$
      \sum_{k\ge1}\{F_{0,0,k}(x)-F_{k,0,k}(x)-F_{0,k,k}(x)\}.
$$
Se usa $d'_{12}\ge d'_i$. Todas las sumas de (3) convergen absolutamente, contando a lo sumo un número lineal de parejas por $k$. Llamemos $\Lambda_\pm$ a las dos operaciones lineales anteriores sobre una tabla de colas. Tenemos
$$
       A_\pm=\Lambda_\pm(F(0)),\qquad
       B_\pm=\Lambda_\pm(B^{\,0})-4 A_\pm .
$$
Esto da (1) por el desarrollo de $q^4$. Las cantidades se construyen a partir de (5) en horizontes finitos y de (9), con sus restricciones de lectura. Para el signo positivo, por [294, (7)] y [160, (1)] se identifica $A_+=J_*^+$ y se obtiene (2).

En particular en [265] un eventual logaritmo adicional de la pareja vecina al orden $\ell^{-5/2}$ sólo puede provenir de los estados $(m,0),(0,m)$ con $m>0$ de [294, (7)]. El término de interacciones más lejanas de [265, (1)] requiere estudio separado. $\square$
