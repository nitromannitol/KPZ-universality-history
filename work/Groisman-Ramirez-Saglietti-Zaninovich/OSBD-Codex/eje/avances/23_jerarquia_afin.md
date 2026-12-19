# Jerarquía afín de costos completos

**13 de diciembre de 2026.** Se identifican la media finita de [15, (1)] y su término lineal en la pendiente a partir de los costos localizados de [21], las correcciones de [10] y los incrementos de [22]. Se preserva la duración de cada tira completa entre los cruces de la canónica.

## 1. Hipótesis y conclusión

La ley y las convenciones son las de [22, §1]. Sean $3\le P<6$ fijo, $R=2^{\lfloor P\log_2\ell\rfloor}$, $B_h=1+\sqrt{h/\ell}$, $q_h=h/\ell$, $s_h=\sqrt\ell h^{1/3}$. El valor $P$ en esta nota controla la altura de un bloque y no limita el grado de la ventana polinómica. Se usa un centro previo $v_0$ para el cual
$$
 |D_{\rm total}-h v_0(\lambda)|\le C_\alpha\ell^\alpha B_h
           \quad(1\le h\le R)                                    \tag{1}
$$
simultáneamente en las cajas comparables de **cualquier** ventana polinómica, con los cuantificadores de [08], para todo $\alpha>0$. Se supone [22, (A)] para $v_0$ con $d(\lambda)=\kappa p'(\lambda)$, $p(\lambda)=(1+\sqrt\lambda)^{-2}$. Hay una excepción de arranque. Si $P=3$, se permite tomar el centro $v^{(3)}$ de [16], con su módulo de [15, (3)] y el control [16, (1)] para intervalos hasta $R$. A ese tamaño $h^{2/3}/\ell\le\sqrt{q_h}$ y (1) es consecuencia de [16]. No se presupone (A) en este arranque.

Definimos $v_R$ exactamente por [15, (1)], incluso para $R>\ell^3$, con la misma raíz auxiliar de $M_0=\lceil\ell^{120}\rceil$ filas, tiempo $M_0\lambda$, bloque central de $R$ y recorte en $\ell^{10}$. Entonces para todo $\epsilon>0$
$$
 \begin{split}
 0\le v_R(\lambda)&\le C/\ell,\qquad
 \ell|v_R(\lambda)-v_0(\lambda)|\le
            C_\epsilon\ell^\epsilon/\sqrt{q_R},                  \tag{2}\\
 \ell|v_R(\mu)-v_R(\lambda)-d(\lambda)(\mu-\lambda)|
   &\le C_\epsilon\ell^\epsilon
         \rho((\mu-\lambda)/\ell),\qquad
 \rho(x)=x^2+\ell^{-1/2}|x|+\ell^{-10}.                           \tag{3}
 \end{split}
$$
Para cualquier tira $J$ de $n$ bloques de $R$ filas consecutivos con $u=nR\le\ell^6$, entre los cruces de una canónica madre de pendiente $\lambda$ y con márgenes de al menos $R$ filas en la madre,
$$
 \left|\sum_{i=1}^n D_i^\pi(R)-u v_R(\lambda)
                 -d(\lambda)(V_J-\lambda u)\right|
        \le C_\epsilon\ell^\epsilon B_u .                        \tag{4}
$$
Es simultánea en las tiras y las cajas de las ventanas anteriores. La duración $V_J$ es la del tramo completo de esa misma canónica. En consecuencia (1) vale también con $v_R$ y se tiene el signo alto
$$
 D_{\rm total}\le H v_R(\lambda)+C_\epsilon\ell^\epsilon B_H
                    \qquad(1\le H\le\ell^6) .                    \tag{5}
$$

## 2. Los puntajes del telescopado

Tomemos $\delta>0$ arbitrariamente pequeño según las precisiones a conseguir, como en [21]. Sea $r=2^{\lceil(1+\delta)\log_2\ell\rceil}$, que divide $R$. En cada bloque de $R$ filas se divide en mitades hasta el tamaño $r$. Se emplean las siguientes reglas con los mismos parámetros en todas las ventanas, incluida la auxiliar.

* En los bloques de $r$ filas usamos $F$ de [10, (7)] con $L_r=\ell^\delta q_r$ y con los costos individuales localizados en radio $r$ de [20, §3] y su tope polilogarítmico. Es la diferencia truncada entre el defecto de las visitas completas en el bloque y la suma de esos costos en sus filas. Es un puntaje de lectura en $3r$ filas. Se tiene [12, (G)] con $g_r=q_r\ell^{-5/6}$ por [10, (11)]. El redondeo diádico de $r$ sólo cambia constantes. Para todo $\delta>0$ fijo pequeño se tiene $\ell^{1+c}\le r\le\ell^{3/2}$ para algún $c>0$. El recorte no actúa salvo excepción arbitraria por [06, (3)] y (SP), usando exponentes menores que $\delta$.
* En los bloques de $h=2r,4r,\ldots,R$ se toma $X_h$ el incremento ordinario por imponer el corte de la mitad, exigiendo todas las visitas, con tope $L_h=\ell^\delta B_h$. Se usa la regla de [15, §2] con lectura de $3h$ filas, cero en ausencia de marca para leer algún cruce o en inviabilidad, y el incremento recortado en los demás casos. La regla es siempre no negativa. Se tiene [12, (G)] con $g_h=q_h/s_h$ y el tope no actúa salvo fallo arbitrario.

Para justificar la última afirmación, con (A) se aplican [22, (6), (8)] con $\theta$ arbitrariamente pequeño frente a $\delta$ y a la pérdida requerida en (G). La hipótesis (D) de esa nota se pide en el padre y cajas de altura menor o igual, cubiertas por (1). La altura de los padres es $\ge\ell^{1+\delta}$ y las condiciones de su §4 valen para los vértices de los recortes deterministas de una banda de $9h$ filas, usando la pendiente de la raíz en cada caso. El incremento ordinario no depende de esa elección de referencia. Se aplica (TRm) al puntaje recortado como en [15, §2]. La lectura es estrictamente interior por los márgenes de los recortes. La no actuación del tope sigue de (6) de [22] en la madre verdadera, junto con [08, (2)] para la disponibilidad de marcas. En el arranque $P=3$ se usa [14, (7)] con $B_h$ de esa nota igual a $\ell^\theta B_h$ de ésta para $h\ge\ell$, y [16, (1)]. La suma diádica cuesta $\le C_\alpha\ell^{2\theta+\alpha}q_h/s_h$ pues $B_h^2\lesssim q_h$ allí y el término de tamaños pequeños se absorbe para $h\ge 2r$. Para el tope en el arranque se usa [16] en padre e hijos y el módulo de [15, (3)], con $q_h h^{-1/3}\le\sqrt{q_h}$.

En esta jerarquía se tiene para todos los tamaños considerados
$$
 0<g_h\le L_h,\qquad
 L_h\le C\ell^{2\delta} B_h,\qquad
 g_h L_h\le C\ell^{2\delta} q_h,\qquad
 g_h h^{1/3}/q_h\le C\ell^{-1/2+\delta/3}.                         \tag{6}
$$
En efecto para $h>r$ se usa $B_h/s_h\le C$ hasta $\ell^6$, y en $r$ se tiene $q_r\asymp \ell^\delta$. Estas cotas hacen que el efecto de los incrementos en la pendiente sea de orden menor que el de los costos individuales.
## 3. Alcance en la caja auxiliar y comparación de centros

Primero demostramos (2). Usar (1) sólo en el bloque central de (2) de esta nota y tomar el módulo de su cambio de pendiente daría en general un término $q_R R^{-1/3}$ demasiado grande. Se usa la cancelación en una tira macroscópica de la raíz auxiliar.

En esa raíz se comparan los costos de cualquier par de bloques de $R$ filas con márgenes $\ge M_0/5$. Para ello se puede usar una regla de [12] que lee el déficit completo entre cruces canónicos con tope $\ell^{10}$, en las $3R$ filas como en [15, §2]. Se asigna el tope en inviabilidad. Por [08, (2)] las búsquedas de cruces fallan con probabilidad de potencia arbitraria. Se usa (G) con $g=\ell^{10}$ por el propio truncamiento y se aplica [12, (2)] con test uno y retardo $\lfloor M_0/20\rfloor$. Las esperanzas de los dos costos truncados difieren en a lo sumo
$$
 C_\alpha\ell^{10+\alpha}(R/M_0)^{1/3}+O_A(\ell^{-A})
     \le \ell^{-26}
$$
tomando por ejemplo $\alpha=1$. Esto incluye el bloque que define $v_R$.

Sea $U$ una tira de $N$ bloques completos de $R$ dentro de esos márgenes con $NR\asymp M_0$. Se aplica (1) a cada uno **por separado** en el entorno de la madre. Si $\mu_i$ es su pendiente, por [08, (2)] se tiene $|\mu_i-\lambda|/\ell\le K R^{-1/3}$. Por (A) y [22, (3)] el costo crudo en cada bloque vale
$$
 R v_0(\lambda)+d(\lambda)R(\mu_i-\lambda)
                         +O_\alpha(\ell^\alpha B_R).
$$
En el arranque $v_0=v_R$ por definición y no se necesita compararlos. En el caso general el error admite cualquier $\alpha>0$ y el tope no actúa fuera de la excepción arbitraria. En el promedio de los $N$ bloques, por [08, (2)] en la tira entera,
$$
 \frac1N\left|d(\lambda)(V_U-\lambda NR)\right|
           \le K q_R M_0^{-1/3}.
$$
Se integra la igualdad para el promedio truncado, pagando las excepciones por el tope y los tamaños polinómicos. La comparación de medias da $|R(v_R-v_0)|\le C_\epsilon\ell^\epsilon B_R$, como se requería. El tamaño $0\le v_R\le C/\ell$ también se obtiene directamente por (1) en la subcaja central y $v_0\le C/\ell$.

Para identificar la parte no lineal escribimos $z_r$ para la media de [12] del puntaje $F$ y $z_h$ para las de los $X_h$, $h>r$, con la precisión de [12, (3)] fijada antes del horizonte, suficiente para [13] y menor que $\ell^{-100}$ en el residuo. Se tiene
$$
 \left|\ell\left(
 v_R(\lambda)-a_r(\lambda)-\frac{z_r(\lambda)}r+
        \sum_{h=2r,4r,\ldots,R}\frac{z_h(\lambda)}h\right)\right|
       \le \ell^{-22}.                                           \tag{7}
$$
En efecto el costo del bloque central es la suma de los costos individuales de radio $r$, más la suma de los $F$, menos todos los incrementos de los nodos internos, salvo la excepción común de §2 de probabilidad arbitraria. Es el telescopado de [10, (3)] con visitas completas y extremos de la misma canónica. En la caja auxiliar los costos individuales tienen la media de [21, (3)] a error $\le\ell^{-30}$. Para cada uno de los $R/h$ puntajes del tamaño $h$ se usa [12, (2)] con test uno. La suma de errores en las unidades de (7) es a lo sumo
$$
 \ell^{-29}+
 C_\alpha\ell^\alpha\sum_h(g_h/q_h)(h/M_0)^{1/3}
 +O_A(\ell^{-A}).
$$
Con (6) esto prueba (7). En particular la elección de $\delta$ no afecta al centro físico.

Por [21, (8)] y (7), para demostrar (3) sólo queda el módulo de la suma de los $z_h$. Con $\Delta=|\mu-\lambda|/\ell$ es a lo sumo, en unidades de (7),
$$
 C_\alpha\ell^\alpha\Delta\sum_h g_h h^{1/3}/q_h+\ell^{-50}
 \le C_\alpha'K\ell^{\alpha+\delta/3-1/2}\Delta+\ell^{-50},
$$
por [12, (3)] y (6). Se pueden elegir $\alpha,\delta$ arbitrariamente pequeños según $\epsilon$, comparando siempre el mismo $v_R$. Esto da (3), también en el arranque.
## 4. La tira y el costo superior

En una tira de $u=nR\le\ell^6$ filas con los márgenes requeridos se hace el mismo telescopado, ahora en los propios relojes. Por [21, (2)] la suma de los costos individuales de radio $r$ es
$$
 u a_r(\lambda)+d(\lambda)(V_J-\lambda u)
                       +O_\alpha(\ell^\alpha B_u)
$$
simultáneamente, eligiendo $\delta$ pequeño en función de $\alpha$. A cada tamaño $h$ se aplica [13, (1)] a la tira de $u/h$ puntajes. La suma de ellos (con el signo correspondiente al telescopado) difiere en módulo de la suma de sus centros con esos signos en a lo sumo
$$
 \begin{split}
 C_\alpha\ell^\alpha
       [L_h+\sqrt{(u/h)g_h L_h}+(u/h)^{2/3}g_h]
 &\le C_\alpha'\ell^{\alpha+2\delta}(B_u+q_u/s_u)\\
 &\le C_\alpha''\ell^{\alpha+2\delta} B_u.
 \end{split}
$$
Se usó (6) y $q_u/s_u\le\sqrt{q_u}$ hasta $\ell^6$. La suma en las alturas y (7) con $q_u\ell^{-22}\le\ell^{-17}$ dan (4). Se elige $\alpha$ pequeño frente a $\epsilon$ y luego $\delta$ pequeño frente a $\alpha$. Las reglas tienen parámetros deterministas aun cuando se seleccionen los tiempos de las tiras.

Hasta $R$ la cota (1) para $v_R$ se sigue de (2) porque $q_h/\sqrt{q_R}\le\sqrt{q_h}$. Para $R<H\le\ell^6$ se usan bloques de $R$ y, si el último resto es no vacío, se junta al bloque previo y se divide en dos partes de tamaños entre $R/3$ y $R$, como en [15, §4]. Se usan los cortes de la canónica en estas fronteras. Para la tira de bloques enteros con márgenes de al menos $R$ se aplica (4). En las a lo sumo cuatro piezas restantes de tamaño $\asymp R$ se usa (1) ya con $v_R$, cambiando la pendiente de pieza a la de la madre por (3). Con $u$ ahora la longitud de esa pieza, y $V$ su duración, el costo se acota por
$$
 u v_R(\lambda)+d(\lambda)(V-\lambda u)+C_\alpha\ell^\alpha B_u ,
$$
pues [08, (2)] da $|V/(u\ell)-\lambda/\ell|\le K u^{-1/3}$ y se emplea [22, (3)]. Todos los términos lineales se suman a cero. La concatenación admisible da (5). No se deduce de este signo la precisión del costo al poder cambiar los cruces, que se estudia en la etapa siguiente.
