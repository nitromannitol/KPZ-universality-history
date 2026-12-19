# Inversión en bandas y resolución de una unidad

## 1. El costo después de invertir

Trabajamos con el máximo $M$ de [valor](valor.md) y $B=T^{1/3}$. En la ley de $M$ sobre $\mathbb R$ omitimos la falta de acceso. Tomamos $1<d<2$ y $\alpha>0$ de [doble](doble.md), y eventualmente reducimos $\alpha$. Sean $Q$ suficientemente grande, $Q\le C_0 B$ y $D\le Q^\alpha$. Si $a$ es una función suave con soporte $c_1\le|x|\le c_2$ con $c_1>0$ y $c_2 Q<\pi B$, escribimos
$$
 K_Q(y)=\frac{1}{2\pi}\int_{\mathbb R} e^{iuy} a(u/Q)\,du .
$$
Para cualquier $z\in\mathbb R$ se cumple
$$
                 \left|\mathbb E K_Q((M-z)/B)\right|
                                      \le C Q^{1-d}.
 \tag{Banda}
$$
La esperanza integra sólo los valores reales. Es uniforme en compactos interiores de pendientes, los precios aditivos, $z$ y multiplicadores con soportes como los indicados y derivadas de cada orden uniformemente acotadas. Se puede condicionar en precios y $z$ independientes de los relojes.

Usamos en toda la banda los mismos $M',Y$ de [doble §2](doble.md), con $M'$ de ley $M$. La contribución de $Y$ cuesta $C_p Q^{1-p}$ por (ProductoBanda), con $p>d$. Para la diferencia sólo cuentan $M'\ne Y$. En la franja donde al menos uno dista de $z$ a lo sumo $h_*=B Q^{3\alpha-\nu}$, por (ErrorLocal) y $\|K_Q\|_\infty\le C Q$ se paga $C Q^{1-d}$. Fuera de ella se usa, con $N$ fijo grande, la integración por partes
$$
            |K_Q(y)|\le C_N Q(1+Q|y|)^{-N}.
$$
Aquí $Q h_*/B=Q^{1+3\alpha-\nu}$ es una potencia positiva de $Q$. Basta elegir $N(1+3\alpha-\nu)>d$. También se cubren así los casos con algún valor no real, cuya contribución individual se toma cero.

Es importante haber integrado la diferencia contra el mismo núcleo. Integrar el módulo de las diferencias de funciones características no permitiría localizar el fallo en altura.

## 2. La última banda

Sea $\psi$ suave, real y par, igual a uno en $[-1,1]$ y cero fuera de $[-2,2]$. Escribimos
$$
         \phi_L(y)=\frac1{2\pi}\int_{\mathbb R}e^{iuy}\psi(u/L)\,du
                         =L\phi_1(Ly).
$$
Supongamos que todos los valores finitos posibles de $M$ están en $z+\mathbb Z$, lo cual se cumple si
$$
                  f_i+g_j+\rho(j-i)-Tv(\rho)-z\in\mathbb Z
 \tag{Residuo}
$$
para todos los pares admitidos. Por la fórmula de $Y$ también $Y-z$ es entero cuando $Y$ es real, pues los coeficientes de los máximos suman uno. Para $\pi B/8\le Q<\pi B/4$ usamos el núcleo
$$
            J_Q(y)=\frac1{2\pi}\int_{-\pi B}^{\pi B}
                         e^{iuy}(1-\psi(u/Q))\,du .
$$
En $B y\in\mathbb Z$ las integraciones por partes no dejan términos de borde. El multiplicador vale uno cerca de ambos extremos y las fases allí son iguales. Por tanto $|J_Q(y)|\le C_N Q(1+Q|y|)^{-N}$ en esta red, incluyendo el cero por la longitud de integración. El soporte en frecuencia está en $Q\le|u|\le8Q$. La prueba de §1 con esta cota da (Banda) también para $J_Q$.

Para $L$ grande con $L<\pi B/8$ y $D\le L^\alpha$, elegimos el menor $j\ge1$ tal que $Q=2^j L\ge\pi B/8$. Por inversión en $[-\pi B,\pi B]$ y telescopio,
$$
 B\,\mathbb P\{M=z\}=
    \mathbb E\!\left[\left(\phi_L+\sum_{l=0}^{j-1}
        (\phi_{2^{l+1}L}-\phi_{2^l L})+J_Q\right)((M-z)/B)\right].
$$
La esperanza de la derecha denota la evaluación de la suma de núcleos dentro de la esperanza. Cada diferencia usa $a(x)=\psi(x/2)-\psi(x)$ y cumple el margen de §1. Para $\beta=d-1\in(0,1)$ resulta
$$
     \boxed{\displaystyle
       |B\,\mathbb P\{M=z\}-\mathbb E\phi_L((M-z)/B)|
                               \le C_\beta L^{-\beta}.}
 \tag{Inversion}
$$
Se acepta $L=\pi B/8$ usando directamente $J_L$. Para cualquier múltiplo $b_0=\sigma B$, con $\sigma$ en un compacto de $(0,\infty)$, se puede sustituir $B$ por $b_0$ en (Inversion) y tomar $L\le\pi b_0/8$, reduciendo $\alpha$. Basta multiplicar la fórmula por $\sigma$ y usar el corte $L/\sigma$.

## 3. Densidad de una ley límite

Damos una forma de identificar la densidad que no requiere derivar una fórmula de Fredholm. Sea $X_T=M_T/b_0$ con $b_0=\sigma T^{1/3}$ como en §2, admitiendo que la masa real sea menor que uno. Supongamos que para cada $L$ grande y $T$ suficientemente grande según $L$ se tiene uniformemente en $x$
$$
 \left|\mathbb E(\phi_{2L}-\phi_L)(X_T-x)\right|
                            \le C_\beta L^{-\beta}.
 \tag{Detalle}
$$
Por (Banda) esto vale con precios en ventanas de radio fijo, reales arbitrarios. Si las leyes convergen débilmente a una probabilidad $\mu$, se cumple para $\mu$ a todo $L$ grande. Basta convergencia contra funciones continuas que se anulan en el infinito.

Las densidades suavizadas $p_L(x)=\int\phi_L(y-x)\,\mu(dy)$ convergen a lo largo de $2^j L$ uniformemente en la recta, por suma geométrica de los detalles. Como $\phi_L$ tiene integral uno y es una identidad aproximada, el límite continuo es una densidad $p$ de $\mu$. Es el mismo para cualquier $L$ por unicidad de la versión continua. Se tiene
$$
              \|p-p_L\|_\infty\le C L^{-\beta}.
 \tag{DensidadBanda}
$$
Además $p$ es Hölder de exponente $\beta$. Para verlo, cada detalle a escala $L$ es la convolución de sí mismo con $L\varphi(L\cdot)$, donde $\widehat\varphi$ es lisa de soporte compacto e igual a uno en $[-4,4]$. Su derivada tiene norma uniforme $\le C L^{1-\beta}$ por (Detalle). Para una distancia $h\le1$ se suma la cota por la derivada hasta $L\asymp h^{-1}$ y la de los detalles a partir de allí, partiendo de una escala fija suficientemente grande. El nivel inicial y su derivada están acotados por las normas de los respectivos núcleos. El costo total es $O(h^\beta)$. Todas estas cotas son uniformes si lo son el umbral de $L$ y las constantes en (Detalle).

## 4. De la distribución acumulada a la masa puntual

Sea $\mu$ una referencia con (DensidadBanda), $p$ su densidad continua. Si la función de distribución de la parte real de $X_T$ dista de la de $\mu$ en norma uniforme a lo sumo $e_T$, una integración por partes cuesta
$$
  \left|\mathbb E\phi_L(X_T-x)-p_L(x)\right|
                         \le \|\phi_1'\|_1 L e_T .
$$
Así para valores de red $z$ con (Inversion) en la escala $b_0$ se tiene
$$
         |b_0\,\mathbb P\{M_T=z\}-p(z/b_0)|
                    \le C_\beta(L^{-\beta}+L e_T).
 \tag{TransferirLocal}
$$
Se admiten referencias distintas para cada dato o para cada $T$ si satisfacen las mismas cotas al $L$ empleado. Para un error de potencia en $T$, se elige $L$ igual a una potencia positiva suficientemente pequeña. Para una modificación de la variable en un suceso de probabilidad $r_T$ se suma $b_0 r_T$ al comparar masas. Los precios reales arbitrarios no dan en general una red de paso uno.


## 5. Consecuencias uniformes sin tomar un límite

Para $D$ acotado, en una misma clase de la red se obtiene para todo $0<\beta<1$
$$
   B\,\mathbb P\{M=z\}\le C,\qquad
   B\,|\mathbb P\{M=z\}-\mathbb P\{M=z'\}|
                     \le C_\beta (|z-z'|/B)^\beta .
 \tag{MasaRegular}
$$
En efecto basta partir de $L$ fijo suficientemente grande en §2. Para la diferencia se usa el mismo argumento de derivadas de §3 en los detalles interiores. El último término de §2 se acota en los dos puntos por $C B^{-\beta}$, que basta si son distintos. El caso de $B$ acotado se absorbe en las constantes.

Incluso con precios reales arbitrarios en esas ventanas,
$$
      \sup_{z\in\mathbb R}\mathbb P\{M\in[z,z+h]\}
                     \le C (1+h)/B\qquad(h\ge0).
 \tag{IntervaloLineal}
$$
Redondeamos hacia abajo por separado $f_i-\rho i$ y $g_j+\rho j-Tv(\rho)$, manteniendo el conjunto de sitios admitidos. El máximo resultante en valores finitos es entero, está en la clase de [valor](valor.md) mediante el reajuste de los precios y cambia en menos de dos unidades. Basta (MasaRegular) y sumar sobre los enteros de $[z-2,z+h]$. No se transfirió una inversión puntual a un valor de residuo variable.

