# Pagos en las dos puntas en ventanas crecientes

**15 de diciembre de 2026. Objetivo B.** Extendemos la tasa de la semilla a los perfiles de [362], incluidas entradas con soporte a ambos lados, y a pagos conjuntos de las puntas. Mientras se varían ambas, pedimos separación de sus desplazamientos para que el descuento del campo asegure el recorte uniforme.

## 1. Datos y resultado

Conservamos las unidades físicas de [360, (1)] y la fase de [399, §1], en particular $0<c\le c_0<1$, $K=cT\to\infty$, $B=K^{1/3}$, $M=c^{-1/2}$,
$$
 \begin{gathered}
    r=-G'(c),\quad a_T=\sigma(c) T^{1/3}=\alpha M B,\qquad
        w_T=\tau(c) T^{2/3}=\omega B^2,\\
    i=\lfloor\theta+Ks+w_T x\rfloor,\qquad
    j=\lfloor\theta+Kt+w_T y\rfloor,\qquad 0\le\theta<1.
 \end{gathered}
$$
Los relojes son los de Poisson ordinarios bilaterales de tasa uno. Se admiten las convenciones de inclusión de [399]. Para $J\ge0$ fijo aumentamos si hace falta el $a_3$ de [399] hasta $a_3\ge100$ y tomamos
$$
 n=\lfloor K^{1/(a_3(J+8))}\rfloor,\qquad
 X=n^{1/1000},\qquad R=X^{1/4},\qquad
 \mathcal W(R)=\{z=(x,s;y,t)\in[-R,R]^4:t-s\ge1/R\}.
$$

Para $0<\delta_0\le1$ fijo y $D=|u|+|v|$, se admiten todos los pagos $f:\mathbb R^2\to[-\infty,\infty)$ con
$$
     f(0,0)=0,\qquad f(u,v)\le X+\sqrt X D,\qquad
         f(u,v)=-\infty\quad\text{si }|u-v|<\delta_0 D.              \tag{1}
$$
Sea $m=m(u)=\operatorname{sgn}(u)\lfloor w_T |u|\rfloor$, $l=m(v)$. La altura y su centro se definen por
$$
 \begin{aligned}
   H_f(z)&=\sup_{u,v}\{H_{Ts,Tt}(i+m,j+l)+r(l-m)+a_T f(u,v)\},\\
   A_f^+(z)&=\frac{\max(H_f(z),0)+r(j-i)-T(t-s)v(r)}{a_T},\\
   \mathcal T_f(z)&=\sup_{u,v}\{\mathcal L(x+u,s;y+v,t)+f(u,v)\}.
 \end{aligned}                                                       \tag{2}
$$
Aquí $v(r)$ es la función de [360] y $v$ en el supremo es el segundo desplazamiento. Se toma $H=-\infty$ en toda falta de acceso. El piso de altura cero se aplica al final. Denotamos por $A_f$ la lectura sin ese piso.

En el acoplamiento de [399, (1)] y con supremos sobre $\mathcal W(R)$ y todos los pagos de (1), para $1\le p<\infty$ fijo se tiene
$$
 \boxed{\begin{aligned}
  \Pr\{\sup|A_f-\mathcal T_f|>2n^{-3/10}\}
                                    &\le C_J n^{-J-6},\\
  \left\|\sup\frac{|A_f^+-\mathcal T_f|}{1+(t-s)^{1/3}}\right\|_p
                 &\le C_{p,J} n^{-\min(3/10,(J+6)/(3p))}.
 \end{aligned}}                                                       \tag{3}
$$
En la primera línea se admite también el piso. Hay uniformidad exterior en la dirección y la fase deterministas y se usa un solo paisaje para una sucesión determinista. Las constantes pueden depender de $c_0,\delta_0$. En particular en los compactos fijos y con $J=0$ se conserva la potencia de [399, (2)] en norma $p$. Se permiten supremos exteriores y pagos según los relojes, con el mismo pago en ambos miembros.

## 2. Descuento común

Escribamos $A$ para la semilla cruda con verdadero centro como en [399]. Para $D\ge X/2$ y $|u-v|\ge\delta_0 D$, simultáneamente en la ventana, hay $d>0$ y $Z\ge1$ de normas de todo orden fijo acotadas uniformemente tales que
$$
 \begin{aligned}
   A(x+m/w_T,s;y+l/w_T,t)
      &\le Z R^{1/3}D^{1/20}-d\min(D^2/R,BD),\\
   \mathcal L(x+u,s;y+v,t)
      &\le Z R^{1/3}D^{1/20}-dD^2/R .
 \end{aligned}                                                       \tag{4}
$$
En la primera línea aplicamos [361, (1)] a una losa de largo reducido $2RK$, trasladando el inicio a $-RK$ y el origen de filas a $\lfloor\theta-RK\rfloor$. En las unidades de esa nota el extremo final tiene módulo $\le C (R+D)/(2R)^{2/3}$, y la distancia entre extremos es al menos $d_1D/(2R)^{2/3}$. En efecto las distancias sin dividir por $(2RK)^{2/3}$ son las diferencias de las filas menos la duración reducida. Queda $w_T(y-x+v-u)+O(1)$, con $|y-x|\le2R=o(D)$, y $\alpha,\omega$ están entre constantes positivas por [381, (1)]. El parámetro temporal de [361] es a lo sumo dos y se multiplica la altura por $(2R)^{1/3}/\alpha$. Esto da (4) para el discreto.

Para la segunda línea se fijan $X,R$ en el rango indicado y se varía un horizonte auxiliar $K'$ a dirección fija. La primera estimación vale para todo $K'$ suficientemente grande para estos $X,R$, también sin redondear $u,v$ en los argumentos de $A$, por el mismo error acotado en las filas. En $D\le N$ fijo y $(K')^{1/3}\ge N$ se conserva el primer costo $D^2/R$ en el mínimo. Por [360, (2)] con semilla cruda podemos pasar al paisaje en las potencias truncadas del supremo de
$$
       \frac{(\mathcal L(x+u,s;y+v,t)+dD^2/R)^+}{R^{1/3} D^{1/20}}
$$
sobre el compacto de esas consultas con $D\ge X/2$, $|u-v|\ge\delta_0 D$. Los momentos resultan uniformes en $N,X$ por la primera línea. Se quitan el truncamiento y la restricción $D\le N$ por monotonía. En (4) basta tomar el máximo de los dos controles y uno.

## 3. Recorte y acoplamiento

Al agregar el centro y dividir por $a_T$, cada candidato crudo en (2) vale exactamente
$$
       A(x+m/w_T,s;y+l/w_T,t)+f(u,v),                               \tag{5}
$$
pues trasladar los argumentos por números enteros de celdas traslada los índices por los mismos enteros. Para $D\ge X/2$ el descuento en (4) es al menos $(d/2) X^{3/4}D$ ya que $B\ge X$. Por (1) para $X$ grande basta cobrar
$$
    (Z R^{1/3}D^{1/20}-(d/4)X^{3/4}D)
      \le C Z X^{1/12+1/20}-d_2 X^{7/4}
          \quad\text{si } Z\le X
$$
con $d_2>0$, por monotonía en $D\ge X/2$ bajo esa condición. Sin la condición $Z\le X$ el supremo queda acotado por $C(1+Z^2) X$ por Young. Se usan los mismos mayorantes para el paisaje.

Los valores en cero del paisaje y de la semilla con piso en $\mathcal W(R)$ tienen supremos en módulo acotados en norma $p$ por $C_p X^{3/2}$ para todo $p$ fijo, usando [406, (2)], $R^6=X^{3/2}$ y [399, (1)]. En consecuencia, salvo fallo de probabilidad $O_N(n^{-N})$ para todo $N$ fijo, $Z\le X$ y ambos supremos son $\le X^{13/8}$. En ese evento, para el discreto con piso y para el paisaje se pueden retirar simultáneamente de todos los supremos los candidatos con $D>X/2$. Incluso los que están a distancia $\le1$ del valor óptimo quedan en la región recortada. Esto último se refiere a los candidatos de (5) y sus correspondientes continuos. La opción de piso sigue presente. El mismo recorte sirve para el crudo si hay acceso en cero.

Para $D\le X/2$ los argumentos de (5) y del paisaje están en $\mathcal W(X)$. Salvo un fallo adicional de probabilidad $\le C\exp(-d_3 M^2 K/X)$ por [399, §1], hay acceso en toda esa ventana. Entonces en (5) se puede usar la semilla con piso y el piso final de (2) es redundante por el candidato en cero. En ese evento y el del recorte la diferencia en (3) es a lo sumo
$$
     \sup_{\mathcal W(X)}|A^+-\mathcal L|
                 +\omega_{\mathcal W(X)}(\mathcal L,1/w_T),         \tag{6}
$$
donde el módulo se toma sólo en espacio, en ambas puntas. Para la segunda cota de (3) se usa en el primer término de (6) el divisor indicado en [399, (1)] ya que los tiempos no se desplazan. Por [406, (2)] con $\epsilon=1/8$ la norma $p$ del módulo es a lo sumo $C_p X^6 K^{-1/4}\le C_p n^{-2}$. Markov a orden alto y [399, (1)] dan la primera cota de (3).

Para concluir la segunda cota, el supremo de $|A_f^+|+|\mathcal T_f|$ sobre todos los pagos y toda la ventana tiene norma $p$ a lo sumo $C_p X^6$ por (4), las cotas anteriores y [406, (2)] con [399, (1)] en $\mathcal W(X)$. En efecto en (5) recortado el pago positivo es a lo sumo $C X^{3/2}$, la opción de piso queda acotada por la semilla con piso en cero y se tiene la misma referencia inferior de cero de desplazamiento. En la parte retirada se usa el mayorante sin condición sobre $Z$. Por Cauchy–Schwarz se absorben así los fallos del recorte y el acceso. Para la parte principal se toma directamente la segunda cota de [399, (1)] en (6). Esto prueba (3).

## 4. Perfiles y conjuntos de casi máximos

Para los datos de [362, §1] se toma $f(u,0)$ igual a la entrada de esa nota si $u\ge0$, con los demás pagos en $-\infty$. Los candidatos de fila posterior al destino no son viables. La regla de celdas da exactamente el costo de [362], incluso para entradas discontinuas que sólo tienen supremo en una celda. Así se permiten $A\le X$ y $L\le\sqrt X$ en esa nota. Se pueden usar también pagos de ambos signos de $u$ en una sola punta o pagos de las dos puntas con $u\ge0,v\le0$. La condición de separación es automática en estos casos. Por ejemplo se pueden cobrar perfiles independientes en las dos puntas que se mueven hacia adentro si sus sumas cumplen (1).

En el evento de la comparación de (6) con error $\eta=2n^{-3/10}$, para cada pago y consulta a la vez, todo par $(u,v)$ con candidato crudo (5) a distancia $\le h\le1$ del supremo en unidades de $a_T$ pertenece al conjunto de candidatos continuos a distancia $\le h+2\eta$ del suyo. También vale la inclusión con los papeles intercambiados. Se toma el evento conjunto de recorte, acceso y las dos cotas de error de (6), de probabilidad al menos $1-C_J n^{-J-6}$. En efecto se conserva el mismo par al comparar el candidato en ambas leyes y se paga de nuevo $\eta$ por el supremo. No se exige la realización de un máximo. $\square$
