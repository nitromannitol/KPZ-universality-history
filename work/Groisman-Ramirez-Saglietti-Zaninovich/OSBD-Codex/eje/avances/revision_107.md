# Revisión independiente de los tubos por bisección

**13 de diciembre de 2026. Dictamen favorable.** [107, (1)–(7)](107_tubos_brownianos_por_biseccion.md) demuestra la segunda afirmación de [36, §2](36_inclinacion_de_la_hoja.md) a partir de las entradas de valores indicadas. La cota para la caja alineada cubre todos los óptimos en un mismo evento. Para la comparación de campos basta disponer de un óptimo confinado por cada par de puntas. La distinción es compatible con el paso a copias. No encontré una brecha ni una dependencia de la convergencia de geodésicas.

## 1. Entradas y normalización de (2)

Tomé como entradas de [DOV] los Teoremas 1.3 y 2.5 con el alcance consignado en [la revisión de 28, §1](revision_28.md), [la tercera revisión de 87](revision_87_ter.md) y [la revisión de 63](revision_63.md). Para el primero importa el momento exponencial de orden $3/2$ del error uniforme en un compacto fijo. Para la hoja basta la cota de [87, §6](87_tasa_del_campo_en_un_dominio_creciente.md) a duración uno en ese compacto. La deducción de esa cota en el §6 parte de las leyes de las hojas, la composición y las estimaciones de incrementos. No usa la comparación de leyes de [36] ni la tasa del campo de [87].

Se entiende que los movimientos son de dos lados como en [28, §1](28_suavizado_browniano.md), pues algunas celdas y tubos pueden tener tiempos negativos. Si $s,t$ son los centros de los intervalos de (2), sean $\lambda=(t-s)/d$, $u=s+2\lambda d^{2/3}x$, $v=t+2\lambda d^{2/3}y$. Entonces $1/8\le\lambda\le5$ y $|x|,|y|\le 2$. Por traslación y escalamiento, en ley de procesos,
$$
 \frac{R_d(u,v)}{\sqrt\lambda\,d^{1/3}}
  = P_d(x,y)+d^{2/3}
     \left(\sqrt{1+2(y-x)d^{-1/3}}-1\right)^2 .
$$
El segundo término es acotado uniformemente. El factor dos del centro de [28, (1)] es necesario para esta cancelación. El compacto de aplicación es siempre $[-2,2]^2$. La cota exponencial del error y la de la hoja se suman en probabilidad a umbrales proporcionales a $z$, aumentando la constante para $z$ acotado. De ahí (2) para todo $z\ge1$ y $d$ suficientemente grande con umbral de tamaño independiente de las posiciones. El acoplamiento usado para obtener cada cota marginal puede variar entre celdas.

Para $v>u$ el valor del máximo con cortes débiles coincide con el supremo con cortes interiores estrictos. Basta aproximar cada tabla por combinaciones convexas con el reparto equiespaciado y usar continuidad. Esto evita una ambigüedad sobre saltos iniciales al usar los teoremas de valores. El caso $v=u$ de (3) da valor cero directamente.

## 2. Cotas simultáneas antes de seleccionar los cortes

En (3), para distancia entera positiva $V\le5d+2$, el residuo está acotado por $\sqrt V d^{-1/6}\log^2 m$ salvo fallo $\le C e^{-c\log^3 m}$ por punta doble y banda. La unión es polinómica. La oscilación de cada fila sobre todos los intervalos de longitud a lo sumo dos se domina cubriendo por intervalos de longitud tres de origen entero y usando reflexión y unión. Su costo es $O(\log m)$ simultáneamente con probabilidad tendiente a uno.

Para la cota superior se extiende un óptimo real a las puntas enteras exteriores. Para la inferior se extiende un óptimo de las puntas enteras interiores a las reales. En ambos casos se pagan las oscilaciones de las filas primera y última, incluso si el tramo preexistente de alguna de ellas era nulo. Si no hay una punta entera interior aparece sólo una duración menor que uno, para la que una fila da la cota inferior. El centro cambia en módulo a lo sumo $2\sqrt{2d}$. En particular el error relativo a $d$ se acota simultáneamente por
$$
 C\big(m^{-1/3}\log^2 m+m^{-1/2}\log m+m^{-1/4}\big)=o(1).
$$

En (4) toda pareja de celdas pertinente tiene sus duraciones en $[d/4-2d^{2/3},4d+2d^{2/3}]\subset[d/8,5d]$ para $d\ge\sqrt m$ suficientemente grande. Elevar el umbral de (4) en unidades propias a $3/2$ recupera la suma dentro del paréntesis con un coeficiente tan grande como se quiera. Así se pueden pagar $4^{-k}$ y los dos pesos sumables de los índices. Los $2^k$ bloques dejan una serie geométrica. La unión se hace en el ambiente original y cubre a la vez todas las elecciones posteriores de puntas.

## 3. Pérdida, primera salida e interpolación

Sean $r_i=2v_i/d$ y $r=v/d=(r_1+r_2)/2$. Para $r\in[1/2,2]$, $r_i\in[0,4]$. Como $-(\sqrt x)''\ge 1/32$ en $(0,4]$, la pérdida de (5) es al menos $d(r_1-r)^2/32=(v_1-v/2)^2/(8d)$, también en cero por continuidad. Por aditividad y optimalidad en cada restricción, la pérdida es exactamente la suma de los residuos de los hijos menos el residuo del padre.

Es crucial poder aplicar (3) a los hijos **antes** de conocer sus razones. Vale porque $v_i\le2d\le5(d/2)$ y se detiene la bisección en $d/2\ge\sqrt m$. De (3) y (5) se tiene $|r_i-r|=o(1)$ simultáneamente. Esto habilita (4) en padre e hijos. Los índices de las tres celdas de entrada y las tres de salida tienen módulo $\le1+Z2^{2(k+1)/3}$. Sus logaritmos cuestan $O(1+k+\log(2+Z))$. Al tomar la raíz en (5) se obtienen las potencias $d^{2/3}$ y $1/3$ de (6).

Hasta una primera salida de $[1/2,2]$, incluyendo el paso que la produciría, la suma de cambios de razón a lo largo de una rama es
$$
 \le C(b^3+C\log m)^{1/3}
       \sum_{k:\,m/2^k\ge 2\sqrt m}(m/2^k)^{-1/3}
 \le C' (b^3+C\log m)^{1/3}m^{-1/6}.
$$
Aquí sólo se usó $Z\le m^{1/3}$. Con $b$ fijo la suma tiende a cero y la razón parte de uno, lo que excluye la salida.

El cambio máximo entre interpolaciones se da en un punto medio y allí coincide con $|v_1-v/2|$. La suma normalizada usa $\sum_{k\ge0}2^{-2k/3}(1+k^{1/3})<\infty$. En el último nivel las duraciones son a lo sumo $4\sqrt m$ y la monotonía de los cortes basta para cubrir todo lo que queda entre extremos. Se obtiene la desigualdad impresa para $Z$. El término logarítmico se absorbe por $\log^{1/3}(2+Z)\le\eta Z+C_\eta$ con $\eta$ fijo suficientemente pequeño. La constante de $Z\le C'b$ es absoluta. El fallo de (3) sólo tiende a cero, lo que basta para (1) en límite superior con $D$ fijo. No se necesita una tasa conjunta en $D,m$.

## 4. Tubos y cierre de la ley conjunta

Para $w=a_r$ o $b_r$, trasladar por $2m^{2/3}w$ la caja alineada conserva la ley de los incrementos. En la fila $i$, todo el segmento recorrido dista de $(i-1)+2m^{2/3}w$ a lo sumo $Dm^{2/3}+1$ en el acierto de (1). Con $D=H/4$ y $H\ge4$ cabe en el margen físico $Hm^{2/3}/2$ del tubo. Para $1\le H<4$ basta aumentar la constante. Los tubos son deterministas y en cada fila tienen distancia mutua al menos $Hm^{2/3}$. Todas las duraciones en cada cuadrado son positivas para $m$ grande según la lista fija.

El conjunto compacto de óptimos se cierra bajo máximo coordenado porque el mínimo y el máximo de dos tablas conservan entre ambos la suma de pesos. Tomar ese máximo entre las tablas que maximizan cada uno de los cortes da un óptimo mayor. Al ordenar las puntas, mínimo y máximo son admisibles en los dos problemas respectivos y necesariamente ambos óptimos. Así los mayores se ordenan, y los dos diagonales encierran al mayor de cada par del cuadrado. Esta deducción es determinista y simultánea. El evento de (1) es medible por compacidad, usando umbrales cerrados decrecientes hasta el umbral estricto y continuidad del peso y del valor.

Si $J_{ir}$ es el intervalo del tubo, la copia $r$ se construye anclando en cero los incrementos
$$
      {\bf1}_{J_{ir}}\,dB_i+{\bf1}_{J_{ir}^c}\,dC_i^r
$$
con todos los $C_i^r$ nuevos e independientes. Las copias son independientes entre sí por disjunción de los incrementos originales usados en cada fila. Se comprueba esta ley antes de imponer confinamiento. En el acierto para original y copia, los óptimos confinados son admisibles con idéntico peso en el otro ambiente en ambos sentidos. Bastan $4l$ pruebas diagonales, sin condicionar una en las demás.

Los campos finitos son continuos en las puntas por maximización sobre el compacto fijo de repartos relativos de duración. En el producto finito de los espacios $C(I_r^2)$ convergen por separado el vector original y el de copias, este último a la ley producto. La compacidad relativa conjunta se sigue de la de ambos marginales. La diagonal es cerrada, de modo que su masa en un límite conjunto es al menos el límite superior de sus masas en la subsucesión. Esto conserva la cota de fallo de (7).

Finalmente se fija $\epsilon$ pequeño y la lista finita antes de pasar al límite en $m$. La separación en escala uno es al menos $\epsilon^{-2}$ y la multiplicación por $\epsilon$ conserva la igualdad. Resulta el costo $Cl e^{-c\epsilon^{-6}}$. En [36, §3] la lista se determina por movimientos externos independientes de la hoja. Tras fijarlos basta la cota uniforme sobre las leyes para esa lista, sin requerir un mismo acoplamiento para todas las particiones.
