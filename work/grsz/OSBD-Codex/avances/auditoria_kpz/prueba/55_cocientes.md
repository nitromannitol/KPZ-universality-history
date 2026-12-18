
## Comparar una familia de pasos con la misma convolución

Para $D_h^2 v(r)=[v(r+h)+v(r-h)-2v(r)]/h^2$ se tiene a $0<z\le1$
$$
       D_z^2 Q(0)=\frac{H}{w_H(r)}D_{Hz}^2v(r)
           \asymp\frac{w_{Hz}(r)}{z w_H(r)}
                       \ge d z^{\beta-1}
 \tag{Piso-relativo}
$$
con $\beta$ de (Radios). En efecto el numerador de la diferencia de $v$ es $\int_0^{Hz}w_s(r)\,ds$. En la mitad superior $w_s(r)$ es comparable a $w_{Hz}(r)$ por (Radios) y en todo el intervalo está acotado por arriba por ese valor. La última desigualdad aplica de nuevo (Radios). Este paso no compara $w_H(r)$ con $H$.

Sea $h$ pequeño y escribamos $R_h^*=(\log(1/h))^{1/5}$. Elegimos
$$
    0<b_*<\frac{d_*}{2(\beta+1)},\qquad
    n=\left\lfloor h^{-2} e^{-2 b_* R_h^*}\right\rfloor,\qquad
    z_0=h\sqrt n .
$$
Así $z_0\asymp e^{-b_* R_h^*}$ y $R_h^*\le L_n\le 2 R_h^*$ para $h$ suficientemente pequeño. Fijamos $\alpha_0<\min(d_*/4,b_*/8)$ en (Suavizar). Entonces $L^2 z_0\le C e^{-b_* R_h^*/2}$, en particular $z_0\le L^{-2}$.

Para $z_0/2\le z\le z_0$ sea $A_z=D_z^2 Q(0)$ y $D_*=f''(0)$. Las segundas diferencias de $f$ son promedios con la densidad triangular $(z-|u|)^+/z^2$ de $f''(u)$, por dos integraciones. Por (Suavizar) y (Error-relativo),
$$
    |A_z-D_*|
       \le 4 C_{\alpha_0} z^{-2} e^{-d_* L_n}
                 +C'e^{-d' L^3}+C L^2 z_0 D_* .
$$
Al dividir los dos primeros términos por $A_z$ aplicamos (Piso-relativo). El primero da a lo sumo $C_{\alpha_0}'\exp\{[-d_*+(\beta+1)b_*]R_h^*\}$. El segundo es aún menor para $h$ suficientemente pequeño pues $L\ge e^{\alpha_0 R_h^*}$. Queda
$$
       |A_z-D_*|\le\eta_h(A_z+D_*),
                \qquad \eta_h=C e^{-d R_h^*}\longrightarrow0 .
$$
Como $A_z>0$, para $\eta_h<1/2$ esto fuerza $D_*>0$ y acota el cociente $A_z/D_*$ entre $(1-\eta_h)/(1+\eta_h)$ y su inverso. La misma función $f$ y el mismo $H/w_H(r)$ sirven en todo $[z_0/2,z_0]$. Al tomar logaritmos y comparar con $z_0$ obtenemos
$$
       \sup_{\substack{r\in K\\ h/2\le s\le h}}
                 |\log D_s^2v(r)-\log D_h^2v(r)|
                          \le C e^{-d R_h^*}.
 \tag{Comparación-relativa}
$$


## De los cocientes a la derivada

Fijemos $h_0>0$ dentro del rango de (Comparación-relativa). Como $D_{h_0}^2v$ es continua y estrictamente positiva en $K$ por (Inversas), su logaritmo es acotado. Sumando sobre los pasos $2^{-j}h_0$ tenemos convergencia uniforme de los logaritmos a una función continua y finita $\ell(r)$. En efecto, la cola a partir de cualquier $h\le h_0$ satisface
$$
 \sum_{j\ge0}\exp\{-d(\log(1/h)+j\log2)^{1/5}\}
                        \le C e^{-(d/2)R_h^*}
$$
al reservar la mitad del exponente para sumar la serie en $j$. Para un paso intermedio la comparación con el extremo superior de su intervalo diádico cuesta un término más. Así converge toda la familia al mismo límite. Las funciones obtenidas sobre compactos que se superponen coinciden por unicidad del límite. Exponenciando,
$$
   \lambda=e^\ell,\qquad 0<\inf_K\lambda\le\sup_K\lambda<\infty,\qquad
   \sup_{r\in K}|D_h^2v(r)-\lambda(r)|\le C e^{-d' R_h^*}.
 \tag{Cocientes}
$$

Para $x<y$ en $I$ usemos $K=[x,y]$, $h=(y-x)/m$. El telescopio exacto
$$
     h\sum_{i=1}^{m-1}D_h^2v(x+ih)
                =\frac{v(y)-v(y-h)}h-\frac{v(x+h)-v(x)}h
$$
da al pasar al límite $\int_x^y\lambda(u)\,du=v'(y)-v'(x)$, por (Cocientes), continuidad de $\lambda$ y diferenciabilidad de $v$ en los extremos. Por el teorema fundamental del cálculo y derivación de la inversa en (Inversas),
$$
       v\in C^2(I),\qquad v''(r)=\lambda(r)>0,\qquad
       G\in C^2(0,1),\qquad G''(v'(r))=-1/v''(r) .
 \tag{Curvatura}
$$
En particular, para todo compacto interior $K$, tomando los extremos de $\lambda$ sobre su envolvente convexa,
$$
      0<d_K\le\frac{v'(s)-v'(r)}{s-r}\le C_K<\infty,
              \qquad r,s\in K,\quad r\ne s .
 \tag{CU}
$$
La diferenciabilidad de $v$ y $0<v'<1$ en $I$ ya estaban establecidas. Esto completa la condición de curvatura bilateral uniforme.

Además, integrando la derivada en el centro de $D_h^2v$ y aplicando (CU) en un compacto ampliado,
$$
                |D_h^2v(r)-D_h^2v(s)|\le 2 C_K |r-s|/h .
$$
Con $h=\sqrt{|r-s|}$ en (Cocientes), para $r,s$ próximos, y aumentando la constante para los demás pares, obtenemos
$$
        |v''(r)-v''(s)|\le C\exp\{-d(\log(2+|r-s|^{-1}))^{1/5}\}.
 \tag{Módulo-curvatura}
$$
Es un módulo de Dini por el cambio de variable $u=\log(1/|r-s|)$. Vale también para $G''$ en la variable de dirección por (CU) y el piso de $v''$, y para $\chi$ por (Módulo-varianza). Sólo necesitaremos la continuidad y las cotas bilaterales en compactos.

