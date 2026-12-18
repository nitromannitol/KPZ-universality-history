# 005 · Influencias del plano en la rama de forma no constante

14 de diciembre de 2026, versión 2. BD clásico bilateral, Poisson de tasa uno en toda la recta, altura inicial cero. Sitio terminal fijo, media exacta y tiempo real $T\ge2$. Resultados bajo la única hipótesis de que $g$ no es constante en el interior. Usamos 001 v2 §§1–6 y 004 v1 (24)–(25), con sus dependencias. La codificación adapta `../notas/E/OSBD_limite_singular.md` §§3–4 (copia del 14 de diciembre). En el conteo se permiten posiciones de ambos signos y retornos.

## 1. Pesos a lo largo de caminos elegidos

Sea $z=(i,k)$ la celda $\{i\}\times[k,k+1)$, $k\ge0$, y $U_z$ como en (25). Usaremos también pesos $V_z\ge0$ medibles en la celda y las dos vecinas de la misma banda, con momentos uniformes de cada orden. La información de una celda incluye todas las uniformes independientes que la generan en §2, aun las auxiliares no recuperables de las marcas. En particular se admite el conteo $N_z$. Para cualquier $p\ge1$, con $B_z=1+U_z+N_z+V_z$, tenemos
$$
  \mathbb E\left[\sup_{\pi}\sum_{z\in\mathcal C(\pi)} B_z^p\right]\le C_p T .
 \tag{26}
$$
Aquí $\pi$ termina en cero, puede empezar en cualquier sitio, y $\mathcal C(\pi)$ consiste en las celdas distintas que contienen una marca **usada** por el camino, incluyendo los saltos.

En efecto, fuera de un evento de probabilidad exponencial, $L_T\le DT$ para $D$ grande fijo. Leyendo desde el terminal, las coordenadas espaciales de las marcas usadas varían en total a lo sumo $DT$, y sus índices temporales varían a lo sumo $T+1$. La lista de primeras visitas tiene la misma cota de variación por la desigualdad triangular. Si elegimos en ella una sublista de longitud $m$, hay a lo sumo
$$
                 \big[C_D(1+T/m)^2\big]^m
$$
posibilidades. Se parte de $(0,\lfloor T\rfloor)$ y se distribuyen los módulos de los incrementos de ambas coordenadas por composiciones, con $\le4^m$ signos. No es necesario ordenar espacialmente las celdas ni contarlas como independientes.

Agrandamos $E_R(z)$ de (25) por el evento $N_z+V_z>R$. Para $R$ diádicos la probabilidad $q_R$ sigue siendo menor que $C_l R^{-l}$ para cada $l$ y la localidad de radio $C R$ se mantiene. Se tiene $B_z^p\le C_p(1+\sum_R R^p\mathbf1_{E_R(z)})$. Si una ruta visita más de $C'R^2m$ celdas distintas con ese evento, podemos elegir $m$ con separación mayor que $2CR$ por eliminación sucesiva de vecindades. Reordenadas según la ruta constituyen una sublista del tipo contado con eventos independientes. La probabilidad junto con $L_T\le DT$ es a lo sumo
$$
                   [C_D(1+T/m)^2 q_R]^m.
$$
Fijemos $P>p+3$ y para $R\le T^{1/P}$ tomemos $m=\lceil T/R^P\rceil$. Para $R$ mayores que una constante, el corchete es menor que $1/2$ y decrece más rápido que cualquier potencia. Hasta $T^{1/(2P)}$ el exponente es al menos $\sqrt T$, y de allí en adelante basta la cota de cualquier potencia en el corchete. Para $R>T^{1/P}$ se excluyen los eventos por unión en las $O(T^2)$ celdas del recinto. En las escalas acotadas se usa el número total de visitas. Por tanto, salvo probabilidad menor que cualquier potencia inversa de $T$, el lado interior de (26) es a lo sumo
$$
                  C T(1+\sum_{R=2^j,j\ge0}R^{p+2-P})\le C_p T .
$$
Para integrar el error, la suma de todos los pesos a potencia $p$ en espacio $|i|\le m$ y $0\le k\le T$ tiene norma cuarta $\le C_p(1+m)T$ por (25) y Minkowski. En $L_T\le DT$ basta Cauchy. En $lDT<L_T\le(l+1)DT$ para $l\ge1$ se usa el recinto correspondiente a $(l+1)DT$ y la cola exponencial en $lT$ del cono. Esto prueba (26).

Por el borrado de 001 §6 una marca pivotal pertenece a todo óptimo. La pérdida al borrarla es a lo sumo su amplitud previa, por contracción del máximo para alturas que difieren en norma uniforme finita. Luego (26) con un exponente mayor para incluir el conteo en la celda da
$$
 \int_0^T\sum_i\mathbb E D_{i,s}^p\,ds\le C_p T,\qquad
 \int_0^T\sum_i\mathbb E[q_i^2\mathbf1_{\{a_i>A\}}]\,ds
       \le C_p T A^{2-p}\quad(p>2).
 \tag{27}
$$
Para la segunda se aplica Jensen **antes** de Mecke y se conserva el indicador de la amplitud anterior al punto borrado. Se trata de un costo integrado con selección por el ambiente. No se usa la cola marginal como si fuera la del sitio seleccionado.

## 2. Bits independientes

Codificamos cada celda completa por una uniforme de conteo, usando cuantiles de Poisson de media uno, y una sucesión de uniformes de posición, tomando las $N_z$ primeras. Todas se codifican por bits justos independientes. En la última banda pueden sobrar marcas después de $T$. Para un bit $e$ escribimos $\Delta_e F=F(\omega)-F(\omega^e)$ con el bit invertido. Dentro de $z$ hay a lo sumo $K_z$ bits capaces de modificar la lectura $F=h_y(T)$, con $K_z$ local como el $V_z$ de §1 y con momentos uniformes de todo orden, incluso en el corte final.

Para el conteo sólo importan bits de peso mayor o igual a la distancia de la uniforme al extremo más próximo del intervalo de cuantiles. Condicionalmente a $N_z=n$ éste tiene largo $e^{-1}/n!$ y la distancia relativa al extremo más cercano tiene cola lineal cerca de cero. Así el número de tales bits está acotado por una constante más el logaritmo en base dos del inverso de la distancia, con todos los momentos tras promediar en $n$. Para las posiciones sólo importan los bits de uniformes usadas que puedan cruzar el tiempo de corte o la posición de otra marca en la celda o en las vecinas. Las actualizaciones a distancia al menos dos conmutan, pues ninguna modifica un dato que consulta la otra. Esta verificación se hace primero en caja finita y se pasa al cono. Condicionalmente a los tres conteos, la probabilidad de una distancia menor que $2^{-j}$ entre las posiciones relevantes, o al corte, es a lo sumo $C(1+N_z+N_{z^-}+N_{z^+})^2 2^{-j}$, donde $z^\pm$ son las vecinas espaciales. Se puede usar para cada posición la misma cota de profundidad binaria dada por la distancia mínima. Sumando la cola y promediando los conteos se obtiene $K_z$ con las propiedades indicadas.

Sea $F^{[z]}$ la lectura con la celda vacía. Por monotonía $F(\omega^e)\ge F^{[z]}$ si $e$ pertenece a $z$. Una disminución requiere que un óptimo elegido de $\omega$ use la celda. Vaciarla hace perder a lo sumo $N_z(1+U_z)$, pues al omitir una marca el máximo de las diferencias de perfiles se incrementa a lo sumo en su amplitud original. Las demás actualizaciones no aumentan la norma de la diferencia. Sumando las disminuciones sobre todos los bits en una misma realización y luego aplicando la simetría de la inversión y (26) con $V_z=K_z$, obtenemos para $p=1,2$
$$
                  \sum_e\mathbb E|\Delta_e h_y(T)|^p\le C T .
 \tag{28}
$$

Para una banda $J=[k,k+1)$,
$$
        \sum_i\mathbb E[F-F^{[(i,k)]}]\le\mathrm e\, j_T |J\cap[0,T]| .
 \tag{29}
$$
En efecto se interpola la intensidad de una celda de cero a uno, manteniendo lo demás. La derivada de la media es la integral en ella de la media de la inserción. Se deduce derivando la serie de Poisson de la celda, primero para la lectura truncada por arriba y luego pasando al límite en la fórmula integrada por monotonía de las diferencias truncadas. La densidad de tasa $u\in[0,1]$ en la celda completa respecto de la tasa uno es $e^{1-u}u^{N_z}\le\mathrm e$. Se usa la positividad, después (3) en la ley original. El sitio $y$ no cambia esa masa.

Sea $L=\lfloor T^{1/4}\rfloor$ y $\bar F=L^{-1}\sum_{y=0}^{L-1}h_y(T)$. Por (24), $\|\bar F-B_T\|_2\le CL$ telescopando. Las dos energías de (28) valen para $\bar F$ por Jensen. Además $\mathbb E|\Delta_e h_y(T)|\le 2\mathbb E[F-F^{[z]}]$ si $e$ está en $z$. Al trasladar los $L$ destinos al origen las celdas dan $L$ sitios distintos de una misma banda. Por (29) y (5),
$$
 \sup_e\mathbb E|\Delta_e\bar F|\le C/L,\qquad
 \sum_e(\mathbb E|\Delta_e\bar F|)^2\le C T/L .
 \tag{30}
$$

## 3. Desigualdad en el cubo y conclusión

Identifiquemos un bit con un signo simétrico. Sea $P_z$ el operador que conserva cada signo con probabilidad $z$ y lo remuestrea de forma independiente en otro caso, tomando la media. Para $0\le z\le1$ vale $\|P_z f\|_2\le\|f\|_{1+z^2}$. Incluimos el argumento. En un signo, para $1<p<2$, la segunda derivada de $\varphi(t)=(\mathbb E|a+t b\omega|^p)^{2/p}$ es al menos
$$
 2(p-1)b^2(\mathbb E|a+t b\omega|^p)^{2/p-1}
                \mathbb E |a+t b\omega|^{p-2}\ge 2(p-1)b^2.
$$
Se omitió un término no negativo y se usó Jensen. Si $a=0$ es inmediato y en ceros aislados se integra por continuidad de la primera derivada. Por paridad $\varphi(1)\ge a^2+(p-1)b^2$. Esto da la afirmación en un signo con $p=1+z^2$. Se itera usando Minkowski en el paso $\|f\|_{L_y^2 L_x^p}\le\|f\|_{L_x^p L_y^2}$, y se pasa por densidad a funciones de cuadrado integrable de una familia numerable. Los extremos siguen por continuidad.

Sea $\partial_e F$ la semidiferencia entre las secciones de signo positivo y negativo en $e$, como función de los demás bits. Por expansión en los productos de signos de subconjuntos finitos,
$$
       \operatorname{Var} F=\int_0^1\sum_e
                        \|P_{\sqrt r}\partial_e F\|_2^2\,dr .
$$
En efecto, un coeficiente de grado $k\ge1$ se cuenta al cuadrado con peso $kr^{k-1}$. Los productos son completos por aproximación mediante esperanzas condicionales en cantidades crecientes de bits. La igualdad pasa a la suma por Tonelli.

Aplicamos la desigualdad anterior con $F=\bar F$. Para $\gamma=(1-r)/(1+r)$ interpolamos entre las normas uno y dos y luego usamos Hölder en la suma. El integrando es a lo sumo
$$
 \left(\sum_e\|\partial_e\bar F\|_1^2\right)^\gamma
 \left(\sum_e\|\partial_e\bar F\|_2^2\right)^{1-\gamma}
 \le C T L^{-\gamma},
$$
por (28)–(30) y $2|\partial_e F|=|\Delta_e F|$. Como $\gamma\ge(1-r)/2$, integrar cuesta $C T/\log(1+L)$. Finalmente
$$
 \operatorname{Var} B_T\le2\operatorname{Var}\bar F+
        2\mathbb E|\bar F-B_T|^2\le C T/\log(2+T).
 \tag{31}
$$
Se usó el promedio de traslaciones en los mismos relojes. No se supuso ninguna relación de independencia entre los destinos. La rama de forma constante se trata aparte.
