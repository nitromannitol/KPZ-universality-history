# Conteo y brechas pequeñas en el borde GUE

**13 de diciembre de 2026.** Se preparan cotas uniformes para comparar puentes condicionados de dos tamaños. Necesitaremos que dentro de una banda de anchura creciente alrededor del borde haya suficientes valores propios y que la probabilidad de una brecha chica entre cualesquiera dos valores de la banda tenga orden cúbico en la tolerancia.

## 1. Enunciado

Sea $Z_i=m^{1/6}(W_i(1)-2\sqrt m)$ como en [76, §2], ordenados en forma decreciente. Para ciertas constantes absolutas $C,c>0$ y $C\le U\le m^{2/3}$, $0<\delta\le1$,
$$
 \begin{split}
     \Pr\{\exists i<j:\ Z_i,Z_j\in[-U,U],\
                      Z_i-Z_j\le\delta\}
                           &\le C U^3\delta^3 ,\\
     \Pr\{Z_1>U\}+\Pr\{Z_{\lfloor cU^{3/2}\rfloor}<-U\}
                           &\le C e^{-c U^{3/2}} .
 \end{split}                                                       \tag{1}
$$
Se elige el umbral de $U$ de manera que el índice sea positivo. Se puede por tanto usar la primera cota, más el fallo de la segunda, para todas las brechas de los primeros $\lfloor cU^{3/2}\rfloor$ valores. Las constantes no dependen del tamaño.

## 2. Diagonal y derivada del núcleo

Sean $h_i,K$ las funciones de Hermite y la proyección de [76, §2]. Para $l>0$, $r=e^{-l}$, la misma integración gaussiana de aquella prueba con dos argumentos da
$$
 G_l(x,y)=\sum_{i\ge0}r^i h_i(x)h_i(y)
 =\frac{\exp\left(-\dfrac{(1+r^2)(x^2+y^2)-4rxy}{4(1-r^2)}\right)}
                  {\sqrt{2\pi(1-r^2)}} .
$$
Las derivadas término a término en compactos para $r<1$ se justifican por la misma representación con dos gaussianas, dominando por una función polinómica multiplicada por $\exp(r|x+iG|\,|y+iG'|)$, de esperanza finita. En particular
$$
      \sum_{i\ge0}e^{-li} h_i'(x)^2
       =G_l(x,x)\left(\frac{r}{1-r^2}
                   +\left(\frac{1-r}{2(1+r)}\right)^2 x^2\right).
$$
Sea $x=2\sqrt m+m^{-1/6}v$ y pongamos
$$
                  H(v)=\big(m^{-1/12}h_i(x)\big)_{0\le i<m}.
$$
El núcleo en la coordenada del borde es el producto escalar de dos de esos vectores. Para $|v|\le U$ tomamos $l=m^{-1/3}/U$. Por el cálculo de [76, §2] con $x\ge2\sqrt m-U m^{-1/6}$,
$$
 e^{lm}G_l(x,x)\le C l^{-1/2},\qquad
                  l^2 x^2\le C m^{1/3}U^{-2}\le C/l .
$$
Se deduce
$$
          |H(v)|^2\le C U^{1/2},\qquad
          |H'(v)|^2\le C U^{3/2}.                              \tag{2}
$$
La intensidad de parejas distintas en $(v,w)$ es el determinante de Gram de $H(v),H(w)$ por la integración de determinantes en [76, §2]. Al restar el primer vector al segundo se conserva el determinante, y por (2) queda acotado por $C U^2|v-w|^2$ en el cuadrado. La integración da la primera desigualdad de (1).
## 3. Cota inferior de la intensidad

Damos una deducción a partir de la misma suma gaussiana. Para $u$ mayor que una constante absoluta y $u\le m^{2/3}$, sea $x=2\sqrt m-u m^{-1/6}$. Se tiene
$$
             \tfrac34 u m^{1/3}\le m-x^2/4\le u m^{1/3}.
$$
Tomemos $l=A/(u m^{1/3})$ con $A$ constante grande, restringiendo $u\ge 2A$. En la suma $G_l(x,x)$, los índices $i\ge m$ aportan una fracción a lo sumo
$$
     \frac{e^{-lm/2}G_{l/2}(x,x)}{G_l(x,x)}
         \le C\exp\big(-l(m-x^2/4)/2\big)
         \le C e^{-3A/8}.
$$
Se usó $\tanh(l/2)-\tanh(l/4)\le l/4$. Por otra parte los índices $i<m-B/l$ aportan una fracción a lo sumo
$$
 \frac{e^{lm-B}G_{2l}(x,x)}{G_l(x,x)}
     \le C \exp\{l(m-x^2/4)-B+C m l^3\}
     \le C'\exp(A-B).
$$
Aquí se usa $\tanh(l)-\tanh(l/2)\ge l/2-C l^3$ y $m l^3\le1$. Eligiendo primero $A$ y luego $B$ fijos suficientemente grandes, queda al menos la mitad de la suma en $m-B/l\le i<m$. Al quitar los pesos en estos índices,
$$
   K(x,x)\ge\tfrac12 e^{lm-B}G_l(x,x)\ge c l^{-1/2}.
$$
La segunda cota usa $\tanh(l/2)\le l/2$ en la fórmula de $G_l$. Así $|H(-u)|^2\ge c\sqrt u$. En particular, si $N$ cuenta los $Z_i$ en $[-U,\infty)$, integrar para $U/2\le u\le U$ da $\mathbb E N\ge c_1 U^{3/2}$ para $U\ge4A$.

Finalmente sea $M$ la matriz de Gram de las primeras $m$ funciones $h_i$ restringidas al semieje en la coordenada original de la cuenta $N$. Desarrollando los dos determinantes de la densidad sin orden e integrando con el factor $e^{-1}$ para cada punto de ese semieje se tiene
$$
          \mathbb E e^{-N}=\det(I-(1-e^{-1})M)
                             \le \exp(-(1-e^{-1})\mathbb E N).
$$
En efecto $0\le M\le I$ y $\operatorname{tr} M=\mathbb E N$. Markov da $\Pr\{N<c_2 U^{3/2}\}\le e^{-c_2 U^{3/2}}$ para $2c_2\le(1-e^{-1})c_1$. Con la cola de $Z_1$ de [DOV, Teo. 2.5] se concluye (1). Esta prueba de la cota inferior usa sólo la suma de Hermite y la estructura de proyección. Una prueba alternativa por la ecuación diferencial aparece en [revisión de 73, §6.1](revision_73.md).
