# Reducción a las interacciones de dos filas vecinas sin otras visitas

**13 de diciembre de 2026.** Combinamos [140] con [141]. Al añadir una fila, desarrollamos primero la diferencia con la última de las anteriores. Así el término de dos vecinas se evalúa en la caja libre de todas las demás exigencias.

## 1. Identidad local y estimación bilateral

Sea $Q=[a,b]$ un intervalo de $h\le\ell$ filas enteras en la ley de [141, §1], con la misma convención de cero en inviabilidad. Para $a\le i<b$ pongamos
$$
                Z_i=c_i+c_{i+1}-D_{\{i,i+1\}}.
$$
Usamos $D_\varnothing=0$. Para todo $\epsilon>0$ se tiene
$$
       \mathbb E\left|D_Q-\sum_{i\in Q} c_i+
                                  \sum_{i=a}^{b-1} Z_i\right|
                        \le C_\epsilon h^2\ell^{-5/2+\epsilon}.    \tag{1}
$$
En efecto, al añadir $j$ a $[a,j-1]$ se acumula $c_j-\delta([a,j-1],\{j\}\mid\varnothing)$. En [117, (2)] enumeramos la primera lista en orden decreciente. Resulta exactamente
$$
      D_Q-\sum_{i\in Q} c_i
        =-\sum_{j=a+1}^{b}\left(Z_{j-1}+
              \sum_{i=a}^{j-2}\delta(i,j\mid[i+1,j-1])\right).    \tag{2}
$$
Se aplica [141, (1)] con esas exigencias previas deterministas, también en el interior entre $i,j$, y se suma en valor absoluto. Se ha evitado tanto maximizar sobre conjuntos aleatorios como cambiar la convención de inviabilidad. En particular (1) controla en primera media los dos signos del residuo de (2).

## 2. La forma y la contribución de las vecinas

En [140] fijamos $\rho=1/20$, de modo que $\delta=1/100$, $\alpha=53/100$ y $\tau=54/100$. En la caja determinista de altura $M=\lceil\ell^{1+\tau}\rceil$ y duración $M\lambda$, sea $U$ cualquier intervalo determinista de $R=2^{\lfloor(1+\alpha)\log_2\ell\rfloor}$ filas con márgenes $\ge M/5$. Escribamos
$$
  J_M(U)=\frac1R\sum_{i,\ i+1\in U}\mathbb E Z_i,\qquad
        D=\sqrt\lambda,\qquad p(\lambda)=(1+D)^{-2}.
$$
Entonces, uniformemente para $\lambda/\ell$ en un compacto de $(0,\infty)$,
$$
   \boxed{\quad
       v(\lambda)=\kappa_D p(\lambda)-J_M(U)
                         +O_\epsilon(\ell^{-2-1/100+\epsilon}).
         \quad}                                                   \tag{3}
$$
La caja de medida de $Z_i$ en $J_M(U)$ es la de $M$ filas, sin imponer otros requisitos.

En efecto el error de (1) en las hojas de [140], tras sumar y dividir por $R$, es $\le C_\epsilon H_0\ell^{-5/2+\epsilon}$. Para completar las parejas partidas entre hojas se aplica [127, (1)] **en el intervalo de las dos filas**, con costo $\le C_\epsilon H_0^{-1}\ell^{-2+\epsilon}$ al normalizar por $R$. Ambos errores son menores que el de [140, (1)] porque $H_0\asymp\ell^{1/20}$. La aplicación directa de esa fórmula da (3).

Por [141, (2)] se puede descartar en cada sumando de $J_M(U)$ el evento de llegadas distintas separadas por al menos $\ell^{1/50}$, con el mismo orden de error total que en (3). En el caso de ahorro negativo la omisión de cada fila la proporciona un óptimo que debe visitar la otra.
