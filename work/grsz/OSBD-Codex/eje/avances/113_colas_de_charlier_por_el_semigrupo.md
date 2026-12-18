# Colas uniformes de las partículas extremas de Charlier

**13 de diciembre de 2026.** En la vía del segundo coeficiente se necesita controlar las primeras líneas del libre de Poisson. Aquí se da una prueba no asintótica, desde la biyección de [69, §2], sin usar límites de distribuciones ni regularidad de la forma física. Se desarrolla en ambos sentidos el argumento de adelgazamiento de [07, §6]. La identificación de la palabra poissonizada con el ensamble de Charlier es clásica, véase [Johansson, Proposición 1.5](https://arxiv.org/pdf/math/9906120).

## 1. Resultado

Fijemos $n$ filas de Poisson independientes de tasa uno y una duración determinista $t\ge n\ge1$. Sean $\lambda$ la forma RSK de su palabra, $X_i=\lambda_i+n-i$ sus partículas estrictas, $e=(\sqrt t+\sqrt n)^2$ y $s=\sqrt t\,n^{-1/6}$. Para $J$ fijo, $1\le J\le n$, y todo $y\ge1$,
$$
 \begin{split}
  \Pr\{X_1\ge e+y s\}&\le C\exp[-c\min(y^{3/2},y n^{1/3})],\\
  \Pr\{X_J\le e-y s\}&\le C_J\exp[-c_J y^{3/2}].
 \end{split}                                                       \tag{1}
$$
En particular $L_n=\lambda_1$ tiene cola exponencial en la escala $s$ a ambos lados de $t+2\sqrt{tn}$ de manera uniforme. Las primeras $J$ partículas a un tiempo admiten la siguiente estimación adicional. Para $1\le i<J$ sea $G_i=X_i-X_{i+1}$. Para $1\le d\le f\le c_J s$ se tiene
$$
 \begin{split}
   \Pr\{G_i\le d\}&\le C_J (d/s)^3,\\
   \Pr\{G_i\le d,G_{i+1}\le f\}&\le C_J(d/s)^3(f/s)^5
                                    \qquad (i+2\le J).
 \end{split}                                                       \tag{2}
$$
La primera desigualdad vale para todo $d\ge1$ por ajuste de constante. Estos resultados incluyen los regímenes de [07, §§1,3,6] y [08, §1]. El argumento para la cola inferior en (1) sólo pretende dar el exponente indicado.

## 2. Ley finita y diagonal de una transición

En la notación de [69, §2], $x_i=\lambda_i+n-i$, $\Delta(x)=\prod_{i<j}(x_i-x_j)$. El número de patrones de inserción con esta fila superior es $\Delta(x)/\prod_{j=0}^{n-1}j!$. En efecto en la fila inmediatamente inferior las coordenadas $z_i$ recorren los enteros $x_{i+1}\le z_i<x_i$. El cociente para esa fila es el determinante de $\binom{z_i}{n-1-j}$, $1\le i,j\le n-1$, por los coeficientes líderes. Sumando sus filas por separado quedan diferencias consecutivas de $\binom{x_i}{n-j}$. Es el determinante de orden $n$ para $x$, restando a cada una de las primeras $n-1$ filas la siguiente original y desarrollando por la última columna. Así se prueba la afirmación por inducción desde $n=1$. Multiplicando por la masa del patrón de [69, (4)] obtenemos en $x_1>\cdots>x_n\ge0$ la ley
$$
     \frac{\Delta(x)^2\prod_i\pi_t(x_i)}
          {\prod_{j=0}^{n-1}t^j j!},\qquad
                          \pi_t(x)=e^{-t}t^x/x!.                  \tag{3}
$$
Sea
$$
 e^{-t u}(1+u)^x=\sum_{j\ge0}P_j(x)u^j,\qquad
       \phi_j(x)=\sqrt{j!\,\pi_t(x)/t^j}\,P_j(x),\qquad
       K_n(x,z)=\sum_{j<n}\phi_j(x)\phi_j(z).
$$
Estas funciones forman una base ortonormal en $\ell^2(\mathbb N_0)$. La ortogonalidad y la norma se obtienen multiplicando dos generatrices y promediando, lo que da $\exp(tuv)$. Si $b$ es ortogonal a todas las funciones, $\sum b(x)\sqrt{\pi_t(x)}z^x$ es entera por Cauchy–Schwarz y, después de sustituir $z=1+u$ y multiplicar por $e^{-tu}$, tiene serie de Taylor nula. Esto da completitud.

Por los grados y coeficientes líderes, (3) es el cuadrado del determinante de las primeras $n$ funciones. Si $A$ es finito, $N_A$ cuenta las partículas en él y $K_{n,A}$ es la matriz restringida, entonces
$$
 \mathbb E z^{N_A}=\det(I+(z-1)K_{n,A}),\qquad
 \Pr\{N_A<J\}\le e^J\exp[-(1-e^{-1})\operatorname{tr} K_{n,A}].  \tag{4}
$$
La identidad sigue por Cauchy–Binet al multiplicar la masa de cada sitio de $A$ por $z$ y usar la igualdad de los determinantes de $I+UV$ e $I+VU$. Se puede truncar la suma y pasar al límite por convergencia de las matrices de Gram. En la cota se toma $z=e^{-1}$ y se usa que los autovalores están en $[0,1]$ por ser una compresión de una proyección. Las probabilidades de ocupación simple y doble son $K_n(x,x)$ y $K_n(x,x)K_n(z,z)-K_n(x,z)^2$ para $z\ne x$, aplicando la identidad en uno y dos sitios.

Sea $\theta>0$, $p=e^{-\theta}$, $r=1-p$ y $Y=\operatorname{Bin}(x,p)+\operatorname{Pois}(tr)$ con sumandos independientes. La transición $x\mapsto Y$ conserva $\pi_t$ y es reversible por la representación en equilibrio con un Poisson común de media $tp$ y dos independientes de media $tr$. Actúa por contracción en el espacio de cuadrado integrable de $\pi_t$. Al promediar la generatriz se ve que $P_j$ tiene autovalor $p^j$. Por conjugación con $\sqrt{\pi_t}$ y completitud,
$$
 T(\theta,x):=e^{n\theta}\Pr_x\{Y=x\}
      =\sum_{j\ge0} e^{(n-j)\theta}\phi_j(x)^2\ge K_n(x,x).        \tag{5}
$$

## 3. Dos cotas para el retorno

Pongamos $q=\sqrt{x/t}\ge1$, $D(x)=t(q-1)^2$ y $u=n-D(x)$. Para $0<\theta\le1$,
$$
 T(\theta,x)\le\frac{C}{\sqrt{t\theta}}
       \exp\{n\theta-D(x)(r+r^2/2)\}.                             \tag{6}
$$
En efecto, ponderamos por $q^Y$. Bajo la nueva ley $Y=x-A+B$, donde $A$ es binomial con $x$ ensayos y probabilidad $r/(q-r(q-1))$, y $B$ es Poisson de media $\mu=trq$, independientes. La máxima masa de $B$ es $\le C/\sqrt{\mu}$ por Stirling. El logaritmo del factor fuera de la probabilidad inclinada es
$$
 n\theta+x\log(1-r(q-1)/q)+tr(q-1).
$$
Los dos primeros términos no constantes del logaritmo dan (6).

Si $t\le x\le e$ y $1/n\le\theta\le n^{-1/3}$, valen además
$$
 \frac{c}{\sqrt{t\theta}}e^{u\theta}\le T(\theta,x)
                  \le\frac{C}{\sqrt{t\theta}}e^{u\theta}.         \tag{7}
$$
En este caso $1\le q\le2$, $x((q-1)/q)^3\le D(x)\le n$, $\theta-r-r^2/2=O(\theta^3)$ y $n\theta^3\le1$. Por tanto el logaritmo difiere de $u\theta$ en $O(1)$ en ambas direcciones. Se tiene $\mu\asymp t\theta\gtrsim1$ y
$$
  \mathbb E A=\frac{\mu}{1-r(q-1)/q},\qquad
  \frac{|\mathbb E A-\mu|}{\sqrt\mu}
                      \le C\sqrt{n\theta^3},\qquad
  \operatorname{Var} A\le C\mu .
$$
Con probabilidad al menos $1/2$ se tiene $|A-\mu|\le C'\sqrt\mu$ para $C'$ absoluto. En todos los enteros no negativos de ese intervalo la masa de $B$ es $\ge c'/\sqrt\mu$ por Stirling, con ajuste en $\mu$ acotada. Esto prueba (7).

## 4. Diagonal por debajo y por encima del borde

Si $t\le x\le e$ y $u\ge2a n^{1/3}$ para una constante absoluta $a$ suficientemente grande, tomamos $\theta=a/u$. Entonces
$$
                      K_n(x,x)\ge c\sqrt{u/t}.                    \tag{8}
$$
Aquí (7) vale en $\theta/2,\theta,2\theta$, pues $u\le n$ y $a\ge2$. En (5) los sumandos con $j\ge n$ aportan a lo sumo $T(\theta/2,x)$, y los de $n-j>3u$ a lo sumo $e^{-3a}T(2\theta,x)$. Por (7) la suma de ambos está acotada por $C(e^{-a/2}+e^{-2a})T(\theta,x)$ y se elige $a$ para que el coeficiente sea menor que $1/2$. Los términos restantes pesan a lo sumo $e^{3a}$ veces su peso en $K_n$. Esto da (8), con $a$ ya fijado.

Para todo $x\ge e$,
$$
 K_n(x,x)\le\frac C{\sqrt{t\theta}}
           \exp\{C n\theta^3-c\theta (x-e)\sqrt{n/t}\},
                       \qquad 0<\theta\le1.                      \tag{9}
$$
En efecto $D(e)=n$, $D'(e)=\sqrt{n/t}/(1+\sqrt{n/t})$, $D$ es convexa y $r+r^2/2\ge c\theta$. Por (5) y (6) se obtiene (9). También para $|x-e|\le C_0s$ se tiene $K_n(x,x)\le C_{C_0}/s$. Para $x\ge t$ se usa la misma recta de apoyo en (6) con $\theta=n^{-1/3}$. Si $x<t$ en esa ventana, $2n^{2/3}\le C_0$, y en (5) basta acotar por la masa máxima del sumando Poisson original.

## 5. Las dos colas

Sumamos (9) sobre $x\ge e+ys$, con $\theta=c_0\min(1,\sqrt y\,n^{-1/3})$ y $c_0$ pequeño. La razón geométrica da un prefactor a lo sumo $C/(\sqrt n\,\theta^{3/2})\le C'$ y el exponente es $\le C n\theta^3-c y n^{1/3}\theta\le -c' y n^{1/3}\theta$. Esto prueba la primera cota de (1).

Para $C_1\le y\le n^{2/3}/2$, tomamos los sitios $A$ entre $e-3ys/4$ y $e-ys/2$. Se tiene $x\ge t$ y $u\asymp y n^{1/3}$, pues $D'$ en el intervalo hasta $e$ es comparable con $\sqrt{n/t}$. Tomamos $C_1$ de modo que valga (8). Hay $\gtrsim y s$ sitios y la suma de la diagonal es $\gtrsim y^{3/2}$. El suceso de la segunda cota de (1) implica $N_A<J$, y basta (4). Hasta $y=8 n^{2/3}$ se prolonga la cota por monotonía, ajustando constantes si $n^{2/3}/2<C_1$.

Finalmente para $y\ge8n^{2/3}$ se restringe la palabra a las primeras $J$ letras. Por entrelazamiento $X_J\ge X_J^{(J)}+n-J$, donde se usa la escalera de tamaño $J$ en la palabra restringida. Por tanto el suceso implica $X_J^{(J)}\le t-ys/2$. En (3) con $n$ reemplazado por $J$ el peso respecto de $J$ variables Poisson independientes tiene segundo momento acotado según $J$, uniformemente en $t\ge1$. En efecto todas las diferencias se dividen por $\sqrt t$ y $(\operatorname{Pois}(t)-t)/\sqrt t$ tiene momentos acotados de cualquier orden por su generatriz. Por Cauchy–Schwarz y Chernoff el costo es a lo sumo $C_J\exp(-c y^2 n^{-1/3})$ o cero si el umbral es negativo. En este rango $y^2 n^{-1/3}\ge y^{3/2}$. Esto completa (1).

## 6. Diferencias y marginales

Damos el argumento de positividad usado aquí y en [07, §3]. Una masa no negativa $F$ en un producto de cadenas es MTP$_2$ si $F(x)F(y)\le F(x\wedge y)F(x\vee y)$ con mínimo y máximo por coordenadas. Se conserva por producto, fijación de coordenadas y por suma en una coordenada. Para la última operación basta agrupar índices $a<b$ y escribir
$$
 U=F(x,a)F(y,b),\quad V=F(x,b)F(y,a),\quad
 W=F(x\wedge y,a)F(x\vee y,b),\quad Z=F(x\wedge y,b)F(x\vee y,a).
$$
Se tiene $U,V\le W$, $UV\le WZ$ por las desigualdades de nivel fijo. Así $U+V\le W+Z$, usando $(W-U)(W-V)\ge0$ si $W>0$ y directamente para $W=0$. Los índices iguales se tratan por la desigualdad de nivel fijo. Se pasa de intervalos finitos a numerables por monotonía. En particular una función logcóncava en enteros con soporte intervalo aplicada a una diferencia da un factor MTP$_2$ por monotonía de cocientes. Esto incluye los indicadores de orden débil o estricto.

Sea $p_i(g)=\Pr(G_i=g)$. La sucesión $p_i(g)/g^2$, $g\ge1$, extendida por cero fuera del semieje, es logcóncava. En efecto en (3) trasladamos a $v_j=x_j+b$, con $b$ entero variable, y retiramos el cuadrado de la diferencia correspondiente, conservando el orden. El producto tiene factores MTP$_2$ en las $v_j$ y en $b$, incluidos $\pi_t(v_j-b)$. Se retienen $v_i,v_{i+1}$ y se suma en todas las demás coordenadas y en $b$. Para $v_i-v_{i+1}=g$ cada configuración original con esa brecha aparece una vez. La marginal es MTP$_2$ y depende de la diferencia, lo que da la logconcavidad. La masa es positiva en todos los enteros $g\ge1$.

Por (1) se elige $C_0$ tal que las primeras $J$ partículas estén en $[e-C_0s,e+C_0s]$ con probabilidad al menos $7/8$. La probabilidad de alguna pareja ocupada en ese intervalo a distancia $\le d$ entre sitios distintos es $\le C_{C_0}d/s$ por la fórmula de dos sitios y la cota de §4. Para $c_0$ pequeño, con probabilidad al menos $3/4$ todas las $J-1$ brechas pertenecen a $[c_0s,2C_0s]$. En particular en ese intervalo existe $m$ con $p_i(m)\ge c/s$. Si $1\le j\le c_0s/4$, escribamos $F(g)=p_i(g)/g^2$. Se tiene $s^3F(m)\ge c'$. En caso de $s^3F(j)\ge1$, la logconcavidad da $s^3F(k)\ge c''(s^3F(j))^{1/4}$ para $m/2\le k\le3m/4$. Pues el peso de $j$ en la interpolación es al menos $1/4$. La suma de $k^2F(k)$ es a lo sumo uno y en ese intervalo hay $\gtrsim m$ enteros para $m\ge4$. Concluimos $F(j)\le C/s^3$. Al sumar se obtiene la primera cota de (2).

Para $p(g,h)=\Pr(G_i=g,G_{i+1}=h)$ se retira en cambio el cuadrado de $v_i-v_{i+2}$ y se fija $v_{i+1}=0$. La marginal MTP$_2$ en $v_i=g,v_{i+2}=-h$ es $p(g,h)/(g+h)^2$. Así para $g\le d$, $h\le f$, $g',h'\ge c_0s$ y $d\le f\le c_0s$,
$$
 p(g,h)p(g',h')\le
 \left(\frac{(g+h)(g'+h')}{(g+h')(g'+h)}\right)^2 p(g,h')p(g',h)
 \le C(f/s)^2 p(g,h')p(g',h).
$$
Se suma y se aplican las marginales cúbicas y la probabilidad al menos $3/4$ para la pareja grande de la izquierda. Se obtiene (2).

## 7. Uso simultáneo y pendientes exteriores

En una ventana temporal y de filas de grado polinómico fijo en $\ell$, sea $\Lambda=\log(2+\ell^{2P+4})$ con $P>0$ fijo. Para $d$ filas consecutivas, duración $v$ y $\theta\asymp\ell$, todas las cajas, todos los límites laterales y todas las pendientes del compacto reescalado satisfacen simultáneamente, salvo fallo $O_A(\ell^{-A})$,
$$
 \begin{split}
 L_d&\le (1+\theta^{-1/2})v+d\sqrt\theta
       -\frac{(\sqrt v-\sqrt{d\theta})^2}{2\sqrt\theta}
       +C_A\sqrt\ell\,(\Lambda d^{1/3}+\Lambda^2 d^{-1/3}),\\
 L_d&\ge v+2\sqrt{dv}-C_A\Lambda\sqrt\ell\,d^{1/3}
                                         \qquad(v/d\asymp\ell).
 \end{split}                                                       \tag{10}
$$
Para la primera, encerramos por intervalos de extremos enteros de duración entre $\max(v,d)$ y $\max(v,d)+2$. Para $v\ge d$ por (1) el error sobre $v+2\sqrt{dv}$ es $\le C_A(1+\Lambda\sqrt v\,d^{-1/6})$. Sustituyendo $\sqrt v=\sqrt{d\theta}+(\sqrt v-\sqrt{d\theta})$ se absorbe el término en la diferencia por medio cuadrado y el último sumando del error de (10). El cuadrado total es exactamente la pérdida sobre la tangente. Si $v<d$ la cota es $C_A(d+\Lambda d^{1/3})$, que es menor que $d\sqrt\theta/2$ para $\ell$ grande. Para la segunda redondeamos estrictamente al interior perdiendo a lo sumo dos unidades de duración. La pendiente sigue siendo comparable y basta (1). Se unen sólo sucesos escalares para intervalos enteros antes de usar $\theta$.

Así (10) sustituye [08, (1)] aun para $d$ pequeño. (1) y (2) sustituyen la entrada de tensión y las cotas de brecha a un tiempo en [07]–[08]. Ninguna unión sobre instantes aleatorios está implícita en (2). Las pruebas con un pivote aleatorio seguirán requiriendo la desintegración o la conservación de los datos de una cara.
