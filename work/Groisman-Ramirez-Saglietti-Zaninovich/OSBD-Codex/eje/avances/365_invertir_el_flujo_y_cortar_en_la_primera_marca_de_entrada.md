# Invertir el flujo y cortar en la primera marca de entrada

**15 de diciembre de 2026. Objetivo B.** Cambiamos el dato inicial de [284] por una frontera temporal. La entrada sobre una fila es independiente de todos los relojes estrictamente a su derecha desde el comienzo de la losa. Parametrizar por el flujo hace que la perturbación en la frontera sea un término lineal exacto.

## 1. Inversa y afirmación

En las unidades de [282, (1)] se tiene en compactos de $p<0$
$$
   V_M(p)=M(v(Mp)-1)=-1/p+O(M^{-3}),\qquad
   C_M(p)=V_M'(p)=p^{-2}+O(M^{-3})
$$
por [208, (5)] y [325]. Para $q$ en un compacto de $(0,\infty)$ y $M$ grande se puede invertir en un intervalo compacto negativo que cubra también una ampliación del compacto de $q$. La inversa $F=F_M$ satisface uniformemente
$$
 \begin{aligned}
   p=F(q)&=-1/q+O(M^{-3}),\\
   F'(q)&=1/C_M(p)=q^{-2}+O(M^{-3}),\\
   -F''(q)&=V_M''(p)/C_M(p)^3\asymp1 .
 \end{aligned}                                                     \tag{1}
$$
Se usa [325, (3)] para la última línea. No se diferencia el error de la expansión.

Dados $D>0$ y $N>0$ fijos tomemos $n$ entero, $L$ real con
$$
       n_0\le n\le M^D,\qquad L_0\le L\le n^{1/4},\qquad
       H=n^{-1/2},\quad m=\lfloor n^{3/2}\rfloor,\quad T=m F'(q).
$$
Los umbrales de $M,n,L$ se toman suficientemente grandes. Con $K=\lceil(\log M)^{500}\rceil$, existe una función de comparación $f$ común a todo $|z|\le1/4$. Es convexa y suave en la recta y satisface
$$
 \boxed{\begin{aligned}
 Q(z)&=-\frac m{\sqrt n}\left[F(q+Hz)-F(q)-Hz F'(q)\right],\\
 \sup_{|z|\le1/4}|Q(z)-f(z)|
      &\le C_N L^{-N}
           +C_D\left(\frac{\log M}{\sqrt n}
                       +\frac{\sqrt L\,K^{1500}}{M}\right),\\
       \|f^{(k)}\|_\infty&\le C_k L^{(k+1)/2},\qquad k=1,2,\ldots .
 \end{aligned}}                                                    \tag{2}
$$
La prueba emplea la comparación de [364, (1)] sólo en duraciones de grado fijo.

## 2. Equilibrio atado a la fila cero

Para cada $z$ tomamos el equilibrio ordinario de precio físico $Mp_z$, $p_z=F(q+Hz)$, flujo $j_z=1+(q+Hz)/M$. Denotamos por $h^z$ las alturas físicas. Observamos
$$
        X(z)=\frac{h_m^z(M^2T)-h_0^z(0)+Mp m-j_0 M^2T}{M\sqrt n}.
$$
No se necesita que estos equilibrios estén acoplados para $z$ distintos. Tenemos
$$
               \mathbb E X(z)=Q(z),\qquad
               \|X(z)\|_l\le C_l,\qquad l\ge1\text{ fijo}.           \tag{3}
$$
En efecto la media del numerador es $-M(p_z-p)m+(j_z-j_0)M^2T$, de donde la identidad por el valor exacto de $T$. Es $O(M\sqrt n)$ por (1). Para la parte centrada aplicamos [286, (3)] con $B_{p_z}(T)\asymp\sqrt n$ por [325, (4)], y
$$
               |m-C_M(p_z)T|\le C n
$$
por (1) y $C_M(p_z)=1/F'(q+Hz)$.

Iniciamos en equilibrio en la época física $-M^2 nL$ y usamos hasta $M^2T$ relojes independientes de la entrada. En tiempo reducido $T>nL$. Salvo fallo de probabilidad $\le C_l L^{-l}$, todo óptimo del equilibrio hasta el destino está en fila $\le0$ en $-nL$ y en fila $\ge1$ en $nL$, en tiempo reducido. Para verlo tomamos el centro $p_z$ de [282, (4)] y allí el paso $1/(C_1\sqrt n)$. Por [325, (3)] y $T+nL\le C n^{3/2}$, la condición sobre la duración por el ancho de velocidades se cumple eligiendo $C_1$ suficientemente grande. La fila característica a tiempo $v$ es $m-C_M(p_z)(T-v)$, con $C_M(p_z)$ separada de cero. En $v=\pm nL$ tiene el signo correspondiente y módulo $\ge d nL$ para $L$ grande. Aplicamos la segunda cota de [282, (4)] a radio $d nL/2$. Se incluyen todos los empates.

## 3. Corte sobre la fila uno

Sean $s_\lambda$ las épocas físicas de marcas de la fila uno en $[-M^2nL,M^2nL]$. Ponemos
$$
 \begin{aligned}
 u_\lambda&=s_\lambda/(M^2n),\\
 A_\lambda&=
 \frac{1+H_{s_\lambda,M^2T}(1,m)+Mp m-j_0(M^2T-s_\lambda)}{M\sqrt n},\\
 Y_z(s)&=h_0^z(s)-h_0^z(0)-j_z s .
 \end{aligned}
$$
En $H$ se excluye la marca inicial ya cobrada y se conserva $-\infty$ en el vacío. El máximo sin piso sobre $\lambda$ de
$$
                 A_\lambda+\frac{Y_z(s_\lambda)}{M\sqrt n}
                                      + z u_\lambda                \tag{4}
$$
es siempre $\le X(z)$ y hay igualdad en el acierto de §2. En efecto al ir de la fila cero a la uno se cobra la unidad en una de esas marcas y antes se puede tomar un camino que realice la altura de la fila cero. No hay allí marca simultánea casi seguramente, así que se puede usar la lectura en $s_\lambda$ para el límite izquierdo. La parte posterior tiene premio $H$ y sólo usa filas de la uno en adelante. Al reunir los dos centros queda
$(j_z-j_0)s_\lambda/(M\sqrt n)=z u_\lambda$.

Agregamos la opción $-L$. La diferencia en módulo entre el nuevo máximo y $X(z)$ es a lo sumo $L+|X(z)|$ y sólo se paga en el fallo de §2 o si $X(z)<-L$. Por (3) y los órdenes arbitrarios en el confinamiento su costo medio es $\le C_N L^{-N}$.

Por unilateralidad, todo $Y_z$ en la ventana es función de la entrada y los relojes de filas $\le0$. Podemos condicionar en los de filas $\ge1$ de la losa completa. Se fijan así $s_\lambda,A_\lambda$, y $Y_z$ conserva su ley ordinaria. Usamos (1) de [364] con traslación del origen al extremo izquierdo de la ventana y resta de la corriente centrada en cero. El piso corresponde a la observación en cero con pago $-L$ en unidades reducidas. Se completan los bordes con pagos $-\infty$, ordenando los tiempos y tomando el mayor pago si coinciden. Se aplican los pagos en unidades físicas multiplicando por $M\sqrt n$.

El parámetro de [364] es $M_z=M/\sqrt{C_M(p_z)}\asymp M$. La duración es $2M^2 nL$ y la cantidad de tiempos es a lo sumo tres más un Poisson de esa media. Por concavidad del logaritmo y $n\le M^D$, el primer costo de [364] dividido por $M\sqrt n$ es en promedio $\le C_D(\log M)/\sqrt n$. La esperanza del costo con $\mathcal E$ se absorbe en esta misma cota. El de varianza da $\le C\sqrt L\,K^{1500}/M$. No se condiciona en el acierto del confinamiento.

## 4. La función común

Después de la resta en cero y la división por $M\sqrt n$, el movimiento browniano en las nuevas unidades tiene la ley bilateral estándar $\mathcal B$ en $[-L,L]$. El resultado de la comparación es
$$
       f(z)=\mathbb E\max\{-L,\ \max_\lambda
                           (A_\lambda+\mathcal B(u_\lambda)+zu_\lambda)\}.
$$
Aquí $\mathcal B$ es independiente de los relojes de la derecha. La ley de esos relojes y los $A_\lambda$ no dependen de $z$. El valor es finito por §3 en cero y por la cota $L$ de Lipschitz en toda la recta. El piso y el supremo de las funciones afines dan convexidad. La estimación de valores de (2) se obtiene de (3)–(4) y §3.

Como en [284, §4], $N_0=(\mathcal B(L)-\mathcal B(-L))/(2L)$ es normal de varianza $1/(2L)$ e independiente de $\mathcal B(u)-uN_0$ y de todos los datos de la derecha. Por tanto $f$ es la convolución de una función $L$-Lipschitz con esa gaussiana. Se deriva una vez la función en sentido débil y $k-1$ veces el núcleo, cuyas derivadas de ese orden tienen norma integral $C_k L^{(k-1)/2}$ por cambio de escala. Queda la última cota de (2). $\square$
