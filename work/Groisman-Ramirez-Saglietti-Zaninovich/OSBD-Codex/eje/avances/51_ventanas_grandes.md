# Propagación de la prueba básica en ventanas grandes

**13 de diciembre de 2026.** Se realiza la propuesta de [37, §2] en el régimen de [44]. Después de una sustitución quedan a los lados como máximo dos franjas puras. Usar una ventana proporcional al diámetro original permite controlar la pendiente de todas las trayectorias del flanco largo. En él se examina un conjunto de franjas terminales en tubos disjuntos. Las pruebas de intervalo se hacen antes de imponer la localización de las trayectorias.

## 1. Enunciado

Fijemos los parámetros de [44, §1], con
$$
   p=10000,\qquad 0<\rho_0\le\rho\le10^{-5},
                    \qquad h\ge 10^4 p .
$$
Se fijan $C_*,A_0$ como en [49]. Para $m_b<m\le\ell^\nu$, $\lambda\in J_m$ supongamos las cuatro pruebas de [39] en las alturas menores y [43, (11)–(12)] incluyendo la altura actual, con los dominios y las constantes de [49, §1]. No se supone (B) en la altura actual.

**Proposición.** Existe $R_0$ fijo según los parámetros y las constantes anteriores, tal que en la altura $m$ se cumple (B) con cota $e_m R^p$ para
$$
                         R_0\le R\le R_c .                      \tag{1}
$$
El resultado vale para $\ell$ suficientemente grande. Se entiende uniformidad en la altura, pendiente, entradas y umbral, y se pueden trasladar simultáneamente las dos coordenadas.

En lo que sigue una excepción de orden arbitrario en $R$ tiene probabilidad a lo sumo $C_A R^{-A}$ para cada $A$ fijo que se solicite. Las constantes y el umbral de $\ell$ pueden depender de $A$. La afirmación usa sólo un número finito de órdenes fijos. Las excepciones de orden arbitrario en $\ell$ tienen también esa propiedad en $R$.

## 2. Una sustitución con sus dos flancos

Trabajemos con ambos perfiles en $[-R,R]$. Partimos la altura $m$ en $k=\lceil R^{12}\rceil$ partes enteras de tamaños que difieren en a lo sumo uno. Para cualquier pieza de altura $d$, su fracción $\tau=d/m$ cumple
$$
     c R^{-12}\le\tau\le C R^{-12},\qquad
               d\ge c\ell^{1/20-12/10^6}\gg m_0.                \tag{2}
$$
Se cumplen [48, (1)] y sus demás condiciones. A cada franja real, reunida o separada, se le aplica el centro de $m$. Por [43, (12)] el cambio desde su propio centro cumple [48, (3)] con constante fija. En las piezas, las distancias básicas y fuertes, con el cambio aplicado sólo en la ley real, quedan acotadas respectivamente por
$$
          C e_m r^p,\qquad C e_m r^p(1+D/r^\rho)^{-h}
                 \quad (1\le r\le R_e,\ 0<D\le r^2).            \tag{3}
$$
En efecto se usa [39, (8)] como en [49, (1)]. Las cotas de una sola ley se tienen por [44]–[46], que admiten también el centro elegido. En las franjas de referencia se sustrae siempre la tangente común $\mathcal T$ de [43].

Por [48, §2] pasamos a los dos productos a tope $W$ con error $O_L(\ell^{-L})$ para cada $L$. Telescopamos con las piezas reales a izquierda y brownianas a derecha de la pieza que se varía. En cada término, también por [48, §2], se reúnen los factores a cada lado en un solo núcleo de la naturaleza correspondiente, omitiendo los lados vacíos. Por tanto quedan a lo sumo tres factores, con al menos un flanco de altura $\ge m/3$. La misma cota de error absoluto vale después de sumar estos costos, pues $k$ es a lo sumo una potencia fija de $\ell$.

Para cada sustitución en el producto reunido reducimos los cortes de $W$ a $T=8R$. El error en la diferencia de la prueba es $\le C e_m R^{-100}$, por (2)–(3) y [48, (7)–(8)] con $b\le3$. En efecto $\lambda_h>0$, el primer término pierde a lo sumo la potencia $R^{p-(2-\rho)h}$, y el segundo a lo sumo $R^{9p-(2-\rho_0)q}$ con $q$ arbitrariamente grande fijo. Es esencial hacer este paso para **la diferencia**.

En el término que queda pasemos a las unidades de la pieza variada, de altura $d$. Las dos variables de la pieza recorren
$$
       I=[-8R\tau^{-2/3},8R\tau^{-2/3}],\qquad
                         |I|\le C R^9.                          \tag{4}
$$
Si falta un flanco, su perfil inicial o final se prolonga por $-\infty$ en el resto. Tras condicionar en los exteriores se tienen perfiles $F,G$ sobre $I$ y un umbral en las unidades de la pieza. Tomemos $F$ el perfil que viene del flanco largo. Si está a la derecha, se invierte el orden de las filas, se refleja el tiempo y se intercambian las puntas con cambio de signo. La ley de los ambientes se conserva, las duraciones no cambian y las pruebas son invariantes. Así $F$ procede de una franja completa de altura $l\ge m/3$ de una u otra naturaleza, con perfil de entrada determinista en $[-R,R]$ en unidades del padre. Es real, acotado y semicontinuo superior. $G$ es independiente de esa franja, eventualmente con valores $-\infty$, con máximo real. Llamemos
$$
   H(x)=\max_{y\in I}\{G(y)-(x-y)^2\},\quad
   v=\max_{x\in I}\{F(x)+H(x)\},\qquad
   D=R^{1/20}.
$$
El conjunto de pares activos es
$$
     \mathcal A=\{(x,y)\in I^2:F(x)+G(y)-(x-y)^2\ge v-D\}.       \tag{5}
$$
A continuación se estudia sólo la probabilidad en los exteriores, sin muestrear la pieza variada.
## 3. Desplazamiento dentro de la pieza

Pongamos $\delta=1/200$. En el flanco largo examinemos sus últimas $L$ filas, con
$$
                 L=8d\quad\text{o}\quad L=\lceil d R^{3/4}\rceil .
$$
Para $R$ grande ambas longitudes son $\le l/2$. En cada corte se usa la coordenada física descontando el origen y $\lambda$ veces la posición en filas. Denotemos por $z$ la posición al comienzo de esas $L$ filas en unidades espaciales de $d$ y por $x$ la posición final en esas mismas unidades. Fuera de una excepción de orden arbitrario en $R$, para todas las puntas permitidas y todos los óptimos se tiene
$$
                  |z-x|\le R^{\delta/2}(L/d)^{2/3}.              \tag{6}
$$
Para probarlo tomemos unidades espaciales de $L$. El desplazamiento de la recta interpolante hasta el corte, medido desde la punta final, es $\le C R(L/m)^{1/3}$ por (4) en las unidades del padre y $l\ge m/3$. Es $o(1)$ por (2). Los errores sobre la recta se estiman con [46, (4)] en el flanco completo con radio $C R$ en unidades de $l$. En las unidades de $L$ dan $\le C Z' (R l/L)^\chi$ puesto que $L\gg d_{**}$ de [46]. Se puede tomar $\chi=10^{-5}$ y $Z'\le R^{1/1000}$ con la excepción señalada, pues $l/L\le C R^{12}$. Esto da (6). La viabilidad simultánea en todas las ventanas físicas empleadas debajo se incluye en los aciertos, con [44, §2]. En efecto las duraciones de cada banda estarán en un compacto de $(0,\infty)$ por $\lambda$ veces su altura. Las ventanas adicionales de argumentos a lo sumo $C R^9$ en unidades de cualquier banda utilizada son menores que $R_e$ por (1), y todas las alturas son $\ge m_0$.

Usemos $L=8d$ y el núcleo terminal en unidades de $d$, con los centros anteriores. Para todo $x,y\in I$ y $z$ a distancia $\le R^\delta$ de $I$, el peso de $z$ a $y$ difiere de $-(y-z)^2/8$ a lo sumo en $R^{1/100}$ fuera de otra excepción de orden arbitrario. En efecto en las unidades propias la ventana tiene diámetro $\le C R^9$, luego sirve [45, (2)] o [44, §4] con los cambios acotados de centro y $9\rho_0<1/100$. El mismo control vale para $x$.

Fijado $x$, elijamos una punta y un óptimo para $F(x)$. Conservemos la porción anterior a las últimas $8d$ filas y enviemos el tramo terminal desde su posición $z$ a $y$. El piso no interviene en los aciertos, y la aditividad de los centros y de los pesos crudos da por (6)
$$
        F(x)-F(y)\le (|x-y|+R^\delta)^2/8+2R^{1/100}.
$$
Para $(x,y)\in\mathcal A$ se tiene $|x-y|^2\le D+F(x)-F(y)$ por comparación con $(y,y)$. Absorbiendo el cuadrado se obtiene, para $R$ suficientemente grande,
$$
                       |x-y|\le R^{1/4}\quad((x,y)\in\mathcal A).
                                                                    \tag{7}
$$
Nada se exigió de las oscilaciones de $G$.

## 4. Un ensayo en varios intervalos

Sea ahora $L=\lceil d R^{3/4}\rceil$ y pongamos $S=R^{1/2}$, $a_L=(L/d)^{1/3}\asymp R^{1/4}$, $b_L=a_L^2\asymp S$. Tomemos una lista determinista de $n=\lfloor R^{1/10}\rfloor$ intervalos cerrados $J_i\subset I$ de longitud $10S$ con distancias mutuas $\ge R^{3/5}$. Entonces, salvo excepción de orden arbitrario,
$$
           \text{no todos los }\max_{J_i}(F+H)
                       \text{ pertenecen a }[v-D,v].             \tag{8}
$$
La probabilidad de excepción es uniforme en la lista, de modo que se podrá sumar sobre una familia polinómica.

Para probarlo ampliemos cada $J_i$ en $b_L R^\delta$ a cada lado para formar $J_i^+$. En la parte de $l-L$ filas anteriores del flanco, sea $F_0(z)$ el perfil obtenido desde la entrada original hasta la variable $z$ de (6), en unidades de $d$, para $z$ en esos intervalos ampliados. En la ley real se usa la versión con piso. Sea $D_L(z,x)$ el último núcleo de $L$ filas, en las mismas unidades de espacio y altura y con los mismos coeficientes de centro crudo que el flanco. Definimos ensayos
$$
      Y_i=\max_{z\in J_i^+,\,x\in J_i}
                          \{F_0(z)+D_L(z,x)+H(x)\}.
$$
Fuera de las excepciones de (6) y de viabilidad, $Y_i=\max_{J_i}(F+H)$ simultáneamente. En una dirección basta concatenar y en la otra se usa (6) en el óptimo de $F(x)$, sin exigir una cota especial al óptimo de $F_0$.

En las unidades de $L$ los rectángulos $J_i^+\times J_i$ tienen proyecciones dentro de intervalos respectivos de longitud $\le C R^\delta$ y huecos mutuos de tamaño $\ge c R^{1/10}$ en ambos lados. Por [46, §5] en cualquiera de las dos naturalezas se pueden acoplar las restricciones del último núcleo en todos ellos con las de copias independientes salvo excepción de orden arbitrario. Se usa la construcción simultánea por tubos y se suman $n$ probabilidades. La ventana total tiene longitud $\le C R^9$ y los rectángulos son deterministas. El acoplamiento se realiza independientemente de $(F_0,G)$. Sea $Y_i'$ el ensayo obtenido con la copia correspondiente. Hasta aquí sólo se han apartado probabilidades de fallo. En particular **no** se condiciona en ningún acierto.

Dado $(F_0,G)$, los $Y_i'$ son independientes. Para cada uno, al dividir por $a_L$, hay una prueba en el núcleo propio de $L$ con perfiles independientes de ese núcleo y de diámetros conjuntos $\le C R^\delta$, tras el cambio de coordenadas. Los cambios afines de centro, de haberlos, se incorporan en los perfiles. Un intervalo de longitud $2D$ para $Y_i'$ tiene longitud $\le C R^{-1/5}$ en esas unidades. Escribamos $u=C' R^{-1/5}$ con $C'$ mayor que esa constante. Por [38, (1)] para la referencia y, en la ley real, por (B) en la altura $L$ y [29, (4)], se tiene
$$
 \sup_b\Pr\{Y'_i\in[b,b+2D]\mid F_0,G\}
 \le C R^{2\delta}(\log R)^C u^{2/5}
                    + C e_L(C R^\delta)^p/u \le 1/2             \tag{9}
$$
para $R$ suficientemente grande. Para la transferencia se aplican las desigualdades de comparación de colas en ambos sentidos con margen $u$, ampliando el intervalo, si es cerrado, a longitud $\le5u$. [38] admite esa ampliación, pues $L$ crece más que las potencias fijas del logaritmo de $R$, y las subcajas de lado uno requeridas tienen separaciones de centros $\le C R^\delta=o(L^{1/3})$. Se usó $2\delta<2/25$ y $e_L\le\ell^{-1/1000}\le R^{-1000}$ con $\delta p=50$.

El evento de que todos los $Y'_i$ estén en algún intervalo común de longitud $D$ exige $|Y'_i-Y'_1|\le D$ para $i>1$. Condicionando además en $Y'_1$, (9) le da probabilidad $\le 2^{1-n}$. Esto resuelve la dependencia del nivel aleatorio $v$ en (8). Reuniendo las excepciones se prueba (8).
## 5. Cubierta y fin de la prueba

Partamos $I$ en celdas cerradas consecutivas de longitud $S$, truncando la última. Se llaman activas las que contienen alguna primera coordenada de un par de (5). Se agrupan en orden las celdas activas, iniciando un grupo nuevo cuando la diferencia de índices respecto de la anterior activa supera cuatro. Salvo excepción de orden arbitrario todos los grupos tienen diámetro $\le R^{3/4}$. En efecto, de lo contrario, a partir de la primera celda del grupo se puede elegir una lista como en §4 dentro de su envolvente. Basta comenzar una celda después del inicio y usar distancias entre inicios $2R^{3/5}$, pues $2nR^{3/5}+11S<R^{3/4}$ para $R$ grande. Todo intervalo elegido contiene una celda activa completa por la regla de agrupamiento. Se contradice (8) fuera de las excepciones, sumadas sobre a lo sumo $C R^9$ inicios deterministas posibles. La última celda incompleta no es necesaria en esta elección.

Por cada grupo usemos como intervalo de primeras coordenadas la envolvente de sus celdas y para las segundas la misma envolvente ampliada en $R^{1/4}$ por ambos lados, intersecada con $I$. Por (7) y la construcción hemos cubierto $\mathcal A$, con huecos de al menos $\sqrt D$ en ambas coordenadas y diámetros conjuntos por grupo $\le C R^{3/4}$. Se aplica [42, (1)] a la pieza variada con sus dos perfiles condicionados. Por (3)–(4) el costo en las unidades de $d$ es
$$
     \le C e_m R^9\left(
         R^{9p-(1/20-9\rho)h} + R^{3p/4}\right).                 \tag{10}
$$
En todas las excepciones se usa directamente (B) de (3) sobre $I$, con costo en esperanza $\le C_A e_m R^{9p-A}$. Sólo se usaron sucesos exteriores a la pieza. La multiplicación por $\tau^{1/3}\le1$ devuelve las unidades del padre.

El primer exponente dentro del paréntesis en (10) es negativo por las elecciones de §1. Sumando los $k$ términos y los costos de §2 resulta para la prueba de altura $m$
$$
       |\Delta(M-b)_+|
         \le C e_m\big(R^{21+3p/4}+R^{-88}\big)+O_L(\ell^{-L})
$$
tomando $A>9p+100$. Esto vale también para el umbral de media. Como $21+3p/4<p$, se elige primero $R_0$ grande y después $\ell$ grande, usando $e_m\ge\ell^{-1/500}$. Se obtiene (1).

Por sí sola la proposición no da la distancia en el compacto restante $1\le R\le R_0$. Su prueba permite elegir $R_0$ antes de cualquier subdivisión o calibración que se use para ese compacto.
