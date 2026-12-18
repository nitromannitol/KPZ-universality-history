# Simetría de la separación y densidad de la posición

## 1. La transformación de Pitman

Se tiene $\mathbb Q_{l,z}=\mathbb Q_{-l,z}$ en la notación de [ley entera](analitica.md). Damos la verificación para precisar la ley usada a cada lado. Es la transformación $2M-W$ de Pitman y la ley condicional de su máximo, véase también [Pitman, *Combinatorial Stochastic Processes*, §0.2](https://www.stat.berkeley.edu/~aldous/206-Exch/Papers/pitman_CSP.pdf).

Sea $W$ estándar de un lado, $M_t=\max_{0\le s\le t}W_s$ y $R_t=2M_t-W_t$. A deriva nula, dado todo $R$ hasta tiempo $t>0$, $M_t$ es uniforme en $[0,R_t]$ y $R$ es un Bessel de dimensión tres. Para verlo, escribimos $p_s$ para la densidad normal centrada de varianza $s$. Desde cero, la densidad de $(R_t,M_t)$ en $(r,m)$ para $0<m<r$ es $2r p_t(r)/t$ por reflexión. Partamos de $R_t=r$, con el máximo anterior uniforme en $[0,r]$ y los incrementos futuros libres. Tras duración $s$, la densidad en $(r',m')$ con $0<m'<r'$ es
$$
                         \frac{p_s(r'-r)-p_s(r'+r)}{r}.
$$
En efecto multiplicando por $r$, la parte sin máximo nuevo vale
$$
           \mathbf1_{\{m'<r\}}
                     [p_s(r'-r)-p_s(r'+r-2m')]
$$
por reflexión sin alcanzar el techo anterior $m=m'$. La parte con máximo nuevo vale
$$
      \int_0^{r\wedge m'}\frac{2(r+r'-2m)}s p_s(r+r'-2m)\,dm
               =p_s(r+r'-2(r\wedge m'))-p_s(r+r').
$$
Se aplicó la densidad del máximo y el extremo de los incrementos brownianos desde $2m-r$, con máximo final $m'$ y extremo $2m'-r'$. No hay masa en las fronteras al promediar el máximo anterior uniforme. La suma da la fórmula. Por inducción en listas finitas y después por continuidad en una lista densa se obtiene la ley uniforme condicional. La transición marginal para $r'$ es la anterior multiplicada por $r'$, la del radio de un browniano tridimensional, como se ve integrando la densidad gaussiana en coordenadas esféricas. La densidad desde cero es igualmente la radial.

Al poner deriva $l$ en $W$, la densidad de la trayectoria de $R$ hasta $t$ respecto de su ley inicial es por tanto
$$
    \mathbb E[e^{l(2M_t-R_t)-l^2t/2}\mid R|_{[0,t]}]
                 = e^{-l^2t/2}\frac{\sinh(lR_t)}{lR_t}
$$
con valor continuo en cero. Es par en $l$. Cada semieje de la entrada $U_l$ es la suma de un browniano independiente y este proceso de ley inclinada. Agotando en $t$ se prueba la simetría de la entrada y de la interfaz para parámetros reales, y por (LeyEntera) se extiende a parámetros complejos.

En particular para $0\le l\le A$, en toda la trayectoria de $[0,1]$,
$$
                \|\mathbb Q_{l,0}-\mathbb Q_{0,0}\|_{\rm TV}
                        \le C_A l^2 .
 \tag{ParInterfaz}
$$
Por estacionariedad de [transporte de niveles](transportar.md) y escala de [empate](empate.md), la ley de los incrementos $(D_{u,h}\mathcal I_l)(s)$ de [tangente](tangente.md) difiere de la ley tangente en variación total a lo sumo en $C_A l^2 h^{2/3}$ si $l h^{1/3}\le A$. El parámetro real $u\ge0$ es determinista.

## 2. Una densidad estrictamente positiva

Sea $F(l,x)=\mathbb P\{\mathcal I_l(1)\le x\}$, $l\ge0$. Se extiende a una función entera conjunta en dos parámetros porque por (InclinacionInterfaz) vale
$$
              F(l,x)=\mathbb Q_{l,x}\{g:g(1)\le0\}.
$$
Para $l$ real en $[0,A]$, $x$ real y $i,j\ge0$, $i+j\ge1$, se cumple
$$
  |\partial_l^i\partial_x^j F(l,x)|\le C_{A,i,j} e^{-d_A |x|^3},
      \qquad
  p_l(x):=\partial_x F(l,x)\ge c_A e^{-C_A|x|^3}.
 \tag{DensidadInterfaz}
$$
Para la primera cota aplicamos Cauchy en discos de radio uno, con centros $l,x$. Si $x$ es grande positivo consideramos $1-F$, y si es grande negativo $F$. Para el recorte a $R=\lceil C_2(1+A+|x|)\rceil$, la variación de la medida compleja en el evento respectivo es a lo sumo $e^{5R}$ veces la probabilidad del evento con ambas partes reales por el valor absoluto de $L_R$. La probabilidad es $\le C_A e^{-d_A |x|^3}$ por (CapasInterfaz), (InclinacionInterfaz), (RecorteInterfaz) y simetría en $l$. La masa total del recorte complejo es uno. (CapasInterfaz) de nuevo y Cauchy concluyen. Para $x$ acotado se usa (LeyEntera).

Por simetría espacial y continuidad de la distribución, toda la masa de $[0,\infty)$ es $1/2$. Así hay $x_0$ en un compacto fijo con $p_l(x_0)\ge c_A$ por la cola y, usando la cota de $p_l'$, se tiene $\mathbb Q_{l,x_0}\{g(1)\in[0,h]\}\ge c'_A h$ para $0<h\le h_A$. Aplicamos (LeyEntera) con exponente tres a la densidad de $\mathbb Q_{l,x_0}$ respecto de $\mathbb Q_{l,x}$. Por Hölder
$$
      F(l,x+h)-F(l,x)
        = \mathbb Q_{l,x}\{g(1)\in[0,h]\}
                   \ge c_A h^{3/2} e^{-C_A |x|^3}.
$$
Al dividir por $h$ la diferencia entre esa media y $p_l(x)$ es $\le C'_A h$. Tomamos $h=c e^{-C(1+|x|^3)}$ con $C$ suficientemente grande y $c$ chico según las constantes anteriores para que el error sea a lo sumo la mitad del minorante de la media. Así se obtiene la segunda cota de (DensidadInterfaz).

En particular en (SegundaClase) a $t=1$ la distancia de Kolmogórov es $\le C_A S^{-\beta}$ por la cota superior de densidad. Con $0<b\le1$,
$$
    \frac1b\mathbb P\{ Z_T(1)\in[x-b/2,x+b/2]\}
       =p_l(x)+O_A(b^2+S^{-\beta}/b)
$$
uniformemente en $x$ incluso admitiendo los dos extremos. Se empleó la cota de la segunda derivada de $p_l$. Se obtiene un equivalente relativo en $|x|\le\epsilon(\log S)^{1/3}$ para $b=S^{-\beta/3}$ y $\epsilon$ suficientemente chico fijo. No se pasa en este argumento al ancho de una fila.
