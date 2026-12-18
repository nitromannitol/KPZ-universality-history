# Inclinaciones y diámetro de incrementos

**13 de diciembre de 2026.** Se mejora [183, (1)] inclinando a la vez en varias secciones. Para dos tiempos cercanos, la segunda diferencia en esperanza del máximo para una inclinación del incremento contiene un factor proporcional a su separación. Esto permite sumar sobre una malla utilizando diferencias entre niveles.

## 1. Una cota para cualquier funcional lineal a tiempos fijos

Tomamos $z=(x,s;y,t)$ determinista en $\mathcal D_B$, las curvas de $\mathcal C_z(a)$ de [183], $a>0$, y una partición determinista $s=u_0<u_1<\cdots<u_n=t$. Sean $h_i=u_i-u_{i-1}$ y $H=t-s$. Denotamos por $l$ la interpolación afín entre las puntas de $z$. Para $\xi\in\mathbb R^{n-1}$, prolongado con $\xi_0=\xi_n=0$, escribimos
$$
              Q(\xi)=\sum_{i=1}^n\frac{(\xi_i-\xi_{i-1})^2}{h_i}.
$$
Para una forma lineal $\lambda$ en esas variables sea $V_\lambda=\sup_{Q(\xi)\le1}|\lambda(\xi)|^2$. Evaluando $\lambda$ en $\xi_i=\gamma(u_i)-l(u_i)$, tenemos para $r>0$
$$
    \Pr\left\{\operatorname{diam}
          \{\lambda(\xi):\gamma\in\mathcal C_z(a)\}\ge r\right\}
                              \le 4a V_\lambda/r^2.                \tag{1}
$$

En efecto, pongamos $w_i=l(u_i)+\xi_i$ y
$$
       P(\xi)=\sum_{i=1}^n J(w_{i-1},u_{i-1};w_i,u_i)
$$
con $J$ de [183, (2)]. Este proceso es estacionario en $\xi$ bajo toda traslación determinista. Para cada hoja, el cambio afín de posición que tiene en los extremos de su intervalo los dos desplazamientos requeridos preserva la ley de $J$ por [166, (1), §4] como en [183, §3]. Las hojas de esos intervalos son independientes. Se permite un cambio afín distinto en cada una porque se empezó fijando una partición determinista.

Para $b$ real sea
$$
           N(b)=\max_\xi\{P(\xi)-Q(\xi)+b\lambda(\xi)\}.
$$
A partición fija $Q$ es definida positiva por los extremos nulos. Se puede usar la cota [183, (2)] para obtener existencia e integrabilidad como en [183, §3], con constantes dependientes de la partición. La composición y la descomposición de la energía en la de $l$ y la de $\xi$ dan $N(0)=J(z)$. El valor de $P-Q$ en los nodos de una curva de la familia está entre $N(0)-a$ y $N(0)$.

En el producto escalar asociado a $Q$ escribimos $\lambda(\xi)=\langle v,\xi\rangle_Q$, de modo que $Q(v)=V_\lambda$. Completando cuadrados, $N(b)$ tiene la ley de $N(0)+b^2 V_\lambda/4$. La variable no negativa $N(b)+N(-b)-2N(0)$ tiene por tanto media $b^2 V_\lambda/2$. Si ocurre el evento de (1), es al menos $br-2a$ para $b>0$. Tomando $b=4a/r$ resulta (1), con la medibilidad justificada como en [183, §3].

Para $s\le u<u'\le t$, $h=u'-u$, se deduce
$$
 \Pr\left\{\operatorname{diam}
       \{\gamma(u')-\gamma(u):\gamma\in\mathcal C_z(a)\}
                   \ge r\right\}
                          \le 4a\,h(1-h/H)/r^2 .                  \tag{2}
$$
En efecto tomamos esos tiempos y los extremos, sin duplicados. Para la diferencia de posiciones centradas, $V_\lambda=h(1-h/H)$ por Cauchy en el intervalo y en su complemento, con igualdad para pendiente constante en el intervalo y otra constante en el complemento. Si $h=H$ es trivial.

## 2. Una estimación para los incrementos grandes

En vez de truncar el módulo de continuidad en un evento de probabilidad pequeña, promediamos la segunda diferencia sobre una familia de inclinaciones. Para $0<a\le1$, llamando $Y_{u,u'}$ al diámetro de los incrementos de (2), obtendremos
$$
       \Pr\{Y_{u,u'}\ge r\}
          \le C_B\, a h\, r^{-2}
                    \exp\{-c_B(r/\sqrt h)^{3/2}\},\quad r>0.       \tag{3}
$$
El caso $h=H$ es inmediato. Usamos la misma partición de (2) con $\lambda$ la diferencia de posiciones centradas.

Para $\theta\in\mathbb R$ sea $Y(\theta)$ el diámetro de $\lambda(\xi)$ entre los $\xi$ tales que
$$
              P(\xi)-Q(\xi)+\theta\lambda(\xi)
                                             \ge N(\theta)-a.
$$
Por [183, §2] estos nodos se pueden unir por geodésicas. De aquí $Y(0)=Y_{u,u'}$. Para cada $\theta$ determinista $Y(\theta)$ tiene la misma ley que $Y(0)$, pues por el cambio $\xi=\xi'+\theta v/2$ la familia de los nodos cerca del máximo tiene la ley de una traslación determinista de la inicial. El cambio en $\lambda$ es una constante. El diámetro es alcanzado por compacidad. La medibilidad conjunta necesaria para integrar puede verse tomando extremos en nodos racionales con umbral estricto $N(\theta)-a-1/m$ y pasando al límite por continuidad y coercividad.

Para $|\theta|\le2/\sqrt h$ todo nodo de esa familia verifica
$$
                       |\lambda(\xi)|\le C_B\sqrt h\,(1+M),       \tag{4}
$$
con $M$ de [183, (2)] común a todos los parámetros. En efecto, por [183, §2] aplicado al unir sus posiciones, se obtiene una curva de déficit $d=N(0)-P(\xi)+Q(\xi)\ge0$. Sea $\xi^*$ un máximo sin inclinación. Por la definición de la familia,
$$
       d\le a+|\theta|\,(|\lambda(\xi)|+|\lambda(\xi^*)|).
$$

Por [183, (6)] y la cota para la pendiente de $l$,
$$
      |\lambda(\xi)|/\sqrt h
            \le C_B\left(1+\sqrt d
                   +\sqrt M\, h^{1/6}
                   \log^{1/3}\!\left(\frac{C_B(2+M+\sqrt d)}h\right)\right)
            \le C_B'(1+\sqrt d+M).
$$
Se usa la acotación de $h^{1/6}\log^{1/3}(C_B/h)$ y $\sqrt M\,\log^{1/3}(2+M+\sqrt d)\le C(1+M+\sqrt d)$. En $\xi^*$ usamos la misma cota con $d=0$. Así $d\le C_B(1+\sqrt d+M)$ y se obtiene (4). En particular en ese intervalo $N$ es Lipschitz de constante $C_B\sqrt h(1+M)$, comparando los valores en los máximos de ambas inclinaciones.

Sea $T_0=1/\sqrt h$ y $b=4a/r$. Si $b>T_0$, entonces $r/\sqrt h<4a\le4$ y basta (2). En otro caso para $|\theta|\le T_0$ se tiene
$$
 \begin{split}
  2a\,{\bf1}_{\{Y(\theta)\ge r\}}
      &\le {\bf1}_{\{C_B(1+M)\sqrt h\ge r\}}
                  (N(\theta+b)+N(\theta-b)-2N(\theta)).
 \end{split}
$$
En efecto se usa (4) para el indicador de la derecha, con constante duplicada, y luego $br-2a=2a$ como en §1. Para una función convexa $F$ de constante de Lipschitz $A$ en $[-2T_0,2T_0]$ se tiene
$$
       \int_{-T_0}^{T_0}
          (F(\theta+b)+F(\theta-b)-2F(\theta))\,d\theta
                                                           \le 2A b^2.
$$
Basta cancelar los integrales en la parte común, quedando en cada extremo una diferencia integrada sobre longitud $b$ entre valores separados por $b$.

Promediando primero sobre el intervalo y luego en el paisaje y usando la identidad en ley para el diámetro, obtenemos
$$
    2a\,\Pr\{Y(0)\ge r\}
       \le C_B b^2 h\,\mathbb E
              [(1+M){\bf1}_{\{C_B(1+M)\sqrt h\ge r\}}].
$$
La cola de $M$ da (3).

## 3. Norma uniforme

Para $0<r\le1$, $0<a\le1$, mejoramos [183, (1)] a
$$
             \Pr\{D_z(a)\ge r\}
                  \le C_B\min\{1,a r^{-2}\log^2(2/r)\}.           \tag{5}
$$

En la partición de $[s,t]$ en $2^n$ intervalos iguales de longitud $h_n$ tomemos el máximo $V_n$ de los diámetros de los incrementos en esos intervalos. Por (3) y unión,
$$
     \Pr\{V_n\ge b\}\le C_B a b^{-2}
                 \exp\{-c_B(b/\sqrt{h_n})^{3/2}\}.
$$
Se tiene $D_z(a)\le\sum_{n\ge1}V_n$ por continuidad, aproximando cada tiempo interior por sus vecinos diádicos izquierdos y telescopando la diferencia de dos curvas, nula en $s$.

Sea $n_0$ el primer entero $n\ge1$ para el que $h_n\le r^2$. Para $n=n_0+k$ con $k\ge1$ pedimos $V_n\le c_* r 2^{-k/4}$ con $c_*>0$ tal que la suma de los umbrales sea $\le r/2$. La probabilidad de que falle alguno es a lo sumo
$$
     C_B a r^{-2}\sum_{k\ge1}2^{k/2}
                            \exp(-c_B'2^{3k/8})
                                     \le C_B''a r^{-2}.
$$
Para los niveles $n\le n_0$, en cualquier evento $E$ de probabilidad $p$ se tiene
$$
     \mathbb E[V_n {\bf1}_E]
         \le\int_0^\infty\min\{p,C_B a/b^2\}\,db
                                             \le C_B'\sqrt{a p}.
$$

Aplicándolo al evento $\sum_{n=1}^{n_0}V_n\ge r/2$ resulta $p r/2\le C_B' n_0\sqrt{a p}$. Como $n_0\le C_B\log(2/r)$ se obtiene (5).

La estimación (3) evita perder en (5) un factor que crezca con $1/a$ a $r$ fijo. Ni (1) ni (5) se aplican directamente cuando los extremos de la curva se eligen después de observar el paisaje.
