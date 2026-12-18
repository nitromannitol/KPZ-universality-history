# 102 · La respuesta al separar dos grupos en equilibrio

15 de diciembre de 2026, versión 1. BD bilateral clásico con adhesión lateral en la recta entera, relojes de Poisson unitarios. Usamos 001 v2 §§1–4, 007 v2 §§1–3, 013 v2 §1, 016 v1 §1, 081 v1 §§2–3, 083 v2 §4, 085 v1 §§1–2 y 4–6, 086 v1 §§7–13, 087 v1 §4, 095 v1 introducción y 097 v1 §1. Desarrollamos revisiones/browniano.md v1 §§1–3 y las precisiones de revisiones/control_browniano.md. Antecedentes de la comparación de dos grupos, ../avances/objetivo_2/forma/comparacion.md y ../eje/avances/305_de_la_comparacion_de_contactos_a_la_curvatura_uniforme.md del 15 de diciembre, y [Fluctuations and curvature in planar first-passage percolation](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T145302Z/planar.tex), líneas 2677–2847 y 3144–3335. Aquí hay que tratar los dos sentidos de salto, la columna omitida y el traslado sobre un perfil de equilibrio.

## 1. Movimiento de un grupo

Tomamos el equilibrio minimizante de pendiente $r$ en un compacto interior $K$, y la realización en tiempos bilaterales de 095. Las fórmulas son invariantes por constantes aditivas. A fecha cero se dan dos grupos $A,B$ no vacíos de sitios enteros con premios físicos enteros $a_x,b_y$, respectivamente. Los datos y $n\ge2$ son deterministas. Pedimos
$$
  A,B\subset[-n^2,n^2],\qquad \min B-\max A\ge n^{4/5}.
$$
Las cotas de probabilidad y de error serán uniformes en esos datos y en $r$, sin pedir simultaneidad sobre datos elegidos por las marcas. Escribimos
$$
 \begin{aligned}
   F&=\max_{x\in A}(h_x(0)+a_x),&
   G&=\max_{y\in B}(h_y(0)+b_y),\\
   G^+&=\max_{y\in B}(h_{y+1}(0)+b_y),&
   X&=G-F,\qquad Y=G^+-F+r.
 \end{aligned}
 \tag{743}
$$
Por traslación de los gradientes de media $r$, $\mathbb E Y=\mathbb E X$. El desplazamiento de $B$ en una columna conserva su ley interna. La variación en la ley de la diferencia de grupos contiene información sobre sus correlaciones.

A fecha $u<0$ se leen hacia el futuro estricto los máximos $P_i,Q_i$ de los núcleos físicos desde $i$ a las etiquetas de $A,B$ más sus premios, con valor $-\infty$ en vacío. Para un precio $z\notin\mathbb Z$ clasificamos las filas con algún acceso en izquierdas si $P_i>Q_i-z$ y derechas en el caso opuesto. Por cruce todas las izquierdas preceden a las derechas, aun con filas vacías. Formamos $R(u,z)$ con la mejor oferta entre $h_i(u)+P_i$ en la primera clase y $h_{i+1}(u)+Q_i-z$ en la segunda.

Si hay dos clases escribimos $k$ para la última fila izquierda, $j=k+1$, $e=P_k$, $f=Q_j-z$. Tomamos $\Gamma_k(u,z)$ igual a la suma de los dos términos de (554) en esa interfaz, con listas $P,Q-z$. Para toda otra interfaz y si falta una clase ponemos cero. Es también cero si $j$ está vacía. En particular $\Gamma_k\ge0$. La identidad local de 085 §1 se aplica sin cambios, pues el adjunto en un sitio transmite por máximo y por ello conmuta con el máximo sobre las etiquetas con sus precios. Si falta una clase se cancelan los incrementos directos con los adjuntos, desplazando todos los índices en una unidad cuando sólo hay filas derechas.

Afirmamos para casi todo $z$ que
$$
 \int_{-\infty}^0\mathbb E\sum_k\Gamma_k(u,z)\,du
  =\mathbb E[(Y-z-r)^+-(X-z)^+]+r\mathbb P(X>z).
 \tag{744}
$$
En efecto, hasta edad $T$ la integral vale $\mathbb E[F+(Y-r-z)^+-R(-T,z)]$ por (510). Para aplicar Mecke sólo pueden contribuir las columnas de los conos futuros de todas las etiquetas y sus vecinas. A duración acotada el máximo largo posible en esos conos tiene cola factorial. Restada una altura común, todos los cambios son integrables por (72) y la independencia del perfil y el futuro en cada corte determinista. El envío a edad infinita requiere otro argumento.

## 2. Al menos una fila común y muchas casi óptimas

Sea $H_i=h_i(-T)$ y $G'=\max_i(H_{i+1}+Q_i)$ a ese corte. Pongamos $D=G'-G$ y $V$ igual a uno más el máximo de $|H_{i+1}-H_i|$ en las filas viables. Por (72) y el cono
$$
      |D|\le V,\qquad \|V\|_p\le C_p\log(2+n+T)
$$
para todo $1\le p<\infty$. Al quitar el traslado el máximo de clases da exactamente $\max(F,G-z)$. Para $X>z+2V$ todo ganador de $G'$ ganaba ya a $F$ tras descontar $z$ en su oferta ordinaria, y para $X<z-2V$ el ganador de $F$ se conserva. En la banda restante basta el coste de trasladar. Por tanto
$$
 \left|R(-T,z)-F-(X-z)^+-D\mathbf1_{\{X>z\}}\right|
       \le 2V\,\mathbf1_{\{|X-z|\le2V\}} .
 \tag{745}
$$
La cota para la longitud de la banda no tiende a cero. Vamos a probar que el miembro izquierdo se anula para todo $z\ne X$ salvo un fallo de probabilidad $\le C n^C T^{-c}$ para $T\ge (2+n)^{C_1}$.

Usamos todas las lecturas individuales de la ventana entera $[-n^2,n^2]$. Decimos que una fila es próxima si tiene déficit $\le4V$ en alguna lectura, es decir, si $H_i$ más su núcleo al sitio dista a lo sumo eso de la altura final. Basta que desde cada fila próxima haya acceso a todas las lecturas y que las diferencias de núcleos entre destinos coincidan con las de las alturas finales. En tal caso $Q_i-P_i=X$ en todas estas filas. Un ganador de $G'$ tiene déficit ordinario $\le2V$ en el destino que realiza el máximo. Si $X>z$, pertenece a la clase derecha. Una oferta izquierda que pudiese disputarle el máximo tendría déficit respecto de $F$ a lo sumo $V$, luego pertenecería también a derecha. Si $X<z$, se conserva un ganador de $F$ y cualquier contendiente derecho tendría déficit ordinario respecto de $G$ a lo sumo $V$, lo cual lo pondría a izquierda.

**Escaleras.** Por (604) hay un origen mínimo común $i$ para toda la ventana salvo probabilidad $\le C n^2T^{-2/5}$. Tomamos
$$
 m=\lceil C_2\log(2+n+T)\rceil,\quad a=m+2,\quad
 L=\lceil T^{1/10}\rceil,\quad
 H_x^{\pm,U}=H_x\pm a\lfloor (x-U)/L\rfloor
$$
con $0\le U<L$ entero. Fijemos $C_2$ para que $\mathbb P(4V>m)\le T^{-2}$. Al promediar la fase $U$ los gradientes de la escalera son estacionarios en espacio con media $r\mp a/L$. Una sola vez por signo elegimos el equilibrio de esa pendiente, acoplado en el pasado común con el original según 007 §§2–3 y ordenado con él, independiente de los relojes futuros y de la fase uniforme. Las pendientes quedan en un compacto interior ampliado.

Para la diferencia de la escalera y su comparador, los incrementos iniciales a distancia $l$ tienen cuarta norma $\le C\sqrt l+2a$ por (559) y el error del redondeo. En (534) usamos como segunda entrada el equilibrio comparador, con frecuencia de cambios de antepasado $\le\rho=CT^{-2/5}$ por (604). Recordemos la razón de que (534) admita esa entrada. En cada intervalo de destinos con el mismo antepasado mínimo de la segunda lectura, la diferencia de lecturas es máximo de dos ramas monótonas por cruce. La variación en una ventana de largo $M$ se realiza con a lo sumo $3N_{\rm c}+2$ tramos, siendo $\mathbb E N_{\rm c}\le M\rho$ para el número de cambios. La variación con ese presupuesto de tramos no crece en la evolución común. En el agotamiento en cajas de 083 §4 se aplica Hölder a los incrementos en diádicos de los datos iniciales y los indicadores de uso. Esto requiere sólo invariancia espacial conjunta y la cota de frecuencia de la segunda entrada. Aquí las da la fase promediada y el acoplamiento trasladable. Así el coste medio por gradiente después de la losa común es
$$
 \le C\!\!\sum_{l=1,2,4,\ldots}
        (l^{-1/2}+a/l)\min(1,l\rho)^{3/4}
 \le C'(\sqrt\rho+a\rho^{3/4}).
$$
Se sumó geométricamente a cada lado de $l=1/\rho$. Por orden y medias, el comparador y la base a la salida distan exactamente $a/L$ en primera media por gradiente. Usando integralidad y unión, todas las escaleras preservan los gradientes finales de la base en la ventana salvo probabilidad
$$
        C n^2\big[a/L+L(T^{-1/5}+aT^{-3/10})\big].
$$
El primer coste se pagó una sola vez por signo. El segundo incluye todas las fases.

Para una fila próxima $l>i$ usamos la escalera creciente con salto en $l$. En el destino que la hace próxima el aumento de altura es al menos el valor de la escalera en $l$ menos $m$, mayor que todo aumento posible desde filas menores. Por igualdad de los gradientes finales el aumento es el mismo en todos los destinos. En particular para el destino mínimo hay un ganador nuevo $i'\ge l$. Desde $l$ hay acceso a los dos extremos por cruce de su ruta al destino testigo con las de $i'$ al mínimo e $i$ al máximo, admitiendo la coincidencia en un extremo. El acceso a los intermedios sigue por pasos unitarios y espera. También se tiene acceso desde $i'$ a todos por cruce. Para cada destino la diferencia de núcleos respecto del mínimo es no decreciente en el origen. En $i$ es la diferencia de alturas finales y en $i'$ es a lo sumo esa misma diferencia pues $i'$ gana hacia el mínimo con la escalera. Así en $l$ hay igualdad. Si $l<i$ usamos la escalera decreciente con descenso entre $l$ y $l+1$ y el extremo máximo como referencia, invirtiendo el orden. Para $l=i$ ya hay igualdad. Las excepciones indicadas dan el fallo anunciado en (745).


## 3. Quitar la dependencia del pasado y centrar

Repetimos la lectura en la misma losa desde un equilibrio independiente al corte $-T$, obteniendo $\widehat X$. Por (604), integralidad y unión
$$
  \mathbb P(X\ne\widehat X)\le Cn^2T^{-1/5},\qquad
  \|X-\widehat X\|_p\le C_p n .
$$
La segunda cota se debe a (559) en toda la ventana una vez restada el ancla. Dados los relojes de la losa y el segundo equilibrio, $\mathbb E[D\mid\text{estos datos}]=-r$. En efecto el perfil $H_{i+1}-H_1$ tiene la ley de $H_i-H_0$ y $\mathbb E(H_1-H_0)=-r$. Al reemplazar $\mathbf1_{\{X>z\}}$ por $\mathbf1_{\{\widehat X>z\}}$ en la esperanza del producto con $D+r$, el error integrado en $z$ es a lo sumo $\mathbb E[(V+|r|)|X-\widehat X|]$. El error en (745) integrado y promediado es $\le 8\mathbb E[V^2\mathbf1_{\{\text{fallo}\}}]$. Hölder y las cotas de §2 dan en total $\le C n^C T^{-c}$, reduciendo $c>0$.

Se sigue (744) en $L^1(dz)$ y casi en todas partes por monotonía del miembro izquierdo en el horizonte. Para la integrabilidad del límite se pueden separar las diferencias con argumentos $Y-t,X-t$ de igual media descontando las partes afines en $t<0$, y el término triangular que sigue. También queda
$$
     \int_{\mathbb R}\int_{-\infty}^{-T}
                 \mathbb E\sum_k\Gamma_k(u,z)\,du\,dz
                     \le C n^C T^{-c}.
 \tag{746}
$$
Sea $H_k(u)=\int_{\mathbb R}\Gamma_k(u,z)\,dz$, letra que aquí denota la densidad de respuesta y de aquí en adelante se distinguirá de los perfiles y núcleos. Escribimos $M=\int_{-\infty}^0\mathbb E\sum_k H_k(u)\,du$. Para $\phi$ acotada y Lipschitz y $s>0$ deducimos
$$
 \begin{aligned}
 &\int_{\mathbb R}\phi(t/s)\,\mathbb E[(Y-t)^+-(X-t)^+]\,dt\\
 &=\int_{\mathbb R}\int_{-\infty}^0
          \phi((z+r)/s)\mathbb E\sum_k\Gamma_k(u,z)\,du\,dz
        -\frac{r^2}{2}\mathbb E\phi(X/s)
        +O_K\!\left(\frac{\operatorname{Lip}(\phi)}s\right),\\
 &\tfrac12\mathbb E[Y^2-X^2]=M-r^2/2 .
 \end{aligned}
 \tag{747}
$$
En efecto, al poner $t=z+r$ en (744) hay que restar la media de
$$
       (X-z-r)^+-(X-z)^++r\mathbf1_{\{X>z\}} .
$$
Para ambos signos de $r$ es un triángulo no negativo de área $r^2/2$, entre $X-r$ y $X$ en coordenada $z$. Allí $|t-X|\le|r|$. Con test constante uno la integral de la diferencia de partes positivas en esperanza es la semidiferencia de segundos momentos, como se ve separando en cero y usando la igualdad de medias.

## 4. Masa uniforme

Sea $j=k+1$. Sobre
$$
 J_k=\{P_k,Q_j>-\infty,\ P_k+Q_j>P_j+Q_k\}
$$
escribimos
$$
 \begin{aligned}
  b_i&=\max(P_i-P_k,Q_i-Q_j),\qquad
      \iota_k(i)=i+\mathbf1_{\{i>k\}},\\
  D_k&=\max_i(h_i(u)+b_i)-h_k(u),\qquad
  D'_k=\max_i(h_{\iota_k(i)}(u)+b_i)-h_k(u),\\
  \Lambda(E)&=\int_{-\infty}^0\mathbb E
                \sum_k\mathbf1_{J_k}\mathbf1_{E(k,u)}\,du .
 \end{aligned}
$$
Con $w$ de (575) tenemos $\Lambda(D_k\le l)\le C w(l+1)$ para $l\ge0$. En (574) los premios son enteros y los dos grupos están separados a igual tiempo, de modo que con peso uno $\mathfrak C=\mathfrak M=1$.

Justificamos la aplicación del retroceso de 085 §5 en equilibrio. Sea $B_k^*(u)$ la envolvente de allí con tolerancia $\gamma>0$ pequeña fija y $\Phi(x)=\exp(x/\log^{20}(C_*+x))$. En una integral truncada a edad $T$ ponemos
$$
 \mathcal A_*=1+\sup_{l\ge0}\frac{\Lambda_T(\mathbf1_{\{D'_k\le l\}}\Phi(B_k^*(u)))}{w(l+1)},\qquad
 \mathcal A=1+\sup_{l\ge0}\frac{\Lambda_T(D'_k\le l)}{w(l+1)},
$$
extendiendo $\Lambda_T$ a funciones positivas. Son finitos por independencia a corte fijo, los conos y (72).

La prueba de (581) usa que al retirar $L$ unidades de edades anteriores a $u$ el máximo no crece, y que el coste en la fila de referencia $k$ se acota por el largo de las listas y la envolvente en $k$ a $u-L$. Ambas condiciones valen para $D'_k$ porque $\iota_k(k)=k$ y todas las alturas crecen. Los mismos precios, $J_k$ y $\iota_k$ se conservan. Para la integración, $h(u-L)$ anclado tiene la misma ley que $h(u)$ anclado, independiente del futuro estricto de $u$, sin coste de borde. Así un fallo de probabilidad condicional $\le\delta$ dados esos dos extremos cuesta con $D'_k\le l$ a lo sumo $C \mathcal A_* w(l+1)w(CL)\sqrt\delta$. Los testigos de (582), que sólo usan comparaciones de rectas en horizontes finitos y el límite (39), dan por lo mismo
$$
 \Lambda_T(D'_k\le l,\ B_k^*(u-a)>x)
             \le C \mathcal A_* w(l+1)w(C(1+a))e^{-cx},
        \qquad a,x\ge0 .
 \tag{748}
$$
En particular al integrar con $\Phi'$ a $a=0$ se absorbe la cola sobre un umbral constante y queda $\mathcal A_*\le C \mathcal A$.

En el perfil de $u-L$ sea $i$ el menor ganador ordinario con los mismos precios $b$. Si $i\le k$, su oferta se conserva o mejora al usar el perfil trasladado de $u$. Si $i>k$, basta una marca en $i+1$ en esas $L$ unidades. El índice está determinado por la información de los extremos, de modo que el fallo condicional cuesta a lo sumo $e^{-L}$. Exigimos además $B_k^*(u-L)\le L$ y largo máximo al llegar a $k$ de a lo sumo $C_0 L$. En éxito $D'_k\le l$ implica $D_k\le l+C L$ al evaluar sobre el perfil anterior. Por (575), (748) y el retroceso para los otros dos fallos,
$$
              \mathcal A\le C_L+C \mathcal A w(C L)e^{-cL}.
$$
Fijando $L$ grande resulta $\mathcal A_*\le C$ independientemente del horizonte y las listas.

Por (554)–(555) una contribución exige $J_k$. Si $V_k$ es uno más el máximo de los módulos de los gradientes en las aristas de $[k-1,k+3]$, en ella se tiene
$$
    \Gamma_k+|z-(Q_j-P_k)|+D'_k\le C V_k .
$$
Para el déficit se usó que normalizar por $e$ en ambas ofertas en vez de $e,f$ cuesta a lo sumo $|e-f|$. De aquí $H_k\le C V_k^2$. Como $V_k\le C(1+B_k^*(u))$, (748) sumada en clases unitarias da
$$
                M\le\sum_{l\ge1} C(l+1)^2 w(C(l+1))e^{-cl}\le C' .
 \tag{749}
$$
Primero se hizo la cuenta a horizonte finito y luego se agotó por monotonía.

## 5. La ley de la separación y los recortes

En el ambiente sin punto impuesto sea $\Pi_k(u)$ la suma de los dos indicadores obtenidos al imponer una marca en $k$ o en $j=k+1$ a tiempo $u$ y exigir la separación de 097 §1 en esa marca con posiciones $k,j$ en la cara posterior. Elegimos en ambos grupos los óptimos mínimos. Los prefijos óptimos hacia un sitio coinciden por consistencia. La coalescencia a alguna edad finita sigue de (604) en el intervalo de destinos. Hay entonces una única separación, que por pasos unitarios es de la forma indicada. Por Mecke
$$
      \int_{-\infty}^0\mathbb E\sum_k\Pi_k(u)\,du=1 .
 \tag{750}
$$
Si $\Pi_k>0$, tras imponer la marca, $k$ gana a $j$ en el primer grupo y $j$ gana estrictamente a $k$ en el segundo. Sumando resulta $J_k$. Por tanto para cualquiera de las dos medidas el intervalo $(Q_k-P_k,Q_j-P_j)$ tiene longitud al menos uno, con posibles extremos infinitos.

Para $D_0$ fijo suficientemente grande y luego $C_0$ fijo suficientemente grande, el recorte
$$
 n^{2/3}\le -u\le n^{D_0},\qquad |k|\le n^{D_0+2},
 \qquad h=C_0\log n
$$
pierde masa $\le n^{-4}$ de $H+\Pi$, incluyendo en el recorte la exigencia de que todos los gradientes viables y los de sus tres vecinas a cada lado tengan módulo $\le h/C_1'$ para una constante grande fijada de antemano. En efecto (746) y la probabilidad de falta de antepasado común por (604) controlan el extremo antiguo. Para el extremo reciente $J_k$ requiere dos accesos desde vecinos a distancia terminal al menos $n^{4/5}$. El cono da cola factorial también al sumar sobre los sitios, pues la cantidad de posibles $k$ se acota por los tamaños de los conos. Los sitios lejanos se tratan igual. A corte fijo la cota $H_k\le C V_k^2$ y (72) permiten aplicar Hölder y unión a la condición de gradientes sobre un volumen de coste polinómico. Es importante que la condición se integre en el corte, sin suponer la misma ley de gradientes a un corte elegido por la separación.

En el recorte, tanto con $H_k>0$ como con $\Pi_k>0$, tenemos
$$
 \begin{gathered}
  H_k\le C h^2,\qquad D_k=\max(F-P_k,G-Q_j)-h_k(u)\le h,\\
  0\le F-h_k(u)-P_k\le h,\qquad
  0\le G-h_j(u)-Q_j\le h,\qquad
  |z-X|\le h\quad\text{si }\Gamma_k(u,z)>0 .
 \end{gathered}
 \tag{751}
$$
Para $H_k$ se comparan las ofertas trasladadas con las ordinarias, con error a lo sumo $h/C_1'$ por fila, y se usa (555). Para $\Pi_k$ la inserción incrementa una altura en a lo sumo $1+h/C_1'$, y los valores tras ella dominan los valores sin punto. El argumento da cualquier múltiplo fijo pequeño de $h$ en los errores aumentando $C_1'$ antes de $C_0$.
