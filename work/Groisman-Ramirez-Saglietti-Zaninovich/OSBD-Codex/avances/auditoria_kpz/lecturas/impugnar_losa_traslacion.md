# Trasladar una losa sin exponer las líneas elegidas

Lectura adversarial de N361, N364 y la revisión N371. Santiago de Chile, 15 de diciembre de 2026. Revisión interna independiente desde los enunciados, los cálculos de estas piezas y las fuentes primarias. El último apartado identifica las versiones locales. Las referencias a líneas de N364 se mantienen en N371.

**Dictamen.** Verifico (Traslación) para la hoja, (TV del paisaje) en un compacto con losa común incluso junto con los dos exteriores enteros, (Altura condicional) en la formulación integrada y (Barreras mixtas) para todo compacto interior. La variación total se normaliza entre cero y uno. La consecuencia (Rectángulos mixtos) a densidad fija es válida tomando N348 como premisa. En N364 había una remisión a un corolario cuya prueba impresa tiene un desfase de una unidad. Comprobé directamente el cálculo de N371 que evita esa remisión. No subsiste allí una objeción matemática.

En §1 doy una refutación de la extensión del enunciado de variación total a compactos arbitrarios. En §9 separo una variante sobre medibilidad, que no es necesaria para los enunciados revisados.

## 1. El caso extremo de una composición completa

Para $M>0$, tómese el compacto formado por las consultas
$$
 (0,0;z,1),\quad (z,1;0,2)\quad (|z|\le M),\qquad (0,0;0,2).
$$
Para una realización continua $h$ en ese compacto sea
$$
 F(h)=h(0,0;0,2)-
       \max_{|z|\le M}\bigl[h(0,0;z,1)+h(z,1;0,2)\bigr].
$$
Por composición, $F(R)\ge0$ casi seguramente y $p_M=\mathbb P(F(R)=0)\to1$ cuando $M\to\infty$, pues el máximo de la composición se alcanza en la recta. Esto usa [Dauvergne, Ortmann y Virág, v7, DOV, definición 10.1 y lema 10.8](https://arxiv.org/pdf/1812.00309v7#page=54). En cambio $F(R+\delta)=F(R)-\delta$. Para cualquier $\delta>0$, el ensayo $F<0$ da distancia de variación total al menos $p_M$. Basta un único $M$ con $p_M>0$. Por tanto la hipótesis de losa común no se puede suprimir en general. El argumento de grupos para barreras mixtas sólo suma probabilidades de franjas, operación compatible con este ejemplo.

## 2. Diccionario exacto de la hoja finita

**N361, 24–54.** Una traslación espacial común permite tomar el comienzo en $[x_0,X]$ con $x_0>0$, por [DOV, definición 1.2 y teorema 1.3](https://arxiv.org/pdf/1812.00309v7#page=4). Fijados el rectángulo y $a=Y_0-1,\ b=Y+1$, se exige $0<\bar x_0\le\bar X<\hat a$ con $\bar x=2xn^{-1/3}$ y $\hat z=1+2zn^{-1/3}$. La elección es posible antes de estimar las probabilidades. Por [DOV, proposición 4.1](https://arxiv.org/pdf/1812.00309v7#page=23), con una sola pareja y abscisa inicial no negativa, el valor de paso a través de los movimientos originales es el mismo que en sus líneas ordenadas $W$. La igualdad es para todas las parejas de esta caja. Las constantes de centrado de N361.34–36 corresponden a la expansión
$$
 2\sqrt{n(1+2(y-x)n^{-1/3})}
 =2\sqrt n+2(y-x)n^{1/6}-(y-x)^2 n^{-1/6}+O_D(n^{-1/2}).
$$
La convergencia de la hoja en ley uniforme viene del teorema 1.3. Para las primeras líneas se usa [DOV, teorema 2.1](https://arxiv.org/pdf/1812.00309v7#page=15), donde la línea límite $\mathcal A_i$ ya contiene la parábola y $\mathcal A_i(z)+z^2$ es estacionaria.

Verifiqué la orientación de la transformación de Dyson en [O'Connell y Yor, (2)–(8)](https://maths.ucd.ie/~noconnell/pubs/oy02.pdf#page=3) y [DOV, (17)–(18)](https://arxiv.org/pdf/1812.00309v7#page=22). Para $f(0)=g(0)=0$ sea $m(t)=\min_{s\le t}(f(s)-g(s))$. El par de DOV es $(f-m,g+m)$ y el de O'Connell y Yor está en el orden contrario. Al aplicar sucesivamente las posiciones $1,\ldots,n-1$, la coordenada de la derecha en cada paso acumula el ínfimo iterado de (7). Las restantes son la lista a la que se aplica la recursión en (8). Repetir en las primeras $n-1$ posiciones y continuar da el orden inverso de la lista de O'Connell y Yor. La palabra de transposiciones tiene longitud $n(n-1)/2$ e invierte las posiciones. Si se escribe la composición de operadores en sentido contrario, la palabra invertida también es reducida para esa permutación.

En una ventana física $[u_0,v_0]=[\bar x_0,\hat b]$, la densidad de entrada en $u_0>0$ respecto de la gaussiana libre es proporcional a $\Delta^2$ en la cámara. La transformación de Doob en el trayecto multiplica por $\Delta(W(v_0))/\Delta(W(u_0))$ y por la supervivencia en la cámara. En orden decreciente resulta el peso de N361.44–47, con $\Delta(z)=\prod_{i<j}(z_i-z_j)$. La fuente es [O'Connell y Yor, teorema 7 y (34)–(37)](https://maths.ucd.ie/~noconnell/pubs/oy02.pdf#page=9). Este cálculo evita usar la descripción de aproximación inicial de DOV p. 14 con el signo del orden cambiado.

## 3. Cotas gaussianas y precio de un camino en las líneas libres

**N361, 56–74.** En una malla de tiempos que contiene los dos extremos, la restricción de orden en los tiempos de la malla y los factores de los dos extremos dan un peso logcóncavo $w$. Las diferencias entre coordenadas en cada factor son positivas en la cámara y ésta es convexa. La ley libre tiene densidad gaussiana $p$. Para el funcional lineal $U$ de los valores de la malla, sea $v$ su vector de covarianzas con las coordenadas y $s^2$ su varianza en la ley libre. Completar cuadrados da
$$
 \log\mathbb E_w e^{\lambda U}-\lambda^2s^2/2
  =\log\int p(z-\lambda v)w(z)\,dz-\log\int p(z)w(z)\,dz.
$$
El integrando es logcóncavo conjuntamente. El argumento unidimensional de N361.72 se aplica a las secciones de masa positiva por continuidad interior y transporte creciente. Al integrar la sección intermedia se obtiene el factor de jacobiano $\ge(T')^\alpha$ por la media aritmética y geométrica. Multiplicado por $p_0^{1-\alpha}p_1(T)^\alpha$ da exactamente $p_0(m_1/m_0)^\alpha$. La iteración da concavidad del lado derecho y la tangente en cero la cota subgaussiana centrada. Los productos de Vandermonde y las exponenciales lineales son integrables en la ley libre. Refinando las mallas, la diferencia entre orden débil continuo y estricto es nula. Una diferencia de dos brownianos que toca cero en el interior cruza inmediatamente casi seguramente y los extremos tienen densidad. La normalización límite es positiva por $u_0>0$ y supervivencia con probabilidad positiva. Esto prueba (Lineal).

**N371, 30–39.** La transformación de tiempo y altura multiplica la varianza libre por $n^{1/3}2n^{-1/3}=2$ en la variable $z$. Restar o agregar funciones deterministas no cambia la desigualdad centrada. Para una combinación fija de incrementos de $A_i^n(z)+z^2$ hay tensión por DOV 2.1. La combinación centrada está acotada en probabilidad uniformemente por (Lineal). Tomar dos intervalos de probabilidad mayor que $3/4$ para ambas variables acota también el valor absoluto de la media, por intersección. Hay entonces integrabilidad uniforme y las medias convergen. La integrabilidad de las alturas compensadas límite se obtiene para índices grandes del [lema 5.1(i) de Dauvergne y Virág, v4, DV](https://arxiv.org/pdf/1812.00311v4#page=23) y para los iniciales por orden entre la primera línea integrable y una suficientemente profunda. Por estacionariedad la combinación límite tiene media cero. Se pasa en Laplace truncando las exponenciales por arriba y retirando el truncamiento. Sólo intervienen tiempos y coeficientes deterministas y listas finitas en cada aplicación.

**N371, 42–59.** En longitud $l$, un camino a tiempos de salto deterministas $t=(t_1,\ldots,t_{k-1})$ utiliza exactamente una línea en cada instante salvo extremos de medida cero. En el cálculo de varianza libre de $U(t)$ eso cuesta $2l$. Para dos caminos los coeficientes difieren sólo en un conjunto de longitud $\le\sum |t_i-t'_i|$. En cada instante de discrepancia hay dos coeficientes de módulo uno en líneas distintas. Así la varianza libre de la diferencia es $\le4\sum |t_i-t'_i|$. Los caminos aleatorios ganadores no son datos de esta desigualdad.

La malla de $k2^j$ intervalos tiene $k2^j+1$ nodos y admite $\binom{k2^j+k-1}{k-1}$ vectores con repeticiones, a lo sumo $(C_0 2^j)^k$. El redondeo hacia abajo es compatible entre niveles también en el extremo derecho. Al pasar al padre la suma de cambios de tiempos es $\le l2^{-j}$ para $j\ge1$. Vale el mayorante de varianza libre $8l2^{-j}$ incluyendo la comparación con cero en $j=0$. Con $w\ge k$ la suma de probabilidades para los umbrales $A\sqrt{wl(j+1)}\,2^{-j/2}$ es a lo sumo
$$
 \sum_{j\ge0}\exp\{k(\log C_0+j\log2)-A^2w(j+1)/16\}\le C e^{-cw}
$$
a $A$ absoluto grande. La suma de umbrales es $O(\sqrt{wl})$. Continuidad y una ampliación estricta del umbral dan (Paso) con $\ge$, incluso para $k=1$. La malla inicial depende de $k$, lo cual evita perder $\log k$ en el ancho crítico.

## 4. Exponentes y signos en la profundidad

**N361, 76–115 y N371, 62–113.** Los [lemas 3.5–3.6 de DOV](https://arxiv.org/pdf/1812.00309v7#page=19) ordenan los óptimos más a la derecha por índice de línea, en el intervalo común y al aumentar cualquiera de las dos abscisas extremas. También se ve sin unicidad de óptimos. El mínimo y máximo puntuales de dos perfiles de índices no crecientes conservan la suma de valores recorridos y resuelven los dos problemas ordenados. El elemento máximo a extremos iguales se obtiene por compacidad de los tiempos de salto y cierre por máximo. Cada tiempo extremo de salto es medible pues imponer que sea al menos $t$ es una restricción cerrada sobre el simplex y se compara el valor restringido con el valor libre. Las igualdades en el instante de corte se leen por derecha, o pasando al límite de tiempos decrecientes.

Si el extremo $(X,Y)$ ocupa un índice $K_n>k$ en $\hat a$, después debe pasar por $k$, incluso si la duración en esa línea es cero. Al pasar por $(\hat z,k)$ hay igualdad $S_n(X,Y)=F_k^n(X,z)+G_k^n(z,Y)$. Prolongar por $k$ cancela el cambio de $W_k$ en $F$ y comenzar antes en $k$ lo cancela en $G$. De aquí
$$
 S_n(X,Y)\le F_k^n(X,Y)+G_k^n(a,Y).
$$
Para N361 se usa además $G_k^n(a,Y)\le S_n(X',Y)-F_k^n(X',a)$, $X'>X$. La convención de [DOV, (32) y proposición 6.1](https://arxiv.org/pdf/1812.00309v7#page=30) es sumabilidad en $k$ de los límites superiores en $n$ de los fallos a tolerancia fija en unidades de $\sqrt k$. Los términos principales de $F_k^n(X',a)-F_k^n(X,Y)$ difieren en $2\sqrt{2k}(\sqrt{X'}-\sqrt X)+O(1)$. La diferencia de los $S_n$ converge en ley, con cuarto momento del límite finito por las marginales. Su cola límite superior en $c\sqrt k$ es $O(k^{-2})$. Esto prueba la profundidad sumable de N361 sin permutar el límite con una suma infinita.

Para N371 se toma $X=Y=2D+1$ y $a=0$, con $D\ge1$. A $D,k$ fijos el [lema 6.2 de DOV, (33)–(36)](https://arxiv.org/pdf/1812.00309v7#page=30) da
$$
 F_k^n(X,Y)-2XY\ \Rightarrow\
 \mathcal A[(0,k)\to(X,1)]=M_k(0,X)-X^2.
$$
En efecto el paso desde $-Y$ a $X-Y$ en las líneas parabólicas tiene compensación $-(X-Y)^2+Y^2=2XY-X^2$. Para $G$ vale la igualdad finita $A_k^n(a)+A^n[(a,k)\to(Y,1)]$ porque los términos afines de todos los tramos suman $-2(Y-a)n^{1/3}$. Su límite es
$$
 B_k(a)-a^2 + M_k(a,Y-a)-(Y^2-a^2)
 = B_k(a) + M_k(a,Y-a)-Y^2 .
$$
Se usa continuidad de la suma máxima para $k$ fijo, con variación $\le2k$ veces el supremo de los cambios de líneas. Por DOV 1.2, 1.3 y [2.3](https://arxiv.org/pdf/1812.00309v7#page=15), el límite de $S_n(X,Y)$ tiene ley $\xi-(X-Y)^2$ para $\xi$ GUE. Los tres límites sólo necesitan convergencia marginal.

**Corrección en la fuente y su alcance.** N364.100–104 usaba DV 5.3. En [DV v4, (43), p. 24](https://arxiv.org/pdf/1812.00311v4#page=24), la equivalencia con más de $k$ puntos falla si hay exactamente $k$ en el intervalo y ninguno en el borde. N371 usa en cambio [DV v4, lema 5.2, p. 23](https://arxiv.org/pdf/1812.00311v4#page=23). Con $\kappa=(3\pi/2)^{2/3}$ y $y=\kappa k^{2/3}/2$, $B_k(0)\ge-y$ equivale exactamente a $N_y\ge k$ por el intervalo cerrado $[-y,\infty)$. El centro de la cota de $N_y$ vale $2^{-3/2}k$. La desviación mínima $(1-2^{-3/2})k$ supera la condición logarítmica del lema y la probabilidad es $\le C e^{-ck}$. Esta prueba verifica la conclusión usada por N364 y la sustitución de las líneas 39, 100 y 104 en N371.

Sea $h=\kappa k^{2/3}/8$. Ambos pasos compensados tienen longitud $\le3D$, luego $C\sqrt{3kD}\le h$ para $k\ge C_1D^3$ al escoger $C_1$ suficientemente grande. Sus colas a nivel $h$ satisfacen (Paso) con $w=k$. El evento $B_k(0)+M_k(0,Y)\ge-3h$ exige $B_k(0)\ge-4h$ o $M_k(0,Y)\ge h$. La cola de $\xi\le-h$ cuesta $Ce^{-c h^3}$, usando si hace falta el umbral estricto $-h/2$. Por Portmanteau en semirrectas cerradas y unión, salvo probabilidad de límite superior $\le Ce^{-ck}$, la suma de los techos de $F,G$ es $-(X-Y)^2-2h$ y el piso de $S_n$ es $-(X-Y)^2-h$. Esto excluye $K_n>k$.

Para $m$ fijo se suman los términos $((k+1)^p-k^p)\mathbb P(K_n>k)$ hasta $m-1$. Hasta $C_1D^3$ se paga uno y en el resto la cota exponencial al tomar límites superiores. Resulta $\sup_m\limsup_n\mathbb E(K_n\wedge m)^p\le C_pD^{3p}$. Una cota de $\limsup_n\mathbb E K_n^p$ no se deduce así ni se usa.


## 5. Cambio de ley con índice elegido por el campo

**N361, 118–184 y N371, 115–144.** Para $f$ no negativa, no decreciente y lineal por tramos, la rampa $\psi$ tiene $\psi(a)=\psi(b)=0$, se mantiene no negativa y crece hasta $Y$ en sentido débil. Como todas las partidas son anteriores a $\hat a$, el aumento de precio a lo largo de un camino es la integral de $\psi'$ sobre los tiempos en que está en las líneas $1,\dots,k$, en coordenadas $z$. Los saltos de índice no contribuyen. El aumento es a lo sumo $f(y)$ y alcanza ese valor si se está en las primeras $k$ líneas desde $\hat a$ hasta la llegada. La rampa descendente queda después de todas las consultas.

En $\{K_n=k\}$ esa igualdad vale para el óptimo más a la derecha de cada pareja y para **todos** los óptimos de la pareja extrema, por §4. Ningún camino inicialmente subóptimo de la pareja extrema puede ganar el empate porque su aumento está acotado por el de los óptimos. El conjunto de sus óptimos queda idéntico, aun cuando varios tiempos de salto coincidan exactamente con el corte. Por tanto $K_n(\Theta_k W)=k$ en esa pieza. La traslación conserva el orden estricto de todas las líneas y los valores en los extremos de la ventana física. Es inyectiva en cada pieza y las imágenes de piezas diferentes son disjuntas. La elección por todo el campo no requiere que $K_n$ sea un tiempo de parada.

Para un intervalo de la partición de $\psi$ de longitud $l$ y pendiente $p$, el incremento gaussiano libre $x$ en las unidades de altura $n^{1/6}$ tiene varianza $2l$. El cociente entre la densidad en $x+pl$ y la densidad en $x$ es $\exp(-px/2-p^2l/4)$. El puente residual no se modifica. La contribución del centrado afín se anula al sumar porque $\int\psi'=0$. El peso de orden de Dyson queda fijo en cada pareja punto–imagen de la cámara. Así, con $\eta=\|\psi'\|_2$,
$$
 \mathbb P(W\in\Theta_k B)=
 \mathbb E\left[\mathbf1_{\{W\in B\}}\exp(-V_k-k\eta^2/4)\right],
 \qquad V_k=\tfrac12\sum_{i=1}^k\int\psi'\,dA_i^n
$$
para conjuntos de líneas ordenadas. Es el costo de la **imagen** de $B$. La misma fórmula vale en una ventana positiva mayor porque la rampa es nula fuera de la anterior, y por agotamiento y clase monótona si se observa el proceso entero. La variable exterior independiente $O$ se incorpora por producto.

En la ley libre la varianza de $V_k$ es $k\eta^2/2$. Para la ley de Dyson se resta su media. Si $m_i=\mathbb E W_i(1)$, por escala, simetría con negación e inversión de índices y [DOV 2.5](https://arxiv.org/pdf/1812.00309v7#page=16) se tiene $\max_i|m_i|\le C\sqrt n$. Entonces
$$
 (\mathbb E A_i^n)''(z)=-m_i n^{-1/2}(1+2zn^{-1/3})^{-3/2}.
$$
En la ventana fija de N361 el módulo está acotado para $n$ grande y se anula el término constante de la primera derivada al integrar contra $\psi'$. Esto da $|\mathbb E V_k|\le C_D k\eta$. En N371 se usa $z\ge0$ y $\int|\psi'|=2\delta$, con longitud de la ventana $O(D)$. Sale $|\mathbb E V_k|\le CDk\delta$ con constante absoluta.

Para $\eta>0$ sea $U_n=\max_{1\le k\le n}((V_k-\mathbb E V_k)/\eta-k)^+$. Por (Lineal),
$$
 \mathbb P(U_n>t)\le\sum_{k=1}^\infty e^{-(t+k)^2/k}
                         \le C e^{-2t}.
$$
El caso $\eta=0$ es la identidad. La estimación simultánea evita sustituir sin justificación la media a índice fijo por una media condicionada en $K_n=k$. Para N371, $\eta=\sqrt2\delta$ y $0<\delta\le1$, por tanto $V_k+k\eta^2/4\le C\delta(Dk+U_n)$ para todos los $k$.

Para $0\le g\le1$ medible se restringe la integral de $\mathbf1_{E_n}g(Z_n,O)$ a las imágenes disjuntas de $E_n\cap\{K_n=k\}$ con $k\le m$. La inclusión de cada imagen en $E_n$ basta. Por la fórmula de imagen la integral original es al menos
$$
 \mathbb E\left[\mathbf1_{E_n,K_n\le m}
 g(Z_n+d_\delta,O)e^{-V_{K_n}-K_n\eta^2/4}\right].
$$
Restar de la esperanza del test desplazado, acotar $(1-e^{-x})^+\le x^+$ y usar Cauchy sobre $E_n$ da
$$
 \mathbb P(K_n>m)+
 C\delta\sqrt{\mathbb P(E_n)}
                  \bigl(D\|K_n\wedge m\|_2+\|U_n\|_2\bigr).
$$
El test $1-g$ da la dirección inversa porque el peso inicial es el mismo $\mathbf1_{E_n}$ en ambas esperanzas. La prueba no identifica la ley del campo dada la selección ni exige que el cambio cubra toda la cámara. En el suceso seguro, la cota límite para un cuadrado de radio $D$ es $CD^4\delta$.

En N361 basta la primera norma truncada del índice para el suceso seguro. Se toma $n\to\infty$ a $m$ fijo para cada test continuo y luego $m\to\infty$. Para $\eta>1$ basta el techo uno. Para una función lineal por tramos general se separan las partes positiva y negativa del valor en $Y_0$ y las de su derivada. Las dos funciones resultantes son crecientes y no negativas, con suma de supremos acotada por $|f(Y_0)|+|Y-Y_0|^{1/2}\|f'\|_2$. Se usa invariancia de la distancia por traslación común y se aproxima por interpolación sin aumentar la norma de la derivada. Si $Y=Y_0$ basta una constante. La simetría de intercambio con cambio de signos y la estacionariedad de la hoja compensada vienen de [DOV, lema 10.2](https://arxiv.org/pdf/1812.00309v7#page=54). Así se verifica la otra cara y el costo independiente del centro para rectángulos de tamaño fijo, pues al quitar la compensación queda un cambio determinista común a ambas leyes.


## 6. El exterior completo y los recortes de la composición

**N371, 147–205.** Escribo $u<v$ para los cortes macroscópicos y $d=v-u$. El par $O$ consta de dos restricciones del paisaje a dominios localmente compactos, separables y con agotamiento compacto. Las topologías de convergencia uniforme sobre compactos dan espacios polacos de funciones y las evaluaciones en conjuntos densos numerables generan la información. Para cualquier familia finita de lecturas exteriores se particiona el tiempo por sus extremos y por $u,v$. Cada lectura es función de las hojas de los subintervalos correspondientes por composición, tomando si se quiere supremos sobre posiciones racionales por continuidad. [DOV, definición 10.1, pp. 53–54](https://arxiv.org/pdf/1812.00309v7#page=54) da independencia de la hoja central respecto a las de esas otras partes, aun cuando las lecturas exteriores originales se solapen entre sí. Pasando a la familia numerable se obtiene independencia del par $O$ completo.

La composición simultánea vale por [DOV, lema 10.8](https://arxiv.org/pdf/1812.00309v7#page=60). La cota global de crecimiento usada en N361.221 y N371.158 está explícita en [DOV, corolario 10.7](https://arxiv.org/pdf/1812.00309v7#page=59). También se deduce de la proposición 10.6 allí citada. Para $b=2^j$ el multiplicador $C_b$ tiene cola $\le c b^{12}e^{-dm^{3/2}}$. Por unión, $\sup_{j\ge1} C_{2^j}/(1+j)^{2/3}$ tiene momentos de todos los órdenes, tomando primero el parámetro de cola grande. A duraciones entre dos constantes positivas los demás logaritmos cuestan $O((1+j)^{4/3})$. Se elige el primer radio diádico que contenga el argumento, de modo que los factores logarítmicos totales se absorban en $C(1+|p|+|r|)^{1/4}$.

En la suma $H(q,p,r)$ las parábolas de las dos piezas exteriores son $-(p-x)^2/(u-s)$ y $-(y-r)^2/(t-v)$. Por los extremos acotados y el margen temporal su suma es $\le-c(p^2+r^2)+C$. La del centro es $-(p-r)^2/d\le0$. Por tanto si $b_*=\max(|p|,|r|)\ge D\ge1$ y se alcanza el valor del competidor $(0,0)$, el multiplicador aleatorio de todos los órdenes cumple $U\ge c' b_*^{7/4}$. Esto da $C_M D^{-M}$ para todo $M$, simultáneamente en las consultas. Es una probabilidad **antes** de condicionar en los exteriores. También da igualdad $Z_D=R|_{\mathcal K}$ para todo $D$ suficientemente grande en cada realización fuera de un nulo.

Para comparar los recortes $D,2D$ se toma **una sola** hoja finita independiente de $O$ en el cuadrado de radio $D_*=\max(2Dd^{-2/3},1)$, evaluada en $(pd^{-2/3},rd^{-2/3})$ con factor $d^{1/3}$. La ley límite es la hoja del intervalo central por DOV 10.1. Ambas maximizaciones son continuas en los datos sobre esos compactos. La condición de que en el anillo cerrado $D\le\max(|p|,|r|)\le2D$ se alcance al menos el valor en cero para algún $q$ es cerrada, al maximizar una diferencia continua en compacto. Portmanteau da $\limsup_n\mathbb P(E_n)\le C_M D^{-M}$.

Fuera de $E_n$ las dos observaciones coinciden. En cada pieza $K_n=k$ la rampa de altura $\delta d^{-1/3}$ cambia cada puntaje de la composición en $\delta$ y preserva $E_n$ exactamente. Se emplea $0<\delta\le d^{1/3}$. Aplicar el costo de §5 dos veces en ese suceso controla $I_{2D}-I_D$. En la izquierda se pasa a la ley límite en los **cuatro tests sin indicadores**, con $D,\delta$ y test continuo fijos. A la derecha se toma límite superior en $n$ a $m$ fijo y luego $m\to\infty$. La cola de $K_n$ desaparece y su segunda norma truncada cuesta $O(D_*^3)$. Se obtiene
$$
 |I_{2D}-I_D|\le C_{\mathcal K,M}\delta D^{4-M/2}.
$$
No interviene la continuidad de un argmáximo ni se exige que un empate en el anillo sea nulo. Para $I_1$ basta el suceso seguro. Con $M=12$ la suma en $D=2^j$ converge. La estabilización permite pasar al campo entero. Por regularidad de las probabilidades en los espacios polacos, los tests continuos entre cero y uno determinan la variación total. Para $\delta<0$ basta la invariancia por una traslación común y para $|\delta|>d^{1/3}$ el techo uno. El resultado incluye observar $O$ en el mismo test.

## 7. Altura condicional y mezcla de restricciones

**N371, 208–233.** Sea $X=R(q_0)$ y $Y=(R|_{\mathcal K}-X,O)$. Trasladar todas las consultas suma la constante a $X$ y mantiene $Y$. Para una familia finita de tests $\phi_j\in C_c^1(\mathbb R)$ de módulo $\le1$, toda selección medible $j(Y)$ tiene
$$
 \mathbb E[\phi_{j(Y)}(X+\delta)-\phi_{j(Y)}(X)]
 \le 2C_{\mathcal K}\delta .
$$
El dos se debe a la normalización de la variación total. Dividir por $\delta>0$ y derivar por convergencia dominada es válido por la lista finita. Se selecciona el primer índice de máxima integral de $\phi'_j$ en la ley condicional $\mu_Y$. Una familia numerable densa en norma de función y derivada por intervalos fijos de soporte, incluyendo cero, basta para el supremo. Por monotonía $\mathbb E D(\mu_Y)\le2C_{\mathcal K}$.

Para cada $\mu$ con $D(\mu)<\infty$, convolucionar con un núcleo liso, compacto, positivo y de integral uno da una densidad $f_\epsilon$. Por dualidad con tests compactos de módulo uno y convolución adjunta, $\int|f_\epsilon'|\le D(\mu)$. La densidad tiende a cero en los dos infinitos, de modo que dos recorridos desde el máximo cuestan al menos $2\|f_\epsilon\|_\infty$. Al pasar a la identidad contra tests positivos se tiene $\mu\le D(\mu)\,dx/2$. Para la densidad resultante la variación distribucional es $D(\mu)$ por definición. Se puede tomar una versión medible en ambos argumentos por cocientes en los intervalos diádicos. Así
$$
 \mathbb E\,\operatorname{VarTot}(f_Y)\le2C_{\mathcal K},
 \qquad \mathbb E\,\|f_Y\|_\infty\le C_{\mathcal K}.
$$
La conclusión controla una media. Sería un exceso pedir la misma cota para cada realización exterior por el solo hecho de acoplar las leyes conjuntas.

Sin losa común hay un recubrimiento finito de $\mathcal K$ por compactos con losa común, cerrando vecindades pequeñas dentro del margen de tiempo y tomando intersección con $\mathcal K$. Se agrupa por caja y signo. Cuando los niveles están acotados inferiormente el supremo en cada grupo es una función 1-Lipschitz del campo y se escribe como $\pm X$ más una función de $Y$. El gráfico de consultas, signos y niveles admite un subconjunto numerable denso aun si se dio como una familia arbitraria. La misma ley condicional controla todo intervalo de longitud $\eta$ a costo medio $C\eta$. Si los niveles carecen de cota inferior, el supremo sobre el campo continuo es infinito. El máximo entre grupos finitos cae en el intervalo sólo si algún grupo cae allí. Esto prueba (Barreras mixtas).

La distinción entre $<$ y $\le$ para la decisión simultánea requiere únicamente que sea nulo el evento **supremo igual al umbral**. Que alguna consulta aislada empate dentro de una familia no numerable no se deduce nulo. Por ejemplo por continuidad, si $\mathcal A_1(0)>0$ y $\mathcal A_1(M)<0$, hay un cero entre ambos. La probabilidad de ese evento es positiva para $M$ grande por la primera marginal GUE y la compensación parabólica. Esa existencia de empates no afecta la afirmación sobre decisiones simultáneas.


## 8. Aplicación a OSBD y alcance de la premisa

**N361, 187–241 y N371, 236–249.** Tomé como premisa [N348 §§1 y 9](../alternativas/potencia_campo.md), sin volver a juzgar la prueba del acoplamiento en esta lectura. A precio $r$ en un compacto interior, dirección $c=v'(r)$ y fase común $\theta\in[0,1)$, las filas son $i=\lfloor\theta+cTs+\tau T^{2/3}x\rfloor$ y $j=\lfloor\theta+cTt+\tau T^{2/3}y\rfloor$. El crudo es
$$
 \frac{H_{Ts,Tt}(i,j)+r(j-i)-T(t-s)v(r)}{\sigma T^{1/3}}.
$$
Se mantiene $H=-\infty$ sin acceso. El piso $H^+$ se aplica al premio antes de centrar y la interpolación usa el campo con piso. La ley es la ordinaria de relojes. La uniformidad es exterior en precio y fase deterministas. En las fórmulas de N371 la constante puede depender también del compacto de precios fijado.

Para cada norma $p$ de N348 se acoplan el campo con piso y el interpolado con $R$ de modo que, en el compacto, la probabilidad de error mayor que $\eta$ se acota por $C T^{-p\rho_p}\eta^{-p}$. El acceso simultáneo falla con costo adicional $Ce^{-cT}$. Sobre el evento bueno, si OSBD cumple las restricciones y el paisaje no, el supremo de referencia de las diferencias con signo está en $[0,\eta]$. Si sólo las cumple el paisaje, está en $[-\eta,0]$. Este razonamiento vale también si algún umbral es estricto y si no hay ganador del supremo. El costo de la franja cerrada es $O(\eta)$ por §7. Elegir $\eta=T^{-p\rho_p/(p+1)}$ da la potencia publicada, sin costo por la cantidad de observaciones. Condicionar OSBD al acceso en la lista cambia la probabilidad en a lo sumo la del fallo de acceso. La misma afirmación para datos externos independientes se aplica a cada realización fija bajo las condiciones de medibilidad del enunciado. No se controla un supremo simultáneo sobre todas las elecciones aleatorias de precio o de restricciones.

La versión anterior de N361 también se obtiene por su propio cálculo. En una hoja se traslada una constante de altura, dividiendo por $d^{1/3}$ al normalizar una losa. En un compacto general y para un solo signo superior, se fija el exterior tras pagar un fallo de recorte $O_M(D^{-M})$ sin condicionar. Dentro del recorte se cubre el cuadrado por $O_{\mathcal K}(D^2)$ rectángulos de tamaño propio. El máximo sobre cada uno es equivariante al trasladar su hoja. El costo de franja es $O_M(D^{-M})+O_{\mathcal K}(D^2\eta)$. Con $D=\eta^{-(1-\nu)/2}$, $M\ge2\nu/(1-\nu)$ se obtiene $O(\eta^\nu)$ para $0<\nu<1$. El balance de N348 da entonces potencia $p\nu\rho_p/(p+\nu)$. La vía de N371 mejora a $\nu=1$ y admite signos mezclados.

## 9. Complemento candidato sobre medibilidad en el modelo discreto

La condición de medibilidad en las leyes completadas de N371 basta para la revisión. El siguiente argumento independiente permite, a mi juicio, obtenerla para toda familia determinista de restricciones, incluyendo las estrictas y la exigencia de acceso. Lo dejo separado para otra lectura.

A $T,r,\theta$ fijos las filas de un compacto de consultas pertenecen a un intervalo entero finito. Entre dos extremos dados un camino sólo lee filas en ese intervalo. Tomemos una ventana física de tiempo con margen a ambos lados de todos los extremos consultados. Condicionemos en el número $n$ de marcas en el recinto y en su palabra de filas en orden temporal. Para $n=0$ el problema es determinista. Para $n\ge1$ los tiempos ordenados $\mathbf t$ tienen densidad en un simplex abierto $\Omega$ de $\mathbb R^n$. En el crudo o con piso, para una consulta fija el valor sólo usa la subpalabra correspondiente a $(Ts,Tt]$ y los datos deterministas de la consulta. Esto incluye la inaccesibilidad.

Sea $V\subset\Omega$ el conjunto de configuraciones que violan alguna restricción. Sea $U$ el subconjunto en que alguna consulta violada no tiene marca del recinto en ninguno de sus dos tiempos extremos. El conjunto $U$ es abierto, por ser unión arbitraria de abiertos. Si $\mathbf t\in V$, fijemos una consulta testigo. Al mover todas las marcas a $\mathbf t-\epsilon\mathbf1$ para todo $\epsilon>0$ suficientemente pequeño se conserva la subpalabra de esa consulta y no quedan marcas en sus extremos. Una marca inicial excluida se mueve más a la izquierda y una final incluida sigue dentro. El margen y la finitud de la lista permiten mantener el simplex. Así
$$
 V\setminus U\subset
 \left\{\mathbf t\in\Omega\setminus U:
       \ \mathbf t-(0,\delta)\mathbf1\subset U
       \text{ para algún }\delta>0\right\}.
$$
La derecha es boreliana. La condición de intervalo equivale a que exista $m\ge1$ tal que $\mathbf t-[1/j,1/m]\mathbf1\subset U$ para todo entero $j>m$. Cada condición de segmento compacto es abierta. Sobre cada recta paralela a $\mathbf1$, los puntos de la derecha son extremos derechos de componentes de una sección abierta, en cantidad a lo sumo numerable. Fubini en coordenadas ortogonales muestra que la derecha es nula para Lebesgue, luego también para la ley condicional de los tiempos. El argumento se reintegra por unión numerable sobre las palabras y conteos. El evento simultáneo de cumplimiento, complemento de $V$, es por tanto medible en la completada. Se aplica asimismo al acceso. Para la interpolación de [61, líneas 52–65](../prueba/61_conversion.md), en el compacto sólo intervienen finitos vértices de una malla determinista. En cada vértice el conjunto de valores posibles es numerable, por lo que cualquier decisión sobre el perfil interpolado se reduce a un subconjunto de una lista numerable de perfiles. Esta prueba a datos fijos no garantiza por sí sola la medibilidad conjunta respecto de un parámetro externo arbitrario.

## 10. Identificación de versiones

Fuentes especializadas consultadas directamente en [DOV, arXiv:1812.00309v7](https://arxiv.org/pdf/1812.00309v7), [DV, arXiv:1812.00311v4](https://arxiv.org/pdf/1812.00311v4) y [O'Connell y Yor, Electronic Communications in Probability 7 (2002), pp. 1–12](https://maths.ucd.ie/~noconnell/pubs/oy02.pdf). Las citas relevantes y la normalización empleada figuran en los apartados correspondientes. No se usaron otros informes de revisión. Las fechas de modificación locales corresponden a Santiago (UTC−03). N364 se leyó primero en la ruta activa y su contenido se cotejó con la copia conservada.


| Pieza | Modificación | SHA-256 |
|---|---|---|
| [N361 · trasladar_hoja.md](../alternativas/trasladar_hoja.md) | 2026-12-15 05:45:26 | `f0c2a41dc14c3beafeb78886d1c0d2c45a7d0445021ab4f27262d94bd30f39f4` |
| [N364 · trasladar_paisaje_v1.md](../revisadas/trasladar_paisaje_v1.md) | 2026-12-15 05:53:45 | `00c4df75979b23dcf0ed9da2bacf53fbf24c2182643a13ba32a681d1f8817e7a` |
| [N371 · trasladar_paisaje.md](../alternativas/trasladar_paisaje.md) | 2026-12-15 05:56:51 | `66a93c868fd4ee12251046fffcfb62b150b8b0aaa28e0afba78f6f69a973fc3c` |
| [N348 · potencia_campo.md](../alternativas/potencia_campo.md) | 2026-12-15 05:13:37 | `e86719265f23ff2d8981572cef39c4f359c8e6d21dfc31bc196cc63f3a847ebc` |
| [Notación · finito_barreras.md](../alternativas/finito_barreras.md) | 2026-12-15 03:33:52 | `2b3b6fbb61577c13a1c3a564fd97241d2906e63a718600f0487c0a271f89ed0f` |
| [Interpolación · 61_conversion.md](../prueba/61_conversion.md) | 2026-12-14 23:02:18 | `82b19268d97219296e35220523af13fb37c6a93881bbe5490c27785c69b54761` |
