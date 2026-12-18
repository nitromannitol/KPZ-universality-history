# Separación tras renovar tres filas

## 1. Afirmaciones y alcance

Se consideran el equilibrio ordinario bilateral a precio $r$ en un compacto interior, $c=v'(r)$, el desempate inferior y los destinos $0,n$ a tiempo cero, $n\ge1$. Se usan las convenciones de [34](../prueba/34_palabra.md), en particular
$$
 I=I_{0n},\quad M_n=\int I\,d\lambda,\quad
 d\nu_n=I\,d\lambda/M_n,\quad j/2\le M_n\le C.
$$
En el fondo $\lambda$ se integra en $u<0$, se suman las filas $i$ y se promedian los relojes ordinarios y el equilibrio causal **sin** inserciones. Si se usan auxiliares son conjuntamente independientes de este ambiente. Para la ley ordinaria de llegada se escribe $\mathbb P$. Se llama $(b,s)$ a la única separación de las dos trayectorias ordinarias, la fila baja y la fecha de la marca en la fila alta. La presente nota no presupone (CU), (IB), estimaciones de presión o resultados posteriores al borrado.

Para cada entero $l\ge 2$ se describe un ensayo local en las tres filas $i,i+1,i+2$ en $(u-l,u)$, con los datos restantes intactos. Se obtiene la siguiente estimación, con constantes locales independientes de $n$. Si en la parte buena de §2 un evento marcado $E$ con $I>0$ fuerza un mismo evento ordinario $A$ después de cualquier ensayo exitoso de §3, salvo nulos para los sorteos, entonces
$$
                   \nu_n(E)\le C e^{-d l}+C e^{C l}\mathbb P(A).
 \tag{Tres-filas}
$$
El evento $A$ debe ser único para todos los puntos posibles y no puede consultar las coordenadas del punto marcado original, salvo lo que se puede leer de la realización de llegada. El ensayo fuerza $b=i$ y $s\in(u-l,u)$. En particular se admiten requisitos sobre el exterior del rectángulo de renovación y sobre auxiliares conservados cuando implican ese mismo evento de llegada. El costo exponencial en $l$ se logra permitiendo que el intervalo renovado tenga longitud $l$ y conservando sólo una desigualdad para las alturas de las demás filas.

Como consecuencia, con $T_n$ dado por $R_{T_n}=n$ para $n$ grande y uno para los demás, existen $\alpha>0,C<\infty$ tales que para $L\ge2$
$$
  \nu_n\{-u\notin[T_n/L,L T_n]\ \text{o}\ |i-cu|>Ln\}
                        \le C L^{-\alpha}.
 \tag{Zona-potencia}
$$

## 2. Incremento hacia el pasado bajo la ley de área

Usamos $a=i+1$, $b_z=h_z(u-)$, $b'_i=1+\max(b_i,b_{i-1})$, $b'_a=1+\max(b_a,b_i)$, $m_i=f_i+f_a$ en el mismo corte. Las diferencias a tiempos distintos se calculan antes de reanclar. La parte buena consiste en
$$
              m_i\le l,\qquad b'_i-h_i(u-l)\le C_0 l .
 \tag{Antes}
$$
Afirmamos que su complemento cuesta $C e^{-d l}$ bajo $\nu_n$ para $C_0$ fijo suficientemente grande.

Primero, por (Contacto) e $I\le m_i^2$ se paga $m_i>l$. Si $I>0,m_i\le l$, se cumplen el evento de arista estricta $J_i$ y el déficit $D_i\le l$ de [15 L3–18 y L171–186](../prueba/15_aristas.md). Usamos (Consulta) de [14](../prueba/14_testigos.md) y (Aristas) con $B=100$. Para un ensayo $E_{i,u}$ de los relojes en $(u-U,u)$, $U\ge1$ determinista, de probabilidad ordinaria $\le p$ uniformemente en los puntos deterministas, se deduce
$$
 \nu_n\{m_i\le l,\ E_{i,u}\}
 \le C l^2 \sqrt p\,
       \exp\{(\log(2+l))^{100}+C(\log(2+U))^{100}\}.
 \tag{Consulta-l}
$$
En efecto el ensayo es independiente del futuro y de la historia hasta $u-U$. El déficit es el de la arista original. Se estima la integral a horizonte finito, con $A$ de (Consulta) acotada por (Aristas) independientemente de ese horizonte, y se agota. El estimado es sobre la medida integrada, sin fijar el punto después del sesgo.

Por (Palabras) salvo costo $C e^{-d l}$ ordinario, en las últimas $l$ unidades todo camino a $i$ cobra a lo sumo $C_1 l$ marcas. Para esto se aplica (Consulta-l) con $U=l$. Por tanto, fuera de dicho error, para $C_1$ entero fijo grande,
$$
 b_i-h_i(u-l)\le C_1 l+
  \max_{0\le k\le C_1l}\big[h_{i-k}(u-l)-h_i(u-l)\big].
$$
Para cada $1\le k\le C_1l$ el incremento en corchetes se mayoriza por una recta a precio $z=R(c+\delta)$ con horizonte $T=C_2l$, donde $R$ en $R(c+\delta)$ designa la inversa de la velocidad. Aquí $\delta>0$ es **fijo** pequeño en el compacto y $C_2$ se elige de modo que $T\ge P$, $k\le\delta T/10$ en (Encaje) de [07](../prueba/07_encaje.md). La recta da la altura en $i-k$ menos la de $i$ al final. Con (Afín) en las dos filas la probabilidad de superar $zk+l$ está acotada por $C e^{-d l}$, pues $l^2/T=l/C_2$. Es un evento de relojes solos, de duración $U=l+T$ al contarlo desde $u$.

Las excepciones de (Encaje) están cubiertas salvo nulo para cada $(i,u)$ por los ensayos de (Local). Con el $P>1$ fijo de 07, $T_q=T P^{(3/2)^q-1}$, cada ensayo cuesta en la ley ordinaria
$$
 p_q\le C\exp\{-d_\delta T(T_q/T)^{5/12}\},\qquad U_q=l+T_{q+1}.
$$
Se usa la **primera** cota de (Local), conservando $T$ y el factor fijo $P^{-7/12}$. En (Consulta-l) los logaritmos elevados a 100 se absorben uniformemente, pues $U_q\le C_\delta T(T_q/T)^{3/2}$ y
$$
 \sup_{x\ge1}\frac{(1+\log T+\log x)^{100}}{T x^{5/12}}\to0 .
$$
Los residuos se suman en $q$ con costo $\le C e^{-d l}$, ya que $T_q/T\ge P^{q/2}$. También se absorben $O(l)$ consultas en $k$ y el ensayo de la recta. Los nulos se descartan por Tonelli a horizonte finito. Finalmente $z$ está acotado y $b'_i-b_i=f_i\le l$. Esto prueba (Antes) fuera de una excepción de costo exponencial, sin una estimación bajo la ley de un ganador prefijado.


## 3. Sustitución y separación

En (Datos-arista) para el fondo original, $P_z^y$ es el premio desde la fila $z$ en $u$ hacia el destino $y$ en cero. Se escribe $H_y=h_y^{ai}=h_y^i\vee h_y^a$ para el máximo tras las dos marcas en orden inverso, $X_y=H_y-h_y^a$, $d_y=h_y^{ia}-H_y$. Aquí $h_y^i,h_y^a$ son alturas finales después de las inserciones simples. Sea $I>0$. Entonces
$$
 \begin{gathered}
 X_0>0,\qquad 0\le d_0<d_n\le f_i,\qquad b'_i>b_a,\\
 b'_i+P_i^0=H_0>h_0^a,\qquad
 1+b'_i+P_a^0\le H_0+d_0,\qquad
 1+b'_i+P_a^n=H_n+d_n .
 \end{gathered}
$$
En particular $1+b'_i>b'_a\ge1+b_a$ ya que $d_n>0$. En (Antes), $d_0$ es un entero entre cero y $l$. Todo esto se calcula **antes** de la sustitución.

A $(i,u)$ fijo se vuelven a sortear con ley ordinaria independiente los relojes de las tres filas en $(u-l,u)$. Fuera de ese rectángulo nada cambia. Se conserva el pasado anterior al rectángulo y se evoluciona con las nuevas marcas. Dividimos la duración $l$ en tres partes iguales. Sean $K=\lceil C_0 l\rceil$ y los requisitos de éxito los de la tabla, que indica los conteos completos.

| Fila | Primer tercio | Tercio medio | Tercio final |
|---|---:|---:|---:|
| $i$ | $K$ | 0 | $d_0$ |
| $a=i+1$ | 0 | 1 | 0 |
| $i+2$ | 0 | 0 | 0 |

Dado el ambiente original con (Antes), la probabilidad de éxito es
$$
             e^{-3l}(l/3)^{K+1+d_0}/(K!\,d_0!)\ge e^{-C_3l}
$$
por $K!\le K^K$, $d_0!\le l^{d_0}$ y $l\ge2$. El nivel $B$ de $i$ al terminar el primer tercio no es determinista. Lo que importa es
$$
       B\ge h_i(u-l)+K\ge b'_i>\max(b_{i-1},b_a).
$$
La fila $i-1$ tiene toda su trayectoria original hasta $u$, por la orientación de las actualizaciones. Antes de la marca del tercio medio, la fila $a$ está a nivel $h_a(u-l)\le b_a$. Elige estrictamente como predecesora la fila $i$ y sube a $1+B$. Las marcas finales de $i$ eligen quedarse en esa fila, pues $h_{i-1}$ hasta $u$ es menor que $B$. Quedan en $u$
$$
       \widetilde b_i=B+d_0,\qquad
       \widetilde b_a=1+B,\qquad
       \widetilde b_z\le b_z\quad(z\ne i,a).
$$
Para $z=i+2$ se usa que no hay ninguna actualización y las alturas originales no bajan. A la derecha la comparación se propaga por monotonía desde $i+2$ con los mismos relojes. Se puede comprobar en cada cono finito. Esta es la razón para incluir la tercera fila.

En el corte $u$, para el destino cero la fila $i$ da $H_0+d_0+(B-b'_i)$, al menos lo que da $a$. Las demás filas dan a lo sumo $h_0^a<H_0$. La elección inferior selecciona $i$. Para el destino $n$, $a$ da $H_n+d_n+(B-b'_i)$ y supera estrictamente al valor por $i$, a lo sumo $H_n+d_0+(B-b'_i)$, y a los demás, a lo sumo $H_n$. Se conservan los premios futuros, con $-\infty$ sin acceso. Las dos trayectorias se separan en la **única marca de $a$** de todo el intervalo. Hacia atrás desde el corte siguen por $i,a$ hasta esa marca y allí tienen la misma predecesora. Desde el corte hasta los destinos no se encuentran porque los elegidos que se tocan tienen el mismo pasado. Se ha probado la afirmación sobre $b,s$.

## 4. Precio de volver a sortear el bloque

Sea $\omega^{i,u}$ el ambiente con el rectángulo reemplazado y el resto conservado, incluidos los auxiliares. Para cada $(i,u)$ fijo su ley marginal es exactamente la ordinaria. La evolución descrita es la versión de equilibrio en el nuevo ambiente por causalidad y por la ley marginal del reemplazo. Se pueden descartar conjuntos nulos en ambos ambientes por Tonelli. Sea $S_{i,u}$ el éxito de la tabla de §3. Si $(i,u,\omega)$ está en $E$ con $I>0$ y (Antes), entonces
$$
 \begin{aligned}
 e^{-C_3l}
 &\le\mathbb P(S_{i,u}\mid\omega)\\
 &\le\mathbb P\{A(\omega^{i,u}),\ b(\omega^{i,u})=i,\
                  s(\omega^{i,u})\in(u-l,u)\mid\omega\}.
 \end{aligned}
$$
En el segundo miembro ya se olvidó todo requisito sobre el ambiente de partida. En particular no se le asigna una ley ordinaria a la realización condicionada en el éxito de la tabla. Multiplicamos por el peso de partida, que en la parte buena es a lo sumo $l^2/M_n$. Integramos tras quitar las restricciones de partida en la cota superior y usamos la marginal ordinaria a punto determinista. Por lo tanto
$$
 \begin{aligned}
 \nu_n(E\cap\{\text{Antes}\})
 &\le C l^2 e^{C_3l}\int_{-\infty}^0\sum_i
     \mathbb P\{A,\ b=i,\ u-l<s<u\}\,du\\
 &\le C l^3 e^{C_3 l}\mathbb P(A).
 \end{aligned}
$$
En efecto, en la misma ley ordinaria hay una sola fila $b$ y una fecha $s$, y $u$ está en $(s,s+l)\cap(-\infty,0)$. Esto permite sumar sin pagar por el tamaño del espacio ni por el plazo. Si $E$ implica además $-u<t$, el último factor $l$ procedente de la longitud puede sustituirse por $\min(t,l)$. Reponiendo el complemento de (Antes) se obtiene (Tres-filas).


## 5. Las tres excepciones de la zona

Para $L$ grande elegimos $l=\lfloor a_0\log L\rfloor$ con $a_0>0$ pequeño fijo, y $t=T_n/L$. Ajustamos al final la constante para $L$ acotado. Usamos (Orígenes), (Reloj) y (Tránsito-propio), de [33](../prueba/33_ramas.md) y [22](../prueba/22_escalas.md). Todas las siguientes probabilidades de los eventos de llegada son **ordinarias**.

1. Si $-u>LT_n$, entonces $-s>LT_n$. En la realización de llegada los dos orígenes a edad $LT_n$ son distintos. Esto cuesta $\le C n/R_{LT_n}\le C L^{-2\theta}$.
2. Si $-u\le LT_n$ y $|i-cu|>Ln$, entonces $-s<2LT_n$ y $|b-cs|>Ln/2$, pues $l=o(L)$ y $n\ge1$. Se mira el camino a cero en el horizonte $2LT_n$. Por el control simultáneo de su excursión y $R_{2LT_n}\le C L^{2\Theta} n$, la probabilidad es $O_p(L^{-p})$ para todo $p$, subiendo el orden por $2\Theta<1$.
3. Si $-u<t$ y $t\ge l$, entonces $-s<2t$. A edad $2t$ los orígenes son iguales. Como $R_{2t}\le Cn L^{-2\theta}$, una de las dos trayectorias se aparta de su característica por lo menos $n/2$ y se tiene el mismo tipo de estimación de cualquier potencia. Para $1\le t< l$, basta que a edad $2l$ el alcance desde $n$ sea al menos $n$, con probabilidad $\le2l/n\le C l L^{-2\theta}$. Para $t<1$ se usa esa misma probabilidad con el factor $\min(t,l)=t$ de §4. Entonces
$$
                 2lt/n\le C l T_n^{1-2\theta}/L\le C l L^{-2\theta}.
$$
Aquí $n\ge d T_n^{2\theta}$ también en las excepciones de tamaño acotado. En los dos casos $t< l$ el encuentro requiere alcanzar una fila no positiva al retroceder desde $n$.

La suma de los segundos términos de §4 queda acotada por $C l^4 e^{C_3l} L^{-2\theta}$. Basta tomar $C_3 a_0<\theta$, después de fijar las ampliaciones de compactos. El primer término $C e^{-dl}$ también es una potencia inversa de $L$. Esto prueba (Zona-potencia). No se afirma que el exponente que da este cálculo sea óptimo.

## 6. Diferencia con la operación de longitud uno

La sustitución puede modificar el perfil en $u$ fuera de las tres filas, incluyendo competidores muy a la derecha. El argumento garantiza allí la desigualdad requerida, y garantiza que los relojes exteriores permanecen intactos. No se afirma que los demás valores terminales se conserven ni que sean próximos. En una aplicación que necesite restaurar un dato adicional después de la intervención se debe volver a probar la implicación hacia $A$. En particular (Tres-filas) no cambia por sí sola todas las pérdidas en la comparación de masas de 49–51.

