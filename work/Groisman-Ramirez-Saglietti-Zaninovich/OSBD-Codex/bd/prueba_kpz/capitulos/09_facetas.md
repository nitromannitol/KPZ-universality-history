# 09 · Ausencia de facetas interiores

## 1. Una pérdida uniforme respecto de la tangente

Para $q$ interior de precio escribimos
$$
      \Gamma_q(x)=v(q)-qx-g(x),\qquad I_q(b)=\{x\in[-1,1]:\Gamma_q(x)\le b\}.
$$
Son intervalos de velocidades. Para $b$ suficientemente pequeño y $q$ en el compacto, están en un mismo compacto interior. En efecto ningún precio de ese compacto tiene una velocidad de apoyo en la frontera por (4.10), y se aplica continuidad.

**Proposición 17.** Hay $d_0>0$ tal que para $L$ grande
$$
                    |I_q(e^{-L})|\le e^{-d_0\sqrt L}
 \tag{9.1}
$$
uniformemente en esos precios. En particular $g$ es estrictamente cóncava y $v$ tiene derivada continua $c(q)$ para $|q|<r_*$. En compactos de velocidades interiores, para $0<|x|$ pequeño,
$$
        g(c)-R(c)x-g(c+x)
                \ge \exp\{-C\log^2(2/|x|)\}.
 \tag{9.2}
$$
La última consecuencia resulta de (9.1) con $q=R(c)$ y nivel que dé longitud $\le|x|/2$. Una faceta tendría un precio interior en virtud de la proposición 7 y daría longitud positiva en todos los niveles. Excluidas las facetas, hay una única velocidad de apoyo y ésta es $v'(q)$, continua por convexidad. En particular $c(0)=0$ por simetría.

## 2. Elegir el nivel y la fecha

Si (9.1) es falsa hay $L\to\infty$ y $q$ variables en el compacto con $|I_q(e^{-L})|\ge e^{-o(\sqrt L)}$. Pongamos $M=\exp(\sqrt L)$. En los bloques completos de largo $4\sqrt L$ entre $L/2$ y $L$, la caída conjunta del logaritmo de la longitud es $o(\sqrt L)$. Así para algún extremo derecho $l$ de bloque,
$$
     b=e^{-l},\qquad I_q(b)=[d-a,d+a],\quad 2a\ge e^{-o(\sqrt L)},
          \qquad |I_q(bM^4)|=(1+o(1))\,2a .
 \tag{9.3}
$$
Tomemos $e_\sigma=d+\sigma a$, $\kappa=bM^3$, $\sigma=\pm1$. Si $x$ es apoyo de $q+\sigma\kappa$, entonces $\Gamma_q(x)\le2\kappa$ por comparación con un apoyo de $q$. Por (9.3) dista $o(a)$ del intervalo original. Por tanto
$$
      v(q+\sigma\kappa)-v(q)-\sigma\kappa e_\sigma
                 =-\Gamma_q(x)+\sigma\kappa(x-e_\sigma)
                 \le o(\kappa a).
 \tag{9.4}
$$


Usamos (4.1) con $p=q$, a la escala
$$
               t_-=b^{-2} M^{-4},\qquad S=b^{-2} M^{-2}.
$$
Para $1\le t\le S$ vale $F(t)\le C\sqrt{tL}$. Basta integrar (1.11) truncando la probabilidad por uno y usando el coste determinista $C(1+s)$ del defecto a tiempo $s$ en el resto. La diferencia de forma en la banda es $\le bs+C$ por Lipschitz local al redondear, y $b\sqrt S=1/M$. A duraciones acotadas basta la cota cruda.

**Piso a una sola fecha.** Mostremos que
$$
                       F(S)\ge c_1\sqrt{aS}/L .
 \tag{9.5}
$$
Para algún $k$ entre $N=\lceil S^4\rceil$ y $2N-1$ se tiene $m_q((k+1)S)-m_q(kS)-Sv(q)\le1$. Al promediar y telescopar, el techo por (1.10) es $C\sqrt{NS\log(2NS)}/N=o(1)$. En la evolución desde la recta de precio $q$ y para los dos enteros $n_\pm$ más próximos a $(d\pm a/2)S$, consideremos
$$
         Y_n=h_n((k+1)S)-h_0(kS)+qn-Sv(q).
$$
Sus medias son $\le1$. Sus partes negativas tienen medias $\le F(S)+C$ por la oferta desde cero en la última losa. Si no hay acceso, basta esperar desde el propio destino. El coste medio de esa comparación es polinómico por (1.2) y el fallo de acceso tiene probabilidad exponencial, independiente de la entrada de la losa. La diferencia de los dos $Y$ es un incremento espacial compensado a edad $(k+1)S$ y distancia $aS+O(1)$. Esta distancia está en el rango de (7.9) por (9.3) y $\log S\asymp L$. Así $\mathbb E|Y_{n_+}-Y_{n_-}|\ge c\sqrt{aS}/L$. Resulta (9.5) por $\mathbb E|Y_n|\le1+2\mathbb E Y_n^-$.


Escojamos $1\le t\le S$ y $n$ en la banda para los cuales $\mathbb E D(t,n)/t^{1/4}$ esté al menos a la mitad del supremo hasta $S$. Por (9.5) el cociente es $\ge c\sqrt a S^{1/4}/L$. Hasta $t_-$ el techo es $C\sqrt L\, t_-^{1/4}$, despreciable porque $t_-/S=M^{-2}$ y $a\ge M^{-o(1)}$. Así $t\ge t_-$ y se cumple (4.2) con $\gamma=1/4$, absorbiendo los costes acotados por el crecimiento del cociente elegido. Si $Q=F(t)$ tenemos
$$
        Q\ge c\sqrt{at}/L,\qquad
        bt=o(Q),\quad \sqrt{t L}=o(\kappa at),\quad at\to\infty ,
 \tag{9.6}
$$
ya que $b\sqrt t\le1/M$ y $\kappa\sqrt t\ge M$.

## 3. Los mismos precios para la reserva y el seguimiento

Tomamos los techos para prefijos y sufijos de §4.4 a los tres precios $q,q\pm\kappa$, con coste $A=C\sqrt{tL}$. Se piden en todas las losas deterministas que intervienen en cada aplicación, en posiciones dentro de $[-100t^5,100t^5]$. El fallo conjunto se puede tomar $O(t^{-4})$ por la unión en las mallas temporales y en los destinos. Para los seguimientos se usarán $O(t^3)$ losas, y para la reserva una cantidad fija, por lo que basta $\log t\asymp L$.

Con $e=e_\sigma$, $s\in[t/10,t]$ y $N=\lceil t^3\rceil$, por (1.11) hasta el sitio más próximo a $eNs$ se logra premio corregido $Z\ge-bNs-C\sqrt{Ns\log(Ns)}-C=-o(NQ)$ salvo fallo $o(1)$. Por el cono todas las posiciones quedan dentro del recinto. Se aplica (4.7) con $\alpha$ igual a la parte positiva del lado izquierdo de (9.4) dividida por $\kappa$, de modo que $\alpha=o(a)$. Sumando como en §4.4,
$$
          \sum_kD_k\le4N A/\kappa+2N\alpha s-2 Z/\kappa+1=o(Nat)
$$
por (9.6), $b/(\kappa a)\to0$ y $\sqrt{Ns\log(Ns)}/N=O(A/\sqrt N)$. Es (4.3).


Para la reserva de la proposición 6 con $K\ge2$ fijo usamos $s=t/K$. Los desplazamientos redondeados satisfacen $|x_{i+1}-x_i-ds|\le as/2+2$, luego sus velocidades están en $I_q(b)$ para $t$ grande. Con fallo $O(t^{-4})$ hay acceso y las óptimas tienen premio corregido $\ge-bs-A$ por (1.11). Usando en cada corte $q+\sigma\kappa$ en el prefijo con signo del desvío y $q$ en el resto, para el máximo desvío $D_*$ respecto del eje de velocidad $d$ trazado desde la partida obtenemos
$$
              -bs-A\le Z\le2A-\kappa D_*+\kappa(a+o(a))s .
$$
Así $D_*\le2as$ por (9.6) con $K$ fijo. El fallo cuesta $o(1)$ en esperanza por el techo $C(1+s)$ del defecto con piso. La reserva cumple la última condición de la proposición 6 y la contradicción prueba (9.1).

## 4. Primera consecuencia para el plano

Por lo probado, todo apoyo a precio $q\pm h$ está en $I_q(2h)$. En (8.2) tomamos $c=c(q)$ y $h=T^{-1/2}\exp(\delta\sqrt{\log T})$, $0<\delta<d_0/8$. Se obtiene $D\le h|I_q(2h)|\le h\exp(-3\delta\sqrt{\log T})$. Con (8.10) y (8.3) a orden dos resulta
$$
      \sup_q\|W_T(q;0)-Tv(q)\|_2\le C\sqrt T\exp(-\tfrac\delta2\sqrt{\log T}).
 \tag{9.7}
$$
El supremo es sobre el compacto. Para la condición plana se gana más que cualquier potencia de un logaritmo en la cota lineal de la varianza. Obtener una potencia de tiempo requerirá un nuevo control de las diferencias espaciales.

