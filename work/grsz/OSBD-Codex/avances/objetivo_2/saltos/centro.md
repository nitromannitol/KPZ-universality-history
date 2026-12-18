# El precio del centro en la mayoría de los anillos

## 1. Dos controles sin condicionar en la región interior

Usamos $J,m,N,l_0,S_l,W_l,B_l,U_l,\nu$ de [radios](radios.md) y el mismo centro fijo. Sea $\mu$ fija con $\max(\nu,2^{-1/4})<\mu<1$ y sea
$$
       H_l=r^{-2a}(\mu^{l-l_0}+\mu^{N-l})
                     +\sum_{i=l_0}^N \mu^{|i-l|}U_i^2 .
$$
Se usan los éxitos de (ModuloPreliminar) y (SustraerForma). Un camino considerado en este capítulo es un óptimo entre sus propias puntas con las restricciones de [radios §§1 y 3](radios.md), incluida la proximidad al centro $|Y(s_*)|\le C_0 r^{-a} W_N$. Para ambos signos se tiene
$$
                      1+|Y_l|/W_l\le C\sqrt{H_l},
$$
por (ContraccionRadios) y Cauchy–Schwarz con los pesos geométricos.

En un anillo de índice $l$ usamos las dos franjas entre distancias $S_l$ y $S_h$ al tiempo $s_*$, con $h=l+3J\le N$, de modo que $S_h=\lambda^3 S_l$. En su intervalo interior $[s_*-S_h,s_*+S_h]$ se cumplen los siguientes hechos.

* El premio efectivo centrado del camino considerado es a lo sumo $C B_h H_h$.
* Para todo $|v|\le2$, entre las filas redondeadas de coordenada $Y=v W_l$ en ambas fronteras interiores, el premio óptimo centrado es al menos $-C\lambda^{-2\xi} B_h H_h$, incluyendo acceso.

Para la primera afirmación se descompone el intervalo en los dos tramos de cada índice $i$ entre $h$ y $N-1$, y el tramo central $N$. Cada premio se acota por (SustraerForma) omitiendo $\Psi\le0$. Como $H_{i+1}\le H_i/\mu$, el costo de los incrementos es a lo sumo $C B_i H_i$ por $U_i\le\sqrt{H_i}$ y $\xi<1$. Lo mismo vale para $N$ usando las posiciones de ambos lados. Se suma con $H_i\le\mu^{-(i-h)}H_h$ y $B_i/B_h=2^{-(i-h)/3}$.

Para la segunda se construye el camino por los mismos cortes con coordenada $Y=v W_l$ redondeada en cada uno. Así en cada tramo el desplazamiento transversal es a lo sumo una fila. La parte de forma cuesta $C/S_i$ y el déficit restante se acota por
$$
           C B_i U_i (W_l/W_i)^\xi
                  = C\lambda^{-2\xi} B_h U_i 2^{-(i-h)(1-2\xi)/3}.
$$
Se admite el radio de (SustraerForma), pues $W_l/W_i\le r^{-2}$. Se usa $U_i\le H_i$ y se suma por $(1-2\xi)/3>1/4$. Las concatenaciones dan la afirmación simultánea. Ninguno de estos razonamientos condiciona los relojes de los tramos cerca del centro en que el camino sea óptimo.

## 2. Selección de las escalas

Fijemos $\zeta>0$, $0<\beta<1/2$ y $p>0$. Tomamos $0<\xi<\min(\zeta/8,1/10)$, y usamos $D=\lambda^{-\zeta}$ en el ensayo de [anillo](anillo.md). Consideremos
$$
         l=3J k,\qquad h=3J(k+1),\qquad
                          0\le k<m,\quad l\ge l_0.
$$
Se elige $a>0$ suficientemente pequeño, $J$ suficientemente grande y luego $m$ grande. Entonces con fallo $\le C_p r^p$, al menos $(1-\beta)m$ de los $m$ índices $k$ están en el rango y satisfacen
$$
                          H_l,H_h\le \lambda^{-\zeta/2}.
 \tag{EscalasCentro}
$$
En ellos las dos posiciones exteriores e interiores de todo camino considerado están en radios $D W_l$ y $D W_h$, respectivamente, para $J$ grande. Además el premio efectivo en el intervalo interior excede al óptimo de cualquiera de las conexiones diagonales del §1 en a lo sumo $D\lambda B_l$, en el sentido de la desigualdad superior
$$
                 \mathcal H_{\rm camino}
                    \le \mathcal H_{\rm diagonal}+D\lambda B_l .
 \tag{PrecioCentro}
$$
Estas conclusiones usan $B_h=\lambda B_l$ y $2\xi+\zeta/2<\zeta$.

Probamos (EscalasCentro). La parte determinista de $H_l$ y $H_h$ es $\le1$ si los dos índices distan al menos $C_\mu(1+a Jm)$ de los dos bordes, tomando $C_\mu$ grande. Al excluir esos bordes y los índices anteriores al rango se pierden a lo sumo $C'_\mu a m+C'_\mu$ anillos, que hacemos $\le\beta m/2$.

Sea $M_J=c_\mu\lambda^{-\zeta/2}$ con $c_\mu>0$ pequeño. Si para algún índice $d$ de la lista $3J k$ todos los $U_i^2$ son $\le M_J \mu^{-|d-i|/2}$, la parte aleatoria de $H_d$ es $\le\lambda^{-\zeta/2}/2$ por suma geométrica. Cada índice $i$ puede obstruir a lo sumo
$$
      Y_i=\mathbf 1_{\{U_i^2>M_J\}}
                \left(1+\frac{C_\mu}{J}\log(U_i^2/M_J)\right)
$$
puntos de la lista, pues la distancia entre dos puntos es $3J$. Cada uno de esos puntos afecta a lo sumo dos anillos.

Para $b>0$ fijo, usando los momentos uniformes de todos los órdenes, se tiene
$$
              \mathbb E e^{bJ Y_i}\le 1+e^{-J}
$$
para $J$ grande según $b,\zeta,\xi$. En efecto el exceso se acota por $e^{bJ}\mathbb E[\mathbf1_{\{U_i^2>M_J\}}(U_i^2/M_J)^{b C_\mu}]$, que permite tomar una potencia arbitraria de $M_J^{-1}$ aumentando el orden de momento. Por independencia, la probabilidad de que $\sum Y_i>\beta m/4$ es a lo sumo
$$
                \exp\{-bJ\beta m/4+(3Jm+1)e^{-J}\}\le r^p
$$
para $b$ suficientemente grande y después $J$ grande. Se agregan los fallos de [radios](radios.md). El uso de la **lista espaciada** en este cálculo mantiene fijo el orden de momento necesario al crecer $J$.

