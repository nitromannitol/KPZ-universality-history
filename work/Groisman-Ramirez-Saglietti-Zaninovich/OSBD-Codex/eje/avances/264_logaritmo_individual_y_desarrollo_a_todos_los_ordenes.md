# Un logaritmo en la pérdida individual y su desarrollo a todos los órdenes

**14 de diciembre de 2026. Objetivo A.** El resto logarítmico en [143, (1)] contiene un término no nulo. Lo calculamos y damos un método de expansión para la contribución individual calibrada. No se afirma aquí que el logaritmo sobreviva en la pérdida total.

## 1. Resultado

Usamos $D=\sqrt\ell$, $x=1/D$, $\mu=1+x$, $\xi=1-\mu^{-1}=x/(1+x)$, $p(\ell)=(1+D)^{-2}=\xi^2$ y $c_0=\sqrt3/(2\pi)$. Recordamos [03, (7)] y [143, §3],
$$
      \kappa_D=\frac1{z_+(\mu)-\mu G_\mu},
      \qquad z_+(\mu)=1+\frac{1+\sqrt{1+4\mu}}{2\mu}.
$$
Con $G=G_1$ y las constantes de [143], existen constantes reales computables $g_*,d_*$ tales que
$$
 \begin{split}
   G_{1+x}={}&G+(2/3-2G)x+(4-14c_0)x^2\\
             &\quad-\frac{2c_0}{9}x^3\log x
                          +g_*x^3+O(x^4(1+|\log x|)),              \tag{1}\\
   \kappa_Dp(\ell)={}&\frac{\kappa}{\ell}
                 -\frac{b_P}{\ell^{3/2}}+\frac{c_{\rm ind}}{\ell^2}
           +\frac{(\kappa^2c_0/9)\log\ell+d_*}{\ell^{5/2}}
                         +O(\ell^{-3}(1+\log\ell)).               \tag{2}
 \end{split}
$$
Más generalmente para cada entero $N\ge1$ se obtienen por el método siguiente todos los coeficientes hasta grado $N$ en $x$, polinomiales en $\log x$. El resto de $G_{1+x}$ es $O_N(x^{N+1}(1+|\log x|))$ y para $\kappa_Dp$ basta $O_N(x^{N+1}(1+|\log x|)^{N+1})$. Los logaritmos son naturales.

## 2. Transformación exacta de la serie de tres relojes

Para $m\ge0$ ponemos
$$
 u=\frac1{2\mu+1}=\frac{1-\xi}{3-\xi},\qquad
 A=\frac{(1-\xi)(3-\xi)}2,\qquad
 B_m=\binom{2m}{m}4^{-m},\qquad
 C_m=\frac{(3m)!}{27^m(m!)^3}.
$$
Definimos la función de $\xi$
$$
 F_m=\sum_{n=0}^m p_m(n),\qquad
 p_m(n)=\binom{2m+n}{n}(1-u)^{2m+1}u^n,\qquad
 F_m=\Pr\{\operatorname{Bin}(3m+1,u)\le m\}.
$$
La igualdad es la del ensayo hasta obtener $2m+1$ éxitos de probabilidad $1-u$. Sean
$$
 R=\sum_{m\ge0}\frac{B_m F_m}{(m+1)^2(m+2)},\quad
 P=\sum_{m\ge0}\frac{B_m F_m}{(m+1)(m+2)},\quad
 Q=\sum_{m\ge0}\frac{B_m(m+1/2)F_m}{(m+1)(m+2)} .
$$
En particular, $P,Q,R$ son continuas hasta $\xi=0$ por dominación, pues $B_m=O((1+m)^{-1/2})$. Usaremos primas para la derivada en $\xi$. Afirmamos que para $0<\xi<1$,
$$
 \boxed{\displaystyle
   G_\mu=\frac{1-\xi}{2}\left(\frac32 P+\xi^2 Q+
                                2\xi A P'+A^2 R''\right).}         \tag{3}
$$

En efecto, en [03, (1) y §2] la masa con índices $(m,m,n)$ se escribe
$$
   \frac{1-\xi}{2}
      \frac{B_m}{(m+1)^2(m+2)}
                    (m+1-n)(m+2-n)\,p_m(n).
$$
Con $D_u=u\,d/du=-A\,d/d\xi$ y $q_m=2m+1$, la acción de $D_u+q_m u/(1-u)$ sobre $p_m(n)$ es multiplicar por $n$. Para las dos diferencias del polinomio actuamos en $F_m$ con los operadores, en orden de composición de izquierda a derecha escrito como producto,
$$
          (b_1+A\partial_\xi)(b_2+A\partial_\xi),\quad
 b_1=\xi m+(1+\xi)/2,\quad b_2=b_1+1 .
$$
Su coeficiente de orden cero es $b_1b_2+A(m+1/2)=(m+1)(3/2+\xi^2(m+1/2))$. El de la primera derivada es $A(b_1+b_2+A')=2\xi A(m+1)$ y el de la segunda $A^2$. Esto da (3). Las derivadas se justifican por la fórmula siguiente, localmente en $\xi>0$.

Diferenciando la cola binomial finita queda
$$
  \frac{dF_m}{du}=-\frac{(3m+1)!}{m!(2m)!}u^m(1-u)^{2m}.
$$
Pongamos
$$
  t=\frac{27u(1-u)^2}4=\frac{27(1-\xi)}{(3-\xi)^3},
  \qquad y=1-t=\frac{(9-\xi)\xi^2}{(3-\xi)^3},\qquad
  \omega=\frac2{(3-\xi)^2}.
$$
Entonces $B_mF_m'=\omega(3m+1)C_m t^m$ y para $W=R,P,Q$,
$$
 W'=\omega H_W(t),\qquad
 H_W(t)=\sum_{m\ge0}(3m+1)C_m\,a_W(m)t^m,                          \tag{4}
$$
donde $a_R,a_P,a_Q$ son los factores racionales multiplicando a $B_m F_m$ en las tres sumas. Se tiene $0<t<1$ y convergencia local de todas las derivadas. Para $R''$ se usa $\omega' H_R+\omega t'H_R'$ con la última prima respecto de $t$.


## 3. Expansión con resto y coeficientes computables

Explicamos un algoritmo sin suponer una expansión convergente de las funciones originales. En (4), para cada $K\ge3$ entero, se puede escribir, para $m\ge1$,
$$
    (3m+1)C_m a_W(m)
       =\sum_{k=1}^K d_{W,k}m^{-k}+e_{W,m},\qquad
                 |e_{W,m}|\le C_K m^{-K-1}.                       \tag{5}
$$
Las constantes $d_{W,k}$ son múltiplos racionales de $c_0$. En efecto por Stirling $m C_m\to c_0$ y la razón exacta da para $T_m=m C_m/c_0$,
$$
               T_{m+1}=(1+2/(9m(m+1)))T_m .
$$
Se aproxima $T_m$ por $1+\sum_{j=1}^K b_j m^{-j}$. En el residuo de la recurrencia, el primer coeficiente donde aparece $b_j$ es el de $m^{-j-1}$, con multiplicador $-j$ al restar del lado izquierdo el derecho. Se cancelan sucesivamente los coeficientes hasta ese orden con $j=K$. El residuo es racional de orden $O_K(m^{-K-2})$ con cota efectiva para $m\ge1$ al poner en denominador común potencias de $m$ y $m+1$. Como las dos expresiones tienden a uno y el multiplicador de la recurrencia es mayor que uno, la diferencia en $m$ se acota por la suma de los residuos desde $m$ en adelante, $O_K(m^{-K-1})$. Al multiplicar por los factores racionales de (5) se trunca otra vez, con la misma clase de control. En particular el primer coeficiente no nulo es $3c_0$ en $k=3,2,1$ para $R,P,Q$, respectivamente.

Se obtiene
$$
 H_W(t)=a_W(0)+\sum_{k=1}^K d_{W,k}\operatorname{Li}_k(t)+E_W(t),
      \qquad E_W(t)=\sum_{m\ge1} e_{W,m}t^m .
$$
Se define $\operatorname{Li}_k(t)=\sum_{m\ge1}t^m/m^k$. Las derivadas de $E_W$ hasta orden $K-1$ son series absolutamente y uniformemente convergentes en $[0,1]$. Los valores en uno se calculan por las sumas correspondientes con cola explícitamente mayorada por (5). Se puede tomar Taylor en $y=1-t$ hasta grado $K-2$ con resto $O_K(y^{K-1})$, y para la primera derivada hasta grado $K-3$ con resto $O_K(y^{K-2})$. Esto último evita derivar un resto sólo conocido en valor.

Para los polilogaritmos se parte de $\operatorname{Li}_1(1-y)=-\log y$. Para $k\ge2$ se usa la identidad exacta
$$
   \operatorname{Li}_k(1-y)
      =\sum_{m\ge1}m^{-k}-\int_0^y
                     \frac{\operatorname{Li}_{k-1}(1-v)}{1-v}\,dv .
$$
Se obtiene a todo orden una suma de potencias de $y$ con coeficientes afines en $\log y$. Truncando a grado $l$ el error es $O_l(y^{l+1}(1+|\log y|))$ para cada $k$ fijo. Se sigue por inducción expandiendo la fracción geométrica y acotando el resto antes de integrar. Para la derivada se usa el propio integrando con el signo que corresponde, o la fórmula de $\operatorname{Li}_1$. El primer término con logaritmo en el polilogaritmo de índice $k$ es
$$
                    \frac{(-1)^k}{(k-1)!}y^{k-1}\log y .
$$
Las constantes iniciales se pueden sumar con el resto de la prueba integral. Para $P(0),Q(0)$ basta usar las colas de las series iniciales, pues $F_m\le1$ y $B_m\le(m+1)^{-1/2}$ por inducción con el cociente de términos. Estas cotas dan aproximaciones de los coeficientes con precisión prefijada.

Usamos ahora $y=\xi^2(9-\xi)/(3-\xi)^3$, de modo que $\log y=2\log\xi+\log((9-\xi)/(3-\xi)^3)$. Tomamos por ejemplo $K=N+5$ y grado $N+4$ para los polilogaritmos, también al calcular la primera derivada de $H_R$ por las identidades anteriores. Con $y\asymp\xi^2$, $t'=O(\xi)$, los restos de los desarrollos que se retienen en (3) son de orden arbitrariamente suficiente para truncar en grado $N$ en $\xi$, con error $O_N(\xi^{N+1}(1+|\log\xi|))$. Para recuperar $P,Q$ se integran $P',Q'$ desde cero usando continuidad y las cotas obtenidas, que a lo sumo crecen logarítmicamente. Los demás factores de (3) son analíticos en cero. El cambio $\xi=x/(1+x)$ conserva este tipo de resto. Finalmente $z_+(\mu)-\mu G_\mu\to\kappa^{-1}>0$ y se invierte por división sucesiva, acotando el residuo al multiplicar de nuevo por el denominador. Esto da la estimación general de §1 sin pasar al límite de la serie formal de todos los órdenes.

## 4. Primer logaritmo

Indicamos sólo los términos con logaritmo de menor grado, con los polinomios ordinarios a esos órdenes determinados por §3. Las tres contribuciones a (4) empiezan respectivamente en
$$
    -\tfrac32 c_0 y^2\log y,\qquad
           3 c_0 y\log y,\qquad -3c_0\log y .
$$
Como $y\sim\xi^2/3$ y $\omega(0)=2/9$, la tabla de los primeros términos logarítmicos, expresados como múltiplos de $c_0\log\xi$, es
$$
\begin{array}{c|rrrrrr}
 & R' & R'' & P' & P & Q' & Q\\ \hline
 \text{multiplicador}
 &-2\xi^4/27&-8\xi^3/27&4\xi^2/9&4\xi^3/27&-4/3&-4\xi/3
\end{array}
$$
Las entradas de $R''$ usan (4) y la derivada controlada de §3. Las de $P,Q$ usan integración. Puesto que $A(0)=3/2$, el coeficiente de $c_0\xi^3\log\xi$ en (3) es
$$
         \tfrac12\left(\tfrac29-\tfrac43+\tfrac43-\tfrac23\right)
                                      =-\tfrac29 .
$$
No hay grados menores con logaritmo. Al volver a $x$, el coeficiente no cambia. Los términos hasta grado dos son los de [143, (2)] y queda (1) con el coeficiente ordinario de grado tres definido por el procedimiento finito de §3 con sus series convergentes.

El logaritmo en $G_{1+x}$ entra en el denominador con signo opuesto, y en el inverso vuelve a llevar su signo original con factor $\kappa^2$. Multiplicando por $\xi^2$ y usando $\log x=-\tfrac12\log\ell$ resulta (2). El cuadrado del primer término logarítmico del denominador sólo interviene desde grado ocho en la expresión final, lo que permite el error con una única potencia del logaritmo en (2). Por [143, (1)] la parte anterior es la enunciada. $\square$
