# De la comparación de contactos a la curvatura uniforme

**14 de diciembre de 2026. Objetivo B. Resultado condicional.** Precisamos una estimación de contactos suficiente para recuperar las unidades originales en toda sucesión. En particular bastará trabajar a distancias que superen una potencia de $M$ de grado fijo tan grande como se necesite.

## 1. Hipótesis de comparación

Con [304] escribimos $L_D=\log(2+D)$. Suponemos para $p$ en un compacto ampliado alrededor de $-1$, $M$ grande, $D\ge M^{P_0}$ entero y $D\le D'\le2D$, con $P_0\ge40$ fijo, que
$$
 \boxed{\begin{aligned}
  |\mathfrak m_D-\mathfrak m_{D'}|
       &\le C L_D^{-1024},\\
  |\mathbb E(\mathcal I_{0D} F)-\mathfrak m_D\mathbb E F|
       &\le C L_D^{-1024}
                \left(\|F\|_\infty+M\sqrt D\sum_z L_z(F)\right).
 \end{aligned}}                                                  \tag{1}
$$
La función $F$ es invariante por adición común en alturas físicas a tiempo cero sobre cualquier lista finita de filas de módulo a lo sumo $D^2$, con costos Lipschitz por coordenada $L_z(F)$. Las dos líneas usan el mismo precio dentro de cada comparación. Pueden variar el precio y el parámetro $M$ entre comparaciones. El exponente 1024 se elige para simplificar los cálculos.

**Conclusión bajo (1).** La cota (9) de [285] vale con $A=24$. Se obtiene el objetivo B por [285] y [291]–[292], incluyendo escalas usuales, perfiles simultáneos y cortes físicos. Además existe la varianza por sitio $\chi$ y se cumplen los equivalentes de [285, §3]. Si (1) se obtiene en todo compacto de precios reducidos negativos la misma prueba da la regularidad y el equivalente de la segunda derivada en todos esos compactos.

Adaptamos la apertura de ventanas de `../avances/auditoria_kpz/prueba/52_abrir.md`, líneas 11–111, da6a27a6cc741510, y `53_browniano.md`, líneas 4–49, b9b1539a47cf693c, leídas el 14 de diciembre. La [revisión de las dos implicaciones](../../avances/auditoria_kpz/lecturas/browniano.md), 6d142f9c97972021, las acepta con el sesgo controlado en la línea interior. Aquí se calcula de nuevo el paso en unidades del eje con la hipótesis (1), que aún falta probar. No se aplica a precios variables la comparación interior ni la tasa de (IB) de esa línea.

## 2. Desplazamiento de una lista

La primera línea de (1) da un límite $\mathfrak m_\infty$ con
$$
    |\mathfrak m_D-\mathfrak m_\infty|\le C L_D^{-1023},
    \qquad
    \Gamma(p)^2=\frac{2\mathfrak m_\infty}{c'},\qquad
    0<d\le\Gamma(p)\le C .                                        \tag{2}
$$
Suprimimos $M$ en la notación. Se suma por duplicaciones y se compara con los tamaños intermedios, usando [304, (1)] para las cotas de la amplitud.

En esta sección y la siguiente tomemos $n\ge M^{2P_0}$ y $l=\lfloor n^{9/10}\rfloor$. Sean $a_1\le\cdots\le a_m$ enteros en $[-3n,3n]$ y $Q(a)$ las medias de [304, §4]. Para $G\in C_b^3(\mathbb R^m)$ invariante por traslación común, sea $D_G$ la suma de las normas supremas de la función y de todas las derivadas ordenadas hasta orden tres, incluyendo repeticiones. Ponemos
$$
   s_{ij}=\frac1{l^2}\sum_{u\in A_i,z\in A_j}\operatorname{sgn}(z-u).
$$
Sea $J=\{i_0+1,\ldots,m\}$ con $1\le i_0<m$. Entonces
$$
 \begin{aligned}
 c'n\,\mathbb E[G(Q(a+\mathbf1_J))-G(Q(a))]
    =\mathfrak m_\infty\sum_{i\in J,j\le m}
                     s_{ij}\mathbb E\partial_{ij}G(Q(a))
                         +O(D_G L_n^{-1023}) .                    \tag{3}
 \end{aligned}
$$
En efecto el cambio por índice en $J$ es $-Y(A_i+1)/(l M\sqrt n)$, con segunda norma $\le C/\sqrt{ln}$ por [279]. Sustituir el intervalo trasladado por $A_i$ cuesta en primera norma $C/(l\sqrt n)$ por sus extremos. Por Taylor, el lado izquierdo es
$$
       c'\sum_{i\in J}\mathbb E[T_i\partial_i G(Q(a))]
                          + O(D_G(\sqrt n/l+1/l)).
$$
Aplicamos (4) de [304] con $\phi=\partial_iG$ y sumamos en $i$, con error $O(D_G n^{-1/13})$. En cada par $i,j$ las parejas de sitios a distancia menor que $n^{4/5}$ forman una proporción $O(n^{4/5}/l)$ y se controlan por [304, (1)]. En las demás $D$ está entre $n^{4/5}$ y $8n$, por lo que $D\ge M^{P_0}$ y tras trasladar a cero la menor fila del par, todos los sitios de las medias quedan en el radio $D^2$ para $n$ grande. Para $F=\partial_{ij}G(Q(a))$,
$$
         \sum_z L_z(F)
                  \le\frac1{M\sqrt n}\sum_h\|\partial_{ijh}G\|_\infty.
$$
Por tanto (1) y (2) aplicados a estos pares dan al sumar el error de (3), sin factor adicional de dimensión.

## 3. Apertura y perfil en norma uniforme

En (3) las parejas internas de $J$ se cancelan por antisimetría. Si la separación entre los centros $a_{i_0+1},a_{i_0}$ es al menos $l$, para $i\in J,\ j\notin J$ vale $s_{ij}=-1$. Como $\sum_j\partial_{ij}G=0$, la suma pasa a $\mathbb E\partial_J^2 G(Q(a))$ con $\partial_J=\sum_{i\in J}\partial_i$. Si la separación es menor pagamos $O(D_G)$ dentro de (3). El operador
$$
     \mathcal T_J G(z)=
         \mathbb E G(z+\mathbf1_J\Gamma(p)\mathcal N/\sqrt n),
              \qquad \mathcal N\sim N(0,1),
$$
difiere de $G+\Gamma^2\partial_J^2 G/(2n)$ en a lo sumo $C D_G n^{-3/2}$ por Taylor. Por (2)–(3),
$$
 \left|\mathbb E G(Q(a+\mathbf1_J))-\mathbb E\mathcal T_JG(Q(a))\right|
   \le C\frac{D_G}{n}
          \left(L_n^{-1023}+
             {\bf1}_{\{a_{i_0+1}-a_{i_0}<l\}}\right).
$$

Partimos con todos los centros iguales al primero, abriendo las distancias de izquierda a derecha mediante estos desplazamientos unitarios de sufijos. Hay a lo sumo $6n$ pasos y menos de $m l$ pasos con la indicadora activa. Cada operador preserva la invariancia y no aumenta $D_G$. Telescopando en las medias con los operadores de los pasos posteriores ya aplicados al test se llega a
$$
   \left|\mathbb E G(Q(a))-
       \mathbb E G\left((\Gamma(p)\mathcal B(a_i/n))_{1\le i\le m}\right)\right|
          \le C D_G (L_n^{-1023}+m l/n),                          \tag{4}
$$
pues los aumentos normales independientes reproducen los incrementos del browniano bilateral $\mathcal B$ y el valor inicial común desaparece. Se permiten centros repetidos.

Sea $S_p$ el perfil de [282, (1)] con interpolación lineal. En el espacio de funciones continuas sobre $[-1,1]$ con la norma uniforme se sigue
$$
 \boxed{\displaystyle
       W_1\big(\mathcal L(S_p(n\,\cdot,0)/\sqrt n),
                    \mathcal L(\Gamma(p)\mathcal B)\big)
                               \le C L_n^{-25}.}                   \tag{5}
$$
Justificamos el paso para funciones Lipschitz de constante uno que se anulan en el camino cero, por dualidad de $W_1$. Ambas leyes tienen cuarta norma del supremo acotada y seminorma de Hölder de exponente $1/4$ acotada en media por [279] a orden ocho y el mismo encadenamiento gaussiano. En detalle, a paso $2^{-b}$ los máximos de incrementos sucesivos tienen primera norma $\le C 2^{-b(1/2-1/8)}$, y se suma con peso $2^{b/4}$. Cortamos el test a valores de módulo $U=L_n^{30}$, pagando $C/U$ por los segundos momentos. Usamos una malla en $[-1,1]$ con extremos y cero incluidos, formada por $m\le C P$ sitios $a_i/n$ a paso a lo sumo $2/P$ con $P=\lceil L_n^{100}\rceil$. La interpolación cuesta $C P^{-1/4}$.

Componemos el test recortado con la interpolación tras restar el valor del nodo cero. La función en los nodos tiene constante Lipschitz a lo sumo dos en supremo. Cambiar los valores discretos por las medias $Q_i$ cuesta $C m\sqrt{l/n}$ por [279] y la suma de las cotas por nodo. Suavizamos la función invariante por convolución gaussiana independiente de desviación $P^{-2}$ en cada argumento, a costo $O(m P^{-2})$. Para la función suavizada $G$ las normas integrales de las derivadas de la densidad dan $D_G\le C U P^9$, pues cada derivación cuesta $C P^2$ y se suman las listas ordenadas de hasta tres índices. Aplicando (4) obtenemos error final
$$
   C\left(U^{-1}+P^{-1/4}+P\sqrt{l/n}+P^{-1}+
                         U P^9(L_n^{-1023}+P l/n)\right)
                              \le C' L_n^{-25},
$$
ya que $30+900-1023=-93$. Esto prueba (5).

## 4. Precios móviles y varianza

A $M,p$ fijos en el rango considerado, por (5) y las cuartas normas uniformes de [279] se obtiene
$$
        \lim_{n\to\infty}\frac{\operatorname{Var}(h_0-h_n)}{n}
                           = M^2\Gamma(p)^2=\frac{2\mathfrak m_\infty}{c}.
$$
Para el módulo en $p$ conviene comparar primeras normas. Si $N$ es entero con $\log N\ge R(M)$ de [285], $n=\lfloor N^{1/4}\rfloor\ge M^{2P_0}$ para $M$ grande, porque $R(M)/\log M\to\infty$. Para $|z-p|\le N^{-1/4}$, por el orden de los gradientes estacionarios y sus medias la primera norma de la diferencia entre $S_z(n,0)$ y $S_p(n,0)$ en el acoplamiento ordenado es $\le2n|z-p|$, incluyendo el cambio de centro. Usando en (5) el valor absoluto de la evaluación en uno a los dos precios se deduce
$$
   |\Gamma(z)-\Gamma(p)|\,\mathbb E|\mathcal N|
              \le C L_n^{-25}+2\sqrt n |z-p|\le C' L_N^{-25}.
$$
Al combinar con (5) a tamaño $N$ y emplear un mismo browniano para ambos factores de amplitud obtenemos [285, (9)] con $\gamma=\Gamma(p)$, incluso con exponente 25. Las conclusiones de §1 siguen de la prueba de [285, §3], de [291] y de [292]. Las conclusiones de empalme con el interior de [292, §2] siguen requiriendo las entradas de la otra auditoría. $\square$
