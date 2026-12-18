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

## Integración por partes en las alturas puntuales

Tomemos $m$ posiciones $x_i\in\mathbb Z$, $|x_i|\le A n$, admitiendo repeticiones, y pongamos
$$
 W_i=\frac{h_{x_i}-h_0+rx_i}{\sqrt n},\qquad
 \Sigma_{ik}=\frac{\chi(r)}{2n}(|x_i|+|x_k|-|x_i-x_k|).
$$
Para un test $\phi$ denotamos por $C_j(\phi)$ la suma de las normas uniformes de sus derivadas de orden $j$ sobre todas las listas ordenadas de coordenadas. Para $\phi$ de clase $C^2$ con derivadas primeras y segundas acotadas se cumple
$$
 \left|\mathbb E[W_i\phi(W)]-\sum_k\Sigma_{ik}\mathbb E\partial_k\phi(W)\right|
 \le C_A e^{-d_A L_n}
       \left(\|\phi(W)\|_2+C_1(\phi)+C_2(\phi)\right).
 \tag{Identidad-normal}
$$
Las constantes no dependen de $m$.

Si $x_i=0$ la fila de la identidad es nula. En otro caso sea $I=(\min(0,x_i),\max(0,x_i)]\cap\mathbb Z$ y $s_i=\operatorname{sgn}(x_i)$. Tenemos $W_i=-s_i Y(I)/\sqrt n$ en la notación de (Transporte). Aplicamos esa desigualdad a $\phi(W)$, con suma de costos $\le 2 C_1(\phi)/\sqrt n$ y $0<\epsilon<1/2-\Theta$. En la primera esperanza podemos reemplazar $W_i$ por $-s_i X(I)/(c\sqrt n)$ a costo
$$
         C_A n^{\Theta+\epsilon-1/2}(\|\phi(W)\|_2+C_1(\phi)).
$$

Para cada $a\in I$ aplicamos (Flujo) a $\Phi(h)=\phi(W)$, incluyendo la fila $a$ entre los argumentos si faltaba. La derivada en la altura $h_b$ es
$$
       n^{-1/2}\sum_k(\mathbf1_{\{x_k=b\}}-\mathbf1_{\{0=b\}})\partial_k\phi(W).
$$
Sea $L_b$ el costo resultante al tomar módulos y normas uniformes en cada sumando. En la integral de la izquierda de (Flujo), sustituir el test por el de las alturas originales cuesta $\le L_a\mathbb E f_a^2/2$. Tras sumar y dividir por $c\sqrt n$ se paga $\le C C_1(\phi)/n$. La suma de costos de segundo orden de $\Phi$ es $\le4 C_2(\phi)/n$. Los restos de (Flujo) cuestan por tanto en total $\le C_A C_2(\phi)/\sqrt n$ después de la misma división.

Escribamos $J_{ab}(F)=\operatorname{sgn}(a-b)\int I_{ab}^\circ F\,d\lambda$ con $J_{aa}=0$. El término principal resulta
$$
 -\frac{s_i}{cn}
      \sum_k\sum_{a\in I}
        \left[J_{a,x_k}(\partial_k\phi(W))-J_{a,0}(\partial_k\phi(W))\right].
$$
En cada término $J_{ab}$ sustituimos la integral por $M_\infty\mathbb E\partial_k\phi(W)$, conservando el signo. Para $|a-b|<n^{4/5}$ cuesta a lo sumo $C\|\partial_k\phi\|_\infty$ por (Masas), en a lo sumo $2n^{4/5}+1$ filas por $b$. En las restantes usamos (Lista-perfil) con la pareja ordenada y el costo $\le2 n^{-1/2}\sum_h\|\partial_{kh}\phi\|_\infty$ de la derivada. El error total queda acotado por el lado derecho de (Identidad-normal), pues toda potencia inversa fija se absorbe en $C_A e^{-d_A L_n}$.

Finalmente $\operatorname{sgn}(z)=|z|-|z-1|+\mathbf1_{\{z=0\}}$ para $z$ entero, luego
$$
 \begin{aligned}
 -s_i\sum_{a\in I}[\operatorname{sgn}(a-x_k)-\operatorname{sgn}(a)]
     &=|x_i|+|x_k|-|x_i-x_k|\\
     &\quad-s_i(\mathbf1_{\{x_k\in I\}}-\mathbf1_{\{0\in I\}}).
 \end{aligned}
$$
La corrección aporta a lo sumo $C C_1(\phi)/n$. Por $2M_\infty/c=\chi$ queda (Identidad-normal).

## Comparación con el vector gaussiano

Sea $Z$ independiente de $W$, gaussiano centrado de covarianza $\Sigma$. Es la lista en $x_i/n$ de un browniano bilateral estándar $\mathcal B$ multiplicado por $\sqrt{\chi(r)}$. Para $G\in C_b^3(\mathbb R^m)$ se cumple
$$
 \left|\mathbb E G(W)-\mathbb E G(Z)\right|
        \le C_A e^{-d_A L_n}\sum_{j=1}^3 C_j(G).
 \tag{Lista-normal}
$$
En efecto, sea $V_t=\sqrt t W+\sqrt{1-t}Z$. En $0<t<1$ derivamos la media de $G(V_t)$, con derivada integrable hasta los extremos por las primeras normas de los vectores y las derivadas acotadas a lista fija. La contribución de $Z$ es
$$
 -\frac1{2\sqrt{1-t}}\sum_i\mathbb E[Z_i\partial_iG(V_t)]
          =-\frac12\sum_{i,k}\Sigma_{ik}\mathbb E\partial_{ik}G(V_t).
$$
La integración por partes gaussiana vale aun para matrices singulares, escribiendo el vector como imagen lineal de normales independientes. A $Z$ fijo aplicamos (Identidad-normal) a $\phi_i(w)=\partial_iG(\sqrt t w+\sqrt{1-t}Z)$ en la contribución de $W$, con factor $1/(2\sqrt t)$. El término principal cancela exactamente el de $Z$. Sumando en $i$, los tres costos quedan multiplicados respectivamente por $1/(2\sqrt t)$, $1/2$ y $\sqrt t/2$. Integrar las cotas y tomar los extremos da la afirmación.
