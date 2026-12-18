# Cuántos sitios de un corte usan los óptimos entre dos ventanas

Trabajamos bajo (CU) localmente en $\rho\in K\Subset I$, en la ley ordinaria de los relojes. Escribimos $c=v'(\rho)$, $B=T^{1/3}$, $R=T^{2/3}$, $T\ge1$. Usaremos [rango](rango.md) para reducir los dos datos extremos a listas de factores. Una inserción en un intervalo de tiempo de longitud variable permite contar **todos los sitios ganadores**, incluidos los empates. Es una variante para semilla del mecanismo de (AnchoGanador) de [competencia entre corrientes §4.1](../../competencia_corrientes.md). Aquí el principio de estacionariedad de los gradientes no estaría disponible para esas entradas.

## 1. Resultado

Sean $x_0$ real, $A\ge1$ fijo y dos ventanas
$$
       X=\{i: |i-x_0+cT|\le AR\},\qquad
       Y=\{j: |j-x_0-cT|\le AR\}.
$$
En el corte de tiempo cero, $\mathcal C$ es el conjunto de todas las posiciones de todas las geodésicas desde la ventana $X$ a tiempo $-T$ hasta $Y$ a tiempo $T$. Se consideran sólo parejas con acceso. Para cada entero $d$, sea $C_d$ la celda de filas $x_0+[dR,(d+1)R)$. Entonces para cada $q>0$
$$
             \boxed{\qquad \mathbb E|\mathcal C\cap C_d|
                            \le C_{K,A,q}(1+|d|)^{-q} .\qquad}
 \tag{AnchoCorte}
$$
En particular $\mathbb E|\mathcal C|\le C_{K,A}$ independientemente del tiempo y del número de puntas elegibles. Se sigue
$$
         \mathbb P\{z\in\mathcal C\}
       \le \frac{C_{K,A,q}}{R}(1+|z-x_0|/R)^{-q}
                       \qquad(z\in\mathbb Z).
 \tag{SitioCorte}
$$
Como consecuencia a cualquier pendiente en el interior de (CU), para $K$ un intervalo compacto y $z$ fijo, se tiene
$$
 \mathbb P\left\{\begin{array}{c}
   \text{algún óptimo desde }(i,-T)\text{ a }(j,T)\text{ pasa por }(z,0),\\
            i,j\in\mathbb Z,\quad (j-i)/(2T)\in v'(K)
       \end{array}\right\}
                  \le C_K\big(T^{-2/3}+|K|T^{-1/3}\big).
 \tag{DireccionesCorte}
$$
La constante se puede tomar común para los subintervalos de un compacto interior prefijado.

## 2. Una losa creciente entre dos pares de datos

Basta $T$ grande. Si una geodésica contribuye a $\mathcal C$, también es óptima a partir de su posición a cualquier tiempo de $[-T,-T+B]$. Con fallo exponencial en $R$ todos esos nuevos inicios están en la ventana ampliada $X'$ de radio $(A+2)R$ y el mismo centro que $X$. Basta el cono hacia adelante en duración $B$ desde la fila extrema derecha de $X$, dominado por el camino que avanza a la primera marca disponible en cada fila sucesiva. Al pagar el fallo en (AnchoCorte) sólo importan $O_A(1+B)$ celdas, por la orientación espacial entre las ventanas, y cada una tiene $\le R+1$ posiciones. El error admite así todo el decaimiento pedido.

Para $u\in[0,B]$ consideramos entonces la duración izquierda $T-B+u$ y la derecha $T$, con entrada en $X'$ y salida en $Y$. Denotamos por $\mathcal C(u)$ el conjunto correspondiente de filas visitadas en el corte entre esas dos duraciones. Su ley marginal es la obtenida recortando el tiempo izquierdo, con las ventanas indicadas. Basta acotar la esperanza de
$$
                  B^{-1}\int_0^B|\mathcal C(u)\cap C_d|\,du .
$$
La comparación anterior se hace para cada $u$ con el mismo ambiente original. Ahora elegimos otro acoplamiento en $u$ para calcular este promedio.

Tomamos cuatro losas independientes de duraciones
$$
               T/2,\quad T/2-B,\quad T/2,\quad T/2 ,
$$
en ese orden, y entre la segunda y la tercera agregamos un intervalo variable con Poisson independiente en el tiempo $[0,u]$. El corte de observación es al **final** del intervalo añadido, antes de la tercera losa. Al aumentar $u$ se agregan marcas al final de la porción ya revelada, manteniendo las cuatro losas fijas. A $u$ dado se obtiene la ley pedida. En toda la cuenta centramos los premios de cada losa fija de longitud $t$ por $\rho(j-i)-tv$ sumado al premio crudo y en el intervalo añadido sólo sumamos $\rho(j-i)$, sin restar $uv$. Cada centrado se suma exactamente por concatenación, y los máximos entre extremos fijos son no decrecientes en $u$, pues se puede esperar verticalmente en el intervalo agregado.

En las dos secciones interiores que separan las cuatro losas fijas por fuera del par central, dividimos las filas en celdas $U_a,V_b$ de longitud $R$ con índices $a,b\in\mathbb Z$, trasladando los intervalos $[aR,(a+1)R)$ por $x_0-cT/2$ y los de índice $b$ por $x_0+cT/2$. Denotamos por $P_a,Q_b$ las matrices centradas de las losas primera y cuarta, restringidas respectivamente a $X'\times U_a,V_b\times Y$. Escribimos
$$
 P_a(i,k)=\max_l(\alpha_l(i)+f_l(k)),\qquad
 Q_b(m,j)=\max_h(g_h(m)+\omega_h(j)),
$$
por (Rango) y la transformación afín. Los factores dependen de la celda correspondiente. Eliminando términos vacíos y ajustando constantes, imponemos
$$
         \max_{U_a}f_l=\max_{V_b}g_h=0,\qquad
         \alpha_l(i)\le P_a^*:=\max P_a,\qquad
         \omega_h(j)\le Q_b^*:=\max Q_b.
$$
El número de términos $r_a,r'_b$ en cada matriz tiene normas de orden fijo acotadas por $C_{K,A,p}(1+|a|)^3,C_{K,A,p}(1+|b|)^3$, respectivamente. Todos estos datos están disponibles antes de revelar el intervalo añadido, incluidas las filas iniciales y finales que pueden consultarse. No hace falta una elección de factores óptima después del centrado.


## 3. Contar inserciones en el corte

Llamamos $J$ al mínimo de los premios centrados óptimos entre $X'$ y $Y$ en las cuatro losas sin el intervalo añadido. Sea $G$ el suceso de acceso de todas esas parejas a $u=0$. El fallo tiene costo exponencial en $T$ por la dirección interior. Se puede pagar como en el §2. $J$ es finito en $G$ y se determina con las cuatro losas fijas.

Escribamos $L_u(k,x)$ para el núcleo centrado de la segunda losa con el intervalo añadido hasta $u$, y $F(x,m)$ para el de la tercera. Para celdas y factores $a,b,l,h$ fijos ponemos
$$
 M(u)=\max_{k\in U_a,\,m\in V_b,\,x\in\mathbb Z}
              \{f_l(k)+L_u(k,x)+F(x,m)+g_h(m)\}.
$$
Es un máximo no decreciente en $u$, con valor $-\infty$ si no hay acceso para ninguna pareja admisible. Para un sitio $x$ que aparece en $\mathcal C(u)$ existen celdas, factores y puntas $i,j,k,m$ tales que la concatenación que da ese paso realiza el máximo $M(u)$ usando $x$, y $\alpha_l(i)+M(u)+\omega_h(j)$ es el óptimo para $i,j$. En efecto se toman las dos celdas de la trayectoria, se eligen términos que alcanzan los dos premios exteriores y se usa la maximización interior. Una mejora estricta en el máximo interno mejoraría el premio entre $i,j$.

En el intervalo añadido contamos cada marca de una fila $x\in C_d$ tal que $x\in\mathcal C(u-)$ antes de esa marca, en $G$. Por compensación, la esperanza de la cuenta es
$$
                 \int_0^B\mathbb E[\mathbf1_G|\mathcal C(u)\cap C_d|]\,du .
 \tag{Insertar}
$$
Se puede condicionar en las cuatro losas fijas. En el intervalo añadido la consulta es predecible y hay un número finito de filas a considerar, pues un camino entre $X',Y$ permanece entre sus filas extremas. Los tiempos deterministas no llevan marcas casi seguramente.

Cargamos cada una de esas marcas a una elección de $a,b,l,h$ como arriba antes de la marca. Esa inserción **aumenta $M$ por lo menos en uno** porque se puede cobrar verticalmente en la fila $x$ y seguir por la tercera losa sin modificar la trayectoria. Aparte, en cada marca cargada se tiene
$$
 J-P_a^*-Q_b^*\le M(u-)\le L_{ad}^*+F_{db}^*,\qquad
 L_{ad}^*=\max_{U_a\times C_d} L_B,\qquad
 F_{db}^*=\max_{C_d\times V_b} F .
 \tag{RangoCarga}
$$
Para la izquierda basta la monotonía de la altura completa entre $i,j$ en $u$. Para la derecha se usan los factores internos no positivos, el sitio ganado en $C_d$ y la monotonía a extremos fijos de $L_u$ hasta $B$. Las cotas superiores pueden depender de **todo** el intervalo añadido. Sólo se usan después de (Insertar) para contar en la realización completa.

En consecuencia por cada elección de $a,b,l,h$ el número de marcas cobradas a ese índice está acotado en $G$ por
$$
                   (1+P_a^*+Q_b^*+L_{ad}^*+F_{db}^*-J)^+ .
 \tag{Cobrar}
$$
Si algún máximo requerido vale $-\infty$ se usa cero. En efecto los valores anteriores de $M$ en las marcas cargadas están en el intervalo (RangoCarga) y difieren sucesivamente en al menos uno. No se ha supuesto nada sobre el número de empates de un óptimo ni la distribución del incremento al insertar fuera de los sitios ganadores.

## 4. Costos y sumación

Por (CeldaUna) de [anticoncentración §2](../anticoncentracion.md), para algún $k_*>0$ las partes positivas de las cuatro variables
$$
   P_a^*/B+k_*|a|,\qquad Q_b^*/B+k_*|b|,\qquad
   L_{ad}^*/B+k_*|d-a|,\qquad F_{db}^*/B+k_*|b-d|
$$
tienen todas sus normas fijas acotadas uniformemente en los índices y en $T$ grande, con constantes según $K,A$. En efecto se subdividen las ventanas en un número acotado de celdas de ancho $(T/2)^{2/3}$ y se usa la penalización lineal en la distancia de índices. En $L_B$ la duración conjunta es $T/2$ y la falta del término $-Bv$ añade sólo $v$ en las unidades indicadas. Además $\mathbf1_G J^-/B$ tiene todas las normas fijas acotadas, usando cero fuera de $G$. Basta [G, §14.1 (Todos)](../../../notas/G/OSBD_RepQ_mejora_polinomica.md) con (PresionFinal) en la duración $2T-B$, cuyas ventanas tienen coordenadas centrales acotadas en unidades transversales. El desplazamiento adicional $cB$ se absorbe en ellas.

La suma de las cuatro distancias es al menos una constante por $|a|+|b|+|d|$. De ahí que el lado derecho de (Cobrar), tomado cero fuera de $G$, tenga segunda norma
$$
                 \le C_{K,A,p} B(1+|a|+|b|+|d|)^{-p}
$$
para todo $p$ fijo, por momentos de orden suficientemente alto. Se multiplica por $r_a r'_b$ y se usa Cauchy–Schwarz con los momentos de orden cuatro del §2. Sumando sobre $a,b$ y tomando $p$ grande según $q$ se obtiene $C_{K,A,q}B(1+|d|)^{-q}$ para (Insertar). Dividir por $B$ y usar los recortes iniciales prueba (AnchoCorte).

Para (SitioCorte) trasladamos por los enteros $0\le l<R$ el sitio $z$ con ambas ventanas. Todas esas pruebas implican la visita del sitio $z+l$ por algún óptimo en el mismo par de ventanas, ampliado a radio $(A+1)R$. Los sitios $z+l$ son distintos, en a lo sumo dos celdas consecutivas. La esperanza de la suma de las indicadoras originales es $\lceil R\rceil$ veces la misma probabilidad por traslación. Se concluye aplicando (AnchoCorte).

Finalmente para (DireccionesCorte) se cubre $v'(K)$ por $O_K(1+|K|B)$ intervalos de radio $1/B$ con centros $c$ del mismo rango. Agrupamos también el medio espacial $(i+j)/2$ en $z+[dR,(d+1)R)$. Con cada par de índices ambas puntas pertenecen a las ventanas del §1 con centro $x_0=z+dR$ y $A=3$. Por (SitioCorte) el costo es $\le C_{K,q}R^{-1}(1+|d|)^{-q}$. La suma da la afirmación para todo el conjunto de direcciones.


## 5. Cotas inferiores y tiempos no simétricos

Para $A$ suficientemente grande según $K$ y $1\le n\le R$ se tiene, para $T$ grande,
$$
        \mathbb P\{\mathcal C\cap[x_0,x_0+n]\ne\varnothing\}
                                 \asymp_{K,A} n/R .
 \tag{Tocar}
$$
El mayorante sale de (SitioCorte). Para el minorante elegimos el puente entre los dos centros redondeados. Con probabilidad $\ge1/2$ tiene acceso y un punto en el corte a distancia $\le L R$ de $x_0$ con $L$ fijo por (Tubo). Cubrimos esa ventana por $O_L(R/n)$ traslaciones enteras del intervalo de prueba, cubriendo todas las filas con las tolerancias de redondeo. La probabilidad de visita para ese puente a cada traslación es a lo sumo la de visita a la ventana original para algún puente de las ventanas ampliadas, por traslación y porque sus extremos desplazados entran allí para $A\ge L+4$. Se concluye por la unión. La misma prueba da un minorante de orden $1/R$ en un sitio entero central fijo si se cubre por sitios.

Las cotas anteriores valen para duraciones izquierda y derecha $a_0 T,b_0 T$ con $0<e\le a_0,b_0\le E$ fijos o variables, usando centros $x_0-c a_0 T,x_0+c b_0 T$, y dirección $(j-i)/((a_0+b_0)T)$. Las constantes admiten dependencia en $e,E$. Detallamos los cambios. En el recorte de duración $B$ se usa el mismo cono y las cuatro duraciones fijas son ahora $a_0 T/2,a_0 T/2-B,b_0 T/2,b_0 T/2$. Los centros de $U_a,V_b$ cambian a $x_0-c a_0 T/2,x_0+c b_0 T/2$. Cada ancho $R$ se cubre por $O_{e,E}(1)$ celdas de la duración correspondiente, con la penalización de índices en (CeldaUna) reducida a lo sumo por un factor fijo. El tiempo de $J$ pasa a $(a_0+b_0)T-B$. Los argumentos de carga y de (AnchoCorte) no tienen otro cambio. En la suma de direcciones se usa el centro espacial $(b_0 i+a_0 j)/(a_0+b_0)$ y $A=2+E$. La prueba inferior usa la misma trayectoria entre centros con (Tubo) en un corte a fracción $a_0/(a_0+b_0)$.

## 6. Exclusión de geodésicas biinfinitas en direcciones interiores

Casi seguramente no hay geodésica biinfinita que admita como punto de acumulación en $v'(I)$ alguna de las velocidades
$$
      \frac{\pi(0)-\pi(-t)}{t},\qquad
      \frac{\pi(t)-\pi(0)}{t},\qquad
      \frac{\pi(t)-\pi(-s)}{s+t}\qquad(s,t\to\infty).
 \tag{SinBi}
$$
En la tercera prueba las duraciones pueden crecer a ritmos distintos. Esta conclusión sólo excluye las direcciones indicadas.

Fijamos la fila entera $z=\pi(0)$, y ponemos $T_l=2^l$. Aplicamos (DireccionesCorte) del §5 y Borel–Cantelli a todos los pares positivos racionales $a_0,b_0\le 2$ y a un agotamiento numerable del intervalo $v'(I)$ por compactos interiores. Así para cada par fijo y cada compacto no hay óptimos por $(z,0)$ con esas duraciones y dirección en ese compacto para $l$ suficientemente grande.

Justificamos la aproximación de duraciones reales, aun si una de las fracciones tiende a cero. Todos los caminos por $(z,0)$ permanecen en $[z-5T_l,z+5T_l]$ durante $[-2T_l,2T_l]$ para $l$ suficientemente grande, por los conos de Poisson y Borel–Cantelli. Para todo entero $m\ge1$ fijo, dividimos esa franja temporal en intervalos de longitud $T_l/m$. En cada intervalo, desde cualquier fila de ese rango, el mayor avance posible es $\le 3T_l/m$ para $l$ grande, casi seguramente. Basta la cola de Poisson en la estrategia de primer avance y la unión sobre $O(mT_l)$ elecciones. Por monotonía de la fila, una variación temporal de hasta $T_l/m$ en cualquiera de las dos puntas altera su posición en a lo sumo $6T_l/m$.

Si alguna de las tres pruebas diera una velocidad límite interior en una sucesión, tomamos $T_l$ tal que la mayor duración esté en $[T_l,2T_l)$ y admitimos cero de un lado para las dos primeras. Redondeamos las duraciones divididas por $T_l$ hacia arriba a la malla positiva $1/m,\ldots,2$, sustituyendo el cero por $1/m$. Para $l$ suficientemente grande esto cambia el promedio de velocidad en $O(1/m)$ por las cotas anteriores y el denominador $\ge T_l$. Se elige $m$ fijo tan grande que las nuevas velocidades queden en un mismo compacto interior. Un par racional se repetiría infinitas veces, contradiciendo la primera aplicación de Borel–Cantelli. Se une sobre los sitios $z$. La demostración se hace con óptimos exactos sin especificar ninguna regla de desempate.

