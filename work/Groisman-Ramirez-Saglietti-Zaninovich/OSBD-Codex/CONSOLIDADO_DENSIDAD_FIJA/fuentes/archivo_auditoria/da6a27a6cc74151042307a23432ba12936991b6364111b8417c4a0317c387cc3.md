# Incrementos gaussianos a partir de los contactos

En el equilibrio ordinario a tiempo determinista usaremos el perfil (Perfil) y el parámetro de error
$$
                L_n=(\log(2+n))^{1/5}.
$$
Las constantes siguen siendo locales en el precio. El objetivo de este capítulo es identificar todos los incrementos del límite espacial sin suponer (CU) ni una fórmula para la varianza asintótica.

## Una constante límite y tests de muchas filas

Por (Comparar) existe
$$
 \begin{aligned}
      M_\infty(r)&=\lim_{n\to\infty}M_n(r),\qquad
                |M_n-M_\infty|\le C e^{-d L_n},\\
      \chi(r)&=\frac{2 M_\infty(r)}{c},\qquad
                       \frac{v(r)}c\le\chi(r)\le C_K .
 \end{aligned}
 \tag{Constante-contactos}
$$
En efecto sumamos las diferencias sobre potencias de dos consecutivas y comparamos cada tamaño con la potencia de dos anterior. La cola desde el índice $m$ cumple $\sum_{l\ge m}e^{-\alpha l^{1/5}}\le C_\alpha e^{-(\alpha/2)m^{1/5}}$ separando la mitad del exponente. Las cotas se siguen de (Masas) y de que $c$ está separado de cero. Por ahora $\chi$ queda definida por los contactos.

Para una función $F$ acotada e invariante por suma de constantes, de una lista finita cualquiera de alturas a distancia $\le C_A n$ de la fila $a$, con costos de Lipschitz individuales $L_z$, y $n^{4/5}\le b-a\le C_A n$, se tiene
$$
 \begin{aligned}
  \left|\int I_{ab}F\,d\lambda-M_\infty(r)\mathbb E F\right|
   &\le C_A e^{-d_A L_n}
                  \left(\|F\|_\infty+\sqrt n\sum_z L_z\right).
 \end{aligned}
 \tag{Lista-perfil}
$$
La constante es independiente de la longitud de la lista. En efecto, con $D=b-a$ todas las filas trasladadas caben en $[-D^2,D^2]$ para $n$ grande. Hacemos (Test-exterior) a escala $D$ para todas esas filas a la vez. La unión para los conos y los aumentos entre cortes sigue siendo de tamaño polinómico y se puede usar el mismo horizonte aumentando la potencia de la cota de radio. Con una misma ancla previa, el cambio de cada altura en el éxito es $\le D^{9/20}$. Así, al usar (Etiqueta-inicial) y después (Unidad), el error en la factorización con $M_D$ es
$$
       \le C\left(\|F\|_\infty e^{-d L_D}
                           +(D^{9/20}+1)\sum_z L_z\right).
$$
En (Unidad) se integra hasta el pasado infinito para cada lista fija y la constante que queda no usa su tamaño. La aproximación de $M_D$ por $M_\infty$ cuesta $\le C e^{-d L_D}\|F\|_\infty$. Basta $L_D\ge d' L_n$ y $D^{9/20}/\sqrt n\le C_A' n^{-1/20}$, con ampliación de constantes para los tamaños menores.

## Desplazar la parte derecha de una lista

Fijemos
$$
       \max\{4/5,\ 1/(2(1-\Theta))\}<\delta<1,\quad
       0<\epsilon<1/2-\Theta,\qquad \ell=\lfloor n^\delta\rfloor .
$$
Esto es posible por (Reloj). Usamos (Ventanas) en las posiciones $a_1\le\cdots\le a_m$ de módulo a lo sumo $(A+1)n$, con longitudes $\ell$. Escribimos $Q(a)$ para el vector de medias. Sea $G\in C_b^3(\mathbb R^m)$ invariante por traslación común y pongamos
$$
 \begin{aligned}
   D_G&=\|G\|_\infty+\sum_{e=1}^3\ \sum_{i_1,\ldots,i_e}
                       \|\partial_{i_1}\cdots\partial_{i_e}G\|_\infty ,\\
   s_{ij}&=\frac1{\ell^2}\sum_{u\in A_i,\ z\in A_j}
                                      \operatorname{sgn}(z-u).
 \end{aligned}
$$
Se incluyen las repeticiones de índices y se toma signo cero para la diagonal. Para $J=\{i_0+1,\ldots,m\}$ con $1\le i_0<m$ tenemos
$$
 \begin{aligned}
    c n\,\mathbb E\left[G(Q(a+\mathbf1_J))-G(Q(a))\right]
       &= M_\infty\sum_{i\in J,\,j\le m}
                 s_{ij}\mathbb E\partial_{ij}G(Q(a))\\
       &\quad+ O_A\big(D_G e^{-d_A L_n}\big).
 \end{aligned}
 \tag{Desplazar}
$$


Para $i\in J$ el cambio de $Q_i$ es $-Y(A_i+1)/(\ell\sqrt n)$, de segunda norma $\le C/\sqrt{\ell n}$ por (Difusivo). Reemplazar $Y(A_i+1)$ por $Y(A_i)$ cuesta en primera norma una constante por los dos bordes. Taylor da así para el primer miembro de (Desplazar)
$$
     c\sum_{i\in J}\mathbb E[T_i\,\partial_i G(Q(a))]
                 +O\big(D_G(\sqrt n/\ell+1/\ell)\big).
$$
En (Campo-finito) con $\phi=\partial_iG$ se conserva la invariancia. La cota del error al sumar en $i$ es
$$
   C_\epsilon D_G\left(\sqrt n\,\ell^{\Theta-1}
     +\ell^{\Theta-1/2+\epsilon}+\ell^{-1}
     +n^{-1/2}(1+\ell^{\Theta-1})\right).
$$
Es una potencia negativa de $n$ por la elección de $\delta,\epsilon$. Queda $\sum_{i\in J,\,j\le m}\mathbb E[\mathcal A_{ij}\partial_{ij}G(Q(a))]$ con los signos de (Desplazar).

Para cada $i,j$ aplicamos (Lista-perfil) a $\partial_{ij}G(Q(a))$ en cada pareja de filas de la suma para $\mathcal A_{ij}$ a distancia $\ge n^{4/5}$, ordenando la pareja del contacto de menor a mayor. La suma de costos de Lipschitz en todas las alturas es a lo sumo $n^{-1/2}\sum_h\|\partial_{ijh}G\|_\infty$ por las medias de (Ventanas). Las parejas más cercanas son una proporción $\le C n^{4/5}/\ell$ en cada par de ventanas y allí basta la cota de (Masas). Los errores, sumados en $i,j$ y con el costo anterior de Taylor, caben en el de (Desplazar), reduciendo $d_A$ si hace falta. No queda ningún factor por la dimensión fuera de $D_G$.

## Añadir un incremento normal

Sea $\partial_J=\sum_{i\in J}\partial_i$. Si $a_{i_0+1}-a_{i_0}\ge\ell$, los términos con $i,j\in J$ en (Desplazar) se cancelan por antisimetría y para $i\in J$, $j\notin J$ vale $s_{ij}=-1$. Como $\sum_j\partial_{ij}G=0$ la suma se vuelve $\mathbb E\partial_J^2 G(Q(a))$. Si el intervalo tiene largo menor, basta acotar la suma y esa derivada por $D_G$.

Sea $\mathcal T_J G(x)=\mathbb E G(x+\sqrt{\chi/n}\,\mathcal N\mathbf1_J)$ con $\mathcal N$ normal estándar. Taylor en esa dirección da uniformemente
$$
      \left|\mathcal T_J G-G-\frac{\chi}{2n}\partial_J^2 G\right|
                       \le C D_G n^{-3/2}.
$$
Por $M_\infty/c=\chi/2$, al dividir (Desplazar) por $cn$ queda
$$
 \begin{aligned}
 \left|\mathbb E G(Q(a+\mathbf1_J))-\mathbb E\mathcal T_J G(Q(a))\right|
 \le\frac{C_A D_G}{n}
       \left(e^{-d_A L_n}+\mathbf1_{\{a_{i_0+1}-a_{i_0}<\ell\}}\right).
 \end{aligned}
 \tag{Incremento-normal}
$$
Se pueden ampliar $A$ y el compacto de filas en una unidad al tomar el paso.

Empezamos con todas las posiciones iguales a la menor. En orden de izquierda a derecha se abre cada intervalo entre posiciones sucesivas hasta el largo prescrito, desplazando a la derecha una unidad por vez todas las posiciones posteriores. Los demás largos no cambian. Hay a lo sumo $2(A+1)n$ pasos, de los cuales a lo sumo $m\ell$ se dan con el intervalo que se abre menor que $\ell$. En cada paso usamos el test ya promediado con los operadores de los pasos posteriores. Cada operador preserva la invariancia y no aumenta $D_G$. Al sumar telescópicamente desaparece el valor inicial común y los incrementos normales independientes dan la ley de los incrementos de un browniano desde la primera posición. Por invariancia, con $\mathcal B$ un browniano bilateral estándar anclado en cero con ramas independientes,
$$
 \begin{aligned}
    \left|\mathbb E G(Q(a))
         -\mathbb E G\big((\sqrt\chi\,\mathcal B(a_i/n))_{i=1}^m\big)\right|
          \le C_A D_G\big(e^{-d_A L_n}+m\ell/n\big).
 \end{aligned}
 \tag{Lista-normal}
$$
Esta identificación admite posiciones repetidas y posiciones a ambos lados de cero.

