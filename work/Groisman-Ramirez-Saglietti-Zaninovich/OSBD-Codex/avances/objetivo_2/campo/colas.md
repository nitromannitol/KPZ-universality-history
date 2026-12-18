# Las dos colas de la altura con entrada browniana

## 1. Constantes y normalización

Sea $U(x)=\mathcal L(x,0;0,1)$, de ley Airy de tipo dos con la parábola restada, y $B$ un browniano bilateral estándar independiente. Consideramos
$$
      Z_* = U(0),\qquad
      Z_b =\sup_{x\in\mathbb R}\{U(x)+\sqrt2\,b B(x)\},
                            \qquad b\ge0 .
$$
En esta nota $b$ es el factor de amplitud inicial. Escribimos $G(s)=\mathbb P(Z_*\le-s)$, $F_b(s)=\mathbb P(Z_b\le-s)$ para $s>0$. La notación $F_0$ aquí es la de la entrada plana. La función de Baik–Rains corresponde a $b=1$. Todas las variables son finitas y los supremos se alcanzan por la parábola y la continuidad, por ejemplo por (CajaAiry) de [techos](../cuantitativo/techos.md) o la cota por celdas del §3.

Para cada uno de estos casos, indicándolo por $j=*$ o $j=b$, se tiene
$$
 \begin{aligned}
   s^{-3/2}\log\mathbb P(Z_j>s)&\longrightarrow -a_j,\\
   s^{-3}\log\mathbb P(Z_j\le-s)&\longrightarrow -d_j,\\
   a_*=\frac43,\qquad
   a_b&=\frac4{3\sqrt{1+3b^4}},\\
   d_*=\frac1{12},\qquad
   d_b&=\begin{cases}1/6,&b=0,\\1/12,&b>0.\end{cases}
 \end{aligned}
 \tag{ColasAmplitud}
$$
En particular la constante de la cola izquierda cambia al anularse exactamente la amplitud. Para $b>0$ ponemos $c_*=2\sqrt2/3$. Se obtiene además
$$
 \begin{aligned}
  c_*\min(1,b^{-2})
     &\le \liminf_{s\to\infty}s^{-3/2}\log\frac{G(s)}{F_b(s)}\\
     &\le \limsup_{s\to\infty}s^{-3/2}\log\frac{G(s)}{F_b(s)}
                       \le c_*\max(1,b^{-2}).
 \end{aligned}
 \tag{CostoBrowniano}
$$
No se identifica aquí el segundo coeficiente exacto para $b\ne1$.

## 2. Entradas de la literatura

Por [Chhita, Ferrari y Spohn, (1.5)–(1.6) y corolario 2.3](https://arxiv.org/pdf/1611.06690#page=3), $F_0(s)$ es la distribución GOE en $-2^{2/3}s$ y $F_1(s)$ la de Baik–Rains en $-s$. La ley de $Z_*$ es GUE. La cola **derecha** para $b>0$ es el [teorema 1.1 de Ferrari y Vető](https://arxiv.org/pdf/2007.13496#page=3), con precisamente su parámetro $\sigma=b$.

Verificamos las constantes restantes con [Baik y Rains, fórmulas (2.3)–(2.10) y (2.16)–(2.19)](https://arxiv.org/pdf/math/0003130#page=4). En su convención $u$ es la solución con $u(x)\sim-\operatorname{Ai}(x)$ en $+\infty$, $u(-s)=-\sqrt{s/2}(1+O(s^{-2}))$. Sea
$$
      E(x)=\exp\left(\tfrac12\int_x^\infty u(v)\,dv\right),\quad
      D(x)=\exp\left(-\int_x^\infty(v-x)u(v)^2\,dv\right).
$$
Entonces $G(s)=D(-s)$ y $F_0(s)=D(-2^{2/3}s)^{1/2} E(-2^{2/3}s)$. Por integración
$$
           \log G(s)=-s^3/12+O(s\log s),\qquad
           4\log E(-s)=-c_*s^{3/2}+O(1)
$$
para $s\ge2$. La misma representación en $+\infty$ da las dos constantes de la cola derecha que faltaban. En efecto $\int_s^\infty(v-s)u(v)^2\,dv$ e $\int_s^\infty |u(v)|\,dv$ tienen logaritmo equivalente a $-4s^{3/2}/3$ y $-2s^{3/2}/3$, respectivamente, por (2.3) y el equivalente de Airy. Basta acotar por la exponencial tangente en $s$ con los factores polinómicos y usar el intervalo $[s+1,s+2]$ para el otro sentido. Para GOE domina el segundo a argumento $2^{2/3}s$.

Finalmente, $F_1(s)=G(s)E(-s)^4[1+y(-s)\int_{-s}^\infty u(v)^2\,dv]$ donde $y(-s)\sim (2s)^{-1/2}$ por (2.19). En particular
$$
                   \log\frac{G(s)}{F_1(s)}
                             =c_*s^{3/2}+O(\log s).
 \tag{ColaReferencia}
$$
El corchete es positivo y de crecimiento polinómico, lo que evita una cuestión de cancelación al calcular el orden $s^{3/2}$.

## 3. Comparación por la media gaussiana condicionada

Para $0<a,b\le A$ y $\epsilon>0$ fijo, sea
$$
                 q=\max(1,(1+\epsilon)a^2/b^2).
$$
Para $s$ grande, $h=s^{-2}$ y todo $K\ge K_0(A)$ fijo tenemos
$$
 F_b(s)\ \ge\
       c\,s^{-C}\,G(s+h)
                 \left(\frac{F_a(s+h)}{G(s+h)}\right)^q
                 -C_A e^{-d_A K^3 s^3}.
 \tag{BarreraGaussiana}
$$
El primer factor polinómico puede depender de $K,A,\epsilon$ y se mantiene uniforme incluso cuando baja $b$ a cero.

En efecto el costo de que algún $|x|>Ks$ tenga $U(x)+\sqrt2 b B(x)>-s$ se acota por el último término de la fórmula. La parte de $U$ corregida por $x^2$ en cada celda $[i,i+1]$ tiene supremo en módulo con cola $C e^{-d u^{3/2}}$ por traslación y cizalla y el [lema 10.2 y corolario 10.7 de Dauvergne, Ortmann y Virág](https://arxiv.org/pdf/1812.00309#page=59). Se piden allí umbrales de orden $i^2/4$ para esa parte y el browniano y se suma en $i$, usando reflexión para el último.

Fijado el paisaje, sea $p$ la probabilidad condicional de $Z_a\le-s-h$. Se tiene $p=0$ fuera de $\{U(0)\le-s-h\}$. Para $p>0$, en una malla finita en $[-Ks,Ks]$ que incluya cero, representamos $B$ por el vector $g$ de incrementos normalizados en ambos lados, de ley gaussiana estándar. Sea $m$ la media condicional de ese vector dado el evento **en toda la recta** con probabilidad $p$. Entonces
$$
                         |m|^2/2\le \log(1/p).
$$
En efecto para cada vector determinista $v$, Jensen da $p\,e^{v\cdot m}\le e^{|v|^2/2}$. Se toma $v=m$. Como las desigualdades de la malla son lineales en el vector, la lectura de $m$ satisface todas las restricciones con amplitud $a$. Por consiguiente el vector trasladado $g+(a/b)m$ cumple las de amplitud $b$ y nivel $-s$ siempre que $\sqrt2 b B\le h$ en la malla para el vector $g$. Esto último tiene probabilidad $\ge c_{A,K}s^{-5}$ por reflexión en las dos ramas hasta $Ks$.

Si $P$ es la gaussiana original y $Q$ la trasladada por $v=(a/b)m$, Hölder con exponente $1+\epsilon$ para la densidad $dQ/dP$ da, para el evento $E$ de las desigualdades a amplitud $b$ en la malla,
$$
            P(E)\ge Q(E)^{1+1/\epsilon}
                            \exp(-(1+\epsilon)|v|^2/2)
                      \ge c\,s^{-C} p^q.
$$
Pasamos a una sucesión creciente de mallas densas por continuidad. Al integrar sobre el paisaje aplicamos Jensen a $p^q$ en $\{U(0)\le-s-h\}$ y usamos $\mathbb E p=F_a(s+h)$. Restar la excepción exterior da (BarreraGaussiana).

## 4. Consecuencias de la comparación

Usando primero $a=1$ y $b>0$ fijo, la cantidad que se resta es despreciable para $K$ suficientemente grande por §2. Como $\log G(s+h)-\log G(s)=o(s^{3/2})$, se obtiene
$$
      \limsup_{s\to\infty}s^{-3/2}\log\frac{G(s)}{F_b(s)}
                         \le c_*\max(1,(1+\epsilon)b^{-2}).
$$
Usando ahora la desigualdad con $a=b$ la amplitud que se quiere estudiar y amplitud de llegada uno, se acota la potencia del cociente con amplitud $b$ por la cola conocida de amplitud uno más la excepción exterior, y el mismo factor polinómico. Se deduce
$$
      \liminf_{s\to\infty}s^{-3/2}\log\frac{G(s)}{F_b(s)}
                         \ge c_*/\max(1,(1+\epsilon)b^2).
$$
El cambio $s\mapsto s+s^{-2}$ recorre un intervalo final. Al bajar $\epsilon$ a cero queda (CostoBrowniano), que implica (ColasAmplitud) para la cola izquierda y $b>0$. La prueba da la convergencia de esa tasa uniformemente en todo compacto de amplitudes estrictamente positivas.
