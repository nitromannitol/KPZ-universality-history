# Revisión independiente de la variante de [264] por terceras diferencias

**14 de diciembre de 2026. Dictamen favorable.** Revisé los §§4–6 de [la revisión de 264](revision_264.md), SHA-256 abreviado 0a1bb409b195f6d8. Se sostienen (A), las tres condiciones iniciales, las expresiones cerradas de $g_*$ y $d_*$, los decimales y el algoritmo de cualquier orden fijo. No encontré una brecha ni una corrección necesaria. La tercera derivada se suma para $\xi>0$ y se integra hacia el extremo singular. La serie de terceras derivadas no tiene valor finito en cero.

Partí de [03, (1), §2 y (7)](03_puente_todas_las_escalas.md), versión b8acf0e67e56bfe0. Usé [143, §1](143_tercer_termino_del_costo_individual.md), versión 08e20f4c5a0f0836, para cotejar las constantes y [264, §1](264_logaritmo_individual_y_desarrollo_a_todos_los_ordenes.md), versión 0194807f86a39796, para los órdenes solicitados. La verificación no requiere las transformaciones de los §§2–4 de [264]. El alcance es el costo individual calibrado.

## 1. Diferencias y derivación

Pongo $x=\mu-1$, $\xi=1-1/\mu$, $\theta=(1-\xi)/2$, $u=(1-\xi)/(3-\xi)$, $q=2m+1$, $h_m(n)=(m+1-n)(m+2-n){\bf1}_{0\le n\le m}$ para $n\ge0$. Sean
$$
 B_m=4^{-m}\binom{2m}m,\qquad
 w_m=\frac{B_m}{(m+1)^2(m+2)},\qquad
 C_m=\frac{(3m)!}{27^m(m!)^3},\qquad c=\frac{\sqrt3}{2\pi}.
$$
Denoto por $f_{m,n}$ el entero $F(m,m,n)$ de [03]. La contribución de $m$ a $Y=2\mu G_\mu$ es exactamente
$$
 Y_m(\xi)=2\sum_{n=0}^m f_{m,n}
        \frac{(1-\xi)^n}{(3-\xi)^{2m+n+1}}
   =w_m\sum_{n=0}^m h_m(n)\binom{q+n-1}n(1-u)^q u^n .
$$
Este paso conserva la unidad adicional en el exponente de la masa de [03]. Por ejemplo $Y_0(\xi)=2/(3-\xi)$.

La generadora de la masa del último sumatorio es $(1+\theta(1-z))^{-q}$. Una derivación en $\xi$ introduce $(q/2)(1-z)$ y aumenta el índice a $q+1$. Al tomar coeficientes contra $h_m$ se obtiene $-q\Delta/2$ con la diferencia hacia delante. Por inducción, para $r=0,1,2,3$,
$$
 Y_m^{(r)}=(-1/2)^r q(q+1)\cdots(q+r-1)\,
              w_m\mathbb E_\theta\Delta^r h_m(N_{q+r}).
$$
Las diferencias son $-2(m+1-n)_+$, $2{\bf1}_{n\le m}$ y $-2{\bf1}_{n=m}$, incluido $m=0$. Para $r\le2$ el producto del factorial ascendente por la norma del término es $O((m+1)^2)$. Como $w_m=O((m+1)^{-7/2})$, se puede derivar hasta dos veces con continuidad hasta cero.

En orden tres, el átomo es $\binom{3m+3}m(1-u)^{2m+4}u^m$. Al multiplicarlo por $w_m q(q+1)(q+2)/4$ obtengo
$$
 \frac{4}{(3-\xi)^4}
 \frac{(3m+3)!}{(m!)^3(m+1)^2(m+2)}
       \left(\frac{1-\xi}{(3-\xi)^3}\right)^m
  =\frac{108}{(3-\xi)^4}\frac{m+1}{m+2}C_{m+1}t^m,
 \quad t=\frac{27(1-\xi)}{(3-\xi)^3}.
$$
Aquí $0<t<1$ para $0<\xi<1$. La convergencia es uniforme, con todas las derivadas, en compactos interiores por la potencia geométrica. Esto prueba (A). En $\xi=0$ la suma divergiría como una serie armónica porque $mC_m\to c$ por Stirling.

## 2. Los tres datos del extremo

En esta sección $p_m(n)=\binom{2m+n}n(2/3)^{2m+1}3^{-n}$, $F_m=\sum_{n\le m}p_m(n)$, $A_m=B_m/(2(m+1))$ y $e_m=(3m+1)C_m/(6(m+1)^2(m+2))$. Recalculé las dos sumas por partes. Con $f(n)=3(n-m-2)/2$, la diferencia $h_m(n)-3(m+1)/2$ en $0\le n\le m$ vale $nf(n)-(2m+n+1)f(n+1)/3$. La razón de las masas deja el extremo $(3m+1)p_m(m)/2$. Resulta
$$
 Y_m(0)/2=(A_m-A_{m+1})F_m+e_m.
$$
Para $m\ge1$, $F_m$ es la probabilidad de hasta $m$ fracasos en $3m+1$ ensayos con probabilidad de fracaso $1/3$. Para pasar de $F_{m-1}$ a $F_m$, a $X$ de ley binomial de parámetros $3m-2,1/3$ se añaden tres ensayos. La diferencia es
$$
 \big(8\Pr(X=m)-7\Pr(X=m-1)-\Pr(X=m-2)\big)/27
   =-\Pr(X=m-1)/(9m).
$$
La masa del último índice negativo vale cero para $m=1$. Así $A_m(F_m-F_{m-1})=-e_{m-1}/9$.

Con $r_m=243m/8+27/4+9/(4(m+1))$ y $\rho_m=(m+1/3)(m+2/3)/(m+1)^2=C_{m+1}/C_m$, se verifican por denominador común
$$
 r_m-r_{m+1}\rho_m=\frac{3m+1}{(m+1)^2(m+2)},\qquad
 27m+9-(27m+36)\rho_m=\frac{3m+1}{(m+1)^2}.
$$
Los bordes iniciales son ambos 9 y los bordes finales son $243c/8$ y $27c$. Por ello $\sum e_m=(9-243c/8)/6$ y $\sum(m+2)e_m=(9-27c)/6$. Usando $F_0=2/3$, $A_0=1/2$ y $\sum_{j\ge m} A_j=2(m+1)A_m$ por diferencia y paso al límite, obtengo
$$
 Y(0)/2=G=\tfrac13+\tfrac89\sum e_m=\tfrac53-\tfrac92c,\qquad
 \sum A_m F_m=\tfrac23-\tfrac29\sum(m+2)e_m=\tfrac13+c.
$$
En esta última suma el desplazamiento del índice es esencial.

Para la primera derivada escribo $P_n=\Pr_{1/2}(N_{2m+2}=n)$. La identidad $3(n+1)P_{n+1}=(2m+2+n)P_n$ da
$$
 (m+1-n)P_n=\big(3(n+1)P_{n+1}-3nP_n\big)/2 .
$$
Sumar hasta $m$ deja $(3m+2)P_m/2$. Luego $Y'_m(0)=2C_{m+1}/(m+2)$. Como
$$
 (n+1)C_{n+1}-n C_n=\frac{2 C_n}{9(n+1)},
 \qquad \sum_{n\ge0}\frac{C_n}{n+1}=\frac{9c}{2},
$$
se obtiene $Y'(0)=9c-2$ al excluir $n=0$. Para la segunda derivada, $w_m q(q+1)/2=4 A_{m+1}$ y la probabilidad requerida es $F_{m+1}-p_{m+1}(m+1)$. El sumando con índice nuevo cero es nulo. De $A_n p_n(n)=C_n/(3(n+1))$ resulta
$$
 Y''(0)=4\left(\tfrac13+c-\tfrac32 c\right)=\tfrac43-2c .
$$
En $Y/2=(1-\xi)^{-1}G_{1+\xi/(1-\xi)}$ los coeficientes de grados uno y dos son $G+g_1$ y $G+2g_1+g_2$. Los tres datos dan $g_1=2/3-2G$ y $g_2=4-14c$.

## 3. Constante finita de la singularidad

Para $F(t)=\sum C_n t^n$, $H(t)=\sum C_n t^n/(n+1)$ se tiene $\sum C_{m+1}(m+1)t^m/(m+2)=(F-H)/t$ y $H(1)=9c/2$. La integral de §5 para $F(1-y)/c$ tiene coeficiente inicial $\int_0^\infty 3v/(1+v^3)\,dv=2\pi/\sqrt3$ tras $s=v^3/(1+v^3)$. El cociente de dos integrales sucesivas de $s^{n-1/3}(1-s)^{-2/3}$ es $(n+2/3)/(n+1)$ por integración por partes. Con el factor binomial $(n+1/3)/(n+1)$ se obtiene precisamente $\rho_n$. La expansión e integración son legítimas por positividad para $0<y<1$.

El cambio $r=(1-s)/s$ da $B_{1/3}(y/r)B_{2/3}(r)\,dr/r$ con $B_a(r)=(1+r)^{-a}$. Al restar de $B_{2/3}$ el indicador de $(0,1)$, el módulo de la diferencia es $O(r)$ en cero y $O(r^{-2/3})$ en infinito. Es integrable contra $dr/r$ y el otro factor está acotado por uno. La contribución retirada, por $v=y/r$, es $\int_y^\infty B_{1/3}(v)dv/v$. Sale $-\log y+I_{1/3}+I_{2/3}+o(1)$. Como $I_1=0$ por integración directa, se puede restar $B_1$ en cada $I_a$. El cambio $s=1/(1+r)$ seguido de $s=v^3$ deja
$$
 I_{1/3}+I_{2/3}
 =3\int_0^1\frac{1+v-2v^2}{1-v^3}\,dv
 =3\log 3 .
$$
Para la precisión del resto, el cociente da $C_n=c/n+O(n^{-2})$ al sumar las diferencias de $nC_n$ hasta infinito. Los coeficientes de $F(t)+c\log(1-t)$ y $H(t)$ son $O(n^{-2})$. El cambio desde $t=1$ a $t=1-y$ cuesta $O(y(1+|\log y|))$ en cada serie por suma hasta $1/y$ con factor $ny$ y cota de cola. Así se justifica la constante y su error sin derivar una equivalencia.

Por $y=\xi^2(9-\xi)/(3-\xi)^3$, resulta $\log y=2\log\xi-\log3+O(\xi)$. Al combinar con $1/t=1+O(\xi^2)$ y $108/(3-\xi)^4=4/3+O(\xi)$ queda
$$
 Y'''(\xi)=-\frac{8c}3\log\xi+C_*+
                    O(\xi(1+|\log\xi|)),\qquad
 C_*=\frac{4c}3(4\log3-9/2).
$$
El cuarto $\log3$ procede del cambio de variable. La integrabilidad en cero y la continuidad de $Y''$ permiten pasar al límite desde una punta positiva en la fórmula integral de Taylor. La integral con peso $(\xi-u)^2/2$ de $\log u$ es $\xi^3(\log\xi-11/6)/6$ y la del error es $O(\xi^4(1+|\log\xi|))$.

## 4. Coeficientes ordinarios y signo final

Pongo $L=-2c/9$. El coeficiente de grado tres en $Y/2$ tras la integración es
$$
 L\log\xi+\frac{C_*-22L}{12}.
$$
Por el cambio $x=\xi/(1-\xi)$ también es $L\log\xi+G+3g_1+3g_2+g_*$. El cambio de logaritmo aporta sólo desde grado cuatro. Por lo tanto
$$
 g_*=-\frac{17}{3}
      +c\left(\frac{524}{27}+\frac49\log3\right).
$$
La comparación usa coeficientes de las primitivas controladas, sin tomar tres derivadas de un resto en valor.

Al expandir $z_+(1+x)=1+(1+\sqrt{5+4x})/(2(1+x))$ obtuve
$$
 z_1=-\tfrac12-\tfrac3{2\sqrt5},\qquad
 z_2=\tfrac12+\tfrac{13}{10\sqrt5},\qquad
 z_3=-\tfrac12-\tfrac{61}{50\sqrt5}.
$$
Con $\kappa^{-1}=z_+(1)-G$, $A=G+g_1-z_1$, $B=z_2-g_1-g_2$ y $Z_3=z_3-g_2-g_*$ se recuperan las definiciones de [143, §1] y §5 de la variante. Como control directo, sea $Q(x)=\kappa_Dp(\ell)/x^2$. Multiplicar por el denominador debe dar $(1+x)^{-2}$. Sus coeficientes ordinarios satisfacen
$$
 Q_0=\kappa,\qquad Q_1=\kappa(-2+A Q_0),\qquad
 Q_2=\kappa(3+A Q_1-B Q_0),\qquad
 Q_3=\kappa(-4+A Q_2-B Q_1-Z_3 Q_0).
$$
Esto da $Q_1=-b_P$, $Q_2=c_{\rm ind}$ y
$$
 d_*=Q_3=-4\kappa+3\kappa^2 A-2\kappa^3 A^2+2\kappa^2B
       +\kappa^4 A^3-2\kappa^3 AB-\kappa^2 Z_3 .
$$
El término en $x^3\log x$ de $Q$ es $\kappa^2 L$. Al multiplicar por $x^2$ y usar $\log x=-(\log\ell)/2$ queda $+\kappa^2 c/9$ como coeficiente de $\ell^{-5/2}\log\ell$. En la multiplicación de control el primer producto de dos logaritmos aparece en grado seis de $Q$ por su denominador y se absorbe en $O(x^4(1+|\log x|))$. El denominador está separado de cero. Se recupera el error final $O(x^6(1+|\log x|))$.

## 5. Desarrollo de órdenes superiores

Por los dos cocientes de §2 se tiene $H(t)=(9/2)(1-t)F'(t)$ para $0<t<1$ y
$$
 \mathscr L F=t(1-t)F''+(1-2t)F'-2F/9=0.
$$
La ecuación se conserva en $y=1-t$. Al actuar sobre $A(y)\log y+B(y)$ queda $(\mathscr L A)\log y+\mathscr L B+2(1-y)A'-A$. Por tanto con $a_0=-c$, $b_0=3c\log3$,
$$
 a_{n+1}=\rho_n a_n,\qquad
 b_{n+1}=\rho_n b_n+\frac{(2n+1)a_n-2(n+1)a_{n+1}}{(n+1)^2}.
$$
Esta es la recurrencia de §6. Basta $0<\rho_n<1$ para $a_n=O(1)$ y $b_n=O(1+\log(n+1))$. Las series y todas sus derivadas convergen en compactos interiores. Por §3 la diferencia $Z$ de la solución así construida con $F(1-y)$ tiende a cero. La ecuación está en forma de divergencia con coeficiente $y(1-y)$. El wronskiano con la solución $F(y)>0$ da $(Z/F(y))'=C/(y(1-y)F(y)^2)$. Como $F(0)=1$, un $C$ no nulo forzaría divergencia logarítmica. El límite nulo descarta también la solución proporcional a $F(y)$.

Al truncar en $l$ las colas de la función y de $y\partial_y$ aplicado a la función son $O_l(y^{l+1}(1+|\log y|))$ por suma geométrica con pesos a lo sumo de orden $n(1+\log(n+1))$ para $y\le1/2$. Se usa el signo $H(1-y)=-(9/2)y\partial_y F(1-y)$. Esto salva el control de la derivada sin derivar el error en valor. En (A), $1/t$ y el prefactor son analíticos cerca de $\xi=0$. El error de estas colas antes de integrar es $O_l(\xi^{2l+2}(1+|\log\xi|))$. Para grado $N$ basta, por ejemplo, $l=N$ y truncar los factores analíticos conservando hasta grado $N$. Tres integraciones, el cambio $\xi=x/(1+x)$ y la multiplicación por $(1-\xi)/2$ dan para $G_{1+x}$ el resto $O_N(x^{N+1}(1+|\log x|))$ al truncar en grado $N$. Invertir por coeficientes de grado $n$ en $x$, polinomiales de grado a lo sumo $n$ en $\log x$, y controlar por multiplicación da el resto de [264, §1] con potencia $N+1$ de $1+|\log x|$.

## 6. Controles aritméticos independientes

Comprobé con racionales en memoria (A) por índice para $0\le m\le64$ y $\xi\in\{0,1/1000,2/7,3/5,100/101\}$. Para la derivada directa de orden $j$ expandí el cociente de cada sumando de $Y_m$ de §1. Con $k=2m+n+1$ el multiplicador de $2f_{m,n}$ es
$$
 j!\sum_{i=0}^{\min(n,j)}(-1)^i\binom ni
   \binom{k+j-i-1}{j-i}\frac{(1-\xi)^{n-i}}{(3-\xi)^{k+j-i}}.
$$
Coincidieron los 325 controles de orden tres y los 195 de órdenes cero a dos en el extremo. El control en cero del tercer orden sólo es por índice. La demostración para toda la suma está en §§1–3.

Para certificar los redondeos usé intervalos racionales con raíces cuadradas de 3 y 5 encerradas por raíz entera a paso $10^{-60}$. Para $\pi$ usé $16\arctan(1/5)-4\arctan(1/239)$ con 50 términos de cada serie alternada y el primer término omitido. Para $\log3$ usé $\sum_{n=0}^{89}4^{-n}/(2n+1)$ con resto entre cero y $4/(3\cdot181\cdot4^{90})$. Evalué $g_*$ desde $C_*$ y los tres datos de borde, los $z_i$ por la serie binomial de la raíz y $d_*$ por la recurrencia de $Q$. Con redondeo hacia fuera se obtiene
$$
 \begin{aligned}
 -0.182135155623752141760154140745&<g_*<
 -0.182135155623752141760154140744,\\
 -0.824156263353870964189695645413&<d_*<
 -0.824156263353870964189695645412,\\
 0.006375491670179796449777480899&<-\kappa^2 L/2<
 0.006375491670179796449777480900.
 \end{aligned}
$$
Estos intervalos confirman las cifras de la variante, con el signo del logaritmo en el costo individual. La eventual cancelación con otras contribuciones de la forma física queda fuera de este cálculo.
