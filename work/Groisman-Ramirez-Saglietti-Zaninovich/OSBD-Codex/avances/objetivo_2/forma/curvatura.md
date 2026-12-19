# Positividad de la curvatura por comparación relativa

**Teorema.** Para OSBD, sin hipótesis de curvatura, en todo el rango de pendientes con velocidad interior,
$$
 \boxed{\quad
    v\in C^2((-\infty,r_*)),\qquad
         0<\inf_K v''\le\sup_K v''<\infty
           \quad(K\Subset(-\infty,r_*)).
 \quad}
 \tag{CurvaturaLibre}
$$
Además $g\in C^2((0,1))$ y $g''(c)=-1/v''(r)$ en $c=v'(r)$. Para cada $p>0$ se tiene
$$
        |v''(r)-v''(s)|\le C_{K,p}(\log(2+1/|r-s|))^{-p}
                       \qquad(r,s\in K,\ r\ne s).
$$
Esto demuestra (CU) en todo compacto interior. La prueba parte de (PerfilLibre) de [browniano](browniano.md) y (RadiosRelativos) de [escalas](escalas.md). Se usa la positividad de la medida de segunda derivada del máximo para comparar **cocientes** de diferencias finitas.

## 1. Normalización por el incremento de la velocidad

Sea $n$ entero grande, $B=\sqrt n$, $H=1/B$, $t=t_r(B)=n/w_H(r)$, $c=v'(r)$ y $m=\lfloor ct\rfloor$. Para $|z|\le1$ ponemos $r_z=r+H z$ y
$$
 \begin{aligned}
   Q(z)&=\frac{v(r_z)-v(r)-c H z}{H w_H(r)},\\
   A_i&=\frac{A_{0,t}(i,m)+r(m-i)-t v(r)}B ,
 \end{aligned}
$$
donde $A_{0,t}(i,m)$ es el premio de la semilla, $-\infty$ sin acceso. Con un equilibrio de pendiente $r_z$ independiente de los relojes futuros y anclado en el origen, se tiene
$$
    X(z)=\max_i\{A_i+B_n^{r_z}(i/n)-z i/n\},
       \qquad Q(z)=\mathbb E X(z)+z(m-ct)/n .
 \tag{MediaPropia}
$$
En efecto $X(z)=(h^{r_z}_m(t)+r m-t v(r))/B$ y la media de $h^{r_z}_m(t)$ es $t v(r_z)-r_z m$. Se trabaja con ampliaciones compactas de $K$.

Por definición $0\le Q(z)\le1$ y $|m-v'(r_z)t|\le n+1$. Por (Reloj) y el control de centros de [escalas §2](escalas.md), $B_t(r_z)\asymp B$. Así por (EscalaPropia) y (DifusivoLibre), $X(z)$ tiene normas de todo orden fijo uniformemente acotadas. También, por confinamiento a pendiente $r_z$, para $L=\lceil\log(2+n)\rceil$ salvo probabilidad $\le C_p L^{-p}$ para todo $p>0$, el máximo de (MediaPropia) se consigue en $|i|\le n L$. El desplazamiento del origen característico desde cero es a lo sumo $n+1$. Las cotas son uniformes en $|z|\le1$ sin pedir un éxito simultáneo para las entradas.

## 2. Aproximación por una función convexa suavizada

Para un perfil $Z$ en $[-L,L]$ ponemos
$$
        F(Z)=\max\{-L,\ \max_{|i|\le nL}(A_i+Z(i/n))\},
 \qquad f(z)=\mathbb E F(\sqrt{\chi(r)}\mathcal B(\cdot)-z\,\cdot),
$$
con el browniano independiente de la semilla. Se tiene
$$
               \sup_{|z|\le1}|Q(z)-f(z)|\le C_p L^{-p}
                          \qquad(p>0).
 \tag{SuavePropia}
$$
En efecto al recortar (MediaPropia) por $F$ el error es $\le |X(z)|+L$ en la excepción de confinamiento o de $X(z)<-L$, y es cero en el complemento. Se usa Cauchy–Schwarz y las cotas de §1. Para cambiar la ley de entrada se aplica la misma operación que en [curvatura §2](../curvatura.md). Condicionalmente en los relojes futuros la función de $U$ en $[-1,1]$
$$
          F(\sqrt L\,U(\cdot/L)-z\,\cdot)-F(-z\,\cdot)
$$
es $\sqrt L$-Lipschitz, acotada por $\sqrt L\|U\|_\infty$ en módulo. Se trunca entre $\pm L^2$ con error en media menor que toda potencia inversa de $L$ por los momentos de los supremos. Usamos (PerfilLibre) en $[-1,1]$ a tamaño $nL$ y pendiente $r_z$ con exponente arbitrario, pues $B_n^{r_z}(y)=\sqrt L\,B_{nL}^{r_z}(y/L)$, y el browniano cumple el cambio de escala en ley. El cambio de $\chi(r_z)$ a $\chi(r)$ cuesta $\le C\sqrt L |\chi(r_z)-\chi(r)|$ por el piso uniforme y se absorbe con (PerfilLibre). El redondeo en (MediaPropia) cuesta a lo sumo $1/n$. Así se obtiene (SuavePropia). Las esperanzas de $F$ son finitas pues el supremo de los $A_i$ tiene parte positiva de cola exponencial uniforme por (ExcesoTotal).

## 3. La medida positiva de curvatura

La cota absoluta de tercera derivada del argumento bajo (CU) no basta aquí para un error relativo si $w_h$ es muy pequeño. Descomponemos el browniano $Z=\sqrt{\chi(r)}\mathcal B$ como
$$
       N=\frac{Z(L)-Z(-L)}{2L},\qquad
       Z_0(y)=Z(y)-y N,\qquad
       \operatorname{Var}(N)=\frac{\chi(r)}{2L}=1/V .
$$
Como $\operatorname{Cov}(Z(y),N)=y/V$, $Z_0$ y $N$ son independientes. Sea
$$
                 \phi(z)=\mathbb E F(Z_0(\cdot)-z\,\cdot).
$$
Es una función convexa $L$-Lipschitz en la recta, al ser el promedio de máximos de formas afines con pendientes en $[-L,L]$. Su segunda derivada en distribuciones es una medida positiva $\mu$ de masa a lo sumo $2L$ por los límites de las derivadas laterales. Por independencia y convolución,
$$
       f''(z)=\int_{\mathbb R} G_V(z-u)\,\mu(du),\qquad
                   G_V(x)=\sqrt{V/(2\pi)}\,e^{-V x^2/2}.
 \tag{MezclaPositiva}
$$
Se puede convolucionar en distribuciones pues $\phi$ tiene crecimiento a lo sumo lineal. La identidad es puntual por suavidad.

Fijemos $0<z_0\le L^{-2}$. Para $|z|\le z_0$ y $|u|\le L$, el cociente $G_V(z-u)/G_V(-u)$ está entre $\exp(\pm C L^2 z_0)$, porque $V\asymp L$. Para $|u|>L$ ambas integrales se acotan por $C L^{3/2}\exp(-dL^3)$ usando la masa total. Por positividad,
$$
       \sup_{|z|\le z_0}|f''(z)-f''(0)|
          \le C L^2 z_0 f''(0)+C'e^{-d' L^3}.
 \tag{Relativa}
$$
No se ha dividido por $f''(0)$ ni se ha supuesto una cota inferior cuantitativa para éste.


## 4. Comparación multiplicativa y paso a la derivada

Usamos la notación $D_h^2 v(r)=[v(r+h)+v(r-h)-2v(r)]/h^2$. Para $0<z\le1$,
$$
    D_z^2 Q(0)=\frac{H}{w_H(r)}D_{H z}^2 v(r)
       \asymp \frac{w_{H z}(r)}{z w_H(r)}
       \ge d z^{\beta-1}.
 \tag{PisoRelativo}
$$
En efecto el numerador de la diferencia de $v$ es la integral de $w_u(r)$ desde cero hasta $H z$. Se aplica (RadiosRelativos) en la mitad superior y luego a toda la razón de radios. Este piso, aunque pueda ser pequeño, sólo pierde una potencia fija de $z$.

Sea $a>0$ arbitrario. Dado $h$ suficientemente pequeño tomamos
$$
 \ell=\log(1/h),\qquad M>a+3,\qquad
         n=\lfloor h^{-2}\ell^{-2M}\rfloor,\qquad
             z_0=h/H .
$$
Entonces $z_0\asymp\ell^{-M}$ y $L\asymp\ell$. Para $z\in[z_0/2,z_0]$, por (SuavePropia), (Relativa) y la representación de $D_z^2f(0)$ como promedio triangular de $f''$,
$$
 |D_z^2 Q(0)-f''(0)|
     \le C_p L^{-p} z^{-2}+C'e^{-d' L^3}
                  +C L^2 z_0 f''(0) .
$$
Elegimos $p>M(\beta+1)+a+1$. Los dos primeros términos son $\le C_a\ell^{-a}D_z^2 Q(0)$ por (PisoRelativo), y el último es $\le C_a\ell^{-a} f''(0)$. Absorbiendo los términos relativos a ambos lados observamos que **el mismo** $f''(0)$ sirve para todas esas diferencias. Cancelando el factor $H/w_H$ resulta
$$
 \sup_{r\in K,\ h/2\le s\le h}
         |\log D_s^2v(r)-\log D_h^2v(r)|
                       \le C_{K,a}(\log(1/h))^{-a}.
 \tag{Cociente}
$$
La escala $H$ usada para aproximar es mayor que los dos pasos y no se la cambia durante la comparación.

Cada $D_h^2v$ es continua y estrictamente positiva en $K$ para $h$ pequeño por [concavidad](concavidad.md). Con $a>1$, (Cociente) es sumable en la sucesión diádica y controla los valores intermedios. Así $\log D_h^2 v$ converge uniformemente en compactos a una función continua real. Exponenciando, $D_h^2 v$ converge a una función continua estrictamente positiva $\lambda$ con resto $O_{K,p}((\log(1/h))^{-p})$ para todo $p>0$, usando $a>p+1$. En distribuciones $D_h^2 v\to v''$ al trasladar la diferencia a la función de prueba. Se concluye $v''=\lambda$ clásicamente, por integración en intervalos compactos. Como $v'$ ya es ahora localmente Lipschitz, $|D_h^2v(r)-D_h^2v(s)|\le C_K|r-s|/h$ en el compacto ampliado. Tomando $h=\sqrt{|r-s|}$ obtenemos el módulo anunciado. La fórmula para $g''$ sigue al invertir $v'$ en (FormaEstricta). Esto concluye la prueba.

