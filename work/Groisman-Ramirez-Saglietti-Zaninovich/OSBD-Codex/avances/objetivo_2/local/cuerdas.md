# Control hasta duraciones pequeñas frente a la losa

## 1. Módulo en todas las escalas requeridas

Seguimos bajo (CU) en un compacto interior con margen. Sea $Q\ge2$ grande. Llamamos rápido a un costo $\le C_p Q^{-p}$ para cada $p>0$ fijo. En $[0,T]$ denotamos por $X(t)=i(t)-ct$ la coordenada transversal, pudiendo restar la misma constante. Incluimos las dos lecturas en cada marca. Fijamos constantes $d,\alpha,\gamma,\omega>0$ y un tiempo $1\le s\le T$ tales que
$$
      T/s\le Q^d,\qquad s^{1/3}\ge Q^{\gamma+\omega},
                     \qquad T^{1/3}\ge Q^{\alpha+\omega}.
$$
Consideremos todos los caminos entre puntas de coordenadas transversales en $[-Q^\alpha T^{2/3},Q^\alpha T^{2/3}]$ que pierden a lo sumo $Q^\gamma s^{1/3}$ respecto del óptimo **entre sus propias puntas**. Las constantes multiplicativas fijas en el radio o en la pérdida se admiten. Salvo costo rápido, cada uno cumple simultáneamente para $s\le u\le T$
$$
     \sup_{|t-t'|\le u}|X(t)-X(t')|
        \le C\big(Q^\alpha (u/T)^{1/3}+Q^\gamma\big)u^{2/3}.
 \tag{Cuerdas}
$$
Se puede tomar $\alpha>\gamma$. Las constantes pueden depender de todos los exponentes fijos. La estimación conserva la potencia de la duración al bajar a intervalos cortos, hasta el factor $Q^\gamma$.

## 2. Prueba

Dividimos en intervalos diádicos de duración $w$ desde $T$ hasta el último nivel con $w\ge s$. En cada frontera usamos celdas de ancho $w^{2/3}$ en el rango transversal
$$
               |X|\le C_0 (Q^\alpha+Q^\gamma)T^{2/3}
$$
con $C_0$ una constante grande fija. Para una pareja de celdas en los extremos de uno de los intervalos, suponemos que la velocidad entre centros está en una ampliación compacta de las velocidades. Tomamos su pendiente exacta por (CU). En ese centrado, fuera de un costo rápido, todos los pares de las dos celdas tienen acceso y precio al menos $-C Q^\gamma w^{1/3}$ por (PisoCaja) de [techos](../cuantitativo/techos.md), con parámetro proporcional a $Q^{\gamma/2}$. El centrado se suma también a los competidores. Por (ModuloCamino) de [anticoncentración §5](../anticoncentracion.md) con radio fijo en la nueva dirección, todos los caminos entre las celdas que pierden a lo sumo $C Q^\gamma s^{1/3}$ quedan a distancia $\le C' Q^\gamma w^{2/3}$ de sus cuerdas individuales durante todo ese intervalo, salvo costo rápido. En efecto tienen el piso anterior con otra constante y el cambio de cuerda desde los centros es de a lo sumo un ancho. La cantidad de intervalos y parejas de celdas está acotada por un polinomio en $Q$. La constante $C'$ se toma antes de $C_0$, pues es la de una única caja con la dirección en el compacto ampliado.

Todo tramo del camino considerado conserva la tolerancia absoluta de pérdida. Para el intervalo inicial la dirección de las puntas y la de los centros están a distancia $O(Q^\alpha/T^{1/3})$ de $c$ y son admisibles. La cota de distancia a la cuerda en esa primera aplicación incluye todo el camino en el rango de $C_0$ si lo tomamos suficientemente grande. En un intervalo diádico de duración $w$ sea $e_w$ el módulo de la diferencia de la velocidad de las puntas y $c$. En cada hijo la desviación queda acotada por
$$
                  e_{w/2}\le e_w+2 C' Q^\gamma w^{-1/3}.
$$
Así en todos los niveles alcanzados es $\le C(Q^\alpha T^{-1/3}+Q^\gamma w^{-1/3})=O(Q^{-\omega})$. El cambio de las puntas a los centros cuesta $O(w^{-1/3})$. Esto verifica inductivamente la admisibilidad en cada nivel y permite aplicar la distancia a la cuerda hasta el final. Cualquier par de tiempos a distancia $\le u$ pertenece a uno o dos intervalos consecutivos de una duración diádica entre $u$ y $2u$. Sumando las variaciones respectivas se obtiene (Cuerdas).

## 3. Uso al descender por anillos

Tomemos $0<r<1/2$, $Q=1/r$, $s=r^3T$, $T^{1/3}\ge r^{-1-\beta_0}$ con $\beta_0>0$ fijo, y $0<a<\min(1/10,\beta_0/10)$. En las unidades $R=W_T=\tau T^{2/3}$ y $B_T=\sigma T^{1/3}$ de [ensayo](ensayo.md), para las ventanas extremas de radio $r^{-a}R$ se tiene (ModuloPreliminar) de [radios](../saltos/radios.md) por (Cuerdas), tomando $\alpha=\gamma=a$ y $\omega=\beta_0/2$. La precisión permite trabajar con $r$ casi tan chico como $T^{-1/3}$.

Verificamos en este rango el resto de [radios §§2–3](../saltos/radios.md) y [centro](../saltos/centro.md) para aplicar sus cálculos. Usamos $r=\lambda^m$, $\lambda=2^{-J}$, $N=3Jm$, $l_0=\lceil 2a Jm\rceil$, $S_l=2^{-l}T$, $W_l=\tau S_l^{2/3}$. En (SustraerForma) sustituimos el radio de $r^{-4}W_l$ por $r^{-2a}W_l$. El cambio de dirección para los pares de celdas de los tramos de duración comparable a $S_l$ es entonces $O(r^{-2a} S_l^{-1/3})=O(r^{\beta_0-2a})$. La misma prueba da las variables independientes $U_l$ con todos sus momentos uniformes. El fallo de acceso es rápido por $S_N\ge r^{-3\beta_0}$, pues se une sólo sobre un número polinómico de celdas y se usa el acceso simultáneo de (PisoCaja). Las correcciones de tangente y los errores en acceso son los mismos de (SustraerForma).

Para un centro a tiempo interior $s_*$ y fila $i_*$ dentro del rango de [radios §2](../saltos/radios.md) nos bastan caminos con $|i(s_*)-i_*|\le W_N$. Por el módulo, en cada frontera $s_*\pm S_l$ la distancia al centro que se mueve a velocidad $c$ es $\le C r^{-a}W_l$. Los pasos de la cuerda que se comparan en (ContraccionRadios) usan a lo sumo otra constante por ese radio, luego quedan en $r^{-2a}W_l$ para $r$ chico. En los puentes diagonales de [centro §1](../saltos/centro.md) las coordenadas físicas pueden seguir siendo de orden $W_l$ incluso al acercarse al centro. En la primera frontera interior $h=l+3J$ representan a lo sumo $2W_l/W_h=2\lambda^{-2}$ anchos, pero esta cota puede crecer en las fronteras siguientes.

## 4. Trasladar los puentes diagonales

En la construcción de un puente por una posición transversal fija $vW_l$, $|v|\le2$, el cociente $W_l/W_i$ puede superar $r^{-2a}$ para $i$ cerca de $N$. En ese caso no se necesita estimar todos los pares de celdas distantes. Ampliamos la lista de (SustraerForma) en el tramo de cada índice $i$ incluyendo todos los pares de celdas de radio total $r^{-4}W_i$ cuyas posiciones centrales difieren a lo sumo en $4 W_i$ en coordenada transversal. El cambio de dirección usa la **diferencia** de las coordenadas y es ahora $O(S_i^{-1/3})$. La cota de cada momento en una única pareja no depende de su traslación. El máximo normalizado por la potencia de $1+|Y|/W_i+|Y'|/W_i$ se toma por separado en cada índice junto con las parejas anteriores, con el mismo exponente $\xi$ de (SustraerForma). La suma de las potencias sobre celdas sigue siendo finita al tomar el momento suficientemente alto. La independencia entre índices se conserva.

Esto incluye todos los puentes de los pasos diagonales por redondeo porque $W_l/W_i\le r^{-2}$. Así se recuperan la primera cota de [centro §1](../saltos/centro.md) para el candidato y la segunda para esos puentes, con el mismo factor $\lambda^{-2\xi}$. El resto del cálculo de frecuencias en (EscalasCentro) usa sólo esos controles y los momentos de las $U_i$. Por tanto para los parámetros de ese resultado, salvo costo $C_p r^p$ a cada centro, hay al menos $(1-\beta)m$ anillos buenos. Se pueden usar todas las cotas de posición y de precio allí enunciadas. Para el precio de la parte interior, en las unidades de $B_{S_l}$, se obtienen por separado un techo $D\lambda$ sobre el camino y un piso $-D\lambda$ para los puentes diagonales, tomando primero $\xi$ y después $J$ como allí y $D=\lambda^{-\xi_0}$. En efecto $H_h\le\lambda^{-\xi_0/2}$ en la notación de esa nota, $\xi<\xi_0/8$, y se absorben las constantes para $J$ grande.
