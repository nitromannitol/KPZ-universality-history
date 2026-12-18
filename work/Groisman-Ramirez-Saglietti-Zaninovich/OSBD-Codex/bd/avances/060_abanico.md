# 060 · Cola inferior por caminos separados

14 de diciembre de 2026, versión 1. BD clásico lateral en la recta, relojes ordinarios independientes de tasa uno. Usamos 001 v2 §§1–3, 002 v2 §1, 056 v1 §§1–5, 058 v1 §§1–2 y 059 v1 §§1–3. La construcción de muchos corredores entre dos extremos se relaciona con el trabajo de Ganguly y Hegde citado en el apéndice. El argumento que sigue permite anchos $Q$ no comparables a $B^2$, acceso aleatorio y una marca final que puede quedar muy atrás en el tiempo.

## 1. Enunciado y escalas

Tomamos $r,c,\alpha,\theta,B_T,Q_T$ como en 059 y $\beta=1/(1-\theta)$. Con $\epsilon_0>0$ suficientemente pequeño, $|y-x-cT|\le\epsilon_0 Q_T$, sean
$$
     F=H^+_{0,T}(x,y)+r(y-x)-Tv(r)
       \quad\text{o}\quad
     F=W_T(r;y)-Tv(r).
$$
La semilla tiene valor cero en $x$ e inaccesibilidad en todo otro sitio, con piso cero sólo al leer. La recta usa el perfil de entrada $-ri$ y el descuento de su valor en $y$. Para $a\ge1$ y $T$ grande,
$$
          \mathbb P(F<-a B_T)
              \le C\exp\{-d\min(a^{2\beta},aB_T)\}.
 \tag{360}
$$
Para ambas lecturas también se tiene, con $a_0$ grande y $\epsilon_1>0$ fija pequeña,
$$
       \mathbb P(F<-a B_T)\ge d'\exp(-C'a B_T)
                \qquad(a\ge a_0,\ a B_T\le\epsilon_1 T).
 \tag{361}
$$
Las constantes son uniformes dados los parámetros de 056. En Lebesgue casi toda pendiente interior se toma $\alpha=1$, con exponente $2\beta=3$ en la primera rama de (360). No se afirma una cota inferior de probabilidades que iguale esa rama.

Probaremos primero para $a\ge1$ la estimación
$$
 \begin{aligned}
        m&=a^\beta,\qquad E=T^\theta m^{1-\theta}=a T^\theta,\\
  \mathbb P\{H_{0,T}(x,y)+r(y-x)-Tv(r)<-C_1 E\}
           &\le C_2\exp\{-d_2\min(m^2,E)\}
                  \qquad(E\le T/16).
 \end{aligned}
 \tag{362}
$$
El fallo de acceso se incluye en el suceso. La reducción de (360) a (362) se explica al final.

## 2. Geometría determinista

Usamos dos losas terminales de longitud $t_*=T2^{-J}\in[E,2E)$, y entre ellas los intervalos $[t,2t]$ con $t=T2^{-j}$, $j=2,\ldots,J$, y sus reflejados en torno a $T/2$. En los puntos de corte $t$ entre $t_*$ y $T/2$, incluido $T/2$, definimos
$$
 \begin{aligned}
     s_*(t)&=L\min(t/m,(t/E)^2),\\
     n(t)&=\text{menor potencia de dos mayor o igual que }t/s_*(t),\\
     s(t)&=t/n(t),\qquad D(t)=n(t)Q_{s(t)} .
 \end{aligned}
 \tag{363}
$$
Elegimos $L\ge2s_0$ con $s_0$ de 059. Basta trabajar con $m$ mayor que una constante fija grande, en particular $m>2L$. En efecto para $m$ acotado basta ajustar $C_2$. Como $E/m=(T/m)^\theta\ge1$ y $t\ge E$, se cumple $s_*(t)/2\le s(t)\le s_*(t)$ y $s(t)\ge s_0$. Tenemos
$$
    n(t)\ge m/L,\qquad c_2 E\le D(t)\le C_3 t,
             \qquad C_4^{-1}\le D(2t)/D(t)\le C_4
 \tag{364}
$$
donde la última cota se toma para $2t\le T/2$. El piso se sigue de $Q_s\ge c_1\sqrt s$ y $s\le L(t/E)^2$, el techo de (354) y $2\theta<1$. Las escalas de dos cortes sucesivos distan por un factor acotado por ocho y se usa (354) otra vez.

Sea $f_0$ la recta entre los extremos dados. Colocamos $k$ ejes en los cortes $t,T-t$ mediante
$$
       k=\lfloor b_0\min(m,\sqrt E)\rfloor,\qquad
       f_i(l)=f_0(l)+\gamma(i/k)D(t)
                  \quad(l=t,T-t,\ 1\le i\le k).
 \tag{365}
$$
Se interpola linealmente en cada losa, con $f_i(0)=x$ y $f_i(T)=y$. Como $E\ge m$, agrandando el umbral de $m$ podemos suponer $k$ por lo menos la mitad del argumento de la parte entera. Las constantes $\epsilon_0,\gamma,b_0>0$ se elegirán en ese orden.

En una losa intermedia de duración $t$ escribimos $n=n(t),s=s(t)$. Su pendiente en cada eje se aparta de $c$ en a lo sumo
$$
     \epsilon_0 Q_T/T+\gamma (1+C_4) D(t)/t
                 \le(\epsilon_0+\gamma(1+C_4))Q_s/s .
$$
Por tanto con $\epsilon_0,\gamma$ pequeños se cumple la condición de 059 §1. Además en ambas losas terminales la pendiente en cada eje se aparta de $c$ a lo sumo en $\epsilon_0 Q_T/T+\gamma C_3$, por lo que su módulo está uniformemente separado de uno. Los sitios de paso en cada corte son los enteros más próximos a cada eje como en 059.

En cada losa intermedia tomamos franjas de semianchura
$$
                         W=\gamma' D(t)/k .
 \tag{366}
$$
Con $\gamma'$ pequeño según $\gamma,C_3,C_4$ son disjuntas aun en los cortes, pues los ejes distan al menos $\gamma\min(D(t),D(2t))/k$ por interpolación. También $W\le t$. Elegimos finalmente $b_0$ pequeño para que $W\ge C_* Q_s$ por $n/k\ge1/(Lb_0)$. En particular $W\ge c_3 E/k\ge c_4\sqrt E$ en toda losa intermedia.

## 3. Costes y fallos

Para cada eje pedimos el acceso de sus dos tramos terminales sin restricción de anchura. Por (10) aplicado a los extremos redondeados, el fallo de al menos uno de los $2k$ accesos cuesta $\le C k e^{-d E}$. Donde hay acceso, el premio de cada tramo sumado al término lineal y descontado el centro de velocidad es $\ge-C E$, por no negatividad del premio y $t_*<2E$.

En cada una de las dos losas de índice $j$ exigimos para el eje $i$ un premio restringido, corregido y centrado de la misma manera con su desplazamiento redondeado, de al menos
$$
                  -A_j n(t) B_{s(t)},\qquad
                A_j=A_0(1+\min(j,J-j)).
$$
La suma de los costes de todas las losas intermedias es a lo sumo $C E$ por eje. En efecto, (363) y $\theta<1/2$ dan
$$
 \begin{aligned}
     n B_s&= C_0^\theta t s^{\theta-1}\\
           &\le C\{m^{1-\theta} t^\theta+
                                 E(E/t)^{1-2\theta}\}\\
           &\le C E\{2^{-j\theta}+2^{-(J-j)(1-2\theta)}\}.
 \end{aligned}
 \tag{367}
$$
Al multiplicar por $A_j$ se suman dos series geométricas con peso lineal, una desde cada extremo de la lista.

Por (355) la probabilidad de algún fallo intermedio para el eje $i$ es a lo sumo
$$
       C\sum_{j=2}^J e^{-d A_j m/L}
                + C(1+T)^3 e^{-d' E/k}
                    \le C' e^{-d'' k}.
$$
La primera suma tiene a lo sumo dos términos por valor de $A_j$. En el segundo término $E/k\ge c\sqrt E\ge c T^{\theta/2}$ absorbe el polinomio y $E/k\ge c k$. Los sucesos de fallo intermedio de los distintos ejes son independientes por (366). Así, haciendo grande el umbral de $m$, la probabilidad de que todos fallen es $\le e^{-d_3 k^2}$. No se requiere independencia de los accesos terminales respecto de la elección del eje. En el éxito concatenamos, con suma exacta de desplazamientos enteros y pago total $\ge-C_1E$ después de corregir y centrar. Como $k^2\ge c\min(m^2,E)$ y $k e^{-d E}\le C e^{-d E/2}$, queda (362).

## 4. Lecturas y tramo de exponente lineal

En acceso ambas lecturas dominan el precio corregido y centrado de (362). Determinísticamente $F\ge-C_5T$ en ambas por el piso y la opción vertical de la recta. Para $aB_T\le C_5 T$ tomamos en (362) el parámetro $a'=a C_0^\theta/C_1$, aumentando de antemano $C_1$ hasta al menos $16 C_5$. Si $a'<1$ se absorbe la cota trivial en una constante. En otro caso $E'=a B_T/C_1\le T/16$, y $\min((a')^{2\beta},E')$ es comparable a $\min(a^{2\beta},aB_T)$. Esto da (360).

Para (361) tomamos $u=3aB_T/v(r)\le T/2$. La ausencia de marcas de $y$ en los últimos $u$ tiene probabilidad $e^{-u}$ y congela las dos lecturas sin centrar. Por (338), independientemente de esa ausencia, con probabilidad al menos $1/2$ si $a_0$ es grande,
$$
               W_{T-u}(r;y)\le (T-u)v(r)+aB_T.
$$
La recta queda entonces por debajo de $Tv(r)-aB_T$ estrictamente. La semilla en acceso, sumada a $r(y-x)$, también. En inaccesibilidad la lectura corregida es $r(y-x)$ y se usa $Tv(r)-r(y-x)\ge c_5 T$ por el margen interior y (354). Basta elegir $\epsilon_1$ pequeña. La multiplicación de probabilidades prueba (361).
