# Constante individual y serie convergente con logaritmos

**14 de diciembre de 2026. Objetivo A.** Desarrollamos el segundo método del dictamen de [264], §§4–6, verificado también por separado. Da una fórmula cerrada para el sumando sin logaritmo de grado cinco en la contribución individual y una serie local convergente para ese costo.

## 1. Tercera diferencia

Usamos $0\le\xi<1$, $x=\xi/(1-\xi)$, $\mu=1+x$, $u=(1-\xi)/(3-\xi)$, $t=1-y=27(1-\xi)/(3-\xi)^3$, $c_0=\sqrt3/(2\pi)$ y $G_\mu$ de [264]. Para cada $m\ge0$ usamos
$$
      B_m=\binom{2m}{m}4^{-m},\qquad C_m=\frac{(3m)!}{27^m(m!)^3},
$$
$$
 q=2m+1,\qquad w_m=\frac{B_m}{(m+1)^2(m+2)},\qquad
 h_m(n)=(m+1-n)_+(m+2-n)_+ .
$$
Con $\theta=(1-\xi)/2$ sea $N_q$ de generadora $(1+\theta(1-z))^{-q}$. Por la masa de [264, §2],
$$
          Y(\xi)=\frac{2G_\mu}{1-\xi}
                         =\sum_{m\ge0} w_m\,\mathbb E_\theta h_m(N_q).
$$
La derivada en $\theta$ de la generadora es $q(z-1)$ por la de $N_{q+1}$. Por comparación de coeficientes la derivada de la esperanza es $q\,\mathbb E_\theta\Delta h_m(N_{q+1})$ con $\Delta h(n)=h(n+1)-h(n)$. La función tiene soporte finito y
$$
 \Delta h_m(n)=-2(m+1-n)_+,\quad
 \Delta^2 h_m(n)=2{\bf1}_{\{n\le m\}},\quad
 \Delta^3 h_m(n)=-2{\bf1}_{\{n=m\}}.
$$
Tras las derivaciones de orden a lo sumo dos, los sumandos con todos sus factores son $O((m+1)^{-3/2})$ uniformemente hasta cero, por las cotas triviales de cada diferencia. En el orden siguiente, para $\xi>0$,
$$
 \begin{aligned}
    Y'''(\xi)&=\frac14\sum_{m\ge0}w_m q(q+1)(q+2)
                      \binom{3m+3}m(1-u)^{2m+4}u^m\\
              &=\frac{108}{(3-\xi)^4}\frac{F(t)-H(t)}{t},\\
 F(t)&=\sum_{n\ge0}C_n t^n,\qquad
 H(t)=\sum_{n\ge0}\frac{C_n}{n+1}t^n .
 \end{aligned}                                                     \tag{1}
$$
El $1/4$ viene de $(-1/2)^3(-2)$. Al sustituir los factoriales el coeficiente dentro del último cociente en grado $m$ es $C_{m+1}(m+1)/(m+2)$. Hay convergencia local uniforme con todas las derivadas para $0<t<1$. La serie de la tercera derivada diverge en cero de la variable $\xi$.

## 2. La constante en el extremo singular

Escribamos $c=c_0$ en esta nota. El cociente de los $C_n$ da
$$
    (n+1)C_{n+1}-nC_n=2 C_n/(9(n+1)).
$$
Por suma y $nC_n\to c$, se obtiene $H(1)=9c/2$. Para $0<y<1$,
$$
 \begin{aligned}
 \frac{F(1-y)}{c}
  &=\int_0^1 s^{-1/3}(1-s)^{-2/3}(1-(1-y)s)^{-1/3}\,ds\\
  &=\int_0^\infty (1+y/r)^{-1/3}(1+r)^{-2/3}\frac{dr}{r}.
 \end{aligned}
$$
En la primera igualdad se expande el último factor. La integral de orden cero es $2\pi/\sqrt3$ por $s=v^3/(1+v^3)$ y fracciones simples. La razón de los coeficientes integrados es $C_{n+1}/C_n$ por integración por partes. En la segunda se toma $r=(1-s)/s$.

Para $\varphi_a(r)=(1+r)^{-a}$, $a>0$, sea
$$
 I_a=\int_0^\infty (\varphi_a(r)-{\bf1}_{\{r<1\}})\frac{dr}{r}
            =\int_0^1 \frac{s^{a-1}-1}{1-s}\,ds .
$$
En efecto $I_1=0$ y se puede restar $\varphi_1$ en lugar del indicador y usar $s=(1+r)^{-1}$. En la última integral de $F(1-y)/c$ restamos el indicador a $\varphi_{2/3}$ y por dominación se obtiene $I_{2/3}$ en el límite. La parte retirada es $\int_y^\infty \varphi_{1/3}(r)\,dr/r=-\log y+I_{1/3}+o(1)$. Sustituyendo $s=v^3$,
$$
       I_{1/3}+I_{2/3}=3\int_0^1\frac{1+2v}{1+v+v^2}\,dv=3\log3.
$$
Los coeficientes de $F(t)+c\log(1-t)$ y $H(t)$ son $O(n^{-2})$ para $n\ge1$ por [264, §3]. Con $1-(1-y)^n\le\min(ny,1)$ ambos errores de límite son $O(y(1+|\log y|))$. Por (1) y $y\sim\xi^2/3$,
$$
   Y'''(\xi)=-\frac{8c}3\log\xi+
        \frac{4c}3(4\log3-9/2)+O(\xi(1+|\log\xi|)).                \tag{2}
$$

## 3. Coeficientes cerrados

La tercera primitiva de $\log\xi$ con datos nulos es $\xi^3(\log\xi-11/6)/6$. La continuidad de $Y''$ en cero y la integrabilidad de (2) permiten integrar tres veces, con error final $O(\xi^4(1+|\log\xi|))$. Por [143, (2)] con $Y=2(1+x)G_{1+x}$ y $x=\xi/(1-\xi)$, los datos son
$$
            Y(0)=2G,\quad Y'(0)=9c-2,\quad Y''(0)=4/3-2c .
$$
En la notación de [264, (1)], con $g_1=2/3-2G$, $g_2=4-14c$ y $L=-2c/9$, la comparación cúbica da
$$
              12(G+3g_1+3g_2+g_*)+22L
                                  =\frac{4c}{3}(4\log3-9/2).
$$
Con $G=5/3-9c/2$ concluimos
$$
                \boxed{g_*=-\frac{17}3+
                            c\left(\frac{524}{27}+\frac49\log3\right).} \tag{3}
$$
Sean ahora $A,B$ de [143, §1] y $Z_3=-1/2-61/(50\sqrt5)-g_2-g_*$. Desarrollando la raíz explícita de [264, §1] se tiene
$$
 z_+(1+x)-(1+x)G_{1+x}=
 \kappa^{-1}-Ax+Bx^2+(Z_3-L\log x)x^3+O(x^4(1+|\log x|)).
$$
Por inversión y multiplicación por $x^2/(1+x)^2$, el coeficiente ordinario de [264, (2)] es
$$
  \boxed{\begin{aligned}
       d_*={}&-4\kappa+3\kappa^2 A-2\kappa^3 A^2+2\kappa^2 B\\
              &+\kappa^4 A^3-2\kappa^3 AB-\kappa^2 Z_3 .
  \end{aligned}}                                                   \tag{4}
$$
Numéricamente $g_*\simeq-0.1821351556$, $d_*\simeq-0.8241562634$ y $-\kappa^2L/2\simeq0.00637549167$. El término $d_*$ es sólo el correspondiente a la calibración individual.

## 4. Una representación convergente para este término

El mismo cociente de los $C_n$ da $H(t)=(9/2)(1-t)F'(t)$ y
$$
         t(1-t)F''(t)+(1-2t)F'(t)-\tfrac29 F(t)=0 .
$$
La ecuación es invariante al sustituir $t$ por $1-y$. Se obtiene
$$
     F(1-y)=\sum_{n\ge0}(a_n\log y+b_n)y^n,\qquad
           a_0=-c,\qquad b_0=3c\log3 .
$$
En efecto, para $r_n=C_{n+1}/C_n$ la sustitución exige
$$
 a_{n+1}=r_n a_n,\qquad
 b_{n+1}=r_n b_n+
             \frac{(2n+1)a_n-2(n+1)a_{n+1}}{(n+1)^2}.
$$
Así $a_n$ es acotado y $b_n=O(1+\log(n+1))$. La serie converge con derivadas en compactos de $0<y<1$, satisface la ecuación y su diferencia $Z$ con $F(1-y)$ tiende a cero por §2. Al dividir por la solución $F(y)$, positiva con límite uno, la ecuación da $(Z/F(y))'=\mathrm{constante}/(y(1-y)F(y)^2)$. El límite nulo obliga a anular esa constante y luego $Z$.

Por $y=\xi^2(9-\xi)/(3-\xi)^3$, la fórmula (1) expresa $Y'''$ en un entorno derecho de cero como $A_0(\xi)+A_1(\xi)\log\xi$ con $A_0,A_1$ analíticas en cero. En efecto $y\,d/dy$ conserva esta clase de series y el factor que multiplica a $\xi^2$ es positivo en cero. Integrando tres veces, con los datos iniciales de §3, se obtienen funciones analíticas $U,V$ cerca de cero tales que
$$
                   G_{1+x}=U(x)+x^3\log x\,V(x).
$$
La integración de cada serie se justifica por convergencia absoluta uniforme del factor analítico en todo disco cerrado menor y por la integrabilidad del logaritmo sobre el radio positivo. El cambio $\xi=x/(1+x)$ conserva la forma indicada. Como el denominador en el origen es $\kappa^{-1}$, se sigue que $\kappa_Dp(\ell)$ es $x^2$ por una función analítica de las dos variables $x,x^3\log x$ cerca de $(0,0)$. Su serie de Taylor en esas dos variables converge absolutamente para $x>0$ suficientemente chico. Esta afirmación de convergencia se restringe al término individual. $\square$
