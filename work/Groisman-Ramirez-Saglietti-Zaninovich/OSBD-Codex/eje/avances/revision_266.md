# Revisión independiente de [266] · Constante individual y convergencia

**14 de diciembre de 2026. Dictamen favorable a (1)–(4) y a la convergencia local en dos variables.** Revisé [266](266_constante_individual_y_serie_convergente_con_logaritmos.md), primero en versión 1cb9662ff86a572b y después en versión 887c0fd4790369e6, con prefijos SHA-256. No encontré una objeción matemática a los coeficientes ni al paso nuevo de §4. La serie se refiere al costo individual calibrado. Los términos de interacción que quedan en [265, (2)](265_forma_con_el_grupo_interior_y_corrimiento_logaritmico.md), afb4f0a5c0201a82, pueden modificar el resultado para la forma física.

La fuente de las definiciones es [264, §§1–2](264_logaritmo_individual_y_desarrollo_a_todos_los_ordenes.md), 0194807f86a39796, con la masa de [03, (1), §2 y (7)](03_puente_todas_las_escalas.md), b8acf0e67e56bfe0. Cotejé los tres datos iniciales y las constantes con [143, §1](143_tercer_termino_del_costo_individual.md), 08e20f4c5a0f0836. Comparé también las versiones de los [§§4–6 del primer dictamen](revision_264.md), 0a1bb409b195f6d8, y la [segunda lectura](revision_264_variante.md), a2bb413793224272. El §5 de este informe da una vía adicional para deducir los datos iniciales y una fórmula exacta para $Y$ desde la misma identidad (1). Su validación independiente queda separada del dictamen sobre [266].

## 1. Notación y reducción a la tercera derivada

La nueva versión explicita $0\le\xi<1$, los cambios de variable y las sucesiones $B_m,C_m$. Usar $\varphi_a(r)$ evita la colisión de la función de §2 en $a=1$ con el coeficiente $B_1$. El $A$ de (4) es la constante de [143], distinta del factor variable de [264, §2]. Para una lectura enteramente separada de [264], conviene recordar además $D=\sqrt\ell$, $x=D^{-1}$ para el costo, $p(\ell)=\xi^2$, $\kappa_D^{-1}=z_+(\mu)-\mu G_\mu$ y la fórmula de $z_+$ dada en §3 de este informe. Los logaritmos son naturales.

Si $f_{m,n}$ es el conteo $F(m,m,n)$ de [03], la contribución del índice $m$ a $Y$ es
$$
 2\sum_{n=0}^m f_{m,n}\frac{(1-\xi)^n}{(3-\xi)^{2m+n+1}}
 = w_m\sum_{n=0}^m h_m(n)\binom{2m+n}n(1-u)^{2m+1}u^n .
$$
Se conserva el exponente adicional uno. La derivación de la generadora da por dualidad contra $h_m$ la diferencia **hacia delante** con multiplicador $-q/2$ en $\xi$. Para el orden $j$ se obtiene $(-1/2)^j q^{\overline j}$ y se incrementa el índice de la variable a $q+j$, donde la barra es el factorial ascendente. Las tres diferencias son las impresas, incluido $m=0$. Para $j\le2$, $q^{\overline j}\|\Delta^j h_m\|_\infty\le C(m+1)^2$ en los enteros no negativos. Como $w_m=O((m+1)^{-7/2})$ hay continuidad de las derivadas hasta el borde, incluso en el otro extremo $\xi=1$ si se define allí $Y$ por la suma.

En orden tres se usa la probabilidad de $N_{2m+4}=m$ con multiplicador positivo. Con $t=27u(1-u)^2/4$ el término es
$$
 \frac{4}{(3-\xi)^4}
  \frac{(3m+3)!}{(m!)^3(m+1)^2(m+2)}
           \left(\frac{1-\xi}{(3-\xi)^3}\right)^m
 =\frac{108}{(3-\xi)^4}C_{m+1}\frac{m+1}{m+2}t^m .
$$
Esto prueba (1). El cociente $(F-H)/t$ tiene singularidad removible en $t=0$. La serie converge localmente con derivadas para $0<\xi<1$ y diverge armónicamente en $\xi=0$.

## 2. Singularidad y parte constante

Escribo $c=c_0$. La razón exacta es $r_n=(n^2+n+2/9)/(n+1)^2$. Por Stirling $nC_n\to c$ y por telescopía
$$
 (n+1)C_{n+1}-nC_n=\frac{2 C_n}{9(n+1)},\qquad
 H(1)=9c/2,\qquad C_n=c/n+O(n^{-2}).
$$
La última cota sigue al sumar el primer miembro desde $n$ hasta infinito con $C_j=O(1/j)$. Así no hace falta el desarrollo de orden arbitrario de [264].

En la integral de [266, §2] la sustitución $s=v^3/(1+v^3)$ en el término inicial da $\int_0^\infty 3v/(1+v^3)\,dv=2\pi/\sqrt3$. La razón de las integrales sucesivas de $s^{n-1/3}(1-s)^{-2/3}$ es $(n+2/3)/(n+1)$ por partes. El factor binomial aporta $(n+1/3)/(n+1)$. Sale $r_n$ y se puede pasar la suma a la integral por positividad.

En la segunda representación, $|\varphi_{2/3}(r)-\mathbf1_{\{r<1\}}|$ es $O(r)$ en cero y $O(r^{-2/3})$ al infinito, lo que justifica el límite dominado con medida $dr/r$. El término retirado usa la sustitución $v=y/r$ y deja $-\log y+I_{1/3}+o(1)$. Como $I_1=0$, el cambio $s=1/(1+r)$ al restar $\varphi_1$ da los $I_a$ de la nota. Tras poner $s=v^3$ se simplifica $(1+v-2v^2)/(1-v^3)=(1+2v)/(1+v+v^2)$. Se confirma $3\log3$.

Las dos series regulares tienen coeficientes $O(n^{-2})$. Partiendo en $n=1/y$ su error al borde es $O(y(1+|\log y|))$. Con $y=\xi^2(9-\xi)/(3-\xi)^3$ se usa $\log y=2\log\xi-\log3+O(\xi)$. Este cambio aporta el cuarto $\log3$ en (2). El multiplicador de $F-H$ es exactamente $4/((3-\xi)(1-\xi))$. De aquí salen ambos coeficientes de (2), con el error indicado.

## 3. Comparación de coeficientes

La nueva remisión a [143, (2)] es correcta. Al escribir $Y/2=(1-\xi)^{-1}G_{1+\xi/(1-\xi)}$, los coeficientes de grados uno y dos son $G+g_1$ y $G+2g_1+g_2$. Con la continuidad de §1 y $G=5/3-9c/2$ salen $Y(0)=2G$, $Y'(0)=9c-2$, $Y''(0)=4/3-2c$. Usar [264, (1)] para la notación no presupone el desarrollo cúbico.

La integral con peso $(\xi-u)^2/2$ de $\log u$ es $\xi^3(\log\xi-11/6)/6$. Al aplicar la misma integral al resto de (2) se obtiene $O(\xi^4(1+|\log\xi|))$. La comparación de términos se hace sobre las primitivas y evita derivar un resto en valor. El coeficiente ordinario de grado tres en $Y/2$ es $G+3g_1+3g_2+g_*$. El cambio $\log x=\log\xi-\log(1-\xi)$ sólo incide desde grado cuatro. Con $L=-2c/9$ resulta
$$
 12(G+3g_1+3g_2+g_*)+22L=\frac{4c}3(4\log3-9/2),
$$
que da (3).

Para $z_+(1+x)=1+(1+\sqrt{5+4x})/(2(1+x))$ encuentro $z_1=-1/2-3/(2\sqrt5)$, $z_2=1/2+13/(10\sqrt5)$ y $z_3=-1/2-61/(50\sqrt5)$. Son $A=G+g_1-z_1$, $B=z_2-g_1-g_2$, $Z_3=z_3-g_2-g_*$ y $\kappa^{-1}=z_+(1)-G$. Dividir la expresión del costo por $x^2$ y multiplicar de nuevo por el denominador debe dar $(1+x)^{-2}$. Los coeficientes ordinarios $Q_j$ hasta grado tres satisfacen
$$
 Q_0=\kappa,\quad Q_1=\kappa(-2+A Q_0),\quad
 Q_2=\kappa(3+A Q_1-B Q_0),\quad
 Q_3=\kappa(-4+A Q_2-B Q_1-Z_3 Q_0).
$$
Así $Q_3=d_*$ da (4) y el coeficiente de $x^3\log x$ es $\kappa^2 L$. Al restituir $x^2$ y usar $\log x=-(\log\ell)/2$ queda $-\kappa^2 L/2>0$ en el costo, con signo negativo al restarlo en [265].

Rehice el cálculo con intervalos racionales. Para $\pi$ usé $6\arcsin(1/2)$ con 48 términos de $3\binom{2j}j/(16^j(2j+1))$ desde $j=0$ y para $\log3$ los primeros 174 términos de $(2/3)^j/j$ desde $j=1$. El primer omitido multiplicado por $4/3$ y por $3$, respectivamente, acota las dos colas por razón geométrica. Para las raíces de tres y cinco usé raíz entera a paso $10^{-34}$. Tanto con las recurrencias como con (3)–(4) se verifican
$$
 \begin{aligned}
 -0.182135155623752142&<g_*<-0.182135155623752141,\\
 -0.824156263353870965&<d_*<-0.824156263353870964,\\
 0.006375491670179796&<-\kappa^2L/2<0.006375491670179797.
 \end{aligned}
$$

## 4. Convergencia de la serie de dos variables

El operador $\mathcal L f=y(1-y)f''+(1-2y)f'-(2/9)f$ es el mismo tras la reflexión $t=1-y$. Sus coeficientes en serie ordinaria dan la razón $r_n$, y la telescopía de §2 da coeficiente a coeficiente $H(t)=(9/2)(1-t)F'(t)$. Si $\mathcal A,\mathcal B$ son las dos series ordinarias propuestas para $F(1-y)$, entonces
$$
 \mathcal L(\mathcal A\log y+\mathcal B)
 =(\mathcal L\mathcal A)\log y+\mathcal L\mathcal B
      +2(1-y)\mathcal A'-\mathcal A .
$$
Se recuperan ambas recurrencias de [266]. Incluso $b_n$ permanece acotado. En efecto $0<r_n<1$, $a_n=-c C_n$ y
$$
 (2n+1)-2(n+1)r_n=1-\frac{4}{9(n+1)}.
$$
Por ello el incremento aditivo de la recurrencia de $b_n$ está dominado en valor absoluto por $c/(n+1)^2$. Las dos series ordinarias son holomorfas para $|y|<1$ y se derivan allí término a término. La diferencia $Z$ en [266] tiende a cero por la parte constante de §2, ya que $y\log y\to0$. En $(0,1)$ el wronskiano con $F(y)$ es un múltiplo constante de $1/(y(1-y))$ y $F(y)>0$. Como $F(0)=1$, la primitiva de $1/(y(1-y)F(y)^2)$ diverge al acercarse a cero. La constante tiene que ser nula, y luego $Z/F(y)$ también.

Para pasar a $H$ hay un signo relevante,
$$
 H(1-y)=-\frac92 y\,\frac{d}{dy}F(1-y).
$$
Este operador mantiene la clase de series anterior. Si $\psi(\xi)=(9-\xi)/(3-\xi)^3$, existe una rama analítica local de $\log\psi$ con valor $-\log3$ en cero. Sustituir $y=\xi^2\psi(\xi)$ y usar el multiplicador de §2 da los factores analíticos de $Y'''$ de la nota. Para cada monomio logarítmico se verifica
$$
 \int_0^\xi\frac{(\xi-s)^2}{2}s^n\log s\,ds
  =\frac{\xi^{n+3}}{(n+1)(n+2)(n+3)}
    \left(\log\xi-\sum_{j=1}^3\frac{1}{n+j}\right).
$$
Sin logaritmo se retira el paréntesis. La justificación por dominación es válida y las series resultantes de ambos factores tienen al menos el radio común usado para los factores del integrando. El logaritmo empieza en grado tres. Multiplicar por $(1-\xi)/2$ y sustituir $\xi=x/(1+x)$, $\log\xi=\log x-\log(1+x)$, da $G_{1+x}=U(x)+x^3\log x\,V(x)$ con $U,V$ analíticas y $V(0)=L$.

Para hacer explícito el último paso, con $X,W$ independientes se considera
$$
 \mathcal R(X,W)=
 \frac{1}{(1+X)^2\big[z_+(1+X)-(1+X)(U(X)+W V(X))\big]} .
$$
La raíz de $5+4X$ se toma positiva en $X=0$. Como el denominador vale $\kappa^{-1}>0$ en el origen, existe un polidisco cerrado de radios $r,s>0$ en cuyo entorno todo es holomorfo y el denominador está separado de cero. Los coeficientes de Taylor de $\mathcal R$ están acotados por $M r^{-i}s^{-j}$ por Cauchy. Al sustituir $X=x$, $W=x^3\log x$ hay convergencia absoluta para todo $x>0$ suficientemente pequeño. El costo es $x^2\mathcal R(x,x^3\log x)$ y el grado $N\ge2$ sólo recibe los índices $i+3j=N-2$. Así se puede reagrupar por grados. Se confirma la conclusión de §4 con el alcance local individual enunciado.

## 5. Variante propuesta para una verificación independiente

Se puede recuperar $Y$ exactamente en términos de $F,H$, con los tres datos iniciales como consecuencia. Para esta variante sólo uso la suma de §1, (1) y las identidades de $F,H$ por coeficientes. Sea $s=\xi\in(0,1)$, $d=3-s$, $D_0=(1-s)d$, $f(s)=F(t(s))$, $h(s)=H(t(s))$. Propongo la identidad
$$
 \boxed{\displaystyle
 Y(s)=\frac23(s^2-3s+5)
   -2(1-s)\left[
       \left(1-\frac{4s^2}{3d^2}\right)h(s)
       +\frac{s^2(9-s)}{3d^2}f(s)\right].}                         \tag{R1}
$$

En efecto $t'=-54s/d^4$, $1-t=s^2(9-s)/d^3$ y $(tH(t))'=F(t)$, con la última derivada respecto de $t$. Se tiene
$$
 f'=-\frac{12h}{s d(9-s)},\qquad
 h'=-\frac{2s}{D_0}(f-h),\qquad
 Y'''=\frac{4}{D_0}(f-h).
$$
Tomemos
$$
 J_0=Y'',\qquad J_1=sY''-Y',\qquad
 J_2=s^2Y''-2sY'+2Y .
$$
Se cumple $J_j'=s^jY'''$. Definamos los siguientes pares de funciones racionales
$$
 \begin{array}{c|cc}
 j&\alpha_j&\beta_j\\ \hline
 0&\dfrac{4s(9-s)}{3d^2}&-\dfrac{4(1+s)}{d^2}\\[5pt]
 1&0&-2\\[2pt]
 2&-s\alpha_0&-4+\dfrac{4s^2(7-s)}{3d^2}
 \end{array}
$$
Por derivación directa
$$
 D_0\alpha_j'-2s\beta_j=4s^j,\qquad
 sd(9-s)(\alpha_j+\beta_j)'=12\alpha_j .
$$
Para verificarlas se pueden usar $\alpha_0'=4(s+9)/d^3$, $\alpha_0+\beta_0=-4/3+8/d^2$ y $\alpha_2+\beta_2=-4-8s^2/(3d^2)$. La primera identidad determina el coeficiente de $f$ en $(\alpha_j f+\beta_j h)'$ y la segunda anula la suma de los coeficientes de $f,h$. Por tanto
$$
 J_j=\alpha_j f+\beta_j h+\gamma_j
$$
con $\gamma_j$ constante.

Los límites en $s=1$ se calculan por la serie uniformemente convergente de §1 y sus dos primeras derivadas. Se prolonga allí $Y$ por esa serie. Para $\theta=0$ se tiene $N_q=0$ casi seguramente, por lo que
$$
 \begin{aligned}
 Y(1)&=\sum_{m\ge0}\frac{B_m}{m+1}=2,\\
 Y'(1)=Y''(1)&=\sum_{m\ge0}\frac{(2m+1)B_m}{(m+1)(m+2)}
 =-2+3\cdot\frac43=2 .
 \end{aligned}
$$
Se usaron $(2m+1)/((m+1)(m+2))=-1/(m+1)+3/(m+2)$ y las integrales en $[0,1]$ de $(1-v)^{-1/2}$ y $v(1-v)^{-1/2}$, por convergencia monótona. Como $f(1)=h(1)=1$ y $(J_0,J_1,J_2)(1)=(2,0,2)$, resulta
$$
 (\gamma_0,\gamma_1,\gamma_2)=(4/3,2,20/3).
$$
Ahora $2Y=J_2+s^2J_0-2sJ_1$ da (R1). Al volver al borde singular, $\alpha_j f\to0$ por §2 y $h\to9c/2$. Las tres identidades de $J_j$ dan
$$
 Y''(0)=4/3-2c,\qquad -Y'(0)=2-9c,\qquad
 2Y(0)=20/3-18c .
$$
Así se pueden deducir los datos usados en §3 sin recurrir al desarrollo de [143]. En (R1) cabe usar directamente las recurrencias de [266, §4] para evaluar la función cerca del borde singular. La extensión en $s=1$ se refiere aquí a $Y$.

Como control aritmético adicional comparé con fracciones exactas los grados de cero a 101 en $v=1-s$ de las dos expresiones. Del lado de la generadora, desde $k=3$ se obtiene
$$
 [v^k]Y(1-v)=2^{-k}\sum_{m=0}^{k-3}
         w_m\binom{2m+k}k\Delta^k h_m(0).
$$
El corte se debe a $\Delta^3h_m=-2\mathbf1_{\{n=m\}}$ y la diferenciación cerca de $v=0$ se justifica también por la serie de (1) en $t$ regular en cero. Del lado de (R1) se expanden $t^n/(2+v)^p=27^n v^n/(2+v)^{3n+p}$ para $p=0,2$. Coinciden los 102 coeficientes, con inicio
$$
 2,\ -2,\ 1,\ -1/8,\ -1/64,\ -1/256,\ -3/2048,\
 -11/16384,\ -23/65536,\ -211/1048576.
$$
Este control detecta errores de transcripción. El argumento para el intervalo completo es el de las tres primitivas y los límites en $s=1$.
