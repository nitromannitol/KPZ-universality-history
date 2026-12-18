# Centrado por masa para ventanas elegidas después de observar el horizonte

## 1. Coeficiente de una ventana

Sea $0<l\le1$. En el horizonte estacionario tomamos el par de índices $-l/2,l/2$. Por [Busani, Seppäläinen y Sorensen, definición D.1 y (D.1)](https://arxiv.org/pdf/2203.13242#page=63), para dos brownianos estándar bilaterales independientes $B,W$ podemos escribir
$$
 \begin{aligned}
 Y(t)&=W(t)+lt,\qquad A(t)=\sup_{u\le t}Y(u),\qquad Q(t)=A(t)-Y(t),\\
 L(t)&=B(t)-W(t)-lt,\qquad U(t)=L(t)+2(A(t)-A(0)).
 \end{aligned}
$$
En efecto las entradas independientes de varianza dos son $L$ y $B+W+l\,\mathrm{id}$. En $[0,1]$ escribimos $P_t F(u)=F(t+u)-F(t)$ y usamos las variables
$$
       Z(t)=2(A(t+1)-A(t)),\qquad
       D(t)=f(P_t L,P_t U)\,\mathbf1_{\{Z(t)>0\}}.
$$
El test $f$ sobre dos perfiles continuos tiene módulo y constante Lipschitz a lo sumo uno, con la distancia máxima uniforme. Por estacionariedad de $Q$, de ley exponencial de parámetro $2l$ como en [horizonte §4](../paisaje/horizonte.md), $\mathbb E Z(t)=2l$. Ponemos
$$
  c_l(f)=\frac{\mathbb E D(0)}{2l},\qquad
  M_l(u)=\sup_{0\le v\le u}(W(v)+lv).
$$
Como $Q(0)$ es independiente del futuro,
$$
 c_l(f)=\mathbb E\int_0^{M_l(1)} e^{-2l q}
          f(L,L+2(M_l-q)^+)\,dq .
$$
En este integrando se restringen los perfiles a $[0,1]$. La expresión a $l=0$ define $c_0(f)$, sin invocar un máximo finito sobre todo el pasado con deriva nula. Se cumple
$$
 |c_l(f)-c_0(f)|\le C l,\qquad
 |c_l(f)|\le C,\qquad c_0(1)=\sqrt{2/\pi}.
 \tag{CoeficienteVisible}
$$
Se usa $\|M_l-M_0\|_\infty\le l$, $1-e^{-2lq}\le2lq$ y los momentos del máximo, que a deriva cero tiene ley normal plegada.

## 2. Un segundo momento lineal en la deriva

Definimos $F(t)=D(t)-c_l(f)Z(t)$. Para todo intervalo determinista $I$ de longitud $m\ge1$,
$$
                  \mathbb E\left(\int_I F(t)\,dt\right)^2\le C l m .
 \tag{LinealDeriva}
$$
La constante se mantiene cuando $l$ baja a cero. Dada la historia de los incrementos hasta $t$, la esperanza de $F(t)$ es una función $k(Q(t))$, usando sólo los dos incrementos brownianos futuros sobre una unidad para calcularla. Podemos tomar $t\ge0$ por estacionariedad. La función $k$ es continua en la semirrecta cerrada pues $M_l(1)$ carece de átomos, y
$$
 |k(q)|+\mathbb E(F(t)^2\mid Q(t)=q)\le C e^{-d q^2},\qquad q\ge0,
$$
en esta versión. En efecto para una contribución no nula es necesario que el máximo futuro supere $q$ y $Z(t)\le2M_l(1)$ en la representación de los incrementos. La reflexión y Cauchy–Schwarz bastan. En particular $\mathbb E F(t)^2\le C l$. Para $F(t)-k(Q(t))$ la correlación es cero a distancias $\ge1$, por adaptación al tiempo $t+1$ y media condicional nula al tiempo $t$. Integrando la covarianza se obtiene (LinealDeriva) para esa parte.

Para la otra parte, como $\int_0^\infty e^{-2l q}k(q)\,dq=0$, tomamos
$$
  g'(q)=-2e^{2l q}\int_q^\infty e^{-2l y} k(y)\,dy,\qquad
  g(q)=-\int_q^\infty g'(y)\,dy .
$$
Así $g'(0)=0$, $g''/2-lg'=k$ y $|g(q)|+|g'(q)|\le C e^{-d' q^2}$. En el browniano reflejado $dQ=-dW-l\,dt+dA$ el aumento continuo $dA$ se apoya en $Q=0$. La fórmula de Itô da para $I=[a,b]$
$$
 \int_I k(Q(t))\,dt
      =g(Q(b))-g(Q(a))+\int_I g'(Q(t))\,dW(t).
$$
En cada instante $\mathbb E(g^2+(g')^2)(Q(t))\le C l$ por la densidad exponencial. La isometría y $m\ge1$ concluyen.

## 3. Elección arbitraria de intervalos

Sean $M,K\ge1$ enteros y $\mathcal I(M,K)$ las uniones de a lo sumo $K$ intervalos en $[0,M]$. Entonces
$$
 \mathbb E\sup_{E\in\mathcal I(M,K)}
     \left|\int_E F(t)\,dt\right|
 \le C\log(2M)\sqrt{K l M},\qquad
 \mathbb E\left(\int_0^M |F(t)|\,dt\right)^2\le C((lM)^2+lM^{3/2}).
 \tag{ElegirIntervalos}
$$
Para la primera, reducimos a intervalos disjuntos y agrupamos las partes de celdas unitarias no cubiertas en su totalidad. A lo sumo $2K$ celdas contribuyen con partes de este tipo y por Cauchy–Schwarz el costo en media es $\le C\sqrt{K M l}$ usando la segunda norma de $F(t)$. Los intervalos de celdas enteras restantes se descomponen en diádicos maximales, a lo sumo $2K$ por escala. Para cada escala el máximo de la suma de los módulos se acota por la raíz de $2K$ veces la raíz de la suma de cuadrados de las integrales sobre **todos** los diádicos de la escala contenidos en $[0,M]$. (LinealDeriva) y Jensen dan otra vez $C\sqrt{K M l}$. El supremo es medible por continuidad de la primitiva.

Para la segunda desigualdad se domina $|F|$ por la contribución sin centrar de $f=1$ más $C Z$. Aquella es una suma de un término que cumple (LinealDeriva) y un múltiplo acotado de $Z$. Por monotonía de $A$,
$$
  \int_0^M Z(t)\,dt\le 2(A(M+1)-A(0)).
$$
La cota requerida para este incremento sale de condicionar en el máximo futuro $V=M_l(M+1)$. Se tiene
$\mathbb E[(V-Q(0))_+^2\mid V]\le V^2\min(1,2l V)$.
Si $l\sqrt M\ge1$, $\mathbb E V^2\le C(lM)^2$. Si $l\sqrt M<1$, usamos $2l\mathbb E V^3\le C l M^{3/2}$. En particular cuando $l\sqrt M$ está acotado inferiormente por una constante positiva la segunda norma es $O(lM)$.

