# Aproximación bilateral de las curvas por acción

**13 de diciembre de 2026.** Usamos el acoplamiento cuantitativo de [87] y las estimaciones de [183] y [184]. Se comparan conjuntos completos de curvas, incluso cuando las puntas admiten más de un óptimo en el paisaje. El error de posición disminuye al reducir el déficit.

## 1. Representación de una cadena y resultado

Sean $B\ge2$, $D\ge1$ y $\nu,B_0$ fijos. Mantenemos el régimen, el evento y las convenciones de [184, §1] para ambos tipos de observación. En particular $z=(x,s;y,t)\in\mathcal D_B$, $K,\ell\to\infty$, $K\le\ell^\nu$, $R=K^\epsilon$, $s_K=\sqrt\ell K^{1/3}$, $w=2\ell K^{2/3}$ y el déficit discreto $d$ se divide por $s_K$. Usamos el evento para $D+2$ en vez de $D$ y $L_R=\log(2+R)$.

En OSBD sean $m_0=i-1$, $m=j-m_0$ y $l=m_0+h$ con la omisión $h$ de [184]. En las visitas completas sean $m_0=l=i$, $m=j-i$. Para una cadena no vacía tomemos los cortes $v_r$ y las posiciones $e_r$ de [184, §§3–4], incluyendo la parte inicial con $v_r=u$ si $m_0\le r\le l$. Se interpola linealmente con valores $e_r$ en
$$
                     p_r=s+\frac{r-m_0}m(t-s),
                                 \quad m_0\le r\le j,
$$
y se añade la función afín en $[s,t]$ necesaria para tener valores extremos $x,y$. La función obtenida se denota por $f$. La corrección afín es de norma a lo sumo $R^{-40}$ por [184, §2] con $m_0$ en lugar de $l$. Cuando hay una cadena vacía se la puede representar por la recta entre las puntas.

Para $\gamma$ continua entre las mismas puntas se escribe $a=\mathcal L(z)-W(\gamma)$, según [183, §1]. Pongamos
$$
       E_R(q)=R^{-1/2}\sqrt q+ R^{-2/3}L_R^{2/3}\qquad (q\ge0).
$$

**Teorema.** Salvo probabilidad $O(R^{-100})$, simultáneamente en todos los datos de [184, §1], valen las dos afirmaciones con $C$ fijo según $B,D,\nu,B_0$.

* Para toda cadena con $d\le D$ y cada elección de sus cortes existe una curva $\gamma$ con
$$
                  a\le d+C R^{-3},\qquad
                  \|f-\gamma\|_\infty\le C E_R(d).                 \tag{1}
$$
* Para toda curva $\gamma$ con $a\le D$ existe una cadena de visitas completas y una elección de sus cortes con
$$
                  d\le a+C R^{-3},\qquad
                  \|f-\gamma\|_\infty\le C E_R(a).                 \tag{2}
$$
En OSBD la cadena de (2) puede partir con dato cero en la primera columna y respetar las inclusiones de las puntas físicas. Para igualdad de esas puntas sirve la misma cadena para todos los perfiles y convenciones de inclusión.

Se comparan déficits con tolerancia. Cuando hay varios máximos, (2) aproxima cada uno por una cadena de déficit pequeño, sin exigir que también sea máxima. Se permite elegir las curvas, los datos y los cortes después de observar el acoplamiento. Todas las implicaciones que siguen son simultáneas en el evento de [184] y en el evento de ausencia de coincidencias temporales de marcas distintas.

## 2. Control entre dos cortes

Pongamos $q=\lceil 2K/R\rceil$. En el sufijo visitado de una cadena con $d\le D+1$, sean $l\le r_0<r_1\le j$ con
$$
                      2/R\le H=(r_1-r_0)/K\le 10/R.
$$
Sea $p$ la función afín de la variable nivel, que interpola $e_{r_0},e_{r_1}$ en $r_0,r_1$. Probamos que
$$
                 |e_r-p(r)|\le C E_R(d)
                          \qquad(r_0\le r\le r_1).                \tag{3}
$$

Para una cadena sobre $(a_0,a_1]$ con cortes físicos $b_0,b_1$ llamamos valor centrado al número de marcas menos $c_\ell(a_1-a_0)+b_\ell(b_1-b_0)$, todo dividido por $s_K$. Es aditivo al concatenar. En todo el sufijo, por [184, (1)] y la no negatividad de las pérdidas, la diferencia con el máximo para visitas completas con los cortes extremos cerrados es a lo sumo $d+C R^{-4}$ en esas unidades. En el tramo entre $r_0,r_1$ la diferencia con su máximo de visitas completas también es a lo sumo $d+C R^{-4}$. En efecto sustituir ese tramo por el óptimo da otra cadena de visitas completas en el mismo sufijo. Las filas de tramos consecutivos son disjuntas y dos marcas en filas diferentes no pueden coincidir en el tiempo. El argumento usa el problema de visitas cerrado incluso si la cadena original viene de OSBD en una caja semiabierta.

En todas las consultas entre posiciones de módulo a lo sumo $R/2$, tiempos reescalados en $[-2B-4,2B+4]$ y separaciones temporales $h'\in[1/R,20/R]$, el máximo centrado de visitas completas entre niveles enteros con diferencia $K h'$ y posiciones $x',y'$ es
$$
                -\frac{(x'-y')^2}{h'}+O(R^{-1/3}L_R^{4/3}).        \tag{4}
$$
Basta aplicar [87, (1)] y [183, (2)] en el evento de [184]. Por [184, §3] los $e_r$ del sufijo tienen módulo $\le R^{1/4}$.

Supongamos $r_0<r<r_1$. Anteponemos un enlace óptimo desde el nivel $r_0-q$ con posición $p(r_0-q)$ hasta $r_0$ y añadimos otro desde $r_1$ hasta $r_1+q$ con posición final $p(r_1+q)$. La posición en un nivel $b$ determina el tiempo físico $b\ell+w p(b)$ en esos extremos. Ambos enlaces, los dos tramos extendidos separados en $r$ y el tramo original entre $r_0,r_1$ caen en (4). En efecto $q/(r_1-r_0)\le2$ y las posiciones extrapoladas tienen módulo $\le5R^{1/4}$. Sea $Z$ el valor centrado en el tramo original.

Por (4) en las dos partes extendidas y por sustracción del valor de los dos enlaces se tiene
$$
      Z\le-\frac{(e_{r_1}-e_{r_0})^2}{H}
            -\left(\frac K{r-r_0+q}+\frac K{r_1+q-r}\right)(e_r-p(r))^2
                   +C R^{-1/3}L_R^{4/3}.
$$
Es la identidad de las parábolas con extremos prolongados en la misma recta. Por (4) en el tramo original,
$$
     Z\ge-\frac{(e_{r_1}-e_{r_0})^2}{H}-d-C R^{-1/3}L_R^{4/3}.
$$
El coeficiente del cuadrado en la cota superior tiene módulo $\ge c R$. Resulta (3), que vale asimismo para el interpolante en niveles reales.

## 3. De una cadena a una curva del paisaje

Fijemos $N=\lfloor (t-s)R/4\rfloor$ y $t_b=s+b(t-s)/N$, $0\le b\le N$. A esos tiempos les asociamos los niveles
$$
     r_0=l,\qquad r_b=m_0+\lfloor b m/N\rfloor\ (0<b<N),
                                      \qquad r_N=j .
$$
Por $h\le K^{1/2}$ de [184] los tramos cumplen las condiciones de §2 para $K$ grande. Se tiene $|r_b/K-t_b|+|p_{r_b}-t_b|\le C_B K^{-1/2}$ para todos los nodos y $O_B(K^{-1})$ salvo quizá en el primero. Ponemos $x_0=x$, $x_N=y$ y $x_b=e_{r_b}$ en los demás.

El valor centrado de la cadena en el sufijo es $\ge\mathcal L(z)-d-C R^{-4}$ por [184, (1), (3)]. En cada tramo su valor centrado es a lo sumo
$$
        \mathcal L(x_{b-1},t_{b-1};x_b,t_b)+C R^{-4}.
$$
En efecto usamos el máximo de visitas completas en las filas del tramo entre los cortes dados. Se aplica [87, (1)] en las posiciones físicas reescaladas con sus niveles exactos y luego [87, (8)] como en [184, §2], pues las cuatro diferencias con los datos del nodo son $\le R^{-40}$. La separación temporal queda en $[2/R,10/R]$ y el módulo de las posiciones es $\le R/2$. 

Por aditividad y $N=O_B(R)$, la suma de los valores del paisaje en esta partición es $\ge\mathcal L(z)-d-C R^{-3}$. Concatenamos geodésicas de los tramos según [183, §2] y obtenemos una curva $\gamma$ de déficit $a\le d+C R^{-3}$.

En los tiempos $p_{r_b}$, el valor $f(p_{r_b})$ dista de $x_b$ a lo sumo $2R^{-40}$. Por [183, (6)], en cualquier intervalo de longitud $\le12/R$ la oscilación de $\gamma$ es $\le C E_R(a)\le C' E_R(d)$. Así, entre $p_{r_{b-1}}$ y $p_{r_b}$, cualquier combinación convexa de los dos valores de $f$ en las puntas dista de $\gamma$ a lo sumo $C E_R(d)$. La estimación (3) controla la diferencia con esa interpolación, ya que la corrección afín se cancela. Antes de $p_{r_0}$ se usa [184, §4] con el error $O(K^{-1/6})$ y la misma cota de oscilación desde $x$. Esto da (1).

## 4. De una curva a una cadena

Con la misma malla de tiempos, elegimos ahora $r_0=m_0$ y los demás niveles como en §3. Tomamos $x_b=\gamma(t_b)$ y en los nodos interiores fijamos los cortes físicos
$$
                        v_{r_b}=r_b\ell+w x_b .
$$
En los extremos usamos $u,v$ para las visitas, y $u+1,v-1$ para construir la cadena de OSBD. Por [183, (4)] y la cota de $M$ de [184], las posiciones de la curva son de módulo $\le R/4$ para $R$ suficientemente grande. Las posiciones físicas reescaladas en los extremos distan de $x,y$ a lo sumo $R^{-40}$ también después del cambio por una unidad, según las estimaciones de [184, §2]. En particular los tiempos físicos son crecientes. Esto también se sigue de la finitud de las consultas de [87, (1)].

Concatenamos máximos de visitas entre los nodos consecutivos. Es admisible la concatenación por ausencia de coincidencias. En OSBD comienza por visitar la primera columna y se usan las reglas de [59, §2] con $G(1)=0$. Retomamos los cortes extremos $u,v$, que siguen encerrando las marcas de las filas respectivas. Los cortes que fijamos en los nodos interiores se conservan al completar el resto.

Aplicando [87, (1), (8)] como en §3 se obtiene para el valor centrado en el intervalo original la cota inferior
$$
         \sum_{b=1}^N\mathcal L(x_{b-1},t_{b-1};x_b,t_b)
                             -C R^{-3}\ge \mathcal L(z)-a-C R^{-3}.
$$
El cambio de los cortes extremos cuesta a lo sumo $2|b_\ell|/s_K$. La diferencia entre $m c_\ell+b_\ell(v-u)$ y el centro $\chi$ de [184] cuesta $O((\sqrt\ell+\log(2+\ell))/s_K)$ una vez dividida por $s_K$. Ambos errores se absorbieron o pueden absorberse en $C R^{-3}$. Se resta de [184, (2)] y resulta $d\le a+C R^{-3}\le D+1$. Se aplica (3) a todos los tramos de esta cadena y se compara con [183, (6)] exactamente como al final de §3, ahora con $E_R(d)\le C E_R(a)$. Se obtiene (2).

El argumento no impone independencia entre los datos y el campo, ni requiere que los cortes pertenecientes a una familia distinta de cadenas se elijan de manera compatible. La cuantificación simultánea se obtiene usando un solo evento previo para todos los datos.
