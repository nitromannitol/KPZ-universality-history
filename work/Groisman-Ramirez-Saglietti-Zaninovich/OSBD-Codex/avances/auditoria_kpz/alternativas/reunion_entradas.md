# Reunión cuantitativa de dos entradas de equilibrio

## 1. Un bloque entero de gradientes

Sea $K$ un compacto de precios interiores, $r,r'\in K$, $\Delta=|r-r'|$. En el instante $-T$, con $T\ge1$, tomamos dos entradas de leyes marginales $\mu_r,\mu_{r'}$, en cualquier acoplamiento independiente de los relojes posteriores. Las hacemos evolucionar con los mismos relojes hasta cero. Denotamos por $\eta,\eta'$ sus gradientes finales. Para un intervalo determinista $J$ de $m\ge1$ filas se tiene, con constantes locales y algún $\epsilon>0$,
$$
       \mathbb P\{\eta|_J\ne\eta'|_J\}
           \le C\min\{1,(m/R_T(r)+m\Delta^2)^\epsilon\}.
 \tag{Reunión-entradas}
$$
Las unidades $B_T,R_T=B_T^2$ son las de [22](../prueba/22_escalas.md). No se usa (CU), (IB) ni la identificación del campo. Se emplean el cálculo de [24](../prueba/24_tramos.md), los premios de [38](../prueba/38_relleno.md) y sólo la sección de [41](../prueba/41_coronas.md) sobre oscilaciones espaciales al principio de cada caja. A diferencia de una cota para la suma de módulos en [28](../prueba/28_mezcla.md), aquí se pide igualdad simultánea en el intervalo.

**Consecuencias.** A precios iguales, la ley conjunta de los gradientes de $J$ y cualquier dato del pasado hasta $-T$ en equilibrio ordinario dista en variación total de la ley producto de sus marginales a lo sumo $C\min(1,(m/R_T)^\epsilon)$. En efecto, se sustituye la entrada por una copia independiente del pasado y de los relojes posteriores. El mismo acoplamiento sirve para cualquier función medible de los dos datos. A precios distintos, en el acoplamiento básico estacionario ordenado, dejando crecer $T$ en (Reunión-entradas), para la primera discrepancia $J_\Delta$ desde la fila uno a un instante ordinario obtenemos
$$
     \mathbb P\{J_\Delta\le m\}
                        \le C\min\{1,(m\Delta^2)^\epsilon\}.
 \tag{Vacío-inferior}
$$
Para $0<\Delta\le1$, junto con (Vacío) de [27](../prueba/27_bernstein.md) resulta $\mathbb E[J_\Delta^p]\asymp_p\Delta^{-2p}$ para cada $p>0$. En efecto se integra el mayorante exponencial y se elige $m=\lfloor a\Delta^{-2}\rfloor$ con $a>0$ suficientemente chico para la cota opuesta, usando $J_\Delta\ge1$ cuando ese entero sea cero. Las dos colas excluyen concentración en cero y fuga al infinito de $\Delta^2 J_\Delta$ al disminuir $\Delta$. No se identifica aquí una ley límite.

## 2. Rango de escalas y entradas disponibles

En lo que sigue $c=v'(r)$, $j_v=v(r)$. Todos los premios se centran a $r$, incluso para la segunda entrada. A escala diádica $S=2^k$, $B=B_S(r)$ y $R=R_S(r)$ usamos el eje $i=z+ct$, con $z$ el extremo izquierdo de la lista de $m+1$ alturas necesarias para leer los gradientes de $J$, y las coordenadas
$$
       x=(i-z-ct)/R,\qquad
       U=(H(\pi)+r\,\Delta i-j_v\,\Delta t)/B .
$$
Para una trayectoria $\pi$ escribimos $H(\pi)$ por su número de cobros, $\Delta i,\Delta t$ por sus desplazamientos y $D'$ por la oscilación de $x$, incluidas ambas caras de las marcas. Se puede restar una constante por separado en cada perfil, siempre con la misma referencia al comparar candidatos de ese perfil.

Sea $\rho>0$ una constante pequeña a elegir, a lo sumo uno. Reducimos el horizonte si hace falta de manera determinista a
$$
   T_*=\min\{T,t_r(\rho/\Delta)\},
$$
con el segundo término infinito si $\Delta=0$. Para $\Delta$ no suficientemente pequeña el resultado vale aumentando $C$, de modo que el argumento de $t_r$ está en su dominio. En $-T_*$ tenemos de nuevo ambas marginales de equilibrio, con entrada conjunta independiente de los relojes por usar. Se tiene
$$
        R_*:=R_{T_*}(r)=\min(R_T(r),\rho^2/\Delta^2).
$$
Basta considerar $R_*/m$ grande según constantes fijas. Tomamos la mayor potencia de dos $S_0\le T_*/2$ y los índices de $S=S_0\,2^{-l}$ para
$$
           0\le l<M,\qquad
           M=\left\lfloor\frac{1}{4\Theta}\log_2(R_*/m)\right\rfloor .
$$
Por (Reloj), $R_S\ge d R_* 2^{-2\Theta l}\ge d\sqrt{mR_*}$. Así en todas esas escalas $m/R_S\le1$, $S$ es tan grande como se quiera y $\Delta B_S\le\rho$. La lista final está en radio uno. Los intervalos de intento $[-2S,-S]$ son consecutivos.

Para $s=r,r'$ escribimos $f_s(x)$ en el corte $-2S$ por la altura de precio $s$ más $ri$, restando el mismo valor en la fila más próxima al eje y dividiendo por $B$. Llamamos buena a la entrada si en ambas realizaciones
$$
                |f_s(x)|\le C_0(1+|x|)^{3/4}+\rho |x|
                      \qquad\text{para toda fila}.
 \tag{Entrada-apta}
$$
Es una condición de la historia disponible. Con $C_0$ fijo grande, en la lista de $M$ índices, la probabilidad de que más de $M/4$ entradas no sean buenas es a lo sumo $C e^{-dM}$. Esta afirmación no requiere independencia de las dos realizaciones.


Para justificar la frecuencia usamos sólo la marginal de cada entrada. Su proceso desde $-T_*$ tiene la ley de la restricción de un equilibrio bilateral. Se puede probar la frecuencia en esa extensión para cada uno y luego unir las dos cotas en el acoplamiento dado. Por comparación de centros en (Reloj), $B_S(s)\asymp B_S(r)$ y lo mismo para ambos radios. En cada corte se aplica (Pasado-acotado) de [40](../prueba/40_pasado.md) con centro determinista en la fila más próxima al eje y con precio $s$. Los intervalos de longitud $4\cdot2^a R_S(s)$ y tolerancia $L_0 2^{a/4}$ en unidades de la raíz de la longitud, $a\ge0$, dan la cota de potencia $3/4$ para la altura centrada a $s$, por la misma cuenta de 41. Al cambiar el centrado se agrega a lo sumo $\Delta B|x|+\Delta/B$ y se puede aumentar $C_0$.

El rango de índices puede comenzar arbitrariamente lejos de la unidad. Para precisar la uniformidad, un fallo a escala $k$, anillo $a$ y prueba $b$ de (Pasado-acotado) se cubre con costo $C_q(2^b L_0 2^{a/4})^{-q}$ y sólo lee tiempos
$$
   [-2S-C2^b L_0^2 2^{a(1/2+1/(2\theta))} S,-2S].
$$
Asignamos el intervalo entero $[k,k+l]$ con $l=\lceil C'+b+2\log_2 L_0+a(1/2+1/(2\theta))\rceil$, $C'$ grande. Los intervalos disjuntos usan tiempos disjuntos. Agrupando por $k,l$, la probabilidad de cualquier fallo de esa longitud es $\le C_q'2^{-q(l+1)}$ a todo orden, con $l\ge\log_2 L_0$, por aumento del orden de partida. De más de $M/8$ índices fallidos en una marginal se extraen intervalos disjuntos de longitud total $>M/24$ eligiendo los más largos y cubriendo los descartados con el triple de cada elegido. Por independencia en una familia disjunta, una unión con factor $2^{l+1}$ por cada costo da
$$
           2^{-M/24}
           \left(1+\sum_{l\ge\log_2 L_0} C'_q2^{-(q-1)(l+1)}\right)^M .
$$
El exponente exterior es el número de índices de partida admisibles, sin incluir los anteriores. Para $q>2$ y después $L_0$ grande esto prueba la frecuencia. El hecho de que se cubra el fallo desde el pasado no contamina la condición de entrada usada para decidir el intento.

## 3. Preparar la parte posterior sin verla

Fijado un inicio en $S$, el intervalo $[-S,0]$ se divide, en orden cronológico, en
$$
           [-S2^{-l},-S2^{-l-1}]\quad(0\le l<k),
                   \qquad [-1,0]\quad(l=k).
$$
Sea $t_l$ el largo de la pieza $l$ y $q_l=2^{-l}$. En cada pieza trasladamos el eje de velocidad $c$ y usamos (Todos-tramos) y (Conexión) a escala $t_l$ con precio $r$. Exigimos que su variable de control sea a lo sumo $A2^{l\theta/4}$. La prueba sólo usa la pieza. En una pieza cualquiera la probabilidad de fallo es $\le C_p A^{-p} 2^{-p l\theta/4}$ para cada $p$ fijo. En particular puede fijarse $A$ para que la suma sea menor que $1/4$ uniformemente en $S$. Estas probabilidades atañen a relojes aún no revelados. Se ejecutarán las pruebas una a una.

En caso de éxito en todas, cada tramo de pieza completa satisface, usando la punta final $y$ en unidades de la madre,
$$
                U+k_0 D'\le C A 2^{-l\theta/2}(1+|y|)^\xi .
$$
Vale también con $-U$ para algún tramo hacia esa punta. En efecto el factor de premio al convertir es $B_{t_l}/B$ y el cambio de posición cuesta a lo sumo $(B/B_{t_l})^{2\xi}$ en el término positivo. El factor de descuento aumenta en $B/B_{t_l}$. Se usa $t_l/S\asymp q_l$, $1-2\xi>3/4$ y (Reloj). Las constantes $k_0>0$ y $0<\xi<\theta/8$ se fijan independientemente de $A$.

Para cualquier trayectoria que termine en radio uno a tiempo cero, sea $D_\Sigma$ la suma de oscilaciones de las piezas. Todas sus puntas quedan en radio $1+D_\Sigma$. Sumando y absorbiendo el término sublineal se obtiene
$$
          U_{[-S,0]}\le C_A-k_1 D_\Sigma .
$$
Eligiendo en orden inverso las conexiones hacia la misma salida se obtiene una trayectoria con $-U_{[-S,0]}\le C_A-k_1 D_\Sigma$. Sumando los dos signos se ve que para esta elección $D_\Sigma\le C_A/k_1$. En particular la fila inicial de esa conexión está en un radio fijo $D_0=1+C_A/k_1$.


## 4. Un intento con probabilidad uniforme

El intento empieza al comprobar (Entrada-apta) en $-2S$. En $[-2S,-S]$ reservamos primero una losa breve de largo $\sigma S$, $0<\sigma<1/3$, y el resto como conector. Describimos un evento de esos relojes de probabilidad $\ge p_0>0$ independiente de las entradas. Junto con el éxito de §3 implica la igualdad buscada.

**Conector.** Pedimos acceso y premio centrado máximo al menos $-C_2$ entre todas las entradas en radio uno y todas las salidas en radio $D_0$. Pedimos además para todo camino del conector, con salida $y$,
$$
                 U\le C_2(1+|y|)^\xi-k_2 D'.
$$
Por (Puentes), (Todos-tramos) y (Reloj) el costo de fallo es a lo sumo $1/4$ con $C_2$ grande y $k_2>0$ fijo independientemente de $\sigma$. Las unidades del conector son comparables uniformemente a las de la madre. De aquí y del §3, al concatenar hacia cualquier destino de radio uno al presente, se tienen las dos propiedades siguientes del premio de continuación $P(x)$ desde la posición $x$ al final de la losa breve,
$$
    P(x)\le C_3-k_3|x|,\qquad
                  P(x)\ge-C_3\quad (|x|\le1).
$$
El primer renglón vale también sin acceso. En efecto $|y|\le1+D_\Sigma$, de modo que se absorbe $C_2(2+D_\Sigma)^\xi$ en la mitad de $k_1D_\Sigma$ y una constante. La oscilación total pagada domina $|x|-1$. El segundo renglón usa la conexión de §3 y el puente hasta su origen.

**Relojes que evitan el núcleo.** Sea $K_0$ la banda de radio $r_0=1/20$ centrada en cero en la losa breve, $K_1$ la de radio $10r_0$. Pedimos que todo camino de la losa breve que evite $K_0$ tenga, con entrada $x$,
$$
                    U\le (1+|x|)^\xi-k_4 D'
$$
con $k_4>0$ fijo. Este evento se lee fuera de $K_0$, exigiendo la evitación en las dos caras de las marcas. Por (Trozo-breve) de [39](../prueba/39_premios.md) tiene probabilidad al menos $3/4$ para $\sigma$ suficientemente pequeño, con $k_4$ elegido antes. Fijamos $\rho<\min(1,k_3/4,k_4/4)$, independiente de $C_0,A,\sigma$. Esto es posible porque los coeficientes de descuento proceden de 24 y de comparaciones de unidades en un compacto fijo. Se leen las elecciones anteriores con este $\rho$.

Desde una entrada apta, todo camino que evita $K_0$ y va al destino, con entrada $x$ y salida $y$ en la losa breve, tiene puntaje centrado incluyendo la entrada (y sin la constante aditiva de ésta) a lo sumo
$$
 C_0(1+|x|)^{3/4}+\rho |x|+(1+|x|)^\xi
                 - k_4|x-y|+ C_3-k_3 |y|\le C_4
$$
por la elección de $\rho$. Si visita $K_0$ y tiene alguna punta fuera de $K_1$, entonces $D'\ge9r_0$ y $|x|\le r_0+D'$. Para tales caminos exigimos
$$
                          U<-C_5(1+D')
$$
con $C_5$ tan grande que el puntaje completo sea también $\le C_4$. La exigencia de decaimiento lineal usa la propia (Excursión-breve) de 38, incluso con el término lineal de (Entrada-apta).

**Cobro común.** En las dos puntas dentro de $K_1$ los aportes de cada entrada y de la continuación son acotados en módulo por $C_6$ cada uno. Tomamos $\gamma=1.2$ de 38 y $\lambda_0$ fijo tan grande que
$$
        \gamma\lambda_0-2C_6>C_4,
                  \qquad (\gamma-1)\lambda_0\ge4C_6+2 .
$$
Tomamos $J_*$ en la lista de (Niveles-breves) con nivel inicial $\lambda_0$. Pedimos en $K_0$ una trayectoria con $U\ge\gamma J_*$ y la ausencia de dos trayectorias con cobros disjuntos de premio $\ge J_*$ y ambas puntas en $K_1$. En esta última restricción se admiten caminos que salgan de $K_1$ durante la losa.

La primera exigencia tiene probabilidad $p_{\gamma J_*}$ y es independiente del evento sobre quienes evitan $K_0$. El fallo de la segunda cuesta $\le q_{J_*}^2$ por (BK), en la notación de 38. Por (Niveles-breves) y (Excursión-breve), el costo de este fallo y de la infracción del techo lineal para quienes visitan $K_0$ y salen por una punta es $\le p_{\gamma J_*}/4$ para $\sigma$ suficientemente pequeño y después $S$ grande. Para la comparación con $p_{\gamma J_*}$ se usa la cota inferior exponencial de (Costos-breves) y la lista finita de umbrales. Así la probabilidad conjunta en esta losa es $\ge p_{\gamma J_*}/2$, con piso positivo uniforme por (Tasa-breve) a $\sigma$ ya fijo. El conector es independiente de la losa. Se obtuvo $p_0>0$ para el inicio.

Para cualquiera de las dos entradas y cualquier destino de la lista, se puede alcanzar $\gamma J_*-2C_6$. Por lo tanto todos los óptimos tienen ambas puntas en $K_1$ en la losa breve y premio allí $\ge\gamma J_*-4C_6\ge J_*$. En particular para cualquier par de estos óptimos se puede cortar en la cara posterior de una marca cobrada en común. Para dos destinos $z_1,z_2$ tomamos el óptimo desde la primera entrada a $z_1$ y el de la segunda a $z_2$. Al permutar los sufijos se conserva la suma. Se obtiene
$$
             h^1_{z_1}(0)+h^2_{z_2}(0)
                        \le h^1_{z_2}(0)+h^2_{z_1}(0).
$$
Intercambiar los dos destinos da la desigualdad opuesta. Resulta igualdad de todos los gradientes de la lista, sin requerir un único lugar de encuentro para toda la familia.


## 5. Reiniciar sin conocer si habrá éxito

Se exploran los intervalos $[-2S,-S]$ de mayor a menor escala. Si en el corte actual no se tiene (Entrada-apta) se revela el intervalo y se pasa al siguiente. Si se tiene, se realiza el intento del §4. El fracaso del inicio consume un intervalo. Al tener éxito en el inicio se entra en la exploración del §3 en orden temporal. En el primer fallo de una pieza se pasa al índice inmediatamente posterior al de esa pieza y se puede iniciar otro intento si el índice aún pertenece a la lista de $M$ escalas. Un intento que ha comenzado se sigue probando hasta el primer fallo o hasta cero, aunque la lista termine antes. Es un procedimiento en la realización ordinaria, sin volver a muestrear la parte ya vista.

Dados los datos al comenzar un intento, la probabilidad de éxito completo es $\ge 3p_0/4$ por independencia del futuro. Si $L$ es su número de intervalos consumidos, hay dos tipos de fallo. Para el inicial $L=1$. Para el de una pieza $l$ se tiene $L=l+2$ contando también la última pieza de longitud uno como un intervalo adicional. Su probabilidad dada la historia de inicio es $\le C_p A^{-p} 2^{-p l\theta/4}$. Los plazos de un intento fallido, con su indicador, tienen por tanto una cola exponencial uniforme. Se puede elegir $\alpha>0$ tal que
$$
     \mathbb E\big[\mathbf1_{\{\text{fallo}\}}e^{\alpha L}
                         \mid\text{historia al inicio}\big]\le 1-p_0/2 .
$$
En efecto se usa la cota del fallo total al parámetro cero y para el incremento la suma de los costos por pieza con factores $e^{\alpha(l+2)}-1$, más $e^\alpha-1$. Se aplica independencia de los relojes posteriores al corte en la lista determinista de posibles inicios.

Multiplicamos esos factores con indicador de fallo, anotando uno cuando se salta sin intentar. La esperanza del producto es a lo sumo uno por la torre con a lo sumo $M$ decisiones, completando con unos después de parar. Sin éxito y con a lo sumo $M/4$ entradas no aptas, los intentos fallidos han consumido al menos $3M/4$ intervalos. Así la probabilidad de que no haya éxito es $\le e^{-3\alpha M/4}+C e^{-dM}$ por la frecuencia de §2. La decisión de iniciar no utilizó el suceso de frecuencia. Con la elección de $M$ esto es $\le C(m/R_*)^\epsilon$, suficiente por la definición de $R_*$ y la elección fija de $\rho$. Queda probado (Reunión-entradas).

## 6. Primera actividad diferente en tiempo

A precios $r,r+\Delta$ en el acoplamiento estacionario ordenado sea $\mathcal T_\Delta$ el primer anillo futuro en la fila cero donde difieren los incrementos de altura. Entonces
$$
         \mathbb P(\mathcal T_\Delta\le t)
                   \le C\min(1,((1+t)\Delta^2)^\epsilon)
                         \qquad(t\ge0),
 \tag{Actividad-temprana}
$$
disminuyendo $\epsilon$ a lo sumo uno. En efecto para leer todo el proceso en cero hasta $t$ basta el cono alcanzable hacia atrás desde $(0,t)$, prolongando por permanencia las trayectorias más cortas. Si los gradientes iniciales entre su extrema izquierda y cero coinciden, las alturas iniciales en el cono difieren por una constante y todos los incrementos observados coinciden. El alcance $D_t$ de ley Poisson de media $t$ es independiente de las entradas. Por traslación y (Vacío-inferior) con longitud $1+D_t$ se concluye usando Jensen. Por (Vacío) en [27](../prueba/27_bernstein.md) resulta también $\mathbb E\mathcal T_\Delta^p\asymp_p\Delta^{-2p}$ para $0<\Delta\le1$ y $p>0$, usando la espera hasta la primera marca para la cota inferior cuando $\Delta$ está separado de cero. Son estimaciones desde un instante ordinario. No se condicionó en una marca de actividad ni se supuso renovación de los desacuerdos.

