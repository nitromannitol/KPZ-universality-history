# Una transición discreta en unidades del paisaje

Trabajamos en un compacto de direcciones interiores de OSBD. Usamos $r_0$ para la pendiente, $c=v'(r_0)$ para la dirección y las constantes locales
$$
             \sigma^3=\tfrac12\chi^2 v''(r_0),\qquad
             \tau=2\sigma^2/\chi,\qquad \chi=\chi(r_0).
$$
Tomamos (CU) como en el tomo II, o aplicamos el tomo III. Necesitamos [las tasas del tomo IV](../manuscrito_tasas.md). La letra $s$ será aquí una duración física grande. Los resultados son uniformes si el desplazamiento central entero $m$ satisface $|m-cs|\le C_0$ con $C_0$ fijo.

## 1. Acción en la malla y fuera de ella

Sea $\Delta_s=1/(\tau s^{2/3})$, $x_j=j\Delta_s$, y sea $\beta$ un browniano bilateral anclado en cero, con varianza dos, independiente de los relojes. Ponemos
$$
   D_s(x_i;x_k)=\frac{H_{0,s}(i,m+k)+r_0(m+k-i)-s v(r_0)}
                            {\sigma s^{1/3}} .
$$
Los premios ausentes valen $-\infty$. Para una entrada $f$ en la malla, se usa $(D_sf)(x_k)=\max_i(f(x_i)+D_s(x_i;x_k))$. Cuando $f$ se da en toda la recta, para $y$ entre nodos usamos la extensión auxiliar
$$
 \begin{aligned}
       X_s(f;y)&=(D_s f)(x_k)-f(x_k),\quad
            x_k\text{ el nodo más próximo a }y,\\
       (D_s f)(y)&=f(y)+X_s(f;y).
 \end{aligned}
$$
Se desempata a la izquierda. La composición entre transiciones de OSBD se hará exclusivamente en la malla. La extensión permite usar huecos de longitud real en observaciones auxiliares. Se escribe $X_s(y)$ para la entrada $\beta$.

Por [losa §§1–2](../tasas/losa.md), para entradas $\beta$ con deriva de constante Lipschitz acotada, los momentos de $e^{p|X_s(f;y)|}$ están uniformemente acotados para $p$ fijo y $s$ suficientemente grande. Lo mismo vale para la entrada $f(x_i)=(h_i-h_0+r_0 i)/(\sigma s^{1/3})$ del equilibrio ordinario. Todas las estimaciones de aquella nota con $b=s^{-1/3}$ admiten el presente $m$. En efecto la única corrección en el argumento de oscilación de los caminos es el sumando acotado en $b^2|i(0)-k_0|$ procedente del redondeo, y el resto en la media de una entrada con deriva se multiplica a lo sumo por $1+C_0$. La reescritura en estas unidades divide la altura por $\sigma$ y la posición transversal por $\tau$, ambos factores acotados y separados de cero. La entrada gaussiana anclada tiene la varianza requerida por $\chi\tau/\sigma^2=2$.

Para $1\le D\le s^{1/8}$, la corriente con entrada $\beta$ en $y$ puede sustituirse por $\widehat X_s(y)$ de módulo $\le D$, calculada con los incrementos de $\beta$ en $[y-D,y+D]$ y los relojes en el tubo
$$
              |(i(u)-cu)\Delta_s-y|\le D
$$
con probabilidad de modificación $\le C_jD^{-j}$ para cada $j>0$. La misma afirmación vale con las derivas anteriores. Se restringe al tubo y se recorta la corriente en $\pm D$, usando $-D$ para el vacío. En (TuboLosa) y (ColaLosa) basta usar nivel $dD$ con $d$ suficientemente chico. El radio resultante $C\sqrt D$ más el error de malla cabe en $D$ para $D$ grande. Los tubos a distancia entre centros mayor que $2D$ son disjuntos. Las afirmaciones valen simultáneamente para una lista de $l$ puntos con costo $C_j l D^{-j}$.

## 2. La salida anclada en un intervalo amplio

Hay $a>0$ tal que se puede realizar conjuntamente $D_s\beta$ con otro browniano bilateral $\widetilde\beta$ de varianza dos, sin exigir independencia entre ellos, de modo que
$$
    \mathbb E\min\left(1,\ \sup_{|y|\le s^a}
     |(D_s\beta)(y)-(D_s\beta)(0)-\widetilde\beta(y)|\right)
                               \le C s^{-a} .
 \tag{SalidaAmplia}
$$
Fijemos $0<\xi<\min(a_0/4,1/16)$, siendo $a_0$ el exponente de (PerfilPotencia) de [perfil](../tasas/perfil.md). En radio $4s^\xi$ acoplamos la entrada $\beta$ y la del equilibrio usando la dualidad de (EntradaVecina) en los nodos, con $n=\lceil4\tau s^{2/3+\xi}\rceil$. En la métrica truncada en uno el error medio es
$$
                     C s^{\xi/2} n^{-a_0}\le C s^{-\xi}.
$$
El mismo costo permite acoplar por desintegración la salida anclada en los nodos para esa entrada de equilibrio con otro browniano. En efecto los gradientes de salida tienen la misma ley. Para la primera comparación se usan los mismos relojes de la losa, independientes de la pareja de entradas. Por §1 con $D=s^\xi$, en ambas realizaciones todos los ganadores hacia los nodos de radio $2s^\xi$ usan entradas en el primer intervalo salvo probabilidad menor que toda potencia inversa de $s$, por unión sobre el número polinómico de nodos. Por contracción y anclaje el costo de la comparación de salidas en esos nodos es a lo sumo el doble del de las entradas más el costo de ese fallo. La extensión de §1 sólo agrega oscilaciones de los dos brownianos en los intervalos de malla, de máximo en primera norma $\le C s^{-1/3}\sqrt{\log s}$ por la desigualdad maximal gaussiana y unión. Se obtiene (SalidaAmplia), por ejemplo con $a=\xi$.

Se tiene además para cada $p$ fijo y $1\le H\le 2s^\xi$,
$$
      \left\|\sup_{|y|\le H}|(D_s\beta)(y)|\right\|_p
                                \le C_p(\sqrt H+\log(2+s)).
$$
Basta sumar el máximo browniano y el máximo de las corrientes en una lista polinómica de sitios usando sus momentos exponenciales. En el uso posterior $H$ crecerá como una potencia pequeña de $s$.

## 3. Un salto a parámetros reales en un punto arbitrario

Para $|p|,|q|\le1$ y centro $y$ cualquiera sea $f$ la entrada $\beta$ más una función lineal a trozos continua de pendientes $2p,2q$ a izquierda y derecha de $y$. Para algún $\gamma>0$,
$$
            \mathbb E e^{(p-q)X_s(f;y)}
                   =e^{(p^3-q^3)/3}+O(s^{-\gamma}).
 \tag{SaltoMalla}
$$
En un nodo se traslada el sistema y se ancla allí. Es (SaltoPotencia) de [balance §2](../tasas/balance.md) con $b=s^{-1/3}$ y parámetros $p/\sigma,q/\sigma$, en un compacto fijo. Las pendientes de la entrada cambian según $\chi\tau/\sigma^2=2$ y el coeficiente de la diferencia de cubos es $\chi^2 v''(r_0)/(6\sigma^3)=1/3$. La prueba se conserva para el presente redondeo por §1. En un punto intermedio basta trasladar la esquina de la función de deriva hasta el nodo más próximo, con costo uniforme en la entrada $O(\Delta_s)$ y el doble en la corriente. La expectativa exponencial satisface por ello la misma estimación, disminuyendo el exponente si hace falta.
