# Sumas espaciales mediante la entrada temporal de un tándem

**Sin (CU), con ley ordinaria $\mu_r$, uniforme en compactos de $r<r_*$.** Sean $S_n=\sum_{i=1}^n\eta_i(0)=h_0(0)-h_n(0)$ y $j=v(r)$, $c=v'(r)$. Entonces para $q\ge1$ fijo
$$
             \boxed{\quad
       \left\|\max_{0\le k\le n}|S_k-rk|\right\|_q
                    \le C_q\sqrt n\,\log^{3/2}(2+n),\quad n\ge1 .\quad}
 \tag{EspacioLibre}
$$
En particular $\operatorname{Var} S_n\le C n\log^3(2+n)$. Los mismos mayorantes sirven en cualquiera de las dos orientaciones sobre una ventana trasladada. Usamos la entrada del equilibrio, cuyo proceso de corriente no se supone de Poisson.

## 1. Un signo por un punto prescrito

Tomemos $t=n/c$. Cuando hay acceso,
$$
        S_n-rn\le h_0(0)-h_0(-t)-jt
                     +t g(c)-H_{-t,0}(0,n) .
$$
En efecto $h_n(0)$ se minora por la altura de partida más el premio, y $tg(c)=jt-rn$. El fallo de acceso tiene probabilidad exponencialmente pequeña por el cono de llegadas, ya que $c$ queda separado de uno. Se paga el término en fallo por $\|S_n-rn\|_{2q}\le C_q n$ de (GradExp) y Hölder. En el éxito usamos [TiempoLibre](momentos_tiempo.md) por estacionariedad y [ControlInicial](puntual.md) con $H^+$, que coincide con $H$ en acceso. Esto prueba la cota de (EspacioLibre) para la parte positiva a $k=n$.

## 2. El otro signo por la primera llegada

Para $D$ entero grande fijo según el compacto, salvo probabilidad $\le C e^{-d n^{1/4}}$, todo camino óptimo desde el equilibrio a la fila $n$ a tiempo cero, leído al tiempo $-Dn$, parte de una fila estrictamente negativa. Se usa [OrigenLog](encaje.md) con $\delta$ fija menor que un cuarto de la velocidad mínima y $D(c-2\delta)>1$ con margen uniforme. Los $n$ acotados se cubren aumentando las constantes. Esto permite usar la comparación del tándem de [límite de colas §2](limite_colas.md) en horizonte finito.

En efecto, un óptimo de esa clase pasa de la fila cero a la uno en una marca a tiempo $-u$, $0\le u<Dn$. El puntaje anterior está acotado por $h_0(-u)$. Para $m=\lfloor u\rfloor+1$, el premio desde esa transición inclusive es a lo sumo $W_m^{(n)}(r)-rn$, donde se usa el máximo afín de duración $m$ hacia $(n,0)$ en los mismos relojes. Basta prolongar por permanencia en cero desde $-m$ hasta la marca y considerar el origen cero. La monotonicidad temporal de $h_0$ da
$$
 rn-S_n\le j+
   \max_{0\le l\le Dn}|h_0(-l)-h_0(0)+jl|
       +\max_{1\le m\le Dn}(W_m^{(n)}(r)-jm)^+ ,
 \tag{EntradaFinita}
$$
con máximos sobre enteros. No hace falta independencia entre los términos. En la excepción se usa la cota cruda como en §1.

Por (ControlInicial) y Chernoff, para $m\le Dn$ y $z\ge0$ se tiene
$$
   \mathbb P\{W_m^{(n)}(r)-jm>z\}
                 \le \exp\{-d\min(z^2/n,z)\}.
$$
Al hacer la unión e integrar, la norma $q$ del segundo máximo es $O_q(\sqrt{n\log(2+n)})$. El primero tiene norma a lo sumo $C_q\sqrt n\log^{3/2}(2+n)$ por (TiempoLibre) y el argumento diádico siguiente. Esto prueba ambos signos en el extremo.

## 3. Máximos

Para un proceso $Z_0=0$ sobre los enteros no negativos con
$$
       \|Z_{i+l}-Z_i\|_p\le C_p\sqrt l\,\log^{3/2}(2+l)
       \qquad (l\ge1)
$$
se toma $p>\max(2,q)$ y $N=2^s$ la primera potencia de dos mayor o igual a la longitud de observación. A nivel $k=0,\ldots,s$ el máximo de módulos de los $2^k$ incrementos entre nodos vecinos a distancia $N2^{-k}$ tiene norma $p$ a lo sumo $C_p\sqrt N\log^{3/2}(2+N)2^{-k(1/2-1/p)}$. Por expansión binaria, el máximo hasta $N$ se paga por la suma de esos máximos. La serie converge. Primero aplicamos esto al proceso temporal de (EntradaFinita), por estacionariedad de los incrementos y (TiempoLibre). Una vez demostrada la cota espacial en el extremo para todo orden fijo se aplica a las sumas espaciales, por traslación. Así se obtiene (EspacioLibre).

## 4. Un uso para las discrepancias

Por el acoplamiento estacionario ordenado de las pendientes $r,r+\delta$ en el compacto, si no hay una discrepancia en los primeros $n$ sitios, las dos sumas coinciden. Así, para todo $q\ge1$ fijo, con $J_\delta$ la posición de la primera discrepancia desde una fila ordinaria,
$$
 \mathbb P\{J_\delta>n\}\le
     \min\left(1,C_q\left(\frac{\log^{3/2}(2+n)}{\delta\sqrt n}\right)^q\right).
 \tag{VacioLibre}
$$
Por ejemplo, en la notación y bajo el muestreo de [I], para todo $p>0$ se tiene
$$
     \|J_\delta\|_p\le C_p\delta^{-2}\log^3(2+1/\delta)
                       \qquad(0<\delta\le1).
$$
Basta separar las longitudes por debajo de $n_0=\lceil\delta^{-2}\log^3(2+1/\delta)\rceil$ y en tramos $(2^k n_0,2^{k+1}n_0]$, donde la probabilidad se acota por $C_q(1+k)^{3q/2}2^{-kq/2}$, y elegir $q>\max(1,2p)$. Aquí no se usa (CU) y se conservan tres logaritmos en la longitud.

