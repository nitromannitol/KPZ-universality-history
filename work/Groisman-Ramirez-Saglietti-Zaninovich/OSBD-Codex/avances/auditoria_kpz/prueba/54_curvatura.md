# Curvatura positiva en todas las direcciones interiores

Veremos que el control del perfil a una sola escala espacial identifica las segundas derivadas de la forma en toda dirección interior. Trabajamos en un compacto $K$ del intervalo de precios $I=(-\infty,r_*)$, con las ampliaciones necesarias dentro de $I$. Hasta terminar el argumento sólo usamos (Radios) para cambiar de escala en los incrementos de velocidad.

## La media a tiempo y sitio fijos

Para $n$ entero grande y $r\in K$ pongamos
$$
       B=\sqrt n,\qquad H=1/B,\qquad
       t=t_r(B)=n/w_H(r),\qquad c=v'(r),\qquad m=\lfloor ct\rfloor .
$$
Aquí $H$ sin subíndices es un paso en el precio. Para $|z|\le1$ sean
$$
 \begin{aligned}
      r_z&=r+H z,\qquad
      Q(z)=\frac{v(r_z)-v(r)-cHz}{H w_H(r)},\\
      A_i&=\frac{H_{0,t}(i,m)+r(m-i)-tv(r)}B .
 \end{aligned}
$$
El premio sin acceso es $-\infty$. Usamos un perfil de equilibrio a precio $r_z$ en cero, anclado en la fila cero e independiente de los relojes de $(0,t]$. El máximo
$$
    X(z)=\max_i\left\{A_i+B_n^{r_z}(i/n)-z i/n\right\}
$$
es $(h^{r_z}_m(t)+r m-tv(r))/B$ por (Caminos). Como $\mathbb E h_m^{r_z}(t)=t v(r_z)-r_z m$, resulta la igualdad exacta
$$
                   Q(z)=\mathbb E X(z)+z(m-ct)/n .
 \tag{Media-propia}
$$

Por monotonía de $v'$, $0\le Q(z)\le1$ y $|m-tv'(r_z)|\le n+1$. Además $B_t(r_z)\asymp B$ por comparación de centros en (Reloj). Restando el valor medio de la altura en $X(z)$, basta el control de tránsito hacia $m$ con precio $r_z$ y el de la diferencia de alturas centrada a tiempo inicial entre cero y $m-\lfloor v'(r_z)t\rfloor$. Por (Tránsito-propio) y (Difusivo) tenemos $\sup_{|z|\le1}\|X(z)\|_p\le C_p$ para todo $p$ fijo. El confinamiento después de (Tránsito-propio) da para $L$ grande
$$
        \sup_{|z|\le1}\mathbb P\{\text{algún óptimo empieza en }|i|>nL\}
                        \le C_p L^{-p}.
$$
Son cotas uniformes para cada $z$, sin exigir una realización conjunta de las entradas.


## Aproximar mediante una entrada gaussiana

Sea $L_n=(\log(2+n))^{1/5}$ como antes. Usaremos
$$
             L=\lceil e^{\alpha_0 L_n}\rceil
$$
para una constante $\alpha_0>0$ pequeña. Para $Z$ en $[-L,L]$ ponemos
$$
 \begin{aligned}
   F(Z)&=\max\big\{-L,\ \max_{|i|\le nL}\{A_i+Z(i/n)\}\big\},\\
   f(z)&=\mathbb E F(\sqrt{\chi(r)}\,\mathcal B(\cdot)-z\,\cdot),
 \end{aligned}
$$
con el browniano independiente de la semilla. El máximo inferior a $-L$ se reemplaza por $-L$ aun si no hay ningún acceso desde la ventana. Para toda $\alpha_0$ suficientemente pequeña se tiene
$$
          \sup_{|z|\le1}|Q(z)-f(z)|
                  \le C_{\alpha_0} e^{-d_* L_n},
 \tag{Suavizar}
$$
con $d_*>0$ independiente de la elección entre esas $\alpha_0$.

En efecto, el costo de pasar a $F$ con la entrada original inclinada es $\le |X(z)|+L$ en el fallo de confinamiento o de $X(z)\ge-L$, y cero fuera. Por los momentos y Cauchy–Schwarz cuesta en media $\le C_p L^{-p}$ para todo $p$ fijo. Las expectativas son finitas. La parte positiva del máximo libre de los $A_i$ tiene cola exponencial uniforme por (Exceso-total) hacia el extremo dado.

Dada la semilla, en los perfiles $U$ sobre $[-1,1]$ consideremos el test
$$
        F(\sqrt L\,U(\cdot/L)-z\,\cdot)-F(-z\,\cdot).
$$
Su constante de Lipschitz es a lo sumo $\sqrt L$ y su módulo es $\le\sqrt L\|U\|_\infty$. Por interpolación lineal se tiene exactamente $B_n^{r_z}(y)=\sqrt L\,B_{nL}^{r_z}(y/L)$ usando la misma entrada. Para el browniano se tiene la misma identidad en ley. Truncamos el test entre $\pm L^2$. El costo de quitar el truncamiento en ambas leyes es $\le C_p L^{-p}$ a cada orden por los momentos de los supremos. El cambio de ley para el test truncado cuesta $\le C L^2 e^{-d_1 L_{nL}}$ por (Perfil-normal) en el **compacto fijo** $[-1,1]$ al precio $r_z$, usando independencia de la entrada y el futuro. Finalmente sustituir $\sqrt{\chi(r_z)}$ por $\sqrt{\chi(r)}$ con el mismo browniano cuesta
$$
               C\sqrt L\,|\chi(r_z)-\chi(r)|\le C'\sqrt L e^{-d_2 L_n}
$$
por (Constante-contactos), (Módulo-varianza) y $|r_z-r|\le1/\sqrt n$. Sumando el redondeo de (Media-propia), el error completo queda acotado por
$$
       C_p L^{-p}+C L^2 e^{-d_1 L_n}+C'\sqrt L e^{-d_2 L_n}+1/n .
$$
Se fija $d_*<\min(d_1,d_2)/2$, se restringe $\alpha_0<d_*/4$ y se elige $p>d_*/\alpha_0$. Esto prueba (Suavizar).


## Una mezcla positiva de gaussianas

Sea $Z=\sqrt{\chi(r)}\,\mathcal B$ y pongamos
$$
           N_0=\frac{Z(L)-Z(-L)}{2L},\qquad
           V=\frac{2L}{\chi(r)},\qquad Z_0(y)=Z(y)-yN_0 .
$$
Se tiene $\operatorname{Var} N_0=1/V$ y $\operatorname{Cov}(Z(y),N_0)=y/V$ para $-L\le y\le L$ por las ramas independientes. Así $Z_0$ y $N_0$ son independientes por gaussianidad y la semilla es independiente de ambos. La función
$$
                 \phi(z)=\mathbb E F(Z_0(\cdot)-z\,\cdot)
$$
es convexa y $L$-Lipschitz en toda la recta, pues es un promedio de máximos de funciones afines con pendientes en $[-L,L]$, incluyendo la constante de recorte. Por tanto $f$ es la convolución de $\phi$ con la densidad $G_V$ de $N_0$ y
$$
 \begin{aligned}
          f''(z)&=\int G_V(z-u)\,\mu(du),&
          G_V(y)&=\sqrt{V/(2\pi)}\,e^{-V y^2/2},\\
          \mu&\ge0,& \mu(\mathbb R)&\le 2L .
 \end{aligned}
 \tag{Mezcla-positiva}
$$
En efecto la derivada derecha de $\phi$ es no decreciente y acotada en módulo por $L$. Su medida de Stieltjes es $\mu$. Para derivar una vez bajo la integral se usa el control Lipschitz y que las dos derivadas laterales coinciden salvo en un conjunto numerable. Escribiendo la derivada derecha como su límite en $-\infty$ más la masa acumulada de $\mu$, Fubini y derivación de la distribución normal dan la fórmula para $f''$.

Para $0<z_0\le L^{-2}$, $|z|\le z_0$ y $|u|\le L$,
$$
     \left|\log\frac{G_V(z-u)}{G_V(-u)}\right|
                =|V(zu-z^2/2)|\le C L^2 z_0 ,
$$
por $V\asymp L$. Para $|u|>L$ las dos contribuciones a las integrales con $\mu$ son a lo sumo $C L^{3/2}e^{-d L^3}$. Usando positividad para integrar la cota relativa se obtiene
$$
       \sup_{|z|\le z_0}|f''(z)-f''(0)|
                     \le C L^2 z_0 f''(0)+C'e^{-d' L^3}.
 \tag{Error-relativo}
$$
No se ha supuesto un piso cuantitativo para $f''(0)$. Un control absoluto de tercera derivada por sí solo podría ser insuficiente si el segundo cociente que queremos estimar fuese pequeño.

