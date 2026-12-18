# Franjas pequeñas, estabilidad de consultas y reemplazos en los anillos

2026-12-15 07:10:00 -0300, Santiago de Chile. Versión 1, propuesta para revisión independiente. BD clásico bilateral de adhesión lateral con relojes de Poisson ordinarios independientes de tasa uno. Todas las leyes condicionales se especifican antes de seleccionar los caminos. Hay retornos y se usan las dos caras de cada salto. En lectura inversa los cobros siguen en la cara posterior **física**, también para el salto de pago cero que necesita la marca. Se admiten marcas omitidas. Los precios $q$ están en un compacto interior con margen. Las constantes son uniformes en él.

**Balance de la revisión.** No hallé una objeción invalidante en las cuatro v1 [093](../../avances/093_franja.md) `c2828dc9241a`, [094](../../avances/094_estabilidad.md) `381f9c452be1`, [095](../../avances/095_coronas.md) `93a5b112748e` y [096](../../avances/096_relleno.md) `aa2d495fed72`. El nuevo argumento de §2 da (674) condicionado **sin** exigir pasos moderados al testigo, incluso con precios exteriores arbitrarios. Se puede omitir la prueba de (710) de [097 v1 §6](../../avances/097_cambio.md). En §3 se retira la pérdida arbitraria del exponente de (677). En §4 se prueba (681) sin redirigir por un corte auxiliar. El §5 acorta la detección de la oscilación de equilibrio. Los §§6–8 dan una construcción alternativa de (701)–(702) y de las dos puertas de [099 v1 §§1–5](../../avances/099_premios.md), con dos intervalos de premio por centro, independientemente de la precisión. Una sola fecha determinista de una malla permite imponer un incremento prescrito.

Los argumentos de covarianza, exploración de un lado del elegido, oscilación y recuperación provienen de las notas citadas. En las barreras y el cálculo anterior de las pérdidas a escala pequeña ya había intervenido en [barreras_contacto](../../revisiones/barreras_contacto.md), [parejas_simples v2 §4](../../revisiones/parejas_simples.md) y [ganancia v1, adenda (G7)–(G9)](ganancia.md). Esto distingue mi control de las notas de la autorrevisión de las variantes nuevas.

## 1. Unidades y dos consecuencias para tubos

Usamos $c=v'(q)$, $B_t=\sigma_t(q)$, $R_t=B_t^2$, $B=B_T$, $R=R_T$ y coordenada transversal $i-ct$ en una losa de referencia de duración $T$. El premio es $Z=P+q(j-i)-(t-s)v(q)$ para un camino de $(i,s)$ a $(j,t)$, con $P$ su número de cobros de permanencia. En un conjunto vacío, el máximo es $-\infty$ y su exponencial es cero. El diámetro físico $D_f$ se mide en $i-ct$. El símbolo $D$ para el diámetro sin subíndice designa $D_f/R$. Usamos las leyes de escala (619)–(620) de [088 v1 §6](../../avances/088_duplicacion.md) y (654) de [091 v1 §1](../../avances/091_tramos.md),
$$
  d(T/s)^\theta\le B_T/B_s\le C(T/s)^\Theta,\qquad
  0<\theta\le1/4,\qquad \theta\le\Theta<1/2.
$$
Las duraciones son suficientemente grandes. Los techos con diámetro y enlaces son (655)–(657) de [091] §§2–4. El acceso con margen de velocidad viene de [002 v2 §4](../../avances/002_afin.md).

**Una punta libre.** Para un intervalo determinista $I$ de diámetro $\le\delta_0 R_s$, con $\delta_0$ pequeño fijo, se tiene
$$
  \mathbb E\exp\left(\lambda
      \sup_{\pi:\ {\rm final\ físico}\in I} Z(\pi)/B_s\right)
                                  \le e^{-\kappa} \tag{TA1}
$$
a $\lambda,\kappa>0$ fijos y duración completa $s$. La partida es libre. Esto simplifica la cuenta de (663)–(665) en [092 v1 §§1–3](../../avances/092_ramas.md).

En efecto, a llegada puntual el máximo normalizado $W$ es la lectura de la recta recién iniciada, centrada en $sv(q)$ y dividida por $B_s$. Su cuarta norma es uniforme por (986) de [135 v1 §§3–5](../../avances/135_origenes.md). Por (1017) de [141 v1 §1](../../avances/141_deficit_simultaneo.md), $\mathbb P(W\le-b_0)\ge p_0$ con constantes positivas. El insumo de signo para esa prueba es el déficit de semilla de (1008), primera línea, en [139 v1 §§1–2](../../avances/139_reordenacion.md). Este orden evita necesitar el piso de varianza de la recta para (TA1).

Sea $d_s=-\mathbb EW\ge0$ por superaditividad. Si $d_s<b_0/2$, $\operatorname{Var}W\ge p_0 b_0^2/4$. Concatenamos hacia atrás desde una llegada dada en $m$ losas independientes, eligiendo en cada una el origen óptimo para la recta. Dado el futuro la llegada está fijada, luego los cobros en unidades $B_s$ son copias independientes $W_j$ de $W$.

Para $X=\sum_j(W_j+d_s)$, el segundo momento es $\ge d m$ y el cuarto $\le C m^2$. Por Hölder, $\mathbb EX^+=\|X\|_1/2\ge d'\sqrt m$. La lectura a tiempo $ms$ domina $X-md_s$ en esas unidades y su parte positiva tiene media $\le C m^\Theta$. Fijando $m$ grande sale $d_s\ge d_0>0$. Esto es precisamente la concatenación de [092] §1, ahora a partir del evento negativo simultáneo.

La oscilación sobre $I$ en esas unidades cuesta $C\sqrt{\delta_0}$ en primera norma por (559) de [085 v1 §6](../../avances/085_exterior.md) con [086 v1 §13](../../avances/086_activacion.md), aplicados a la recta a edad $s$. La media sigue siendo estrictamente negativa. El segundo momento de la parte negativa se paga por una llegada fija y el exponencial de la parte positiva por (656) con punta final en una celda. Taylor a $\lambda$ pequeño da (TA1). Para quien ya tenga (661) basta empezar en este párrafo.

En particular, una trayectoria de premio $\ge-AB$ que pasa por ventanas deterministas de diámetro $\delta_0 R_s$ en los $m$ cortes físicos de llegada de pasos iguales de largo $s\asymp T/m$ cuesta probabilidad
$$
                \le \exp(C A m^\Theta-\kappa m). \tag{TA2}
$$
Basta liberar en cada paso su origen físico y multiplicar por independencia. Para $k$ caminos ordenados sin marcas usadas en común en un tubo de radio $D_*R$, con piso $-AB$ cada uno, la misma cota elevada a $k$ se multiplica por
$$
          \binom{k+N_m}{N_m}^{m},\qquad
                N_m=\lceil C(1+D_* m^{2\Theta})\rceil .
$$

Se ordenan las etiquetas sólo en esas llegadas. Para las etiquetas dadas, los sucesos de suma de supremos suficiente son crecientes y las listas de marcas respectivas, incluidos los saltos gratis, los certifican disjuntamente. Aplicamos BK de [086] §6, agotando los conos de [001 v2 §§1–4](../../avances/001_insercion.md). Aunque la lectura sea inversa siempre se prescriben las etiquetas en la llegada **física** de los pasos. Con $A,D_*\le C k^{1/4}$ y $m=\lceil\sqrt k\rceil$ el coste es $\le C e^{-d k^{3/2}}$ al ser $N_m\log(k+2)=o(k)$.

**Una visita a fecha libre.** En una losa de $n$ pasos de duración $s$, sea $I$ un intervalo transversal de longitud $\le J R_s$, $J\ge1$. Para todos los subintervalos, aun reducidos a una marca, se tiene
$$
 \mathbb P\{\exists\pi\text{ que toca }I:\ 
                    Z/B_s+aD_f/R_s\ge z\}
                \le C J n^2 e^{C n-dz},\quad z\ge0 . \tag{TA3}
$$
Esta prueba de (G8) sirve cuando la visita está en el interior. Para un paso y celdas $u,v$ de ancho $R_s$, por (656) con la primera punta prescrita en $u$ y $D_f/R_s\ge |u-v|-1$,
$$
 \mathbb E\exp\left\{\lambda\sup_{\pi:u\to v}
             (Z/B_s+aD_f/R_s)\right\}\le C e^{-d |u-v|}.
$$
Se reserva para el cambio de celda la mitad de la penalización y se toman $\lambda,a>0$ pequeños. Las épocas son libres en el paso.

Se multiplican por independencia los factores de un itinerario, se suman desde una punta en $I$ hacia la libre y se pagan las $n^2$ elecciones de pasos extremos. Esto da (TA3) por Markov para una punta en $I$, usando la subaditividad del diámetro. Si la visita es interior, se corta en ella. Alguna mitad alcanza al menos $z/2$ y tiene una punta en $I$. Se usa la misma cota dos veces por unión. No se pide independencia en el corte aleatorio.

## 2. Anticoncentración enteramente condicionada

En una franja determinista de radio $w R$ y duración $\zeta T$, $0<\zeta\le1$, sea $L$ el máximo de $Z+f(i,j)$ entre enlaces que permanecen en la franja. Las entradas $f(i,j)\in\mathbb R\cup\{-\infty\}$ y el umbral real $z$ se fijan con el exterior. Puede haber datos adicionales independientes de los relojes interiores. Toda unión interior de las mismas puntas es admisible. Se cuenta en la franja una marca según su sitio y las restricciones de trayecto exigen ambas caras. Definimos
$$
   A=\{L\le z,\ \exists\pi\text{ en el tercio central con }
                              Z(\pi)+f(i,j)>z-bB\}.
$$
Para $1/B\le b\le b_0$ sea $m=\lfloor a_0\zeta b^{-1/\Theta}\rfloor$, $s=\zeta T/m$ con $a_0$ pequeño fijo. Imponemos $m$ suficientemente grande y
$$
         m^{-\nu}\le w\le C_0,\qquad m^{-\nu}\le\zeta\le1,\qquad
           0<\nu<\min\{\theta/2,(1-2\Theta)/(8\Theta)\}.
 \tag{TA4}
$$


Entonces, con $\gamma=1/(2\Theta)-1>0$,
$$
 \mathbb P(A\mid\text{exterior})
       \le C\sqrt{(1+w R/R_s)/m}
       \le C\zeta^{-1/2}(b+\sqrt w)b^\gamma. \tag{TA5}
$$
El rango (TA4) cubre $w,\zeta$ pequeños fijos al tomar luego $b$ pequeño. También admite que ambos sean potencias suficientemente pequeñas de $b$. Por (654), $s$ supera un umbral fijo arbitrariamente grande al reducir $a_0$, pues $B\le C T^\Theta$. Asimismo $B_s>bB$ y $R/R_s\le C b^{-2}$.

**Enlaces interiores.** Elegimos $n=\lfloor\sqrt m\rfloor$, $u=\zeta T/n$. Se tiene
$$
 \frac{w R}{R_u}\ge d m^{\theta-\nu},\qquad
 \frac{w R}{n R_u}\le C m^{\Theta-1/2+2\Theta\nu}=o(1),\qquad
 \frac{n B_u}{m B_s}\le C m^{-(1-\Theta)/2}.
$$
En el tercio central queremos simultáneamente, para todas las parejas de puntas de entrada y salida, alguna conexión dentro de la franja con $Z\ge-m B_s/2$. La probabilidad de fallo es $\le C_p m^{-p}$ para todo $p$, **a cualquier exterior**.

Completamos provisionalmente con relojes ordinarios independientes. En los $n$ pasos de largo $u$ conectaremos por interpolación lineal en la transversal, redondeando sólo a la fila más próxima. Los desplazamientos corregidos por paso cuestan $\le R_u$ por la segunda desigualdad. Las puntas están en el tercio central ampliado en un sitio.

Hay sólo una potencia de $m$ de pasos y celdas relevantes de ancho $R_u$. Por (657) a escala $u$ en ventanas fijas en torno a cada una, con parámetro $m^{-a}$, $0<a<1/2$ suficientemente pequeño, todos esos enlaces existen con pérdida $\le m^\epsilon B_u$ salvo $C_p m^{-p}$, para $0<\epsilon<\min(\theta-\nu,(1-\Theta)/2)$. Basta $a\theta/8<\epsilon$ y $u\ge d\sqrt m$. Por (656) un enlace con esa pérdida y diámetro $\ge wR/3$ tendría coste menor que toda potencia inversa de $m$ en cada celda. Los enlaces restantes caben en la franja. La tercera desigualdad paga la suma. Así se garantiza el suceso requerido que sólo lee los relojes interiores. Por lo tanto el cálculo en la completación vale dado el verdadero exterior.

En $A$ cualquier testigo dista menos de $bB$ del máximo interior entre **sus propias** puntas, ya que el pago $f$ no cambia. En el éxito de enlaces tiene por consiguiente $Z\ge-m B_s$. Esto incluye márgenes físicos de una unidad aunque $s$ sea acotado, motivo para usar los pasos largos $u$ en la construcción.

**Variación de una caja.** Dividimos ahora en $m$ pasos con celdas de ancho $R_s$. Con fallo $\le C_p m^{-p}$ todo camino central de $Z\ge-mB_s$ tiene en al menos $m/2$ pasos tanto incremento de etiqueta $\le J$ en módulo como premio $\le J B_s$, con $J$ fijo grande. En efecto, para $V_{uv}$ máximo del paso entre celdas en unidades $B_s$, (656) da $\mathbb E\exp(\lambda(V_{uv}+2a|u-v|)^+)\le C$.

Por suma sobre itinerarios, restando $a|u-v|$ al término positivo para sumar una serie geométrica por paso, la suma de esas diferencias no supera $C_0' m$ salvo $C(1+w R/R_s)e^{-d m}$. Se usa una completación para esta cuenta. El piso del camino implica $\sum a|u-v|\le(C_0'+1)m$ y la suma de las partes positivas queda acotada por $(2C_0'+1)m$. Esto da la moderación.

En cada paso y celda $u$ que toca el tercio central usamos una caja $Q$ de radio $D_0 R_s$ centrada en ella. Por las desigualdades previas cabe en la franja. Se pide conexión interna desde cada sitio de $u$ a cada sitio de $|v-u|\le J$ con premio $\ge(J+1)B_s$. Este suceso creciente $E_Q$ tiene probabilidad $p_Q\ge p_0>0$ por (640) en [140 v1 §4](../../avances/140_ganancia_caja.md) y (656) al elegir $D_0$ grande después de $J$. Hay $\le C m(1+wR/R_s)$ cajas, con grado de intersección acotado.

Sea $F=\{L>z\}$ y $A_Q$ la parte de $A$ con un testigo moderado en ese paso que comienza en $u$. Condicionalmente en el resto de la franja, siempre dejando fijo el exterior, si $A_Q$ tiene probabilidad positiva, cualquier relleno de $E_Q$ da $F$ por sustitución de todo el paso, aunque el tramo original hubiera salido de $Q$. En ese caso la esperanza de $\mathbf1_F(\mathbf1_{E_Q}/p_Q-1)$ es $\mathbb P(F^c)\ge\mathbb P(A_Q)$ en la caja. Si la probabilidad de $A_Q$ es cero se usa la asociación de crecientes de [086] §6.

Sumando y centrando $\mathbf1_F$ se obtiene
$$
 \frac{m}2 \big(\mathbb P(A)-C_p m^{-p}\big)
  \le C\sqrt{\mathbb P(F)\mathbb P(F^c)\ m(1+wR/R_s)} . \tag{TA6}
$$
Se usó Cauchy y el grado acotado en la ley condicional original. Esto prueba (TA5).

Para (714) de [098 v1 §2](../../avances/098_frecuencia.md) se toma $b=2^{-w_j}$, $\zeta$ y el radio relativos fijos, $w_0$ suficientemente grande. Las prohibiciones posteriores y el umbral son exteriores a la franja en curso. La ruta testigo de [098] ya atraviesa el tercio central con pérdida estrictamente menor que $2^{-w_j}B_j$. Se integra en el mismo orden decreciente sin conservar (710) ni la moderación en la definición de éxito. En [parejas_simples v2 §2.1](../../revisiones/parejas_simples.md) se mantiene el umbral $V_0+A$ y basta (PS3). Las excepciones $C_p m^{-p}$ quedaron dentro de la cota condicionada. No se las suma luego sobre la lista de centros aleatorios.

## 3. Máximos en la losa entera

En el problema (677), [093] §4, con precios conjuntos dados al comienzo de §2 pero sólo en ventanas de radio fijo $A R$ de las dos caras de la losa, independientes de los relojes, se puede obtener
$$
 \sup_z\mathbb P\{|F-z|\le bB\mid f\}\le C_A b^\gamma
                     \qquad(1/B\le b\le1). \tag{TA7}
$$
Aquí $F$ es el máximo sin restricción interior y hay al menos una pareja de precio finito. Basta fijar $f$, restar su máximo y ajustar $z$.


Usamos $m,s$ de §2 con $3b$ y $\zeta=1$, para $b$ pequeño. Con probabilidad de fallo $C_p m^{-p}$ se excluye $F<-mB_s$, por la pareja de precio máximo, (622) en su cota de momentos de [089 v1 §§1–2](../../avances/089_fijacion.md), acceso y $m B_s/B\ge d m^{1-\Theta}$. Se excluye también el fallo de moderación en toda la losa para $Z\ge-m B_s$, sumando desde las $O_A(1+R/R_s)$ primeras celdas. La excepción es común. Todo óptimo restante cumple ese piso por la normalización de $f$.

Dividimos según el máximo del módulo de la coordenada transversal **en los cortes de paso** del óptimo, en unidades $R$, en una parte acotada y anillos $[l,2l]$ para $l$ diádico mayor que $2A+2$. Los reemplazos del cálculo de (TA6) conservan esas posiciones. En un anillo se necesitan a lo sumo $C m(1+l R/R_s)$ cajas. Podemos usar como indicador superior cualquiera de dos crecientes, ambos a umbral $z+bB$.

* Si $z+bB\ge-a l B$, usamos la existencia de una oferta superior al umbral con algún corte en $|x|\ge l$. Su probabilidad es $\le C e^{-d l}$ por (656) desde la ventana inicial y $f\le0$, tomando $a>0$ pequeño. La sustitución lleva a ese suceso porque conserva todos los cortes.
* Si $z+bB<-a lB$, usamos $\{F>z+bB\}$. Su complemento tiene probabilidad $\le C_p l^{-p}+C e^{-d T}$ por la pareja de precio máximo. En la parte retenida necesariamente $l<m B_s/(a B)\le C m$ en este caso, por lo que el término de acceso se absorbe en el anterior.

El argumento de covarianza del último párrafo de §2, sobre el suceso retenido de cada anillo, da así una cota $C_p b^\gamma \sqrt{1+l}\,l^{-p/2}$. En la parte acotada basta el indicador global y varianza $\le1$. Se suman los anillos, pagando una sola vez las dos excepciones comunes. Sale (TA7). Si posteriormente se conoce $B_s\asymp s^{1/3}$ puede usarse $\Theta=1/3$, $\gamma=1/2$.

**Separación.** Hay una variante útil de (679). Para $d_0$ pequeño, salvo $C_p d_0^p$ de probabilidad, todos los candidatos $\ge F-bB$ tienen sus puntas y recorridos en radio $C/d_0$ y módulo (678) con $l=1/d_0$. En efecto se paga la pareja de precio máximo y se descuentan los techos desde las dos ventanas fijas para obtener $Z\ge-C B/d_0$ en cada subtramo. Se usa (655) con $V\le1/d_0$. El fallo de acceso se absorbe si $d_0\ge b^{a_0}$ con $a_0>0$ pequeño.

Fijemos $K\theta>4$ y $a_0$ pequeño según $K,\nu,\theta,\Theta$. En cada uno de los intervalos de una partición en $\lceil d_0^{-K}\rceil$ piezas, de longitud relativa $\zeta\asymp d_0^K$, los candidatos oscilan menos que $d_0/100$. Si alguna separación excede $d_0 R$, en una de esas piezas quedan en bandas disjuntas. Podemos condicionar en el exterior de una sola franja cada vez, como [093] §5, aplicando (TA5). Para retener un mejor coste del recubrimiento explicito la opción siguiente.

En cada pieza usemos franjas disjuntas de radio $d_0/10$ espaciadas $d_0/2$ y una de cincuenta fases de paso $d_0/100$ elegida uniformemente. Retenemos cada franja por moneda independiente justa, sólo en el radio $C/d_0+1$. Dados los caminos en esa pieza, con probabilidad $\ge1/200$ el primero permanece en el tercio central de una franja retenida y el segundo evita todas. Basta una fase que centre el primero y el segundo puede tocar a lo sumo otra. Las monedas y fases son independientes de los relojes.

Fijados esos datos auxiliares, revelamos el exterior conjunto de las franjas retenidas. Usamos como umbral $F_0+bB$ donde $F_0$ es el máximo evitando todas esas franjas. Debe ser finito en el caso estudiado. Como $L$ tomamos el mejor candidato que permanece en una de ellas, la misma durante toda la pieza, con los tramos restantes exteriores. Está por debajo del umbral y tiene un testigo central a distancia a lo sumo $2bB$ de él. Aplicamos (TA6) a esta unión, con margen $3b$, sumando sobre franjas sólo las excepciones de enlaces y moderación. Hay $\le C d_0^{-2}$ franjas y en total $\le C m d_0^{-1} R/R_s$ cajas, pues $wR/R_s\ge1$ para $w=d_0/10$ por (TA4). La variación de una caja conserva la identidad de la franja del testigo. Tras pagar la elección de pieza,
$$
  \mathbb P\{\exists\text{ dos candidatos separados más de }
        d_0 R\text{ en algún corte}\mid f\}
        \le C_p d_0^p+C b^\gamma d_0^{-(3K+1)/2}.
 \tag{TA8}
$$

En detalle se elige $K a_0(1+\nu)<\nu/\Theta$ y $(3K+1)a_0<\gamma$. Entonces $w,\zeta$ cumplen (TA4) para $m\asymp\zeta b^{-1/\Theta}$ y $T^{-1}\le C b^{1/\Theta}\ll\zeta$. Se absorben las uniones polinómicas de excepciones eligiendo su orden suficientemente alto. Poniendo $d_0=b^{a_0}$ se recupera (679). Para la unicidad del límite bastan (TA7) y (TA8) con la interpolación y semicontinuidad de [093] §6. El paso de probabilidad uno sigue siendo por dato exterior prefijado e independiente.

## 4. Consultas que elige una primera lista

Adopto la notación de [094] §1. Las listas $f,g$ se indican en una ventana fija y se fijan antes de los relojes de la losa. El extremo inferior o superior es consistente para cada lista, por mínimo y máximo en [092] §3. La prohibición de tocar una franja se formula en ambas caras, de modo que las prioridades permanecen al restringir. Las fracciones están en compactos interiores con márgenes positivos. Se puede leer en cualquiera de los dos sentidos.

**Contar y separar.** Para una lista hacia todos los destinos de una ventana dentro de radio $A R$, incluso con prohibiciones, agruparlos por el puesto del elegido a una fracción interior. Se conserva un representante por grupo si su tramo desde ese corte hacia el destino tiene $Z\ge-AB$ y queda en ese radio. Su número tiene esperanza $\le C(1+A)^4$ si $1\le A\le T^\eta$ con $\eta$ pequeña fija. Distintos grupos tienen esas porciones disjuntas por consistencia y orden. Para $k\ge C A^4$ aplicamos la cuenta posterior a (TA2), y $k\le C(1+A R)$ asegura duración de paso suficiente para $m=\lceil\sqrt k\rceil$.


Para la lista sin prohibiciones, sea $[a,b']$ un intervalo fijo interior. Un rival derecho es un camino estrictamente a derecha de un elegido en ambas caras durante ese intervalo, a distancia $\le d_0 R$ y con premio en él $\ge-AB$. Se agrupa a fracción $b'$. El prefijo es idéntico en el grupo y para rival derecho tomamos el primer destino, para izquierdo el último, requiriendo retención de ese representante. Si $d_0 R\ge1$, con $m=\lfloor c_0 d_0^{-1/(2\Theta)}\rfloor$ suficientemente grande y $c_0>0$ pequeño, el coste de hallar tal rival es a lo sumo
$$
               C(1+A)^4\exp(C A m^\Theta-\kappa m).
 \tag{TA9}
$$
Si $d_0 R<1$ es imposible.

Detallo el condicionamiento porque los destinos son aleatorios. Para cada destino fijo se integra con Mecke la tupla cronológica física del elegido con todos sus cobros y saltos usados. Se suman las filas, tipo de cada cobro y punto de partida. Cada elección accesible se cuenta una vez y queda la indicadora de que el camino especificado es el elegido en el fondo más la tupla, como en (686). Se incluye la tupla vacía. Integrando tiempos ordenados se cancela el factorial correspondiente en recintos finitos, y se agota por Tonelli. Dada una tupla, esa indicadora es decreciente en el fondo, porque al retirar marcas del fondo el elegido subsiste y se pierden competidores. La retención se lee en la propia tupla.

Para rival derecho se revela el fondo a izquierda y sobre el camino, frontera determinista. **En el suceso de elección**, ser el primer destino del grupo se verifica restringiendo a ese lado las consultas a destinos menores. Por orden todos los elegidos menores accesibles sobreviven con el mismo desempate. El rival sólo usa marcas del fondo derecho, puesto que ninguna marca de la tupla le sirve y se prohíbe encuentro en ambas caras. El suceso de rival es creciente allí. Por asociación con la indicadora decreciente el coste conjunto se mayoriza multiplicando el de elección y representación por el de rival a fondo derecho fresco. Se completa el sector a losa ordinaria sin la tupla. Los cortes físicos de llegada en $m$ pasos restringen el rival a ventanas deterministas de anchura $\le 2d_0 R+2\le\delta_0 R_{(b'-a)T/m}$ por (654) y la elección de $c_0$, con duración de paso grande ya que $d_0 R\ge1$. Usamos (TA2) y al reintegrar sólo se suma la esperanza de representantes. La otra orientación espacial usa la mitad opuesta.

**Controles que se necesitan.** Escribo $L\ge2$ y $P$ para potencias fijas que pueden crecer finitas veces, con $T\ge L^{P_*}$ tras la última elección. Ninguna potencia en umbrales depende del orden $p$ del coste $C_p L^{-p}$. Para todas las elecciones de $f$ hacia la ventana de salida, salvo ese coste, el tubo y el piso de cada subtramo son $C L^P R$ y $-C L^P B$. Se tiene el módulo $C L^P((1+t)/T)^\theta$ para su diámetro en unidades $R$ a duración $t$. Se piden los mismos hechos y acceso para $g$ hacia toda la ventana de consulta en $\beta$ formada por ese tubo ampliado en $R$. Para $V(w)$, valor desde $g$ hacia $w$ en $\beta$, basta además
$$
         \sup_{|w-w'|\le2\rho R}|V(w)-V(w')|
                      \le C L^P \rho^{1/4} B . \tag{TA10}
$$
Aquí $\rho\ge1/R$ está prefijado. No se necesita un módulo de puentes a ninguna fecha auxiliar.

Para la justificación basta trabajar con **tres** semillas de cada lista, los dos extremos del soporte y una de pago máximo. En la lectura correspondiente, el máximo de $Z$ desde cada una a un destino de la ventana tiene norma $\le C_p L^P B$ usando el piso físico para falta de acceso. Para un incremento de longitud $l\le R$ cuesta $C_p L^P\sqrt l$. En efecto, con duración $t\asymp T$, se centra la pareja a $q'$ con $c(q')$ su velocidad física. Al ser $|c(q')-c|\le C L^{P_0} R/T$, por (619) se tiene $|q'-q|\le C L^{P_0/\alpha}/B$ en el compacto ampliado. Los dos cocientes de $B_t(q')$ y $B$ son polinómicos en $L$. Para verlo se evalúa $th^2 U(q',h)$ en $h=1/B$ usando inclusión y (619), con coste polinómico. Al reducir $h$ por un factor polinómico el producto baja de uno. Al aumentarlo para contener el intervalo de centro $q$ y radio $1/B$ y pagando la razón $T/t$ lo supera. La rectificación del centro cuesta $\le t|q'-q||c(q')-c|$. Aplicamos (622) para momentos y (625) hasta $l\le B_t(q')^2$ sumando $l|q'-q|$. Por encima sirve la cota puntual en ambas filas. Los accesos simultáneos cuestan error exponencial por (10).

Por encadenamiento diádico en cada intervalo de largo $l\le R$ la oscilación desde la semilla fijada tiene la misma cota $C_p L^P\sqrt l$ en orden $p>2$, pues en el nivel $j$ se paga $2^{j/p} 2^{-j/2}$ hasta llegar a unidades. Se cubren los destinos por $O(L^{P_0}/\rho)$ intervalos de tamaño $\rho R$ y sus vecinos. Tras aumentar $P$ en una cantidad fija, Markov a orden arbitrariamente grande da (TA10) para las dos semillas extremas. Los incrementos hacia la derecha de la oferta desde cualquier sitio intermedio quedan entre los dos extremos por Monge, con todos los accesos. Maximizar con pagos fijos conserva el intervalo de incrementos. Esto da (TA10) incluso al invertir la consulta.

La semilla de pago máximo y la misma cuenta con $\rho=1$ dan el piso del recorrido total de cada elegido sin sumar la entrada. Para los prefijos y sufijos se usan (656) y la unión sobre las celdas de las ventanas. Dan el tubo y el piso en cada subtramo, luego el módulo por (655) con $V$ allí menor que $L$ y ajuste de $P$. Se aplica primero a $f$ y después a $g$ en el tubo determinista resultante. En particular todos los representantes requeridos en (TA9) están retenidos en estos éxitos.

**Un máximo para toda la ventana de consulta.** En el fallo de (681), salvo las excepciones anteriores, hay dos elegidos desde $g$ hacia $w,w'$ en la ventana de radio $\rho R$ de $p_z$. Son disjuntos entre $\beta'$ y $\beta$ por consistencia. En su tercio medio (TA9) con $A=C L^P$, $d_0=L^{-a}$ y $a$ fijo grande, $a(1-\Theta)/(2\Theta)>P$, obliga a una separación $>d_0 R$ en algún corte salvo error menor que cualquier potencia de $1/L$. Allí uno de los dos queda a distancia $>d_0 R/2$ del elegido de $f$ hacia $z$.

Por el módulo, con malla temporal de paso relativo $\zeta=L^{-K}$ y $K\theta>P+a+1$, y malla espacial de paso $d_0/100$ en el tubo, alguna franja de radio $d_0/10$ recoge a ese elegido de $g$ en el tercio central durante toda su pieza. El otro y el elegido de $f$ la evitan, incluidas ambas caras. Todas las piezas usadas están entre $\beta'$ y $\beta$. Hay sólo una potencia fija de $L$ de franjas.

Para cada una se recalculan las elecciones de $f$ prohibiendo tocarla. Se guardan las posiciones $y$ en $\beta$ que tienen algún representante de tubo y piso desde $\beta$ hacia la salida. Se leen en el exterior, tienen cantidad media polinómica por la cuenta de representantes y entre ellas está $y=p_z$ en la franja indicada. En efecto la elección original que evita la franja sigue siendo extrema al restringir.

A $y$ dado, usamos **todos** los destinos de la consulta $I_y=\{w:|w-y|\le\rho R\}$ juntos, intersectados con la ventana determinista. Sean $F_0$ el máximo desde $g$ hacia $I_y$ evitando la franja y $F_1$ el máximo hacia el mismo conjunto atravesando por dentro. Con $\eta=C L^P\rho^{1/4}$, por (TA10) todos los $V(w)$ de $I_y$ distan entre sí a lo sumo $\eta B$. En el caso estudiado $F_0$ es finito, $F_1\le F_0+\eta B$ y el testigo central vale $\ge F_0-\eta B$. Los dos terminales pueden seguir siendo distintos. El umbral $F_0+\eta B$ es exterior y al cambiar un paso del camino interior las otras porciones y el pago no se alteran.

Ponemos $b=\rho^{1/8}$, $L=\rho^{-e}$ y fijamos $e>0$ suficientemente pequeño. Por $1/R\le\rho$, se tienen $bB\ge1$ y $T\ge d\rho^{-1/(2\Theta)}$. Se satisfacen todas las exigencias de $T$ y $2\eta<b$. También (TA4), ya que $m\asymp\rho^{-1/(8\Theta)+Ke}$ y los radios son potencias fijas de $L^{-1}$. Ahora (TA5) dado sólo el exterior, sumado en las filas guardadas y franjas, cuesta $C L^{P_1} b^\gamma$ en la ley ordinaria por la cota de expectativa. Fijamos $eP_1<\gamma/16$ y al final $p$ grande en los otros errores. Resulta (681) con $\lambda=\gamma/16$. Esta prueba sirve para (690) sin condicionar en la localización de los elegidos ni en que se hayan retenido.


## 5. Controles simultáneos para el pasado

Para (687), [095] §1, elijamos directamente **velocidades**. Sea $H(t,i)=h_i(t)+qi-tv(q)$ en el equilibrio bilateral minimizante extendido al pasado como allí. Para una ventana de $L$ filas a fecha $u$, $b,L$ grandes, escribamos
$$
    \mu=U(q,L^{-1/2}),\qquad s_k=2^k b L/\mu,\qquad
    c(z_k^\pm)=c\pm d_0\, 2^{-\lambda k}\mu,\quad
                    0<\lambda<\alpha\theta .
$$
Por (619) las soluciones se encuentran en $q\pm L^{-1/2}$, entendiendo todo el intervalo entre esos dos precios, con $d_0>0$ fijo pequeño. A $h=1/B_{s_k}$ y para $z=q,z_k^\pm,z_{k+1}^\pm$, la inclusión en el radio $2/\sqrt L$ y (619) dan
$$
   U(z,h)\le C(h\sqrt L)^\alpha\mu
      \le C(b2^k)^{-\alpha\theta}\mu,\qquad
    h^{-2}=s_k U(q,h).
$$
Para los destinos extremos, al mirar el corte de edad $s_k$, (985)–(986) aplicados con ese mismo paso $h$ en horizonte $2s_k$ controlan el desvío de cada elegido de su característica en toda norma fija por $C_p(h^{-2}+2s_k U(z,h))$. Basta el corte determinista, incluso para la recta que se inició a edad doble. Los datos de equilibrio usan (559) y relojes posteriores independientes.

La separación de las posiciones de referencia entre dos rectas consecutivas de igual signo y entre cada recta y el equilibrio supera $d\,s_k 2^{-\lambda k}\mu$ descontando $L$. Por lo tanto, salvo $C_p (b2^k)^{-p}$ para cada $p$, los elegidos del mayor precio quedan a izquierda de los del menor en ese corte para todos los destinos de la ventana, por orden dentro de cada lista. Intercambiar desde el encuentro del de mayor precio al destino derecho con el de menor al izquierdo da incrementos de alturas en orden inverso al de los precios.

Los intervalos de incrementos de las dos rectas se encajan si no fallan las comparaciones entre niveles sucesivos. Las comparaciones con el equilibrio sólo se necesitan para $k$ arbitrariamente grandes y fallan finitas veces casi seguramente por sumabilidad. Quedan como testigos de (687) las comparaciones entre rectas y el exceso de oscilación de las dos rectas de nivel cero centradas por $q$. Este último cuesta $C_p b^{-p}$ por (559) y $|z_0^\pm-q|L\le\sqrt L$. Ningún testigo lee el pasado anterior a $u-2s_k$.

**Chequeos para usarlo en muchos centros.** En [095] §§2–6 la independencia entre índices sólo se invoca para losas disjuntas a centro fijo. En el control de tramos, una losa de escala $\sigma S$, $S=2^j$, da en las unidades de la madre un error positivo con factor
$$
 \sigma^{-\theta/16}(B_{\sigma S}/B_S)^{1-2\xi}
                    \min(1,\Delta/\sigma)^{3\theta/4}
$$
en el suceso de constante buena de esa losa, con $\Delta=(1+t)/S$. Como $\theta(1-2\xi-1/16)>3\theta/4$, la suma geométrica da la potencia indicada en (688).

El descuento por diámetro tiene factor al menos $d\Delta^{-\theta}$ en cada porción, suficiente para absorber las posiciones intermedias y para propagar la cota de perfil desde la cara inferior. La cantidad de excepciones generada por una losa independiente cuesta a lo sumo una constante más el logaritmo del exceso de su constante sobre el umbral, multiplicados por el indicador de exceso. Sus momentos exponenciales a parámetro fijo tienden a uno uniformemente, por todos los momentos de (655).

Para el perfil, en el anillo espacial $2^m R_S$ y $b=L_0 2^{m/4}$ de [095] §4, la edad que requiere el testigo de nivel $k$ es $\le C 2^k L_0 2^{m(1/4+1/(2\theta))} S$. Se etiqueta por el intervalo de índices $[j,j+l]$ de allí. Su coste tras sumar en pares $(m,k)$ con ese $l$ es $\le C_p 2^{-p(l+1)}$ para todo $p$ aumentando el orden de (687). Intervalos disjuntos tienen testigos independientes. Una extracción por longitudes decrecientes cubre por los intervalos triplicados todos los índices fallidos. Si falla una proporción positiva, la suma de longitudes elegidas es proporcional a $\log n$, y se cobra una potencia arbitraria por el peso exponencial de [095] §4, eligiendo $L_0$ al final. Los ensayos laterales de (690) van aparte, por torre en la dirección de su condicionamiento. No se obtiene independencia de los perfiles en distintas edades. La traslación del centro hasta una marca elegida después de las pruebas se permite precisamente por la unión sobre la lista polinómica de centros ordinarios.


## 6. Elegir la duración que da el premio solicitado

Éste es el paso nuevo para los reemplazos. Se obtiene la ventana de premio con **una única losa breve**. El índice temporal se elige según la ley antes de muestrear los relojes de la operación. En particular, no se detiene un reloj ante una prueba elegida por los ganadores.

Volvemos a llamar $S$ a la duración de referencia, $B=B_S$, $R=B^2$, $U=Z/B$ y $x=(i-\bar c t-x_0)/R$ con $|\bar c-c| S=o(R)$ o $\bar c=c$. El diámetro $D$ se mide en $x$. Los niveles y distancias se dan en estas unidades de la madre. En un intervalo de duración $\delta S$ con $\delta>0$ pequeño fijo y después $S$ grande, fijamos uno o dos centros $z_i$ con $|z_i|\le A$. Para cada uno escribimos $K_j(i)=\{|x-z_i|\le j r\}$, $j=1,2,3,4$, donde
$$
        \delta^{\nu_1}\le r\le 1/10,\qquad 0<\nu_1<\theta .
$$
Las bandas $K_4(i)$ han de estar disjuntas. Para la comparación por traslaciones se puede usar el centro de fila redondeada al inicio, con el mismo eje $\bar c$.

Tomamos un entero $k$ mínimo con $k B_{\delta S/k}\ge B$ y $s=\delta S/k$. Entonces
$$
  d \delta^{-\theta/(1-\theta)}\le k\le C\delta^{-\Theta/(1-\Theta)},
  \qquad B\le kB_s\le2B,\qquad R_s\asymp R/k^2. \tag{TA11}
$$
Basta aplicar (654) y monotonía de $B_t$. En particular $rk$ tiende uniformemente a infinito con una potencia de $1/\delta$.

**Afirmación.** Fijemos $0<\eta<1$, $L'>0$, niveles $h_i$ en un compacto de $(0,\infty)$ y $0<\xi<\theta/8$. Hay sucesos $E_i$ que sólo leen $K_4(i)$, con $E=\bigcap_i E_i$, y un suceso $G$ de la losa entera, tales que
$$
        \mathbb P(E)\ge e^{-C k},\qquad
        \mathbb P(G^c\mid E)\le C_p \delta^p\quad(p>0). \tag{TA12}
$$
En $E\cap G$, para todos los caminos de duración completa, se llama activo en $i$ al que toca $K_2(i)$ y tiene $D<r$, por lo que permanece en $K_3(i)$. Se tiene lo siguiente.

* Algún activo en cada $i$ tiene $U\ge h_i-\eta$ y todos los activos respectivos cumplen $U\le h_i+2\eta$.
* Todos los demás cumplen en cualquiera de sus puntas $x$
$$
            U\le\eta(1+|x|)^\xi-L'D . \tag{TA13}
$$
* Si se pide encuentro a pérdida fija $\Lambda>0$, se puede escoger el nivel $h_i$ en $[h_{\min}+\Lambda+2,H_*]$ con $h_{\min}\ge1$ arbitrario y $H_*<\infty$ fijo según esos parámetros. Dos activos en ese centro, ambos de $U\ge h_i-\Lambda$, usan una marca física común. Sirve entre dos muestras con los relojes de $K_4(i)$ compartidos y la misma prueba allí. Los otros centros no intervienen en la selección de este nivel.

Además, si $B_0$ es cualquier suceso decreciente por adición de marcas en la losa,
$$
                 \mathbb P(B_0\mid E)\le C\delta^{-C_1}\mathbb P(B_0).
 \tag{TA14}
$$
La misma dominación vale para sucesos arbitrarios del campo obtenido al completar **todos** los $K_2(i)$ con relojes ordinarios independientes, usando a la derecha su ley ordinaria.

### 6.1. Precios de un exceso y de una excursión

En este párrafo se permite cualquier subintervalo. Por (TA3), para una trayectoria que toca una de las bandas de radio acotado prefijadas,
$$
   \mathbb P\{\exists \pi:\ U+a k D\ge z,\ \text{con toque}\}
                 \le C k^4 e^{C k-c_1 k z},\quad z\ge0. \tag{TA15}
$$
Se usa $J=O(k^2)$ y se disminuye $a$. El error del eje es $o(1)$ en las unidades de $R$ a $\delta$ fija, por lo que se amplía la banda en uno y se absorbe en $Ck$ tomando $S$ grande. Para todo $h>0$ fijo el toque con $U\ge h$ cuesta $\le e^{-d_h k}$. Para verlo aun cuando $h$ es pequeño se usa (TA3) con $k'=\lfloor\lambda k\rfloor$ pasos, $\lambda$ pequeño fijo según $h$. Entonces $k'B_{\delta S/k'}/B\le C\lambda^{1-\Theta}$ y el término negativo domina al lineal en $k'$.

Otra consecuencia, para $d_0>0,C_*>0$ fijos, es
$$
 \mathbb P\{\exists\pi\text{ con toque}:\ 
              D\ge d_0 r,\quad U\ge-C_*(1+D)\}
                    \le e^{-d' r k^2}. \tag{TA16}
$$
En efecto, $akD-C_*(1+D)\ge d'' r k$ para $\delta$ pequeño. Este coste absorbe cualquier $e^{C k}$ a $C$ fijo.

Sea $M=\lceil\delta^{-P}\rceil$ con $P$ fijo tan grande que $(1+P)\theta>2\Theta/(1-\Theta)$. En un solo centro definimos $V_j(K)$ como el máximo de $U$ desde el comienzo de la losa hasta la fecha $j\delta S/M$, sobre trayectorias con puntas libres contenidas en $K$, $1\le j\le M$. Tiempo local desde cero. Definimos
$$
 p(h)=\mathbb P\{\max_j V_j(K_1)\ge h\},\qquad
 q_4(h)=\mathbb P\{\max_j V_j(K_4)\ge h\}.
$$
Para $h\ge h_0>0$ en cualquier compacto fijado y $\chi=1/(1-\Theta)$,
$$
       e^{-C(1+h)^\chi k}\le p(h)\le q_4(h)
               \le e^{-d_{h_0} k},\qquad q_4(h)\le C_0 p(h).
 \tag{TA17}
$$
La constante $C$ es independiente de la cota superior del compacto, admitiendo que primero se fije éste, luego se reduzca $\delta$ y luego se aumente $S$.

Para el piso basta $j=M$. Se parte en $k'=\lceil C_2(1+h)^\chi k\rceil$ intervalos. Interpolamos por las filas centrales redondeadas en los cortes. Los desplazamientos respecto de $c$ son de orden $\le 2R_{\delta S/k'}$ al tomar $S$ grande. En cada uno pedimos $Z\ge B_{\delta S/k'}$ con el piso uniforme de probabilidad de (640) en [140] §4. Por (654) el total es al menos $d(k'/k)^{1-\Theta}B\ge h B$ a $C_2$ grande.

La probabilidad es $\ge e^{-C_3 k'}$ por independencia y se quitan las excursiones fuera de $K_1$ por (TA16). El techo es el de toque positivo. Para comparar con $p(h)$ se quitan otra vez las excursiones de diámetro $\ge r/4$, despreciables ante $p(h)$. En las restantes basta cubrir la entrada de $K_4$ por un número absoluto de intervalos de largo $\le r/2$ y trasladar cada uno a un entorno del centro de $K_1$ por una traslación entera fijada de antemano. Los $M$ cortes están incluidos en la comparación sin factor adicional.

Si se requiere el encuentro, tomamos $l=\Lambda+2$ y $h_j=h_{\min}+jl$ para $1\le j\le J$ fijo grande. Para algún nivel $h$ de esa lista
$$
                  q_4(h-l)^2\le e^{-d k}p(h) . \tag{TA18}
$$
En caso contrario para $X_j=-\log p(h_j)$, incluido $j=0$, tendríamos $X_j>2X_{j-1}-d k-2\log C_0$. Por (TA17) con $d$ pequeño, $X_J\ge d_{h_{\min}}2^{J-1}k$. Contradice el techo $C(1+h_{\min}+Jl)^\chi k$ para $J$ grande. Fijamos $J$ antes de reducir $\delta$. El primer nivel válido determina la prueba y $H_*=h_{\min}+Jl$ es una cota previa. Su elección no mira los relojes.


### 6.2. Primer cruce observado en la malla

Fijemos el nivel $h$ asignado en cada centro. Trabajamos primero en uno solo. Salvo probabilidad $o(p(h))$, en cada paso de malla todo tramo contenido en $K_4$ tiene $U\le\eta$ simultáneamente. Basta (656) en duración $\delta S/M$, cubriendo $K_4$ por $O(1+(M/\delta)^{2\Theta})$ celdas, con error total
$$
     C M(1+(M/\delta)^{2\Theta})\exp\{-d\eta (M/\delta)^\theta\}.
$$
Por (TA11), (TA17) y la elección de $P$ esto sirve incluso si el margen $\eta$ es muy pequeño y fijo. En particular
$$
             V_j(K_4)\le V_{j-1}(K_4)+\eta,\qquad V_0(K_4)=0 .
$$
En la malla no hay marcas en los cortes. El hecho determinista usado es que el prefijo de cualquier camino contenido en $K_4$ está también contenido allí.

En el suceso de $p(h)$ tomemos el primer índice $j$ con $V_j(K_4)\ge h$. Así $V_j(K_4)\le h+\eta$ fuera del error anterior. Con coste adicional $o(p(h))$ podemos exigir que haya un realizador de nivel $h$ en este índice contenido en $K_2$ y de diámetro $<r/4$. En efecto se descartan todos los de diámetro $\ge r/4$ por (TA16). Si alguno de los restantes no está contenido en $K_2$, evita $K_1$ por completo. La existencia de uno así en cualquier índice sólo precisa relojes fuera de $K_1$ y cuesta $\le e^{-d_h k}$ por (TA17). Al intersectar con el suceso de $p(h)$ ambas probabilidades se multiplican por independencia.

Si se pidió encuentro, excluimos también que en algún índice haya dos trayectorias desde el comienzo hasta ese corte, contenidas en $K_4$, de premio normalizado $\ge h-l$ y certificados de marcas disjuntos. Su probabilidad es $\le q_4(h-l)^2$ por BK, aun al liberar el índice por separado para cada testigo. Basta (TA18).

En consecuencia hay un índice **determinista** $j_*$ con probabilidad $\ge p(h)/(2M)$ de las condiciones siguientes, referidas sólo al prefijo hasta él.

1. En $K_2$ existe una trayectoria completa de ese prefijo con $U\ge h$ y $D<r/4$.
2. $V_{j_*}(K_4)\le h+\eta$.
3. En la opción de encuentro, cualesquiera dos trayectorias completas del prefijo en $K_4$ de $U\ge h-l$ usan alguna misma marca.

Elegimos el primer índice con esa cota de probabilidad. **No** queda en las condiciones ni el éxito en $K_1$ ni información de las fechas posteriores a $j_*$. En el resto de la losa hasta su final, pedimos desde toda fila de $K_2$ en ese corte un enlace de $U\ge-\eta$ y diámetro $<r/4$, restringido a $K_3$. Esto cuesta probabilidad $\ge1/2$ independientemente del prefijo. Para justificarlo, en duración $\delta S$ (655) en sus propias unidades, convertido a las de $S$, da para cualquier subtramo, en ambas puntas, y para los enlaces de existencia con $-U$,
$$
         U\le C V\delta^{\theta(1-2\xi)}(1+|x|)^\xi
                               -a_0\delta^{-\theta}D, \tag{TA19}
$$
con $V\ge1$ de todos los momentos uniformes.

Se usó $B_{\delta S}/B\le C\delta^\theta$, $R/R_{\delta S}=(B/B_{\delta S})^2$ y el error del eje absorbido al fijar $\delta$ y aumentar $S$. Para los dos signos el diámetro queda acotado por $C V\delta^{\theta(2-2\xi)}$ en el compacto. Se completa el intervalo restante a una losa ordinaria de duración $\delta S$ para invocar la cota. Como $r\ge\delta^{\nu_1}$ los enlaces cumplen lo pedido salvo error $C_p\delta^p$. Si el resto es vacío se usa espera de duración cero.

Sean $E_i$ la conjunción del prefijo y esta última exigencia en el centro $i$, y $E$ su intersección. Las pruebas de centros distintos usan regiones disjuntas y
$$
      \mathbb P(E_i)\ge p(h_i)/(4M),\qquad
      E_i\subseteq A_i=\{\max_j V_j(K_2(i))\ge h_i\},\qquad
      \mathbb P(A_i)\le C_0 p(h_i).
$$
Restituyendo el argumento de centro en $p$, las constantes son uniformes. Éstas prueban el piso de (TA12). Los $A_i$ son crecientes y sólo leen sus núcleos $K_2(i)$. Por asociación, para todo fallo decreciente $B_0$ se tiene $\mathbb P(B_0\cap E)\le\mathbb P(B_0)\prod_i\mathbb P(A_i)$. Para un suceso sobre los relojes de la completación se usa directamente independencia de los $A_i$. Al dividir por $\mathbb P(E)$ resulta (TA14), incluso con $C M^2$ en lugar de la potencia genérica.

### 6.3. Clasificación después del relleno

En cada $K_4(i)$ se pide que todo trayecto contenido allí desde su $j_*$ hasta el final cobre $U\le\eta$. Su fallo ordinario es $\le C_p\delta^p$ por (TA19). Es independiente de las pruebas de otros centros y del prefijo en su centro. Al condicionar en $E$ cuesta a lo sumo el doble por la probabilidad de los enlaces. La concatenación de 1 y el enlace final tiene diámetro $<r/2$ y $U\ge h_i-\eta$. Para cualquier activo, 2 y el techo final dan $U\le h_i+2\eta$. Si además $U\ge h_i-\Lambda$, su prefijo alcanza $h_i-l$. Por 3 dos activos así usan alguna marca común, aun dentro de dos campos con ese mismo $K_4(i)$.

En las trayectorias inactivas que toquen algún $K_2(i)$ se tiene $D\ge r$. Una violación de (TA13) cuesta a lo sumo $e^{-d r k^2}$ por (TA16) antes de condicionar. El coste de condicionar es $\le e^{C k}$, absorbido. Las demás inactivas sobreviven con iguales cobros en la completación de todos los $K_2(i)$. Allí (TA19) exige (TA13) para todas las trayectorias salvo $C_p\delta^p$ en ley ordinaria, aumentando el orden para pagar (TA14). La conjunción de los techos y de (TA13) constituye $G$. Esto completa (TA12).

Para referencia, la causa de la pérdida polinómica en (TA14) es la selección de un casillero entre $M$. Una estimación por el inverso de $\mathbb P(E)$ en ese paso no alcanzaría para los fallos de (655) ni de los enlaces. La comparación con los sucesos crecientes de los núcleos es esencial.


## 7. Un relleno exteriormente probable para (701)–(702)

En [096] §§5–6 sean $C\ge1$, $0<\rho<1$ fijos y $K_0,K_1$ las bandas de radios $\rho,10\rho$ de **esa** nota. Tomamos en §6 $\delta=\sigma$, un único centro en cero, $r=\rho/10$, $\eta=1/10$, $h_{\min}=10$, $\Lambda=30(C+1)$. Resulta un nivel $h\le H_*$ de encuentro, con $h-\Lambda\ge12$. La prueba $E$ sólo lee el interior de $K_0$. Todo visitante de $K_0$ con punta exterior a $K_1$ es inactivo, $D\ge9\rho$ y sus dos puntas satisfacen $|x|,|y|\le D+\rho$. Eligiendo $L'$ grande según $\rho,C$, (TA13) da
$$
                    U<-10 C\big((1+|x|)^{3/4}+(1+|y|)^{3/4}\big).
$$
Para dos puntas en $K_1$ hay techo $H=H_*+2$, y todo trayecto entre ellas de $U\ge h-\Lambda$ es activo. En el campo original ordinario ambos techos se cumplen salvo $C_p\sigma^p$ por (TA19).

Pedimos además que hacia cada salida en $K_1$ haya una entrada allí con enlace de $U\ge-H$. En ley ordinaria el fallo cuesta $C_p\sigma^p$ en todo orden. Basta unir desde la entrada de transversal más próxima redondeada hacia dentro. Hay $O(1+\sigma^{-2\Theta})$ celdas de escala $R_{\sigma S}$. En cada una a escala propia se aplica (657) con parámetro $\sigma$ incluyendo acceso, y el precio en unidades $B$ cuesta $O(\sigma^{\theta-\theta/8})$. Se toma $S$ grande tras $\sigma$.

El fallo es decreciente y (TA14) mantiene todas las potencias a condición de $E$. Por (TA12), dado $E$ la probabilidad de cualquier fallo adicional es $\le C_p\sigma^p$. Como el exterior de $K_0$ es independiente de $E$, por Markov salvo probabilidad exterior $\le C_p'\sigma^p$, el éxito conjunto al renovar $K_0$ cuesta probabilidad condicional al menos $\mathbb P(E)/2\ge e^{-C' k}$. A $\sigma$ fija este piso es positivo uniformemente en $S$ grande.

En (699)–(700), aun variando la entrada hasta una unidad, se ofrece una lectura $\ge F+h-\eta-5C-1$ por el activo construido. Evitar $K_0$ da a lo sumo $F+1$, y la pérdida anterior descarta al visitante con punta exterior a $K_1$. En $K_1$ el valor sin pago del tramo es $\le F+14C+1$, de donde
$$
              U\ge h-\eta-19C-2\ge h-\Lambda .
$$
Así cualesquiera dos ganadores alcanzan el nivel de encuentro. Para la comparación de perfiles, en igual entrada los cambios sólo pueden producir aumento por una visita al núcleo, acotada por el techo $H$ y (699) salvo visitantes exteriores descartados. En el caso de disminución, los óptimos antiguos a salidas alejadas ya evitaban el núcleo por el techo original y en $K_1$ se usa el enlace exigido. Se obtiene el error uniforme $H+14C$ de (702), propagado por contracción para cambios sucesivos. En (716) basta fijar la separación de índices tras este $H$. El procedimiento de (717) sólo usa la posición posterior común y la localización de las dos puntas. Se conservan ambos datos. No es necesario sostener la relación numérica $aJ=6J/5$ entre umbrales de [096].

## 8. Dos intervalos de premio bastan para (719)–(720)

Tomemos los parámetros de [099] §1 con la separación $\ge10r_0$ de los centros $z_i$. Al comienzo y al final de la puerta de duración $\sigma S$ usamos dos intervalos de duración $\delta S$, dejando el resto para un solo conector. Fijemos
$$
         r=\sigma^2,\qquad \delta=\sigma^J,\qquad J\nu_1>2 .
$$
Así $r\ge\delta^{\nu_1}$ y $4r<r_0/10$ para $\sigma$ suficientemente pequeño. Sean $\eta>0$ con $20\eta (3+A)^\xi<\varepsilon$ y
$$
      M_0=2(H_{\max}+2),\qquad
      L'\ge10 L_1+100(M_0+1)/r_0 .
$$
En el primer intervalo se usa §6 con encuentro, $h_{\min}=10$ y $\Lambda=4$. Sus niveles $h_i^0$ tienen cota común $H_*$ fijada antes de $\eta,L'$ y de los niveles individuales, por (TA18). Tomamos $H_0\ge H_*+12$. En el último intervalo se usa el mismo §6 sin exigir encuentro y con los niveles prescritos $H_i-h_i^0\ge12$. El primer intervalo de cada centro se puede compartir sin conocer el nivel $H_i$ particular. Si dos muestras tienen el mismo centro y los mismos parámetros globales se eligen las mismas opciones en (TA18) y en §6.2, como funciones de la ley antes del sorteo. Se usa el mismo redondeo por traslaciones enteras.

Para el conector exigimos dentro del radio $r_0$ de cada centro enlaces de $U\ge-\eta$ de toda punta en su $K_3$ en la cara inicial a toda punta en su $K_3$ en la cara final. Esta exigencia cuenta en la prueba local del mismo centro.

En efecto el conector tiene duración comparable a $\sigma S$ y los extremos caben en un compacto de sus unidades por $r\sigma^{-2\Theta}=o(1)$ y la elección del eje. Por (657) a parámetro $\sigma$ y (TA19), en la ley ordinaria se realizan con premio de módulo $O(\sigma^{\theta-\theta/8})$ y sin salir del radio pedido salvo probabilidad $C_p\sigma^p$. El descuento de (TA19) excluye en todos los enlaces de premio $\ge-\eta$ una excursión de diámetro fijo. La prueba de enlaces interiores se puede leer en ese radio, con probabilidad conjunta $\ge1/2$. Condicionando en ella, (TA13) para todos los tramos que atraviesan el conector sigue fallando a lo sumo con probabilidad $C_p'\sigma^p$ por (TA19).

El suceso local $E$ de (719) es la intersección de las pruebas $E$ de las dos losas cortas y la prueba de enlaces en el conector. Tiene probabilidad $\ge e^{-Ck}/2$ por independencia temporal, con $k$ de (TA11) a duración $\delta S$. Para $G_0$ pedimos los éxitos $G$ de las dos primeras pruebas y el techo para el conector. Se tiene
$$
             \mathbb P(G_0^c\mid E)\le C_p \sigma^p .
$$
Se puede así alcanzar el presupuesto $\pi$ de [099] y de (726) de [100 v1 §2](../../avances/100_empalme.md). Para el control exterior de [101 v1 §5](../../avances/101_exteriores.md) se conserva la mensurabilidad de $E$ dentro del recinto. La proyección al exterior paga $\sqrt\pi$ por Markov porque $E$ es independiente de él y se estima ya el fallo **condicionado** en $E$. La cantidad de listas externas no aumenta con $M$. El índice de §6.2 pertenece a la definición determinista de la prueba para cada opción ya listada.

Clasificamos como activo de la puerta al camino que permanece en el radio $r_0$ de un centro y es activo allí en al menos uno de los intervalos cortos. Concatenando los dos activos altos en ese centro con el enlace interior se alcanza $H_i-3\eta$. En un activo sólo ese centro puede contribuir en los intervalos cortos. Su premio es a lo sumo $H_i+4\eta+3\eta(2+A)^\xi<H_i+\varepsilon$. Si alcanza $H_i-1$ necesita ambos intervalos activos, pues faltar en uno resta al menos $12$ salvo los errores ya acotados. En el primero alcanza $\ge h_i^0-2$. Por el encuentro de §6 dos caminos así usan una misma marca incluso entre dos muestras con el primer intervalo compartido.

En cualquier otro trayecto, si hay algún intervalo corto activo, el diámetro total satisface $D\ge r_0-3r$ por salir del radio de ese centro. La suma de diámetros de los segmentos que pagan (TA13) es entonces $\ge D-2r\ge3D/4$. La suma de los premios restantes es $\le M_0$. Sin intervalo corto activo se paga al menos $D$ y se omite $M_0$. En cualquiera de las puntas exteriores $x$ los tres errores positivos suman a lo sumo $3\eta((1+|x|)^\xi+1+D)$, que junto a la elección de $L'$ da (720). Éste es todo el control requerido para la reunión de [099] §6 y los conectores de [100] §§4–8.

**Alcance para una redacción corta.** La línea estrictamente necesaria para los anillos es (TA1)–(TA6), el §4 a parámetros de fallo arbitrarios pero fijos, el detector de §5 y los §§6–8. El §3 y las potencias de la localización en §4 se pueden reservar para las afirmaciones cuantitativas. En el uso a error fijo se elige primero $A$ grande por (665)–(666) y acceso en los compactos, luego $d_0$ pequeño por (TA9), luego la malla de franjas, después el margen $b$ en (TA5) y por último el radio de consulta $\rho$ pequeño por (657). Los controles de frecuencia aplican (690) sólo después de esa elección. Esta opción no da una tasa en (681). Para la versión con tasa, la prueba completa está en §4.

No se supone curvatura, potencia exacta, identificación del paisaje ni una ley browniana del perfil. El piso negativo de [141] se usó para la contracción de una punta libre y el premio de [140] en las cajas de variación y la selección de fechas. El valor de estas simplificaciones depende de conservar el orden de condicionamientos, en especial la diferencia entre el exterior de la franja elegida en (TA5) y la ley de una prueba prefijada, y el coste polinómico de (TA14) frente al coste exponencial permitido sólo en (TA16).

Cierre de la primera versión el 2026-12-15 07:18:32 -0300, Santiago de Chile.

