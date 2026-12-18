# Factorización en el extremo interior de una franja de supervivencia

**13 de diciembre de 2026.** Lema analítico para [32]. Marcar una serie de celdas en que se cambia la ley permite factorizar las dos caras por separado. Se mantienen **todas** las series anteriores al cambio en una de las leyes, y todas las posteriores en la otra. De este modo no hay que calcular explícitamente la cola de (3) de [32].

## 1. Operadores

Sea $E$ el espacio complejo de funciones $C^1$ en $[0,\infty)$ de norma
$$
                  \|f\|=\sup_{x\ge0}\frac{|f(x)|+|f'(x)|}{(1+x)^8}.
$$
La función $v(x)=x$ pertenece a $E$. Usamos el dual lineal $E^*$, sin conjugación. Para $j\ge1$ sea $G_j:E^*\to E$ el operador
$$
 \begin{split}
   (G_j\mu)(x)&=\mu\big(k_j(x,\cdot)\big),\\
   k_j(x,y)&=\phi_j(x-y)-\phi_j(x+y),\qquad
                 \phi_j(x)=\frac{\exp(-x^2/(8j))}{\sqrt{8\pi j}} .
 \end{split}
$$
Es la densidad de transición del movimiento de varianza cuatro en el semieje, matado en cero. Para $a\ge0$ y $n\ge1$ escribimos $H_n=k_n(a,\cdot)\in E$.

Tomemos una sucesión de operadores $A_l:E\to E^*$, $l\ge1$, tales que
$$
                        \sum l^4\|A_l\|\le\eta .                \tag{1}
$$
Su orientación es $[A_l f](g)=\int f(x)g(y)A_l(dx,dy)$ en el caso de una medida. Pueden no ser simétricos. Pongamos
$$
 \begin{split}
    S&=\sum_{l,j\ge1} G_j A_l,\qquad h=(I-S)^{-1}v,\\
    F_n&=H_n+\sum_{l,j\ge1} G_j A_l F_{n-l-j},\qquad F_i=0\quad(i\le0).
 \end{split}                                                     \tag{2}
$$
La interpretación de $F_n$ es una transición hasta la serie marcada que comienza y termina con tramos libres de duración positiva. Se suman los distintos números de series intermedias.

**Proposición.** Existen constantes absolutas $\eta_0>0,C$ tales que si $\eta\le\eta_0$ se tiene $\|S\|\le1/2$ y existen escalares $p_n=p_n(a,A)$ con
$$
 \begin{split}
    |p_n|&\le C/n,\qquad |p_{n+1}-p_n|\le C/n^2,\\
    \|F_n-p_n h\|&\le C/n^2\qquad(n\ge1).
 \end{split}                                                     \tag{3}
$$
La cota es uniforme en $a\ge0$. Si los $A_l$ dependen holomórficamente de un parámetro en un disco y cumplen (1) allí, $h,F_n,p_n$ se pueden tomar holomorfos en ese disco. En un disco interior (3) se puede derivar a cualquier orden fijo con cambio de constante, derivando el producto entero en la segunda línea.

## 2. Estimaciones gaussianas

Si $V\mu=\mu(v)v$ y $c_*=(2\sqrt{8\pi})^{-1}$, se tiene
$$
 \begin{split}
   \|G_j\|&\le Cj^{-3/2},\quad
   \|G_{j+1}-G_j\|\le Cj^{-5/2},\quad
   \|G_j-c_*j^{-3/2}V\|\le Cj^{-5/2},\\
   \|H_n\|&\le Cn^{-1},\quad
   \|H_{n+1}-H_n\|\le Cn^{-2},\quad
   \|H_n-r_n v\|\le Cn^{-2},\\
   r_n&=c_* a n^{-3/2}\exp(-a^2/(8n)).
 \end{split}                                                     \tag{4}
$$
En efecto para tiempo real $t\ge1$, la derivada de $\phi_t$ de orden $i$ en espacio y $q$ en tiempo se acota por $C_{i,q}t^{-1/2-i/2-q}$ en toda la recta. El núcleo $k_t$ se anula en ambos ejes. La doble derivada mixta se acota por $Ct^{-3/2}$ y su derivada temporal por $Ct^{-5/2}$. En el origen la primera vale $c_*t^{-3/2}$ y su gradiente espacial es cero. Taylor acota la diferencia por $Ct^{-5/2}(x^2+y^2)$. Integrar en una o dos variables permite usar estos cálculos para el núcleo y todas las derivadas requeridas en la norma de operador. En detalle, el supremo del valor absoluto de cada $\partial_x^i\partial_y^j$, $i,j\in\{0,1\}$, dividido por $(1+x)^8(1+y)^8$, acota salvo factor absoluto la contribución correspondiente. Se puede derivar en $x$ en norma de $E$ de la otra variable por la misma regularidad gaussiana hasta una derivada adicional. Para $H$ se usa sólo la anulación en $y=0$, con $\partial_y k_t(a,0)=r_t$ y $\partial_{yy} k_t(a,0)=0$. La tercera derivada cuesta $Ct^{-2}$ uniformemente en $a$. Esto prueba (4).

## 3. Regularidad en la duración

Pongamos $U_s=\sum_{l+j=s}G_j A_l$ para $s\ge1$. Por (1) y (4),
$$
   \|U_s\|\le C\eta s^{-3/2},\qquad
   \|U_{s+1}-U_s\|\le C\eta s^{-5/2}.                            \tag{5}
$$
Para $l\le s/2$ se usan las estimaciones de los tramos libres. Para $l>s/2$ se acota la masa de los $A_l$ por $C\eta s^{-4}$, incluyendo el término nuevo con $j=1$. Se obtiene en particular la cota de $S$ de la proposición.

En sucesiones $Y_n\in E$ nulas para $n\le0$ usemos la norma completa
$$
     \sup_{n\ge1}\left(n\|Y_n\|+n^2\|Y_{n+1}-Y_n\|\right).
$$
La convolución $U*Y$ tiene norma a lo sumo $C\eta$ por la de $Y$. Para el valor se separan los términos $s\le n/2$, con costo $C\eta/n$ sobre la bola unidad, y los demás, con costo $C\eta n^{-3/2}\log(2+n)$. Para la diferencia se escribe
$$
 \begin{split}
   (U*Y)_{n+1}-(U*Y)_n
   ={}&\sum_{s=1}^{b} U_s(Y_{n+1-s}-Y_{n-s})
       +U_{b+1}Y_{n-b}\\
     &+\sum_{t=1}^{n-b-1}(U_{n+1-t}-U_{n-t})Y_t,\quad
                     b=\lfloor n/2\rfloor.
 \end{split}
$$
Los tres costos son $C\eta n^{-2}, C\eta n^{-5/2}$ y $C\eta n^{-5/2}\log(2+n)$. Por (4) se obtiene, tomando $\eta_0$ suficientemente pequeña,
$$
              \|F_n\|\le C/n,\qquad \|F_{n+1}-F_n\|\le C/n^2.    \tag{6}
$$
La solución en este espacio coincide con la recursiva ya que cada duración se determina por las anteriores.

## 4. La cola sólo cambia un escalar

De (2) se deduce
$$
  (I-S)F_n=H_n+\sum_{l,j\ge1}G_j A_l(F_{n-l-j}-F_n).             \tag{7}
$$
En el cociente de $E$ por el subespacio generado por $v$, $H_n$ cuesta $C/n^2$ y $G_j$ cuesta $Cj^{-5/2}$ por (4). Para $l+j\le n/2$ se tiene $\|F_{n-l-j}-F_n\|\le C(l+j)n^{-2}$. Si $l+j>n/2$ y $l>n/4$ basta la suma de los $\|A_l\|$ en esa cola por la cota uniforme de los $F$. En el resto se tiene $j>n/4$. El término con $F_n$ cuesta $C\eta n^{-5/2}$. El otro cuesta a lo sumo $C\eta n^{-5/2}\log(2+n)$ por (6) sumada para cada $l$. Así el miembro derecho de (7) está a distancia $C/n^2$ del subespacio. Tomar
$$
                            p_n=[(I-S)F_n](1)
$$
da esa misma precisión salvo constante, porque evaluar en uno es continuo y $v(1)=1$. Invertir da (3), y las dos cotas de los escalares se siguen de (6). Los asertos de holomorfía y derivación resultan de las sumas localmente uniformes, la serie de Neumann y las estimaciones de Cauchy. Para la suma en $l$ se usa (1) para la convergencia uniforme sin peso.

Esta prueba expone el papel de $j^{-3/2}$. Su primer momento diverge, pero en (7) desaparece en el cociente. Cargar ese término en valor absoluto antes de proyectar perdería la ganancia cuadrática en la escala de altura.
## 5. Aplicación a una sola serie marcada

Sean $A^P_l,A^Q_l$ familias como arriba. Sea $D_l=A_l^Q-A_l^P$ y supongamos $\sum l^4\|D_l\|\le d$. Sean $F^P,h^P$ como en (2) con datos $a,A^P$ y $F^{Q,-},h^{Q,-}$ con datos $b,(A^Q)^{\rm tr}$, donde $[A^{\rm tr}f](g)=[Ag](f)$. Para $n,m\ge1$ sea
$$
    M_{n,m}=\sum_{l\ge1}[D_l F_n^P](F_{m-l}^{Q,-}),\qquad
    c=\sum_l[D_l h^P](h^{Q,-}).
$$
El sitio marcado está a $n$ celdas del inicio. El número de celdas hasta el final es $m$ incluida la propia serie. Para $n,m\asymp q\ge1$,
$$
         |M_{n,m}-p_n^P p_m^{Q,-} c|\le C d q^{-3}.             \tag{8}
$$
En efecto para $l\le m/2$ sustituimos ambos factores por los de (3) y después $p^{Q,-}_{m-l}$ por $p^{Q,-}_m$, por un costo $\le C\|D_l\|(1+l)q^{-3}$. Para $l>m/2$ usamos directamente (6) y la cola de (1) para la diferencia. Se obtiene (8), con holomorfía y control de las derivadas como en la proposición si los pesos y cotas valen en un disco común.

Cuando los operadores de contacto provienen de medidas con integrabilidad suficiente para Fubini en todos los productos, el escalar $c$ es la diferencia de las dos constantes de (3) de [32]. En efecto al expandir las dos funciones $h$ se obtienen todos los productos que tienen un $D_l$, todos los factores anteriores $A^P$ y todos los posteriores $A^Q$. Para cada número fijo de series es la identidad telescópica. Se suma por convergencia de las series de operadores. Si se usa la identificación con integrales de productos de medidas, basta que la hipótesis de pequeña norma (1) valga también con la variación de las medidas. $G_j$ tiene núcleo simétrico y el pasaje a la orientación inversa se verifica por integración ordinaria.

Por tanto, si $c$ y su derivada en cero se anulan, tanto $M_{n,m}$ como su primera derivada en cero son $O(d q^{-3})$. En una ventana con $O(q)$ posibles marcas, el costo de su suma en densidad de brecha es $O(d q^{-2})$. Este cálculo aún no condiciona por los extremos de un puente ni determina las dos constantes. La cota uniforme en $a,b$ es de densidades sin dividir por la transición entre ellos.
