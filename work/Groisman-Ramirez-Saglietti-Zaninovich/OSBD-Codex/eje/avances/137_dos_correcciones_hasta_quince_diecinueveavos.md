# Dos correcciones explícitas hasta el exponente 15/19

**13 de diciembre de 2026.** Se combinan [127], [130] y [134]–[136]. El alcance con centro físico sigue siendo todo exponente fijo menor que uno. Esta nota se ocupa de la expansión del centro y de las dos conclusiones con las constantes explícitas de [114].

## 1. Ahorro colectivo con signo

Fijemos $0<\Gamma<1/6$, $\alpha=3\Gamma$, $\tau=3\Gamma+\theta$, donde $\theta>0$ será suficientemente pequeño en función de $\Gamma$. Sean $R=2^{\lfloor(1+\alpha)\log_2\ell\rfloor}$ y $M=\lceil\ell^{1+\tau}\rceil$. En la raíz determinista de $M$ filas con ley de Poisson independiente de tasa uno y tiempo $M\lambda$, $\lambda/\ell$ en un compacto fijo de $(0,\infty)$, sea $U$ un intervalo determinista de $R$ filas con márgenes $\ge M/5$. Denotamos como en [129] por $D_U$ la pérdida al imponer las visitas de $U$ y por $c_i$ la de una sola fila $i$, con cero en inviabilidad de la raíz. Entonces para todo $\epsilon>0$
$$
          \left|\mathbb E D_U-\sum_{i\in U}\mathbb E c_i\right|
            \le C_{\epsilon,\Gamma,\theta}\ell^\epsilon
                                  q_R\ell^{-5/6-\Gamma},
         \qquad q_h=h/\ell,\qquad s_h=\sqrt\ell h^{1/3}.          \tag{1}
$$
Las constantes son uniformes en $\lambda$ y la posición de $U$ en estas condiciones.

Como en [129, §1], por telescopado diádico basta probar en cada padre de tamaño $2\le H\le R$ con mitades consecutivas $A,B$ que
$$
           |\mathbb E\delta(A,B\mid\varnothing)|
                     \le C_\epsilon\ell^\epsilon q_H\ell^{-5/6-\Gamma}.
                                                                    \tag{2}
$$
La suma de los $q_H$ en cada generación vale $q_R$. Usamos las coordenadas
$$
             x=\log_\ell H-1,\quad p=\max(x,0)/2,\quad
             u=\min(x,0),\qquad 2p+u=x .
$$
Aquí $-1<x\le3\Gamma$. El parámetro $p$ de este cálculo es un exponente, no la probabilidad de [133].

Tomemos la descomposición [129, (3)] con esquina de ancho $l\le H/2$. En [127, (1)] se puede usar cualquier $\zeta\in(0,1/2-3\Gamma)$ y el umbral de distancia $\ell^{\gamma_0}$ con $0<\gamma_0<1/6-\Gamma$. Sus dos cotas para las parejas de la esquina dan como en [129, (4)]
$$
     C_\epsilon\ell^\epsilon
        \left(H\ell^{-2+\gamma_0}
                     +\ell^p l^{5/3}\ell^{-5/2}\right).           \tag{3}
$$
La primera parte cumple (2). Para $x\le-3\Gamma/2$ se usa $l=H/2$. Desaparecen los otros tres términos de [129, (3)] y el costo de la segunda parte dividido por $q_H\ell^{-5/6}$ tiene exponente $2x/3\le-\Gamma$, aparte de la pérdida arbitraria.

En $-3\Gamma/2<x\le3\Gamma$ usamos
$$
             y=\tfrac35(x-p-\Gamma),\qquad
             l=\lfloor\ell^{1+y}/16\rfloor,\qquad
             m=\lfloor l/4\rfloor .
$$
Se tiene $-3\Gamma/2<y\le3\Gamma/10$, $y\le x$, y $p+5y/3-x=-\Gamma$. Así la esquina cumple (2) y en cada una de las tres interacciones restantes hay dos intervalos de largos entre $H/4$ y $H$ sin exigencias previas. En medio de su hueco queda una frontera $f$ con al menos $m$ filas libres a ambos lados.

## 2. Costo de las interacciones separadas

Elijamos
$$
               d=s_m\ell^{-a_d},\qquad
               a_d=\tfrac14(\Gamma+u-y/3)+\theta .               \tag{4}
$$
Como $\Gamma+u-y/3$ vale $(6\Gamma+4x)/5$ para $x\le0$ y $6\Gamma/5-x/10$ para $x\ge0$, se cumple $\theta\le a_d\le3\Gamma/10+\theta$. En particular $d/\sqrt\lambda\gtrsim\ell^{1/3-4\Gamma/5-\theta}$ y $d/s_m\le\ell^{-\theta}$. Las hipótesis de [126, (1)] y [130, §1] se cumplen con $\eta>0$ fijo suficientemente pequeño. En efecto para $x>0$ tomamos los topes de [126, §4] con $b\lesssim\ell^{p+\xi}$ y $B\lesssim\ell^{2p+\xi}$, donde $2p\le3\Gamma<1/2$. Para $x\le0$ tomamos los de [136, §1], $b=B=\lceil\ell^\xi\rceil$. Aquí y en lo sucesivo $\xi>0$ es arbitrariamente pequeño. Se dispone de [134] pues $M\ge\ell^{1+c}$, $H/M\le\ell^{-\theta}$, $m\asymp\ell^{1+y}$ con $1+y>3/4$ y $m/H\le1/64$. Se reducen las potencias de margen según las constantes de comparabilidad. Además $m^{2/3}\lesssim\ell^{5/6}$.

En las tres interacciones usamos [130, (9)] con [134, (4)] para $x>0$ y [136, (1)–(2)] para $x\le0$. El resultado para el módulo de cada esperanza es, con pérdida arbitraria y constante uniforme, a lo sumo
$$
   \frac{b s_M}{d^2}q_H m^{-2/3}
   +\frac{b^2}{s_m}\ell^{2u}
         \left[\left(\frac d{s_m}\right)^4+\frac{b s_M}{d^2}\right]
   +q_H\ell^u H^{-1/3}\frac b{s_m}.                               \tag{5}
$$
La sustitución de [134] se hace en el ensayo contra el peso de la malla. Es esencial conservar ahí el término de duración.

Tras dividir por $q_H\ell^{-5/6}$, usando $s_m\asymp\ell^{5/6+y/3}$ y $s_M\asymp\ell^{5/6+\tau/3}$ y dejando aparte pérdidas arbitrariamente pequeñas, obtenemos los exponentes
$$
 \begin{split}
   E_1&=p-\tfrac23(1+y)+\tau/3-2y/3+2a_d,\\
   E_2&=2p-x+2u-y/3-4a_d=-\Gamma-4\theta,\\
   E_3&=3p-x+2u-5/6+\tau/3-y+2a_d,\\
   E_4&=p+u-(1+x)/3-y/3 .
 \end{split}
$$
En particular se utilizó la distancia mínima $m$ en la potencia $-2/3$ de $E_1$. Para comprobar los máximos se sustituyen $a_d,y$ y se usa $2p+u=x$,
$$
 \begin{split}
   E_1+\Gamma
       &=\tfrac{19}{10}p+\tfrac12u-\tfrac9{10}x+
                  \tfrac{17}5\Gamma-\tfrac23+\tfrac73\theta
         \le 4\Gamma-\tfrac23+\tfrac73\theta,\\
   E_3+\Gamma
       &=\tfrac{37}{10}p+\tfrac52u-\tfrac{17}{10}x+
                  \tfrac{16}5\Gamma-\tfrac56+\tfrac73\theta
         \le \tfrac{73}{20}\Gamma-\tfrac56+\tfrac73\theta,\\
   E_4+\Gamma
       &=\tfrac65 p+u-\tfrac8{15}x+\tfrac65\Gamma-\tfrac13
         \le\tfrac75\Gamma-\tfrac13 .
 \end{split}
$$
La primera línea tiene su supremo al aproximarse a $x=-3\Gamma/2$ por la derecha. Las otras dos toman su máximo en $x=3\Gamma$. Los tres números son estrictamente negativos al escoger $\theta>0$ suficientemente pequeño. Podemos por ejemplo tomar $0<\theta<\min(\Gamma/10,(1/6-\Gamma)/10)$. Elegimos después $\xi$ y las pérdidas auxiliares para absorberlas, incluso tras la suma logarítmica de niveles. Quedan probadas (2) y (1).

## 3. Forma física, ley puntual y campo

Por [135, (1)] el costo de transferencia en la media por fila es $O_\epsilon(\ell^\epsilon/(\ell s_R))$. Se tiene $\alpha/3=\Gamma$, de modo que (1) da
$$
       |v(\lambda)-\kappa_D(1+D)^{-2}|
              \le C_{\epsilon,\Gamma}\ell^{-11/6-\Gamma+\epsilon},
                   \qquad D=\sqrt\lambda ,
$$
con $\kappa_D$ de [03, (7)] y $\theta$ ya elegido. Dado $\epsilon>0$ se toma primero $1/6-\Gamma<\epsilon/2$ y luego pérdidas menores que $\epsilon/2$. Por [03, (13)], uniformemente en la comparabilidad indicada,
$$
 \boxed{\quad
       |v(\lambda)-\kappa_D(1+D)^{-2}|+|v(\lambda)-v_2(\lambda)|
                           \le C_\epsilon\ell^{-2+\epsilon}.\quad} \tag{6}
$$
Aquí $v(\lambda)=\lambda+2\sqrt\lambda-g(\lambda)$ con $g$ de [56, (2)] y $v_2(\lambda)=\kappa/\lambda-b_P/\lambda^{3/2}$ con las constantes de [114, §1].

Para $k\to\infty$ entero, $\ell=t/k\to\infty$ y $k\le\ell^\nu$ con $\nu<15/4$ fijo, se deduce
$$
        \frac{h_G(t,k)-t-2\sqrt{tk}+\kappa k/\ell-b_P k/\ell^{3/2}}
                    {\sqrt t\,k^{-1/6}}\ \Longrightarrow\
                                          {\rm TW}_{\rm GUE}.     \tag{7}
$$
Para el campo de [59, (1)] con $\ell=T/K\to\infty$, $K\to\infty$, $K\le\ell^\nu$ con el mismo rango, se puede tomar
$$
 \begin{split}
      \chi_2(z)&=K(\ell+2\sqrt\ell-v_2(\ell))(t-s)
                                    +(1+\ell^{-1/2})\tau_{\rm esp}(y-x),\\
      \tau_{\rm esp}&\sim 2\ell K^{2/3},\qquad
                       \sigma\sim\sqrt\ell K^{1/3}.
 \end{split}                                                       \tag{8}
$$
En concreto, con $\Phi(x,s)=(Ts+\tau_{\rm esp}x,\lfloor Ks\rfloor)$, se centra y normaliza el campo crudo como
$$
       \frac{B^{G,{\rm raw}}(\Phi(x,s);\Phi(y,t))-\chi_2(z)}{\sigma}.
$$
En efecto, por (6) y [115, (2)] la diferencia de centros respecto de [59] dividida por la escala vertical está acotada, sobre todo compacto de $s<t$, por
$$
          C_\epsilon(K^{2/3}\ell^{-5/2+\epsilon}
                               +K^{1/3}\ell^{-3/2}).
$$
En una altura sólo entra el primer sumando con $k$ por $K$. Se escoge $\epsilon>0$ según la separación de $\nu$ respecto de $15/4$, y ambos términos tienden a cero. Aplicamos [59, (2)–(3)]. Se conserva en el acoplamiento la convergencia uniforme en probabilidad de los campos crudos al directed landscape en cada compacto, ambos redondeos de tiempo y simultáneamente todos los perfiles entre semilla y plano. Para las interpolaciones multilineales en mallas deterministas de paso tendiente a cero, con cero en vértices inadmisibles o no finitos, se obtiene convergencia en ley en la topología uniforme sobre compactos. Valen las selecciones medibles de perfiles que usan los relojes, en una altura o vértice por vértice.

Para $k=t^{a+o(1)}$ y $K=T^{a+o(1)}$ esto cubre $0<a<15/19$. No se determina con (6) el valor o la existencia del coeficiente de orden $\ell^{-2}$ ni el resultado con (8) en $a=15/19$. Con el centro físico de [59] no hay esa restricción.
