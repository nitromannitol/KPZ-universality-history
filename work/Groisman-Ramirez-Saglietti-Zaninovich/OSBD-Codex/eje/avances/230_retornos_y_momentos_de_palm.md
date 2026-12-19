# Retornos en espacio y en tiempo, hasta el exponente crítico de Palm

**14 de diciembre de 2026.** En ambos cortes se obtienen los órdenes de todos los momentos positivos de las brechas y la constante con error de potencia por encima del exponente crítico. En tiempo la unidad microscópica es una unidad de tiempo físico.

## 1. Enunciados

Usamos la ley de Palm **por punto** de [225] para las pendientes de [219]. Conservamos $\ell,N\to\infty$, $N\le\ell^\nu$ y $H=\ell N$. En espacio tomamos $(p,R,P^\circ)=(p_s,N,P_s^\circ)$ y en tiempo $(p_t,H,P_t^\circ)$. Si $G$ es la distancia bajo esa ley hasta el siguiente punto, existen $c_0,c_1>0$ tales que
$$
 \begin{split}
            c_0 R^{-1/2}&\le p\le c_0^{-1} R^{-1/2},\\
            P^\circ(G>u)&\asymp u^{-1/2}
                                      &&(1\le u\le c_1 R),\\
            P^\circ(G>u)&\le C_b u^{-1/2}(1+u/R)^{-b}
                                      &&(u\ge1,\ b>0).
 \end{split}                                                       \tag{1}
$$
Para cada $a>0$ fijo,
$$
            \mathbb E^\circ G^a\asymp_a
                \begin{cases}
                      1&a<1/2,\\
                      \log R&a=1/2,\\
                      R^{a-1/2}&a>1/2 .
                \end{cases}                                      \tag{2}
$$
Y para cada $a>1/2$ fijo existe $d_a>0$ tal que
$$
             p R^{1-a}\mathbb E^\circ G^a
                   =\mathbb E|V|^{2a-2}+O_{a,\nu}(N^{-d_a})        \tag{3}
$$
con $V$ normal estándar. Las constantes de la nota pueden depender de $\nu$. Ningún enunciado supone que las brechas sucesivas sean independientes.

## 2. Diferencias de probabilidades de presencia

La intensidad tiene el orden indicado por [228, (2)] a $m=1$ y [229, (1)]. Sea
$$
            F(u)=p\mathbb E^\circ \min(G,u)
               =p\int_0^u P^\circ(G>s)\,ds,\qquad u\ge0 .
$$
Para tiempos físicos esta cantidad es $\Pr(\mathcal T^+\le u)$, y en espacio, a $u$ entero, es $\Pr(J^R\le u)$. En efecto la cuenta de [225, §2] al asignar el punto ordinario al inicio de su brecha da longitud $\min(G,u)$ para los orígenes que ven el siguiente punto a distancia $\le u$. En espacio hay exactamente esa cantidad de sitios, incluido el de inicio si $G\le u$. A valores intermedios $F$ interpola linealmente. Para $0<u<1$ en espacio vale $F(u)=pu$. Por [228]–[229],
$$
        F(u)\asymp
                   \min(1,\sqrt{u/R})\quad (u\ge1),\qquad
        F(u)\asymp u/\sqrt R\quad (0\le u\le1).                    \tag{4}
$$
En espacio se usa monotonía cuando $u$ supera la parte entera de $N$.

De $pu P^\circ(G>u)\le F(u)$ se obtiene el mayorante de (1) para $u\le R$. Escogiendo $L$ fijo grande, (4) implica para $1\le u\le R/L$
$$
         (L-1)u p P^\circ(G>u)\ge F(Lu)-F(u)\ge c\sqrt{u/R}.
$$
Esto da el minorante. Para $u\ge R$, bajo $dQ=pG\,dP^\circ$ de [225, (3)], $G/R$ tiene momentos acotados de cada orden por [224, (1)]. Así
$$
           P^\circ(G>u)\le (pu)^{-1} Q(G>u)
                                \le C_b\frac{\sqrt R}{u}(u/R)^{-b}.
$$
Se obtiene (1). Integrando contra $a u^{a-1}$ y usando sólo la cota uno en $(0,1)$ para el mayorante se sigue (2).

## 3. Eliminación del extremo cercano a cero

Para $0<x\le1$, (4) da
$$
             Q(G/R\le x)\le F(Rx)\le C\sqrt x .                  \tag{5}
$$
Lo mismo vale para $V^2$. Para $a\ge1$, (3) ya es [225, (5)]. Sea $1/2<a<1$, y escribamos $r_0=N^{-\alpha}$ con $\alpha$ de [225, (4)]. La diferencia de las medias de $\max(y,r_0)^{a-1}$ para $y=G/R$ bajo $Q$ e $y=V^2$ se acota por $C N^{-\alpha}r_0^{a-1}$ por variación total de la función y la primera línea de [225, (4)]. El error de retirar el corte es en ambas leyes $\le C_a r_0^{a-1/2}$ por (5), sumando sobre $(r_0/2^{j+1},r_0/2^j]$, $j\ge0$. Dado que $\mathbb E_Q(G/R)^{a-1}$ es el lado izquierdo de (3), concluimos con $d_a=\alpha(a-1/2)$ en ese intervalo.

En el borde $a=1/2$ se obtiene una porción explícita del coeficiente logarítmico en [225, (7)]. El intervalo desde la escala uno hasta $R N^{-\alpha}$ no está cubierto por esa equivalencia. En particular no afirmamos aún que la constante delante de $\log R$ en $p\sqrt R\,\mathbb E^\circ\sqrt G$ sea la misma en los dos cortes. Para $R=H$ se debe entender también la contribución de las escalas menores que $\ell$.

La prueba de §2 retoma el tomo II cap. 36 y la de §3 el tomo VIII cap. 187 §3 de la carpeta superior, archivos, versiones y dictámenes de [225, §4]. El paso (5) en tiempo se obtuvo con la cota de reloj de [229], necesaria a causa del factor $\ell$ variable. El mayorante para brechas grandes es de cualquier potencia fija, que es lo demostrado en [224]. No se ha trasladado la cola exponencial con parámetros de un compacto interior.
