# Revisión adversarial de [264] · Logaritmo en la contribución individual

**14 de diciembre de 2026. Dictamen favorable.** Revisé [264](264_logaritmo_individual_y_desarrollo_a_todos_los_ordenes.md), SHA-256 abreviado 0194807f86a39796, partiendo de [03, (1), §2 y (7)](03_puente_todas_las_escalas.md), b8acf0e67e56bfe0, y cotejando [143](143_tercer_termino_del_costo_individual.md), 08e20f4c5a0f0836. Se sostienen (1)–(5), las tasas de resto y el algoritmo a todo orden fijo. Confirmo el coeficiente $-2c_0/9$ de $x^3\log x$ en $G_{1+x}$ y el coeficiente **positivo** $\kappa^2 c_0/9$ de $\ell^{-5/2}\log\ell$ en $\kappa_D p(\ell)$. No encontré una brecha. El resultado se refiere al término individual calibrado. Sigue sin determinarse la contribución logarítmica total de la forma.

Los §§1–3 revisan la demostración propuesta. Los §§4–6 dan una comprobación independiente mediante la tercera diferencia finita. Esta comprobación permite además expresar $g_*,d_*$ sin sumas infinitas. Dejo esa variante separada para su propia verificación antes de incorporarla.

## 1. Normalización y operadores

Escribo $c=c_0$, $q=2m+1$, $h_m(n)=(m+1-n)(m+2-n)\mathbf1_{\{0\le n\le m\}}$ y $w_m=B_m/((m+1)^2(m+2))$. El sumando de [03] tiene el multinomial de $(m,m,n)$, el factor de ganchos $h_m(n)/((m+1)^2(m+2))$ y la masa $\mu^{2m}/(2\mu+1)^{2m+n+1}$. Se verifica exactamente
$$
 \frac{1-\xi}{2}B_m p_m(n)
 =\frac{(2m+n)!}{(m!)^2 n!}
             \frac{\mu^{2m}}{(2\mu+1)^{2m+n+1}} .
$$
En particular la contribución $m=n=0$ a $G_\mu$ es $u$, no uno. Se conservó el factor de permanencia de [03, §2]. La raíz mayor de $z+z^{-1}=2+1/\mu$ es la escrita en [264]. La serie de [03, (7)] da el inverso de $z_+(\mu)-\mu G_\mu$ para $\mu$ suficientemente próximo a uno por la derecha, que es todo lo necesario en la inversión.

El evento de a lo sumo $m$ fracasos antes del éxito número $q$ equivale a tener a lo sumo $m$ fracasos en $3m+1$ ensayos. Con $u'=-2/(3-\xi)^2$ y $u/(1-u)=(1-\xi)/2$,
$$
 \left(u\partial_u+\frac{qu}{1-u}\right)p_m(n)=n p_m(n),\qquad
 u\partial_u=-A\partial_\xi .
$$
El producto de los operadores de [264, §2] no tiene ambigüedad de orden porque difieren en la identidad y conmutan. Al expandirlo, la derivación de $b_2$ aporta $A(m+1/2)$ al término constante y la de $A$ aporta $AA'$ al de primera derivada. Resultan exactamente
$$
 (m+1)(3/2+\xi^2(m+1/2)),\qquad 2\xi A(m+1),\qquad A^2.
$$
Contra $w_m$ esto da (3). La derivada de la cola binomial por telescopía es $-(3m+1)\binom{3m}m u^m(1-u)^{2m}$. Los signos de esa derivada y de $u'$ se cancelan. Al multiplicar por $B_m$ queda $\omega(3m+1)C_m t^m$, incluido $m=0$. Además $t'=-54\xi/(3-\xi)^4$ y $1-t=\xi^2(9-\xi)/(3-\xi)^3$. En compactos de $0<\xi<1$ las derivadas de (4) convergen localmente de modo uniforme por decaimiento geométrico. La continuidad de $P,Q,R$ en cero se obtiene por sus series originales. No hace falta que $Q'$ tenga límite finito allí.

## 2. Restos y algoritmo

El cociente de $C_m$ es $(m+1/3)(m+2/3)/(m+1)^2$ y Stirling da $m C_m\to c$. En la recurrencia de $T_m=m C_m/c$ pongo $r_m=1+2/(9m(m+1))$ y $S_m=1+\sum_{j=1}^K b_j m^{-j}$. El coeficiente nuevo en $S_{m+1}-r_m S_m$ es $-j b_j$ en grado $j+1$ de $1/m$. Por ejemplo $b_1=-2/9$ y $b_2=2/81$. Si $\rho_m=S_{m+1}-r_m S_m$, al iterar hacia atrás,
$$
 |S_m-T_m|\le \sum_{l=m}^{\infty}\frac{|\rho_l|}{r_m\cdots r_l}
 \le\sum_{l=m}^{\infty}|\rho_l| .
$$
El término en el extremo superior desaparece por el límite común. La cancelación hasta grado $K+1$ da $\rho_l=O_K(l^{-K-2})$ con constante efectiva por el denominador común. Tras multiplicar por $(3m+1)c\,a_W(m)/m$ y truncar resulta (5). Los primeros grados son $3,2,1$ para $R,P,Q$ y su coeficiente común es $3c$.

En $E_W^{(j)}$ la cola tras $M\ge1$ queda acotada en todo $[0,1]$ por $C_K M^{j-K}/(K-j)$ para $0\le j\le K-1$. Esto justifica ambos Taylor de §3 con errores de valor y derivada obtenidos por separado. El término $m=0$ de $H_W$ es $a_W(0)$. Para $P(0),Q(0)$ las colas son respectivamente $O(M^{-3/2})$ y $O(M^{-1/2})$ por la cota de $B_m$ indicada. Se pueden evaluar los coeficientes a precisión prefijada.

Para $k\ge2$, la derivación en $y$ da $-\operatorname{Li}_{k-1}(1-y)/(1-y)$. La integración del resto de la serie geométrica multiplicado a lo sumo por $C_k(1+|\log y|)$ permite truncar a cada grado. El coeficiente del primer logaritmo se multiplica por $-1/(k-1)$ al pasar de $k-1$ a $k$, partiendo de $-1$. La derivación respecto de $t$ lleva el signo opuesto. En $H_R'$ no aparece una singularidad $1/y$ porque $d_{R,1}=0$.

Al tomar $K=N+5$, los residuos de $E_W$ en valor y de $t'E_R'$ son $O_N(\xi^{2N+8})$ y $O_N(\xi^{2N+7})$. El grado $N+4$ para los polilogaritmos también basta usando las fórmulas exactas de derivación. En $P,Q$ se integra desde cero una derivada acotada por $C(1+|\log\xi|)$, primero desde una punta positiva y luego por continuidad. Todos los factores restantes son analíticos cerca de cero, salvo el logaritmo explícito. El cambio a $x$ usa $\log\xi=\log x-\log(1+x)$. Esto deja el resto general de (1). En la inversión, el término constante del denominador es $\kappa^{-1}>0$ y los coeficientes de grado $n\ge1$ son afines en $\log x$. Los del inverso son polinomios de grado a lo sumo $n$ por inducción. Multiplicar el inverso truncado por el denominador deja error $O_N(x^{N+1}(1+|\log x|)^{N+1})$, que se divide por una función separada de cero.

## 3. Coeficiente y signos de la tabla

Los términos iniciales con logaritmo de $H_R,H_P,H_Q$ son $-3cy^2\log y/2$, $3cy\log y$, $-3c\log y$. Con $\omega(0)=2/9$ y $\log y=2\log\xi-\log3+O(\xi)$, los multiplicadores de $c\log\xi$ son
$$
 \begin{array}{c|ccc}
 &R'&P'&Q'\\ \hline
 &-2\xi^4/27&4\xi^2/9&-4/3\\
 \end{array}
 \qquad
 \begin{array}{c|ccc}
 &R''&P&Q\\ \hline
 &-8\xi^3/27&4\xi^3/27&-4\xi/3 .
 \end{array}
$$
En $R''$ el primer logaritmo proviene de $\omega t'H_R'$, pues $H_R'$ contiene $+3cy\log y$ y $\omega'H_R$ sólo da logaritmo desde grado cuatro. En (3) los cuatro aportes al coeficiente cúbico antes del prefactor son $2/9,-4/3,4/3,-2/3$. Multiplicar por $1/2$ da $-2/9$. No hay logaritmos de grados inferiores y el cambio de variable preserva el primero. En el inverso se multiplica ese coeficiente por $\kappa^2$ y en el paso de $\log x$ a $\log\ell$ por $-1/2$. Un producto de dos logaritmos aparece recién en grado seis del inverso, ocho tras multiplicar por $\xi^2$. Así el resto específico en (2) admite una sola potencia de $1+\log\ell$.

## 4. Recálculo independiente por diferencias finitas

Para este control parto directamente de la masa de [03]. Uso la identidad de diferencias de [revisión de 143, §3](revision_143.md) hasta un orden más, manteniendo $\xi>0$ al llegar al tercer orden. Defino
$$
 \theta=(1-\xi)/2,\qquad
 Y(\xi)=\frac{2G_{\mu(\xi)}}{1-\xi}
       =\sum_{m\ge0} w_m\,\mathbb E_\theta h_m(N_q),
 \qquad \mathbb E_\theta z^{N_q}=(1+\theta(1-z))^{-q}.
$$
En efecto $\theta/(1+\theta)=u$. Al derivar la generadora en $\theta$ aparece $q(z-1)$ por la generadora de $N_{q+1}$. Comparando coeficientes, la derivada de la esperanza es $q\,\mathbb E_\theta\Delta h_m(N_{q+1})$, con $\Delta h(n)=h(n+1)-h(n)$. Para $n\ge0$,
$$
 \Delta h_m(n)=-2(m+1-n)_+,\qquad
 \Delta^2h_m(n)=2\mathbf1_{\{n\le m\}},\qquad
 \Delta^3h_m(n)=-2\mathbf1_{\{n=m\}} .
$$
Hasta el orden dos, cada sumando con sus factores de derivación es $O((m+1)^{-3/2})$ uniformemente hasta cero. En orden tres queda para $\xi>0$
$$
 \begin{aligned}
 Y'''(\xi)
 &=\frac14\sum_{m\ge0} w_m q(q+1)(q+2)
     \binom{3m+3}m(1-u)^{2m+4}u^m\\
 &=\frac{108}{(3-\xi)^4}
         \sum_{m\ge0} C_{m+1}\frac{m+1}{m+2}\,t^m .
 \end{aligned}                                                     \tag{A}
$$
El factor $1/4$ es $(-1/2)^3(-2)$. El cociente factorial obtiene $(3m+3)!/(m!)^3$ antes de restituir $4^{-m}$ y el denominador de $w_m$. La última serie converge localmente con todas sus derivadas para $0<\xi<1$, justificando la tercera derivación. Sólo con $C_n=c/n+O(n^{-2})$, (A) ya da $Y'''=-(8c/3)\log\xi+O(1)$, y por tres integraciones el coeficiente de $x^3\log x$ en $G$ es $-2c/9$.

Comprobé también los datos iniciales. Para este párrafo pongo $A_m=B_m/(2(m+1))$, $e_m=(3m+1)C_m/(6(m+1)^2(m+2))$ y $F_m,p_m$ evaluados en $\xi=0$. La suma por partes de [03, §4] usa $A_m(F_m-F_{m-1})=-e_{m-1}/9$ para $m\ge1$. Sustituyendo el cociente de $C_m$ se verifican las dos telescopías
$$
 r_m C_m-r_{m+1}C_{m+1}=6e_m,\quad
 (27m+9)C_m-(27m+36)C_{m+1}=6(m+2)e_m ,
 \quad r_m=\frac{243m}8+\frac{27}4+\frac9{4(m+1)} .
$$
Por tanto [03, (11)] da $G=1/3+(8/9)\sum e_m=5/3-9c/2$. Asimismo $\sum (m+2)e_m=3/2-9c/2$ y $\sum A_m F_m=2/3-(2/9)\sum(m+2)e_m=1/3+c$ usando $\sum_{j\ge m}A_j=2(m+1)A_m$.

La primera diferencia en $Y'(0)$ usa $N_{2m+2}$ de media $m+1$. La recurrencia de sus masas da
$$
 \mathbb E_{1/2}(m+1-N_{2m+2})_+
 =\tfrac12(3m+2)\Pr_{1/2}(N_{2m+2}=m).
$$
Así $Y'(0)=2\sum_{m\ge0}C_{m+1}/(m+2)=9c-2$, por $(n+1)C_{n+1}-nC_n=2C_n/(9(n+1))$. En la segunda diferencia, $\Pr_{1/2}(N_{2m+3}\le m)=F_{m+1}-p_{m+1}(m+1)$. Por ello
$$
 Y''(0)=4\sum_{n\ge1}A_n(F_n-p_n(n))=4/3-2c,
$$
pues $A_np_n(n)=C_n/(3(n+1))$ y el sumando de índice cero se anula. Con $Y=2(1+x)G_{1+x}$ y $x=\xi/(1-\xi)$, se obtiene $g_1=2/3-2G$, $g_2=4-14c$ para los coeficientes lineal y cuadrático de [264, (1)].

## 5. Constantes ordinarias de los dos desarrollos

Sean $F(t)=\sum_{n\ge0}C_n t^n$ y $H(t)=\sum_{n\ge0}C_n t^n/(n+1)$. La suma de (A) es $(F(t)-H(t))/t$ y la telescopía anterior da $H(1)=9c/2$. Para $t=1-y$ la representación integral es
$$
 \frac{F(1-y)}c=
 \int_0^1 s^{-1/3}(1-s)^{-2/3}(1-(1-y)s)^{-1/3}\,ds
 =\int_0^\infty (1+y/r)^{-1/3}(1+r)^{-2/3}\frac{dr}{r}.
$$
La primera igualdad se verifica expandiendo el último factor. El término inicial integra a $2\pi/\sqrt3$ por el cambio $s=v^3/(1+v^3)$ y fracciones simples. La razón de coeficientes es la de $C_n$ por integración por partes. La segunda igualdad usa $r=(1-s)/s$.

Con $B_a(r)=(1+r)^{-a}$ y $a>0$ se tiene
$$
 I_a=\int_0^\infty (B_a(r)-\mathbf1_{\{r<1\}})\frac{dr}{r}
     =\int_0^1\frac{s^{a-1}-1}{1-s}\,ds.
$$
Basta restar $B_1$ en vez del indicador, pues $I_1=0$. En la integral de $F$ se resta el indicador a $B_{2/3}$ y por dominación se obtiene $I_{2/3}$ en el límite. La parte retirada vale $\int_y^\infty B_{1/3}(r)\,dr/r=-\log y+I_{1/3}+o(1)$. Sustituyendo $s=v^3$ sale
$$
 I_{1/3}+I_{2/3}=3\int_0^1\frac{1+2v}{1+v+v^2}\,dv=3\log3 .
$$
Además, los coeficientes de $F(t)+c\log(1-t)$ y de $H(t)$ son $O(n^{-2})$ para $n\ge1$. Usar $1-(1-y)^n\le\min(ny,1)$ mejora los dos errores de límite a $O(y(1+|\log y|))$. En consecuencia
$$
 Y'''(\xi)=-\frac{8c}3\log\xi
       +\frac{4c}3\left(4\log3-\frac92\right)
       +O(\xi(1+|\log\xi|)).
$$
Se integra tres veces desde cero, permitido por la continuidad de $Y''$ y la integrabilidad de la última expresión. La primitiva triple de $\log\xi$ con datos nulos es $\xi^3(\log\xi-11/6)/6$. El resto integrado es $O(\xi^4(1+|\log\xi|))$. Escribiendo $L=-2c/9$, la comparación cúbica da
$$
 12(G+3g_1+3g_2+g_*)+22L=\frac{4c}3(4\log3-9/2).
$$
Por tanto
$$
 \boxed{g_*=-\frac{17}3+c\left(\frac{524}{27}+\frac49\log3\right)}
 \qquad (g_*\simeq-0.1821351556).
$$

Uso ahora $A,B$ de [143, §1], distintos de la función $A$ de [264]. El coeficiente cúbico de $z_+(1+x)$ es $z_3=-1/2-61/(50\sqrt5)$. Con $Z_3=z_3-g_2-g_*$, el denominador es
$$
 \kappa^{-1}-Ax+Bx^2+(Z_3-L\log x)x^3+O(x^4(1+|\log x|)).
$$
Dividiendo y multiplicando por $x^2(1-2x+3x^2-4x^3+O(x^4))$ se recuperan $-b_P=\kappa^2 A-2\kappa$ y $c_{\rm ind}=3\kappa-2\kappa^2A+\kappa^3A^2-\kappa^2B$. El término ordinario siguiente es
$$
 \boxed{d_*=-4\kappa+3\kappa^2 A-2\kappa^3 A^2+2\kappa^2 B
               +\kappa^4 A^3-2\kappa^3 AB-\kappa^2 Z_3}.
$$
Numéricamente $d_*\simeq-0.8241562634$ y $-\kappa^2L/2\simeq0.00637549167$. El error final es $O(x^6(1+|\log x|))$, como en (2).

## 6. Control independiente del algoritmo de órdenes superiores

El propio cociente de $C_n$ da $H(t)=(9/2)(1-t)F'(t)$ y
$$
 t(1-t)F''(t)+(1-2t)F'(t)-\tfrac29F(t)=0.
$$
La ecuación es la misma en $y=1-t$. Para verificar los coeficientes de (A) se puede usar
$$
 F(1-y)=\sum_{n\ge0}(a_n\log y+b_n)y^n,\qquad
 a_0=-c,\qquad b_0=3c\log3 .
$$
Con $r_n=C_{n+1}/C_n$, la sustitución da
$$
 a_{n+1}=r_n a_n,\qquad
 b_{n+1}=r_n b_n+\frac{(2n+1)a_n-2(n+1)a_{n+1}}{(n+1)^2}.
$$
Como $0<r_n<1$, los $a_n$ son acotados y $b_n=O(1+\log(n+1))$. La suma converge con derivadas en compactos de $0<y<1$ y satisface la ecuación. La diferencia $Z$ con $F(1-y)$ tiende a cero por §5. Al dividir por la solución $F(y)$, positiva con límite uno, se obtiene $(Z/F(y))'=\mathrm{constante}/(y(1-y)F(y)^2)$ por la ecuación. El límite nulo obliga a que la constante sea cero y luego a que $Z=0$. Esto justifica la serie usada en este control. Truncar a grado $l$ deja error $O_l(y^{l+1}(1+|\log y|))$ tanto para la función como para su derivada multiplicada por $y$. Con (A), los tres datos en cero e inversión se dispone así de una segunda regla para cualquier grado fijo.

Como comprobación aritmética auxiliar usé racionales para cada $0\le m\le40$ y $\xi=0,1/100,2/5,11/12$. Coincidieron (3) a índice fijo con la suma original en $n$, y (A) a índice fijo con la derivada explícita de la misma suma después de normalizar por $2/(1-\xi)$. El caso $\xi=0$ en orden tres sólo se verificó término a término a $m$ fijo. La suma de terceras derivadas diverge allí, como exige el logaritmo.
