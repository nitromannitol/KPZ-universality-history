# Del contacto a la separación mediante tres filas

Esta nota fortalece [ramas §3](../forma/ramas.md). Se trabaja con pendientes $r$ en un compacto de $I_*=(-\infty,r_*)$, en la recta, con velocidades $c=v'(r)$ y constantes locales uniformes. Se usan sólo resultados del tomo III anteriores a su prueba de (CU). Ponemos $a=0$, $b=n$ a tiempo cero, $n\ge1$. La ley ordinaria $\mathbb P$ es la de los relojes que construyen el equilibrio a pendiente $r$, con el desempate mínimo hacia atrás. La separación elegida es el punto $(b_*,s_*)$ donde la trayectoria hacia $b$ pasa de $b_*$ a $b_*+1$ mientras la de $a$ se queda en $b_*$. Es única casi seguramente por (OrigenesLibres). Para contactos usamos [las definiciones originales](../contactos.md), con $j=i+1$ y
$$
       M_n=\int I_{ab}\,d\lambda,\qquad
       d\nu_n=I_{ab}\,d\lambda/M_n,\qquad
       d\lambda=d\mathbb P\,du\,\#(di)\quad(u<0).
$$
Por [contactos §2](../forma/contactos.md), $0<d\le M_n\le C$. Las alturas $h_i(t)$ se leen justo antes del corte al intervenir y se anclan antes del intervalo en cuestión.

## 1. Incremento reciente del sitio marcado

Para $l\ge2$ entero y $m_i=f_i(u-)+f_j(u-)$ se tiene
$$
   \nu_n\{m_i>l\ \text{o}\ h_i(u)-h_i(u-l)>C_0l\}\le C e^{-d l}.
 \tag{CorrienteMarcada}
$$
El primer evento se controla por (ContactoLibre) de [aristas §7](../forma/aristas.md). Para el segundo trabajamos a horizonte finito con $m_i\le l$. Se tiene $I_{ab}\le l^2$ y en $I_{ab}>0$ la arista estricta de aquella prueba tiene déficit $D_i\le l$. Por (PruebaPeso) de [testigos](../forma/testigos.md) y la cota del supremo ponderado de [aristas](../forma/aristas.md), una prueba de relojes de las $L\ge1$ unidades anteriores a $u$, de costo ordinario $p$ para fila e instante fijos, cuesta para ese contacto a lo sumo
$$
          C l^2\exp(C\log^{100}(2+l+L))\sqrt p .
 \tag{RelojesMarca}
$$
En esta fórmula se permite fijar la prueba por el futuro de $u$ si su probabilidad condicional sigue acotada por $p$. Las cotas se mantienen por monotonía al abrir el horizonte.

A duración $l$ todos los caminos hacia $i$ tienen a lo sumo $16l$ cobros salvo una prueba de probabilidad $C e^{-d l}$ por (Cam) y por ello avanzan a lo sumo $16l$ filas. Basta acotar por $C_1l$ las diferencias $|h_{i-m}(u-l)-h_i(u-l)-rm|$, simultáneamente para $1\le m\le16l$. Precisamos cómo convertir esta prueba del perfil en pruebas de relojes.

En [Bernstein §§1–2](../forma/bernstein.md) usamos $a=a_0>0$ fijo pequeño, $s=C_2l$ con $C_2$ suficientemente grande para $16l\le d_2 s w_{a_0}(r)/4$, y $s_k=L_0^k s$, $a_k=2^{-k}a_0$ con $L_0$ el factor de aquella prueba. Entonces $s_k a_k^2 w_{a_k}(r)\ge d_3 2^k l$. Se comparan las dos entradas lineales de cada nivel con las del siguiente para los dos destinos $i-m,i$, al tiempo $u-l$. Por (RectaLibre) los fallos de las pruebas de las rectas tienen costo ordinario $\le C e^{-d_4 2^k l}$ y duración hasta $u$ a lo sumo $l+s_{k+1}$. Se incluye en el primer nivel la cota de ambos premios afines para acotar sus diferencias por $C_1 l$ tras centrar. La cobertura por estos fallos vale salvo nulo. En efecto, si ninguno ocurre y la suma verdadera queda fuera de las dos cotas iniciales, debe fallar la comparación con el equilibrio verdadero a cada nivel final. Para cada fila y tiempo fijos la probabilidad de ese último fallo tiende a cero por §2 de aquella prueba. Tonelli permite retirar el nulo antes de imponer el peso.

Aplicando (RelojesMarca) y sumando en $m,k$ se conserva un costo $C e^{-d_5 l}$, pues $(1+\log l+k)^{100}=o(2^k l)$ uniformemente en $k\ge0$ al crecer $l$. Con la cota de cobros esto da (CorrienteMarcada).

## 2. La intervención

Para un punto marcado de $I_{ab}>0$ que cumple los límites de §1 cambiamos **sólo** los relojes de $i,j,j+1$ en $(u-l,u)$. Dividimos el intervalo en tres partes iguales. Pedimos exactamente la siguiente lista en las tres filas.

1. En el primer tercio, $K l$ marcas de $i$ con $K$ entero mayor que $C_0+4$.
2. En el segundo, una marca de $j$.
3. En el tercero, $d_a$ marcas de $i$, donde $d_a$ es el exceso de la palabra $ij$ sobre $ji$ en el primer destino, calculado **antes** del cambio.

La lista es vacía en las demás combinaciones de esas filas y tercios. Las fechas dentro de cada tercio son las de Poisson condicionadas por esos conteos. Llamamos $\omega'$ a la realización intervenida.

Sea $P_k$ el premio futuro de $k$ a $a$ y $Q_k$ el de $k$ a $b$. Escribamos $F,G$ para los máximos antes del cambio y $H_0=h_i(u)+f_i(u-)$. Por [aristas §7](../forma/aristas.md),
$$
 \begin{gathered}
 F-P_i\le H_0,\qquad G-Q_j\le H_0,\qquad
 d_a=(1+P_j-P_i)^+<d_b\le (1+Q_j-Q_i)^+ .
 \end{gathered}
$$
Aquí $P_i,Q_j$ son finitos y $P_j,Q_i$ pueden valer $-\infty$. Como $d_b>0$, se tiene $H_0>\max(h_i(u),h_j(u))$ por comparación con la palabra que sólo inserta en $j$. Además $d_a\le d_b\le 1+H_0-(1+\max(h_i(u),h_j(u)))\le l$.

La altura $H$ alcanzada en $i$ al fin del primer tercio supera a $h_i(u)+3l$. Por tanto supera a $H_0$, a $h_j(u-l)$ y a todas las alturas de $i-1$ hasta $u$, pues esa fila queda sin alterar y sus alturas no decrecen. Las dos alturas al corte pasan a ser $H+d_a,H+1$. Las filas anteriores a $i$ no cambiaron y las posteriores a $j$ sólo pudieron bajar, porque se mantuvo quieta $j+1$. En el destino $a$ gana $i$, eventualmente empatada con $j$, y el desempate mínimo selecciona $i$. En $b$ gana estrictamente $j$, por la desigualdad entre los dos precios relativos. Las marcas de $i$ del último tercio usan como predecesora su misma fila. En la marca de $j$ ambos caminos parten de $i$, y el de la derecha salta a $j$. Hemos probado
$$
            b_*(\omega')=i,\qquad u-l<s_*(\omega')<u.
 \tag{SepararTres}
$$
Las afirmaciones de orden valen para todas las fechas admisibles fuera de coincidencias, incluso en presencia de marcas en $i-1$.

## 3. Cambio de medida

Considérese un evento $E$ en la muestra marcada, y $A$ en la realización ordinaria. Si sobre $E$ y los límites de §1 la intervención da $A$ casi seguramente, entonces
$$
   \boxed{\quad
     \nu_n(E)\le C e^{-d l}+ C e^{C l}\mathbb P(A).
        \quad}
 \tag{TresFilas}
$$
Se pueden incluir datos auxiliares independientes que se conservan. En efecto, para cada $0\le d_a\le l$ el costo de pedir la lista en una muestra nueva independiente de las tres filas en ese intervalo es al menos
$$
        e^{-3l}\frac{(l/3)^{K l}}{(K l)!}\,\frac l3\,
                          \frac{(l/3)^{d_a}}{d_a!}\ge e^{-C l}.
$$
Por lo tanto, al costo de ese factor inverso y $l^2/M_n$, podemos exigir $A$ y (SepararTres) en la muestra con reemplazo independiente, olvidando después las restricciones iniciales y la lista. Para cada $i,u$ fijos dicha muestra tiene la ley ordinaria, incluida su entrada anterior por causalidad. Por Tonelli, en cada realización de esa ley se integra ahora sobre una sola fila y un intervalo de longitud a lo sumo $l$. Esto da (TresFilas) absorbiendo factores polinómicos. Si además $|u|<t$ se puede conservar en el segundo sumando el factor $\min(1,t/l)$.

La extensión del intervalo intervenido permite pagar $e^{O(l)}$ en vez de exigir vacío a una distancia muy pequeña del punto marcado y luego insertar $O(l)$ letras en ese hueco. El nuevo argumento usa pruebas que sobreviven al reemplazo. La intervención puede disminuir alturas a la derecha y no preserva automáticamente todas las implicaciones de (PalabraLibre).

## 4. Localización

Para $\epsilon>0$ fijo, $n$ grande, $T_n=t_r(\sqrt n)$ y algún $\kappa>0$,
$$
  \nu_n\{|u|\notin[n^{-\epsilon}T_n,n^\epsilon T_n]
                 \text{ o } |i-cu|>n^{1+\epsilon}\}\le C n^{-\kappa}.
 \tag{ZonaPotencia}
$$
Basta tomar $\epsilon$ arbitrariamente pequeño. Se usa [ramas §3](../forma/ramas.md) para las tres cotas ordinarias, que ya son de potencia, tolerando $O(l)$ en la época y la posición transversal por (SepararTres). Tomar $l=\max(2,\lfloor\gamma\log n\rfloor)$ con $\gamma>0$ suficientemente pequeño conserva una potencia en (TresFilas), tanto en el primer sumando como en el segundo.


La misma cuenta da, para todo $L\ge2$ y $T_n$ definido, uniformemente en $n$,
$$
  \nu_n\{|u|\notin[T_n/L,LT_n]\text{ o } |i-cu|>Ln\}
                                             \le C L^{-\kappa}.
 \tag{AjustePotencia}
$$
En efecto la época larga ordinaria cuesta $C L^{-2\theta}$ por (OrigenesLibres). En el desvío espacial se puede usar el radio $C n L^{2\Theta}$ en horizonte $2LT_n$ y tomar momentos de orden arbitrario en el confinamiento, pues $2\Theta<1$. Ponemos $t=T_n/L$, $l=\max(2,\lfloor\gamma\log L\rfloor)$. Para $t\ge l$ se usa la época corta $2t$ con radio $C n L^{-2\theta}$, como en (ZonaPotencia). Si $t<l$, la separación en duración $t+l$ exige una cadena de marcas en las filas $1,\ldots,n$ en ese orden dentro de $(-(t+l),0]$. En efecto el origen común de ambos caminos a esa duración es $\le0$. La probabilidad ordinaria es $\le(t+l)/n$ por la cola de Poisson. El factor $t/l$ de §3 deja a lo sumo $2t/n\le C l^{1-2\theta}L^{-2\theta}$ por (Reloj), pues $n=R_{T_n}\ge d T_n^{2\theta}$. Elegir $\gamma$ suficientemente pequeño da lo afirmado.
