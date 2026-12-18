# Anticoncentración lineal en un corte interior, incluidos todos los empates

2026-12-15 03:35:03 -0300, Santiago de Chile. **Propuesta nueva para revisión adversarial.** Se obtiene una cota $C |J|/R_T$ para la probabilidad de que **alguna** geodésica pase por un conjunto fijo $J$ de sitios a una fecha interior determinada. En semilla se admiten simultáneamente todas las parejas de dos ventanas macroscópicas. La prueba da también la recta, el plano y el equilibrio, e incluso una versión condicional en la entrada. El argumento usa el conteo de 092 §3 a ambos lados de un tramo central y la inserción de 001, promediada en tiempo y espacio. No se precisan identificación del paisaje, franjas forzadas, unicidad de los óptimos ni comparación de gradientes óptimos y estacionarios.

Fuentes internas de la copia del 15 de diciembre, con los doce primeros dígitos de SHA-256. [001 v2](../avances/001_insercion.md) §§1–3 (`94519088611d`), [088 v1](../avances/088_duplicacion.md) §§1 y 6 (`a4dd657f7914`), [091 v1](../avances/091_tramos.md) §§1–4 (`b8016e728371`), [092 v1](../avances/092_ramas.md) §§2–3 (`f08fdb43135a`). Para el perfil estacionario basta (607), o (559) de 085 v1 §§4,6 con 086 v1 §13. Sólo para expresar los exponentes en potencias clásicas se invoca (795) de [109 v1](../avances/109_exponentes.md) §2 (`c70330127fcd`), dependiente de 108 v1.

## Enunciado y ley

BD clásico bilateral en $\mathbb Z$, Poisson independientes de tasa uno, una permanencia en la columna que suena cobra uno y un salto a esa columna desde una vecina cobra cero. Es posible omitir marcas. Se usan los mismos relojes al retornar.
Fijamos un compacto interior de pendientes $r$, $c=v'(r)$, $B=\sigma_T(r)$, $R=B^2=w_T(r)$ como en (620), con $T$ grande real. En un camino de $i$ a $j$ sobre $(a,b]$, $Z$ es el número de permanencias cobradas más $r(j-i)-(b-a)v(r)$. Escribimos $Z^*_{a,b}(i,j)$ para el máximo, con $-\infty$ sin acceso y **sin piso**. Sólo se consideran geodésicas que realizan un valor finito. Se usa la posición posterior en los cortes.

Fijemos $A\ge1$ y $0<\delta<1/2$. Por traslación tomamos como eje $ct$. Escribamos $I_t(A)=\{i\in\mathbb Z:|i-ct|\le A R\}$. A la fecha $t\in[\delta T,(1-\delta)T]$ sea $\mathcal S_t$ el conjunto de **todas** las posiciones de las óptimas desde $I_0(A)$ a $I_T(A)$, maximizando para cada pareja por separado. En la ley ordinaria de los relojes, para $p\ge0$,
$$
    \mathbb P\{z\in\mathcal S_t\}
       \le \frac{C_{A,\delta,p}}R
                     (1+|z-ct|/R)^{-p},\qquad z\in\mathbb Z.
    \tag{IG1}
$$
En particular $\mathbb E\#\mathcal S_t\le C$ y
$$
    \mathbb P\{\mathcal S_t\cap J\ne\varnothing\}
                         \le C_{A,\delta}|J|/R                       \tag{IG2}
$$
para todo conjunto determinista de filas, con $|J|$ su cardinal. El control es uniforme para cada $t$ determinista. La simultaneidad sobre los extremos permite escogerlos incluso al ver los relojes. No es un supremo sobre las fechas dentro del suceso.

Hay una ampliación útil. Dado $L\ge1$ determinista, sea $\mathcal S_t(A,L)$ la unión de las posiciones de todas las geodésicas punto a punto hacia $j\in I_T(A)$ y desde cualquier $i\in\mathbb Z$ con
$$
  Z^*_{0,T}(i,j)\ge
       \min_{l\in I_0(A)}Z^*_{0,T}(l,j)
                      -L B(1+|i|/R)^{3/4}.                       \tag{IG3}
$$
Si el mínimo es $-\infty$, la condición no restringe los pares accesibles. Afirmo (IG1) y (IG2) para esta unión, multiplicando las cotas por $C(1+L)^P$ con $P$ fijo según los parámetros del enunciado y $p$.

En efecto, esto contiene la afirmación de semilla y todas las elecciones óptimas desde un perfil $f$ tal que exista $l\in I_0(A)$ con $f_l$ finito y
$$
   f_i+ri-(f_l+rl)\le L B(1+|i|/R)^{3/4}
                             \quad(i\in\mathbb Z).                \tag{IG4}
$$
Se compara la oferta ganadora con la de $l$. Los premios de entrada pueden ser $-\infty$. En la recta $f_i=-ri$ vale (IG4) con $L=1$, incluido el plano $r=0$. En equilibrio minimizante independiente de los relojes posteriores se toma $l=0$ y
$$
 L=1+\sup_i\frac{|h_i(0)-h_0(0)+ri|}{B(1+|i|/R)^{3/4}} .
$$
Tiene momentos de todo orden uniformes por (607), aplicando la cota maximal en radio $\lceil 2^kR\rceil$ desde $k=0$ y sumando $C_p2^{-k/4}$ en los anillos. Se condiciona primero en la entrada y luego se integra. También sirve una recta de edad previa determinista arbitraria por (559).

## Dos ventanas de fechas y una familia auxiliar

Póngase $d=\delta/8$. Sobre los relojes de $[0,(1+d)T]$ usemos a la vez
$$
 0\le a\le dT,\qquad T\le b\le(1+d)T,\qquad j\in I_b(A'),
         \qquad A'=A+3,\quad L'=4L.
$$
Admitimos el origen $i$ si hay acceso y
$$
  Z^*_{a,b}(i,j)\ge
        \min_{l\in I_a(A')} Z^*_{a,b}(l,j)
           -L' B(1+|i-ca|/R)^{3/4}.                            \tag{IG5}
$$
Para cada cuádrupla admitida $(a,i;b,j)$ tomamos la **geodésica inferior** entre esas puntas, en el sentido de 092 §3. Sea $\mathcal C$ la familia resultante. La usaremos únicamente en la imagen de una inserción. Nunca se pide que la ruta de partida sea extrema.

Todos los experimentos anteriores tienen realización simultánea medible. En efecto las filas finales posibles pertenecen a un intervalo de $O_A(1+T)$ sitios. Prolongando por espera desde $b$ hasta $(1+d)T$, cada lista de cualquier experimento es una lista hacia una de esas filas en el intervalo mayor. Sea $\mathcal N$ el máximo largo de tales listas, incluyendo tanto saltos como cobros. Por (562) o 001 §1,
$$
 \mathbb P\{\mathcal N\ge k\}\le C_A(1+T)e^{-c_1k}
              \quad(k\ge C_1 T),\qquad
 \|1+\mathcal N\|_p\le C_{p,A}T.                                \tag{IG6}
$$
Luego las posiciones y las marcas se limitan a una caja finita aleatoria, a distancia $\le\mathcal N$ de las posibles filas finales. Para hacer las verificaciones se pueden usar cajas deterministas crecientes y estabilización.
En una caja fija se enumeran las caras de las marcas para $a,b$ y los cambios de las ventanas de filas. En cada pieza las listas, los máximos físicos y las elecciones extremas son constantes y el centro temporal común se cancela en (IG5). La restricción restante en $a$ es una desigualdad en $|i-ca|$. Se pueden comprobar también las fronteras de las piezas. Esto cubre los sucesos existenciales y conteos que siguen.

### Control de todas las rutas consideradas

Hay $U\ge1$ aleatoria tal que para **todas** las óptimas de las cuádruplas admitidas,
$$
 \sup_{a\le s\le b}\frac{|\pi(s)-cs|}{R}\le U,\qquad
            Z_{\rm tramo}\ge-U B\ \text{en cada subtramo},\qquad
                  \|U\|_p\le C_{p,A,\delta}(1+L)^{P_0}.         \tag{IG7}
$$
Se pueden incluir todas las caras en los subtramos. El exponente $P_0$ es una constante fija.

Para probarlo, en (657) usamos el compacto de las ventanas de fechas y las ventanas espaciales de radio $A'$ en las dos puntas. Hay margen temporal $1-d$. Sea $E$ el éxito de acceso de todos esos pares, cuyo fallo cuesta $O_p(T^{-p})$ para cualquier $p$ por (657) a $\rho=1/T$. Sobre $E$ sea $H$ el máximo del módulo de $Z^*/B$ en el compacto y fuera de $E$ sea cero. Tiene momentos uniformes de todo orden. En efecto para $C\le h\le C' T^{\theta/8}$ se usa en (657) $\rho=(C'/h)^{8/\theta}$, ajustando las constantes y aumentando el orden de la cota de fallo. En el extremo superior y sobre el fallo a $\rho=1/T$, se aplica la cota cruda $C_A(T+\mathcal N)$ y Cauchy. En todo esto puede agrandarse la losa como en 091 §4.

En $E$, sea $D$ el diámetro transversal de una ruta admitida, en unidades de $R$.
 Por (655) desde la punta final y por (IG5),
$$
      -H-L'(1+A'+D)^{3/4}\le Z/B\le C_A V-k D
$$
con $k>0$ y $\|V\|_p\le C_p$. Se absorbe $L'D^{3/4}$ con la mitad de $kD$ y $C(L')^4$. Esto controla $D$ y el piso total con un polinomio en $1+H+V+L$. Para el piso de cualquier subtramo se descuentan los techos de (655) del prefijo y el sufijo, anclados respectivamente en la punta inicial y final. El factor de posición para la inicial es $\le (1+A'+D)^\xi$. Así basta otro polinomio fijo. En $E^c$ se toma $U=C_A(1+T+\mathcal N)$ y se pagan sus momentos por Cauchy con la probabilidad del fallo. Esto prueba (IG7).

### Cuántas restricciones completas hay en el centro

Sean
$$
       I_-=[dT,2dT],\quad I_0=[2dT,(1-2d)T],\quad
                    I_+=[(1-2d)T,(1-d)T].
$$
Aquí los tres $I$ sin argumento espacial son intervalos temporales. Sus extremos deterministas no tienen marcas casi seguramente. Sean $D_-,D_+$ los tamaños máximos de subfamilias de $\mathcal C$ con tramos mutuamente disjuntos en $I_-$ y en $I_+$, respectivamente, exigiendo disjunción de posiciones en ambas caras. Entonces
$$
        \|D_-\|_p+\|D_+\|_p\le C_{p,A,\delta}(1+L)^{P_p}.        \tag{IG8}
$$
En efecto los caminos disjuntos están ordenados por saltos unitarios y no usan marcas comunes. Para $k$ grande, en $U\le k^{1/4}$ la existencia de $k$ de estos caminos permite usar (664) en la losa de duración $dT$, con parámetros de ancho y pérdida $\le C_d k^{1/4}$ por (654).
 Para $k\le C_2T$, $m=\lceil\sqrt k\rceil$ deja $dT/m\ge s_0$ si $T$ es bastante grande y (664) cuesta $C e^{-c k^{3/2}}$. Esta cuenta se hace sin condicionar en $U$. Para $k>C_2 T$ usamos el número de posiciones posibles en un corte, $\le C_A(1+T)+2\mathcal N$, y (IG6), con $C_2$ grande fijo. La cola de $U>k^{1/4}$ se paga por (IG7) a orden arbitrario. Queda (IG8).

Sea $N$ la cantidad de restricciones distintas de elementos de $\mathcal C$ al intervalo central **entero** $I_0$. Entonces determinísticamente
$$
                           N\le D_-D_+.                          \tag{IG9}
$$
En primer lugar, todo tramo entre dos cortes de una geodésica inferior es el inferior hacia esas puntas a esos tiempos. De haber un premio mayor se sustituiría el tramo, y si hubiera otra óptima que bajara de él en alguna posición se podría hacer lo mismo, contradiciendo la minimalidad simultánea. Esta sustitución permite dos caras de cada marca sin cobrarla dos veces. Por tanto dos elementos de $\mathcal C$ que tienen algún encuentro en $I_-$ y también algún encuentro en $I_+$ coinciden entre los encuentros. En particular no representan dos restricciones centrales distintas.

Tomamos un representante por restricción. Ordenemos parcialmente por estar estrictamente a izquierda en todo $I_-$, incluyendo las dos caras de los saltos. La máxima longitud de cadena es $\le D_-$. Dos representantes incomparables tienen un encuentro en $I_-$, pues dos trayectorias que no se tocan no pueden cambiar de orden. Así están forzosamente disjuntos en $I_+$. Agrupando por la longitud de la cadena máxima que termina en cada representante se obtienen $\le D_-$ clases de incomparables, cada una de tamaño $\le D_+$. Eso prueba (IG9). No se utiliza una regla de orden entre los orígenes y destinos de las distintas consultas.

En una trayectoria óptima, un sitio que no cambia al sonar su propia columna necesariamente cobra la permanencia. Si se hubiera omitido se ganaría uno añadiéndola. Las otras marcas usadas son los saltos observables en la trayectoria. Por ello la restricción central determina sus marcas usadas en el interior de $I_0$. Sea $N_{\rm marcas}$ el número de marcas distintas del interior de $I_0$ usadas por algún miembro de $\mathcal C$. Por (IG6), (IG8), (IG9) y Hölder se tiene
$$
    N_{\rm marcas}\le N\mathcal N,\qquad
        \|N_{\rm marcas}\|_p\le C_{p,A,\delta}(1+L)^{P'_p}T.     \tag{IG10}
$$
Este control ya se refiere al ambiente ordinario en el que se observarán las imágenes.

## La inserción y los dos promedios

Supongamos que para alguna cuádrupla admitida en (IG5) una óptima cualquiera pasa por $z'$ a la fecha $u$ del interior de $I_0$ sin marca. Insertamos una en $(u,z')$. Puede cobrarse por permanencia, por tanto el máximo de **ese par** aumenta al menos uno. Toda geodésica nueva de ese par debe usar la marca insertada, pues omitiéndola ya era factible en el fondo.

Hay que comprobar la admisibilidad en la imagen. Si el mínimo de las ofertas de referencia de (IG5) no subió, el mismo par sigue admitido. Si subió, tómese un origen $l$ que realizaba el mínimo anterior en $I_a(A')$. Su máximo también debió subir y todo óptimo nuevo de $(a,l;b,j)$ usa la marca. Este segundo par ya está admitido por tener origen en $I_a(A')$. Se incluye el caso de un mínimo que pasó de $-\infty$ a un valor finito. Así en los dos casos la marca insertada se cuenta en $N_{\rm marcas}$ de la imagen, aunque en el fondo no hubiera una óptima inferior en esa posición.

Fije $z$ y escriba $p_z=\mathbb P(z\in\mathcal S_t(A,L))$. Para cada $a\in[0,dT]$ y $0\le m\le\lfloor R\rfloor$ entero traslade el experimento de (IG3) en el tiempo por $a$ y en el espacio por
$$
              e(a,m)=\lfloor ca\rfloor+m.
$$
El suceso de paso por $z'=z+e(a,m)$ a $u=t+a$ tiene probabilidad $p_z$ por estacionariedad de Poisson. Cada cuádrupla aceptada tras ese traslado está entre las de (IG5), con $b=T+a$. En efecto las dos ventanas trasladadas caben en las ampliadas y ampliar la de referencia sólo reduce su mínimo. En el origen trasladado $i'=i+e(a,m)$ se tiene $1+|i|/R\le3(1+|i'-ca|/R)$, absorbido por $L'=4L$. El tiempo $u$ queda estrictamente dentro de $I_0$.

En cada suceso trasladado, la inserción que acabamos de describir produce una marca contabilizada por (IG10) en ese lugar. Además la posición posterior de la ruta que la usa es $z'$, pues el cobro o salto sólo ocurre en la columna que suena. Por (IG7) en la imagen,
$$
                    U\ge |z-ct|/R-2 .
$$
Para un mismo $u$ las columnas $z'$ son distintas al variar $m$, y $du=da$. Integrando y escribiendo $F_{u,x}(\omega)$ para el indicador de que la marca $(u,x)$ se cuenta en el ambiente $\omega$, por Mecke se obtiene
$$
 \begin{aligned}
 dT(1+\lfloor R\rfloor)\,p_z
  &\le \int_t^{t+dT}\sum_{x\in\mathbb Z}
       \mathbb E\!\left[F_{u,x}(\omega+\delta_{u,x})
             \mathbf1_{\{U(\omega+\delta_{u,x})\ge |z-ct|/R-2\}}\right]\,du\\
  &\le\mathbb E[N_{\rm marcas}
             \mathbf1_{\{U\ge |z-ct|/R-2\}}]\\
  &\le C_{A,\delta,p} T(1+L)^{P}
                            (1+|z-ct|/R)^{-p}.
 \end{aligned}                                                    \tag{IG11}
$$
En la segunda línea quedan los relojes ordinarios. Sólo se amplió el intervalo de conteo a todo el interior de $I_0$. En la tercera se usaron Cauchy y (IG7), (IG10). Esto prueba (IG1) ampliada. El factor $T$ de las marcas se cancela contra el promedio temporal. Este promedio preserva la probabilidad inicial porque se trasladan simultáneamente ambas fechas extremas y la fecha del corte. La desigualdad también prueba que basta considerar una ventana finita de columnas y agotar por Tonelli.

## Consecuencias para las tres lecturas

Tome una pareja determinista en las ventanas anteriores, o bien un destino y la recta, el plano o el equilibrio. Se permite determinar una ruta por cualquier regla medible de desempate. Sea $X_t$ su sitio en el corte interior y para la semilla adoptemos el entero más próximo a $ct$ cuando falte acceso. La probabilidad de este fallo es menor que cualquier potencia inversa por (657), así que también se puede condicionar en acceso para esa pareja. Entonces, escribiendo $C$ para constantes que pueden depender de $\delta,A$ y del compacto de pendientes,
$$
 \begin{aligned}
   \sup_{z\in\mathbb Z}\mathbb P(X_t=z)&\le C/R,\\
   \|X_t-ct\|_p&\le C_p R,\\
   d_1R^2\le\operatorname{Var}X_t&\le C R^2 .
 \end{aligned}                                                   \tag{IG12}
$$
La segunda cota se deduce sumando (IG1) a orden mayor que $p+1$. La tercera por ella y el complemento del intervalo de radio $\epsilon R$ en torno a la media, con $\epsilon$ fijo pequeño. En las lecturas a destino solo se traslada el eje hasta que $y-cT$ quede en la ventana de referencia, por ejemplo anclando en el entero más próximo a $y-cT$. Así en (IG12) puede usarse también $y-c(T-t)$ como centro de posición. En semilla sirve la interpolación lineal entre los extremos pues dista $O_A(R)$ de la característica.

Todo límite subsecuencial de la posición centrada y dividida por $R$ tiene densidad acotada. En efecto la probabilidad de un intervalo abierto fijo de longitud $v$ en esas unidades es $\le C(v+2/R)$ antes del límite. La cota pasa por Portmanteau y se extiende por cubiertas. Los momentos fijos convergen en cada subsucesión convergente en ley por (IG12) a órdenes superiores. Al usar (795) se obtiene entonces, uniformemente en pendientes de un compacto interior,
$$
 \mathbb P\{\text{alguna óptima pasa en }t\text{ por }J\}
            \le C |J| T^{-2/3},\qquad
                 \operatorname{Var}X_t\asymp T^{4/3}.             \tag{IG13}
$$
En particular la potencia de la longitud relativa del intervalo en la cota es uno, hasta conjuntos de un solo sitio. La conclusión en escalas adaptadas no usa (795).

Con perfil inicial de equilibrio, para cada $\varepsilon>0$ se puede imponer a la entrada $L\le C_\varepsilon$ con probabilidad $\ge1-\varepsilon$. En esas entradas (IG1)–(IG2) y (IG12) valen condicionalmente con constantes según $\varepsilon$. Se puede por ello sustituir la media en el argumento de no concentración por cualquier predictor medible en la entrada. Se obtiene en particular un piso $cR^2$ para el promedio de la varianza condicional.

### Alcance y puntos para verificar

* En (IG8) los tramos del lado izquierdo y del derecho se cuentan por separado, en los relojes ordinarios. No hay independencia supuesta entre la familia y ninguna de las losas. El uso de (664) sólo pide existencia de tramos disjuntos con el tubo y piso indicados.
* La cota del número de restricciones centrales se refiere inicialmente a elecciones inferiores consistentes. Un empate arbitrario podría formar dos rutas que se separan y se reúnen. El cambio de una marca en (IG11) evita aplicarles (IG9) en el ambiente de partida.
* En (IG5) el mínimo de referencia puede cambiar al insertar. Si aumenta, una de las filas compactas ya obliga al uso de la marca. La desigualdad no depende de que una misma pareja prevalezca después del cambio.
* En el límite se obtiene densidad de cada posición elegida mediante convergencia de las trayectorias o de su marginal. Para interpretar la posición de una geodésica del núcleo límite con extremos fijos se puede usar además [093 v1](../avances/093_franja.md) §6 (`e39aa79cbc7d`). No afirmo que todas las geodésicas de parejas excepcionales del límite sean aproximables por óptimas discretas.
* El argumento requiere márgenes positivos de tiempo en ambos lados. No da el orden con la distancia a una punta cuando ésta es $o(T)$, ni identifica la densidad o su soporte. Para el origen libre las estimaciones de 092 §§4–5 conciernen a elecciones extremas.

---

## Adenda. Direcciones libres y cortes próximos a una punta

2026-12-15 03:38:28 -0300, Santiago. La demostración principal se limita a fracciones interiores. Añadiendo (795), la cola espacial en (IG1) y un argumento diádico se puede quitar esta restricción para semilla, y hacia la punta prescrita en entrada libre. Mantengo esta ampliación separada para revisión.

### Sumar los centros de las direcciones

Sea $\mathcal J$ un compacto de direcciones interiores, con una ampliación compacta con margen dentro de $\mathcal I$. Para $t/T\in[\delta,1-\delta]$, fijemos un sitio de referencia $x_0$ y admitamos todas las parejas
$$
       |x-x_0|\le A T^{2/3},\qquad (y-x)/T\in\mathcal J .
$$
Entonces
$$
    \mathbb P\{\exists\text{ una geodésica de esas parejas en }z
                      \text{ a fecha }t\}\le C T^{-2/3}.         \tag{IG14}
$$
También vale con $|y-y_0|\le A T^{2/3}$ en vez de la restricción sobre $x$. Son parejas punto a punto, incluso si los dos extremos se escogen con todo el ambiente. La cota cubre todos los empates.

Tomamos $c_l=l T^{-1/3}$ en la ampliación, para enteros $l$. Para cada pareja se escoge el centro más próximo a su velocidad efectiva. La fila $y$ cae en la ventana de centro $x_0+c_l T$ y radio $(A+1)T^{2/3}$. Usamos (IG1) y (795) a la pendiente dual de $c_l$, en un compacto común. Las constantes son uniformes en $l$, con el ancho convertido a las unidades de cada precio. La suma de las cotas a $p=2$ es
$$
        C T^{-2/3}\sum_l
           \big(1+|(z-x_0)/T^{2/3}-l t/T|\big)^{-2}
                           \le C_\delta T^{-2/3}.
$$
Para la ventana final se toma por eje la recta de pendiente $c_l$ terminada en $y_0$, redondeando su intersección con la entrada a una unidad. En la suma se reemplaza $t/T$ por $(T-t)/T$ y se invierte el signo de $l$. No hace falta invertir los relojes.

### Desplazamientos cerca de la punta

Sea $x$ fijo, todos los destinos con $(y-x)/T\in\mathcal J$ y $0<t\le T/2$. Entonces para cada sitio $z$
$$
      \mathbb P\{\exists\text{ alguna geodésica de }x
                 \text{ a esos destinos en }z\text{ a fecha }t\}
                      \le C(1+t)^{-2/3}.                         \tag{IG15}
$$
Con terminal $y$ fijo y todos los orígenes en ese mismo rango de direcciones, para $T/2\le t<T$ el lado derecho vale $C(1+T-t)^{-2/3}$. Así una pareja fija tiene anticoncentración lineal a la escala del tiempo hasta su punta más próxima. Basta sumar en los sitios permitidos de $J$.

Doy la prueba para el comienzo. Podemos suponer $t$ grande. Sea $T_j=2^{-j}T$ y tomemos $m$ máximo tal que $s=T_m\ge2t$, de modo que $2t\le s<4t$. Para cada camino considerado sea $a_j=(\pi(T_j)-x)/T_j$. Si $a_j$ está en el compacto ampliado, salvo un fallo de probabilidad $\le C_p T_j^{-p}$ para todo $p$,
$$
                |a_{j+1}-a_j|\le 2 T_j^{-1/6}.
$$
En efecto en duración $T_j$ consideramos determinísticamente cada uno de los $O(T_j)$ sitios del compacto de direcciones. Usamos para ese par su propia pendiente dual. Por (IG7), (795) y Markov, la oscilación respecto de su eje en todo el tramo es $\le T_j^{5/6}$ salvo error de cualquier potencia inversa aun sumando sobre los sitios.
 La restricción a $[0,T_j]$ de cualquier geodésica es una geodésica punto a punto hacia su posición en ese corte. Las pérdidas angulares suman $O(s^{-1/6})$, menor que el margen del compacto, y las probabilidades de fallo suman $O_p(s^{-p})$. Luego al llegar a $s$ todas las pendientes siguen en el compacto ampliado. Se aplica (IG14) en la losa de duración $s$ con $1/4<t/s\le1/2$, sin seleccionar de antemano la llegada. En la punta final se usan los segmentos $[T-T_j,T]$ y pendientes $(y-\pi(T-T_j))/T_j$, con la versión de ventana final de (IG14).

Para una lectura con entrada libre y terminal fijo, la probabilidad de que algún óptimo tenga dirección fuera de un compacto ampliado en torno a $c$ es $\le C_p T^{-p}$ a cualquier orden por (668) con (795). Se puede por tanto aplicar la versión final de (IG15) en el mismo ambiente. Para el equilibrio hay aún una simplificación. A cualquier fecha $0\le t<T$ se puede prolongar hacia atrás la evolución estacionaria hasta $t-(T-t)$, usando sólo la consistencia de 007 v2 y 095 v1 introducción. Todo óptimo original restringido a $[t,T]$ es óptimo desde el perfil de esa fecha y se le puede anteponer un óptimo desde la nueva entrada hasta ese sitio. Resulta una geodésica de entrada libre con corte central en $t$. (IG1) a duración $2(T-t)$ da para **todos** los empates de equilibrio la cota $C(1+T-t)^{-2/3}$ en cada sitio, incluido el corte inicial.

### Cotas superiores de momentos en la escala local

La misma idea con ventanas en lugar de sitios da para la pareja prescrita de velocidad $c_0=(y-x)/T$ en un compacto interior, con $s_*=\min(t,T-t)\ge1$,
$$
    \left\|\sup_\pi|\pi(t)-x-c_0 t|\right\|_p
                            \le C_p s_*^{2/3}.                    \tag{IG16}
$$
El supremo recorre todos los empates y es cero si falta acceso. En la punta final, para recta, recta de edad previa o equilibrio, sirve el centro $y-c(T-t)$ con escala $(T-t)^{2/3}$ para $T/2\le t\le T-1$.

En efecto sea $s_*=t$ en el lado inicial, $T_j,m$ como antes, y
$$
     D_j=\sup_\pi|\pi(T_j)-x-c_0 T_j|/T_j^{2/3}.
$$
En el lado final se reemplaza esto por el supremo a fecha $T-T_j$ respecto de $y-c_0T_j$, tomando $c_0=c$ para entrada libre. En esta última lectura el dato $D_0$ tiene todas las normas acotadas por (668), y en la pareja fija es cero. Fijemos $1<\lambda<2^{1/3}$ y, para $h_0\le h\le b_0 s_*^{1/3}$, tomemos umbrales
$$
               h_j'=h\lambda^{m-j}\qquad(0\le j\le m).
$$
Entonces $h_j'T_j^{-1/3}\le b_0$, y $b_0>0$ se elige pequeño para quedar con margen en el compacto ampliado de direcciones. Por (IG7) a precios móviles y (795), salvo fallo $\le C_p(h_j')^{-p}$ para todo $p$, para todas las geodésicas de longitud $T_j$ con la punta fija y la otra a distancia $\le h_j'T_j^{2/3}$ de la característica, el máximo desvío respecto de su propia cuerda es $\le \epsilon h_j'T_j^{2/3}$. Basta cubrir esa ventana con $O(1+h_j')$ ventanas de ancho $T_j^{2/3}$, usar la pendiente dual del centro de cada una y pagar el cambio de cuerda $O(T_j^{2/3})$ tomando $h_0$ grande según $\epsilon$. La unión se paga aumentando el orden en (IG7).

En éxito, si $D_j\le h_j'$ entonces
$$
 D_{j+1}\le(2^{-1/3}+2^{2/3}\epsilon)h_j'\le h_{j+1}'
$$
para $\epsilon$ fijo pequeño. Se incluye el control del tramo de nivel $m$, que da el desvío buscado en $t$ con umbral $C h s_*^{2/3}$ pues $T_m<4s_*$. Se usa la suma geométrica de fallos, incluido el de $D_0$, para una cota $C_p h^{-p}$. Más allá de $h=b_0 s_*^{1/3}$, en el fallo de esa última prueba se paga por Cauchy la cota cruda de todas las rutas mediante el cono desde la punta fija hasta el corte, de norma $O_p(s_*)$ por (562). Con $p$ suficientemente grande en las probabilidades esto da (IG16). Los $s_*$ acotados se cubren directamente por el mismo cono.

Junto con (IG15) se sigue el orden de la varianza $s_*^{4/3}$ para cualquier selección de geodésica si $s_*$ es suficientemente grande, con la convención de asignar el centro redondeado en falta de acceso a la pareja. Esta última excepción es de orden menor que toda potencia inversa de $T$. En recta, recta con edad previa y equilibrio, el mismo orden vale con $s_*=T-t$ en la mitad final.

### Entrada libre desde cualquier edad

Para completar el lado inicial en la recta, incluido el plano, se puede dar al menos una potencia para todos los empates. Para $h=T-t\ge1$, la continuación desde el corte hacia $y$ usa como entrada una recta de edad determinista, o el equilibrio, independiente del futuro. Denote por $\mathcal A$ sus orígenes ganadores incluyendo los empates. Toda posición de una óptima original en el corte pertenece a $\mathcal A$. Para cualquier intervalo determinista de sitios $J$,
$$
       \mathbb P(\mathcal A\cap J\ne\varnothing)
                        \le C (|J|/R_h)^\nu                       \tag{IG17}
$$
para algún $\nu>0$, pudiendo incluir $t=0$.

En efecto (679) de 093 v1 §5 da para el diámetro de los orígenes de óptimas la cota $C b^\tau$ de superar $b^{a_0}R_h$, con $b=1/B_h$. Para extender la demostración a esta entrada sin ventana finita se necesita únicamente sustituir la preparación de 093 §4. En (IG7) con horizonte $h$ se integra $L$ de (IG4) por (559). Así con fallo $C_p l^{-p}$ a cualquier orden se tiene en todas las óptimas confinamiento $lR_h$ y piso $-l B_h$ de todo subtramo. Con (655) y $V\le l$ se obtiene además (678), ya que la punta del subtramo aporta el factor $O((1+l)^\xi)$. Se toman $l=b^{-a_0}$ y las mismas mallas, franjas y umbrales de 093 §5. Para cada franja, los valores de los prefijos y sufijos fuera de la parte temporal probada se pueden calcular con la entrada fijada y el exterior. El máximo que evita la franja es exterior y cualquier sustitución interna conserva los extremos del tramo. Las consultas finitas están justificadas por el cono hacia el único destino. La excepción de (672) se paga por las celdas deterministas de las franjas y (674) por condicionamiento en el exterior, sin condicionar en que el confinamiento o el piso hayan ocurrido. Esto reproduce (679) para dos ganadores, incluyendo la posible separación a la fecha inicial.

Fuera de ese fallo el origen inferior pertenece a $J$ ampliado por $b^{a_0}R_h$ si hay algún ganador en $J$. Por (669) de 092 se obtiene
$$
          C(|J|/R_h+b^{a_0}+b^\tau).
$$
Como $b=R_h^{-1/2}$, basta $\nu=\min(1,a_0/2,\tau/2)$ para $|J|\ge1$. Para la elección extrema ya rige (669) sin pérdidas. (IG17) es más débil que el control lineal de los empates en la mitad final y en todo corte de equilibrio, pero da igualmente el orden $(T-t)^{4/3}$ para la varianza de cualquier selección de origen de la recta a cualquier edad, por (668) y (795) para $T-t$ grande.
