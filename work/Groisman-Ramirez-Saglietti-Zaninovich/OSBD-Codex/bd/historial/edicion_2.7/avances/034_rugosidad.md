# 034 · Ruido espacial en equilibrio y en varios destinos

14 de diciembre de 2026, versión 1. BD lateral clásico a tasa uno en $\mathbb Z$ con gradientes en el equilibrio minimizante $\nu^r$. Se utilizan 001 v2 §§1–3, 007 v2 §§1–3, 019 v1 §1, 025 v2, 030 v1 §5, 031 v1 §§1–3 y 032 v1. Se desarrolla la propuesta de la adenda al dictamen de 032 para varias lecturas. Los sitios se fijan antes del muestreo ordinario de la entrada y los relojes.

## 1. Comparación simultánea de varios destinos

Se mantienen los compactos con margen de (168), con $\ell(t)=\log(2+t)$. Fijemos $r$ en el compacto menor, $c\in\partial v(r)$ y $m\ge2$ fijo. Tomemos $m$ sitios enteros $y_j$ a distancia mutua $\ge n$, y escribamos $Y_j=h_{y_j}+r y_j$ para las alturas de equilibrio compensadas por la pendiente. Sólo se emplean diferencias. Podemos anclar la altura en un punto cualquiera. Sean $R,T$ el radio y el tiempo de (182) o de (175) para $r$. Para $a\ge1$ con $2aR<n$ y un árbol fijo sobre los $m$ índices, con aristas orientadas de cualquier modo, se tiene para todos los intervalos cerrados $I_{ij}$ de longitudes $b_{ij}\ge0$
$$
 \begin{aligned}
 &\mathbb P\{Y_i-Y_j\in I_{ij}
                           \text{ para cada arista }ij\}\\
 &\hspace{10mm}\le C_{m,p}a^{-p}
              +\prod_{ij}\min\{1,C(1+b_{ij})\sqrt{aR/T}\},
                 \qquad p\ge1 .
 \end{aligned}
 \tag{197}
$$
Asimismo, para $u_j$ reales con $\sum_j u_j=0$ y $\max_j|u_j|=1$,
$$
   \sup_x\mathbb P\left\{\sum_j u_j Y_j\in[x,x+b]\right\}
               \le C_{m,p}a^{-p}+C(1+b)\sqrt{aR/T}.
 \tag{198}
$$

Realizamos las alturas a edad $T$ desde una copia de $\nu^r$ independiente de todo el futuro, anclada en cero. La ley de las diferencias es la deseada por invariancia. Para cada destino $j$ guardamos sus relojes en la franja
$$
                    |i-y_j+c(T-s)|\le aR,\qquad 0\le s\le T ,
$$
y completamos el exterior con relojes independientes nuevos, uno de estos rellenos por franja. Las $m$ familias completadas son independientes por disjunción de las franjas, incluso tras condicionar en la entrada. Salvo probabilidad $\le C_{m,p}a^{-p}$ todos los óptimos de todas las lecturas originales y completadas están en sus respectivas franjas por (182) o (175). En ese evento las alturas coinciden con las completadas pues ambas realizan el máximo restringido. Se puede requerir que los dos lados de cada salto estén dentro.

Dada la entrada, para una lectura completada, un intervalo fijo $I$ de longitud $b$ y el evento $E_j$ de que haya un camino óptimo dentro de la franja, (106) con peso indicador de la franja da
$$
        \mathbb P\{\widetilde Y_j\in I,\ E_j\mid h(0)\}
                               \le C(1+b)\sqrt{aR/T}.
$$
En efecto, el observable es el recorte de la lectura completa, sin multiplicarlo por el indicador de $E_j$. Sobre el evento a la izquierda, en cada corte sin marca hay una ganancia de al menos uno en la suma de las inserciones sobre la franja. El coste de ruido de (106) es a lo sumo $C(1+b)\sqrt{aRT}$, uniformemente en las entradas. El intervalo puede depender de las demás familias completadas una vez fijadas. En (197) se integra sucesivamente cada hoja con el evento $E_j$ correspondiente, suprimiendo su arista y manteniendo todos los demás eventos. Para (198) basta integrar el índice de coeficiente de módulo uno. Se paga aparte el error del acoplamiento. No se condicionó en que los óptimos se quedaran en las franjas.

## 2. Escala de las oscilaciones

Con $\mu=v''$ en el sentido de las medidas, para una constante $A$ suficientemente grande según el compacto y $m$, sea
$$
        h_n=A\ell(n)^{3/2}/\sqrt n,\qquad
        \omega_n=\mu([r-h_n,r+h_n]).
$$
Entonces para $n$ grande y todo vector de coeficientes de suma cero,
$$
        \operatorname{Var}\left(\sum_j u_j Y_j\right)
                      \ge \frac{c_m}{\omega_n}\sum_j u_j^2 .
 \tag{199}
$$
El caso de dos sitios cubre $S_n^r=\sum_{i=1}^n(\eta_i-r)$.

En efecto, para coeficientes de máximo módulo uno elegimos $a$ fijo de modo que el primer término de (198) sea menor que $1/4$. Tomamos $T=\gamma n/\omega_n$ para $\gamma$ fija pequeña. Por (184) y $\omega_n\le2$ se tiene $\gamma n/2\le T\le C n^2\ell(n)^3$ y por tanto $\ell(T)\le4\ell(n)$ a $n$ grande. Se puede usar (182) con paso $h_n$ y radio
$$
      R=\ell(T)^3/h_n^2+T\omega_n\le (64/A^2+\gamma)n .
$$
Elegimos $A$ grande y $\gamma$ pequeña para que $2aR<n$. Para $\omega_n$ suficientemente chica la cota (198) en un intervalo de longitud $\kappa/\sqrt{\omega_n}$ es $\le1/2$ tomando $\kappa>0$ fija pequeña. Centrar el intervalo en la media da el piso de varianza.

Para $\omega_n$ separada de cero se toma la última unidad de relojes, condicionando en la entrada de esa unidad y en los relojes salvo en la columna de coeficiente de módulo uno. Si ninguna otra columna observada ni los dos vecinos de la elegida tienen marcas en esa unidad, la variación de la lectura conjunta entre conteo cero y conteo uno es de módulo al menos uno. La probabilidad de cada conteo condicional es $e^{-1}$ y la del silencio exigido es al menos $e^{-m-1}$. La fórmula de varianza por dos copias independientes da un piso constante uniforme. Como $\sum_j u_j^2\le m$ tras la normalización, esto termina (199).

## 3. Potencias en un punto de tangencia

Si se cumple (176) con $\alpha>0$, las secantes hasta distancia $2h_n$ dan $\omega_n\le C h_n^\alpha$ para $n$ grande, acotando las dos derivadas laterales exteriores a distancia $h_n$. En particular
$$
 \begin{aligned}
    \operatorname{Var} S_n^r&\ge c n^{\alpha/2}\ell(n)^{-3\alpha/2},\\
    \mathcal Q(S_n^r)&\le C_\epsilon n^{-\alpha/4+\epsilon}
                              \qquad(\epsilon>0).
 \end{aligned}
 \tag{200}
$$
La segunda línea usa la función de concentración de 019. Más generalmente la probabilidad de (197) es a lo sumo
$$
       C_{m,\epsilon}\, n^{-(m-1)\alpha/4+\epsilon}
                              \prod_{ij}(1+b_{ij}).
 \tag{201}
$$
En (198) vale el mismo control que en la segunda línea de (200) para la suma normalizada por el máximo de los módulos.

Para estas últimas estimaciones tomemos $a=n^\delta$, $N=n/a$, $0<\delta<1$ y $T=\gamma N^{1+\alpha/2}\ell(N)^{-3\alpha/2}$. Por (177), con $\gamma$ suficientemente pequeña se puede usar (175) con $R<N/3$. Entonces
$$
            \sqrt{aR/T}\le C a^{1/2}N^{-\alpha/4}\ell(N)^{3\alpha/4}.
$$
Se escoge $\delta$ para que $(m-1)\delta(1/2+\alpha/4)<\epsilon/2$, luego $p$ con $p\delta>(m-1)\alpha/4$, y se absorbe la potencia de logaritmo. Así se prueban (200) y (201). Las mismas cotas de intervalo valen para los incrementos entre sitios de la recta evolucionada a esa duración $T$ pues el argumento de §1 también vale para entrada afín.

Todos los controles a partir de (176) son uniformes con sus parámetros comunes, además del margen de (168) y los índices de momento. Para Lebesgue casi toda pendiente interior se puede tomar $\alpha=1$ por (179). En particular se obtiene allí el piso $c_r\sqrt n/\ell(n)^{3/2}$ para la varianza espacial de equilibrio. El perfil inicial plano a tiempo cero no es una muestra de este equilibrio.
