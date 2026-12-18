# El primer y el último desacuerdo de una ventana ocupada

## 1. Las tres longitudes y la masa

Sea $P\sim\mathcal C_l$ de [Euler visible](euler.md) y $K=\operatorname{supp}(dD_P|_{[0,1]})$. En esta nota se permite $l=0$ usando la extensión allí construida. Definamos
$$
           X=\min K,\qquad Y=\max K-\min K,\qquad
          Z=1-\max K,\qquad M=D_P(1)/2.
$$
Para $t,q>0$ y $a\in\mathbb R$ sean
$$
   f_a(t,q)=\frac{q\,e^{-(q-at)^2/(2t)}}{\sqrt{2\pi}\,t^{3/2}},
          \qquad g_a(t)=\frac{\phi(a\sqrt t)}{\sqrt t}
                                          -a\Phi(-a\sqrt t) .
$$
Recordemos $c_l(1)$ de [reflejado](reflejado.md). La densidad conjunta, con $z=1-x-y$, es
$$
 \boxed{\displaystyle
     \mathbb P(X\in dx,Y\in dy,M\in dm)=
        \frac{2g_l(x) f_l(y,m) g_l(z)}{c_l(1)}\,dx\,dy\,dm ,
       \qquad x,y,z,m>0 .}
 \tag{ExtremosVisibles}
$$
Integrar en $m$ reemplaza $f_l(y,m)$ por $g_{-l}(y)$. En particular hay simetría entre los dos extremos. Cuando $l=0$,
$$
        (X,Y,Z)\sim\operatorname{Dirichlet}(1/2,1/2,1/2),
                \qquad M/\sqrt Y\ \text{es independiente de }(X,Y,Z)
 \tag{TresLongitudes}
$$
y $M/\sqrt Y$ tiene densidad $u e^{-u^2/2}$ en $u>0$.

Así, en OSBD con las hipótesis de [tiempo](tiempo.md), condicionado en que en la fila $n$ haya un evento en $(0,n/c]$, la ley de la espera desde el inicio hasta el primero, el lapso desde el primero al último y la espera final, los tres divididos por $n/c$, junto con la masa total enviada **de discrepancia** dividida por $2s_n$, dista de la de $(Z,Y,X,M)$ a lo sumo $C_A\Lambda_n^{-e}$ en distancia acotada Lipschitz. Vale lo mismo en el bloque espacial $(0,n]$ condicionado en presencia, en el orden $(X,Y,Z,M)$ y usando la escala $n$ para las tres distancias. Se trata de afirmaciones conjuntas por (SoporteVisible), con cualquiera de los dos condicionamientos y convención arbitraria si la otra ventana está vacía, por (MismaPresencia). La continuidad Lipschitz de mínimo y máximo de un compacto no vacío para la distancia de Hausdorff y la lectura del precio en los dos extremos dan la tasa. En particular el régimen $n\to\infty$, $\delta\sqrt n\to0$ da (TresLongitudes). Para el cociente discreto que divide por la raíz del lapso puede asignarse cualquier valor a lapso cero, ya que $\mathbb P(Y=0)=0$ en el límite. La tasa afirmada es para el vector antes de tomar ese cociente.

## 2. Instante y valor de un máximo browniano

El primer cruce $\tau_q$ del nivel $q>0$ por $W(t)+at$ tiene en tiempos finitos densidad $f_a(t,q)$. En efecto para $a=0$ basta reflexión y al introducir la deriva se multiplica la densidad por $\exp(aq-a^2t/2)$ por el martingala exponencial detenido a horizonte acotado. Una integración gaussiana da
$$
      \int_0^\infty f_a(t,q)\,dq=g_{-a}(t),\qquad
      e^{-2a q} f_a(t,q)=f_{-a}(t,q).
$$
Para el máximo $M_a(b)=\sup_{0\le s\le b}(W(s)+as)$ se tiene por reflexión con deriva
$$
 \begin{aligned}
     \mathbb P(M_a(b)\le h)
       &=\Phi((h-ab)/\sqrt b)-e^{2ah}\Phi((-h-ab)/\sqrt b),\\
     \frac1h\mathbb P(M_a(b)\le h)&\longrightarrow 2g_a(b)
                                                  \qquad(h\downarrow0),
 \end{aligned}
$$
donde la convergencia es uniforme en compactos de $b>0$ a deriva fija.

Sea $T_a(b)$ el instante del máximo, único casi seguramente. En efecto para dos intervalos cerrados disjuntos con extremos racionales, permitiendo también $0,b$, los máximos no coinciden casi seguramente por el incremento independiente de densidad continua en la separación. Ambos extremos temporales se descartan por reflexión y reversión de incrementos. Para $0<y<b$ y $m>0$ la densidad en $dy\,dm$ de $(T_a(b),M_a(b))$ es
$$
                            2 f_a(y,m)g_a(b-y).
 \tag{MaximoConDeriva}
$$
Para verlo tomamos el mayor múltiplo $kh$ de $h$ por debajo del máximo y la primera visita a ese múltiplo. Si el múltiplo es positivo, su contribución a la ley del instante en $dy$ es exactamente
$$
               f_a(y,kh)\,\mathbb P(M_a(b-y)<h)\,dy
$$
por Markov fuerte. A paso tendiendo a cero el múltiplo y su tiempo tienden al máximo y a su instante, por continuidad y unicidad. Con tests continuos de soporte compacto en el abierto se pasa por sumas de Riemann usando la derivada de arriba. Como la pareja está en el abierto casi seguramente se obtiene la fórmula completa.

## 3. La primera visita y el resto del intervalo

En $[0,1]$ la ley buscada de la diferencia de perfiles es la imagen de
$$
         \frac{1}{c_l(1)}\mathbb P(dW)
                    \mathbf1_{\{0<q<M_l(1)\}}e^{-2l q}\,dq
$$
por el camino $2(M_l-q)^+$. Casi seguramente en esta ley, el primer punto de su soporte de aumento es $\tau_q$ y el último es el instante del máximo. Para la primera afirmación se usa que el movimiento a partir de la primera visita a $q$ toma valores mayores inmediatamente, por Markov fuerte a $q$ fijo e integración en $q$. La segunda se deduce de unicidad del máximo. El máximo sobre el tramo desde $\tau_q$ medido por encima de $q$ vale $M$.

Para $q>0$ fijo, al integrar el instante $x=\tau_q$ hasta uno, el tramo restante es un browniano con deriva $l$ de longitud $1-x$ a partir de ese nivel. Su máximo es positivo casi seguramente, de modo que ya se cumple la restricción $q<M_l(1)$. Por (MaximoConDeriva) la contribución es proporcional a
$$
          e^{-2lq} f_l(x,q)\,2 f_l(y,m)g_l(1-x-y)\,dx\,dq\,dy\,dm.
$$
La primera integral en $q$ da $g_l(x)$, lo que prueba (ExtremosVisibles). Para $l=0$, $g_0(t)=(2\pi t)^{-1/2}$ y $c_0(1)=\sqrt{2/\pi}$, luego la densidad de longitudes es $(2\pi\sqrt{xyz})^{-1}$ y la condicional de $M$ dado el triple es $(m/y)e^{-m^2/(2y)}$. Esto prueba (TresLongitudes). En el paso $l\downarrow0$ se puede usar directamente la convergencia de las densidades en variación total por convergencia puntual y conservación de sus masas.
