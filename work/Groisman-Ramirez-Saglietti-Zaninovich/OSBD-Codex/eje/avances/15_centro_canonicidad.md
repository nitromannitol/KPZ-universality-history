# Un centro físico finito y agregación de costos completos

**13 de diciembre de 2026.** Se usa la ley general de [12], la suma de [13] y el incremento de [14]. Se evitan expansiones adicionales en los costos individuales. El centro que se usará en el resultado principal requiere una esperanza finita de un costo de visitas entre cortes de una geodésica libre.

## 1. Una escala de corte

Sean
$$
 e_h=1+\sqrt{q_h}+q_h h^{-1/3},\qquad q_h=h/\ell,\quad
 s_h=\sqrt\ell\,h^{1/3},\quad w_h=s_h^2 .
$$
Para $h\le\ell^3$ se tiene $e_h\le1+2\sqrt{q_h}$. Se usa la convención de simultaneidad de [08], con error de cualquier potencia en ventanas polinómicas, y la ley de Poisson de tasa uno independiente por filas. Fijemos una potencia entera de dos $R$ con $\ell^{5/2}\le R\le\ell^3$.

**Definición del centro.** En una caja auxiliar determinista de $M_0=\lceil\ell^{120}\rceil$ filas y duración $M_0\lambda$, tómese el bloque de $R$ filas con margen izquierdo $\lfloor(M_0-R)/2\rfloor$. Sean $D^\pi(R)$ el déficit de imponer **todas** sus visitas entre los últimos cruces de la canónica madre en los dos extremos y
$$
 v_R(\lambda)=\frac1R\,\mathbb E\big[D^\pi(R)\wedge\ell^{10}\big].
                                                                  \tag{1}
$$
El costo inviable es infinito antes del truncamiento. El centro es una función determinista de $\ell,R,\lambda$ y no emplea parámetros de pérdida o de excepción. La altura auxiliar se elige para que el error de [12, (2)] sea despreciable. No se interpreta (1) como una fórmula eficiente de simulación. La pendiente temporal siempre es tiempo por fila.

La hipótesis a la escala $R$ es que existe $v_0$ tal que en las cajas de alturas $1\le h\le R$, en todos los compactos de $\lambda/\ell>0$ que se usen,
$$
 \begin{split}
 0\le v_0(\lambda)&\le C/\ell,\quad
 \ell |v_0(\lambda)-v_0(\lambda')|
    \le C_\alpha\ell^\alpha(|\lambda-\lambda'|/\ell+\ell^{-10}),\\
 |D_I-|I|v_0(\lambda)|&\le C_\alpha\ell^\alpha e_h
                       \quad\text{para todo intervalo }I .
 \end{split}                                                     \tag{2}
$$
Se exige para cada $\alpha>0$, simultáneamente en la segunda línea. Es la hipótesis para **todas** las ventanas polinómicas, no sólo las de altura $R$. Se verificará dos veces en [16]. El primer uso, en $R$ de orden $\ell^{8/3}$, sigue de [06, (3)] y [10, (1)] para $v_0=v$ de [02].

**Proposición.** Bajo (2) se tiene
$$
 \begin{split}
 0\le v_R(\lambda)&\le C/\ell,\qquad
 \ell|v_R(\lambda)-v_0(\lambda)|\le C_\epsilon\ell^\epsilon e_R/q_R,\\
 \ell|v_R(\lambda)-v_R(\lambda')|
    &\le C_\epsilon\ell^\epsilon(|\lambda-\lambda'|/\ell+\ell^{-10}).
 \end{split}                                                      \tag{3}
$$
Para cualquier tira de $n$ bloques de $R$ filas de la canónica de una caja de pendiente $\lambda$, con un margen de al menos $R$ filas antes y después de la tira, $nR\le\ell^6$, se tiene simultáneamente
$$
 \left|\sum_{i=1}^n D^\pi_i(R)-nR v_R(\lambda)\right|
       \le C_\epsilon\ell^\epsilon e_{nR}.                         \tag{4}
$$
En particular, para $R\le M\le\ell^6$, todos los intervalos $I$ de la caja entera,
$$
 D_I\le |I|v_R(\lambda)+C_\epsilon\ell^\epsilon e_M .              \tag{5}
$$
La cota (5) es sólo el signo alto del costo.

**Primera línea de (3).** En la caja auxiliar se usa [08, (2)] en el bloque, con cambio relativo de pendiente $O_{\log}(R^{-1/3})$. Por (2) el costo entre sus cruces difiere de $R v_0(\lambda)$ a lo sumo en $C_\epsilon\ell^\epsilon e_R$. Fuera del fallo arbitrario no actúa el recorte de (1). Se integra, pagando el fallo con $\ell^{10}$. La cota de tamaño sigue porque $e_R/q_R$ decrece como potencia.

## 2. Puntajes en la jerarquía de tamaños

Sea $\delta\in(0,1/20)$ tan pequeño como se requiera al final, y sean
$$
 b=2^{\lceil\delta\log_2\ell\rceil},\qquad h=b,2b,4b,\ldots,R,\qquad
 L_h=\ell^\delta(1+\sqrt{q_h}).
$$
A cada bloque de $h$ filas se le asigna un puntaje $Z_h$. Si $h=b$ es el déficit de todas las visitas entre los dos cruces canónicos. Si $h>b$ es el incremento $X$ al imponer el corte canónico central en ese bloque, con todas las visitas exigidas. Estos cálculos usan siempre la misma canónica madre. El déficit de la hoja se trunca en $L_b$ y el incremento en $L_h$, desde arriba. En inviabilidad se usa el tope en la hoja y cero en el incremento, como en [14]. En los cortes que se usan para calcular el puntaje, se busca la primera marca recogida estrictamente después en filas y se toma su instante por la izquierda. Si falta una de esas marcas dentro del bloque ampliado en $h$ filas a cada lado, se usa cero para todo el puntaje. Es una regla local en el sentido de [13]. En particular no depende de los extremos de la caja si se conserva ese tramo de la canónica. La lectura de los cortes en la nueva caja es la misma aun cuando un salto se extienda por varias filas. Los supremos en ventanas acotadas se reducen a cálculos sobre palabras finitas con extremos entre marcas o en sus dos lados.

Simultáneamente en cualquier caja de pendiente comparable, para cada bloque cuyo margen de lectura está dentro, se usan los valores verdaderos sin truncar ni descartar, salvo fallo de potencia arbitraria. Por [08, (2)] hay marcas recogidas en toda franja de tamaño de potencia. En efecto en una franja vacía de marcas recogidas se podrían completar con tiempo cero los cruces de una subfranja de tamaño comparable, contra esa estimación. Los tres intervalos al cortar en dos mitades tienen duraciones características con cambios relativos de pendiente $O_{\log}(h^{-1/3})$. Por (2), la suma de los dos déficits de los hijos difiere del déficit del padre en $\le C_\alpha K\ell^{2\alpha}e_h$. Se usa $q_h h^{-1/3}\le e_h$ y se cancelan los centros de los tres déficits. Se toma $\alpha<\delta/4$. En la hoja basta (2) con $q_b=o(1)$. Se concluye la afirmación, incluso para la caja auxiliar.

Para las medias móviles de [12, (G)] sirven los siguientes $g_h$:
$$
 g_b=q_b,\qquad
 g_h=\ell^{-1+\delta/2}+q_h/s_h\quad(h>b).                        \tag{6}
$$
En la hoja una contribución positiva exige una omisión en sus filas. Se usa [08, (6)] en la banda determinista de $9b$ filas y, fuera del fallo regular, el tope $C_\alpha\ell^\alpha$ de (2) en la hoja, con $\alpha$ arbitrario. Así se obtiene (G), incluso con el tope fijo $L_b$. Para los incrementos, primero en las cajas deterministas de $9h$ filas y todos los recortes de (TRm), se aplica [14, (7)] con $\beta=\delta$, $\zeta<\delta/4$ y $H=h$. Los márgenes desde el bloque hasta la raíz son de proporción fija. En las hipótesis de [14] se usa $B_u=\ell^\alpha e_u$ para $u\ge\ell$ hasta $R$, con $\alpha>0$ arbitrariamente pequeño. Se verifica (B) de esa nota pues
$$
 e_u/s_u\le 1/s_u+u^{1/6}/\ell+u^{1/3}/\ell^{3/2}
          \le C\ell^{-1/2}\qquad (\ell\le u\le R).
$$
El término de los tamaños grandes en (7) tiene suma a lo sumo $C\ell^{2\alpha} q_h/s_h$, porque $e_u^2\le C q_u$ allí y $q_u/s_u$ crece como $u^{2/3}$. Se deduce la media de (G) en tales vértices para cualquier pérdida de potencia. Se usa (TRm) al puntaje no negativo $Z_h$ de tope polinómico y lectura interior invariante, con [07, (B3)] como en [10, (11)]. Esto da (G) en las celdas de $9h$.

En todos estos tamaños $0<g_h\le L_h$ para $\ell$ grande y
$$
 g_h h^{1/3}\le C\ell^{\delta/3}q_h,\qquad
 g_h L_h\le C\ell^{2\delta}q_h.                                  \tag{7}
$$
Para el primer término de $g_h$ con $h>b$ se usa $\ell^{\delta/2}\le h^{2/3}$. Para el segundo se usa $s_h=\sqrt\ell h^{1/3}$ y $(1+\sqrt{q_h})/s_h=O(1)$ hasta $\ell^3$. En $h=b$ basta $b^{1/3}\le C\ell^{\delta/3}$.
## 3. Identificación de la media y agregación

Sea $z_h(\lambda)$ la media de [12] para $Z_h$ con horizonte suficiente para [13] y error de (3) de [12] menor que $\ell^{-100}$, eligiendo primero la potencia requerida y luego el horizonte. En una aplicación simultánea se escoge para cada familia un grado suficientemente grande. La definición de $v_R$ no se modifica. Para la caja auxiliar se tiene
$$
 \left|\ell v_R(\lambda)-
 \left(\frac{z_b(\lambda)}{q_b}
        -\sum_{b<h\le R}^{\rm diádico}\frac{z_h(\lambda)}{q_h}\right)\right|
 \le C\ell^{-25}.                                                \tag{8}
$$
En efecto en la canónica de esa caja se subdivide el bloque central en dos mitades hasta las hojas de tamaño $b$. Se telescopa [10, (3)]. Al estar las visitas exigidas en todas las filas y usarse siempre los mismos tiempos de la canónica, el costo del bloque es la suma de los costos de las hojas **menos** todos los incrementos de los nodos internos. Esta igualdad vale para los puntajes y la variable truncada de (1) salvo una excepción de potencia arbitraria por §2. Hay $R/h$ puntajes en cada altura. Para cada uno se aplica [12, (2)] con $Y=1$ y $m=\lfloor M_0/10\rfloor$. La banda de $9h$ tiene los márgenes necesarios y $s_h/s_m\le C\ell^{-39}$. El error, en unidades de (8), es a lo sumo $C\ell^{1-39}\sum_h g_h/q_h$ más el de truncamiento, menor que la cota indicada. No se ha supuesto estacionariedad exacta de la canónica finita.

Ahora [12, (3)] y (7) aplicadas a (8) dan, con $\Delta=|\lambda-\lambda'|/\ell$,
$$
 \ell|v_R(\lambda)-v_R(\lambda')|
     \le C_\alpha\ell^{\alpha+\delta/3} K\,\Delta+C\ell^{-25}.
$$
Se puede tomar $\delta$ arbitrariamente pequeño pues la misma esperanza (1) se compara con todas las jerarquías. Esto prueba la segunda línea de (3). El orden de la elección del horizonte evita pedir a una única media armónica de ventana fija todas las potencias de error.

Para (4) se hace el mismo telescopado en cada uno de los $n$ bloques mediante los puntajes de §2. En cada altura usada se obtiene una tira contigua de $nR/h$ bloques con el margen de lectura. Por [13, (1)] y (7) se tiene simultáneamente, con $U=nR$,
$$
 \begin{split}
 \left|\sum_i \big(Z_{h,i}-z_h(\lambda)\big)\right|
 &\le C_\alpha\ell^\alpha\left[L_h+
            \sqrt{(U/h)g_h L_h}+(U/h)^{2/3}g_h\right]\\
 &\le C_\alpha'\ell^{\alpha+\delta}
          \left[1+\sqrt{q_U}+q_U U^{-1/3}\right].
 \end{split}
$$
Se usó $(U/h)^{2/3}q_h h^{-1/3}=q_U U^{-1/3}$. La suma en alturas y (8), con $q_U\ell^{-25}\le\ell^{-20}$, prueban (4). Primero se eligen $\delta,\alpha$ pequeños según $\epsilon$ y luego las potencias de todas las excepciones. Esta prueba aplica a cualquier origen en filas de la tira y a cualquier par de tiempos de la madre dentro del evento simultáneo.

## 4. Bordes y signo superior

En la caja madre de altura $M\ge R$ se parte en bloques consecutivos de $R$ y un último resto de tamaño $<R$ si hace falta. Para no pedir duración en un resto corto, si no es vacío se junta el resto al bloque anterior. En ese último trozo, de altura en $[R,2R)$, se pueden usar dos subbloques de alturas entre $R/3$ y $R$ con redondeo. No hace falta subdividir si el tamaño es exactamente $R$. Todos los cortes son los de la canónica de la caja madre.

Para acotar $D_I$ desde arriba se imponen los cruces y se suman los déficits de las exigencias correspondientes. En los bloques enteros de $R$ interiores a $I$ con margen $R$ respecto de ambos bordes de la madre se aplica (4) si los hay. Los demás trozos que tocan $I$ son un número acotado y tienen altura $\asymp R$ a lo sumo $R$. En cada uno se usa (2), con centro cambiado a $v_R(\lambda)$ mediante la primera línea de (3), [08, (2)] para su propia pendiente y el módulo de $v_0$. El precio es $C_\epsilon\ell^\epsilon e_R$ por trozo. Se usa (2) para la intersección con $I$, incluso si es corta. Por concatenación y aditividad del libre entre los cortes se obtiene (5).

Para alturas $M\le R$ también se puede cambiar $v_0$ por $v_R$ en (2) con pérdida arbitraria. En efecto $q_M e_R/q_R\le e_M$ por monotonía de $e_h/q_h$. Esta observación dará la base del signo inferior al aumentar $M.
