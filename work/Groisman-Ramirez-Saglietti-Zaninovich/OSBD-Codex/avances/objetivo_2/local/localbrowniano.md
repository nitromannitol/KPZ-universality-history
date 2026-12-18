# Invariancia del tiempo local en el equilibrio de gradientes

## 1. Normalización espacial

En el equilibrio ordinario $\mu_\rho$ en un instante determinista, bajo (CU) en compactos interiores, sea
$$
          u_n=\sqrt{\chi(\rho)n/2},\qquad
          Y_n(y)=\frac{h_{\lfloor ny\rfloor}-h_0+
                                    \rho\lfloor ny\rfloor}{u_n}.
$$
Sea $\beta$ un browniano bilateral de varianza dos anclado en cero. Para $K=\Lambda,D$ de [ocupación](ocupacion.md), $g$ medible acotada en $[-R,R]$, pongamos
$$
          A_n^K(u,z)=\int_{-R}^u u_n K(u_n(Y_n(y)-g(y)-z))\,dy .
$$
En particular, para $K=D$ se exige una suma entera exacta de gradientes desde el ancla. Existe una densidad continua $A$ de la ocupación espacial de $\beta-g$ para la medida $dy$ como en (TiempoLocal). Para cada $p\in[1,\infty)$ y $A_0<\infty$ hay $C,\gamma>0$ tales que para cada $n$ suficientemente grande y cada pendiente considerada existe un acoplamiento del perfil y el browniano, que puede depender de $n$ y de la pendiente, con
$$
 \boxed{\displaystyle
        \left\|\|Y_n-\beta\|_{[-R,R]}
        +\max_{K=\Lambda,D}\|A_n^K-A\|_{[-R,R]\times[-A_0,A_0]}
                    \right\|_{L^p}\le C n^{-\gamma}.}
 \tag{LocalBrowniano}
$$
Las constantes se pueden tomar uniformes para cada $g$ y pendientes admitidas, sin supremo aleatorio en la clase de funciones. Mantener una sola pareja de perfil y browniano ya normalizado para todo $n$ sería incompatible con la identidad $Y_{2n}(y)=Y_n(2y)/\sqrt2$. Para $0<y<R/2$ el browniano no verifica esa identidad casi seguramente. El uso del denominador $u_n$ conserva la normalización del paisaje. Si $g=0$, nuestra densidad es la mitad de la densidad de ocupación browniana normalizada con respecto a la variación cuadrática.

## 2. Traslación aleatoria del nivel

Para obtener momentos uniformes realizamos el equilibrio como salida estacionaria con el ancla **inicial** en cero y con $T=(n/\tau)^{3/2}$. Entonces $w_T=n$, $b_0=u_n$. Sea $m=\lfloor cT\rfloor$. Escribimos $N_j$ para la altura de salida y
$$
    Z_n(y)=\frac{N_{m+\lfloor ny\rfloor}
                  +\rho(m+\lfloor ny\rfloor)-Tv(\rho)}{u_n},\qquad
         C_n=Z_n(0).
$$
Por estacionariedad y traslación, $Z_n-C_n$ tiene la ley de $Y_n$. La variable $C_n$ tiene momentos uniformes de todo orden fijo por (ColaLosa) de [losa](../tasas/losa.md), usando el dato anclado en la fila cero. Los momentos de las densidades de ocupación de $Z_n$ se controlan por [extensas](extensas.md). En efecto en [ocupación §§2–3](ocupacion.md) sólo se necesita la ventana y $1+j(y)-j(y')\ge n(y-y')$ para $y>y'$. Ambas propiedades se conservan con $j(y)=m+\lfloor ny\rfloor$.

En esas dos secciones, las constantes para el control Hölder de la densidad triangular y para (CambiarCelda) son uniformes en intervalos de nivel de longitud fija con centro cualquiera. La suma cero y los diámetros de soporte no ven el centro. La cantidad de puntos de discontinuidad por $y$ está acotada por uno más la longitud del intervalo multiplicada por $u_n$. Si $l\le C_n<l+1$, basta tomar para $Z_n$ los niveles en $[l-A_0,l+1+A_0]$ para obtener las cotas para $Z_n-C_n$ en $[-A_0,A_0]$. Para cada momento de orden $p$ se aplica Cauchy–Schwarz con el momento de orden $2p$ de la norma correspondiente en ese rectángulo determinista. Se suma luego $\sum_{l\in\mathbb Z}\mathbb P\{l\le C_n<l+1\}^{1/2}$, uniformemente finita. Se han obtenido para $Y_n$ los momentos uniformes Hölder de exponente $\alpha<1/32$ y la comparación de celdas a costo $C u_n^{-\alpha}$ en $L^p$. No se requiere independencia de $C_n$ respecto del perfil.


## 3. Utilizar la tasa del perfil

Aplicamos ahora (PerfilPotencia) de [perfil](../tasas/perfil.md) al equilibrio estático y el acoplamiento por vecindades de cerrados de [extensas §3](extensas.md). El error uniforme del perfil lineal con la normalización de §1 frente a $\beta$ es a lo sumo $C n^{-a}$ salvo probabilidad $\le C n^{-a}$ para algún $a>0$. En la versión escalonada la cota se mantiene disminuyendo $a$, porque en cada celda se compara con el valor del vértice izquierdo y la oscilación de $\beta$ en $O_R(n)$ celdas de tamaño $1/n$ tiene momentos de orden fijo $O_p(\sqrt{\log(2+n)/n})$ en norma $L^p$. Para la última afirmación basta integrar la unión de las colas del máximo browniano a duración $1/n$. Se usa una ventana ligeramente ampliada. Las normas uniformes de $Y_n$ tienen momentos uniformes de todo orden por la primera estimación de (Ventanas), así como las del browniano. Por tanto en este acoplamiento
$$
                    \big\|\|Y_n-\beta\|_\infty\big\|_{L^p}
                                   \le C_p n^{-a_p}
$$
con $a_p>0$, por Cauchy–Schwarz en la excepción. El acoplamiento del perfil se puede extender al resto del equilibrio por su distribución condicional. La realización del §2 se necesitó sólo para los momentos de los observables, que dependen de la ley marginal.

La existencia, identificación y control Hölder en todo momento de $A$ salen ahora como en [ocupación §4](ocupacion.md), usando esta convergencia en el paso por funciones de prueba. En el acoplamiento del presente apartado, si se convoluciona en el nivel a escala $J^{-1}$, el costo para las dos densidades triangulares en norma uniforme del rectángulo y en $L^p$ está acotado por
$$
           C_{p,\alpha}\big(J^{-\alpha}
                      +J^2(n^{-a_p}+u_n^{-1})\big).
$$
Aquí se comparan la triangular discreta y la densidad límite, regularizando ambas con $\Lambda_J$. Elegimos $J=n^\delta$ con $0<2\delta<\min(a_p,1/2)$ y usamos §2 para volver al conteo exacto. Esto demuestra (LocalBrowniano). La prueba proporciona la tasa sin recurrir a una tasa de potencia para el campo completo.

