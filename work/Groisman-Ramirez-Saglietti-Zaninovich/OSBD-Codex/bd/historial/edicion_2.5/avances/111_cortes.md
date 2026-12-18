# 111 · Densidad conjunta en varios cortes interiores

15 de diciembre de 2026, versión 1. BD bilateral clásico con adhesión lateral, relojes Poisson unitarios independientes en la recta y retornos en el mismo ambiente. Extendemos el argumento de inserción y conteo para una fecha de revisiones/interior_geodesicas.md, fórmulas (IG1)–(IG13) del 15 de diciembre. Usamos 001 v2 §§1–3 y 6, 085 v1 §6 con 086 v1 §13, 088 v1 §§1 y 6, 091 v1 §§1–4 y 092 v1 §§2–3. Para la expresión en potencias clásicas se usa 109 v1 §2. Se requiere independencia de los relojes en distintas losas, sin independencia entre ellas y los óptimos.

## 1. Todas las posiciones y todos los empates

Sea $q$ en un compacto interior, $c=v'(q)$, $B=\sigma_T(q)$ y $R=B^2$ de (620). Para un camino de $i$ a $j$ en un intervalo de duración $t$ ponemos $Z=Q+q(j-i)-tv(q)$, con $Q$ su número de permanencias cobradas. Sea $Z^*_{a,b}(i,j)$ el máximo entre las fechas $a<b$, con $-\infty$ sin acceso. Las geodésicas realizan un máximo finito y los subtramos lo realizan para sus propias puntas. El término de corrección no cambia las elecciones entre dos puntas.

Sea $I_t(A)=\{i\in\mathbb Z: |i-ct|\le AR\}$, con $A\ge1$ fijo. Para $L\ge1$ se toman **todos** los pares accesibles $i,j$ con $j\in I_T(A)$ e
$$
  Z^*_{0,T}(i,j)\ge
       \min_{l\in I_0(A)}Z^*_{0,T}(l,j)
                       -L B(1+|i|/R)^{3/4}.
 \tag{809}
$$
Sea $\mathcal S_t$ el conjunto de sitios en la fecha $t$ de todas las geodésicas de esos pares. Se incluye toda la ventana inicial $I_0(A)$ para las parejas accesibles. También todos los ganadores para cualquier entrada $h$ tal que, desde algún $l\in I_0(A)$ con altura finita,
$$
             h_i+qi-h_l-ql\le L B(1+|i|/R)^{3/4},
                       \qquad i\in\mathbb Z .
$$
En efecto basta comparar con la oferta de $l$.

Sean $m\ge1$ entero fijo y $0<t_1<\cdots<t_m<T$ deterministas, con distancias mutuas y a los bordes $\ge\delta T$, $\delta>0$ fijo. Dados $p\ge0$, $z_1,\ldots,z_m\in\mathbb Z$, pongamos $D_z=\max_\ell |z_\ell-ct_\ell|/R$. Entonces para $T$ grande,
$$
  \mathbb P\{z_\ell\in\mathcal S_{t_\ell}\text{ para cada }\ell\}
       \le C(1+L)^P R^{-m}(1+D_z)^{-p} .
 \tag{810}
$$
Las constantes y el umbral dependen de $m,\delta,p,A$ y del compacto de pendientes. Los caminos que atestiguan estas pertenencias pueden ser todos distintos. En particular (810) implica una cota para el producto de los tamaños de los conjuntos en fechas diferentes, incluso en presencia de empates.

## 2. Losas separadas para el conteo

Partimos $[0,T]$ por los puntos medios sucesivos $(t_\ell+t_{\ell+1})/2$ en $m$ bloques $[\alpha_\ell,\beta_\ell]$. En cada bloque $t_\ell$ dista de ambas puntas al menos $\delta T/2$. Sea $d=\delta/8$. Tomamos $m$ ambientes independientes de Poisson, el de índice $\ell$ en $[\alpha_\ell,\beta_\ell+dT]$. Las ampliaciones que se superponen en el tiempo físico pertenecen a copias diferentes. Suprimimos el índice en la descripción de cada una.

Para $a\in[0,dT]$, $0\le n\le\lfloor R\rfloor$ entero, trasladamos el bloque original por
$$
                   (s,i)\longmapsto
                   (s+a,i+e),\qquad e=\lfloor ca\rfloor+n .
 \tag{811}
$$
Leemos el bloque de los relojes de su copia mediante ese cambio de coordenadas. Para cada elección fija de las $m$ traslaciones la reunión de los bloques leídos tiene exactamente la ley de los relojes originales, también en las filas revisitadas. Las posiciones relativas al eje $cs$, divididas por $R$, cambian en módulo a lo sumo en dos. En el bloque $\ell$ añadiremos a la copia la marca
$$
              (u,x)=(t_\ell+a,\ z_\ell+e)
$$
después de considerar el experimento de (810) en los relojes sin esa marca.

En cada copia fijamos tres intervalos
$$
 \begin{aligned}
    J_-&=[\alpha+dT,\alpha+2dT],\\
    J_0&=[\alpha+2dT,\beta-2dT],\\
    J_+&=[\beta-2dT,\beta-dT].
 \end{aligned}
$$
Toda marca así añadida queda en el interior de $J_0$. En el ambiente con las adiciones, al que llamaremos imagen, haremos el conteo mediante cotas que se justificarán bajo la ley ordinaria de las copias.

## 3. Referencias que resisten la retirada de las marcas

Trabajemos en las copias con unidades $T,B,R$ y ancla espacial cero. Exigimos acceso entre todas las puntas con coordenadas transversales de módulo $\le A+5$ en la misma copia, a distancia temporal al menos $dT$. Llamamos $G$ al éxito en todas las copias. Bajo la ley ordinaria, $\mathbb P(G^c)\le C_r T^{-r}$ para todo $r$ fijo, por (657) a $\rho=1/T$. En $G$ sea $V\ge1$ una cota simultánea del módulo de estos máximos $Z^*/B$ y de la constante en los techos de (655) en todas las copias. La tomamos con momentos uniformes de todo orden, y fuera de $G$ le damos valor uno.

En efecto para los máximos de módulo grande $h$ se usa (657) con $\rho=(C/h)^{8/\theta}$ hasta $h=C T^{\theta/8}$, aumentando el exponente en la probabilidad de fallo. Para el resto basta (657) en $1/T$ y Cauchy con la cota cruda en acceso. Ésta en toda norma fija es $O_A(T)$ incluso antes de dividir por $B$, por la cuenta factorial de 001 §1 sobre las $O_A(T)$ puntas finales posibles, prolongando por espera hasta la última fecha. Los techos pueden escogerse medibles por los supremos en (655).

Supongamos que rige $G$ en la imagen. Al retirar las $m$ marcas agregadas, todo techo para un tramo de la imagen sigue valiendo pues sólo se quitan opciones. Cada conexión de referencia entre $l\in I_0(A)$ y $j\in I_T(A)$ tiene en los relojes leídos antes de insertar una opción de ganancia $\ge-2mVB$. En efecto, fijamos en los cortes de los bloques sitios redondeados del eje $cs$. En cada bloque se conectan sus puntas, ya trasladadas, pasando en la fecha $u$ por un sitio a distancia a lo sumo dos de $cu$ **distinto de la fila $x$ insertada**. Se usan dos máximos en la imagen, con las duraciones y puntas que admite $G$. El primero termina en ese otro sitio después de la marca y por ello no pudo usarla. El segundo parte después de ella. No hay marcas simultáneas, propiedad cierta en las inserciones para casi todos los parámetros y en todas las retiradas bajo la ley ordinaria. Así ambos tramos sobreviven al retirar la marca. Se deshacen las traslaciones y se concatena. El premio corregido es invariante bajo (811).

Para cualquier óptima de (809) en el fondo sea $D$ su diámetro en $(i-cs)/R$ sobre todo el tiempo original. La suma de los diámetros de sus restricciones a los bloques es al menos $D$. Sumamos los techos en (655) de esas restricciones en las copias. Todas las puntas vistas en las copias están en radio $A+2+D$ en sus coordenadas. Usando el piso anterior y (809),
$$
   -2m V-L(1+A+D)^{3/4}\le Z/B
                 \le C V(1+A+D)^\xi-a_0D .
 \tag{812}
$$
Aquí $a_0>0$ y $\xi<1$. Absorbiendo las potencias menores que uno obtenemos una cota polinómica en $1+V+L$ para $D$ y para el módulo de $Z/B$. El mismo tipo de piso para $Z/B$ en cada bloque se obtiene descontando los techos en los demás.

En el suceso de (810) fijemos para cada $\ell$ una de las óptimas que pasa por $z_\ell$ a $t_\ell$. Su restricción al bloque $\ell$ es óptima entre sus propias puntas. En la copia trasladada, insertar la marca permite sumar uno por permanencia. Por lo tanto **toda** óptima en la imagen entre esas dos puntas debe usar la marca. Tomamos en particular la geodésica inferior de 092 §3. Sus puntas están en el radio polinómico anterior y tiene al menos el piso de la antigua restricción. De nuevo (655) en la imagen le acota el diámetro por un polinomio, y descontando los techos de prefijo y sufijo le acota por debajo el premio de todo subtramo.

En conclusión, con una sola variable
$$
                    W=C(1+V+L)^{C'}
 \tag{813}
$$
de constantes suficientemente grandes, se tiene $D_z\le W$ y en cada copia la marca se cuenta en la familia siguiente de la imagen. Se consideran todas las geodésicas inferiores entre cualesquiera dos puntas a fechas $\alpha+a,\beta+a$ para algún $0\le a\le dT$ que se mantienen en $|i-cs|\le WR$ y tienen $Z\ge-WB$ en todo subtramo. Se cuentan sus marcas usadas en el interior de $J_0$. No se exige que esas rutas de una copia sigan perteneciendo a un óptimo global de las copias reunidas.

## 4. Un número acotado de tramos centrales

Sea $M_\ell$ la cantidad de marcas distintas así contadas en la copia $\ell$, bajo la ley ordinaria del conjunto de copias y con $W$ de (813). Para todo $r\ge1$
$$
                    \|M_\ell\|_r\le C_r(1+L)^{P_r}T .
 \tag{814}
$$
Detallamos la cuenta. Sean $N_-,N_+$ los tamaños máximos de subfamilias con caminos disjuntos en $J_-$ y $J_+$ respectivamente, incluyendo las dos caras. En $W\le k^{1/4}$, para que alguno sea $\ge k$ hace falta que existan $k$ tramos ordenados, sin marcas usadas en común, con ancho y pérdida $\le C_d k^{1/4}$ en unidades de $dT$ por (654). El orden se sigue de los saltos unitarios y la disjunción, y el uso de una misma marca implicaría coincidencia en su cara posterior. Por (664) con $\lceil\sqrt k\rceil$ pasos el coste es $\le C\exp(-a_1 k^{3/2})$ para $k$ grande con $k\le T^{3/2}$ y $T$ grande, pues la duración de paso supera $s_0$. Para $k>T^{3/2}$ y $W\le k^{1/4}$ el suceso es vacío, pues hay a lo sumo $1+2k^{1/4}R$ sitios en cualquier corte y $R\le C T^{2\Theta}$ con $2\Theta<1$. En esta cuenta se usa la probabilidad ordinaria de existencia de los tramos, sin condicionar en $W$. Sumando la cola de $W>k^{1/4}$ mediante momentos de orden suficientemente grande de (813), resulta $\|N_\pm\|_r\le C_r(1+L)^{P_r}$.
Dos geodésicas inferiores que se encuentran tanto en $J_-$ como en $J_+$ coinciden en todo $J_0$, pues entre dos encuentros ambas son inferiores para las mismas puntas por sustitución. Tomemos un representante por restricción distinta a $J_0$. En el orden parcial dado por estar estrictamente a izquierda en todo $J_-$, toda cadena tiene longitud $\le N_-$. Dos representantes incomparables tienen un encuentro en $J_-$ y por consiguiente están disjuntos en $J_+$. Agrupando por máxima longitud de cadena que termina en cada representante, se deduce que hay a lo sumo $N_-N_+$ restricciones distintas a $J_0$. El argumento vale en ambas caras de cada salto. Los cortes deterministas carecen de marcas casi seguramente.

Una trayectoria óptima que permanece en su propia fila cuando suena debe cobrar. Luego su restricción central determina también las marcas usadas allí. Sea $\mathcal N$ la longitud máxima de una lista en la copia hacia alguna fila posible al terminar $J_0$ dentro del tubo de radio $WR$. En $W\le h$ hay $O(1+hR)$ filas finales para esa consulta. Por 001 §1, para $h\ge C T$,
$$
        \mathbb P(\mathcal N>h)
          \le\mathbb P(W>h)+C(1+hR)e^{-a_2h}.
$$
Esto da $\|\mathcal N\|_r\le C_r T(1+L)^{P_r}$. De $M_\ell\le N_-N_+\mathcal N$ y Hölder sigue (814).

Todas las cuentas son medibles. Se agota por cotas enteras para $W$, en cada una de las cuales las filas de los extremos están en un intervalo finito y los conos de listas se pueden agotar por cajas. En cada caja se parte la variación de $a$ por las caras de las marcas. Las listas y los óptimos para dos filas dadas se determinan en cada pieza. Las desigualdades de posición y premio en todo subtramo se comprueban en los extremos de los fragmentos entre marcas incluyendo las dos caras, mediante desigualdades afines en $a$. Se admiten las fronteras de las piezas de la partición.

## 5. Integración en espacio y tiempo

Sea $p_z$ el miembro izquierdo de (810) y
$$
    \Lambda=dT(1+\lfloor R\rfloor).
$$
Integramos el suceso original sobre los parámetros independientes $(a,n)$ de cada bloque con medida de Lebesgue por conteo. La integral de las probabilidades es $\Lambda^m p_z$. En cada copia la aplicación $(a,n)\mapsto(u,x)$ preserva esa medida y es inyectiva. Su imagen es una banda determinista $\mathcal B_\ell$ de medida $\Lambda$ en $J_0$ por filas. Sea $P_\ell$ su número de marcas bajo la ley ordinaria.

Por §3, en la imagen de las inserciones, si ocurre el suceso del fondo y vale $G$, cada una de las $m$ marcas insertadas es contada y además $D_z\le W$. Si falla $G$ sólo exigimos que las marcas estén en las bandas. La fórmula de Mecke aplicada una vez por copia, con el indicador del suceso en la imagen, da
$$
     \Lambda^m p_z
       \le \mathbb E\left[\mathbf1_{\{D_z\le W\}}\prod_{\ell=1}^m M_\ell\right]
          +\mathbb E\left[\mathbf1_{G^c}\prod_{\ell=1}^m P_\ell\right].
 \tag{815}
$$
En la primera cuenta se ampliaron las bandas a todo el interior de los intervalos centrales. Las variables del lado derecho están bajo la ley original del producto. La fórmula se obtiene también separando un punto de cada una de las $m$ series de Poisson en las bandas, con los demás relojes fijados.

El primer término de (815) es $\le C T^m(1+L)^P(1+D_z)^{-p}$ por Hölder, (813) y (814). El segundo es $\le C_r\Lambda^m T^{-r}$ para cualquier $r$ fijo por Cauchy y los momentos de Poisson. Si $\max_\ell |z_\ell|\le C_3 T$ con $C_3$ fijo, entonces $R\le CT$ y $D_z\le CT$ y esa cota sirve eligiendo $r$ suficientemente grande. Fuera de ese rango con $C_3$ grande, el suceso original requiere al menos $\max_\ell |z_\ell|/2$ pasos hacia alguna fila de $I_T(A)$, con probabilidad $\le C(1+T)\exp(-a_3\max_\ell|z_\ell|)$ por 001 §1. Queda probado (810).

## 6. Consecuencias

Para cualesquiera conjuntos deterministas $D_\ell$ de sitios de cardinal $|D_\ell|$,
$$
 \mathbb E\prod_{\ell=1}^m|\mathcal S_{t_\ell}\cap D_\ell|
      \le C(1+L)^P
              \prod_{\ell=1}^m \min(1,|D_\ell|/R).
 \tag{816}
$$
Basta sumar (810) con $p>2m$ separando la cola en el producto de $m$ factores de exponente $p/m$. En recta, incluido el plano, sirve $L=1$. En equilibrio minimizante o recta de edad previa arbitraria, independiente de los relojes de la losa, se usa
$$
                 L=1+\sup_i\frac{|h_i-h_0+qi|}
                                       {B(1+|i|/R)^{3/4}} .
$$
Tiene momentos uniformes de todo orden por (559) en radios $2^j R$, $j\ge0$. Se aplican (810) y (816) a entrada fija y luego se integra. En particular para cualquier $\eta>0$ en un conjunto de entradas de probabilidad $\ge1-\eta$ se tienen esas cotas condicionalmente con constantes según $\eta$.

Para una pareja fija en las ventanas o un destino fijo con esas entradas, elijamos cualquier óptima mediblemente. En semilla y falta de acceso usemos el eje redondeado en los cortes. El fallo de acceso es menor que toda potencia inversa por (657), así que se conserva la cota conjunta para el vector de sitios elegidos. Por (810) para una fecha, las distancias al eje divididas por $R$ tienen momentos de todo orden y la probabilidad de un intervalo de radio $\epsilon R$ es $\le C(2\epsilon+1/R)$. Tomándolo en torno a la media se obtiene el orden $R^2$ de la varianza, incluso como piso para la media de la varianza condicional en entrada aleatoria. Por (795), $R\asymp T^{2/3}$.

Todo límite en ley del vector de posiciones centradas por $ct_\ell$ y divididas por $R$ tiene densidad conjunta acotada, con decaimiento más rápido que cualquier potencia en el sentido de una envolvente para la densidad. Basta (810) en cajas abiertas acotadas, sumas de Riemann, Portmanteau y aproximación de abiertos por intervalos rectangulares. Esta conclusión vale para las posiciones de la geodésica de cualquier límite del campo entre puntas dadas, por 091 §6 y 093 v1 §6. Mantiene fijas la cantidad de cortes y su separación macroscópica. No se obtiene de aquí continuidad de la densidad.

