# Cambiar de medida en el corte

La escasez de caminos deberá seguir siendo útil cuando se busca una arista en casi empate. El sesgo de esta búsqueda puede afectar la propia entrada de equilibrio. Aislamos la pérdida en probabilidad que se permite al consultar el pasado.

## Un marco para el déficit

Para $u$ en un intervalo acotado y $i\in\mathbb Z$ sean $J_i$ un evento y, en él, $b_{i,k}$ una lista con soporte viable finito y $b_{i,i}\ge0$, ambos determinados por los relojes posteriores a $u$. Las coordenadas fuera del soporte valen $-\infty$. Ponemos
$$
 \mu(X)=\int \mathbb E\sum_i\mathbf1_{J_i} X_i(u)\,du,\qquad
 D_i=\max_k(h_k(u)+b_{i,k})-h_i(u)\ge0 .
$$
La notación $\mu$ sin subíndice en este cálculo es para una medida de masa finita por hipótesis, distinta de la marginal ordinaria $\mu_r$ del perfil. Se dejan implícitos los índices de los eventos consultados. Para $B\ge2$ entero fijo sean
$$
              w(z)=\exp[(\log(2+z))^B],\qquad
              A=\sup_{z\ge0}\mu(D_i\le z)/w(z).
$$
Las constantes no dependerán de la longitud del intervalo, los eventos ni las listas.

**Consulta de relojes.** Para una duración $L\ge1$, si $E$ tiene probabilidad $\le\delta$ en $J_i$ condicionalmente a los relojes posteriores a $u$ y la historia hasta $u-L$, entonces
$$
          \mu(D_i\le z,E)\le C\sqrt\delta\, w(z)\exp[C(\log(2+L))^B]\, A.
 \tag{Consulta}
$$
Se permiten auxiliares independientes. Para cualquier fila $k$ elegida por los relojes posteriores a $u$, y cualquier antigüedad prefijada $\ell\ge0$,
$$
   \mu(D_i\le z,\ |\eta_k(u-\ell)|>x)
       \le C e^{-d x}w(z)\exp[C(\log(2+\ell))^B]\,A.
 \tag{Sitio}
$$
Estas cotas requieren uniformidad en $i,u$ de las estimaciones condicionales. Todas las elecciones han de ser conjuntamente medibles.


## Llevar el perfil al comienzo de la consulta

Escribamos
$$
  \Phi(x)=\exp[(\log(2+x))^{2B}],\qquad
  A_*=\sup_{z\ge0,k}\frac{\mu(\mathbf1_{\{D_i\le z\}}\Phi(|\eta_k(u)|))}{w(z)}
$$
con las selecciones de fila admitidas. Se cumple $A\le A_*<\infty$ por (Gradiente), la independencia de la entrada respecto del futuro y la finitud de $\mu$. Para $a,y\ge0$,
$$
           w(z+a(1+y))\le C w(z)
              \exp[C(\log(2+a))^B+C(\log(2+y))^B] .
$$
Si $z\ge [a(1+y)]^2$, basta el teorema del valor medio en $\log w$, cuyo incremento en longitud $\sqrt z$ está acotado. En el resto se acota el logaritmo directamente.

Sea $P$ el máximo de cobros hacia la fila $i$ en la losa de duración $L$. Tomamos clases $P\le a_0=\lceil16L\rceil$ y $a/2<P\le a$ con $a=2^m a_0$, $m\ge1$. Para una clase con extremo $a$, sea $Y=\max_{0\le l<a}|\eta_{i-l}(u-L)|$. La altura de $i$ creció a lo sumo $a(1+Y)$ por la cota de los avances, y el máximo con los precios fijos no decreció. Por tanto $D_i\le z$ requiere
$$
         \max_k(h_k(u-L)+b_{i,k})-h_i(u-L)\le z+a(1+Y).
$$
Esta última condición está en la información condicionada de (Consulta). Con esa información la probabilidad de $E$ en la clase, es decir de su intersección con la clase, es $\le\delta$ para la primera y $\le C\sqrt\delta e^{-da}$ para las restantes por (Palabras) y la media geométrica de las cotas.

Con el mismo futuro después de $u$ la integral de la condición necesaria se evalúa con la ley del perfil de $u$, por estacionariedad e independencia. Si $Y\le1$ se paga $A w(z+2a)$. Para $2^{l-1}<Y\le2^l$ con $l\ge1$ se paga a lo sumo
$$
                      a A_*\, w(z+a(1+2^l))/\Phi(2^{l-1})
$$
por la unión en las $a$ filas. La desigualdad sobre $w$ permite sumar, obteniendo para la clase entera $C A_*w(z)\exp[C(\log(2+a))^B]$. Multiplicando por la probabilidad condicional ya acotada y sumando en $a$ se obtiene (Consulta) con $A_*$.


Aplicamos esta versión a (Testigo) a la época $u-\ell$, aumentando la duración $R$ en $\ell$. Para $x$ grande las probabilidades a priori son $\le C\exp[-d x(R/x)^{2/9}]$ a partir de $R$ comparable con $x$, con un número acotado de pruebas por escala diádica. El condicionamiento es legítimo pues las pruebas son de relojes, con fila fijada por el futuro. La suma de las raíces con costo de duración está acotada por
$$
             C\exp[C(\log(2+\ell))^B-d'x].
$$
En efecto la pérdida restante a $R\asymp 2^l x$ es $\exp[O((1+\log x+l)^B)]$ frente al exponente negativo de orden $x\,2^{2l/9}$. Obtenemos (Sitio) con $A_*$. En $\ell=0$ integramos esta última desigualdad contra $\Phi'(x)$ desde $x_0$ tan grande que el factor de $A_*$ tras dividir por $w(z)$ sea $\le1/2$. Hasta $x_0$ basta el costo $\Phi(x_0)A$. Tomar el supremo da $A_*\le2\Phi(x_0) A$, como se requería.

## Consulta de un intervalo mediante dos encajes

Sea $s$ grande, $1\le n\le C_1s$ y $Y=h_k(u-\ell)-h_{k+n}(u-\ell)$ con la misma regla de elección de la fila. Para cualquier $b_0>0$ existe un exponente $C_2$ tal que
$$
 \begin{aligned}
  &\mu\big(D_i\le z,\ |Y-rn|>\sqrt n\,(\log s)^{C_2}\big)\\
  &\hspace{10mm}\le C A w(z)\exp[C(\log(2+\ell))^B-(\log s)^{b_0}].
 \end{aligned}
 \tag{Intervalo}
$$
El exponente puede depender de $B,b_0,C_1$ y del compacto. Evitamos aplicar directamente (Orden) bajo la medida con déficit.

Tomemos $\delta=s^{-4}$ y $T=P=\exp[C_0\log^2(C_0/\delta)]$ con la constante de (Encaje) en una ampliación fija. En particular $n\le\delta T/10$. Con $z_\pm=R(c\pm\delta)$ y $r_\pm=R(c\pm2\delta)$, usando $R$ para la aplicación inversa de $v'$, por (Separación)
$$
                    |r_\pm-r|\le C\delta^{1/3}.
$$
En efecto las separaciones de precios son menores que uno a $s$ grande por continuidad local uniforme y entonces se aplica la cota cúbica. Así $n|r_\pm-r|=O(1)$.


Primero, en los mismos relojes del equilibrio, (Encaje) para el intervalo examinado da
$$
             Y_T^{z_-}(n)\le Y\le Y_T^{z_+}(n)
$$
tras trasladar los extremos. El fallo está cubierto por los ensayos de (Local), que admiten (Consulta) con duración $T_{m+1}+\ell$ y probabilidad $\le C e^{-d T_m^{5/12}}$. La inclusión salvo nulo sigue siendo tal por condicionamiento en el futuro y Tonelli.

Segundo, para controlar sólo la probabilidad ordinaria de las diferencias de rectas de la desigualdad anterior, aplicamos (Encaje) centrado en $c+2\delta$ y en $c-2\delta$, con los mismos $\delta,T$. El lado inferior del primero y el superior del segundo dan
$$
          Y_T^{z_+}(n)\le S_n^{r_+},\qquad S_n^{r_-}\le Y_T^{z_-}(n)
$$
en la realización común de los tres equilibrios, con el mismo tipo de probabilidad de fallo. Por (Lista) a esas dos pendientes y la cota de centros, la probabilidad ordinaria de que las diferencias de rectas excedan el umbral de (Intervalo) en las direcciones peligrosas es $\le C\exp[-(\log s)^{b_1}]$ con $b_1$ arbitrario fijo, eligiendo $C_2$ suficientemente grande. El evento así estimado usa únicamente los relojes de duración $T$.

Aplicamos por tanto (Consulta) con duración $T+\ell$ a este último evento. Basta tomar $b_1>b_0+2B+2$ para absorber el costo de $T$. En la primera familia de ensayos se tiene $T_{m+1}\le T_m^{3/2}$, de modo que los exponentes de $T_m$ absorben las pérdidas logarítmicas a toda potencia y se puede sumar. En ambas aplicaciones queda el factor de $\ell$ escrito en (Intervalo). El argumento admite listas por unión si sus elementos se fijan dados los relojes posteriores, con los rangos de parámetros uniformes.


## Transferencia a varias escalas

Sea $h$ el parámetro grande de referencia. Supongamos que el umbral $z$, las antigüedades $\ell$, las duraciones $s$ y el número de pruebas son $\le\exp[(\log h)^C]$, y $\log s\ge(\log h)^{1/C}$ para $C>1$ fijo. En las $s$ unidades anteriores a $u-\ell$, para destinos fijados por los relojes posteriores a $u$, podemos imponer (Ahorro) bajo $D_i\le z$ a costo en $\mu$ pequeño a escala $h$ multiplicado por $A$. Usaremos para la segunda línea de (Ahorro) la tolerancia $\sqrt s/L_s^2$.

En efecto los eventos de relojes solos se transfieren por (Consulta) con duración $\ell+s$, eligiendo las potencias de logaritmo del costo de fallo ordinario tan grandes que absorban $w(z)$, la duración y el número de pruebas. Para el primer renglón de (Ahorro) repetimos la prueba con $v=s$ y todos los enteros entre $\sqrt s$ y $s$, incluyendo la primera consulta aun para $s$ no entero. A duración $v$ en esa lista se aplica (Intervalo) a cada incremento en el corte anterior, con antigüedad $\ell+v$ y longitud $O(v)$. La tolerancia $\sqrt v(\log s)^{C_2}$ es $o(v^{2/3})$ para todo exponente fijo. Luego, para la comparación final, los errores del perfil en el corte inicial en longitudes $\le 2R_s+2$ son $\le a_s$ por (Intervalo) ya que $L_s$ domina toda potencia de $\log s$. El máximo restringido satisface la cota ordinaria con margen $O(a_s)$ y su truncamiento está inactivo, porque el máximo con piso está cerca de $js>0$. La comparación con este máximo en los dos sentidos basta para los óptimos de equilibrio y $X_y$. No se ha aplicado una cota en ley ordinaria al ganador de una selección dependiente de sus relojes.


Incluso si el futuro elige los parámetros dentro de esos rangos se conserva la estimación integrada. En efecto sea $q=\log h$, $M=\exp(q^C)$ y $s_{\min}=\exp(q^{1/C})$. Usamos $D_i\le M$ y completamos las listas con pruebas vacías hasta el máximo posible. Para (Consulta) fijamos horizontes deterministas que cubran todas las elecciones, conservando así el mismo $A$ integrado. Basta $2M$ para las pruebas de la losa y $2M+T(M)$ o $2M+T_{m+1}(M)$ para las rectas y los fallos de encaje. Las probabilidades se evalúan uniformemente dado el futuro, conservando para cada prueba su umbral propio. En las primeras el costo logarítmico es $O(q^{2BC})$ frente a un ahorro de orden al menos $q^{b_1/C}$ en el logaritmo de la probabilidad. Para el fallo de índice $m$ la pérdida es a lo sumo $C'(3/2)^{(m+1)B}q^{2BC}$ frente a un ahorro de al menos $d\exp[d'(3/2)^m q^{2/C}]$ usando $s_{\min}$. Se absorben también $w(M)$ y cualquier número polinómico en $M$ de pruebas. No se ha condicionado la cota integrada de (Consulta) en un futuro particular.

