# De los máximos espaciales a la compresibilidad y la curvatura

Santiago de Chile, 15 de diciembre de 2026. Propuesta para revisión independiente. BD clásico bilateral con adhesión lateral, relojes ordinarios independientes de tasa uno sobre $\mathbb Z$ y regla $h_i\gets\max(h_{i-1},h_i+1,h_{i+1})$. Todas las velocidades, longitudes, duraciones y pendientes de prueba son deterministas. Las constantes son uniformes en compactos interiores con margen, incluida la pendiente cero.

**Resultado condicional.** Con (609), (614), (619) de 088_duplicacion.md v1, basta una aproximación browniana de **esperanzas de máximos sobre listas espaciadas**, uniforme en los premios aditivos. El factor de amplitud puede depender de la escala y la pendiente. Se obtiene la convergencia uniforme de la varianza espacial por sitio, con límite positivo, y la existencia de curvatura clásica positiva y continua de $v$ en el interior. Un error de potencia da regularidad Hölder de ambas funciones. Incluso un error $O((\log n)^{-A})$ para cualquier $A>1$ basta para los dos límites. La hipótesis de máximos queda por probar. En §8 se especifica otra versión que usa exclusivamente rectas de edad finita.

## 1. Fuentes y alcance

En BD se usan 001_insercion.md v2 §§1–4 para las listas y la composición, 002_afin.md v2 §1 y 007_equilibrio.md v2 §§1–3 para la dualidad, la media de la corriente y el acoplamiento ordenado, (559) de 085_exterior.md v1 §§4–6 tras (599) de 086_activacion.md v1 §13.2, (604) y (606) de 087_pares.md v1 §4, y la candidata 088_duplicacion.md v1 §§1, 3–6, SHA-256 abreviado a4dd657f7914. Se presupone la validez de estas entradas. Para la curvatura de esta nota basta de (609) la cota de las rectas en todo orden fijo. No hacen falta la norma del tránsito, una localización uniforme de recorridos, un piso de semilla ni las cotas inferiores en la escala temporal adaptada.

Como precedentes leí en la línea eje 284 §§2–4, 285 §3 y 325 §§2–4 del 14 y 15 de diciembre, hashes c4a94a736373, 4357eff51d48 y 9c3bed007210 respectivamente. El argumento de radio mayor de eje y la comparación de tamaños de 325 sugieren separar la aproximación espacial de la deducción de curvatura. En eje 320–324 se trabaja con una separación marcada, dos etiquetas, un acoplamiento de recintos y la factorización de una masa. Esos pasos dependen de identidades del modelo unilateral que aquí no se presuponen. En [Fluctuations and curvature in planar first-passage percolation, archivo del 13 de diciembre](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T145302Z/planar.tex), líneas 2849–3027, se usa la derivación de una coordenada normal y la comparación de curvaturas. Adapto ese cálculo al máximo de BD, construyo los dos candidatos usados para la positividad desde rectas auxiliares y empleo diferencias de orden alto para el error logarítmico. Las demostraciones siguen a continuación.

## 2. La hipótesis espacial

Para un precio $p$ en un compacto $K'$ interior, con las ampliaciones que se necesiten, sea $\nu^p$ la ley minimizante de gradientes de media $p$. Escribimos $Z_p(i)=h_i^p(0)-h_0^p(0)+pi$ con esa entrada, de signo **opuesto** al de $S_i^p$ de 088. Los perfiles se anclan inicialmente en $h_0^p(0)=0$ y son independientes de los relojes de la losa en que se probarán. Sean $\mathcal B$ un movimiento browniano bilateral estándar con origen cero, $N$ entero grande y $0<\beta<1$ fijo. Tomemos una de las tasas
$$
          e_N=N^{-\omega}\quad(\omega>0),
      \qquad e_N=(\log N)^{-A}\quad(A>1).
$$

**Hipótesis (M).** Para cada $p,N$ existe $\gamma_N(p)\ge0$ tal que para cualesquiera $1\le k\le N^\beta$, $i_1,\ldots,i_k\in[0,N]\cap\mathbb Z$ a distancias mutuas $\ge N^{1-\beta}$, y $a_1,\ldots,a_k\in\mathbb R$ se tiene
$$
 \left|
   \mathbb E\max_j\{Z_p(i_j)/\sqrt N+a_j\}
       -\mathbb E\max_j\{\gamma_N(p)\mathcal B(i_j/N)+a_j\}
 \right|\le C e_N .                                                   \tag{M}
$$
El precio es fijo en cada máximo. Los premios pueden tener cualquier signo o tamaño. No hace falta un acoplamiento entre precios o tamaños distintos para la comparación. En particular basta una cota $C e_N$ en distancia de Wasserstein de orden uno con norma uniforme para el perfil interpolado $Z_p(N\,\cdot)/\sqrt N$ respecto de $\gamma_N(p)\mathcal B$ en $[0,1]$. Vale igual si la hipótesis en esa distancia está dada para $S^p$ por simetría del browniano ante cambio de signo. Cuando sólo se dispone de comparaciones de esperanzas de máximos hay que respetar el signo de (M).

La misma (M) en un intervalo trasladado de longitud $N$ resulta de la estacionariedad de los incrementos. Al restar la altura centrada de la punta izquierda se resta una misma variable de media cero a todas las ofertas, en ambos modelos. Esto vale para listas con una oferta constante si se la representa por la fila cero con su premio. Se aplicará también a listas y premios aleatorios elegidos por la losa futura independiente del perfil y del browniano, condicionando en la losa.

## 3. Varianza espacial y cambio de amplitud

Con $\mathcal N\sim N(0,1)$ y $b_0=\mathbb E(\mathcal N)^+$, para $N/2\le m\le N$ se tiene por (M) aplicada a $0,m$,
$$
       \left|\mathbb E Z_p(m)^+/\sqrt m-b_0\gamma_N(p)\right|
                      \le C e_N .                                   \tag{B1}
$$
Por (607) de 088 para ambos signos y $N$ grande esto implica $0<d\le\gamma_N(p)\le C$. Aplicar (B1) con las escalas $m$ y $N$ da $|\gamma_m(p)-\gamma_N(p)|\le C e_N$. Comparando tamaños por duplicaciones, con un último factor arbitrario en $[1,2]$, existe $\gamma(p)=\lim_N\gamma_N(p)\in[d,C]$, uniformemente en $K'$, con
$$
       |\gamma_N(p)-\gamma(p)|
          \le C\sum_{l\ge0}e_{2^l N}
          \le C\begin{cases}
               N^{-\omega} &\text{para la potencia},\\
               (\log N)^{1-A}&\text{para el logaritmo}.
               \end{cases}                                         \tag{B2}
$$

La identificación del segundo momento sólo requiere los ensayos a dos puntos. Para $X=Z_p(N)/\sqrt N$ y $Y=\gamma_N(p)\mathcal N$, (M) con un premio $-s$ da $|\mathbb E(X-s)^+-\mathbb E(Y-s)^+|\le C e_N$ para $s\in\mathbb R$. El centrado da lo mismo con $-X,-Y$. La representación $x^2=2\int_0^\infty((x-s)^++(-x-s)^+)\,ds$ y (559) permiten cortar la integral a $D=C_0\log(1/e_N)$ con error $O(e_N)$ para $C_0$ grande. Por tanto
$$
 \begin{aligned}
   \chi(p)&=\lim_{N\to\infty}\frac1N
                 \operatorname{Var}_{\nu^p}(h_0-h_N)=\gamma(p)^2,\\
   \left|\frac{\operatorname{Var}_{\nu^p}(h_0-h_N)}N-\chi(p)\right|
      &\le C\left(e_N\log(1/e_N)+\sum_{l\ge0}e_{2^lN}\right).
 \end{aligned}                                                       \tag{B3}
$$
Esta convergencia es uniforme. En particular $0<d^2\le\chi(p)\le C^2$. Si la hipótesis fuese sólo (B1) y el ensayo con $m=N$ a premio arbitrario, se obtendría aún (B3).

Para $p,q\in K'$ el acoplamiento ordenado de 007 §2 da $\mathbb E|Z_p(m)-Z_q(m)|\le2m|p-q|$. Se cobra una vez el cambio real del gradiente y otra el centro. Luego
$$
   |\gamma_m(p)-\gamma_m(q)|\le C(e_m+\sqrt m\,|p-q|).              \tag{B4}
$$
Por (B2) y $m\asymp |p-q|^{-2/(1+2\omega)}$ en el caso de potencia, $\gamma$ y $\chi$ son Hölder de exponente $2\omega/(1+2\omega)$. Con el logaritmo se toma $m\asymp |p-q|^{-1}$ y el módulo es $C(\log(1/|p-q|))^{1-A}$ a distancias pequeñas. Para la curvatura en este último caso conservaremos la amplitud finita y así evitaremos perder un logaritmo.

## 4. Una losa en la escala adaptada

Fijamos $q$ en un compacto $K$ con margen en $K'$, $c(q)=v'(q)$ y $U(q,H)=c(q+H)-c(q-H)$. Para $n$ entero grande tomamos
$$
     B=\sqrt n,\quad H=1/B,\quad u=U(q,H),\quad
     T=n/u,\quad m=\lfloor Tc(q)\rceil,\quad y_i=i/n.
$$
Así $B=\sigma_T(q)$ y $n=w_T(q)$ en (620). En la losa ordinaria de duración $T$ ponemos
$$
 \begin{aligned}
    A_i&=\frac{H_{0,T}(i,m)+q(m-i)-T v(q)}B,\\
    Q(z)&=\frac{v(q+Hz)-v(q)-Hzc(q)}{H u},\\
    X(z)&=\max_i\{A_i+Z_{q+Hz}(i)/B-z y_i\}.
 \end{aligned}
$$
El núcleo de ruta conserva valor $-\infty$ cuando falta acceso. Sólo hay finitos orígenes con acceso casi seguramente. Al precio $p=q+Hz$, la media de la altura en $m$ desde equilibrio anclado en cero es $Tv(p)-pm$ por (37) y estacionariedad. Por consiguiente
$$
                    Q(z)=\mathbb E X(z)+z(m-Tc(q))/n .               \tag{B5}
$$
La identidad usa la ley ordinaria de entrada a cada precio y una única marca de tiempo terminal. No requiere comparar dos elecciones de origen.

Para $|z|\le1$ y $d\le\gamma\le C$ sea
$$
       M_\infty(z)=\max_i(A_i+\gamma\mathcal B(y_i)-z y_i),\qquad
       f(z)=\mathbb E M_\infty(z),
$$
donde el browniano es independiente de los relojes. $M_R(z)$ denota el máximo restringido a $|y_i|\le R$ con un piso constante $-R$ incluido en el máximo. De modo análogo se define $X_R(z)$. Para $R\ge1$, $l,a\ge1$ fijos, afirmo que
$$
 \begin{aligned}
     \|X(z)\|_l+\|M_\infty(z)\|_l&\le C_l,\\
     \|X(z)-X_R(z)\|_l+\|M_\infty(z)-M_R(z)\|_l
                &\le C_{l,a} R^{-a}.
 \end{aligned}                                                       \tag{B6}
$$
Además los módulos de las posiciones $y_i$ de los ganadores en los dos máximos completos, incluso tomando el mayor en caso de empate, tienen momentos de todo orden uniformes.

En efecto, escribir $W_T(p;m)=\max_i(H_{0,T}(i,m)+p(m-i))$. Para todo $s$ fijo, (609) con paso $H$ a precio $q+sH$ da
$$
 D_s=\frac{W_T(q+sH;m)-Tv(q+sH)}B,\qquad
 \|D_s\|_l\le C_l(1+U(q+sH,H)/u).
$$
Se tiene $TH=\sqrt n/u\ge4$ para $n$ grande. La razón de masas es acotada a $s$ fijo por (619). Por la identidad de la recta
$$
       \max_i(A_i-s y_i)=D_s+Q(s)+s(Tc(q)-m)/n .                  \tag{B7}
$$
Como $0\le Q(s)\le |s|\,U(q,|s|H)/u$, los lados derechos para $s=\pm4$ tienen todas sus normas acotadas. En particular $A_i\le D-4|y_i|$ simultáneamente, con $D\ge0$ de momentos uniformes.

Para cualquiera de los dos perfiles $P_i=Z_{q+Hz}(i)/B$ o $P_i=\gamma\mathcal B(y_i)$, la variable $E=\sup_i(|P_i|-|y_i|)^+$ también tiene momentos de todo orden. En radio uno se usa (607) o el máximo browniano. En $2^j\le |y_i|\le 2^{j+1}$, el momento de orden $l$ del exceso se acota por $C_{b,l}(2^{j/2})^b/(2^j)^{b-l}$ eligiendo $b>2l$, y se suma. Las ofertas a $|z|\le1$ están dominadas por $D+E-2|y_i|$. Como piso se toma un ganador $I$ de la recta a $q$, con $A_I=D_0$ y $4|y_I|\le D-D_0$. Así $D_0-E-2|y_I|$ es una cota inferior para ambos máximos con el $E$ respectivo. Esto da el primer renglón y la localización. Fuera del fallo de localización y del evento de máximo completo menor que $-R$ el recorte es exacto. En los fallos el error es a lo sumo el módulo del máximo completo más $R$. La segunda cota sigue por Hölder y Markov con órdenes fijos suficientemente altos. Esta prueba no usa (M).

## 5. Un mismo browniano para todos los precios de la losa

Bajo (M), habrá un factor $\gamma\in[d,C]$, independiente de $z$ y admisible en (B6), para el que
$$
       \sup_{|z|\le1}|Q(z)-f(z)|\le
       \begin{cases}
           C n^{-\rho} & \text{para algún }\rho>0\text{ en potencia},\\
           C_a(\log n)^{-a} & \text{para cada }1<a<A\text{ en logaritmo}.
       \end{cases}                                                 \tag{B8}
$$
El factor puede depender de $n,q$. En el caso logarítmico se fija $a$ antes de la elección.

Sea $R\ge1$ entero y $N=2nR$. En $[-nR,nR]$ tomamos los múltiplos de $b=\lceil N^{1-\beta/2}\rceil$ que pertenecen al intervalo, incluido cero. En cada fila $i$ movemos únicamente el perfil a la fila múltiplo de $b$ redondeada hacia cero. Cada grupo conserva la mayor constante $A_i-z y_i$ de sus filas viables, omitiendo los vacíos. El piso se incluye en el grupo de cero. La lista tiene a lo sumo $N/b+1\le N^\beta$ puntos para $N$ grande y satisface la separación pedida. Por (607) en orden cuatro y por el máximo browniano, el coste esperado del movimiento, en cualquiera de los dos perfiles, es
$$
               \le C\sqrt{b/n}\,(1+N/b)^{1/4}
                     \le C \sqrt R\,N^{-\beta/8}.
$$
En efecto se suma el cuarto momento de cada oscilación y se toma la raíz cuarta. El origen de cada grupo es determinista. En el que contiene cero se usan ambos lados. Condicionar en las ofertas de la losa permite aplicar (M) a esa lista. El coste en las unidades de (B5) es $\le C\sqrt R\,e_N$, con el factor browniano $\gamma_N(p)$ a $p=q+Hz$. Revertimos el movimiento y cambiamos el factor a $\gamma=\gamma_N(q)$ pagando $\le C\sqrt R\,|\gamma_N(p)-\gamma_N(q)|$.

En el caso de potencia se usa (B2) y el módulo tras (B4) para acotar el cambio de amplitud por $C n^{-\omega/(1+2\omega)}$. Elegimos
$$
        \rho=\tfrac12\min(\beta/8,\omega/(1+2\omega)),
               \qquad R=\lceil n^\rho\rceil .
$$
En el caso logarítmico se toma $R=\lceil(\log n)^\theta\rceil$ con $0<\theta<A-a$. Comparamos directamente las amplitudes de los tamaños $N$ y $m_*=\lfloor n(\log n)^{-2A}\rfloor$ a cada precio usando (B1) a lo largo de $O(\log\log n)$ duplicaciones. Los logaritmos de todos los tamaños intermedios son comparables a $\log n$. En $m_*$ se aplica (B4). El cambio de amplitud queda acotado por $C(\log n)^{-A}(1+\log\log n)$. El coste adicional de $\sqrt R$ deja aún el exponente $a$. En ambos casos se absorben el error $1/n$ del redondeo y los dos recortes de (B6) tomando allí un orden suficientemente alto. Esto prueba (B8). En especial, una suma completa hasta infinito de los errores de amplitud en este paso habría impuesto una condición innecesaria sobre $A$.

## 6. Derivadas del promedio con entrada browniana

Afirmo, sin usar (M), que para todo entero $j\ge1$ fijo, $n$ grande y $d\le\gamma\le C$, uniformemente en $K$,
$$
       \sup_{|z|<1}|f^{(j)}(z)|\le C_j,\qquad
                      f''(0)\ge c_*>0 .                            \tag{B9}
$$

Para $f_R(z)=\mathbb E M_R(z)$ y $W_R=-(\mathcal B(R)-\mathcal B(-R))/\gamma$ vale
$$
 f_R(z+t)=\mathbb E\left[M_R(z)
              \exp\!\left(tW_R-\frac{Rt^2}{\gamma^2}\right)\right].
$$
En efecto $\operatorname{Var}W_R=2R/\gamma^2$ y $\operatorname{Cov}(\gamma\mathcal B(y),W_R)=-y$ para $|y|\le R$. Se desplaza esa sola coordenada normal ortogonalmente al resto del proceso. El piso no se mueve. La independencia con la losa permite condicionar en ella. El multiplicador derivado $j$ veces en cero tiene norma segunda $\le C_j R^{j/2}$ por cambio de escala de la normal. Se justifica la derivación por integrabilidad de cada polinomio con un momento exponencial lineal y (B6). A los dos radios $R,2R$ se puede aplicar la misma fórmula con $W_{2R}$. Así
$$
       \sup_{|z|\le1}|f_{2R}^{(j)}(z)-f_R^{(j)}(z)|
                  \le C_{j,b} R^{j/2-b}
$$
para cualquier $b\ge1$, por (B6). Sumando sobre duplicaciones desde $R=2$ se obtiene la primera parte de (B9).

### 6.1. Dos ofertas útiles sin imponer extremos a una semilla

Hay $C_0,R_0$ fijos tales que con probabilidad al menos $3/4$ sobre la losa se tienen simultáneamente
$$
        \sup_i A_i\le C_0,\qquad
        A_{i_\pm}\ge-C_0,\qquad 2\le\pm y_{i_\pm}\le R_0           \tag{B10}
$$
para dos sitios. En efecto, fijemos $\lambda\ge2$ grande y pongamos $V=U(q,\lambda H)/u$. Por (619) $V\ge c\lambda^\alpha$ cuando $n$ es suficientemente grande según $\lambda$. Para $s=\pm\lambda$,
$$
          Q(s)\ge c\lambda V,\qquad
          \|D_s\|_1\le C V .
$$
La segunda cota usa $U(q+sH,H)\le U(q,2\lambda H)\le C U(q,\lambda H)$ y (609). Las constantes son independientes de $\lambda$. Por Markov, (B7) y el techo $A_i\le D-4|y_i|$ de §4, con probabilidad al menos $3/4$ los dos máximos a precios $s$ son $\ge c\lambda V/2$ y $D\le C'$ fijo. Primero se escoge $C'$ y luego $\lambda$ grande para que ese piso sea mayor que $C'+2\lambda$. Todo ganador de $s=+\lambda$ está por ello en $y_i<-2$ y uno de $s=-\lambda$ en $y_i>2$. Para $\lambda$ ya fija, los dos ganadores tienen posición de módulo acotado con fallo tan pequeño como se quiera. En detalle se puede partir con probabilidad $>7/8$ en los requisitos anteriores, aumentar $n$ y usar (B7) para $s=\pm(\lambda+1)$. Los cuatro máximos tienen primera norma acotada según $\lambda$. En un ganador del precio $\lambda$ o $-\lambda$ de la orientación indicada, el máximo de la inclinación adicional es al menos el valor ganado más $|y_i|$. Esto acota las posiciones con fallo $<1/8$ y da también un piso para $A_i$. Así se obtiene (B10), con todas las constantes fijadas antes de aumentar $n$. El techo de (B7) para inclinación adicional es necesario porque $\lambda$ puede superar cuatro.

### 6.2. El signo de la covarianza

Sea $Y_R$ la posición $y_i$ ganadora en $M_R(0)$, con posición cero para el piso y desempate por la mayor posición. A argumento fijo dos posiciones distintas no empatan casi seguramente por las diferencias normales condicionales en la losa. La derivada en $z$ de $f_R$ es la media del opuesto de la posición ganadora por convergencia dominada a radio fijo. Aplicando el desplazamiento normal a la posición,
$$
                         f_R''(0)=\mathbb E[(-Y_R)W_R].
$$
En los dos conjuntos $I=[-1,1]$ y $I=[-R,R]\setminus[-1,1]$, formamos $G_I$ como la suma de los incrementos de $\mathcal B$ orientados de izquierda a derecha en los intervalos de $I$, dividida por $-\sqrt{|I|}$. Son normales estándar independientes y $W_R=\sum_I \sqrt{|I|}G_I/\gamma$. El coeficiente de $G_I$ en la oferta de posición $y$ es
$$
                -\frac{\gamma}{\sqrt{|I|}}\int_0^y\mathbf1_I(t)\,dt .
$$
Es no creciente en $y$. Fijados la losa y los datos ortogonales a $G_I$, la posición ganadora es no creciente en $G_I$ por las dos desigualdades de optimalidad. En caso de igualdad de coeficientes se usa el desempate común.

Con $G_I'$ copia independiente y $Y_R'$ su ganador con el resto inmóvil, la contribución antes del factor $\sqrt{|I|}/\gamma$ resulta
$$
   \mathbb E[(-Y_R)G_I]
          =\tfrac12\mathbb E[(Y_R'-Y_R)(G_I-G_I')]\ge0.
$$
Para el intervalo central el coeficiente es $-\gamma\max(-1,\min(1,y))/\sqrt2$. Retiremos el término proporcional a $G_I$. Con probabilidad al menos $1/2$ respecto de los datos restantes, para todo $R\ge R_0$ las ofertas restantes tienen techo fijo y hay dos ofertas a $y\le-2,y\ge2$ de valor al menos el opuesto de una constante fija. Para verlo usar (B10) y el techo lineal de §4, aumentando las constantes para acotar $D$. El máximo de $\gamma|\mathcal B(y)|$ sobre $[-R_0,R_0]$, el supremo de $\gamma|\mathcal B(y)|-|y|$ en toda la recta y $|G_I|$ tienen primeras normas uniformes. La pérdida por retirar la coordenada es $\le C|G_I|$ simultáneamente. Estas estimaciones prueban la probabilidad de la propiedad de las ofertas restantes, la cual es medible respecto de las coordenadas ortogonales y la losa. No se condiciona $G_I$ en los controles usados para probarla.

Por ello para $G_I\ge M$ el ganador está a la izquierda de $-1/2$ y para $G_I'\le-M$ a la derecha de $1/2$, tomando $M$ fijo grande por $d>0$. La probabilidad conjunta de las dos condiciones normales es fija positiva, independiente de la propiedad anterior. Da una contribución inferior uniforme positiva. El otro término no puede cancelarla. Pasar a radios diádicos crecientes por las cotas de derivadas da (B9).

## 7. Comparación de radios y curvatura clásica

### 7.1. Error de potencia

Definimos las segundas diferencias de $v$ mediante
$$
         D_h^{\rm sim}(q)=\frac{v(q+h)+v(q-h)-2v(q)}{h^2}.
$$
En esta sección el superíndice distingue esa cantidad del error aleatorio $D_s$ de (B7). Fijamos $h>0$ pequeño y elegimos $n=\lfloor h^{-2(1-b)}\rfloor$, $H=1/\sqrt n$, $r=h/H\asymp h^b$, con $b=\rho/(2+\rho)$ en (B8). Para $1/2\le l\le1$, por (B8), el desarrollo simétrico hasta cuarto orden de (B9) y el mismo $f$ para todo el intervalo,
$$
 \begin{aligned}
 \frac{H}{u} D_{lh}^{\rm sim}(q)
      &=\frac{Q(lr)+Q(-lr)-2Q(0)}{(lr)^2}\\
      &=f''(0)+O(r^2+n^{-\rho}/r^2)
        =f''(0)+O(h^{2b}).
 \end{aligned}                                                       \tag{B11}
$$
Aquí $2(1-b)\rho=4b$. La cota inferior en (B9) da
$$
      \sup_{1/2\le l\le1}
       |\log D_{lh}^{\rm sim}(q)-\log D_h^{\rm sim}(q)|
                                           \le C h^{2b}.
$$
La continuidad y positividad en un rango compacto de radios pequeños fijos son uniformes por convexidad estricta. Sumar sobre divisiones por dos y un último paso intermedio muestra que esas segundas diferencias son uniformemente acotadas, separadas de cero y convergen con error $C h^{2b}$ a una función continua $a(q)>0$.

### 7.2. Error logarítmico con exponente mayor que uno

Para no perder una potencia completa del logaritmo en (B11), fijamos $1<a<A$, $0<b<(a-1)/2$ y un entero $k$ tan grande que $2kb\ge a-2b$. Sean $\theta_1,\ldots,\theta_k$ los coeficientes de interpolación en cero con nodos $1^2,\ldots,k^2$. Así $\sum_j\theta_j=1$ y $\sum_j\theta_j j^{2i}=0$ para $1\le i\le k-1$. Ponemos
$$
       L_h(q)=\sum_{j=1}^k \theta_j D_{jh}^{\rm sim}(q),\qquad
       n=\lfloor h^{-2}(\log(1/h))^{-2b}\rfloor,\qquad
       r=h\sqrt n .
$$
Para $h$ suficientemente pequeño $kr<1$. Desarrollamos $f$ en cero con error de orden $2k+2$ mediante (B9). Las identidades de los coeficientes cancelan todos los términos pares desde el cuarto hasta el orden $2k$. Uniformemente en $1/2\le l\le1$ resulta
$$
 \begin{aligned}
           \frac{H}{u}L_{lh}(q)
             &=f''(0)+O_k(r^{2k}+(\log n)^{-a}/r^2)\\
             &=f''(0)+O_k((\log(1/h))^{-a+2b}).
 \end{aligned}                                                       \tag{B12}
$$
Los $\theta_j$ pueden tener distintos signos. La positividad de $L_h$ a radios pequeños se deduce de (B9) y (B12), antes de tomar logaritmos. En un intervalo compacto de radios iniciales suficientemente pequeños la separación de cero y la cota superior también son uniformes por continuidad y (619). Comparar los logaritmos y sumar como antes da la convergencia uniforme a una función positiva continua $a(q)$ con error
$$
                       O((\log(1/h))^{-(a-2b-1)}).
$$
En este renglón $a$ en el exponente es el parámetro de (B8). Por elección de $a,b,k$ el exponente final puede ser cualquiera estrictamente entre cero y $A-1$.

### 7.3. Identificación, módulo y escalas

En ambos casos la aproximación es de la forma $a_h(q)=\sum_{j=1}^k\theta_j D_{jh}^{\rm sim}(q)$ con suma de coeficientes uno. En el caso de potencia $k=1$. Transferir las segundas diferencias a una prueba suave compactamente soportada identifica $a(q)=v''(q)$ en distribuciones y por integración dos veces en el sentido clásico. La convergencia es localmente uniforme y
$$
            0<c_K\le v''(q)\le C_K,\qquad
                     g''(c(q))=-1/v''(q).                           \tag{B13}
$$
En la segunda identidad se usa que $c(q)=v'(q)$ es invertible en el interior, su inversa es $R=-g'$ y $c'(q)>0$.

El error uniforme al aproximar $a$ da el mismo orden como módulo de continuidad. En efecto cada $D_{jh}^{\rm sim}$ es la convolución de $a$ con el núcleo triangular de radio $jh$ y masa uno. Su derivada se acota por $2\operatorname{osc}(a)/(jh)$ usando la oscilación en el soporte, ya que la derivada del núcleo integra cero. Para un intervalo $I$ de longitud $s$ tomamos $h=Ms$ con $M\ge2$ fijo y lo ampliamos concéntricamente a $I'$ de longitud $(1+2kM)s$. Entonces
$$
      \operatorname{osc}_I a\le 2C\varepsilon(Ms)
                        +C_k M^{-1}\operatorname{osc}_{I'}a ,
$$
donde $\varepsilon(h)=h^{2b}$ en §7.1 o $(\log(1/h))^{-a+2b+1}$ en §7.2. Para potencia $2b<1$ con la elección de $\rho$ de §5. Escogemos $M$ tan grande que $(C_k/M)(1+2kM)^{2b}<1/2$ en ese caso, y $C_k/M<1/2$ en el logarítmico. Iterar hasta la primera longitud superior a un radio fijo pequeño cubierto por el margen del compacto da $O(\varepsilon(s))$. En el caso logarítmico basta parar cuando la longitud supera $\sqrt s$, por el factor geométrico acumulado. Así $v''$ es Hölder de exponente $2b$ en §7.1 y tiene módulo $O((\log(1/s))^{-d'})$ para todo $0<d'<A-1$ en §7.2. La inversa $R$ es localmente Lipschitz por (B13), de modo que $g''$ conserva estos módulos. También las diferencias simétricas originales tienen el error correspondiente, por promedio triangular.

Por tanto $U(q,H)=2H v''(q)(1+O_K(\varepsilon(H)))$. La escala de 088 §6 satisface
$$
      \sigma_T(q)=(2v''(q)T)^{1/3}
           (1+O_K(\varepsilon(T^{-1/3}))),\qquad w_T(q)=\sigma_T(q)^2 .
$$
Primero se deduce $\sigma_T(q)\asymp T^{1/3}$ por (B13) y luego se sustituye en el error. Así (609) da el techo de varianza $C_K T^{2/3}$ para rectas y tránsito estacionario sobre su característica. Todo piso ya disponible de orden $\sigma_T(q)^2$ pasa al de orden $T^{2/3}$. No se prueba en esta nota un piso temporal nuevo. Las escalas de (620) son las obtenidas por masa en una ventana simétrica de precios. Si se usan las unidades de normalización KPZ $\sigma_{\rm KPZ}=(v''\chi^2/2)^{1/3}$ y $\tau_{\rm KPZ}=2\sigma_{\rm KPZ}^2/\chi$, entonces se tiene $\sigma_{\rm KPZ}^2=\chi\,\tau_{\rm KPZ}/2$ y $\tau_{\rm KPZ}^2=2\sigma_{\rm KPZ}v''$. Estas dos relaciones fijan la amplitud espacial $\sqrt2$ y la pérdida parabólica unitaria. No implican por sí solas una identificación del paisaje.

## 8. Versión para rectas de edad finita y tiempo adaptado

La aproximación (M) puede estudiarse primero en las rectas exactas de edad grande y finita. De (604) se obtiene de inmediato un coste $C\sqrt N T^{-1/5}$ en la norma uniforme del perfil espacial anclado a edad $T$ en $[0,N]$, dividido por $\sqrt N$, al acoplarlo con el equilibrio. Basta sumar las primeras normas de las diferencias de gradientes en la losa común. Por ello sirve cualquier $T\ge N^{5/2+\varepsilon}$ con $\varepsilon>0$ fijo. Con (609) y (619) hay un umbral más cercano a la escala de interés y una comparación simultánea de todos los gradientes de la ventana.

Sea
$$
     t_N(q)=\frac{N}{U(q,N^{-1/2})},\qquad
      P_T^q(i)=h_i^q(T)-h_0^q(T)+qi
$$
desde la recta de pendiente $q$. Para cada $\varepsilon>0$ fijo, $N$ grande y $T\ge N^\varepsilon t_N(q)$, en un acoplamiento con un perfil $Z_q$ de equilibrio se tiene
$$
      \frac1{\sqrt N}\mathbb E\max_{0\le i\le N}
                  |P_T^q(i)-Z_q(i)|\le C_\varepsilon N^{-a},
      \qquad 0<a<\varepsilon/(2+\kappa),                           \tag{B14}
$$
con constante que puede depender de $a$. Aquí $\kappa$ es el exponente de (619) en un compacto ampliado. Se usa $Z_q$ en ley a tiempo terminal, anclado en el sitio cero.

Para demostrarlo tomamos $d=N^{-1/2-a}$ y los precios $p=q,q\pm d$. Por (619), para estos tres precios $U(p,d)\asymp U(q,d)$. Para la cota inferior se usa $U(q,d)\le U(p,2d)\le C U(p,d)$. Por tanto
$$
      T d^2 U(p,d)\gtrsim N^{\varepsilon-a(2+\kappa)}=N^\zeta ,
                         \qquad \zeta>0 .
$$
Si $H_p$ es la raíz de $T H_p^2 U(p,H_p)=1$, de (619) se obtiene
$$
       d/H_p\gtrsim N^{\zeta/(2+\kappa)},\qquad
       w_T(p)=T U(p,H_p)\le C N^{-\alpha\zeta/(2+\kappa)}
                                        T U(q,d).
$$
Además $TU(q,d)\gtrsim N^\zeta d^{-2}\gg N$ y
$T|c(q\pm d)-c(q)|\asymp T U(q,d)$.

En la losa común se evoluciona la recta y tres entradas de equilibrio a esos precios, acopladas por orden e independientes de los relojes futuros. El orden simultáneo se obtiene por 007 §2 pegando los dos acoplamientos sobre el precio central y luego por orden de los gradientes. Por (609) en la escala de cada precio, para los dos destinos $0,N$ todos los orígenes óptimos quedan a distancia $<c_1 T U(q,d)$ de su sitio característico de partida, con fallo $O_b(N^{-b})$ para todo $b$ fijo y $c_1$ pequeño fijo. Se usa la segunda línea para los óptimos, con el primer renglón de momentos y eligiendo el orden suficientemente grande. Basta hacerlo para la recta $q$ y los dos equilibrios exteriores.

Los menores orígenes de cada entrada son no decrecientes en el destino por cruce y canje de sufijos. Por lo tanto en éxito los de $q+d$ están a la izquierda de todos los de la recta, y los de $q-d$ a la derecha, simultáneamente para los destinos de $[0,N]$. Para $i<i+1$ se cruzan una ruta de $q+d$ hacia $i+1$ y la de la recta a $i$. El canje da
$$
     h_i^{q+d}(T)+h_{i+1}^{\rm recta}(T)
       \ge h_{i+1}^{q+d}(T)+h_i^{\rm recta}(T).
$$
La otra comparación es análoga con la recta hacia $i+1$ y el equilibrio $q-d$ hacia $i$. Los gradientes de la recta y del equilibrio central están así entre los mismos dos gradientes de los equilibrios exteriores. El coste del éxito en el máximo de diferencias de los perfiles anclados es a lo sumo la suma de esas $N$ diferencias exteriores no negativas. Su esperanza sin restricción al éxito es $2Nd$. En el fallo basta Cauchy–Schwarz y (559) para el máximo de cada perfil centrado a $q$. Dividir por $\sqrt N$ prueba (B14).

Así, si en (M) se obtiene la misma comparación para $P^p_T$ a una edad determinista $T=T(p,N)\ge N^\varepsilon t_N(p)$, basta reducir el exponente de potencia a $\min(\omega,a)$ para toda la nota. En el caso logarítmico se conserva el exponente de partida. También sirve una mezcla de esas edades elegida independientemente de los relojes y la entrada, pues el coste es uniforme en el soporte. La alternativa con $T\ge N^{5/2+\varepsilon}$ de (604) se conserva si da una edad menor.

### 8.1. Tasa en función de la separación de escalas

Para hacer explícito cuánto cuesta una bola de precios, el mismo argumento da en realidad, para $T=L t_N(q)$ y $L\ge1$,
$$
      \inf_{\rm acopl.}\mathbb E
      \max_{0\le i\le N}|P_T^q(i)-Z_q(i)|/\sqrt N
             \le C_\tau L^{-\tau},
         \qquad 0<\tau<1/(2+\kappa).                               \tag{B15}
$$
Se usa ahora $d=N^{-1/2}L^{-\tau}$ y $L^{1-\tau(2+\kappa)}$ en lugar de $N^\zeta$. La suma de los fallos es $O_b(L^{-b})$ para cada $b$ porque (609) es uniforme a todos los horizontes. Para $1\le L\le C_0$ se aumenta la constante mediante (559). Esta variante admite edades separadas por un factor logarítmico grande si ése es el coste pedido en (M). No se ha cambiado un tiempo de prueba determinista por un tiempo seleccionado mediante los relojes.

## 9. Dos consecuencias sin hipótesis browniana

Se puede escribir el coste de §8 directamente en función del radio de localización de (620). Para $1\le N\le w_T(q)$, $0<\eta<1/2$ fijo, hay un acoplamiento como el de (B14) con
$$
      \frac1{\sqrt N}\mathbb E\max_{0\le i\le N}
                  |P_T^q(i)-Z_q(i)|
                 \le C_\eta (N/w_T(q))^{1/2-\eta}.                 \tag{B16}
$$
La cota es independiente de (M). Basta repetir el cruce con paso de precio $d=b h_T(q)$ y $b=b_0(w_T(q)/N)^\eta$ con $b_0$ fijo grande. El paso sigue tendiendo a cero uniformemente para $T$ grande. En (609) en los tres precios $p=q,q\pm d$ se usa ahora el **mismo** paso $h=h_T(q)$. Por (619),
$$
 \begin{aligned}
     U(q,d)&\ge c b^\alpha U(q,h),\\
     U(p,h)&\le C b^{-\alpha}U(q,d),\\
     B(p,h,T)/h&=w_T(q)+T U(p,h)
                      \le C b^{-\alpha}T U(q,d).
 \end{aligned}
$$
Por tanto los fallos de cruce en §8 cuestan $C_l b^{-l}$ para todo $l$ fijo usando órdenes altos en (609). Esta observación también aparece para rectas móviles en 089_fijacion.md, borrador del 15 de diciembre, §2 (626). De nuevo el coste en éxito es $2Nd$ y en fallo se aplica (559). Escogiendo $l$ grande resulta (B16). En particular el coste de una sola diferencia de gradientes en la losa común es $O_\eta(\sigma_T(q)^{-1+2\eta})$, con las entradas del acoplamiento de §8. El orden respecto de las otras dos pendientes no impone ninguna condición adicional sobre la pareja de la recta y el equilibrio central en la losa.

### 9.1. Independencia aproximada de ventanas separadas

Fijemos $k$ intervalos espaciales de longitud entera $N\ge1$ separados por huecos de longitud $\ge D\ge N$, a la misma edad y precio $q$. En cada uno tomamos el perfil de equilibrio centrado y anclado en su extremo izquierdo, dividido por $\sqrt N$. Sea $\mathbf Z$ el vector de estos perfiles y $\mathbf Z^{\rm ind}$ el de $k$ copias independientes de su ley marginal. Para todo test $\Psi$ que cambia a lo sumo en la suma de las distancias uniformes de cada ventana se tiene
$$
       \left|\mathbb E\Psi(\mathbf Z)
                    -\mathbb E\Psi(\mathbf Z^{\rm ind})\right|
                  \le C_\eta k (N/D)^{1/2-\eta} .                  \tag{B17}
$$
En efecto, con $0<\epsilon<1$ pequeño, elegimos $T$ de modo que $w_T(q)=D(N/D)^\epsilon$. Esto se puede hacer explícitamente como en §4 para un radio real. Basta considerar $D/N$ grande, pues de otro modo sirve el momento de cada máximo de (607). Reemplazar la entrada estacionaria por una recta con los mismos relojes cuesta en cada ventana $C_{\eta'}(N/D)^{(1-\epsilon)(1/2-\eta')}$ por (B16), usando invariancia espacial. Se escogen $\epsilon,\eta'>0$ de modo que el exponente sea mayor que $1/2-\eta$.

Para $I$ una de las ventanas, a tiempo $0\le s\le T$ consideramos el intervalo $I-(T-s)c(q)$ ampliado en $D/4$ por lado. Las regiones de relojes son disjuntas. Se mantiene la losa en cada región y se completa su exterior con relojes auxiliares independientes para cada una. Las losas completadas son ordinarias y mutuamente independientes.

Por (609) con paso $h_T(q)$ para los dos extremos de cada $I$, tanto en la losa original como en la completada correspondiente, todos los óptimos desde la recta quedan en el tubo de la ventana con probabilidad de fallo $\le C_l(D/N)^{-l}$ para cada $l$ fijo. Basta usar radio $D/8$ en torno a cada característica extrema y $D/w_T=(D/N)^\epsilon$. Hay entonces en cada losa al menos un óptimo confinado para **cada** sitio intermedio. Para comprobarlo, ordenar dos trayectorias desde la recta hacia las dos puntas tomando mínimo y máximo espaciales en cada encuentro. Los saltos unitarios a una sola columna y el canje de continuaciones preservan la suma de premios, incluidos los valores de partida de la misma recta, y por lo tanto la optimalidad. Ordenar un óptimo intermedio primero por encima de la trayectoria inferior y luego por debajo de la superior conserva su destino, su optimalidad y lo confina entre ambas. Que las otras dos trayectorias se modifiquen en el ordenamiento con la intermedia no importa para la elección de ésta. No se requiere una unión sobre $N$ sitios.

Las alturas sobre toda la ventana son por ello iguales en ambas losas en el éxito, pues cada una realiza sus máximos con los mismos relojes restringidos. El fallo se paga por Cauchy–Schwarz y (559), de modo que el coste esperado tras normalizar es menor que toda potencia fija de $N/D$. Aplicar de nuevo (B16) a las losas independientes, esta vez con entradas estacionarias independientes entre sí, prueba (B17).

### 9.2. Qué sigue abierto

La estimación (B17) separa ventanas pequeñas a gran distancia relativa. Para aproximar un incremento macroscópico por la suma de ventanas independientes haría falta en cambio controlar lo perdido en los huecos. Con $D\gg N$ los huecos dominan la longitud y no se pueden descartar mediante (559). La primera estimación faltante para (B3) es una comparación de las medias positivas entre escalas próximas con error sumable, más la ley a dos puntos con premios, o un método distinto de comparar los segundos momentos. Para la curvatura (B8) es suficiente aun sin (M). Aquí se ha obtenido (B8) bajo (M) y se ha verificado la positividad (B9) independientemente de ambos controles. El paso de (B17) a (M) permanece abierto.

## 10. Basta la respuesta del segundo momento sin peso en el precio

**Reducción adicional.** A diferencia del criterio con todas las pruebas de precio en [el archivo de FPP del 13 de diciembre, líneas 2704–2729 y 2792–2847](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T145302Z/planar.tex), aquí podemos pedir sólo independencia aproximada de la respuesta integrada contra la constante uno respecto de los premios dentro de cada grupo. Lo que sigue usa (B17). La hipótesis que se va a formular también está abierta.

Sea $F_A=\max_{i\in I}(Z_p(i)+a_i)$, $F_B=\max_{j\in J}(Z_p(j)+b_j)$ con $I,J$ intervalos o subconjuntos finitos disjuntos y ordenados, y $F_B^{[d]}=\max_{j\in J}(Z_p(j+d)+b_j)$. Los premios aquí están en unidades de altura originales. Para un entero $d\ge1$ pongamos
$$
       R_d(A,B)=\frac{\mathbb E(F_A-F_B^{[d]})^2
                       -\mathbb E(F_A-F_B)^2}{2d}.
$$
La diferencia de las dos medias dentro de los cuadrados es cero, pues la traslación del grupo completo altera su altura esperada sólo por una variable centrada. Para cualquier $A',B'$ en los mismos respectivos intervalos, también con sus propios premios, al expandir los cuadrados,
$$
 \begin{aligned}
 &R_d(A,B)-R_d(A',B)-R_d(A,B')+R_d(A',B')\\
 &\quad=-\frac1d\left(
   \operatorname{Cov}(F_A-F_{A'},F_B^{[d]}-F_{B'}^{[d]})
                -\operatorname{Cov}(F_A-F_{A'},F_B-F_{B'})\right).
 \end{aligned}                                                       \tag{B18}
$$
Las dos diferencias internas sólo dependen de incrementos de sus respectivos intervalos. En particular entre las opciones está toda bisagra
$$
             (F_A-Z_p(i_0)-a)^+
                 =\max(F_A,Z_p(i_0)+a)-Z_p(i_0)-a
$$
para $i_0$ del mismo intervalo. Esta identidad evita pedir pruebas dependientes del desfase entre los grupos.

**Hipótesis (R).** Para cada entero $N$ grande existe $1\le d=d_N\le N$ y constantes $0<\lambda<1$, $\theta>0$ tales que el módulo del primer miembro de (B18) es $\le C N^{-\theta}$ para toda pareja de intervalos en $[0,N]$ separados por al menos $N^{1-\lambda}$. Basta pedirlo cuando cada diferencia es una bisagra como arriba, con un máximo de $\le N^\lambda$ puntos en el grupo de la izquierda y con **una sola oferta** en el de la derecha. Se permiten umbrales arbitrarios y los anclajes en el extremo derecho e izquierdo de las ventanas respectivas. Pueden incluirse las versiones reflejadas si se desea. Las constantes son uniformes en el precio $p$ y el paso puede depender de $p,N$. Una respuesta $R_d$ común a todos los premios y elecciones de listas a tolerancia $C N^{-\theta}$ implica (R), aunque no se sepa su valor ni su signo. Incluso pueden variar términos que sólo dependan del conjunto y los premios de una de las ventanas, ya que se anulan en (B18).

### 10.1. Decorrelación de dos bisagras

Sea $m$ grande la longitud macroscópica de interés. Elegimos $\epsilon>0$ tan pequeño que $(1+\epsilon)(1-\lambda)<1-2\epsilon$ y $(1+\epsilon)\theta>2\epsilon$. Tomamos $N=\lceil m^{1+\epsilon}\rceil$. Para dos intervalos de $[0,m]$ con hueco $\ge m^{1-\epsilon}$ y para las dos bisagras anteriores con la lista de la izquierda de $\le m^\lambda$ sitios, consideramos su covarianza tras dividir cada una por $\sqrt m$. Desplazar repetidamente la ventana derecha en pasos $d_N$ hasta una distancia entre $N/2$ y $N/2+d_N$ mantiene la condición de separación. En cada paso se imponen las condiciones de (R) en las ventanas **antes** de mover. No se pide que la última imagen siga en $[0,N]$. El coste total en la covarianza normalizada es
$$
                    \le C N^{1-\theta}/m\le C m^{-\epsilon}.
$$
En efecto hay a lo sumo $1+N/d_N$ pasos y el coste por paso es $C d_N N^{-\theta}/m$. En el estado final el hueco es $\ge N/3$ y (B17) controla las dependencias de las dos ventanas de largo a lo sumo $m$.

Cada bisagra normalizada, al restarle su valor al perfil nulo, es 2-Lipschitz en la ventana correspondiente con norma uniforme, y tiene cola exponencial uniforme por (559). Alargar ambas ventanas a $m$ hacia fuera es lícito por traslación. Recortando a $\pm C'\log m$, el producto tiene constante Lipschitz $O(\log m)$ y el coste de la cola es $O(m^{-2})$ con $C'$ grande. Por (B17) con $\eta=1/4$ el coste de la covarianza en el estado final queda $\le C(\log m)m^{-\epsilon/4}$. Volviendo a la posición inicial, con $\xi=\epsilon/8$,
$$
       |\operatorname{Cov}((X-a)^+,(Y-b)^+)|
                                      \le C m^{-\xi}                \tag{B19}
$$
para todo $a,b\in\mathbb R$. Aquí $X$ es la diferencia entre el máximo de la izquierda y su ancla en el extremo derecho, dividida por $\sqrt m$, y $Y$ es un solo incremento en la ventana derecha desde su extremo izquierdo, dividido por $\sqrt m$.

### 10.2. Del producto de bisagras a un máximo de dos grupos

Si $Y'$ tiene la ley de $Y$ y es independiente de $X$, entonces, para todo $c\in\mathbb R$,
$$
      |\mathbb E\max(X,Y+c)-\mathbb E\max(X,Y'+c)|
                                     \le C m^{-\xi/4}.              \tag{B20}
$$
En efecto, por la fórmula de colas para la media la diferencia de esperanzas es
$$
       -\int_{\mathbb R}
        \operatorname{Cov}(\mathbf1_{\{X>u\}},
                           \mathbf1_{\{Y>u-c\}})\,du .
$$
La integral converge absolutamente porque el módulo del integrando se puede acotar por dos veces la menor de las probabilidades de la segunda indicadora y su complemento. Para $|u-c|>C_0\log m$ la contribución es $O(m^{-2})$ por (559) a $Y$ y $C_0$ grande, con independencia de los premios de $X$. Dentro se reemplaza cada $\mathbf1_{\{x>t\}}$ por
$$
            \frac{(x-t)^+-(x-t-\delta)^+}{\delta}.
$$
El coste integrado de la sustitución es $\le4\delta$, pues a argumento fijo sólo cambia en un intervalo de longitud $\delta$ y las funciones están entre cero y uno. La covarianza de las sustitutas es $\le4C m^{-\xi}/\delta^2$ por (B19). Tomando $\delta=m^{-\xi/3}$ resulta (B20), incluso con átomos en las ofertas.

### 10.3. Sustituir bloques enteros, desde la derecha

Para $0<\nu<\min(\lambda,\xi/8)$ fijo, ponemos $K=\lfloor m^\nu\rfloor$, $l=\lfloor m/K\rfloor$, $g=\lceil m^{1-\epsilon}\rceil$. Para $m$ grande, $g<l/2$. Queremos comparar las esperanzas de máximos del perfil $Z_p/\sqrt m$ en $[0,m]$ y del perfil browniano en sus unidades. Tomamos **cualquier** lista finita con premios deterministas, agrupamos en los nodos $s_j=jl$, $0\le j\le K$, moviendo cada evaluación a su nodo inferior y conservando el mayor premio del grupo. La cola posterior al último nodo mide $<K<l$. Por (607) en orden cuatro la oscilación máxima normalizada que se paga en media es $\le C K^{1/4}\sqrt{l/m}\le C K^{-1/4}$. El mismo argumento vale para el browniano de amplitud acotada. Se permiten nodos vacíos.

Se reemplazan los incrementos entre nodos por copias **independientes** de $Y=Z_p(l-g)/\sqrt m$. Se empieza por el último y se procede hacia la izquierda. En el paso $j$ todos los incrementos posteriores a $s_j$ ya se han reemplazado, independientemente de la parte inicial del perfil y entre sí. Condicionalmente en esas copias, las ofertas a la derecha, desde $j$ inclusive, se reúnen en una sola igual a $Z_p(s_j)/\sqrt m+c$ con $c$ conocido. Las ofertas a izquierda, hasta $j-1$, forman un máximo $F$ en unidades normalizadas. Se omite la comparación si uno de los dos grupos está vacío, pues en tal caso el incremento del paso falta o es un sumando común centrado.

Restamos a todas las ofertas $Z_p(s_{j-1})/\sqrt m$. En la oferta derecha reemplazamos esa resta por $Z_p(s_{j-1}+g)/\sqrt m$ pagando $\le C\sqrt{g/m}$ en media por (607). Ahora
$$
  X=F-Z_p(s_{j-1})/\sqrt m,\qquad
  Y=(Z_p(s_j)-Z_p(s_{j-1}+g))/\sqrt m
$$
tienen la forma de (B19), con el hueco requerido. Aplicamos (B20) y añadimos la variable común restada. Para $j=1$ la oferta izquierda es constante si está presente y el reemplazo por la copia independiente es exacto tras quitar el hueco. La suma de los errores de todos los pasos es
$$
                \le C K(m^{-\xi/4}+\sqrt{g/m}).
$$
Es una potencia decreciente de $m$. Aunque cada reemplazo conserva sólo la esperanza del máximo a ese coste, la ley utilizada para el paso siguiente es precisamente la de los incrementos restantes originales y las copias ya puestas independientes. De esta manera el argumento no presupone independencia de las diferentes partes del perfil original.

Reemplazamos esas $K$ copias por normales independientes de igual varianza. Para verificar la tasa, aproximamos el máximo de ofertas $u_j$ por $t^{-1}\log\sum_j e^{tu_j}$ con $t=K^{1/8}$ y suma sólo sobre nodos no vacíos. El error es $\le t^{-1}\log(K+1)$. Como función de cada incremento, este promedio tiene tercera derivada de módulo $\le t^2$ porque cada oferta tiene pendiente cero o uno. Taylor a orden dos cancela media y varianza en cada sustitución. Por (607) los momentos absolutos de orden tres de las copias y de las normales son $\le C K^{-3/2}$. El error total de la sustitución es $\le C t^2 K^{-1/2}$, otra potencia decreciente. Las sumas parciales gaussianas resultantes tienen la ley de $\gamma_m(p)\mathcal B(s_j/m)$ con
$$
                 \gamma_m(p)^2=\operatorname{Var}Z_p(l-g)/l,
$$
entre constantes positivas por (607). Al deshacer la agrupación en nodos queda (M) con error de potencia, incluso para todas las listas. En suma, **(R) implica (M)** y de ahí se siguen (B3) y (B13). La condición pendiente es el control del cambio mixto (B18), que basta estimar para una traslación admisible por escala. En el caso de una bisagra derecha se trata de dos ofertas fijas, contando su ancla.

## 11. Variante más débil. Basta un único destino derecho

Para el caso de respuesta con $d=1$ se puede pedir solamente, en las unidades originales,
$$
    \left|\operatorname{Cov}\left(
       (\max_{x\in A}\{Z_p(x)+a_x\}-Z_p(i)-a)^+,\eta_j\right)\right|
                         \le C N^{-\theta}.                         \tag{R1}
$$
Se toman $A\subset[0,i]\cap\mathbb Z$, $|A|\le N^\lambda$, $j\le N$, $j-i\ge N^{1-\lambda}$ y premios arbitrarios. Los parámetros $\theta>0$ y $0<\lambda<1$ son fijos. El precio $p$ está en el compacto ampliado de antes. Basta incluso exigir (R1) cuando el máximo comparado con el ancla está escrito con **premios enteros en las alturas originales**. En efecto, para $F=\max_{x\in A}(h_x+a'_x)$ y $a'_x$ reales, en todo perfil entero se tiene
$$
          F=\int_0^1\max_{x\in A}(h_x+\lfloor a'_x+t\rfloor)\,dt .
$$
Esto se aplica tanto a la oferta con el ancla agregada como a la del ancla sola, con la misma fase. La identidad resulta de conmutar el piso con el máximo y promediar. Las correcciones deterministas $px$ se incluyen en $a'_x$.

En términos de respuesta la identidad exacta es, para $A,A'$ dos familias a izquierda,
$$
    R_1(A,\{j-1\})-R_1(A',\{j-1\})
           =\operatorname{Cov}(F_A-F_{A'},\eta_j).                 \tag{B21}
$$
Resulta de expandir los cuadrados y de $Z_p(j)-Z_p(j-1)=p-\eta_j$. Las dos familias para (R1) son la de $A$ con el ancla adicional y la del ancla sola. Por lo tanto basta comparar la respuesta a la separación de un solo destino derecho entre una lista y una de sus ofertas. Si se usa (BR2) de revisiones/browniano.md §1, borrador del 15 de diciembre, basta el término de masa $M$ con peso uno. La corrección $p^2/2$ se cancela.

Más generalmente, para $d$ variable basta la condición sobre (B18) de §10 con **$B,B'$ dos destinos individuales** en la ventana derecha, en lugar de dos listas. En efecto, la prueba de §10.1 da ahora
$$
           |\operatorname{Cov}((X-a)^+,Y)|\le C m^{-\xi}           \tag{B22}
$$
con $X,Y$ normalizados y los parámetros de (B19). Para el paso final de decorrelación se recorta $Y$ lineal en lugar de su parte positiva y se usa (B17). La condición (R1) implica (B22) directamente. Para dos ventanas en $[0,m]$ con hueco $\ge m^{1-\epsilon}$ y $\epsilon<\lambda$, basta sumar las covarianzas sobre las aristas del incremento derecho y dividir por $m$. Este paso directo tampoco necesita que la segunda ventana termine en un sitio concreto. La hipótesis (R1) y la de (B18) con dos destinos individuales siguen abiertas. Probaré que (B22) basta para (M).

### 11.1. Mezcla de dos ventanas de tamaños arbitrariamente distintos

Sean dos intervalos, el derecho de longitud entera $l$ y el izquierdo de longitud finita arbitraria. Entre ambos hay un hueco de longitud $D\ge l$. En el izquierdo se observa una función $H$ cualquiera de los gradientes, acotada por uno. En el derecho sea $V$ un incremento de altura centrado entre dos sitios de ese intervalo, dividido por $\sqrt l$. Sin suponer (M) ni ninguna respuesta pequeña, se tiene
$$
                    |\operatorname{Cov}(H,V^2)|
                                \le C(l/D)^{1/8}.                  \tag{B23}
$$

Basta considerar $D/l$ grande. Elegimos $w_T=\sqrt{lD}$ como en (B17) y realizamos la pareja en una losa desde equilibrio a tiempo $-T$. En el intervalo derecho se compara con el incremento desde recta con esos mismos relojes. Por (B16) con $\eta=1/8$ el coste normalizado en primera norma es $\le C(l/D)^{3/16}$. Usamos para la recta el tubo hasta distancia $D/4$ alrededor del intervalo desplazado a cada edad por la característica. Resampleamos en el exterior mediante relojes frescos independientes. En ese lado sólo hay que conservar las dos lecturas que forman el incremento. Por (609) y el argumento de (B17) se conservan salvo fallo menor que toda potencia fija de $l/D$. Denotamos por $\widetilde V$ el incremento de la recta así completada. Por (559) tanto $V$ como $\widetilde V$ tienen todos sus momentos acotados uniformemente. Con Hölder e interpolación entre primera y cuarta normas,
$$
       \mathbb E|V^2-\widetilde V^2|\le
       \|V-\widetilde V\|_{4/3}\|V+\widetilde V\|_4
                              \le C(l/D)^{1/8}.
$$

Para la ventana izquierda se mantienen la entrada de equilibrio y los relojes originales **exteriores** al tubo derecho. Dentro se usan otros relojes auxiliares independientes de todo lo demás. La nueva muestra de la izquierda es independiente de $\widetilde V$. Se controla la ruta al extremo derecho del intervalo izquierdo en ambas muestras por (609), con radio $D/8$. Los óptimos a ese extremo quedan estrictamente a la izquierda del tubo derecho salvo probabilidad $\le C_b(l/D)^b$ para todo $b$ fijo. En el éxito, para cada destino más a la izquierda existe un óptimo que no sobrepasa la ruta de ese extremo. Basta tomar el mínimo de una trayectoria óptima y la de referencia mediante el canje de §9.1. Por tanto los valores de todas las lecturas izquierdas coinciden en ambas muestras en ese evento, sin unión sobre la longitud. Se reemplaza $H$ por su versión independiente de $\widetilde V$ pagando en la covarianza a lo sumo $C_b(l/D)^b$ por Cauchy–Schwarz. Esto prueba (B23). No se condicionó en las trayectorias seleccionadas.

### 11.2. Término lineal por máximos con premios aleatorios

Como en §10.3 agrupamos en $K=\lfloor m^\nu\rfloor$ bloques, $l=\lfloor m/K\rfloor$ y $g=\lceil m^{1-\epsilon}\rceil$. Reducimos $\epsilon>0$ si es necesario y tomamos $0<\nu<\min(\lambda/2,\epsilon/4,\xi/4)$. Antes de sustituir los incrementos aproximamos el máximo por el mismo promedio logarítmico de §10.3 con $t=K^{1/64}$. Seguimos desde el último bloque al primero, sustituyendo ahora directamente por normales independientes de varianza $\operatorname{Var}Z_p(l-g)/m$. Condicionamos en las normales ya utilizadas en bloques posteriores. En el paso actual restamos el ancla $Z_p(i)/\sqrt m$, con $i=s_{j-1}$ y $s_j=jl$. La parte derecha de la suma de exponenciales se reúne en una sola oferta por su promedio logarítmico, con premio condicionado $c$. De nuevo se puede ignorar un paso con una parte vacía. La contribución antes de añadir el ancla común se escribe, tras retirar el hueco al coste $C\sqrt{g/m}$ de §10.3,
$$
  L(y)=t^{-1}\log\left(\sum_x e^{t U_x}+e^{t(y+c)}\right),
     \qquad U_x=\frac{Z_p(x)-Z_p(i)}{\sqrt m}+a_x,
     \qquad y=Y=\frac{Z_p(i+l)-Z_p(i+g)}{\sqrt m}.
$$
La suma recorre los nodos ocupados $x\le i$. El nuevo incremento normal $Y'$ es independiente del perfil y de las normales condicionadas. Tiene la misma media y varianza que $Y$. Taylor a orden dos deja los dos términos
$$
      \operatorname{Cov}(L'(0),Y),\qquad
               \tfrac12\operatorname{Cov}(L''(0),Y^2)
$$
y un error $\le C t^2 K^{-3/2}$ por (607) y la tercera derivada acotada por $t^2$.

Para el primer término, tomamos variables independientes $G_x,G_*$ con función de distribución $e^{-e^{-u}}$, independientes de todo lo demás. Si $S=\max_x(U_x+G_x/t)$,
$$
  L'(0)=\frac{e^{tc}}{\sum_xe^{tU_x}+e^{tc}}
       =\mathbb E_G[\psi(S-c)],\qquad
                    \psi(s)=1-\exp(-e^{-ts}).
$$
La segunda igualdad es la probabilidad de que $c+G_*/t$ supere a $S$. Se comprueba tomando el mínimo entre las exponenciales unitarias $e^{-G_x},e^{-G_*}$ multiplicadas respectivamente por $e^{-tU_x},e^{-tc}$. Condicionados los $G_x$ y los premios, $S$ es el máximo de (B22). Se puede usar la identidad
$$
        \psi(s)=1+\int_{\mathbb R}(s-a)^+\psi''(a)\,da,
                     \qquad \|\psi''\|_1\le C t .
$$
Se deduce integrando dos veces, pues $\psi(-\infty)=1$ y $\psi'$ decrece rápidamente en ambos extremos. La integral absoluta con cada perfil y premio fijo es finita y el intercambio con la covarianza se justifica por los momentos de $S,Y$ y la integrabilidad de $(1+|a|)|\psi''(a)|$. La constante uno desaparece. Usando (B22) obtenemos $|\operatorname{Cov}(L'(0),Y)|\le C t m^{-\xi}$, uniformemente en $c$ y en los premios.

### 11.3. Retirar la parte cercana en el término de segundo orden

Tomamos $D=\lfloor m/\sqrt K\rfloor$. Sustituimos en cada $U_x$ las posiciones $x,i$ por sus mínimos con $(i-D)^+$. Sea $\widehat L''(0)$ la segunda derivada así obtenida. Si $i<D$ es determinista dados los premios. En los otros casos sólo usa los gradientes de $[0,i-D]$. Como función del vector de ofertas con norma uniforme, $L''(0)$ es acotado por $t$ y de Lipschitz $\le C t^2$. En efecto es $tP(1-P)$ con $P=L'(0)$, función logística de la diferencia entre el premio derecho y el promedio logarítmico de las ofertas izquierdas. Por (607) en segunda norma aplicado al tramo terminal de largo a lo sumo $D$,
$$
         \|L''(0)-\widehat L''(0)\|_2
                       \le C t^2 \sqrt{D/m}\le C t^2 K^{-1/4}.
$$
Como $\|Y^2\|_2\le C/K$, ese cambio en la covarianza cuesta $\le C t^2 K^{-5/4}$. Aplicamos (B23) al resto, usando el intervalo derecho de largo $l-g$ y separación al menos $D$. Reescalar $V^2$ a $Y^2$ cuesta $(l-g)/m\le1/K$, y $(l/D)^{1/8}\le C K^{-1/16}$. Obtenemos
$$
      |\operatorname{Cov}(L''(0),Y^2)|
          \le \frac C K (t^2 K^{-1/4}+t K^{-1/16}).
$$
Todas las estimaciones son uniformes en las normales condicionadas y en los premios fijos.

En suma, incluyendo los cambios de malla y de promedio logarítmico, el coste de sustituir el perfil por el browniano de §10.3 está acotado por
$$
     C\left[K^{-1/4}+\frac{\log(K+1)}t+
       K\sqrt{g/m}+K t m^{-\xi}+t^2 K^{-1/2}
            +t^2 K^{-1/4}+t K^{-1/16}\right].
$$
Cada término es menor que una potencia decreciente de $m$ por las elecciones de $\nu$ y $t$. Por ello (B22) implica (M), en particular **(R1) implica (M)**, sin necesitar una prueba no constante en la diferencia de alturas de las dos ventanas ni un grupo de más de un destino a la derecha.

### 11.4. Tasas logarítmicas y número de ofertas

En (B23) se puede usar cualquier exponente $\tau<1/2$ con constante $C_\tau$. En efecto se toma $w_T=l(D/l)^{1-\delta_0}$ con $\delta_0>0$ pequeño, y en (B16) $\eta$ pequeño. El coste en primera norma es $O((l/D)^{(1-\delta_0)(1/2-\eta)})$. En la comparación de los cuadrados se usa Hölder con exponentes $r/(r-1),r$ e interpolación entre primera y $r$-ésima normas. Se conserva la fracción $(r-2)/(r-1)$ del exponente para $r$ arbitrariamente grande fijo. Los fallos por interferencia de los dos tubos siguen siendo menores que toda potencia fija de $l/D$ al elegir el orden de (609) según $\delta_0$. Esto demuestra la mejora.

Incluso si (R1) está disponible con error $C(\log N)^{-A_1}$ para algún $A_1>12$, basta para (B3), (B13) y la continuidad de los dos límites. Precisamos los parámetros. Elegimos $a>1$ próximo a uno. En §11.3 usamos $D=\lfloor m/K^{3/5}\rfloor$ y la mejora de (B23) con $\tau<1/2$ próximo a $1/2$. El coste total queda acotado por
$$
 C\left[K^{-1/4}+\frac{\log(K+1)}t+ K\sqrt{g/m}
       +K t(\log m)^{-A_1}+ t^2 K^{-1/2}
       +t^2 K^{-3/10}+t K^{-2\tau/5}\right].
$$
Se toma $K=\lceil(\log m)^u\rceil$ y $t=(\log m)^s$. En $u=10,s=1,\tau=1/2$ los dos últimos sumandos tienen exponente $-1$ y $u+s-A_1<-1$. Por ello escogiendo primero $u>10$ suficientemente próximo a diez, luego $s>1$ próximo a uno y $\tau$ próximo a $1/2$, se logra que todos los exponentes sean estrictamente menores que $-1$, conservando $g=\lceil m^{1-\epsilon}\rceil$. Con $a>1$ suficientemente pequeño el error es $O((\log m)^{-a})$. Esto da (M), y bastaba (R1) para listas de $(\log N)^u+O(1)$ ofertas. Si el error de (R1) tiene una pérdida polinómica en el número $k$ de ofertas, por ejemplo $C(1+k)^P(\log N)^{-A_1}$, alcanza $A_1>12+10P$. También sirve $C(1+k)^P\exp(-c(\log N)^\delta)$ para cualquier $\delta>0$. En esta última opción puede conservarse la tasa exponencial en una potencia del logaritmo en (M) tomando $K$ y $t$ exponenciales en múltiplos suficientemente pequeños de $(\log m)^{\min(1,\delta)}$.

Para conservar esa última tasa se presupone la respuesta hasta el número de ofertas así elegido, todavía $\le N^\lambda$ reduciendo constantes. Para obtener sólo la continuidad de los límites basta el tamaño polilogarítmico anterior. Las elecciones de §5 con $\log n$ reemplazado por $\exp((\log n)^\delta)$ en los factores de radio y en el cociente de longitudes de comparación dan (B8) con error $C\exp(-c'(\log n)^\delta)$ para $0<\delta\le1$, reduciendo $c'$ y los exponentes del radio si es preciso. En efecto, el número de duplicaciones de amplitud es $O(\log n)$ y todos los tamaños comparados tienen logaritmo $\gtrsim\log n$. En (B11) se elige $r\asymp\exp(-c''(\log(1/h))^\delta)$ por $n=\lfloor r^2/h^2\rfloor$, con $c''>0$ pequeño. La suma de comparaciones de radios mantiene la misma tasa, reduciendo de nuevo el coeficiente del exponente.

## 12. En ausencia de tasa basta un número fijo de ofertas para los exponentes puros hasta un error arbitrario

Supongamos solamente que el miembro izquierdo de (R1) tiende a cero para cada número máximo fijo de ofertas y cada separación mínima $\delta N$ con $\delta>0$ fija. La convergencia se pide uniforme en el precio del compacto, en posiciones y en premios aditivos enteros de las alturas originales, sin pedir uniformidad al variar esos dos parámetros fijos. Entonces, sin tasa, existe una elección de amplitudes $d\le\gamma_m(p)\le C$ para la que el error de (M) es $o(1)$ para **todas** las listas. Además,
$$
             U(q,s)=s^{1+o(1)},\qquad
             \sigma_T(q)=T^{1/3+o(1)},                             \tag{B24}
$$
uniformemente en compactos interiores. Así, tomando (622) de 089_fijacion.md v1, las varianzas de las tres lecturas de esa nota son $T^{2/3+o(1)}$.

En efecto en §11 se fija $K$ grande, $t=K^{1/64}$ y $g=\lceil\delta m\rceil$ con $\delta>0$ suficientemente pequeño según $K$, por ejemplo $K^{-4}$. Para cada $K$ el término lineal es $o(1)$ al crecer $m$, pues basta sumar (R1) sobre el incremento derecho, dividir por $m$ y pagar el factor fijo $Kt$. El coste del hueco es $O(1/K)$. Todos los demás términos de §11.3 tienden a cero al crecer $K$. Las constantes de esos términos no dependen de la tasa de (R1). Elegir primero $K$ para cada error pedido y luego un umbral de $m$ da la afirmación de máximos por diagonalización. Se pueden usar los mismos $K$ y umbrales para todo el compacto. La amplitud para cada elección de los parámetros está acotada superior e inferiormente por (607).

Aún con error $o(1)$, por (B1) las amplitudes de tamaños de razón acotada coinciden salvo $o(1)$. En §5 fijamos primero $R$ grande constante y $N=2nR$. Aplicamos (M) directamente al recorte de (B6), ya que se admiten todas las listas. Para $|p-q|\le 1/\sqrt n$ el cambio de amplitud a tamaño $N$ es $o(1)$, pues a tamaño $\lfloor\delta n\rfloor$ es $\le o(1)+C\sqrt\delta$ por (B4), y a $R,\delta$ fijos sólo se necesitan finitas duplicaciones. Se reduce después $\delta$ a cero. Volviendo de $\gamma_N(q)$ a $\gamma_n(q)$ se obtiene así
$$
        \sup_{|z|\le1}|Q(z)-f(z)|=o(1)
             \quad\text{con el factor }\gamma=\gamma_n(q).
$$
Para verlo primero se acota el límite superior por el coste de recorte en (B6), que puede hacerse arbitrariamente pequeño tomando $R$ grande.

A todo $0<r_0<1/4$ fijo pequeño usamos (B11) con $n=\lfloor r_0^2/h^2\rfloor$. La cota de error es $C r_0^2+o(1)$ a $r_0$ fijo. Por (B9), haciendo $h\to0$ y luego $r_0\to0$,
$$
    \sup_{1/2\le l\le1}
    |\log D^{\rm sim}_{lh}(q)-\log D^{\rm sim}_h(q)|=o(1).
$$
Al sumar hasta un radio fijo se obtiene $\log D_h^{\rm sim}=o(\log(1/h))$. Por (619), $D_h^{\rm sim}\asymp U(q,h)/h$, con lo que (620) da (B24).

Más precisamente, para $u$ en cualquier compacto real,
$$
   \frac{v(q+uh)-v(q)-uh c(q)}{h^2 D_h^{\rm sim}(q)}\to u^2/2,
   \qquad
   \frac{c(q+uh)-c(q)}{h D_h^{\rm sim}(q)}\to u .                    \tag{B25}
$$
En efecto en el cálculo anterior $r=h\sqrt n\sim r_0$. La convexidad y la igualdad $Q(0)=Q'(0)=0$ implican $f(0)=o(1)$ y $f'(0)=o(1)$ por las secantes a cada lado y la cota uniforme de $f''$. En $|u|\le M$ fijo con $Mr_0<1/2$, Taylor y (B9) dan para $Q(ur)$ el valor $f''(0)(ur)^2/2+O_M(r^3)+o(1)$. Dividir por $r^2(H/u_0)D_h^{\rm sim}(q)$, con $u_0=U(q,H)$ para distinguirlo de la variable $u$, da la primera convergencia por (B11). La segunda resulta encerrando las derivadas de las funciones convexas de la primera por secantes de paso fijo y reduciendo el paso al final. En particular $U(q,h)\sim 2h D_h^{\rm sim}(q)$. Sin una tasa sumable la comparación entre escalas próximas no demuestra que $D_h^{\rm sim}$ o $\gamma_n(p)$ converjan a límites positivos.

## 13. Acoplar el perfil completo con una lista corta de correcciones

Adenda del 15 de diciembre de 2026, Santiago de Chile, posterior a la versión SHA-256 5a947aee0000ba8e7a542a6141ed073be2fe7c420d13a8b03e9ea183ddf393da. Propuesta nueva para revisión independiente. Se toma (M) como hipótesis, obtenida en revisiones/browniano.md §§10–11, copia e841a324dc38, bajo las condiciones allí indicadas. El arranque de la comparación por ortantes es el de §12 de esa nota. Mejoramos (BR26) y damos un control de probabilidad. Esta adenda es independiente de la prueba de curvatura.

### 13.1. Enunciado

En la ley de equilibrio de §§1–2 se interpola linealmente
$$
 X_n(i/n)=Z_p(i)/\sqrt n,\qquad
 Y_n(t)=\gamma_n(p)\mathcal B(t).
$$
Se dan $A>0$ fijo y $D_n\to\infty$, $D_n\le C\log n$. Supongamos (M) con error $\le C e^{-bD_n}$ para algún $b>0$ y con $d_*\le\gamma_n(p)\le C$ uniformemente en el compacto de pendientes. Para extender de $[0,1]$ a $[-A,A]$ pedimos $D_m\ge c_A D_n$ para $n\le m\le (2A+5)n$, como en todas las tasas consideradas. Entonces hay un acoplamiento en $[-A,A]$ para cada $n,p$ con
$$
 \mathbb P\!\left\{\|X_n-Y_n\|_\infty>C_A D_n^{-1/2}\right\}
                             \le C_A e^{-c_A D_n}.                  \tag{B26}
$$
Las constantes pueden depender de la tasa y del compacto. Basta (559) de 085 v1 §§4–6 tras 086 v1 §13.2 para los incrementos de $X_n$. Las comparaciones de máximos se usan en un número de sitios del orden de $D_n$, a distancias mutuas de orden al menos $n/D_n^3$ filas, con premios aditivos deterministas arbitrarios. No se precisa comparar listas con todos los sitios de la ventana.

En particular (B26) implica $W_1\le C_A D_n^{-1/2}$ en norma uniforme, sin el factor $\log^{3/2}(2+D_n)$ de (BR26). En el mismo acoplamiento,
$$
 \left\|\ \|X_n-Y_n\|_\infty\ \right\|_s\le C_A D_n^{-1/2},
 \qquad 1\le s\le c'_A D_n/\log(2+D_n)                            \tag{B27}
$$
para $c'_A$ suficientemente pequeño. En efecto (559) y el máximo browniano dan norma $2s$ de cada supremo $\le C_A s$. El fallo de (B26) cuesta en norma $s$ a lo sumo $C_A s\, e^{-c_A D_n/(2s)}$ por Cauchy. El resultado vale también para el perfil de signo opuesto con el mismo factor browniano por simetría.

Bajo los insumos de (BR19) con exponente fijo se toma $D_n=\log\log n$, y bajo los de (BR25), $D_n=\sqrt{\log n}$. En el segundo caso, con $Y_n=\sqrt{\chi(p)}\,\mathcal B$ el error de acoplamiento es por tanto $C_A(\log n)^{-1/4}$ salvo probabilidad $C_A\exp(-c_A\sqrt{\log n})$. Si se conociera (M) con error de potencia se podría usar $D_n=\log n$. Cuando se parte de las dos tasas de §2 y se quiere la amplitud límite, (B2) permite cambiar $\gamma_n$ por $\gamma$ con el mismo coste de (B26), usando la cola gaussiana del máximo.

### 13.2. De máximos a rectángulos en una malla fina

Tomamos $A'=1+\lceil A\rceil$ y $N=2A'n$. Por estacionariedad de los incrementos de los dos procesos, restar la altura en la fila $-A'n$ traslada la consulta de máximos a $[0,N]$ y mantiene ambas esperanzas, al ser una resta común de media cero. Por (B1) aplicado un número acotado de veces, $|\gamma_N(p)-\gamma_n(p)|\le C_A e^{-b_A D_n}$ con $b_A>0$. La sustitución de amplitud cuesta esa misma cota por el máximo browniano en el compacto. Así (M) se aplica a los máximos en $[-A',A']$ con la normalización $\sqrt n$ y el browniano de amplitud $\gamma_n(p)$. La oferta constante se incluye antes de trasladar, en el sitio cero.

Abreviemos $D=D_n$. Sea $d=\lfloor aD\rfloor$ con $0<a\le1$ pequeño por fijar, $\eta=d^{-1/2}$ y $J=\lceil 2\log_2 d\rceil$. Partimos cada semieje de $[-A',A']$ en $d$ intervalos iguales y subdividimos cada intervalo en mitades hasta el nivel $J$. Todas las puntas se redondean al múltiplo de $1/n$ más próximo mediante la misma regla en todos los niveles. Se interpola luego en las posiciones **reales redondeadas**. La malla fina tiene $O(d^3)$ nodos y espaciado comparable con $d^{-3}$. Estos sitios, incluido el ancla cero, cumplen las restricciones de (M) para $n$ grande.

Para cualquier subconjunto de los nodos distintos de cero y umbrales $s_i$, ponemos $M_X=\max_i(X_n(t_i)-s_i)$ y análogamente $M_Y$. Las diferencias finitas de $\mathbb E\max(x,M_X)$ en $[-\epsilon,0]$ y $[0,\epsilon]$ encierran las dos probabilidades $\mathbb P(M_X<0)$ y $\mathbb P(M_X\le0)$. Para $Y_n$ el error respecto de cada una lo acota $\mathbb P(|M_Y|\le\epsilon)\le C\epsilon\sum_i |t_i|^{-1/2}$ por las densidades marginales gaussianas. Comparando máximos con la oferta constante y tomando $\epsilon=e^{-b_A D/2}$, resulta error
$$
     \le 2 C_A e^{-b_A D}/\epsilon+C_A\epsilon d^{9/2}
                                      \le C_A e^{-c_0D}
$$
en cada ortante inferior, con $c_0>0$ fijo. Los extremos abiertos o cerrados mezclados se obtienen por límites monótonos de los respectivos umbrales. Por diferencias, en todo producto de intervalos de $h$ coordenadas el error es $\le 2^h C_A e^{-c_0D}$, sin restricciones sobre los extremos de los intervalos. Sólo usaremos esta última cota para $h\le C_K d$ con una constante fija $K$ por determinar.


### 13.3. Guardar correcciones sobre las interpolaciones previas

Para una función $x$ anclada en cero, redondeamos sus valores en la malla gruesa al múltiplo de $\eta$ más próximo, con la misma convención de desempate. Guardamos los incrementos enteros de esos valores redondeados en unidades $\eta$, desde cero a cada lado. Los llamamos $u_1,\ldots,u_{2d}$. Conocidos los enteros quedan especificados los valores reconstruidos y una condición de intervalo para el valor verdadero en cada nodo grueso.

Pongamos $\tau_j=\eta(1+\sum_{i=1}^j i^{-2})$ para $j\ge0$. En un nodo $t$ introducido al nivel $j\ge1$ se predice el valor por la interpolación lineal $L_t$ de los dos valores reconstruidos en los extremos de su intervalo del nivel anterior. Si $|x(t)-L_t|\le\tau_j$, guardamos cero y reconstruimos con $L_t$. En caso contrario, guardamos el entero $u_t$ más próximo a $(x(t)-L_t)/\eta$ y reconstruimos con $L_t+\eta u_t$. A estos últimos nodos los llamamos seleccionados. Todos los errores de reconstrucción hasta el nivel $j$ son $\le\tau_j<3\eta$. A etiquetas anteriores dadas, cada entero actual equivale a un intervalo escalar fijo en el valor del nodo, pues para un entero positivo o negativo sólo interviene un lado de la prueba exterior. Se permite el intervalo vacío. La violación de la etiqueta cero es la unión de dos semirrectas disjuntas.

Para el browniano $Y_n$ sea $G_t$ la diferencia entre su valor en ese nodo y la interpolación lineal de sus **verdaderos** valores en los extremos anteriores. Los $G_t$ son normales centradas independientes entre sí y de los incrementos gruesos. En efecto el residuo de un puente en el intervalo $[l,r]$ es una combinación lineal de los dos incrementos independientes hasta y después del nodo interior, ortogonal a su suma y a los incrementos de fuera. Repitiendo de grueso a fino se obtiene independencia conjunta por gaussianidad, también en el semieje negativo. Se tiene
$$
   \operatorname{Var}(G_t)
       =\gamma_n(p)^2\,\frac{(t-l)(r-t)}{r-l}
       \le C_A\eta^2 2^{-j}.
$$
Los incrementos gruesos tienen varianza $\le C_A\eta^2$. Cuando los niveles anteriores se han leído correctamente, $L_t$ difiere de la interpolación verdadera en $\le\tau_{j-1}$. Por consiguiente
$$
 \begin{aligned}
  u_t\ne0&\ \Longrightarrow\ |G_t|>\eta/j^2,\\
  |u_t|&\le 4+|G_t|/\eta,\qquad
  |u_i|\le 1+|\Delta_iY_n|/\eta\quad(1\le i\le 2d).
 \end{aligned}                                                       \tag{B28}
$$
La primera implicación usa $\tau_j-\tau_{j-1}=\eta/j^2$. En particular cada violación de una etiqueta cero, con los niveles anteriores exactos, exige el mismo exceso.

### 13.4. Cuenta y excepciones para el browniano

En el nivel $j\ge1$ aparecen $M_j=d\,2^j$ nodos nuevos en los dos lados juntos. Fijamos $K$ grande, independiente de $d$, y ponemos
$$
 k_j=2\lceil K d j^4 2^{-j}\rceil,\qquad r_j=\min(M_j,k_j).
$$
Una etiqueta completa es buena si tiene a lo sumo $k_j$ nodos seleccionados en cada nivel y la suma de los módulos de todos sus enteros, incluidos los gruesos, es $\le Kd$. Escribimos $o_K(K)d$ para una cantidad cuyo cociente por $Kd$ tiene límite superior, al enviar primero $d$ a infinito y luego $K$ a infinito, igual a cero. Se tiene
$$
   d+\sum_{j=1}^J r_j\log(e M_j/r_j)=o_K(K)d.                       \tag{B29}
$$
Para verlo, reemplazar $r_j$ por $\min(M_j,2K d j^4 2^{-j})$. Las dos unidades de redondeo añaden a la suma a lo sumo $C\sum_{j\le J}(1+j)=O((\log d)^2)$, usando $M_j/(2K d j^4 2^{-j})\le 2^{2j}$. Dividiendo por $Kd$, cada sumando sin redondeo tiende a cero con $K$ a $j$ fijo y queda dominado por $C j^4 2^{-j}(1+j)$. Esto prueba (B29).

Con ello todas las elecciones de conjuntos seleccionados cuestan juntas $\exp(o_K(K)d)$, usando $\sum_{l\le r}{M\choose l}2^l\le \exp(C r\log(e M/r))$ para $1\le r\le M$. La misma cota sirve para elegir un segundo conjunto por nivel de hasta $k_j$ nodos y un signo en cada uno, como necesitaremos al comparar las etiquetas. Para cada primer conjunto hay a lo sumo $r=2d+\sum_j r_j=o_K(K)d$ enteros que guardar. La restricción sobre la suma de módulos da a lo sumo
$$
                   2^r{\lfloor Kd\rfloor+r\choose r}
                                   =\exp(o_K(K)d)
$$
posibilidades por la cuenta de composiciones débiles. Multiplicar un número fijo de estas cotas y además por $2^{C r}$ o por $J$ conserva la forma de la estimación.


Con probabilidad $\ge1-e^{-cKd}$ la etiqueta de $Y_n$ es buena, tomando $K$ suficientemente grande y después $d$ grande. Para la primera restricción basta considerar niveles $k_j<M_j$. En un conjunto fijo de $k_j$ nodos seleccionados se exige por (B28) un exceso simultáneo de $k_j$ normales independientes, de probabilidad a lo sumo
$$
       2^{k_j}\exp(-c k_j 2^j/j^4)
                \le 2^{k_j} \exp(-2c Kd).                         \tag{B30}
$$
La unión sobre conjuntos y niveles está pagada por (B29). Para la segunda restricción, a subconjuntos fijos de tamaños admitidos, el lado derecho de las mayoraciones de módulos de (B28), sumado en esos subconjuntos y los incrementos gruesos, tiene momento exponencial de parámetro uno acotado por $C_A^r$. Aquí se descartan los eventos que generaron la selección antes de estimar la probabilidad con ese subconjunto fijo. Usamos independencia de la familia gaussiana completa. Markov y la misma cuenta dejan $\exp(-Kd+o_K(K)d)$. No hace falta probar análogos de (B28) para $X_n$.

### 13.5. Comparar las probabilidades de las etiquetas buenas

El número total de pruebas de cero de una etiqueta puede ser del orden de $d^3$. Desarrollarlas todas por inclusión y exclusión consumiría demasiado error. En cambio expandimos desde el nivel $J$ al primero, con los límites $k_j$.

Fijemos una etiqueta buena. En el paso $j$ queda un evento que exige su prefijo exacto hasta $j$ y condiciones escalares adicionales en nodos de niveles posteriores, con umbrales ya numéricos. Denotemos por $A_0$ la conjunción del prefijo exacto hasta $j-1$, los intervalos de los nodos seleccionados de $j$ y las condiciones adicionales. Para cada nodo restante del nivel $j$ sea $B_i$ la violación de su intervalo de cero, con los predictores correspondientes a la etiqueta fijada. El evento por comparar es
$$
                        A_0\cap\bigcap_i B_i^c .
$$
Es legítimo dejar los umbrales de niveles posteriores fijos incluso en los términos que violan un intervalo anterior. La equivalencia de los predictores con la regla sólo se requiere al imponer el prefijo completo en cada paso.

Para una ley $P$ escribamos $s_h(P)=\sum_{|I|=h}P(A_0\cap\bigcap_{i\in I}B_i)$, con $s_0(P)=P(A_0)$. Si el número de índices es $\le k_j$, expandimos exactamente. Si es mayor, como $k_j$ es par, las sumas alternadas hasta $k_j-1$ y $k_j$ dan respectivamente cotas inferior y superior por Bonferroni. Aplicando ambas a las leyes de $X_n,Y_n$ por separado, resulta
$$
 \left|P_X(A_0\cap\cap_i B_i^c)-P_Y(A_0\cap\cap_i B_i^c)\right|
 \le \sum_{|I|\le k_j}
         \left|(P_X-P_Y)(A_0\cap\bigcap_{i\in I}B_i)\right|
                                  +s_{k_j}(P_Y).                   \tag{B31}
$$
En expansión exacta se suprime el último sumando. Para la desigualdad en uno de los sentidos se comparan las sumas superiores de ambas leyes y la diferencia entre las dos sumas de $P_Y$. En el otro se comparan las inferiores y se añade la misma diferencia en $P_Y$.

Bajo $P_Y$, en $A_0$ el prefijo hasta $j-1$ es exacto. Cada $B_i$ exige por ello $|G_{t_i}|>\eta/j^2$. Se olvidan después todas las demás condiciones y se usa (B30) sin condicionar en el prefijo ni en los nodos posteriores. Así los restos en (B31) son exponencialmente pequeños en $Kd$ sin emplear estimaciones para los excesos de $X_n$. Para continuar con las diferencias del lado derecho se separan las dos semirrectas de cada $B_i$. En cada rama queda el prefijo exacto hasta $j-1$ y condiciones escalares adicionales en los nodos seleccionados y los introducidos por la expansión, además de las heredadas de los niveles posteriores. Esta es precisamente la forma de evento necesaria para el paso siguiente.

Al terminar, en cada rama hay un rectángulo en a lo sumo $2d+2\sum_j r_j$ coordenadas. Las multiplicidades totales, incluyendo todas las etiquetas buenas y las ramas intermedias, satisfacen las cuentas de (B29). Al pagar el factor $2^h$ de los rectángulos también, la suma de los módulos de diferencias entre probabilidades de las etiquetas buenas queda acotada por
$$
              C_A \exp(o_K(K)d)
                    \big(e^{-c_0D}+e^{-c_1Kd}\big).
$$
El segundo exponente procede de (B30). Se fija primero $K$ grande para absorber las multiplicidades en ese exponente, y después $a>0$ pequeño para absorberlas en el primero con $d=\lfloor aD\rfloor$. Queda una cota $C_A e^{-c_A D}$. Se deduce por complementos la misma cota para la probabilidad de etiqueta mala bajo $P_X$, con el error de la propia ley $P_Y$. La expansión sólo usó (M) en $O_A(D)$ posiciones a la vez.


### 13.6. De la malla a la función continua

Acoplamos las etiquetas buenas por sus masas mínimas, completamos los restos de las dos leyes por cualquier acoplamiento y en cada etiqueta muestreamos los perfiles según sus leyes condicionales. Salvo probabilidad $\le C_Ae^{-c_A D}$ se obtuvo una misma etiqueta buena, de modo que la distancia entre los dos perfiles es $\le6\eta$ en todos los nodos finos. En cada intervalo de la malla fina, de longitud $\asymp d^{-3}$, la probabilidad de oscilar en más de $\eta$ es $\le C_A\exp(-c_A\eta d^{3/2})$ para cada marginal. Esto resulta de (559) con traslación de los incrementos para el perfil interpolado y del máximo browniano, porque $n/d^3\to\infty$. La unión sobre $O_A(d^3)$ intervalos mantiene una cota exponencial en $d$. Por tanto la distancia uniforme es $\le8\eta$ salvo el coste de (B26). Esto concluye la demostración.

## 14. Límite del argumento a partir de máximos, incluso con incrementos estacionarios

Esta sección da una familia auxiliar de procesos continuos. Se construye para determinar qué orden puede deducirse de (M), del control de incrementos y de la estacionariedad espacial por sí solos. Los procesos no se pretenden realizaciones de BD. Tampoco se demuestra una barrera para estimaciones que usen relaciones adicionales entre escalas de una misma ley.

Para cada $d$ grande múltiplo de 16 construiremos un proceso $X^{(d)}$ anclado en cero con incrementos estacionarios centrados, exactos de browniano en todo intervalo de longitud $\le1/16$, y para cada $A$ fijo
$$
 \begin{aligned}
  \sup_{t_i\in[-A,A],\ a_i\in\mathbb R}
   \left|\mathbb E\max_i(X^{(d)}(t_i)+a_i)
          -\mathbb E\max_i(\mathcal B(t_i)+a_i)\right|
                            &\le C_A e^{-c_A d},\\
  \mathbb P\{\|X^{(d)}-\mathcal B\|_{[0,1],\infty}
                 \ge c/\sqrt d\}&\ge 1-C e^{-c d}
              \qquad\text{en todo acoplamiento}.                    \tag{B32}
 \end{aligned}
$$
La primera línea admite listas deterministas de cualquier tamaño finito. El segundo renglón da también la obstrucción en $W_1$.

### 14.1. Una condición sobre los signos de los puentes

Sea $H\subset\mathbb F_2^d$ un espacio lineal binario de dimensión $d/16$ en el que todo vector no nulo tiene al menos $d/4$ unos. Para ver que existe, tomamos $d/16$ generadores independientes uniformes en $\mathbb F_2^d$. Cada combinación no trivial es uniforme. Su número de unos $N_1$ satisface $\mathbb P(N_1<d/4)\le e^{-d/8}$, por Markov para $\exp(d/2-N_1)$ y $\cosh(1/2)^d\le e^{d/8}$. La unión sobre $2^{d/16}-1$ combinaciones cuesta menos de uno, excluyendo también la dependencia lineal. Escribimos $\mathcal C=H^\perp$. Para $s\in\mathbb F_2^d$ la densidad de la ley uniforme de $\mathcal C$ respecto de la uniforme de todos los signos es
$$
  2^{d/16}\mathbf1_{\{s\in\mathcal C\}}
              =\sum_{h\in H}(-1)^{h\cdot s}.                       \tag{B33}
$$
En efecto fuera del ortogonal se cancelan los términos al trasladar $h$ por un vector con producto escalar uno. En particular en cualquier conjunto de menos de $d/4$ coordenadas la ley de los signos se conserva, pues al integrar en las otras, todos los términos no constantes se anulan.

Dividimos $\mathbb R$ en bloques de longitud $1/2$ con origen uniforme en $[0,1/2)$ y cada bloque en $d$ intervalos de longitud $1/(2d)$. En cada bloque tomamos un browniano anclado al inicio. Para cada intervalo miramos el residuo del valor en su punto medio frente a la semisuma de las puntas y escribimos su signo como $(-1)^{s_i}$. Los residuos son normales independientes de varianza $1/(8d)$ e independientes de los incrementos de la malla de puntas. Condicionamos el bloque en $s\in\mathcal C$. Construimos $X^{(d)}$ concatenando copias independientes de esa ley de bloque, dada la fase, y restando el valor en cero. Los bloques se muestrean ya con la ley condicionada. No se condiciona un proceso infinito en un suceso de probabilidad cero.


Dada la fase, los incrementos entre las puntas de los intervalos forman siempre un esqueleto browniano, independiente de todos los puentes centrados. Cualquier colección de menos de $d/4$ puentes por bloque conserva conjuntamente su ley ordinaria por (B33), integrando los puentes que faltan. Un segmento de longitud $\le1/16$ toca a lo sumo $d/8+2<d/4$ intervalos de cada bloque para $d$ grande. Sus incrementos son exactamente brownianos. La fase uniforme, invariante módulo $1/2$, y la ley producto de los bloques implican estacionariedad de los incrementos. Además, con constantes independientes de $d$, para $T>0$ y $v\ge1$,
$$
 \mathbb P\!\left\{\sup_{0\le t\le T}|X^{(d)}(t)-X^{(d)}(0)|
                                     > v\sqrt T\right\}
                            \le C e^{-c v^2}.                        \tag{B34}
$$
Para $T\le 2$ se divide en 32 intervalos y se suma el presupuesto de oscilaciones brownianas. Para $T>2$ se usa el máximo del esqueleto en las puntas de bloques, de ley browniana, y la oscilación dentro de cada uno de $O(T)$ bloques, con fallo total $\le C T e^{-c v^2T}$ por la estimación anterior. Vale también dada la fase y para un punto inicial determinista cualquiera.

### 14.2. De los caracteres a los máximos

En $[-A,A]$ restemos del perfil su altura en la primera punta de bloque a izquierda de la ventana. Esa altura común tiene media cero incluso dada la fase y se cancela al comparar las esperanzas. Hagamos la misma operación para $\mathcal B$ y usemos la misma fase en ambos cálculos. Condicionemos en las alturas de todas las puntas de intervalos relativas a esa punta inicial, que tienen igual ley. Un evento
$$
                \bigcap_i\{X^{(d)}(t_i)+a_i\le z\}
$$
para el perfil así reanclado se factoriza en una condición sobre las puntas y un evento propio en cada puente. Es crucial reanclar en la punta antes de condicionar, para que la resta no involucre un puente de la ventana. Con $B_j$ una condición cualquiera sobre el puente $j$ bajo su ley ordinaria,
$$
           |\mathbb E[\mathbf1_{B_j}(-1)^{s_j}]|\le \tfrac12
$$
porque las dos probabilidades de signo son $1/2$. En un bloque, al promediar con (B33), el término $h=0$ da la probabilidad ordinaria. Cada término no constante tiene módulo a lo sumo $2^{-d/4}$ por independencia de los puentes en esa ley. Sumados dan diferencia a lo sumo $2^{d/16-d/4}$. Los productos de probabilidades de los $O_A(1)$ bloques involucrados difieren a lo sumo en la suma de dichos errores, uniformemente en las puntas y $z$. Al quitar el condicionamiento resulta la misma cota para las funciones de distribución de los máximos reanclados.

Para pasar a las medias, a ambos máximos les restamos $\max_i a_i$. El módulo de cada variable resultante está acotado por el supremo del respectivo perfil desde la punta elegida. Al truncar a $[-d,d]$ la pérdida es $\le C_A e^{-c_A d^2}$ por (B34). El error de comparar las distribuciones dentro del intervalo se multiplica por $2d$. Se obtiene la primera línea de (B32) al volver al ancla inicial en las esperanzas.

### 14.3. Distancia de la ley funcional

Sea $u=1/(2d)$. Para una función continua $x$ sobre $[0,1]$ y $s\in[0,1/2]$ definimos
$$
 R_i(x,s)=x(s+(i-\tfrac12)u)
               -\tfrac12[x(s+(i-1)u)+x(s+iu)],\qquad 1\le i\le d.
$$
Casi seguramente en $X^{(d)}$ existe un $s$ para el cual los $d$ signos corresponden a una palabra de $\mathcal C$. La condición relajada que permite ambos signos en ceros es cerrada por compacidad de $[0,1/2]$ y finitud de las palabras.

Para $\mathcal B$ y $s$ fijo, los residuos son normales independientes de varianza $1/(8d)$. Tomemos $\delta=1/256$. La probabilidad de que la palabra de signos esté a distancia de Hamming $\le\delta d$ de $\mathcal C$ es a lo sumo
$$
    2^{-d/16}\sum_{j\le\delta d}{d\choose j}
    \le 2^{-d(1/16-H_2(\delta))}\le e^{-c d},                      \tag{B35}
$$
donde $H_2(t)=-t\log_2 t-(1-t)\log_2(1-t)$ y $H_2(1/256)<1/16$. La cota binomial se obtiene insertando los pesos $\delta^j(1-\delta)^{d-j}$ y sumando. Tomemos $\lambda>0$ fijo tan pequeño que la probabilidad de $|R_i|\le\lambda/\sqrt d$ sea menor que $\delta/8$. Por el mismo cálculo binomial o por Markov exponencial, salvo probabilidad $e^{-c'd}$ hay menos de $\delta d/2$ residuos de ese tamaño.

Se imponen ambas conclusiones en una malla de $[0,1/2]$ de paso $\le d^{-2}$ con $O(d^2)$ puntos. Por la cota del máximo browniano en $O(d^2)$ intervalos de largo $2d^{-2}$ se pide también que la oscilación a esa distancia sea $\le\lambda/(8\sqrt d)$ salvo coste $C e^{-c''d}$. Los residuos cambian a lo sumo $\lambda/(4\sqrt d)$ entre una posición y la malla más próxima. Cambiar la función en norma uniforme en a lo sumo $\lambda/(8\sqrt d)$ agrega a lo sumo otro tanto al error de los residuos. Por tanto una palabra admisible en alguna posición impondría, en la malla más próxima, distancia de Hamming a $\mathcal C$ de a lo sumo $\delta d/2$, en contradicción con (B35). El evento se formuló sólo para el browniano y excluye toda función de la clase cerrada indicada. Vale en cada acoplamiento y da la segunda línea de (B32).

Si $4d$ divide a $n$ podemos tomar la fase uniforme en $[0,1/2)\cap n^{-1}\mathbb Z$ y observar el proceso sólo en la malla de paso $1/n$. Los incrementos son estacionarios bajo traslaciones enteras de filas. En el bloque testigo las puntas y los puntos medios están en la malla, por lo que la obstrucción vale incluso para el máximo de las diferencias sólo en esa malla, y también si se interpola el proceso. Para $n$ diádico y $D_n\to\infty$, $D_n\le C\log n$, basta tomar $d$ potencia de dos comparable a $D_n$. Esto comprueba el orden óptimo de (B26) para estos insumos a escala fija. La siguiente construcción impone también que todas las escalas procedan de una misma ley de incrementos.

## 15. Una sola ley espacial en todas las escalas

Santiago de Chile, 15 de diciembre de 2026, 03:25 −03. Adenda para revisión independiente, con el mismo propósito limitado de §14. Se puede obtener una obstrucción con **una única ley de gradientes estacionarios**, incluso exigiendo error acotado en unidades físicas en la comparación de máximos sobre cualquier lista finita de la recta entera. Doy primero una ley real que tiene exactamente incrementos gaussianos en cada intervalo y luego una versión de alturas enteras.

**Proposición auxiliar.** Existe un perfil $X$ en $\mathbb Z$ con $X(0)=0$, de incrementos estacionarios centrados, tal que para $Y$ browniano bilateral estándar restringido a $\mathbb Z$ se tiene
$$
 \begin{aligned}
    X(j)-X(i)&\ \stackrel{\rm ley}= N(0,|j-i|),\\
    \mathbb P\left\{\max_{0\le j\le n}|X(j)|>v\sqrt n\right\}
                         &\le C e^{-c v^2}\quad(n\ge1,\ v\ge1),\\
    \left|\mathbb E\max_i(X(t_i)+a_i)
         -\mathbb E\max_i(Y(t_i)+a_i)\right|&\le C.                 \tag{B36}
 \end{aligned}
$$
Los $t_i$ son enteros arbitrarios y $a_i$ premios reales deterministas, sin límite de número, radio o magnitud, salvo la finitud de la lista. A pesar de ello, para todo $n$ suficientemente grande y **cada** acoplamiento,
$$
  \mathbb P\left\{\frac1{\sqrt n}\max_{0\le j\le n}|X(j)-Y(j)|
                                     \ge\frac c{\sqrt{\log n}}\right\}
                            \ge 1-C n^{-c}.                        \tag{B37}
$$
Se preservan la estacionariedad, el centrado, las dos últimas líneas de (B36) y (B37) al tomar alturas enteras como en §15.5. En esa versión la varianza de cada incremento es su longitud más un error acotado.

### 15.1. Construcción por funciones de Haar

Indexamos los incrementos por las aristas $[i,i+1]$, $i\in\mathbb Z$. Para $l\ge1$ ponemos
$$
   L_l=2^l,\qquad d_l=2^{\lceil\log_2(Kl)\rceil},
                  \qquad m_l=L_l d_l
$$
con $K$ una constante absoluta grande. Las longitudes $m_l$ son potencias de dos crecientes. Elegimos posiciones $u_l$ uniformes módulo $m_l$, compatibles por reducción desde todo índice superior, empezando en $l=1$ y eligiendo uniformemente cada extensión posible. A escala $l$ hacemos una partición en bloques de $m_l$ aristas con comienzos $u_l+m_l\mathbb Z$. Cada bloque se divide en $d_l$ intervalos de $L_l$ aristas. Los intervalos a todas las escalas forman una familia diádica anidada, pues $u_{l+1}=u_l$ módulo $L_l$.

Para un intervalo $I$ de esa partición ponemos $\psi_I=L_l^{-1/2}$ en la primera mitad de sus aristas, $-L_l^{-1/2}$ en la segunda y cero fuera. Los vectores son ortonormales. En cada bloque tomamos $d_l$ normales estándar independientes condicionadas a que su palabra de signos esté en $\mathcal C_l$ de (B33) en dimensión $d_l$. Esto se hace en producto entre bloques y niveles, dada la fase completa $(u_l)$. Denotemos por $Z_I$ los coeficientes obtenidos. Cada subfamilia de menos de $d_l/4$ en un mismo bloque es de normales independientes por (B33), dado que los módulos no se condicionaron. Sea
$$
                X(i+1)-X(i)=\sum_{l\ge1}
                       \sum_{I:\ |I|=L_l} Z_I\psi_I(i).              \tag{B38}
$$
A cada nivel interviene sólo un término por arista. La serie converge absolutamente casi seguramente en todas las aristas y en cada norma fija por $\sum_l L_l^{-1/2}<\infty$. Anclamos $X$ en cero. La invariancia por traslaciones enteras de la fase compatible y las leyes idénticas de bloques de un mismo nivel dan estacionariedad.

Cuando los coeficientes son normales independientes sin condicionar, la suma es ruido blanco gaussiano en las aristas, aun dada la fase. En efecto la suma de las varianzas es $\sum_{l\ge1}2^{-l}=1$. Para dos aristas distintas, en la primera escala $j$ en que coinciden en un intervalo están en mitades opuestas, y después siempre en la misma mitad. La covarianza vale $-2^{-j}+\sum_{l>j}2^{-l}=0$. También es cero si nunca coinciden. Al integrar en aristas se obtiene la ley de $Y$.

Para la diferencia $X(t)-X(s)$ sólo contribuyen a cada nivel los intervalos que se cortan parcialmente, a lo sumo dos. La suma de aristas en cada intervalo entero es cero. Por tanto en esos coeficientes la ley condicionada sigue siendo de normales independientes en cada nivel y entre niveles. Esto da la primera línea de (B36), incluso dada la fase. Para la segunda se extiende $n$ a la potencia de dos inmediata superior $n_0$. En cada nivel $a$ la unión sobre los $2^a$ incrementos de longitud $n_0 2^{-a}$ cuesta $\le 2^{a+1}e^{-(v+a)^2/2}$ al umbral $(v+a)\sqrt{n_0 2^{-a}}$. Se suma hasta longitud uno y se descompone cada prefijo en a lo sumo una pieza por nivel. Resulta el techo anunciado con constantes ajustadas.

### 15.2. Cambiar todos los bloques de un nivel

Fijados la fase y los coeficientes de los demás niveles, comparemos la ley de los bloques de un nivel con la que tiene normales independientes. Escribamos $d=d_l$, $L=L_l$, y
$$
          b_I(t)=\sum_{i<t}\psi_I(i).
$$
Esta suma sólo involucra el intervalo finito $I$. Como función del entero $t$, vale cero fuera del interior de $I$, es no negativa y tiene máximo $\sqrt L/2$ en el centro. La contribución en una altura $X(t)$ del nivel considerado es
$$
                \sum_I b_I(t) Z_I-\sum_I b_I(0)Z_I.
$$
Se puede omitir el segundo término al comparar esperanzas de máximos por ser una resta común de media cero condicional en los otros niveles. Tras absorber los demás sumandos en los premios, se compara entonces el máximo de una lista
$$
                        a_i+b_i Z_{I(i)},\qquad
                             0\le b_i\le \sqrt L/2 .
$$
Se permiten ofertas constantes y varias consultas a un mismo coeficiente.

Para que el máximo sea $\le t$ primero han de cumplirse las condiciones deterministas $a_i\le t$ en ofertas constantes. Las restantes se agrupan por coordenada en cada bloque, con condición $B_j$ de la forma $Z_j\le v_j(t)$, donde
$$
           v_j(t)=\min_{i:\ I(i)=j,\ b_i>0}(t-a_i)/b_i .
$$
Si no hay consulta se usa $+\infty$. Fijado un bloque $b$, sea $p_j=\Pr(B_j^c)$ en la ley normal ordinaria, $S_b=\sum_{j\in b} p_j$, $F_b=\prod_{j\in b}(1-p_j)$, y $G_b$ la probabilidad de la intersección en el bloque condicionado. Para cada carácter no constante $h$ de (B33), marcamos un índice $j$ de su soporte. En ese índice se usa
$$
 |\mathbb E[\mathbf1_{B_j}(-1)^{s_j}]|\le p_j
$$
por media cero. En los demás índices $i$ de su soporte se usa que el módulo es $\le\min(1/2,1-p_i)\le\sqrt{(1-p_i)/2}$. Fuera del soporte basta $1-p_i\le\sqrt{1-p_i}$. Por independencia ordinaria el término de ese carácter tiene entonces módulo
$$
    \le p_j\,2^{-(d/4-1)/2}
                   \exp\!\left(-\tfrac12(S_b-p_j)\right).
$$
Al sumar los $2^{d/16}-1$ caracteres no constantes resulta, con $\varepsilon_d=C 2^{-d/16}$,
$$
             |G_b-F_b|\le\varepsilon_d S_b e^{-S_b/2},
             \qquad F_b,G_b\le e^{-S_b/2}.                         \tag{B39}
$$
La segunda cota para $G_b$ usa $F_b\le e^{-S_b}$ y $\varepsilon_d S_b\le1-e^{-S_b/2}$ para $0\le S_b\le d$, válido al elegir $K$ grande. Por independencia entre bloques, telescopar los productos de (B39) da para las distribuciones $F,G$ de los máximos a este nivel
$$
           |G(t)-F(t)|\le\varepsilon_d S(t)e^{-S(t)/2},
               \qquad S(t)=\sum_b S_b(t).                           \tag{B40}
$$
Si alguna condición determinista falla ambas distribuciones valen cero. Sólo hay una cantidad finita de bloques con consultas y el coste en (B40) no crece con esa cantidad.

### 15.3. Integrar el error sin pagar el número de sitios

Sea $a_*=\max_i a_i$. Para $t>a_*$ los umbrales finitos $v_j(t)$ son no negativos y tienen derivada al menos $2/\sqrt L$ salvo en un conjunto finito. Para la densidad normal estándar $\varphi$ se tiene $\int_v^\infty\varphi(u)\,du\le C\varphi(v)$ para $v\ge0$, por el cambio $u=v+w$. En consecuencia $S$ es absolutamente continua en cada intervalo compacto y $-S'(t)\ge c S(t)/\sqrt L$ casi en todas partes a derecha de $a_*$. Por (B40),
$$
    \int_{a_*}^\infty |G-F|\,dt
        \le C\sqrt L\,\varepsilon_d\int_{a_*}^\infty
                                      (-S') e^{-S/2}\,dt
        \le C'\sqrt L\,\varepsilon_d.
$$
A izquierda de $a_*$ la oferta que realiza $a_*$ impone o bien probabilidad nula o bien un umbral $\le 2(t-a_*)/\sqrt L$ a una normal, de idéntica ley marginal en ambos modelos. De ahí $|G-F|\le C\exp(-c(t-a_*)^2/L)$. Al combinar por media geométrica con $|G-F|\le C\varepsilon_d$ de (B40), la integral de esta parte cuesta $C\sqrt{L\varepsilon_d}$. Todos los máximos involucrados son integrables. La diferencia de esperanzas al sustituir el nivel entero es por tanto
$$
                      \le C\sqrt{L_l}\,2^{-d_l/32}.
$$
La cota vale para cualesquiera otros niveles fijos, con sus respectivos premios incluida toda contribución anterior a la sustitución. Se puede integrar y sumar sobre $l$ porque $d_l\ge Kl$. Para justificar el paso desde sustituciones finitas basta que los niveles mayores que $l_0$ tengan contribución tendiente a cero en primera norma para cada lista prefijada. Ello sigue de (B38) en las finitas aristas entre los sitios consultados y el origen, tanto antes como después de cambiar sus leyes. Concluye la última línea de (B36), con una constante independiente de la lista.

### 15.4. El bloque visible en toda ventana grande

Para $n$ grande elegimos el mayor $l$ con $2m_l\le n$. Se tiene $n<2m_{l+1}\le8m_l$ y $d=d_l\asymp_K\log n$. Dentro de $[0,n]$ hay al menos un bloque completo de ese nivel con comienzo entero $s\in[0,m_l)$. Sea $L=L_l$ y usemos los residuos
$$
 R_j(x,s)=x(s+(j-\tfrac12)L)
       -\tfrac12[x(s+(j-1)L)+x(s+jL)],\qquad 1\le j\le d .
$$
En cada intervalo $I$ del bloque, $R_j(X,s)$ vale exactamente $\sqrt L\, Z_I/2$ por ortogonalidad de las funciones de Haar. En efecto el residuo es la mitad de la diferencia de las sumas de aristas de cada mitad. Los signos en ese bloque forman una palabra de $\mathcal C_l$.

Para $Y$ a $s$ entero fijo los residuos son independientes de ley $N(0,L/4)$. Por (B35) y la cota del número de residuos pequeños de §14.3, con probabilidad $\ge1-C e^{-c_0d}$ se está a distancia de Hamming mayor que $\delta d$ de toda palabra de $\mathcal C_l$ y hay menos de $\delta d/2$ residuos de módulo $\le\lambda\sqrt L$, con $\lambda>0$ suficientemente pequeño fijo. Las constantes son absolutas. Podemos imponerlo para todos los $m_l$ comienzos posibles, con coste $\le C m_l e^{-c_0d}\le C e^{-c_0d/2}$ escogiendo $K$ suficientemente grande, ya que $\log m_l=l\log2+\log d$ y $d\ge Kl$. Este suceso se refiere sólo a $Y$ y excluye que una función con el bloque requerido esté a distancia uniforme $\le\lambda\sqrt L/4$ en los enteros de la ventana. Como $\sqrt{L/n}\ge1/\sqrt{8d}$, queda probado (B37) con constantes ajustadas.

### 15.5. Alturas enteras y alcance de la obstrucción

Sea $U$ uniforme en $[0,1)$ independiente del perfil y pongamos $X^\#(i)=\lfloor X(i)+U\rfloor$. El perfil queda anclado en cero. Al trasladar por $k$ y reanclar, se usa el perfil trasladado y reanclado junto a la parte fraccionaria de $X(k)+U$, que sigue siendo uniforme incluso dado todo el perfil. Esto preserva la estacionariedad de los incrementos. La media condicional de cada altura redondeada es la original. Cada diferencia se altera en módulo en a lo sumo uno, con error de media condicional nula. La varianza de cada incremento de longitud $m$ está en $[m,m+1]$. El error sobre cualquier máximo físico es $\le1$. La obstrucción persiste porque cada residuo del bloque cambia a lo sumo en dos unidades y $\sqrt L$ crece. Concretamente en el evento de §15.4 una distancia entre $Y$ y $X^\#$ de a lo sumo $\lambda\sqrt L/8$ es imposible para $n$ grande. Esto se aplica a cualquier acoplamiento, pues el conjunto de perfiles enteros con el bloque aproximado indicado tiene probabilidad uno.

La versión entera satisface así una comparación de máximos normalizada de orden $n^{-1/2}$ en toda lista finita, un control de oscilación más fuerte que el de (559), una tasa de varianza por sitio $O(n^{-1})$ y la barrera inferior $c/\sqrt{\log n}$ en distancia de Wasserstein de orden uno para el perfil interpolado en $[0,1]$. El contraste con (B26) determina el orden que se puede obtener sólo a partir de esos insumos aun para una misma ley en todas las escalas. No hemos construido un equilibrio de BD ni usado su evolución temporal en esta sección. Una mejora funcional de potencia para el equilibrio real requeriría información adicional sobre ese proceso.

## 16. Una respuesta vectorial y aproximación funcional de potencia para el equilibrio de BD

15 de diciembre de 2026, 03:29 −03. **Candidata nueva para revisión adversarial independiente.** Volvemos al BD bilateral clásico de §1 con adhesión, relojes de Poisson unitarios y equilibrio minimizante de gradiente medio $r$. Tomamos una realización estacionaria en incrementos, con los relojes futuros independientes del perfil en cada corte determinista. La estimación se refiere al perfil en una fecha terminal determinista. Es uniforme en $r$ de un compacto interior y cubre $r=0$. Sólo usa [001 v2 §§1–4], [013 v2 §1], [085 v1 §§1–3,6] con [086 v1 §13], [102 v1 §§1–5], [104 v1 §§1–3], [105 v1 §1] y [106 v1 §§1–3], incluidos los insumos indicados allí. Los archivos [102] y [104]–[105] consultados tienen SHA-256 inicial 066ea65490b2, 98db7fb479d8, e71ed805d559. Se puede tomar $0<d<1/6$ menor que la potencia común de (763) y (772).

**Propuesta.** Para cualquier $D>0$ fijo existe un acoplamiento del perfil interpolado $Z_n^{\rm lin}(i/n)=(h_i(0)-h_0(0)+ri)/\sqrt n$ en $[-D,D]$ y un browniano bilateral $\mathcal W$ anclado en cero, con
$$
       \mathbb E\left\|Z_n^{\rm lin}
                    -\sqrt{\chi(r)}\,\mathcal W\right\|_\infty
                       \le C_D n^{-d/7}\log(2+n) .                  \tag{B41}
$$
Aquí $\chi(r)=2M_\infty(r)-r^2$ es la de (775). La misma desigualdad vale para las sumas centradas de gradientes, con cambio de signo. No se usan (778)–(779) ni la curvatura clásica. La información adicional frente a §§13–15 será la respuesta de una pareja de destinos individuales ensayada contra funciones de **todas** las alturas terminales.

### 16.1. Identidad de máximos como función de los premios

Tomamos $m\ge2$ sitios terminales ordenados $x_1<\cdots<x_m$ de $[-n^2,n^2]\cap\mathbb Z$ y dividimos sus índices en dos grupos no vacíos $A,B$, el primero a izquierda del segundo, con separación entre grupos $\ge n^{4/5}$. Escribimos $\mathbf b=\mathbf1_B\in\mathbb R^m$ y $D_B=\sum_{\beta\in B}\partial_\beta$. Con un ancla común, por ejemplo $h_0(0)=0$, ponemos
$$
     X_\lambda=h_{x_\lambda}(0),\qquad
     Y_\lambda=
     \begin{cases}
     X_\lambda,&\lambda\in A,\\
     h_{x_\lambda+1}(0)+r,&\lambda\in B ,
     \end{cases}
     \qquad \Phi(w)=\max_{1\le\lambda\le m} w_\lambda.
$$
En esta sección $X,Y$ son vectores. Usaremos $a\in\mathbb R^m$ para los premios físicos, ahora variables de integración. Sea $I(a)$ el miembro izquierdo de (744) con premios $a$ y precio $z=-r$. Podemos usar allí la orientación de (755), dando la densidad $\widetilde\Gamma$ **sin filtros**. Entonces, como identidad de distribuciones en $a$,
$$
 \begin{aligned}
  \mathbb E[\Phi(Y+a)-\Phi(X+a)]
     = I(a)-r^2\int_0^1 s\,\mathbb E D_B^2
                         \Phi(X+a+sr\mathbf b)\,ds .                \tag{B42}
 \end{aligned}
$$
Precisamos la extensión de (744) a premios variables y el sentido de (B42).

* Para premios reales prefijados, (744) vale para casi todo $z$ por la misma prueba de [102 §§1–3]. Los empates de las dos clases se excluyen omitiendo los precios de la forma $a_\beta-a_\alpha+j$, $\alpha\in A,\beta\in B,j\in\mathbb Z$, pues los núcleos físicos son enteros. El adjunto conmuta con el máximo de las etiquetas con esos premios. Los conos a horizonte acotado y las diferencias de alturas dan integrabilidad en cada premio fijo. Las pruebas de alineación de §2 se hacen en todos los destinos **individuales** de la ventana sin sus premios. La integralidad para comparar los gradientes de las escaleras y de la segunda entrada de §3 sólo es de los perfiles, que allí no llevan premios terminales. La diferencia de máximos tras reanclar se acota independientemente de cualquier premio por el máximo de diferencias de alturas. Así siguen valiendo (745), la estimación integrada del error y el paso por monotonía. No se usa la cota de longitud del intervalo de $J_k$ para los grupos de premios reales. La orientación del cobro se puede cambiar por (755) antes de toda prueba aleatoria, a $a,z$ fijos.
* Para imponer $z=-r$, las dos expresiones de (744) dependen de $a,z$ sólo por $a-z\mathbf b$, esto es, de los premios derechos ya descontados. Por Fubini y el cambio lineal $(a,z)\mapsto(a-z\mathbf b,z)$ la identidad vale para casi todo $a$ al precio fijado. También se pueden excluir los empates internos de las listas futuras en cada grupo, omitiendo los hiperplanos $a_i-a_j\in\mathbb Z$ para $i\ne j$. La cara derecha de (744) muestra que $I(a)$ es localmente integrable. En efecto la resta de las dos lecturas de máximo cuesta como mucho $\max_{\beta\in B}|h_{x_\beta+1}(0)-h_{x_\beta}(0)|$ y el otro término cuesta $|r|$.
* En estas coordenadas (744) dice
$$
 I(a)=\mathbb E[\Phi(Y+a)-\Phi(X+a+r\mathbf b)]
                  +r\,\mathbb E D_B\Phi(X+a+r\mathbf b).
$$
La primera derivada del máximo en la dirección $\mathbf b$ es el indicador de que gana el grupo derecho, fuera de empates. Para $g(s)=\Phi(X+a+sr\mathbf b)$, se tiene $g(1)-g(0)-g'(1)=-\int_0^1 s g''(s)\,ds$ como identidad distribucional en $a$. Puede verse primero al integrar contra una prueba lisa compacta de $a$, que da una función lisa de $s$. Esto prueba (B42), para ambos signos de $r$.

### 16.2. Descomponer la densidad en pares sin precios

A corte $u<0$ sin marca de fondo, escribimos $H_i=h_i(u)$ y $K_i^\lambda$ para el núcleo físico del futuro estricto de $i$ al destino $x_\lambda$, sin premio. El valor es $-\infty$ si falta acceso. Con la misma ancla en toda la realización,
$$
                   X_\lambda=\max_i(H_i+K_i^\lambda).
$$
Una constante común puede cambiarse en todas las alturas según se necesite, pues los intervalos de pago que siguen sólo se trasladan por esa constante.

Fijado $\alpha\in A,\beta\in B$, estudiamos las **dos etiquetas simples** $\alpha,\beta$ con premios cero y precio relativo $t\in\mathbb R$ en la derecha. Cuando dan una interfaz estricta de última izquierda $k$ y primera derecha $j=k+1$, ponemos
$$
      e=K_k^\alpha,\qquad f=K_j^\beta-t,\qquad
      b=-\mathbf1_{\{e>f\}},\qquad \bar h_i=H_{i+b}.
$$
Ambos $e,f$ son finitos. Usamos (554) con ese perfil y esas dos etiquetas. Denotemos por $R$ el máximo de allí y por $R_{\ne o}$ el máximo omitiendo la fila $o$, con $R_{\ne\varnothing}=R$. La altura usada en la oferta de fila $i$ es
$$
                c_i=
                \begin{cases}
                     \bar h_i,&i\le k,\\
                     \bar h_{i+1},&i\ge j.
                \end{cases}
$$
En la notación de [085 §1] ponemos $x=\bar h_k$, $y=\bar h_j$, $w=\bar h_{j+1}$ y, para distinguir las ofertas de los grupos,
$$
 \begin{aligned}
   A_0&=\max(\bar h_{k-1},x+1)+e,& A'_0&=\max(A_0,y+e),\\
   B_0&=\max(w+1,\bar h_{j+2})+f,& B'_0&=\max(B_0,y+f).
 \end{aligned}
$$
Cada uno de los dos términos de la densidad se escribe como longitud del intervalo
$$
                 \max(R_{\ne o},L_0)<\rho<U_0 ,
$$
con la siguiente tabla. Se omiten los precios de empate.

| orientación | término | $o$ | $L_0$ | $U_0$ |
|---|---|---|---|---|
| $e>f$ | 1 | $j$ | $A'_0$ | $w+f$ |
| $e>f$ | 2 | $\varnothing$ | $B_0$ | $y+f$ |
| $f>e$ | 1 | $k$ | $B'_0$ | $x+e$ |
| $f>e$ | 2 | $\varnothing$ | $A_0$ | $y+e$ |

En ausencia de interfaz estricta en $k,j$ la longitud es cero. Denotemos por $\nu_{\alpha\beta}$ la medida del fondo ordinario, $du$ con $u<0$, suma en $k$ y en los dos términos y $dt\,d\rho$ en los intervalos descritos. Por (755) sin filtros y (749) su masa es la de la pareja simple de premios cero, en particular $\le C$ uniformemente. La medida no usa los otros destinos ni los premios $a$.

A cada punto de esta medida le asociamos las cantidades
$$
 \begin{aligned}
  U_\lambda&=\max\left(K_k^\lambda-e,\ K_j^\lambda-f,\
                  \max_{i\le k,\ i\ne o}(c_i+K_i^\lambda)-\rho\right),
                                         &&\lambda\in A,\\
  V_\lambda&=\max\left(K_k^\lambda-e,\ K_j^\lambda-f,\
                  \max_{i\ge j,\ i\ne o}(c_i+K_i^\lambda)-\rho\right),
                                         &&\lambda\in B,\\
  \widehat X_\lambda&=
     \begin{cases}
             X_\alpha+U_\lambda, &\lambda\in A,\\
             X_\alpha+r+V_\lambda, &\lambda\in B .
     \end{cases}
 \end{aligned}                                                       \tag{B43}
$$
En una restricción $i\ne o$ con $o=\varnothing$ no se excluye nada. Se tiene $U_\alpha=0$ y $V_\beta=t$, por las dos preferencias estrictas, la definición de $e,f$ y el nivel $\rho$ por encima de $R_{\ne o}$. Más adelante se comprueba que todas las coordenadas son finitas.

Afirmo la identidad en distribuciones
$$
              I(a)=\sum_{\alpha\in A,\ \beta\in B}
                 \int -\partial_\alpha\partial_\beta
                              \Phi(\widehat X+a)\,d\nu_{\alpha\beta}.
                                                                        \tag{B44}
$$
Para $\alpha\ne\beta$, al derivar el indicador de que gana $\alpha$ con respecto al precio de $\beta$, se tiene
$$
 -\partial_\alpha\partial_\beta\Phi(w)
       =\delta(w_\alpha-w_\beta)\,
                  \prod_{\lambda\notin\{\alpha,\beta\}}
                        \mathbf1_{\{w_\lambda\le w_\alpha\}} .
$$
Esto se interpreta integrando en $w_\beta$ a $w_\alpha$ fijo, con jacobiano uno. En $w=\widehat X+a$ la condición de igualdad es $t=-r+a_\alpha-a_\beta$.

Para comprobar (B44), en la densidad reorientada de los dos grupos a precio $-r$, elijamos la etiqueta $\alpha$ que realiza la oferta izquierda de futuro en $k$ y $\beta$ la oferta derecha de futuro en $j$. Son únicas para casi todo $a$ cuando hay pago. Restemos $a_\alpha$ de todas las ofertas. Las de estas dos etiquetas pasan a ser $K_i^\alpha,K_i^\beta-t$ con el $t$ anterior. Tienen interfaz estricta en $k,j$ también cuando se las considera solas. La orientación es la misma. Las expresiones $L_0,U_0$ y la fila omitida de la tabla, en estas unidades, sólo dependen de esos dos valores centrales, del perfil y de la orientación. El máximo con fila omitida de la pareja simple es menor o igual que el de los grupos. Así el nivel del pago, también tras restar $a_\alpha$, debe pertenecer al intervalo de $\nu_{\alpha\beta}$.

A la inversa, sobre ese intervalo, para que los dos ganadores de futuro sean los indicados y el nivel se siga pagando en los grupos, se necesitan las condiciones siguientes.

* En las filas $k,j$, cada oferta futura adicional, tras restar $a_\alpha$ y sumar $r$ si corresponde al grupo derecho, queda por debajo de $e$ en $k$ y de $f$ en $j$. Esto mantiene los dos ganadores y las preferencias en esas filas. Por cruce, todas las filas viables a izquierda de $k$ son izquierdas y todas las de la derecha de $j$ son derechas. Las vacías no importan.
* En las filas $i\le k$, $i\ne o$, las ofertas izquierdas completas con las alturas $c_i$ quedan por debajo de $\rho$. En las de $i\ge j$, $i\ne o$, se exige lo mismo para las ofertas derechas. Ésta es exactamente la condición de que el máximo con omisión de los grupos quede por debajo de $\rho$. Las otras dos puntas del intervalo de pago son ya las de la tabla.

Para una etiqueta izquierda $\lambda$ esas tres restricciones conjuntas son $a_\lambda-a_\alpha+U_\lambda\le0$. Para una derecha son $a_\lambda-a_\alpha+r+V_\lambda\le0$. Son precisamente las comparaciones con la coordenada $\alpha$ en el producto de indicadores. Las fronteras de nivel se omiten por integración en $\rho$, y los empates de ofertas futuras por integración en $a$. No se ha sustituido la respuesta por una selección basada en los ganadores **terminales** de los grupos. Se usan exclusivamente los ganadores de las listas futuras en las dos filas de la interfaz.

Para dejar explícito el cambio de variables, se multiplica por una prueba no negativa de $a$ de soporte compacto. Para cada pareja elegida en la integral de la izquierda se conserva $a_\alpha$ y los demás precios salvo $a_\beta$, que se cambia por $t=-r+a_\alpha-a_\beta$. También se resta $a_\alpha$ al nivel de pago. El valor absoluto del jacobiano es uno y se obtiene la medida de la derecha al actuar sobre la misma prueba. Tonelli se aplica a las dos contribuciones no negativas de la tabla. Una vez integrado contra la delta, el coste para una prueba compacta es acotado por su norma uniforme, el volumen de la proyección del soporte en las demás coordenadas y la masa finita de cada $\nu_{\alpha\beta}$. Esto permite pruebas con signo y concluye (B44).

### 16.3. Por qué el vector modificado se aproxima al físico

Sea $V$ dos más el máximo de los módulos de los gradientes a $u$ en la unión de las filas viables a cualquiera de los $m$ destinos y sus vecinas hasta distancia siete. Es finito casi seguramente por los conos. En la medida $\nu_{\alpha\beta}$ afirmamos
$$
                   \max_\lambda|\widehat X_\lambda-X_\lambda|
                               \le C_K V .                           \tag{B45}
$$
En efecto, el máximo ordinario sin corrimientos para la pareja es $\max(X_\alpha,X_\beta-t)$. El $R$ reorientado difiere de él en $\le V$ porque cada oferta elegida por clase sólo desplaza la altura una fila, y al no desplazar se puede simplemente tomar el mejor precio de futuro en cada fila. Por (555) las dos ofertas centrales distan $\le C V$ de $R$. El nivel $\rho$ también, pues el primer intervalo positivo termina en $R$, el segundo empieza por encima de $R$ y en ambos la longitud y las diferencias de las ofertas locales son $O(V)$. Más precisamente en el segundo intervalo el extremo superior $y+\min(e,f)$ está a lo sumo a $C V$ de $R$ por (555) y los gradientes locales. Por consiguiente
$$
 \begin{aligned}
   |\rho-X_\alpha|+|\rho+t-X_\beta|+
          |H_k+e-X_\alpha|+|H_j+f-X_\alpha|\le C V .
 \end{aligned}                                                       \tag{B46}
$$
En esta deducción cada oferta ordinaria central está por debajo del máximo de su propio grupo y a distancia $\le C V$ del máximo conjunto.

Por (B46) y $|c_i-H_i|\le V$ en toda fila viable, cada uno de los tres términos de (B43) proporciona la cota superior $\widehat X_\lambda\le X_\lambda+C_K V$, con el coste $|r|$ absorbido. Para la inferior, si $\lambda\in A$, cada oferta desde $i\le k$ está cubierta por el tercer término, o por el primero si se omitió $k$. Para $i\ge j$ con acceso a $x_\lambda$, la conexión desde $j$ a $x_\beta$ y la de $i$ a $x_\lambda<x_\beta$ se cruzan. Intercambiar las continuaciones da acceso desde $j$ a $x_\lambda$ y desde $i$ a $x_\beta$ y
$$
    H_i+K_i^\lambda
       \le X_\beta+K_j^\lambda-K_j^\beta
       \le X_\alpha+K_j^\lambda-f+C V
       \le \widehat X_\lambda+C V.
$$
Para $\lambda\in B$ las ofertas desde $i\ge j$ se cubren con el tercer término o el segundo si se omitió $j$. Desde $i\le k$ se usa el cruce con la ruta de $k$ a $x_\alpha<x_\lambda$ y se tiene
$$
   H_i+K_i^\lambda\le X_\alpha+K_k^\lambda-K_k^\alpha
                              \le\widehat X_\lambda+|r|.
$$
Las coincidencias de origen son admisibles. Así todas las coordenadas de (B43) son finitas, pues cada destino tiene al menos la ruta vertical desde su propia fila. Queda (B45), sin seleccionar ni acotar cuántos destinos están cerca de un empate.

### 16.4. Recuperar funciones del vector sin pérdida de dimensión

Sea $g:\mathbb R^m\to\mathbb R$ lisa, invariante por suma de una constante común, de crecimiento a lo sumo lineal y con derivadas de órdenes uno y dos acotadas. Entonces (B42) y (B44) implican
$$
 \begin{aligned}
 \mathbb E[g(Y)-g(X)]
    &=\sum_{\alpha\in A,\ \beta\in B}
           \int -\partial_\alpha\partial_\beta g(\widehat X)
                                      \,d\nu_{\alpha\beta}\\
    &\quad -r^2\int_0^1 s\,\mathbb E D_B^2g(X+sr\mathbf b)\,ds .
 \end{aligned}                                                       \tag{B47}
$$
La identidad es exacta a cada dimensión finita.

Para probarla se comienza con $g$ de soporte compacto en las diferencias de coordenadas. Sea $\omega$ lisa compactamente soportada en la recta con integral uno y usemos como prueba de $a$ la función $g(-a)\omega(a_1)$, de soporte compacto. En distribuciones,
$$
     (-1)^{m-1}\partial_1\cdots\partial_m \Phi(w)
                =\prod_{i=2}^m\delta(w_i-w_1).
$$
En efecto se deriva primero con respecto a $w_1$ obteniendo el indicador conjunto y después con respecto a cada uno de los otros argumentos. Si $w=a+z$ con $z$ prefijado, el resultado sobre nuestra prueba es
$$
         \int_{\mathbb R} g(z-t\mathbf1)\omega(t-z_1)\,dt=g(z).
$$
Derivadas adicionales en $a$ equivalen a las mismas derivadas en $z$ antes de aplicar esta fórmula, o en el resultado $g(z)$ después. Al aplicar el operador a (B42) y (B44) se obtiene (B47). Los cambios de orden se justifican por compacidad de la prueba y las masas finitas de las medidas. En particular las deltas y sus derivadas aplicadas a una prueba compacta quedan acotadas uniformemente en el vector de traslación, para $m$ fijo. Ninguna constante de ese cálculo interviene en la identidad obtenida.

Para quitar la restricción de soporte, se multiplica $g$ por una función lisa de $((w_i-w_1)/R)_{i=2}^m$, igual a uno cerca del origen y de soporte compacto. Para $m$ fijo las derivadas de orden dos del producto permanecen acotadas independientemente de $R\ge1$ por el crecimiento lineal de $g$ en las diferencias y las derivadas acotadas. Se pasa al límite por convergencia dominada usando las primeras normas de $X,Y$ y sólo la masa de cada $\nu_{\alpha\beta}$ en el término integral. La identidad (B47) ya usa exclusivamente dos derivadas de la prueba. Aunque la deducción haya usado $m$ derivadas distribucionales, no se estimó con error ninguna expresión intermedia.

### 16.5. La masa de cada pareja probada contra todas las alturas

Para una función acotada $\psi$ de $\mathbb R^m$ invariante por suma común, con constante de Lipschitz en la norma uniforme, se tiene
$$
 \left| \int \psi(\widehat X)\,d\nu_{\alpha\beta}
                       -M_\infty(r)\,\mathbb E\psi(X)\right|
       \le C n^{-d}\big(\|\psi\|_\infty+
                              \sqrt n\,\operatorname{Lip}_\infty\psi\big).
                                                                        \tag{B48}
$$
La constante es independiente de $m$, los destinos y la pareja. Los desplazamientos deterministas coordenada a coordenada dentro de $\psi$ tampoco cuestan nada. Normalizamos el paréntesis a lo sumo uno.

Se usa el volumen $\mathcal V$ de [104] para el par simple $\alpha,\beta$. La masa de $\nu_{\alpha\beta}$ fuera del volumen se acota por (755), (746) y [102 §5] sin la prueba, con coste $O(n^{-4})$. En el volumen el $V$ de (B45) admite a $u$ determinista la cota de cola $C n^C e^{-cv}$ al umbral $v$, por los conos hacia todos los destinos, independientes de los gradientes del pasado a ese corte, y (72). Hay a lo sumo $2n^2+1$ destinos. Por (555) y las dos ofertas centrales, integrar en $t,\rho$ a $u,k$ fijo cuesta $\le C V^2$ porque hay longitud de $t$ de orden $V$ y los dos intervalos de pago tienen longitudes $\le C V$. Se puede por tanto imponer $V\le C_0\log n$ con pérdida $O(n^{-4})$ tomando $C_0$ grande después del volumen. Entonces se cumple (756) para la pareja simple por (B46), y (B45) permite cambiar $\psi(\widehat X)$ por $\psi(X)$ con error total $O_K((\log n)/\sqrt n)$. Para volver a la densidad filtrada sin el evento de $V$ la parte descartada se paga por la misma cota. Resulta
$$
     \int\psi(\widehat X)\,d\nu_{\alpha\beta}
        =(\mathsf M_{\alpha\beta}-\mathsf P_{\alpha\beta})(\psi(X))
                           +O_K((\log n)/\sqrt n).
$$
Aquí las medidas de [104] pertenecen al par simple. El signo en (755) ya se eligió al definir $\nu_{\alpha\beta}$. En este paso no se aplica una igualdad de leyes condicionadas a un perfil probado.

Se repite la proyección de [106 §2] para el vector entero. En el estado exterior de la madre superior se suprimen los relojes de **toda** la recta durante la losa temporal del recinto y se evalúan todos los destinos desde el perfil inferior llevado por espera a la cara superior. La altura de origen puede tener cualquier ancla común. Para todas las madres y todos los destinos, las listas desde la cara superior a cualquiera de esos destinos usan orígenes en una caja polinómica salvo probabilidad menor que toda potencia inversa. Durante la losa de duración $4S\asymp n^{1/3}$ la ganancia en cada una de esas columnas es $\le C S$ fuera del mismo tipo de fallo, por (562) para las listas y (72) para la oscilación de entrada. Las uniones son polinómicas y se hacen antes de elegir un par marcado. El volumen es polinómico y las densidades filtradas acotadas por $C(1+(\log n)^3)^2$. Por contracción de cada lectura el vector cambia en norma uniforme en $\le C S$ a ancla común, así que el coste medio de la prueba es $O(n^{-1/6})$ en ambas medidas.

Al aplicar la segunda cota de (763) a esta prueba exterior y volver al perfil terminal, se obtiene
$$
 (\mathsf M_{\alpha\beta}-\mathsf P_{\alpha\beta})(\psi(X))
         =(\lambda_{\alpha\beta}-1)\,
              \mathsf P_{\alpha\beta}(\psi(X))+O(n^{-d}).
$$
Para la medida de separación se inserta la marca de la pareja. En el recorte de [102 §5] la altura en la columna de la marca cambia en $\le C\log n$ por los gradientes locales. Aunque los demás destinos no hayan sido usados al definir esa marca, cada lectura cambia en a lo sumo la misma cantidad por contracción en el futuro común. Por Mecke y unicidad de la separación en la imagen, $\mathsf P_{\alpha\beta}(\psi(X))=\mathbb E\psi(X)+O((\log n)/\sqrt n)$, incluyendo el recorte de volumen. Finalmente (757) y (772) dan $\lambda_{\alpha\beta}-1=M_\infty(r)+O(n^{-d})$. Esto demuestra (B48). La estimación usa [105] únicamente para **pares simples con premios físicos cero**.

### 16.6. Abrir un sitio para funciones suaves e insertar una normal

Sea $f$ lisa invariante por suma común, Lipschitz y con derivadas de orden dos acotadas y Lipschitz. Escribimos
$$
   L_2(f)=\max_{\alpha\in A,\beta\in B}
       \big(\|\partial_\alpha\partial_\beta f\|_\infty+
             \operatorname{Lip}_\infty(\partial_\alpha\partial_\beta f)\big).
$$
Se usa en $f$ la escala $\sqrt n$ y se admiten desplazamientos deterministas arbitrarios $p\in\mathbb R^m$. En (B47) tomamos $g(w)=f(w/\sqrt n+p)$. En el primer término se aplica (B48) a cada $-\partial_\alpha\partial_\beta g$, a coste $\le C n^{-1-d} L_2(f)$ por pareja. Por invariancia de $f$,
$$
             D_B^2 f=-\sum_{\alpha\in A,\beta\in B}
                              \partial_\alpha\partial_\beta f .
$$
Por ello el primer término queda, salvo la suma de errores, en $n^{-1}M_\infty(r)\mathbb E D_B^2 f(X/\sqrt n+p)$. En el término triangular se retira el desplazamiento $sr\mathbf b/\sqrt n$ con coste $\le C_K n^{-3/2}|A||B|L_2(f)$. Se tiene así
$$
 \begin{aligned}
 \big|\,\mathbb E[f(Y/\sqrt n+p)-f(X/\sqrt n+p)]
            -\tfrac{\chi(r)}{2n}\mathbb E D_B^2 f(X/\sqrt n+p)\,\big|
                 \le C |A||B|n^{-1-d} L_2(f).
 \end{aligned}                                                        \tag{B49}
$$
El coeficiente es $M_\infty-r^2/2$, con signo positivo por (775).

Tomemos $\xi$ normal centrada de varianza $\chi(r)$ independiente del perfil. Por Taylor a orden dos en la dirección $\mathbf b$, al pasar de $X/\sqrt n+p$ a $(X+\xi\mathbf b)/\sqrt n+p$ aparece el mismo término de segundo orden de (B49). El resto en esperanza cuesta $\le C n^{-3/2}|A||B| L_2(f)$ porque $D_B^2 f$ tiene constante de Lipschitz a lo sumo $|A||B| L_2(f)$ y $\|\mathbf b\|_\infty=1$. Pongamos
$$
 Z(x)=(h_{x_\lambda}(0)-h_0(0)+r x_\lambda)_{\lambda=1}^m .
$$
Al incorporar los centros deterministas a $p$ obtenemos
$$
 \left|\mathbb E f(Z(x+\mathbf b)/\sqrt n+p)
       -\mathbb E f((Z(x)+\xi\mathbf b)/\sqrt n+p)\right|
       \le C |A||B| n^{-1-d} L_2(f).                               \tag{B50}
$$
La comparación abre una unidad entre los dos grupos y ya admite una normal continua. No hay que redondear premios ni incrementar muchas veces antes de cambiar la ley.

### 16.7. Pruebas Lipschitz en una malla de tamaño potencia

Tomemos $a=2d/7$, $b=d/7$, $\epsilon=n^{-b}$ y $s_n=\lceil n^{1-a}\rceil$. Usamos las filas múltiplos de $s_n$ entre los dos múltiplos que encierran a $[-Dn,Dn]$ por primera vez. Son $m\le C_D n^a$, incluyen cero y se denotan en orden por $x=(x_1,\ldots,x_m)$. Consideremos una función $f_0:\mathbb R^m\to\mathbb R$ invariante por suma común con constante de Lipschitz $\le2$ en la norma uniforme. Suavizamos una sola vez mediante
$$
       f(w)=\mathbb E f_0(w+\epsilon N)
$$
con $N$ un vector de normales estándar independientes. Se conserva la invariancia y
$$
        \|f-f_0\|_\infty\le C\epsilon\sqrt{\log(2+m)},\qquad
             L_2(f)\le C\epsilon^{-2}
$$
para todas las divisiones en grupos. En efecto para $\alpha\ne\beta$ la derivada mixta es $\epsilon^{-2}\mathbb E[f_0(w+\epsilon N)N_\alpha N_\beta]$. Al comparar dos argumentos esto da el control Lipschitz sin factor dimensional. Para la norma uniforme se resta dentro de la esperanza el valor con la coordenada $N_\alpha$ puesta a cero, con coste $O(\epsilon^{-1})$ después del prefactor. La misma convolución da derivadas de todo orden a $m$ fijo. El error entre las funciones se estima por el máximo de los módulos de las normales.

Acortamos sucesivamente cada uno de los $m-1$ intervalos de la malla en pasos de una fila hasta longitud $\lambda=\lceil n^{4/5}\rceil$. Las posiciones permanecen dentro de $[-n^2,n^2]$, todos los grupos de la izquierda y derecha de cada corte están separados por al menos $\lambda$ en la configuración corta, y hay a lo sumo $C_D n$ pasos. Se añade a los premios de todas las coordenadas de la derecha de cada corte una copia nueva independiente de $\xi/\sqrt n$. Aplicamos (B50) desde la distancia larga a la corta, condicionando en las normales de los pasos previos, que son independientes del perfil. Se suman diferencias de esperanzas para la misma función $f$. El coste es a lo sumo
$$
                   C_D m^2 n^{-d}\epsilon^{-2}.
$$
La configuración final de los $Z$ tiene diámetro espacial $(m-1)\lambda$. Por (559), después de restar el valor común de la primera coordenada por invariancia, se puede quitar todo ese perfil con coste $\le C\sqrt{m\lambda/n}$ en primera media. Se repone en cada intervalo una normal independiente de varianza $\lambda\chi(r)/n$. El máximo de las sumas parciales de esas nuevas normales cuesta $\le C\sqrt{m\lambda/n}$ por su ley de browniano en una malla. Se obtienen así incrementos independientes de las varianzas exactas de $\sqrt{\chi(r)}\mathcal W(x_i/n)$ en la malla inicial. La constante común de anclaje no interviene en $f$, aunque esté correlacionada con los incrementos.

Al volver a $f_0$ en los dos extremos el coste total queda
$$
 C_D\left(n^{-b}\sqrt{\log(2+n)}
       + n^{2a+2b-d}+n^{a/2-1/10}\right)
             \le C'_D n^{-d/7}\sqrt{\log(2+n)}.                    \tag{B51}
$$
Se usó $2a+2b-d=-d/7$ y $d<1/6$. Es una cota uniforme sobre todas esas pruebas $f_0$. Para una prueba arbitraria de constante de Lipschitz uno en los valores de la malla, basta componerla con la resta de la coordenada de fila cero a todas las demás y a sí misma. La nueva constante es a lo sumo dos y la prueba es invariante. Los dos perfiles reales a comparar están ya anclados en cero.

### 16.8. Del control de pruebas al acoplamiento

Recordamos una justificación del paso para no introducir una hipótesis sobre acoplamientos en dimensión creciente. Para dos leyes de soporte finito en un espacio métrico sea $\pi$ una asignación de masas a pares que respete las marginales y minimice el coste medio, existente por compacidad. En la unión de los soportes ponemos aristas dirigidas de $i$ a $j$ de coste $d(i,j)$ para todos los pares, y además de $j$ a $i$ de coste $-d(i,j)$ cuando $\pi(i,j)>0$. No hay ciclo de coste negativo. En efecto se pueden agrupar los tramos de aristas ordinarias en una usando la desigualdad triangular y separar dos aristas negativas consecutivas por una ordinaria de coste cero. Un ciclo así alternado permitiría retirar una masa pequeña en las parejas de las aristas negativas y ponerla en las ordinarias, conservando marginales y mejorando el coste. Se toman multiplicidades si hace falta.

La distancia dirigida mínima desde un vértice fijo da entonces una función $u$ con $u(j)-u(i)\le d(i,j)$ y con igualdad para $\pi(i,j)>0$. Es Lipschitz de constante uno y el coste mínimo es la diferencia de sus medias. Se extiende al espacio por $\min_i(u(i)+d(i,\cdot))$. Para las leyes de malla, de primeras normas finitas, se discretizan ambas en una caja acotada con error arbitrariamente pequeño en primera norma, poniendo el resto en cero. El coste de las discretizadas queda acotado por (B51) más los dos errores por la extensión Lipschitz. Se muestrean los vectores originales y los dos perfiles completos según sus respectivas distribuciones condicionales en cada celda de la asignación finita. Escogiendo los errores menores que $n^{-d/7}$ se obtiene un acoplamiento con la cota de (B51) en la malla, ajustando la constante.

En cada uno de los intervalos de malla de largo $s_n/n$ las oscilaciones de ambos perfiles admiten una cola exponencial en unidades $\sqrt{s_n/n}$ por (559), invariancia espacial de los incrementos y el máximo browniano. Para el perfil interpolado basta el máximo en las filas. La media de la mayor oscilación sobre los $m-1$ intervalos es por tanto $\le C_D n^{-a/2}\log(2+n)$. Sumando al error de malla se obtiene (B41).

El argumento permite usar el acoplamiento junto a relojes futuros independientes, tomando su producto con la ley de dichos relojes. Para cualquier $0<\delta<d/7$ la probabilidad de que la distancia exceda $n^{-\delta}$ está acotada por $C_D n^{-d/7+\delta}\log(2+n)$. Se obtiene además error de potencia en toda norma fija por interpolación con los momentos del supremo en cada marginal. Todas estas conclusiones corresponden a una pendiente fija por ley, con cotas uniformes al variarla en el compacto. No se ha acoplado simultáneamente una familia de pendientes ni identificado la ley del paisaje.

### 16.9. Alcance, ventanas crecientes y controles

Por el cambio de escala browniano, aplicando (B41) a $N=\lceil n^{1+\sigma}\rceil$ con $D=1$ y reescalando, se obtiene en $[-n^\sigma,n^\sigma]$ coste
$$
        C_\sigma n^{\sigma/2-(1+\sigma)d/7}\log(2+n)
$$
en la normalización $\sqrt n$. Es de potencia para $0\le\sigma<2d/(7-2d)$. También se pueden comparar pruebas elegidas por cualquier variable independiente de los perfiles, si el control de Lipschitz y la integrabilidad se preservan. El caso de máximos a premios arbitrarios sigue por la constante de Lipschitz uno. Con $\sigma=d/20$ se recupera, por ejemplo, la tasa requerida para [107] y [108], ajustando $d$ al exponente común indicado al principio. Esta derivación podría acortar el paso a [107] en un manuscrito que ya incluya (B47). La demostración mediante premios enteros en [107] proporciona una comprobación de la comparación escalar por otra vía.

Como control de signos en $m=2$ se toma $g(w)=\varphi(w_2-w_1)$ con dos derivadas acotadas y las condiciones de §16.4. En (B47) el primer término queda en $\int\varphi''(t+r)\,d\nu_{12}$ porque $\widehat X_2-\widehat X_1=t+r$. El segundo da $-r^2\int_0^1 s\,\mathbb E\varphi''(X_2-X_1+sr)\,ds$. Es la fórmula escalar con el triángulo exacto de (747). Para una prueba que usa sólo diferencias dentro de un mismo grupo, todos los términos se anulan por separado, como requiere la estacionariedad espacial.

En una comprobación auxiliar en memoria el 15 de diciembre a las 03:33 −03 usé 40 000 cajas aleatorias de 4 a 13 filas con hasta ocho destinos, premios reales, $r\in[-2,2]$, alturas enteras y hasta cinco veces el ancho en marcas, con semilla 416321. Calculé por el adjunto los núcleos físicos. Comparé los cuatro pagos directos de (554) reorientado a precio $-r$ con la suma de intervalos de parejas simples después de imponer los umbrales de (B43). Hubo 279, 301, 232 y 274 pagos positivos por caso en orden de la tabla. Se descartaron 3 038 intervalos de parejas por las restricciones de los demás competidores. No hubo discrepancias de longitud mayores que $10^{-9}$. Este control sólo busca fallos del álgebra local. La demostración de (B44) y las cotas de (B48) son analíticas.
