# Suma por partes en el reparto de los saltos de una cara

**13 de diciembre de 2026.** Mantenemos las convenciones y los parámetros de [120]. El efecto de desplazar el máximo sobre una celda se transfiere al peso de su ley. El peso resultante se lee sin observar la cara derecha. Se usa una función de corte continua en el número de saltos para evitar un término de frontera en la suma.

## 1. Resultado

Sean $A,B$ los conjuntos de exigencias de [120, §1] y $D_B$ el costo en la caja original, puesto cero en inviabilidad de las visitas completas. Sea $\mathcal W$ la información de los relojes de las primeras $f$ filas **solamente**, hasta el tiempo terminal determinista $T$. La malla de [120] es independiente y se denota por $\mathcal G$. Existe una variable $W$ medible respecto de $\mathcal W$ tal que
$$
  \begin{split}
  &\mathbb EW=0,\qquad |W|\le K\,\frac{w_M}l\,\frac b{\sqrt u},\\
  &\left|\mathbb E\delta(A,B\mid\varnothing)-\mathbb E[W D_B]\right|
       \le C_\epsilon\ell^\epsilon\frac{b^2}{s_m}\ell^{-0.01}
                                  \qquad(\epsilon>0).
  \end{split}                                                       \tag{1}
$$
Las constantes son uniformes en los dos conjuntos deterministas y los demás datos con las comparabilidades y márgenes prefijados. Para $W$ se fijan primero las precisiones usadas en la construcción. En (1) es suficiente incluso fijar una sola pérdida pequeña. En la escala de [120],
$$
 \frac{w_M}l=\ell^{0.052682\ldots+o(1)},\qquad
 \sqrt u\asymp\ell^{0.801},\qquad
               K\frac{w_M}l\frac b{\sqrt u}\le\ell^{-0.748}      \tag{2}
$$
para $\ell$ suficientemente grande. En particular el término con $W$ se deberá estimar con signo.

## 2. Datos y sumandos

Enumeramos las celdas $J_j$ de [120, §2] de izquierda a derecha. Sea
$$
      v_j=-\sum_{i<j} g_i\mathbf1_{J_i},\qquad
      P_j=\Phi(C+v_j)-\Phi(C+v_j-g_j\mathbf1_{J_j}).
$$
Entonces $\sum_j P_j=\Phi(C)-\Phi(C-\widetilde g)$. Consideramos cada sumando por separado, fijada la malla. En la primera línea $C$ de la cara izquierda se fijan, con los datos de [120, (4)], los terminales $C_i(T)$, los relojes expulsados $R_i$, la trayectoria exterior a $J_j$, los tiempos de los aumentos entre las dos fajas de $J_j$ sin su altura inicial y el total $n$ de aumentos en las dos fajas de longitud $u$. No se fija el total en cada faja. Las puntas de las celdas y fajas son casi seguramente libres de marcas.

La ley condicional se representa por dos listas de $n$ uniformes en las fajas respectivas y un reparto entero $a\in[0,n]$. Se usan los primeros $a$ de la primera y los primeros $n-a$ de la segunda, ordenados. El peso respecto de las dos listas independientes y la medida de conteo en $a$ es proporcional a
$$
             p_a\,\mathbf1_{\{\text{piso respetado}\}},
                 \qquad p_a=2^{-n}\binom n a.
$$
En efecto por [04, §3] la densidad en el simplex antes del piso es constante y los dos volúmenes son $u^a/a!$ y $u^{n-a}/(n-a)!$. Los auxiliares no usados se pueden generar dado el ambiente, permutando también uniformemente los tiempos usados de cada faja para formar los prefijos. Este procedimiento no usa la cara derecha y se puede extender a todas las celdas, aplicándolo condicionalmente a los relojes originales con auxiliares independientes en cada una. En cada cálculo marginal no se condiciona en los auxiliares de las demás celdas.

Llamamos $\mathcal H_j$ al dato que incluye también las dos listas completas de la celda, sin el reparto. Para esas listas sea $C^{(a)}$ la trayectoria de primera línea correspondiente, respete o no el piso. Si $a$ aumenta en $k$, el perfil aumenta en $k$ entre las fajas, en una cantidad entre cero y $k$ en las fajas y no cambia en el exterior. El mismo enunciado con signo opuesto vale para una disminución.

## 3. Un cambio admisible en cada reparto de la zona central

Sea $Q$ un polilogaritmo suficientemente grande. Por [07, (MC3)] en ambos intervalos de longitud $u$, salvo excepción de potencia arbitraria se tiene simultáneamente en las celdas
$$
             u\le n\le4u,\qquad |a-n/2|\le Q\sqrt u .
$$
Se usa $\beta_\lambda\to1$ y los intervalos están en el corredor de la primera línea. Como en [120], podemos exigir además $\|C-C^0\|_\infty\le H/10$ con $H=K_1\sqrt l$, donde $C^0$ es la interpolación en toda la celda. Podemos aumentar de antemano $Q,K_1$ según la potencia de excepción. Se cumple $Q\sqrt u=o(H)$ y $b=o(\sqrt u)$.

Definimos la condición $\mathcal B_j$ en $\mathcal H_j$ por los siguientes requisitos.

* Vale $u\le n\le4u$ y se cumple el test [120, (5)].
* Para todo $a'$ con $|a'-n/2|\le 4Q\sqrt u$, las listas producen un contador legal y $\|C^{(a')}-C^0\|_\infty\le H$.

En esta zona los índices son admisibles para $n$ en el rango indicado. En el acierto simultáneo del párrafo anterior, si vale el test de [120], entonces se cumple $\mathcal B_j$. En efecto la diferencia entre cualesquiera de esas trayectorias y la verdadera es a lo sumo $5Q\sqrt u$, y [120, §3] garantiza el piso y la legalidad por existencia de la trayectoria verdadera. Las coincidencias temporales en las listas se descartan por probabilidad nula. No se afirma que el acierto simultáneo sea medible en $\mathcal H_j$.

En $\mathcal B_j$ el vector **completo** $(g_i)_i$ y por tanto $v_j$ son los mismos para todos los repartos de la zona, por la recuperación de las primeras $f-r$ filas en [120, §3]. Se leen en $\mathcal H_j$, por ejemplo usando el reparto central redondeado. En esta sección se usan esos valores comunes. Escribamos
$$
     \psi(a)=\min\big(1,(2-|a-n/2|/(Q\sqrt u))_+\big).
$$
Con $a$ el reparto verdadero, definimos el sumando auxiliar
$$
     P'_j=\mathbf1_{\mathcal B_j}\psi(a)
           [\Phi(C^{(a)}+v_j)-\Phi(C^{(a-g_j)}+v_j)] ,           \tag{3}
$$
con valor cero si el factor inicial es cero. Sólo intervienen repartos de la zona indicada.

Si $\mathcal B_j$ y $\psi(a)=1$ rigen, el cambio en (3) coincide con el cambio en $P_j$ en la parte interior entre las dos fajas y fuera de la celda. Ambas perturbaciones tienen módulo $\le b$ pues se refieren a celdas disjuntas de las ya procesadas. Por [120, (2)] una diferencia requiere $\mathcal E_R$ y algún corte relevante en las fajas. Si falla $\mathcal B_j$ en la regularidad, se necesita una celda con fallo del test [120, (5)] y con un corte relevante para que $P_j$ no sea cero. En todos los casos de diferencia en el acierto la celda es relevante. Por [120, (6)–(8)] y la última observación de esa nota, sumando los módulos se obtiene
$$
            \sum_j\mathbb E|P_j-P'_j|
                  \le C_\epsilon\ell^\epsilon b^2\ell^{-0.01}/s_m. \tag{4}
$$
En las excepciones se pagan $2b$ por celda y un número polinómico de celdas. La probabilidad de faja se ha promediado con la malla antes de afirmar (4).

## 4. Integración sobre el reparto

Con la cara derecha y $\mathcal H_j$ fijas, en el segundo sumando de (3) hacemos el cambio de índice $a'=a-g_j$. Dondequiera que se evalúe $\psi(a)$ o $\psi(a+g_j)$ con valor no nulo, ambos repartos están en la zona de legalidad en $\mathcal B_j$. El peso es binomial con el mismo factor de normalización, incluso si hay repartos no admitidos fuera de la zona. Por ello, definiendo
$$
   W_j=\mathbf1_{\mathcal B_j}
            \left(\psi(a)-\frac{p_{a+g_j}}{p_a}\psi(a+g_j)\right), \tag{5}
$$
y usando cero en términos fuera de soporte, se obtiene
$$
    \mathbb E[P'_j\mid\mathcal G]
       =\mathbb E[W_j\Phi(C+v_j)\mid\mathcal G],
                  \qquad \mathbb E[W_j\mid\mathcal G]=0 .         \tag{6}
$$
En la derecha de (6) se puede tomar el vector original en $v_j$ porque en el soporte del peso coincide con el común. La segunda afirmación se obtiene haciendo el mismo cambio con el valor constante uno en lugar de $\Phi$. No se postula independencia entre $g_j$ y la forma de la primera línea fuera de la zona de repartos que intervienen en (5).

En esa zona el logaritmo de cada razón $p_{i+1}/p_i$ tiene módulo $\le C Q/\sqrt u$. Así para $0\le g_j\le b$ el cociente en (5) difiere de uno en $\le C Q b/\sqrt u$. Como $\psi$ es Lipschitz de constante $1/(Q\sqrt u)$,
$$
                  |W_j|\le K b/\sqrt u                           \tag{7}
$$
sin excepción. Éste es el motivo de no cortar bruscamente el reparto.

El número de celdas es a lo sumo $K w_M/l$. En (6) podemos cambiar $\Phi(C+v_j)$ por $\Phi(C)$ pagando en el total, por (7), [120, (2)] y la cota de $\Pr(\mathcal E_R)$,
$$
             K (w_M/l)(b/\sqrt u)\, b^2/s_m+O_A(\ell^{-A})
                 \le C b^2\ell^{-0.01}/s_m .
$$
Aquí se usó (2), que se verifica por
$$
      \tfrac23(1+\tau-0.966)+0.03+d-0.801<-0.748 .
$$
En el acierto de [120, §1], $\Phi(C)=D_B$ y en los demás casos hay momentos polinómicos del total de marcas para pagar la excepción. Por fin, $W=\mathbb E[\sum_j W_j\mid\mathcal W]$ satisface el módulo y la media de (1). El promedio sobre las listas y la malla puede tomarse antes de multiplicar por $D_B$, ya que dado el ambiente original esos auxiliares se generan usando sólo la cara izquierda y azar independiente. Así $\mathbb E[\sum_j W_j D_B]=\mathbb E[W D_B]$. Combinamos con (4) y [120, (8)] para obtener (1).
